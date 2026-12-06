import 'dart:io';
import 'dart:typed_data';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

/// Centralizes the initial release's Android storage boundaries.
///
/// App-only files are kept in Android/data. User-managed image assets are
/// placed in Android/media. Exported documents must use SAF, not this service.
class StorageService {
  StorageService._();

  static const String appFolderName = 'ProfessionalExamEditor';
  static const Uuid _uuid = Uuid();

  static Future<AndroidStorageRoots> resolveAndroidRoots() async {
    final externalFiles = await getExternalStorageDirectory();
    if (externalFiles == null) {
      throw const FileSystemException(
        'Android app-specific external storage is unavailable.',
      );
    }
    return parseAndroidExternalFilesPath(externalFiles.path);
  }

  /// Pure path resolver so the Android path contract can be unit-tested.
  ///
  /// Expected Android path:
  /// /storage/emulated/0/Android/data/<applicationId>/files
  static AndroidStorageRoots parseAndroidExternalFilesPath(String path) {
    final normalized = p.normalize(path);
    final segments = p.split(normalized);
    for (var i = 0; i + 3 < segments.length; i++) {
      if (segments[i] == 'Android' &&
          segments[i + 1] == 'data' &&
          segments[i + 2].isNotEmpty &&
          segments[i + 3] == 'files' &&
          i + 4 == segments.length) {
        final androidRoot = p.joinAll(segments.take(i + 1));
        final applicationId = segments[i + 2];
        return AndroidStorageRoots(
          appFilesRoot: p.join(normalized, appFolderName),
          appMediaRoot: p.join(
            androidRoot,
            'media',
            applicationId,
            appFolderName,
          ),
          applicationId: applicationId,
        );
      }
    }
    throw FormatException(
      'Unexpected Android external files path; expected '
      'Android/data/<applicationId>/files, received: $path',
    );
  }

  static String _safeExamId(String examId) {
    final encoded = Uri.encodeComponent(examId.trim());
    if (encoded.isEmpty || encoded == '.' || encoded == '..') {
      throw ArgumentError.value(examId, 'examId', 'Invalid exam identifier');
    }
    return encoded;
  }

  static String _safeExtension(String sourcePath, {String fallback = '.bin'}) {
    final extension = p.extension(sourcePath).toLowerCase();
    if (extension.isEmpty) return fallback;
    if (!RegExp(r'^\.[a-z0-9]{1,10}$').hasMatch(extension)) {
      throw FormatException('Unsupported file extension: $extension');
    }
    return extension;
  }

  static Future<File> storeSchoolLogo(File source) async {
    final roots = await resolveAndroidRoots();
    final directory = Directory(p.join(roots.appMediaRoot, 'Branding'));
    await directory.create(recursive: true);
    final extension = _safeExtension(source.path, fallback: '.png');
    final target = File(p.join(
      directory.path,
      'school_logo_${_uuid.v4()}$extension',
    ));
    return source.copy(target.path);
  }

  static Future<File> storeExamImage(File source, String examId) async {
    final roots = await resolveAndroidRoots();
    final directory = Directory(p.join(
      roots.appMediaRoot,
      'ExamImages',
      _safeExamId(examId),
    ));
    await directory.create(recursive: true);
    final extension = _safeExtension(source.path, fallback: '.png');
    final target = File(p.join(directory.path, '${_uuid.v4()}$extension'));
    return source.copy(target.path);
  }

  static Future<File> storeImportedPdf(File source, String examId) async {
    final roots = await resolveAndroidRoots();
    final directory = Directory(p.join(
      roots.appFilesRoot,
      'Exams',
      _safeExamId(examId),
      'ImportedPdf',
    ));
    await directory.create(recursive: true);
    final target = File(p.join(directory.path, '${_uuid.v4()}.pdf'));
    return source.copy(target.path);
  }

  static Future<File> storePdfPageImage(
    Uint8List bytes,
    String examId,
  ) async {
    final roots = await resolveAndroidRoots();
    final directory = Directory(p.join(
      roots.appFilesRoot,
      'Exams',
      _safeExamId(examId),
      'PageImages',
    ));
    await directory.create(recursive: true);
    final target = File(p.join(directory.path, '${_uuid.v4()}.png'));
    await target.writeAsBytes(bytes, flush: true);
    return target;
  }

  static Future<File> storeRestoredAsset(
    Uint8List bytes,
    String examId, {
    required String extension,
  }) async {
    final roots = await resolveAndroidRoots();
    final directory = Directory(p.join(
      roots.appFilesRoot,
      'Exams',
      _safeExamId(examId),
      'RestoredAssets',
    ));
    await directory.create(recursive: true);
    final normalizedExtension = extension.toLowerCase();
    final safeExtension = RegExp(r'^\.[a-z0-9]{1,10}$')
        .hasMatch(normalizedExtension)
        ? normalizedExtension
        : '.bin';
    final target = File(p.join(
      directory.path,
      '${_uuid.v4()}$safeExtension',
    ));
    await target.writeAsBytes(bytes, flush: true);
    return target;
  }

  static Future<Directory> createStagingDirectory(String examId) async {
    final roots = await resolveAndroidRoots();
    final directory = Directory(p.join(
      roots.appFilesRoot,
      'Exams',
      _safeExamId(examId),
      'RestoreStaging',
      _uuid.v4(),
    ));
    await directory.create(recursive: true);
    return directory;
  }
}

class AndroidStorageRoots {
  const AndroidStorageRoots({
    required this.appFilesRoot,
    required this.appMediaRoot,
    required this.applicationId,
  });

  final String appFilesRoot;
  final String appMediaRoot;
  final String applicationId;
}
