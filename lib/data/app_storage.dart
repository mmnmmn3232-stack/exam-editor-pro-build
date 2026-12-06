import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Owns app-private, persistent assets and the app's isolated cache.
///
/// The persistent root intentionally retains the historical path used by
/// existing exams so saved image/logo paths remain valid across upgrades.
class AppStorage {
  AppStorage({
    required this.documentsDirectory,
    required this.temporaryDirectory,
  });

  final Directory documentsDirectory;
  final Directory temporaryDirectory;

  static const String _rootName = 'ProfessionalExamEditor';

  static Future<AppStorage> create() async {
    final directories = await Future.wait<Directory>([
      getApplicationDocumentsDirectory(),
      getTemporaryDirectory(),
    ]);
    return AppStorage(
      documentsDirectory: directories[0],
      temporaryDirectory: directories[1],
    );
  }

  /// App-private persistent directory. Never clear this as part of cache cleanup.
  Directory get privateRoot =>
      Directory(p.join(documentsDirectory.path, _rootName));

  Future<Directory> _ensurePrivateDirectory(List<String> segments) async {
    final directory = Directory(p.joinAll([privateRoot.path, ...segments]));
    await directory.create(recursive: true);
    return directory;
  }

  Future<Directory> ensureBrandingDirectory() =>
      _ensurePrivateDirectory(['Branding']);

  Future<Directory> ensureImportedPdfOriginalsDirectory() =>
      _ensurePrivateDirectory(['ImportedPdf', 'Originals']);

  Future<Directory> ensureImportedPdfPageImagesDirectory() =>
      _ensurePrivateDirectory(['ImportedPdf', 'PageImages']);

  Future<Directory> ensureRestoredAssetsDirectory(String id) =>
      _ensurePrivateDirectory(['RestoredAssets', id]);

  Future<Directory> ensureImageAssetsDirectory() =>
      _ensurePrivateDirectory(['Assets', 'Images']);

  Future<Directory> ensureBackupBrandingDirectory() =>
      ensureBrandingDirectory();

  Future<Directory> ensureBackupImageAssetsDirectory() =>
      ensureImageAssetsDirectory();

  Future<Directory> ensureBackupPdfAssetsDirectory() =>
      ensureImportedPdfPageImagesDirectory();

  /// Cache is deliberately isolated from the persistent document root.
  Directory get cacheDirectory =>
      Directory(p.join(temporaryDirectory.path, _rootName, 'Cache'));

  Future<void> clearCache() async {
    final cache = cacheDirectory;
    if (await cache.exists()) {
      await cache.delete(recursive: true);
    }
  }
}
