import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/core/admission/admission_candidate.dart';
import 'package:professional_exam_editor/core/admission/document_core_admission.dart';
import 'package:professional_exam_editor/core/admission/engine_validation.dart';
import 'package:professional_exam_editor/core/admission/value_objects.dart';
import 'package:professional_exam_editor/core/persistence/persistence_commit_contract.dart';
import 'package:professional_exam_editor/data/persistence/accepted_state_database.dart';
import 'package:professional_exam_editor/data/persistence/persistence_store.dart';
import 'package:professional_exam_editor/data/persistence/sqlite_persistence_store.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  group('SqlitePersistenceStore contract conformance', () {
    final admission = DocumentCoreAdmission();

    PersistenceCommitRequest request({
      String document = 'doc-1',
      int baseRevision = 0,
      String operation = 'op-1',
      String digest = 'digest-1',
      List<int> bytes = const [10, 20, 30],
      bool accepted = true,
      String? receiptOperation,
    }) {
      final documentId = DocumentId(document);
      final revision = Revision(baseRevision);
      final operationId = OperationId(operation);
      final candidateDigest = CandidateDigest(digest);
      final receipt = admission.admit(
        AdmissionCandidate(
          documentId: documentId,
          baseRevision: revision,
          operationId: OperationId(receiptOperation ?? operation),
          candidateDigest: candidateDigest,
          requiredEngineIds: const ['E1'],
          engineValidations: [
            EngineValidationResult(engineId: 'E1', passed: accepted),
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

    test('verifies admission before writing and rejects a rejected receipt', () async {
      final db = AcceptedStateDatabase(path: inMemoryDatabasePath);
      final store = SqlitePersistenceStore(database: db);
      addTearDown(store.close);

      final result = await store.commit(request(accepted: false));

      expect(result.status, PersistenceCommitStatus.notCommitted);
      expect(await store.readDocument(DocumentId('doc-1')), isNull);
      expect(
        (await store.getOperation(OperationId('op-1'))).status,
        PersistenceCommitStatus.notCommitted,
      );
    });

    test('rejects a receipt whose operation identity does not match before writing',
        () async {
      final db = AcceptedStateDatabase(path: inMemoryDatabasePath);
      final store = SqlitePersistenceStore(database: db);
      addTearDown(store.close);

      final result = await store.commit(
        request(operation: 'op-request', receiptOperation: 'op-receipt'),
      );

      expect(result.status, PersistenceCommitStatus.notCommitted);
      expect(await store.readDocument(DocumentId('doc-1')), isNull);
    });

    test('first commit starts from revision zero and publishes revision one', () async {
      final db = AcceptedStateDatabase(path: inMemoryDatabasePath);
      final store = SqlitePersistenceStore(database: db);
      addTearDown(store.close);

      final result = await store.commit(request());

      expect(result.status, PersistenceCommitStatus.committed);
      expect(result.record!.documentId, DocumentId('doc-1'));
      expect(result.record!.revision, Revision(1));
      expect(result.record!.operationId, OperationId('op-1'));
      expect(result.record!.candidateDigest, CandidateDigest('digest-1'));
      expect(result.record!.acceptedStateBytes, [10, 20, 30]);

      final document = await store.readDocument(DocumentId('doc-1'));
      expect(document!.revision, Revision(1));
      expect(document.acceptedStateBytes, [10, 20, 30]);
    });

    test('uses strict compare-and-swap against the current durable revision', () async {
      final db = AcceptedStateDatabase(path: inMemoryDatabasePath);
      final store = SqlitePersistenceStore(database: db);
      addTearDown(store.close);

      expect(
        (await store.commit(request())).status,
        PersistenceCommitStatus.committed,
      );

      final stale = await store.commit(
        request(operation: 'op-2', baseRevision: 0, bytes: const [40]),
      );

      expect(stale.status, PersistenceCommitStatus.notCommitted);
      expect(
        (await store.readDocument(DocumentId('doc-1')))!.revision,
        Revision(1),
      );
    });

    test('allows only one of two competing commits against the same revision', () async {
      final db = AcceptedStateDatabase(path: inMemoryDatabasePath);
      final store = SqlitePersistenceStore(database: db);
      addTearDown(store.close);

      final results = await Future.wait([
        store.commit(request(operation: 'op-a', bytes: const [1])),
        store.commit(request(operation: 'op-b', bytes: const [2])),
      ]);

      expect(
        results.where((r) => r.status == PersistenceCommitStatus.committed),
        hasLength(1),
      );
      expect(
        results.where((r) => r.status == PersistenceCommitStatus.notCommitted),
        hasLength(1),
      );
      expect(
        (await store.readDocument(DocumentId('doc-1')))!.revision,
        Revision(1),
      );
    });

    test('returns recorded result for an exact idempotent replay', () async {
      final db = AcceptedStateDatabase(path: inMemoryDatabasePath);
      final store = SqlitePersistenceStore(database: db);
      addTearDown(store.close);

      final first = await store.commit(request());
      final replay = await store.commit(request());

      expect(first.status, PersistenceCommitStatus.committed);
      expect(replay.status, PersistenceCommitStatus.committed);
      expect(replay.record!.operationId, first.record!.operationId);
      expect(replay.record!.revision, first.record!.revision);
      expect(replay.record!.candidateDigest, first.record!.candidateDigest);
      expect(replay.record!.acceptedStateBytes, first.record!.acceptedStateBytes);
      expect(
        (await store.readDocument(DocumentId('doc-1')))!.revision,
        Revision(1),
      );
    });

    test('fails closed when OperationId is reused with a different digest', () async {
      final db = AcceptedStateDatabase(path: inMemoryDatabasePath);
      final store = SqlitePersistenceStore(database: db);
      addTearDown(store.close);

      await store.commit(request());
      final conflict = await store.commit(
        request(digest: 'different-digest'),
      );

      expect(conflict.status, PersistenceCommitStatus.notCommitted);
      expect(conflict.reason, contains('OperationId reuse conflicts'));
      expect(
        (await store.readDocument(DocumentId('doc-1')))!.revision,
        Revision(1),
      );
    });

    test('fails closed when OperationId is reused for another document', () async {
      final db = AcceptedStateDatabase(path: inMemoryDatabasePath);
      final store = SqlitePersistenceStore(database: db);
      addTearDown(store.close);

      await store.commit(request());
      final conflict = await store.commit(request(document: 'doc-2'));

      expect(conflict.status, PersistenceCommitStatus.notCommitted);
      expect(await store.readDocument(DocumentId('doc-2')), isNull);
    });

    test('supports multiple sequential revisions', () async {
      final db = AcceptedStateDatabase(path: inMemoryDatabasePath);
      final store = SqlitePersistenceStore(database: db);
      addTearDown(store.close);

      expect((await store.commit(request())).record!.revision, Revision(1));
      expect(
        (await store.commit(
          request(baseRevision: 1, operation: 'op-2', bytes: const [40]),
        )).record!.revision,
        Revision(2),
      );
      expect(
        (await store.commit(
          request(baseRevision: 2, operation: 'op-3', bytes: const [50]),
        )).record!.revision,
        Revision(3),
      );

      final doc = await store.readDocument(DocumentId('doc-1'));
      expect(doc!.revision, Revision(3));
      expect(doc.acceptedStateBytes, [50]);
    });

    test('exposes the implementation through PersistenceStore interface', () {
      final db = AcceptedStateDatabase(path: inMemoryDatabasePath);
      final PersistenceStore store = SqlitePersistenceStore(database: db);
      expect(store, isA<PersistenceStore>());
    });

    test('configures pragmas on opened database connection', () async {
      final db = AcceptedStateDatabase(path: inMemoryDatabasePath);
      addTearDown(db.close);

      final database = await db.database;
      final fkResult = await database.rawQuery('PRAGMA foreign_keys');
      expect(fkResult.first.values.first, 1);
    });
  });
}
