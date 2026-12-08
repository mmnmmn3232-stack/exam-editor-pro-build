// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../app/app_theme.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('الإعدادات'),
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
            children: [
              _sectionTitle(
                context,
                title: 'المظهر والتخصيص',
                icon: Icons.palette_outlined,
              ),
              Card(
                clipBehavior: Clip.antiAlias,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: ValueListenableBuilder<ThemeMode>(
                    valueListenable: AppTheme.mode,
                    builder: (context, mode, _) => Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Text(
                          'اختر مظهر التطبيق',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'يُطبّق الاختيار مباشرة ويُحفظ على جهازك.',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                        ),
                        const SizedBox(height: 12),
                        _ThemeChoice(
                          title: 'تلقائي',
                          subtitle: 'حسب إعدادات مظهر الجهاز',
                          icon: Icons.brightness_auto_outlined,
                          selected: mode == ThemeMode.system,
                          onTap: () => AppTheme.setMode(ThemeMode.system),
                        ),
                        const SizedBox(height: 8),
                        _ThemeChoice(
                          title: 'فاتح',
                          subtitle: 'استخدام المظهر الفاتح',
                          icon: Icons.light_mode_outlined,
                          selected: mode == ThemeMode.light,
                          onTap: () => AppTheme.setMode(ThemeMode.light),
                        ),
                        const SizedBox(height: 8),
                        _ThemeChoice(
                          title: 'داكن',
                          subtitle: 'استخدام المظهر الداكن',
                          icon: Icons.dark_mode_outlined,
                          selected: mode == ThemeMode.dark,
                          onTap: () => AppTheme.setMode(ThemeMode.dark),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              _sectionTitle(
                context,
                title: 'البيانات والنسخ الاحتياطي',
                icon: Icons.storage_outlined,
              ),
              Card(
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: const [
                    _UnavailableSetting(
                      icon: Icons.file_upload_outlined,
                      title: 'تصدير نسخة احتياطية',
                      subtitle: 'حفظ نسخة من بيانات وامتحانات التطبيق',
                    ),
                    Divider(height: 1, indent: 16, endIndent: 16),
                    _UnavailableSetting(
                      icon: Icons.file_download_outlined,
                      title: 'استيراد نسخة احتياطية',
                      subtitle: 'استعادة البيانات من ملف نسخة احتياطية',
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(16, 4, 16, 14),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          'هذه الوظائف غير متاحة حالياً.',
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              _sectionTitle(
                context,
                title: 'الدعم والمساعدة',
                icon: Icons.support_agent_outlined,
              ),
              Card(
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: const [
                    _UnavailableSetting(
                      icon: Icons.lightbulb_outline,
                      title: 'إرسال ملاحظة',
                      subtitle: 'مشاركة اقتراح أو فكرة لتطوير التطبيق',
                    ),
                    Divider(height: 1, indent: 16, endIndent: 16),
                    _UnavailableSetting(
                      icon: Icons.report_problem_outlined,
                      title: 'إرسال شكوى',
                      subtitle: 'إبلاغنا عن تجربة أو مشكلة',
                    ),
                    Divider(height: 1, indent: 16, endIndent: 16),
                    _UnavailableSetting(
                      icon: Icons.bug_report_outlined,
                      title: 'الإبلاغ عن مشكلة',
                      subtitle: 'توضيح خلل واجهته أثناء استخدام التطبيق',
                    ),
                    Divider(height: 1, indent: 16, endIndent: 16),
                    _UnavailableSetting(
                      icon: Icons.help_outline,
                      title: 'طلب مساعدة',
                      subtitle: 'الحصول على إرشادات حول استخدام التطبيق',
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(16, 4, 16, 14),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          'قنوات التواصل والإرسال قيد التجهيز.',
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              _sectionTitle(
                context,
                title: 'حول التطبيق',
                icon: Icons.info_outline,
              ),
              Card(
                clipBehavior: Clip.antiAlias,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 25,
                            backgroundColor: colors.primaryContainer,
                            foregroundColor: colors.onPrimaryContainer,
                            child: const Icon(Icons.edit_document, size: 27),
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'محرر الامتحانات',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'إعداد وتحرير أوراق الامتحانات دون اتصال',
                                  style: TextStyle(fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 26),
                      const _AboutDetail(
                        icon: Icons.info_outline,
                        label: 'معلومات التطبيق',
                        value: 'تطبيق لإنشاء وتحرير أوراق الامتحانات دون اتصال',
                      ),
                      const SizedBox(height: 12),
                      const _AboutDetail(
                        icon: Icons.tag_outlined,
                        label: 'الإصدار',
                        value: '0.1.0+1',
                      ),
                      const SizedBox(height: 12),
                      const _AboutDetail(
                        icon: Icons.copyright_outlined,
                        label: 'حقوق التطبيق',
                        value:
                            'جميع حقوق البناء والتصميم محفوظة للمبرمج / محمد عبدالحكيم العولقي 773729561',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(
    BuildContext context, {
    required String title,
    required IconData icon,
  }) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 0, 4, 9),
      child: Row(
        children: [
          Icon(icon, size: 19, color: colors.primary),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: colors.onSurface,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ThemeChoice extends StatelessWidget {
  const _ThemeChoice({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: selected ? colors.secondaryContainer : colors.surfaceContainerLow,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? colors.primary : colors.outlineVariant,
              width: selected ? 1.5 : 0.8,
            ),
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: selected ? colors.primary : colors.onSurfaceVariant,
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
              Icon(
                selected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                color: selected ? colors.primary : colors.onSurfaceVariant,
                size: 21,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _UnavailableSetting extends StatelessWidget {
  const _UnavailableSetting({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ListTile(
      enabled: false,
      leading: Icon(icon, color: colors.onSurfaceVariant),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Text('قريباً', style: TextStyle(fontSize: 11)),
    );
  }
}

class _AboutDetail extends StatelessWidget {
  const _AboutDetail({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 19, color: colors.primary),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 3),
              Text(
                value,
                style: TextStyle(
                  fontSize: 12,
                  height: 1.5,
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
