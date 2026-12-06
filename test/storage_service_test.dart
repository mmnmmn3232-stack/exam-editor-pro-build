import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/data/storage_service.dart';

void main() {
  group('StorageService Android path contract', () {
    test('resolves app-private files and app media as separate roots', () {
      final roots = StorageService.parseAndroidExternalFilesPath(
        '/storage/emulated/0/Android/data/com.example.exam_editor/files',
      );

      expect(roots.applicationId, 'com.example.exam_editor');
      expect(
        roots.appFilesRoot,
        '/storage/emulated/0/Android/data/com.example.exam_editor/files/ProfessionalExamEditor',
      );
      expect(
        roots.appMediaRoot,
        '/storage/emulated/0/Android/media/com.example.exam_editor/ProfessionalExamEditor',
      );
    });

    test('rejects paths that are not Android app-specific files directories', () {
      expect(
        () => StorageService.parseAndroidExternalFilesPath(
          '/storage/emulated/0/Documents',
        ),
        throwsFormatException,
      );
    });

    test('rejects Android/data paths that do not end in the files directory', () {
      expect(
        () => StorageService.parseAndroidExternalFilesPath(
          '/storage/emulated/0/Android/data/com.example.exam_editor/cache',
        ),
        throwsFormatException,
      );
    });
  });
}
