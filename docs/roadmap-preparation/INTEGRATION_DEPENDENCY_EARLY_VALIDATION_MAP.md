# Integration Dependency & Early Validation Map — NOON Roadmap Preparation (Stage G)

- **Status:** Owner-approved Stage G output; planning analysis only.
- **Controlling method:** `NOON_ROADMAP_PREPARATION.md` §G, blob `8d60c13f260fc53ca032660fd59e968f7aa42bbc`.
- **Work-package baseline:** 22 WPs in `WORK_PACKAGE_REGISTER.md`, blob `6f3d854e96df096f909dbc4eb66855e49eff537e`.
- **Architecture authority:** Approved V5, blob `cabce9176060b4799c65f2238844fc544d2251cb`.
- **Purpose:** Identify contracts and cross-WP boundaries whose proof must begin early to avoid architectural rework. “Early validation” does not mean completing all integrations before component maturity or postponing every integration to Phase 4.

## 1. Early contracts and integration boundaries

| Contract / boundary | Participating WPs | Early proof required | What can proceed in parallel / what is deferred |
|---|---|---|---|
| Canonical document and acceptance authority | SYS-DC-WP-001 with E1–E7 | One authoritative Core acceptance decision for a complete candidate; engine owners validate their own semantics; rejected candidates never become canonical; accepted snapshot corresponds to the exact candidate/revision validated. | Build Core orchestration and engine validators incrementally. Do not require all seven engines to be complete before testing one vertical slice. |
| Command lifecycle and acceptance | SYS-CH-WP-001 + SYS-DC-WP-001 | Separate user/ViewModel intent from document commands; distinguish command execution from Core acceptance; cancellation/rejection leaves no partial canonical state. | Command types and UI actions can be developed in parallel. Prove at least one accepted, rejected and cancelled path early. |
| Acceptance versus durable commit | SYS-DC-WP-001 + SYS-PER-WP-001 | Bind the acceptance evidence to the candidate identity, document identity and revision; persist only the accepted state; define conflict/CAS behavior and failure outcomes. | Storage schema, transaction and recovery work can proceed while Core contracts mature. Full save acceptance needs the joint contract. |
| Commit, result delivery and history publication | SYS-PER-WP-001 + SYS-CH-WP-001 | Define when a change is durably committed, when result delivery is complete, and when History may publish; avoid reporting success or publishing History before required persistence obligations are satisfied. | Implement transaction and delivery mechanisms independently where interfaces are stable. Full lifecycle proof is a joint integration. |
| Asset identity and persistence | E6-WP-001 + SYS-PER-WP-001 | AssetId independent of path; E6 owns metadata/references/lifecycle; Persistence owns physical storage/backup; referenced assets are not silently deleted; restore preserves references and integrity. | Asset identity and storage mechanics can be developed in parallel. Defer broad asset-type coverage, not the identity/reference contract. |
| Page geometry, text measurement and pagination | E1-WP-001 + E2-WP-001 + SYS-PF-WP-001 | E1 owns page-space/coordinates; E2 owns technology-neutral text semantics, shaping and measurement; Page Flow owns distribution, overflow and continuation. No ownership leakage between them. | Develop each engine independently. Early proof needs representative text/page cases and a stable measurement interface, not complete E1/E2 feature sets. |
| Framework-specific text measurement adapter | E2-WP-001 + replaceable Infrastructure adapter | Flutter-specific types do not leak into canonical E2 Domain contracts; measurement adapter can be replaced without changing semantic text representation. | Adapter implementation can evolve independently once the interface is agreed. |
| Question identity and page distribution | E7-WP-001 + SYS-PF-WP-001 | Question identity, parts, order and continuation remain stable through reflow and multi-page distribution; no content duplication or loss. | Page Flow general rules can start before full E7 completion. Defer broad edge-case coverage until representative question structures are available. |
| Math/geometry/chemistry content in Page Flow | E3/E4/E5-WP-001 + SYS-PF-WP-001 | Each content owner provides the layout/measurement semantics Page Flow consumes; Page Flow must not recreate domain rules. | Generic pagination proceeds independently. Specialized integration is conditional on each content type and its feasibility gate. |
| Asset references through question editing | E6-WP-001 + E7-WP-001 | Editing/reordering a question preserves AssetId and references; ownership remains split between question semantics and asset lifecycle. | Model and asset work proceed in parallel; prove combined edit/save/restore path early. |
| Teacher operations and reversible changes | TCH-WP-001 + E2/E6/E7 + SYS-CH-WP-001 + SYS-DC-WP-001 | Image edit preserves asset identity; question move moves the complete logical question; text enlargement affects only selected span; changes pass Core and are reversible where required. | Build each teacher operation independently by owning domain. Do not block image/text features on completion of all E7 functionality. |
| PDF import/extraction boundary | SYS-PDF-WP-001 / Import + E6-WP-001 + SYS-PER-WP-001 + SYS-DC-WP-001 | PDF owns file selection/parsing/page extraction and transformation; E6 owns resulting asset identity; Persistence stores/retrieves; Core accepts resulting document. Preserve page order and references. | Parsing/extraction can proceed before storage integration. Durable import acceptance requires the combined path. |
| PDF output/print boundary | SYS-PDF-WP-001 / Output + SYS-DC-WP-001 + SYS-PF-WP-001 + E1/E2/E6 | Output consumes one stable accepted snapshot; page distribution, geometry, text and referenced assets must correspond to that same snapshot. Output must not create implicit save or History transitions. | PDF renderer and platform handoff can be built in parallel with engines. Defer exhaustive printer/vendor/device coverage, not snapshot/resource consistency. |
| Preview versus final output | E7-WP-003 + SYS-PF-WP-001 + SYS-PDF-WP-001 | First-page, second-page and final-paper previews have defined semantics; final-paper preview corresponds to composed output and actual pagination. | Preview UI and output engine can proceed in parallel; validate equivalence at integration. |
| Protected template versus app theme | TPL-WP-001 + E1-WP-001 + UI-WP-001 + SYS-PDF-WP-001 | Template/page settings remain document/print concerns; Light/Dark/System app theme does not mutate page geometry, protected template, paper content or PDF output. | UI-first and template work can run independently. Defer full cross-device visual matrix until representative end-to-end paths exist. |
| License state versus exam data | SYS-PER-WP-001 + INF-LIC-WP-001 | Exam data ownership/survival is independent of entitlement: Trial expiry becomes read-only without deletion; Pro expiry falls back to Base. | Prove the separation early using a bounded entitlement transition. Full License Center/admin dashboard can be developed separately. |
| Secure release and Android update | INF-REL-WP-001 + Android platform | Policy authenticity/freshness, APK hash/package/signature checks, signing continuity, user-consented installer handoff, post-install version verification and data-preserving failure/recovery. | Release policy service and app UX can be developed in parallel. Device install/upgrade/failure proof is required before the first public APK. |
| Legacy parity evidence | LEG-WP-001 / L1 and L2 + relevant engine/system WPs | L1 records impact/adaptation; L2 compares actual workflows and acceptance. Evidence must be attributed to the owner of each behavior. | L1 and L2 can start in parallel. Defer scenarios that lack a comparable implementation, but retain them as explicit evidence gaps. |

