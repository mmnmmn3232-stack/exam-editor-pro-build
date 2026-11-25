# Font inventory

All 12 font files were extracted from the uploaded decompiled APK archive; no external font source was used.

| File | Internal font family |
|---|---|
| `aldewantom.ttf` | UKIJ Diwani Tom arabic |
| `arial.ttf` | Arial |
| `font.ttf` | mohammad bold art 1 |
| `font700.ttf` | JF Flat |
| `g4_5899792387474983077.ttf` | Sultan_bold/ghayaty2020 |
| `nasa_n.ttf` | Mohammad Head |
| `nasa_soft154.ttf` | Andalus |
| `nasa_soft160.ttf` | Noto Kufi Arabic (header font match) |
| `nasa_soft44.ttf` | mohammad bold art 1 |
| `nasa_soft55.ttf` | Ara Alharbi Syria-Alqusair |
| `s4_5904295987102353672.ttf` | Sultan_medium/ghayaty2020 |
| `u4_5899792387474983078.ttf` | Sultan bold |

## Header font registration

`lib/widgets/exam_paper_template.dart` already requests the Flutter family `NotoKufiArabic`. The APK contains `assets/fonts/nasa_soft160.ttf`, whose internal font family is `Noto Kufi Arabic`. The included `pubspec.yaml` registers that exact file under the requested family name and includes the full fonts directory as assets.

## Apply to repository

Copy the `assets/fonts/` directory into the repository root, then replace the repository's `pubspec.yaml` with the included version (it preserves the existing dependencies and adds font assets/registration). Run `flutter pub get` and rebuild.