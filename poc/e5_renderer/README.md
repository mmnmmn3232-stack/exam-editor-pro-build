# E5 Chemistry Renderer PoC

Isolated Phase 2 technology evaluation. This project is deliberately separate
from the production app so its Dart SDK and candidate dependencies do not
silently raise the production app's minimum SDK or select a renderer.

## Candidates

- Incumbent: flutter_math_fork 0.7.4.
- Challenger: val_latex_flutter 0.1.4 / val_latex core.

## Scope

This PoC evaluates formula/equation rendering only. It does not replace the
C1-C4 canonical typed models, parsing/editing contracts, validation engine,
document state, persistence, or PDF/print system.

## Run

```sh
flutter pub get
flutter test
flutter create --platforms=android .
flutter build apk --release
```

No production dependency adoption is implied. Record Android build, parser,
layout, RTL, offline, performance, APK-size and PDF evidence separately.
