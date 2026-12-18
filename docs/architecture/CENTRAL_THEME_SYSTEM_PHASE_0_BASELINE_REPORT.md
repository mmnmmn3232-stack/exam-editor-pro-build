# NOON Central Theme System — Phase 0 Baseline Closure Report

**Date:** 2026-12-19  
**Status:** Phase 0 closure approved by the user — 2026-12-19  
**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Working branch:** `feature/central-theme-system`  
**Approved reference:** Run #1967 — `217a9cb4169d6d64522e8ecfdbcd16417408a039`

---

## 1. Executive conclusion

The Phase 0 baseline outputs are evidenced sufficiently to recommend **closing Phase 0**, subject to the user's review and explicit approval.

The baseline is reproducible at the repository and CI level: the working branch is based directly on the approved #1967 reference; the CI workflow pins Flutter 3.50.3; the official Flutter release manifest maps that exact SDK revision to Dart 3.14.3; dependency resolution, analysis, all 73 tests, release APK build, and artifact upload passed in run #2095; and the user installed and tested that APK on a phone without encountering a problem.

The visual reference set has also been received and catalogued. It is suitable for qualitative UI comparison, with a resolution limitation noted below.

**This report does not claim that the theme system has been implemented, that a technical audit has been completed, or that every screen/state has undergone exhaustive manual testing.** Phase 1 has not started. No application source files or dependency versions have been changed.

## 2. Reference and branch integrity

