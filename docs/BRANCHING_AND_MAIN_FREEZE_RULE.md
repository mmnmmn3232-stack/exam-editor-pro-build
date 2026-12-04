# Branch Isolation and Main-Branch Freeze Rule

**Status:** Active  
**Applies to:** `mmnmmn3232-stack/exam-editor-pro-build`

## 1. Main branch is the temporarily stable full-version baseline

The `main` branch currently represents the temporarily successful full version of Exam Editor Pro. It must remain intact while the initial/prototype version is being prepared for the upcoming exams.

## 2. Freeze rule for `main`

After this rule is recorded, do not make implementation changes on `main` during the initial-version work period. In particular:

- Do not edit, add, delete, or refactor application source files on `main`.
- Do not merge prototype changes into `main`.
- Do not run prototype build workflows from `main`.
- Do not use `main` as the working branch for fixes, experiments, or UI adjustments.
- Keep the current full-version code on `main` as the rollback/reference baseline.

This documentation commit records the freeze rule; it is not permission for further implementation changes on `main`.

## 3. Initial-version work must be isolated

All implementation changes needed for the initial/prototype version must be made on a separate working branch created from the agreed starting point. The working branch must not be confused with `main`, and all commits for prototype fixes must target that working branch only.

## 4. No automatic promotion to `main`

Do not merge, cherry-pick, or otherwise transfer prototype changes into `main` unless the user explicitly authorizes that action after the initial-version work and acceptance.

## 5. Build and release discipline

- Build and test the initial version from its dedicated working branch.
- Do not trigger a build from `main` as part of prototype work.
- Do not upload APK artifacts unless the user explicitly authorizes it.
- A successful prototype build does not change the frozen status of `main`.

## 6. Reopening the freeze

The freeze remains active until the user explicitly authorizes reopening `main` for full-version development or promotion of selected changes.
