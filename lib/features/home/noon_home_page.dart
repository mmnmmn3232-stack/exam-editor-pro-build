// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../exams/exam_home_page.dart';
import '../settings/settings_page.dart';

const _noonNavy = Color(0xFF102B46);
const _noonGold = Color(0xFFC99A42);
const _noonCream = Color(0xFFFFF7EC);
const _noonMuted = Color(0xFF78818A);

class NoonHomePage extends StatelessWidget {
  const NoonHomePage({super.key});

  void _open(BuildContext context, Widget page) {
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));
  }

  void _comingSoon(BuildContext context, String section) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('قسم $section قيد التجهيز.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.dark,
          statusBarBrightness: Brightness.light,
          systemNavigationBarColor: _noonCream,
          systemNavigationBarIconBrightness: Brightness.dark,
        ),
        child: Scaffold(
        backgroundColor: _noonCream,
        body: SafeArea(
          bottom: false,
          child: Stack(
            children: [
              const Positioned.fill(child: _NoonBackdrop()),
              Column(
                children: [
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final compact = constraints.maxHeight < 900;
                        return SingleChildScrollView(
                          padding: EdgeInsets.fromLTRB(20, compact ? 8 : 14, 20, 14),
                          child: Column(
                            children: [
                              _TopActions(
                                onSettings: () => _open(context, const SettingsPage()),
                                onProfile: () => _comingSoon(context, 'الملف الشخصي'),
                              ),
                              SizedBox(height: compact ? 5 : 12),
                              const _NoonBrand(),
                              SizedBox(height: compact ? 18 : 28),
                              _PrimaryAction(
                                compact: compact,
                                onTap: () => _open(context, const ExamHomePage()),
                              ),
                              SizedBox(height: compact ? 14 : 20),
                              Directionality(
                                textDirection: TextDirection.ltr,
                                child: GridView.count(
                                crossAxisCount: 2,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                                childAspectRatio: compact ? 1.72 : 1.62,
                                children: [
                                  _SectionCard(
                                    compact: compact,
                                    icon: Icons.folder_rounded,
                                    title: 'امتحاناتي',
                                    subtitle: 'إدارة ومراجعة امتحاناتك',
                                    onTap: () => _open(context, const ExamHomePage()),
                                  ),
                                  _SectionCard(
                                    compact: compact,
                                    icon: Icons.dashboard_customize_outlined,
                                    title: 'قوالب جاهزة',
                                    subtitle: 'اختر من بين القوالب المتنوعة',
                                    onTap: () => _comingSoon(context, 'القوالب الجاهزة'),
                                  ),
                                  _SectionCard(
                                    compact: compact,
                                    icon: Icons.query_stats_rounded,
                                    title: 'تقارير الأداء',
                                    subtitle: 'تابع النتائج والإنجازات',
                                    onTap: () => _comingSoon(context, 'تقارير الأداء'),
                                  ),
                                  _SectionCard(
                                    compact: compact,
                                    icon: Icons.star_rounded,
                                    title: 'المفضلة',
                                    subtitle: 'احفظ ما يعجبك للوصول السريع',
                                    onTap: () => _comingSoon(context, 'المفضلة'),
                                  ),
                                ],
                              ),
                              ),
                              SizedBox(height: compact ? 16 : 22),
                              const _BrandFooter(),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  _BottomNavigation(
                    onHome: () {},
                    onHistory: () => _open(context, const ExamHomePage()),
                    onHelp: () => showDialog<void>(
                      context: context,
                      builder: (dialogContext) => Directionality(
                        textDirection: TextDirection.rtl,
                        child: AlertDialog(
                          title: const Text('المساعدة'),
                          content: const Text(
                            'مرحبًا بك في نُون. ابدأ بإنشاء امتحان جديد، '
                            'أو افتح امتحاناتك لمتابعة المستندات المحفوظة.',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(dialogContext),
                              child: const Text('حسنًا'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      ),
    );
  }
}

class _TopActions extends StatelessWidget {
  const _TopActions({required this.onSettings, required this.onProfile});

  final VoidCallback onSettings;
  final VoidCallback onProfile;

  @override
  Widget build(BuildContext context) {
    return Row(
      textDirection: TextDirection.ltr,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _RoundAction(icon: Icons.person_outline_rounded, onTap: onProfile),
        _RoundAction(icon: Icons.settings_outlined, onTap: onSettings),
      ],
    );
  }
}

class _RoundAction extends StatelessWidget {
  const _RoundAction({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.58),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 44,
          height: 44,
          child: Icon(icon, color: _noonNavy, size: 25),
        ),
      ),
    );
  }
}

class _NoonBrand extends StatelessWidget {
  const _NoonBrand();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 236,
              height: 154,
              decoration: BoxDecoration(
                border: Border.all(color: _noonGold.withValues(alpha: 0.12), width: 2),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(120),
                  bottom: Radius.circular(20),
                ),
              ),
            ),
            const Text(
              'نُون',
              style: TextStyle(
                fontSize: 88,
                height: 1.12,
                fontWeight: FontWeight.w900,
                color: _noonNavy,
                letterSpacing: -5,
              ),
            ),
            const Positioned(
              left: 34,
              bottom: 18,
              child: Icon(Icons.edit_rounded, color: _noonGold, size: 43),
            ),
          ],
        ),
        const SizedBox(height: 7),
        const Text(
          'كل امتحان يبدأ بفكرة.',
          style: TextStyle(
            color: _noonNavy,
            fontSize: 21,
            fontWeight: FontWeight.w600,
          ),
        ),
        Container(
          margin: const EdgeInsets.only(top: 12),
          width: 112,
          height: 3,
          decoration: BoxDecoration(
            color: _noonGold.withValues(alpha: 0.8),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ],
    );
  }
}

class _PrimaryAction extends StatelessWidget {
  const _PrimaryAction({required this.onTap, required this.compact});

  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: _noonNavy,
      borderRadius: BorderRadius.circular(30),
      elevation: 8,
      shadowColor: _noonNavy.withValues(alpha: 0.22),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(30),
        child: SizedBox(
          width: double.infinity,
          height: compact ? 178 : 214,
          child: Stack(
            children: [
              Positioned(
                left: -26,
                top: -45,
                child: Container(
                  width: 170,
                  height: 170,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white.withValues(alpha: 0.035), width: 22),
                  ),
                ),
              ),
              Positioned(
                right: -28,
                bottom: -76,
                child: Container(
                  width: 190,
                  height: 150,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white.withValues(alpha: 0.045), width: 18),
                    borderRadius: BorderRadius.circular(90),
                  ),
                ),
              ),
              Center(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                    Icon(Icons.fact_check_outlined, color: _noonCream, size: compact ? 38 : 48),
                    SizedBox(height: compact ? 4 : 12),
                    Text(
                      'إنشاء امتحان جديد',
                      style: TextStyle(color: Colors.white, fontSize: compact ? 20 : 25, fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'ابدأ بتصميم ورقتك بكل سهولة',
                      style: TextStyle(color: Colors.white.withValues(alpha: 0.62), fontSize: compact ? 11.5 : 15),
                    ),
                    SizedBox(height: compact ? 7 : 14),
                    Container(
                      width: compact ? 42 : 54,
                      height: compact ? 42 : 54,
                      decoration: const BoxDecoration(color: Color(0xFFE9C27B), shape: BoxShape.circle),
                      child: Icon(Icons.arrow_forward_rounded, color: _noonNavy, size: compact ? 24 : 30),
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
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.compact,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final bool compact;
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFFFFAF3).withValues(alpha: 0.94),
      borderRadius: BorderRadius.circular(26),
      elevation: 2,
      shadowColor: _noonNavy.withValues(alpha: 0.10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(26),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: _noonNavy, size: compact ? 26 : 32),
              SizedBox(height: compact ? 3 : 5),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(color: _noonNavy, fontSize: compact ? 15 : 17, fontWeight: FontWeight.w800),
              ),
              SizedBox(height: compact ? 2 : 3),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: const Color(0xFF68717B), fontSize: compact ? 10 : 11.5),
              ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BrandFooter extends StatelessWidget {
  const _BrandFooter();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(child: Container(height: 1, color: _noonGold.withValues(alpha: 0.48))),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Icon(Icons.diamond_rounded, color: _noonGold, size: 13),
            ),
            Expanded(child: Container(height: 1, color: _noonGold.withValues(alpha: 0.48))),
          ],
        ),
        const SizedBox(height: 7),
        const Text(
          'بالعلم نرتقي .. وبالكتابة نبدع',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: _noonNavy,
            fontSize: 15,
            fontWeight: FontWeight.w500,
            height: 1.2,
          ),
        ),
      ],
    );
  }
}

