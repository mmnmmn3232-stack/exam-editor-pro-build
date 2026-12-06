import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/data/app_storage.dart';

void main() {
  group('AppStorage cache isolation', () {
    late Directory root;
    late Directory documents;
    late Directory temporary;

    setUp(() async {
      root = await Directory.systemTemp.createTemp('exam_editor_storage_test_');
      documents = Directory('${root.path}/documents');
      temporary = Directory('${root.path}/temporary');
      await documents.create(recursive: true);
      await temporary.create(recursive: true);
    });

    tearDown(() async {
      if (await root.exists()) {
        await root.delete(recursive: true);
      }
    });

    test('clearing cache preserves database, exam assets, logos and settings', () async {
      final storage = AppStorage(
        documentsDirectory: documents,
        temporaryDirectory: temporary,
      );

      final database = File('${storage.privateRoot.path}/exam.sqlite');
      final image = File('${(await storage.ensureImageAssetsDirectory()).path}/question.png');
      final logo = File('${(await storage.ensureBrandingDirectory()).path}/school_logo.png');
      final settings = File('${storage.privateRoot.path}/Settings/preferences.json');
      final cache = File('${(await storage.cacheDirectory.create(recursive: true)).path}/preview.tmp');

      await database.parent.create(recursive: true);
      await settings.parent.create(recursive: true);
      await database.writeAsString('database');
      await image.writeAsString('image');
      await logo.writeAsString('logo');
      await settings.writeAsString('settings');
      await cache.writeAsString('temporary');

      await storage.clearCache();

      expect(await cache.exists(), isFalse);
      expect(await database.readAsString(), 'database');
      expect(await image.readAsString(), 'image');
      expect(await logo.readAsString(), 'logo');
      expect(await settings.readAsString(), 'settings');
    });

    test('cache cleanup does not delete unrelated temporary plugin files', () async {
      final storage = AppStorage(
        documentsDirectory: documents,
        temporaryDirectory: temporary,
      );
      final unrelated = File('${temporary.path}/image_picker/selected-image.jpg');
      final cache = File('${(await storage.cacheDirectory.create(recursive: true)).path}/render.tmp');
      await unrelated.parent.create(recursive: true);
      await unrelated.writeAsString('picker');
      await cache.writeAsString('cache');

      await storage.clearCache();

      expect(await cache.exists(), isFalse);
      expect(await unrelated.readAsString(), 'picker');
    });
  });
}
