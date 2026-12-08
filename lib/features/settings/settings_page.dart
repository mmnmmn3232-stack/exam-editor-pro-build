import 'package:material_ui/material_ui.dart';

import '../../app/app_theme.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedMode = AppTheme.mode.value;
    final brightness = selectedMode == AppTheme.darkMode
        ? Brightness.dark
        : selectedMode == AppTheme.lightMode
            ? Brightness.light
            : MediaQuery.platformBrightnessOf(context);
    final settingsTheme = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF102B46),
        brightness: brightness,
      ),
      fontFamily: 'Arial',
      scaffoldBackgroundColor:
          brightness == Brightness.light ? const Color(0xFFFFF7EC) : null,
      appBarTheme: const AppBarTheme(centerTitle: false),
    );
    return Theme(
      data: settingsTheme,
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('الإعدادات'),
          ),
          body: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                  children: [
                    Text(
                      'خصص تجربة التطبيق',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                    ),
                    const SizedBox(height: 24),
                    _SectionHeading(
                      title: 'المظهر والتخصيص',
                      icon: Icons.palette_outlined,
                    ),
                    const SizedBox(height: 10),
                    _SettingsCard(
                      child: ValueListenableBuilder<dynamic>(
                        valueListenable: AppTheme.mode,
                        builder: (context, mode, _) => Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              'مظهر التطبيق',
                              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'اختر طريقة عرض التطبيق. يُطبّق التغيير مباشرة ويُحفظ على جهازك.',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                                    height: 1.5,
                                  ),
                            ),
                            const SizedBox(height: 16),
                            _ThemeChoice(
                              title: 'تلقائي',
                              subtitle: 'حسب إعدادات مظهر الجهاز',
                              icon: Icons.brightness_auto_outlined,
                              selected: mode == AppTheme.systemMode,
                              onTap: () => AppTheme.setMode(AppTheme.systemMode),
                            ),
                            const SizedBox(height: 8),
                            _ThemeChoice(
                              title: 'فاتح',
                              subtitle: 'استخدام المظهر الفاتح',
                              icon: Icons.light_mode_outlined,
                              selected: mode == AppTheme.lightMode,
                              onTap: () => AppTheme.setMode(AppTheme.lightMode),
                            ),
                            const SizedBox(height: 8),
                            _ThemeChoice(
                              title: 'داكن',
                              subtitle: 'استخدام المظهر الداكن',
                              icon: Icons.dark_mode_outlined,
                              selected: mode == AppTheme.darkMode,
                              onTap: () => AppTheme.setMode(AppTheme.darkMode),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 26),
                    _SectionHeading(
                      title: 'البيانات والنسخ الاحتياطي',
                      icon: Icons.storage_outlined,
                    ),
                    const SizedBox(height: 10),
                    _SettingsCard(
                      child: Column(
                        children: const [
                          _UnavailableSetting(
                            icon: Icons.file_upload_outlined,
                            title: 'تصدير نسخة احتياطية',
                            subtitle: 'حفظ نسخة من بيانات وامتحانات التطبيق',
                          ),
                          _SettingsDivider(),
                          _UnavailableSetting(
                            icon: Icons.file_download_outlined,
                            title: 'استيراد نسخة احتياطية',
                            subtitle: 'استعادة البيانات من ملف نسخة احتياطية',
                          ),
                          SizedBox(height: 8),
                          _StatusNote(
                            icon: Icons.info_outline,
                            text: 'وظائف النسخ الاحتياطي غير متاحة حالياً.',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 26),
                    _SectionHeading(
                      title: 'الدعم والمساعدة',
                      icon: Icons.support_agent_outlined,
                    ),
                    const SizedBox(height: 10),
                    _SettingsCard(
                      child: Column(
                        children: const [
                          _UnavailableSetting(
                            icon: Icons.lightbulb_outline,
                            title: 'إرسال ملاحظة',
                            subtitle: 'مشاركة اقتراح أو فكرة لتطوير التطبيق',
                          ),
                          _SettingsDivider(),
                          _UnavailableSetting(
                            icon: Icons.report_problem_outlined,
                            title: 'إرسال شكوى',
                            subtitle: 'إبلاغنا عن تجربة أو مشكلة',
                          ),
                          _SettingsDivider(),
                          _UnavailableSetting(
                            icon: Icons.bug_report_outlined,
                            title: 'الإبلاغ عن مشكلة',
                            subtitle: 'توضيح خلل واجهته أثناء استخدام التطبيق',
                          ),
                          _SettingsDivider(),
                          _UnavailableSetting(
                            icon: Icons.help_outline,
                            title: 'طلب مساعدة',
                            subtitle: 'الحصول على إرشادات حول استخدام التطبيق',
                          ),
                          SizedBox(height: 8),
                          _StatusNote(
                            icon: Icons.info_outline,
                            text: 'قنوات التواصل والإرسال قيد التجهيز.',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 26),
                    _SectionHeading(
                      title: 'حول التطبيق',
                      icon: Icons.info_outline,
                    ),
                    const SizedBox(height: 10),
                    _SettingsCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 52,
                                height: 52,
                                decoration: BoxDecoration(
                                  color: Theme.of(context).colorScheme.primaryContainer,
                                  borderRadius: BorderRadius.circular(17),
                                ),
                                child: Icon(
                                  Icons.edit_document,
                                  size: 27,
                                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                                ),
                              ),
                              const SizedBox(width: 14),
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
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 18),
                            child: _SettingsDivider(),
                          ),
                          const _AboutDetail(
                            icon: Icons.info_outline,
                            label: 'معلومات التطبيق',
                            value: 'تطبيق لإنشاء وتحرير أوراق الامتحانات دون اتصال',
                          ),
                          const SizedBox(height: 16),
                          const _AboutDetail(
                            icon: Icons.tag_outlined,
                            label: 'الإصدار',
                            value: '0.1.0+1',
                          ),
                          const SizedBox(height: 16),
                          const _AboutDetail(
                            icon: Icons.copyright_outlined,
                            label: 'حقوق التطبيق',
                            value:
                                'جميع حقوق البناء والتصميم محفوظة للمبرمج / محمد عبدالحكيم العولقي 773729561',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.title, required this.icon});

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      children: [
        Icon(icon, size: 20, color: colors.primary),
        const SizedBox(width: 10),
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
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: colors.outlineVariant.withValues(alpha: 0.55)),
      ),
      child: child,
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
      color: selected ? colors.secondaryContainer : colors.surface,
      borderRadius: BorderRadius.circular(17),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(17),
        child: Container(
          constraints: const BoxConstraints(minHeight: 68),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(17),
            border: Border.all(
              color: selected ? colors.primary : colors.outlineVariant.withValues(alpha: 0.65),
              width: selected ? 1.4 : 0.8,
            ),
          ),
          child: Row(
            children: [
              Icon(
                icon,
                size: 22,
                color: selected ? colors.primary : colors.onSurfaceVariant,
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                selected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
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
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, size: 22, color: colors.onSurfaceVariant),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            'غير متاح',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: colors.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}

class _SettingsDivider extends StatelessWidget {
  const _SettingsDivider();

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 1,
      thickness: 0.7,
      color: Theme.of(context).colorScheme.outlineVariant.withValues(alpha: 0.55),
    );
  }
}

class _StatusNote extends StatelessWidget {
  const _StatusNote({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      children: [
        Icon(icon, size: 15, color: colors.onSurfaceVariant),
        const SizedBox(width: 7),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
          ),
        ),
      ],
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
        const SizedBox(width: 11),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Text(
                value,
                style: TextStyle(
                  fontSize: 12,
                  height: 1.55,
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