class _BottomNavigation extends StatelessWidget {
  const _BottomNavigation({
    required this.onHome,
    required this.onHistory,
    required this.onHelp,
  });

  final VoidCallback onHome;
  final VoidCallback onHistory;
  final VoidCallback onHelp;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(12, 10, 12, MediaQuery.paddingOf(context).bottom + 12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFCF7).withValues(alpha: 0.98),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        boxShadow: [
          BoxShadow(color: _noonNavy.withValues(alpha: 0.08), blurRadius: 18, offset: const Offset(0, -5)),
        ],
      ),
      child: Row(
        textDirection: TextDirection.ltr,
        children: [
          Expanded(child: _NavItem(icon: Icons.home_rounded, label: 'الرئيسية', active: true, onTap: onHome)),
          Expanded(child: _NavItem(icon: Icons.history_rounded, label: 'السجل', onTap: onHistory)),
          Expanded(child: _NavItem(icon: Icons.menu_book_rounded, label: 'المساعدة', onTap: onHelp)),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.active = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final color = active ? _noonGold : _noonMuted;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(color: color, fontWeight: active ? FontWeight.w800 : FontWeight.w500, fontSize: 13)),
            const SizedBox(height: 5),
            Container(
              height: 3,
              width: active ? 58 : 0,
              decoration: BoxDecoration(color: _noonGold, borderRadius: BorderRadius.circular(4)),
            ),
          ],
        ),
      ),
    );
  }
}

class _NoonBackdrop extends StatelessWidget {
  const _NoonBackdrop();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _NoonBackdropPainter());
  }
}

class _NoonBackdropPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.stroke..strokeWidth = 2;
    paint.color = _noonGold.withValues(alpha: 0.07);
    final rect = Rect.fromCenter(
      center: Offset(size.width / 2, size.height * 0.25),
      width: size.width * 0.66,
      height: size.height * 0.42,
    );
    final arch = Path()
      ..moveTo(rect.left, rect.bottom)
      ..lineTo(rect.left, rect.top + rect.width * 0.34)
      ..quadraticBezierTo(rect.center.dx, rect.top - rect.width * 0.18, rect.right, rect.top + rect.width * 0.34)
      ..lineTo(rect.right, rect.bottom);
    canvas.drawPath(arch, paint);
    paint.strokeWidth = 1;
    final side = Path()
      ..moveTo(0, size.height * 0.28)
      ..quadraticBezierTo(size.width * 0.12, size.height * 0.22, 0, size.height * 0.12)
      ..moveTo(size.width, size.height * 0.28)
      ..quadraticBezierTo(size.width * 0.88, size.height * 0.22, size.width, size.height * 0.12);
    canvas.drawPath(side, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
