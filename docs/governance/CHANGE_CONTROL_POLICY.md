# Change Control Policy

**Authority:** The repository owner is the sole authority for approving project scope and behavioral changes.

## 1. Scope is permission, not a suggestion

Every task must have an explicit approved scope before implementation. The scope identifies:
- intended outcome and acceptance criteria;
- files or exact paths permitted to change;
- prohibited areas and non-goals;
- whether dependent changes are permitted.

A technical dependency, cleanup opportunity, refactor, visual improvement, or perceived bug does not grant permission to expand scope.

## 2. No implicit authorization

The executor must not modify files outside the approved scope. If an out-of-scope change appears necessary:
1. stop before editing that file;
2. explain the reason, impact, and alternatives;
3. identify the exact additional paths;
4. wait for the repository owner's explicit approval.

Approval to fix one defect does not authorize unrelated changes, even in the same screen or module.

## 3. Required pre-commit review

Before every commit or push:
1. inspect the complete diff against the task's starting commit;
2. enumerate every changed path;
3. explain why each path changed and link it to an approved requirement;
4. reject or revert unrelated changes;
5. report the exact commit and CI run.

A successful build or test suite does not prove scope compliance.

## 4. Protected ownership boundaries

All repository paths are owner-reviewed through CODEOWNERS. Particularly sensitive shared surfaces include:
- application shell, localization, and global directionality;
- app theme and theme-mode propagation;
- home screen and bottom navigation;
- settings screen;
- exam editing, question management, paper formatting, export, and printing.

Changes to a sensitive surface require explicit path-level approval even when the change is described as a regression fix.

## 5. Pull-request scope gate

A pull request must:
- carry the owner-applied `owner-approved-scope` label;
- contain an `Approved-Paths:` section listing exact repository paths, one per line;
- change no path outside that list;
- receive the review required by repository branch protection.

The label is an approval marker, not a substitute for review. If the proposed scope changes after approval, the owner must remove and re-apply the label after reviewing the new scope.

## 6. Stop conditions

Stop and report instead of proceeding when:
- a required file is outside the approved scope;
- the diff contains unexplained changes;
- the task requires changing an acceptance criterion;
- a shared behavior changes unexpectedly;
- the available permissions cannot enforce a required protection.

## 7. Authority and release

No merge, PR creation, release, or acceptance is implied by implementation or CI success. The repository owner explicitly authorizes those actions.

## 8. Incident handling

For an unauthorized change:
1. stop further work;
2. identify the commit, path, and exact diff;
3. explain the likely impact;
4. propose the smallest safe revert or correction;
5. wait for owner direction before applying a corrective change.
