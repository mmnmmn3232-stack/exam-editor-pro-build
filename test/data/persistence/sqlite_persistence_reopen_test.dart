import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:professional_exam_editor/core/admission/admission_candidate.dart';
import 'package:professional_exam_editor/core/admission/document_core_admission.dart';
import 'package:professional_exam_editor/core/admission/engine_validation.dart';
import 'package:professional_exam_editor/core/admission/value_objects.dart';
import 'package:professional_exam_editor/core/persistence/persistence_commit_contract.dart';
import 'package:professional_exam_editor/data/persistence/accepted_state_database.dart';
import 'package:professional_exam_editor/data/persistence/sqlite_persistence_store.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  group('SqlitePersistenceStore durability and reopen behavior', () {
    late Directory tempDir;
    late String dbFilePath;
    final admission = DocumentCoreAdmission();

    setUp(() {
      tempDir = Directory.systemTemp.createTempSync('persistence_reopen_test_');
      dbFilePath = p.join(tempDir.path, 'reopen_test.db');
    });

    tearDown(() {
      if (tempDir.existsSync()) {
        tempDir.deleteSync(recursive: true);
      }
    });

    PersistenceCommitRequest makeRequest({
      required String document,
      required int baseRevision,
      required String operation,
      required String digest,
      required List<int> bytes,
    }) {
      final documentId = DocumentId(document);
      final revision = Revision(baseRevision);
      final operationId = OperationId(operation);
      final candidateDigest = CandidateDigest(digest);
      final receipt = admission.admit(
        AdmissionCandidate(
          documentId: documentId,
          baseRevision: revision,
          operationId: operationId,
          candidateDigest: candidateDigest,
          requiredEngineIds: const ['E1'],
          engineValidations: [
            EngineValidationResult(engineId: 'E1', passed: true),
          ],
        ),
      );
      return PersistenceCommitRequest(
        admissionReceipt: receipt,
        documentId: documentId,
        expectedBaseRevision: revision,
        operationId: operationId,
        candidateDigest: candidateDigest,
        acceptedStateBytes: bytes,
      );
    }

    Future<void> expectDurabilityPragmas(AcceptedStateDatabase database) async {
      final db = await database.database;

      final journalMode = await db.rawQuery('PRAGMA journal_mode');
      expect(journalMode.single.values.single.toString().toLowerCase(), 'wal');

      final synchronous = await db.rawQuery('PRAGMA synchronous');
      expect(synchronous.single.values.single, 2);

      final busyTimeout = await db.rawQuery('PRAGMA busy_timeout');
      expect(busyTimeout.single.values.single, 5000);

      final foreignKeys = await db.rawQuery('PRAGMA foreign_keys');
      expect(foreignKeys.single.values.single, 1);
    }

    test('persists document state and operation history across database close and reopen',
        () async {
      // 1. Initial session: open the real on-disk database and verify effective PRAGMAs.
      final db1 = AcceptedStateDatabase(path: dbFilePath);
      await expectDurabilityPragmas(db1);
      final store1 = SqlitePersistenceStore(database: db1);

      final c1 = await store1.commit(
        makeRequest(
          document: 'doc-1',
          baseRevision: 0,
          operation: 'op-1',
          digest: 'digest-1',
          bytes: const [1, 2, 3],
        ),
      );
      expect(c1.status, PersistenceCommitStatus.committed);

      final c2 = await store1.commit(
        makeRequest(
          document: 'doc-1',
          baseRevision: 1,
          operation: 'op-2',
          digest: 'digest-2',
          bytes: const [4, 5, 6],
        ),
      );
      expect(c2.status, PersistenceCommitStatus.committed);

      final c3 = await store1.commit(
        makeRequest(
          document: 'doc-2',
          baseRevision: 0,
          operation: 'op-3',
          digest: 'digest-3',
          bytes: const [7, 8, 9],
        ),
      );
      expect(c3.status, PersistenceCommitStatus.committed);

      // Close the first store and database connection completely
      await store1.close();

      // 2. Second session: reopen from the exact same disk file
      final db2 = AcceptedStateDatabase(path: dbFilePath);
      // Verify the effective PRAGMAs again on the reopened on-disk connection.
      await expectDurabilityPragmas(db2);
      final store2 = SqlitePersistenceStore(database: db2);
      addTearDown(store2.close);

      // Verify persisted documents
      final doc1 = await store2.readDocument(DocumentId('doc-1'));
      expect(doc1, isNotNull);
      expect(doc1!.documentId, DocumentId('doc-1'));
      expect(doc1.revision, Revision(2));
      expect(doc1.acceptedStateBytes, const [4, 5, 6]);

      final doc2 = await store2.readDocument(DocumentId('doc-2'));
      expect(doc2, isNotNull);
      expect(doc2!.documentId, DocumentId('doc-2'));
      expect(doc2.revision, Revision(1));
      expect(doc2.acceptedStateBytes, const [7, 8, 9]);

      // Verify persisted operations
      final op1 = await store2.getOperation(OperationId('op-1'));
      expect(op1.status, PersistenceCommitStatus.committed);
      expect(op1.record!.revision, Revision(1));
      expect(op1.record!.candidateDigest, CandidateDigest('digest-1'));
      expect(op1.record!.acceptedStateBytes, const [1, 2, 3]);

      final op2 = await store2.getOperation(OperationId('op-2'));
      expect(op2.status, PersistenceCommitStatus.committed);
      expect(op2.record!.revision, Revision(2));
      expect(op2.record!.candidateDigest, CandidateDigest('digest-2'));
      expect(op2.record!.acceptedStateBytes, const [4, 5, 6]);

      final op3 = await store2.getOperation(OperationId('op-3'));
      expect(op3.status, PersistenceCommitStatus.committed);
      expect(op3.record!.revision, Revision(1));
      expect(op3.record!.candidateDigest, CandidateDigest('digest-3'));
      expect(op3.record!.acceptedStateBytes, const [7, 8, 9]);

      // Verify CAS validation against durable state on reopened store
      final staleCommit = await store2.commit(
        makeRequest(
          document: 'doc-1',
          baseRevision: 0,
          operation: 'op-stale',
          digest: 'digest-stale',
          bytes: const [99],
        ),
      );
      expect(staleCommit.status, PersistenceCommitStatus.notCommitted);
      expect(staleCommit.reason, contains('Revision conflict'));

      // Verify continuing revision progression on reopened store
      final c4 = await store2.commit(
        makeRequest(
          document: 'doc-1',
          baseRevision: 2,
          operation: 'op-4',
          digest: 'digest-4',
          bytes: const [10, 11, 12],
        ),
      );
      expect(c4.status, PersistenceCommitStatus.committed);
      expect(c4.record!.revision, Revision(3));

      final doc1Updated = await store2.readDocument(DocumentId('doc-1'));
      expect(doc1Updated!.revision, Revision(3));
      expect(doc1Updated.acceptedStateBytes, const [10, 11, 12]);

      // Verify idempotent replay of an operation from the prior session
      final replay = await store2.commit(
        makeRequest(
          document: 'doc-1',
          baseRevision: 1,
          operation: 'op-2',
          digest: 'digest-2',
          bytes: const [4, 5, 6],
        ),
      );
      expect(replay.status, PersistenceCommitStatus.committed);
      expect(replay.record!.operationId, OperationId('op-2'));
      expect(replay.record!.revision, Revision(2));
    });
  });
}
