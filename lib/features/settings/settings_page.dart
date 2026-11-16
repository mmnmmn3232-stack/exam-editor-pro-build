// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../app/app_locale.dart';
import '../../data/backup_service.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  Future<void> _export(BuildContext context) async {
    final strings = AppLocale.languageCode.value == 'en';
    try {
      await BackupService.exportBackup();
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(strings
            ? 'Could not export backup: $error'
            : 'تعذر تصدير النسخة الاحتياطية: $error')),
      );
    }
  }

  Future<void> _import(BuildContext context) async {
    final english = AppLocale.languageCode.value == 'en';
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(english ? 'Import backup' : 'استيراد نسخة احتياطية'),
        content: Text(english
            ? 'The backup will be merged with your current exams. An exam with the same ID will be replaced.'
            : 'ستُدمج النسخة مع امتحاناتك الحالية، وأي امتحان يحمل المعرّف نفسه سيُستبدل بنسخة الملف.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(english ? 'Cancel' : 'إلغاء'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(english ? 'Continue' : 'متابعة'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    try {
      final count = await BackupService.importBackup();
      if (count == null || !context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(english
            ? 'Imported $count exams successfully'
            : 'تم استيراد $count امتحان بنجاح')),
      );
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(english
            ? 'Could not import backup: $error'
            : 'تعذر استيراد النسخة الاحتياطية: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: AppLocale.languageCode,
      builder: (context, languageCode, _) {
        final english = languageCode == 'en';
        return Directionality(
          textDirection: english ? TextDirection.ltr : TextDirection.rtl,
          child: Scaffold(
            appBar: AppBar(
              title: Text(english ? 'Settings' : 'الإعدادات'),
            ),
            body: SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.all(16),
                      children: [
                        Card(
                          child: ListTile(
                            leading: const CircleAvatar(
                              child: Icon(Icons.edit_document),
                            ),
                            title: Text(
                              english
                                  ? 'Professional Exam Editor'
                                  : 'محرر الامتحانات الاحترافي',
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(english
                                ? 'Application preferences and information'
                                : 'إعدادات التطبيق ومعلوماته'),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                          child: Text(
                            english ? 'General' : 'عام',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.blueGrey,
                            ),
                          ),
                        ),
                        Card(
                          child: ListTile(
                            leading: const Icon(Icons.language),
                            title: Text(english ? 'App language' : 'لغة التطبيق'),
                            subtitle: Text(english
                                ? 'Choose the interface language'
                                : 'اختر لغة واجهة التطبيق'),
                            trailing: DropdownButton<String>(
                              value: languageCode,
                              underline: const SizedBox.shrink(),
                              items: const [
                                DropdownMenuItem(value: 'ar', child: Text('العربية')),
                                DropdownMenuItem(value: 'en', child: Text('English')),
                              ],
                              onChanged: (value) {
                                if (value != null) AppLocale.setLanguage(value);
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                          child: Text(
                            english ? 'Data and backup' : 'البيانات والنسخ الاحتياطي',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.blueGrey,
                            ),
                          ),
                        ),
                        Card(
                          child: Column(
                            children: [
                              ListTile(
                                leading: const Icon(Icons.file_upload_outlined),
                                title: Text(english ? 'Export data' : 'تصدير البيانات'),
                                subtitle: Text(english
                                    ? 'Create a backup file containing exams and images'
                                    : 'إنشاء ملف نسخة احتياطية يشمل الامتحانات والصور'),
                                trailing: const Icon(Icons.chevron_right),
                                onTap: () => _export(context),
                              ),
                              const Divider(height: 1, indent: 16, endIndent: 16),
                              ListTile(
                                leading: const Icon(Icons.file_download_outlined),
                                title: Text(english ? 'Import data' : 'استيراد البيانات'),
                                subtitle: Text(english
                                    ? 'Restore exams from a backup file'
                                    : 'استعادة الامتحانات من ملف نسخة احتياطية'),
                                trailing: const Icon(Icons.chevron_right),
                                onTap: () => _import(context),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                          child: Text(
                            english ? 'About' : 'حول التطبيق',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.blueGrey,
                            ),
                          ),
                        ),
                        Card(
                          child: ListTile(
                            leading: const Icon(Icons.info_outline),
                            title: Text(english
                                ? 'Professional Exam Editor'
                                : 'محرر الامتحانات الاحترافي'),
                            subtitle: Text(english
                                ? 'Create and edit exam papers offline'
                                : 'تطبيق لإنشاء وتحرير أوراق الامتحانات دون اتصال'),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  const Padding(
                    padding: EdgeInsets.fromLTRB(16, 12, 16, 14),
                    child: Text(
                      'جميع حقوق البناء والتصميم محفوظة للمبرمج / محمد عبدالحكيم العولقي 773729561',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.grey,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
