# Diagnostic C — Material UI with gapless home artwork

## Purpose
Test whether retaining the last rendered image frame during image-provider/frame replacement prevents the home-artwork disappearance while keeping the Material UI app root unchanged.

## Baseline
Branch: `diagnostic/ab-material-ui`
Base commit: `a53e031f46509bedd2761cd8601f8f772521a211`
User-reported result: B reproduces the issue; A (Flutter Material control) does not.

## Single functional change
In `lib/features/home/noon_home_page.dart`, both responsive-layout instances of the home background `Image.asset` now set:
`gaplessPlayback: true`.

No changes to:
- Material UI app root, theme, localization, or compatibility setup
- Snapshotting or route transitions
- Image asset paths, dimensions, fit, alignment, or filtering
- Navigation bar, routes, settings, or other screens

## Interpretation
- If C no longer reproduces the issue, image-frame replacement/retention is implicated; this does not by itself prove Material UI is defective.
- If C still reproduces it, gapless frame retention alone is insufficient; continue isolating app lifecycle/snapshot behavior.
- Test only the same home-screen background/resume sequence used for A and B. Keep device, theme, app state, and steps identical.