- Reference commit #1967: `217a9cb4169d6d64522e8ecfdbcd16417408a039`.
- Reference CI run: [#1967](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49396762311).
- Working branch: `feature/central-theme-system`.
- Latest branch HEAD at report preparation: `bd77b2ba57403379a6b4bfadb7f03aa92d7fd8ec`.
- Comparison: [#1967...feature branch HEAD](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/compare/217a9cb4169d6d64522e8ecfdbcd16417408a039...bd77b2ba57403379a6b4bfadb7f03aa92d7fd8ec).
- GitHub reports: `ahead_by=13`, `behind_by=0`; merge base equals the approved #1967 SHA.
- The only changed paths in this comparison are:
  1. `.github/workflows/flutter-ci.yml`
  2. `docs/architecture/CENTRAL_THEME_SYSTEM_EXECUTION_PLAN.md`
  3. `docs/architecture/CENTRAL_THEME_SYSTEM_PROGRESS.md`
- No application source, `pubspec.yaml`, or `pubspec.lock` differences are present in the comparison.
- `main` and #1967 remain untouched.

## 3. Toolchain baseline

| Item | Verified value | Evidence quality |
|---|---|---|
| Flutter channel | stable | CI workflow setup input |
| Flutter version | 3.50.3 | CI workflow setup input and run #2095 |
| Flutter framework revision | `493b58a7f990b9f69491a0116208c713946ece77` | CI setup/cache evidence; matches official release manifest |
| Runner architecture | X64 | CI workflow setup input |
| Dart SDK | 3.14.3 | Official Flutter release manifest maps Flutter 3.50.3 and the exact framework revision above to Dart 3.14.3 |
| Android compile SDK | 36 | CI setup step |
| Android scaffold | Generated during CI | CI step; Android scaffold is not checked into the reference tree |

**Dart evidence qualification:** The #2095 job log did not print a direct `dart --version` line. The exact Dart version is established from the official Flutter release manifest, which identifies Flutter 3.50.3, framework hash `493b58a7f990b9f69491a0116208c713946ece77`, and bundled Dart SDK `3.14.3`. This is authoritative release-to-SDK mapping, not a captured runtime command output. See the [official Flutter release manifest](https://storage.googleapis.com/flutter_infra_release/releases/releases_linux.json) and [Flutter SDK archive documentation](https://docs.flutter.dev/install/archive).

## 4. CI and build verification

### Reference run #1967

- Status: success.
- Flutter: 3.50.3; framework revision as recorded above.
- Analyze: no issues found.
- Tests: 73 passed.
- Release APK: build succeeded; reported size 74.4 MB.
- Artifact: `noon-release-apk`, ID `16812807089`.
- SHA-256: `4936d1d4b674d0c66aea0791304af5c087e24a7b9f8c3efcb495bc6b3121f6b8`.

### Development branch run #2095

- [GitHub Actions run #2095](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/50407795441).
- Run ID: `50407795441`; conclusion: success.
- Tested commit: `fe4be644cb2baa3437e32b0cb88542de015c8a8b`.
- Branch: `feature/central-theme-system`.
- Dependency resolution: passed.
- Analyze: `No issues found!`.
- Tests: 73 passed.
- Release APK: built successfully; reported size 74.9 MB.
- Artifact: `noon-release-apk`, ID `17276106548`.
- Artifact SHA-256: `df1a468f9d881f8d468cc07bd5953c9e703fa7474b9bd9bd11f0a3c4f95e1b3d`.
- Artifact URL: [Download from run #2095](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/50407795441/artifacts/17276106548).

The build emitted Kotlin Gradle Plugin notices for `file_picker` and `share_plus`, Java source/target 8 obsolete-option warnings, and a Node.js 20 deprecation notice from the artifact action. They did not fail CI. They are audit observations, not authorization to upgrade dependencies.

## 5. Device verification

The user explicitly confirmed that the #2095 APK was installed and tested on their phone and that no problem was encountered during that test.

This is recorded as successful **user-reported device validation**. The user did not provide a detailed test script, duration, or exhaustive screen/state coverage. Accordingly, this report does not claim exhaustive manual acceptance or pixel-perfect visual verification.

## 6. Visual reference baseline

The user supplied a 20-page PDF of UI captures:

- Pages 1–10: Light mode.
- Pages 11–20: Dark mode.
- Captured areas include Home, Settings, My Exams, My Tests, question management, question editor, exam sheet formatting/settings, and exam preview.
- The available rendered captures are approximately 512×1024 pixels.
- They support qualitative comparison of layout, hierarchy, colors, and component behavior; they are not sufficient for strict pixel-level comparison.
- The PDF does not cryptographically identify the APK or source commit from which each screenshot was captured.

## 7. Protected decisions and scope

The following constraints remain active:

- Preserve `allowSnapshotting: false` on the six currently protected navigation routes.
- Do not extend that safeguard automatically to the intermediate PDF launcher route.
- Preserve the original bottom navigation.
- Keep the exam template, exam document layout, and printing pipeline independent and protected.
- Do not modify logo or watermark source assets.
- Keep storage, databases, document-system contracts, the seven engines, and the five systems outside this workstream and paused.
- Do not open or modify the protected image-delay investigation file without explicit permission.
- Do not modify `main` or the approved #1967 reference.
- No application-code changes or dependency upgrades are authorized at this stage.

## 8. Phase 0 acceptance matrix

| Phase 0 requirement | Result | Evidence |
|---|---|---|
| Fix approved reference commit | Passed | #1967 SHA recorded |
| Verify independent branch ancestry | Passed | Git comparison; merge base is #1967 |
| Verify source isolation | Passed | Only CI workflow and two project documents differ |
| Record Flutter version | Passed | Flutter 3.50.3 pinned in CI |
| Record Dart version | Passed with provenance qualification | Official manifest maps exact Flutter release/revision to Dart 3.14.3; no direct runtime print in CI log |
| Review build setup | Passed | CI workflow and successful run #2095 |
| Produce baseline build | Passed | Release APK artifact from #2095 |
| Save visual references | Passed with resolution/source limitations | User's 20-page PDF |
| Verify phone installation/use | Passed (user-reported) | User tested #2095 and reported no issue |
| Preserve protected scope | Passed at inspected branch comparison | No application/dependency changes; explicit constraints retained |

## 9. Limitations and items deferred to later phases

1. CI logs do not contain a direct `dart --version` print. The Dart version is established by the official release manifest mapping, as explained above. Adding a dedicated version-print step is not necessary to identify the bundled SDK and is not proposed as a new workflow change.
2. User phone testing is recorded as reported, but the exact test coverage is unspecified.
3. The supplied visual captures are suitable for qualitative comparison, not pixel-perfect golden baselines.
4. No technical audit, UX/accessibility audit, design-token specification, implementation, migration, or theme-system testing has begun. These belong to later phases.
5. The warnings noted in CI should be assessed during the technical audit; they do not justify unapproved dependency changes now.

## 10. Recommendation and approval gate

**Recommendation:** Approve Phase 0 as complete based on the evidence and qualifications in this report.

**Current formal status:** The user explicitly approved closing Phase 0 and proceeding to Phase 1 on 2026-12-19. Phase 0 is therefore **closed**. Phase 1 has started as a read-only technical audit. No application source or dependency files are authorized to change. The approved execution plan and protected-scope constraints remain unchanged.

The Phase 1 audit must produce findings, a risk register, dependency compatibility analysis, and file-specific migration proposal. These must be presented for review before any implementation is considered.


## 11. User approval record

- **Approval date:** 2026-12-19.
- **Decision:** The user explicitly approved Phase 0 closure and authorized proceeding to Phase 1.
- **Resulting status:** Phase 0 closed; Phase 1 started in read-only audit mode.
- **Implementation authorization:** Not granted. No application source, dependency, or protected-scope files may be changed under this approval.