## 2. Shared early-validation matrix

This matrix is cross-cutting validation coordination, not an additional Work Package. GOV-WP-001 coordinates evidence for the Phase 2 exit review; each component owner remains responsible for its own behavior and proof.

| Shared validation scenario | Participants | Required proof / acceptance question |
|---|---|---|
| Candidate creation and rejection | E1/E2/E6/E7 + Core + CH | Is the candidate identified and validated as a whole? Does rejection leave canonical state and History unchanged? |
| Durable save and restore | Core + CH + Persistence + E6 | Does the accepted revision restore with stable document identity, asset IDs, references and integrity? Are conflicts/failures explicit? |
| Undo/redo and compound operations | CH + Core + owning engine | Do only accepted committed changes enter History? Are compound question/asset/text changes reversible without identity loss? |
| Multi-page distribution | E1/E2/E7 + Page Flow; E3/E4/E5/E6 when applicable | Is content preserved without duplication/loss? Are question identity, ordering and continuation stable at page boundaries? |
| Final PDF and print | Core + Page Flow + E1/E2/E6 + PDF | Does the output represent one accepted snapshot and its matching page layout/assets? Are fonts, RTL/LTR direction, geometry and resources preserved? |
| PDF import | PDF Import + E6 + Persistence + Core | Does the imported document preserve selected page order and create stable asset references that survive save/restore and Core acceptance? |
| Table and grade behavior | E7-WP-002/003 + Page Flow + PDF | Do grades remain attached to logical question identity? Are previews and final output consistent? Are MS-040/071/072/073 kept unresolved where relevant? |
| Protected template and theme isolation | TPL + UI + E1 + PDF | Does changing app theme leave paper template, geometry and final PDF unchanged? |
| Teacher acceptance | TCH + E2/E6/E7 + CH/Core/Persistence | Do the three teacher operations preserve domain identity, save/restore and applicable reversibility? |
| Release/update lifecycle | INF-REL + Android platform | Are policy and package integrity checked, consent honored, installed version verified, and user data preserved on failure? |
| License transition and data survival | INF-LIC + Persistence | Does entitlement expiry change access level without deleting exam data or breaking Base access? |
| Legacy parity | LEG-L2 + relevant WP owners | Does each claimed parity result have a comparable scenario, exact evidence and explicit uncovered cases? |

