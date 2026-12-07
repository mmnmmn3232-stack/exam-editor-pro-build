// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app/app_theme.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Directionality(
      textDirection: TextDirection.rtl,
          child: Scaffold(
            appBar: AppBar(
              title: Text('الإعدادات'),
              systemOverlayStyle: SystemUiOverlayStyle(
                statusBarColor: Theme.of(context).colorScheme.surface,
                statusBarIconBrightness:
                    isDark ? Brightness.light : Brightness.dark,
                statusBarBrightness:
                    isDark ? Brightness.dark : Brightness.light,
                systemNavigationBarColor: const Color(0xFF30363E),
                systemNavigationBarIconBrightness: Brightness.light,
              ),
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
                                child: Icon(Icons.edit_document)),
                            title: Text(
                              'محرر الامتحانات',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text('إعدادات التطبيق ومعلوماته'),
                          ),
                        ),
                        const SizedBox(height: 12),
                        _sectionTitle('عام'),
                        Card(
                          child: Column(
                            children: [
                              ValueListenableBuilder<ThemeMode>(
                                valueListenable: AppTheme.mode,
                                builder: (context, mode, _) => ListTile(
                                  leading: const Icon(Icons.dark_mode_outlined),
                                  title: Text('المظهر'),
                                  subtitle: Text('تلقائي حسب الجهاز أو فاتح أو داكن'),
                                  trailing: DropdownButton<ThemeMode>(
                                    value: mode,
                                    underline: const SizedBox.shrink(),
                                    items: [
                                      DropdownMenuItem(
                                        value: ThemeMode.system,
                                        child: Text('تلقائي'),
                                      ),
                                      DropdownMenuItem(
                                        value: ThemeMode.light,
                                        child: Text('فاتح'),
                                      ),
                                      DropdownMenuItem(
                                        value: ThemeMode.dark,
                                        child: Text('داكن'),
                                      ),
                                    ],
                                    onChanged: (value) {
                                      if (value != null) {
                                        AppTheme.setMode(value);
                                      }
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        _sectionTitle('البيانات والنسخ الاحتياطي (سيتاح في النسخة الكاملة)'),
                        Card(
                          child: Column(
                            children: [
                              ListTile(
                                leading: const Icon(Icons.file_upload_outlined),
                                title: Text('تصدير البيانات'),
                                subtitle: Text('حفظ نسخة في مجلد التطبيق الداخلي ثم مشاركتها'),
                                trailing: const Icon(Icons.chevron_right),
                                enabled: false,
                              ),
                              const Divider(height: 1, indent: 16, endIndent: 16),
                              ListTile(
                                leading: const Icon(Icons.file_download_outlined),
                                title: Text('استيراد البيانات'),
                                subtitle: Text('استعادة الامتحانات من ملف نسخة احتياطية'),
                                trailing: const Icon(Icons.chevron_right),
                                enabled: false,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        _sectionTitle('حول التطبيق'),
                        Card(
                          child: ListTile(
                            leading: const Icon(Icons.info_outline),
                            title: Text('محرر الامتحانات'),
                            subtitle: Text('تطبيق لإنشاء وتحرير أوراق الامتحانات دون اتصال'),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
                    child: Text(
                      'جميع حقوق البناء والتصميم محفوظة للمبرمج / محمد عبدالحكيم العولقي 773729561',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 10,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.white
                            : Colors.black,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
    );
  }

  Widget _sectionTitle(String value) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
        child: Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.blueGrey,
          ),
        ),
      );
}
