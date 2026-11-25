import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../models/exam_document.dart';
import 'exam_database.dart';

class BackupService {
  BackupService._();

  static Future<File> exportBackup() async {
    final documents = await ExamDatabase.instance.all();
    final portable = <Map<String, Object?>>[];
    for (final document in documents) {
      final map = document.toMap();
      final content = jsonDecode(map['document_json']! as String) as Map<String, dynamic>;
      final pages = content['pages'] as List<dynamic>? ?? [];
      for (final page in pages) {
        final elements = (page as Map<String, dynamic>)['elements'] as List<dynamic>? ?? [];
        for (final element in elements) {
          final item = element as Map<String, dynamic>;
          if (item['type'] != 'image' && item['type'] != 'pdf_background') continue;
          final assetPath = item['content'] as String? ?? '';
          if (assetPath.isEmpty) continue;
          final asset = File(assetPath);
          if (!await asset.exists()) {
            throw FileSystemException('ملف مرتبط بالامتحان غير موجود أثناء إنشاء النسخة الاحتياطية', assetPath);
          }
          item['content'] = 'backup-image|${p.basename(assetPath)}|${base64Encode(await asset.readAsBytes())}';
        }
      }
      final sheetSettings = content['sheet_settings'] as Map<String, dynamic>?;
      final logoPath = sheetSettings?['logo_path'] as String?;
      if (logoPath != null && logoPath.isNotEmpty) {
        final logo = File(logoPath);
        if (await logo.exists()) {
          sheetSettings!['logo_path'] =
              'backup-image|${p.basename(logoPath)}|${base64Encode(await logo.readAsBytes())}';
        }
      }
      map['document_json'] = jsonEncode(content);
      portable.add(map);
    }
    final payload = {'format': 'professional_exam_editor_backup', 'version': 1, 'exported_at': DateTime.now().toIso8601String(), 'documents': portable};
    final appDocuments = await getApplicationDocumentsDirectory();
    final backupDirectory = Directory(p.join(appDocuments.path, 'ProfessionalExamEditor', 'Backups'));
    await backupDirectory.create(recursive: true);
    final file = File(p.join(backupDirectory.path, 'exam_editor_backup_${DateTime.now().millisecondsSinceEpoch}.json'));
    await file.writeAsString(const JsonEncoder.withIndent('  ').convert(payload), flush: true);
    await Share.shareXFiles([XFile(file.path)], text: 'نسخة احتياطية من محرر الامتحانات');
    return file;
  }

  static Future<int?> importBackup() async {
    final picked = await FilePicker.platform.pickFiles(type: FileType.custom, allowedExtensions: ['json'], withData: true);
    if (picked == null || picked.files.isEmpty) return null;
    final bytes = picked.files.single.bytes;
    if (bytes == null) throw const FormatException('تعذر قراءة ملف النسخة الاحتياطية');
    final decoded = jsonDecode(utf8.decode(bytes));
    if (decoded is! Map<String, dynamic> || decoded['format'] != 'professional_exam_editor_backup' || decoded['version'] != 1 || decoded['documents'] is! List) {
      throw const FormatException('صيغة النسخة الاحتياطية غير مدعومة');
    }
    final appDocuments = await getApplicationDocumentsDirectory();
    final appRoot = Directory(p.join(appDocuments.path, 'ProfessionalExamEditor'));
    final imageAssets = Directory(p.join(appRoot.path, 'Assets', 'Images'));
    final pdfAssets = Directory(p.join(appRoot.path, 'ImportedPdf', 'PageImages'));
    final brandingAssets = Directory(p.join(appRoot.path, 'Branding'));
    await imageAssets.create(recursive: true);
    await pdfAssets.create(recursive: true);
    await brandingAssets.create(recursive: true);
    var imported = 0;
    for (final raw in decoded['documents'] as List<dynamic>) {
      if (raw is! Map<String, dynamic>) throw const FormatException('بيانات أحد الامتحانات غير صالحة');
      final map = Map<String, Object?>.from(raw);
      final content = jsonDecode(map['document_json']! as String) as Map<String, dynamic>;
      final pages = content['pages'] as List<dynamic>? ?? [];
      for (final page in pages) {
        final elements = (page as Map<String, dynamic>)['elements'] as List<dynamic>? ?? [];
        for (final element in elements) {
          final item = element as Map<String, dynamic>;
          final value = item['content'] as String? ?? '';
          if ((item['type'] != 'image' && item['type'] != 'pdf_background') || !value.startsWith('backup-image|')) continue;
          final parts = value.split('|');
          if (parts.length != 3) throw const FormatException('بيانات صورة غير صالحة في النسخة');
          final extension = p.extension(p.basename(parts[1]));
          final destination = item['type'] == 'pdf_background' ? pdfAssets : imageAssets;
          final target = File(p.join(destination.path, 'restored_${DateTime.now().microsecondsSinceEpoch}_${imported}_${p.basenameWithoutExtension(parts[1])}${extension.isEmpty ? '.png' : extension}'));
          await target.writeAsBytes(base64Decode(parts[2]), flush: true);
          item['content'] = target.path;
        }
      }
      final sheetSettings = content['sheet_settings'] as Map<String, dynamic>?;
      final logoValue = sheetSettings?['logo_path'] as String?;
      if (logoValue != null && logoValue.startsWith('backup-image|')) {
        final parts = logoValue.split('|');
        if (parts.length != 3) throw const FormatException('بيانات شعار غير صالحة في النسخة');
        final extension = p.extension(p.basename(parts[1]));
        final target = File(p.join(brandingAssets.path, 'restored_logo_${DateTime.now().microsecondsSinceEpoch}${extension.isEmpty ? '.png' : extension}'));
        await target.writeAsBytes(base64Decode(parts[2]), flush: true);
        sheetSettings!['logo_path'] = target.path;
      }
      map['document_json'] = jsonEncode(content);
      await ExamDatabase.instance.save(ExamDocument.fromMap(map));
      imported++;
    }
    return imported;
  }
}