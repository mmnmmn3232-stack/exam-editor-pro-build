# Home artwork lifecycle A/B diagnostic

Both diagnostic branches start from `a989416598cef430f9240ae85f850f6f87bb2e42`.

- `diagnostic/ab-flutter-material`: Flutter SDK Material root, theme types, and home subtree.
- `diagnostic/ab-material-ui`: migrated `material_ui` root and home subtree unchanged.

The test target is only Android background/resume behavior of the home artwork. Do not use exam creation, exam/test routes, or Settings in the Flutter control build: those screens remain outside this isolated comparison. The original home bottom navigation remains in the home page; navigation actions are not part of this test.

Shared inputs: same artwork assets, home layout source apart from import type, image widget/loading path, snapshotting defaults, Flutter stable CI channel, Android build settings, and dependency lockfile. The Flutter control excludes the offstage creation-flow widget because that screen is implemented with the migrated Material library and would introduce an incompatible subtree under Flutter MaterialApp.

A build or runtime failure is a result to investigate, not grounds to silently alter one side. Compare device, OS, app lifecycle sequence, memory pressure conditions, and repeated trials before attributing any difference to the Material migration.
