import 'dart:typed_data';

import 'package:sqflite/sqflite.dart';

import '../../core/admission/document_core_admission.dart';
import '../../core/admission/value_objects.dart';
import '../../core/persistence/persistence_commit_contract.dart';
import 'accepted_state_database.dart';
import 'persistence_store.dart';

/// SQLite-backed implementation of [PersistenceStore] for P-L1-01b.
///
/// Implements atomic document and operation linearization, strict revision
/// compare-and-swap, idempotent replays, and fail-closed OperationId validation.
class SqlitePersistenceStore implements PersistenceStore {
  SqlitePersistenceStore({
    required this.database,
    DocumentCoreAdmission? admission,
  }) : _admission = admission ?? DocumentCoreAdmission();

  final AcceptedStateDatabase database;
  final DocumentCoreAdmission _admission;

  @override
  Future<PersistenceCommitResult> commit(PersistenceCommitRequest request) async {
    // 1. Admission verification before any database mutation
    final verification = _admission.verifyForCommit(
      receipt: request.admissionReceipt,
      documentId: request.documentId,
      expectedBaseRevision: request.expectedBaseRevision,
      operationId: request.operationId,
      candidateDigest: request.candidateDigest,
    );
    if (!verification.accepted) {
      return PersistenceCommitResult.notCommitted(
        verification.reason ?? 'Admission receipt verification failed.',
      );
    }

    final db = await database.database;

    // 2. Linearization and commit inside a SQLite transaction
    try {
      return await db.transaction<PersistenceCommitResult>((txn) async {
        // Idempotency check: see if OperationId was already recorded
        final opRows = await txn.query(
          'operations',
          where: 'operation_id = ?',
          whereArgs: [request.operationId.value],
          limit: 1,
        );

        if (opRows.isNotEmpty) {
          final row = opRows.first;
          final existingRecord = PersistenceCommitRecord(
            documentId: DocumentId(row['document_id'] as String),
            revision: Revision(row['revision'] as int),
            operationId: OperationId(row['operation_id'] as String),
            candidateDigest: CandidateDigest(row['candidate_digest'] as String),
            acceptedStateBytes: row['accepted_state_bytes'] as List<int>,
          );

          if (PersistenceCommitContract.sameOperation(request, existingRecord)) {
            return PersistenceCommitResult.committed(existingRecord);
          }
          return const PersistenceCommitResult.notCommitted(
            'OperationId reuse conflicts with its originally recorded identity.',
          );
        }

        // Check current durable revision of the document
        final docRows = await txn.query(
          'documents',
          columns: ['revision'],
          where: 'document_id = ?',
          whereArgs: [request.documentId.value],
          limit: 1,
        );

        final currentRevision = docRows.isNotEmpty
            ? Revision(docRows.first['revision'] as int)
            : PersistenceCommitContract.initialRevision;

        if (request.expectedBaseRevision != currentRevision) {
          return PersistenceCommitResult.notCommitted(
            'Revision conflict: expected ${request.expectedBaseRevision.value}, '
            'current ${currentRevision.value}.',
          );
        }

        final nextRevision = Revision(currentRevision.value + 1);
        final stateBytes = Uint8List.fromList(request.acceptedStateBytes);

        final record = PersistenceCommitRecord(
          documentId: request.documentId,
          revision: nextRevision,
          operationId: request.operationId,
          candidateDigest: request.candidateDigest,
          acceptedStateBytes: stateBytes,
        );

        // Linearization point: publish document state and operation atomically
        if (docRows.isEmpty) {
          await txn.insert('documents', {
            'document_id': request.documentId.value,
            'revision': nextRevision.value,
            'accepted_state_bytes': stateBytes,
          });
        } else {
          await txn.update(
            'documents',
            {
              'revision': nextRevision.value,
              'accepted_state_bytes': stateBytes,
            },
            where: 'document_id = ?',
            whereArgs: [request.documentId.value],
          );
        }

        await txn.insert('operations', {
          'operation_id': request.operationId.value,
          'document_id': request.documentId.value,
          'revision': nextRevision.value,
          'candidate_digest': request.candidateDigest.value,
          'accepted_state_bytes': stateBytes,
        });

        return PersistenceCommitResult.committed(record);
      });
    } on DatabaseException catch (e) {
      return PersistenceCommitResult.indeterminate(
        'Database error during commit transaction: $e',
      );
    }
  }

  @override
  Future<PersistenceCommitResult> getOperation(OperationId operationId) async {
    final db = await database.database;
    final rows = await db.query(
      'operations',
      where: 'operation_id = ?',
      whereArgs: [operationId.value],
      limit: 1,
    );

    if (rows.isEmpty) {
      return const PersistenceCommitResult.notCommitted(
        'No committed operation with this OperationId is present.',
      );
    }

    final row = rows.first;
    final record = PersistenceCommitRecord(
      documentId: DocumentId(row['document_id'] as String),
      revision: Revision(row['revision'] as int),
      operationId: OperationId(row['operation_id'] as String),
      candidateDigest: CandidateDigest(row['candidate_digest'] as String),
      acceptedStateBytes: row['accepted_state_bytes'] as List<int>,
    );

    return PersistenceCommitResult.committed(record);
  }

  @override
  Future<PersistedDocument?> readDocument(DocumentId documentId) async {
    final db = await database.database;
    final rows = await db.query(
      'documents',
      where: 'document_id = ?',
      whereArgs: [documentId.value],
      limit: 1,
    );

    if (rows.isEmpty) {
      return null;
    }

    final row = rows.first;
    return PersistedDocument(
      documentId: DocumentId(row['document_id'] as String),
      revision: Revision(row['revision'] as int),
      acceptedStateBytes: row['accepted_state_bytes'] as List<int>,
    );
  }

  Future<void> close() => database.close();
}
