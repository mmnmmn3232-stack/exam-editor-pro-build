import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

/// Runtime-only diagnostic switches. Defaults preserve diagnostic C behavior.
class NoonDiagnosticConfig {
  static bool keepHiddenCreationFlow = true;
  static bool gaplessPlayback = true;
  static bool sampleArtworkEdgeColor = true;

  static bool logLifecycle = false;
  static bool logMemoryPressure = false;
  static bool logImageFrames = false;
  static bool logHomeRebuilds = false;

  static void log(String category, String message, {bool enabled = true}) {
    if (kDebugMode && enabled) {
      debugPrint('[NOON-DIAG][$category] $message');
    }
  }
}

class NoonDiagnosticsPage extends StatefulWidget {
  const NoonDiagnosticsPage({super.key});

  @override
  State<NoonDiagnosticsPage> createState() => _NoonDiagnosticsPageState();
}

class _NoonDiagnosticsPageState extends State<NoonDiagnosticsPage> {
  Widget _switchTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title, textAlign: TextAlign.right),
      subtitle: Text(subtitle, textAlign: TextAlign.right),
      value: value,
      onChanged: onChanged,
    );
  }

  void _change(VoidCallback action) => setState(action);

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('مختبر عزل NOON')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('مفاتيح العزل الفعلية', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Card(
              child: Column(children: [
                _switchTile(
                  title: 'Offstage ExamHomePage',
                  subtitle: 'إبقاء شاشة الإنشاء المخفية محمّلة في شجرة الواجهات.',
                  value: NoonDiagnosticConfig.keepHiddenCreationFlow,
                  onChanged: (v) => _change(() => NoonDiagnosticConfig.keepHiddenCreationFlow = v),
                ),
                const Divider(height: 1),
                _switchTile(
                  title: 'gaplessPlayback',
                  subtitle: 'الاحتفاظ بالإطار السابق أثناء تحميل إطار الصورة التالي. تشغيله هو سلوك C المرجعي.',
                  value: NoonDiagnosticConfig.gaplessPlayback,
                  onChanged: (v) => _change(() => NoonDiagnosticConfig.gaplessPlayback = v),
                ),
                const Divider(height: 1),
                _switchTile(
                  title: 'حساب لون حافة الصورة',
                  subtitle: 'تشغيل أو تجاوز FutureBuilder الذي يقرأ لون أسفل صورة الخلفية.',
                  value: NoonDiagnosticConfig.sampleArtworkEdgeColor,
                  onChanged: (v) => _change(() => NoonDiagnosticConfig.sampleArtworkEdgeColor = v),
                ),
              ]),
            ),
            const SizedBox(height: 20),
            Text('مفاتيح التسجيل التشخيصي', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Card(
              child: Column(children: [
                _switchTile(
                  title: 'دورة حياة التطبيق',
                  subtitle: 'تسجيل الانتقال إلى الخلفية والعودة.',
                  value: NoonDiagnosticConfig.logLifecycle,
                  onChanged: (v) => _change(() => NoonDiagnosticConfig.logLifecycle = v),
                ),
                const Divider(height: 1),
                _switchTile(
                  title: 'ضغط الذاكرة',
                  subtitle: 'تسجيل إشعار ضغط الذاكرة الوارد من النظام.',
                  value: NoonDiagnosticConfig.logMemoryPressure,
                  onChanged: (v) => _change(() => NoonDiagnosticConfig.logMemoryPressure = v),
                ),
                const Divider(height: 1),
                _switchTile(
                  title: 'إطارات الصورة',
                  subtitle: 'تسجيل وصول إطارات صورة الخلفية أثناء التحميل.',
                  value: NoonDiagnosticConfig.logImageFrames,
                  onChanged: (v) => _change(() => NoonDiagnosticConfig.logImageFrames = v),
                ),
                const Divider(height: 1),
                _switchTile(
                  title: 'إعادة بناء الرئيسية',
                  subtitle: 'تسجيل مرات بناء واجهة الرئيسية.',
                  value: NoonDiagnosticConfig.logHomeRebuilds,
                  onChanged: (v) => _change(() => NoonDiagnosticConfig.logHomeRebuilds = v),
                ),
              ]),
            ),
            const SizedBox(height: 12),
            Text(
              'التغييرات تطبّق عند الرجوع إلى الرئيسية. لا تتحكم هذه الصفحة في MaterialApp أو Snapshotting أو إعدادات Android الأصلية.',
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.right,
            ),
          ],
        ),
      ),
    );
  }
}
