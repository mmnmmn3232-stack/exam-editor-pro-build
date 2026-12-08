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
        backgroundColor: colors.surface,
        appBar: AppBar(
          title: const Text('الإعدادات'),
          backgroundColor: colors.surface,
          surfaceTintColor: Colors.transparent,
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            children: [
              _introCard(context),
              const SizedBox(height: 24),
              _sectionHeading(context, icon: Icons.palette_outlined, title: 'المظهر والتخصيص', subtitle: 'اختر المظهر المناسب لك'),
              const SizedBox(height: 10),
              _appearanceCard(context),
              const SizedBox(height: 24),
              _sectionHeading(context, icon: Icons.backup_outlined, title: 'البيانات والنسخ الاحتياطي', subtitle: 'حماية بياناتك واستعادتها'),
              const SizedBox(height: 10),
              _backupCard(context),
              const SizedBox(height: 24),
              _sectionHeading(context, icon: Icons.support_agent_outlined, title: 'الدعم والمساعدة', subtitle: 'قنوات الملاحظات والمساعدة'),
              const SizedBox(height: 10),
              _supportCard(context),
              const SizedBox(height: 24),
              _sectionHeading(context, icon: Icons.info_outline, title: 'حول التطبيق', subtitle: 'معلومات التطبيق وحقوقه'),
              const SizedBox(height: 10),
              _aboutCard(context),
              const SizedBox(height: 18),
              Text(
                'جميع حقوق البناء والتصميم محفوظة للمبرمج / محمد عبدالحكيم العولقي 773729561',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                  height: 1.7,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _introCard(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: colors.outlineVariant.withValues(alpha: 0.55)),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: colors.secondaryContainer,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(Icons.edit_document, color: colors.onSecondaryContainer, size: 27),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('محرر الامتحانات', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text('إعدادات التطبيق ومعلوماته', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeading(BuildContext context, {required IconData icon, required String title, required String subtitle}) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      children: [
        Icon(icon, color: colors.primary, size: 21),
        const SizedBox(width: 9),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 2),
              Text(subtitle, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _sectionCard(BuildContext context, {required Widget child}) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: colors.outlineVariant.withValues(alpha: 0.5)),
      ),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
  }

  Widget _appearanceCard(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return _sectionCard(
      context,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: ValueListenableBuilder<ThemeMode>(
          valueListenable: AppTheme.mode,
          builder: (context, mode, _) {
            const options = <(ThemeMode, String, IconData)>[
              (ThemeMode.system, 'تلقائي', Icons.brightness_auto_outlined),
              (ThemeMode.light, 'فاتح', Icons.light_mode_outlined),
              (ThemeMode.dark, 'داكن', Icons.dark_mode_outlined),
            ];
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('وضع العرض', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 5),
                Text('يُطبّق الاختيار مباشرة ويُحفظ على جهازك.', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant)),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final option in options)
                      ChoiceChip(
                        key: ValueKey('theme-choice-${option.$1.name}'),
                        avatar: Icon(option.$3, size: 18),
                        label: Text(option.$2),
                        selected: mode == option.$1,
                        onSelected: (_) => AppTheme.setMode(option.$1),
                        showCheckmark: true,
                      ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _backupCard(BuildContext context) {
    return _sectionCard(
      context,
      child: Column(
        children: const [
          ListTile(
            leading: Icon(Icons.file_upload_outlined),
            title: Text('تصدير نسخة احتياطية'),
            subtitle: Text('غير متاح حالياً — يتطلب استكمال فحوص سلامة النسخة'),
            enabled: false,
          ),
          Divider(height: 1, indent: 16, endIndent: 16),
          ListTile(
            leading: Icon(Icons.file_download_outlined),
            title: Text('استيراد نسخة احتياطية'),
            subtitle: Text('غير متاح حالياً — يتطلب استكمال اختبارات الاستعادة'),
            enabled: false,
          ),
        ],
      ),
    );
  }

  Widget _supportCard(BuildContext context) {
    return _sectionCard(
      context,
      child: Column(
        children: const [
          ListTile(leading: Icon(Icons.rate_review_outlined), title: Text('إرسال ملاحظة'), subtitle: Text('قناة استقبال الملاحظات غير مفعّلة حالياً'), enabled: false),
          Divider(height: 1, indent: 16, endIndent: 16),
          ListTile(leading: Icon(Icons.report_problem_outlined), title: Text('إرسال شكوى'), subtitle: Text('قناة استقبال الشكاوى غير مفعّلة حالياً'), enabled: false),
          Divider(height: 1, indent: 16, endIndent: 16),
          ListTile(leading: Icon(Icons.bug_report_outlined), title: Text('الإبلاغ عن مشكلة'), enabled: false),
          Divider(height: 1, indent: 16, endIndent: 16),
          ListTile(leading: Icon(Icons.help_outline), title: Text('طلب مساعدة'), enabled: false),
        ],
      ),
    );
  }

  Widget _aboutCard(BuildContext context) {
    return _sectionCard(
      context,
      child: const ListTile(
        leading: Icon(Icons.info_outline),
        title: Text('محرر الامتحانات'),
        subtitle: Text('تطبيق لإنشاء وتحرير أوراق الامتحانات دون اتصال'),
      ),
    );
  }
}