## 3. Open contractual questions requiring explicit treatment

These are unresolved proof/design questions, not permission to invent implementation decisions:

1. **PDF during uncertain commit:** Define safe output behavior when a document operation is `COMMIT_INDETERMINATE` or History publication is pending. Do not silently select an unverified revision.
2. **Crash between acceptance and persistence:** Define recovery when the process stops before Core acceptance, or after acceptance evidence but before durable Commit.
3. **Commit and delivery obligations:** Define recovery/reconciliation if interruption occurs between durable Commit, result delivery and History publication.
4. **Database/filesystem consistency:** Define observable integrity and recovery when document database state and external asset storage do not complete atomically as one global transaction. Do not assume global atomicity.
5. **Snapshot/resource identity:** Define how the output process proves that the assets it renders are the assets referenced by the exact accepted snapshot.
6. **Measurement reproducibility:** Define the required tolerance and reference corpus for Arabic, English and mixed-direction text across editor, pagination and PDF output; do not infer equivalence from Flutter-only tests.
7. **Question continuation invariants:** Define identity/order/content invariants across a long question split or moved to another page, without resolving MS-072 by assumption.

Each question must eventually be assigned to its architectural owner and receive a testable contract or an explicit owner decision. Stage G records the issue; it does not close the technical decision.

## 4. Integration that may be deferred

The following may be deferred until the relevant components mature; their contracts and dependencies must remain visible now:

- Exhaustive all-engine integration across every content type. Early proof should use representative vertical slices.
- Full Legacy L2 matrix for scenarios whose target behavior is not yet available; retain explicit gaps and start independent scenarios.
- Full device-size, OEM and printer matrix after core contracts and representative end-to-end paths exist.
- Every math, geometry and chemistry case inside Page Flow; first prove generic distribution and each specialized interface independently.
- Full License Center administration and commercial workflows; do not defer the early separation between entitlement and exam-data persistence.
- Exhaustive PDF vendor/application handoff coverage; do not defer snapshot/resource consistency or official Android installer safety.
- Full visual regression of every template/background combination; do not defer app-theme versus paper-template isolation.
- Complete end-to-end test execution for all WP pairs; do not postpone the specific early contracts whose late discovery would force rework.

## 5. Explicit non-assumptions

- No global atomic transaction across database and asset filesystem is assumed.
- No PDF import-before-output sequence is assumed.
- No requirement that all engines finish before Page Flow or PDF development starts.
- No assumption that coordination/integration means mandatory predecessor completion.
- No claim that CI, a prototype, an interface definition or a single-device pass proves full integration or production acceptance.
- No Phase 4 allocation or blanket deferral of integration to Phase 4 is made.
