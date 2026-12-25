# NOON — Work Package Register
## Stage F output — owner review copy
**Repository:** mmnmmn3232-stack/exam-editor-pro-build
**Branch:** docs/roadmap-preparation-package
**Stage:** F — Work Package decomposition
**Status:** READY FOR CLOSURE-GATE REVIEW — awaiting Project Owner approval (Round 155)
**Version:** Round 155 — 2026-12-26

## 1. Authority, scope and interpretation

This register is derived from the owner-approved Master Scope Register, Round 153, blob SHA f83848cb8c4aaa378436bc931c2fd7166cb4143a; the immutable preparation methodology §F, blob SHA 8d60c13f260fc53ca032660fd59e968f7aa42bbc; and the approved V5 architecture, blob SHA cabce9176060b4799c65f2238844fc544d2251cb.

The 22 Work Packages below cover exactly the 63 records previously classified Candidate for Work Package. The mapping is one-to-one at the MS-record level: each of those 63 records has one primary WP-ID. A package may cover multiple related records. This is a planning decomposition, not an implementation plan, not a final phase allocation, and not an execution sequence.

V5 determines architectural ownership. A physical source-code location or implementation layer does not transfer domain ownership. The four layers are identified where relevant: Domain, Application, Presentation and Infrastructure. Shared systems remain cross-layer responsibilities.

Sizing uses S/M/L/XL or Unresolved, with a qualitative confidence statement. Size is not duration. Priority and readiness are preliminary estimates only; systematic analysis belongs to Stage H. Dependencies are initial candidate relationships, not a dependency network or mandatory order; Stage G will classify and validate them.

Sub-work Packages are not counted as additional WPs here. They are noted only where a later G/I analysis may need a split to clarify ownership, dependency, sizing or acceptance.

## 2. Summary and coverage totals

| Scope group | WP count | Candidate MS records |
|---|---:|---:|
| Engines E1–E7 (excluding table workflow records grouped below) | 8 | 23 |
| Teacher-visible features | 1 | 3 |
| Five shared systems | 5 | 10 |
| Tables, template and legacy identity/parity | 3 | 9 |
| Infrastructure: release/update and licensing | 2 | 13 |
| Governance and gates | 2 | 4 |
| Central Theme System / application UI | 1 | 1 |
| **Total** | **22** | **63** |

The table workflow records MS-030, MS-031 and MS-032 are included in E7-WP-003 and counted in the tables/template/legacy group, not in the 23 engine-core records. They remain assigned to an E7-owned capability; this is a reporting-group distinction only.

## 3. Work Package definitions

### E1-WP-001 — Page & Canvas foundation and production integration
- **Required outcome:** A stable page-space and canvas capability with coordinates, transforms, viewport/camera, drawing, selection, hit-testing, pointer routing, move/resize and bounds, integrated with accepted document state and durable storage.
- **Architectural owner:** E1 — Page & Canvas Engine.
- **Related layers/components:** Domain owns page/canvas semantics; Application coordinates edits; Presentation owns canvas interaction; Infrastructure supplies replaceable technical adapters. Related systems: Document Core, Persistence, Page Flow and PDF & Print.
- **Covered records:** MS-001, MS-013.
- **Scope boundary:** Includes the full E1 capability and its production integration. MS-013 is the bounded Phase 2 minimum; MS-001 is the broader engine scope and production acceptance. Excludes text semantics (E2), question semantics (E7), pagination decisions (Page Flow), and PDF generation (PDF & Print).
- **Existing work:** The bounded E1 minimum has prior evidence associated with Run #34, but the Master Scope Register explicitly says it does not prove production integration, Android/PDF acceptance or E1→E2 approval. Broader production completeness remains unproven.
- **Prerequisites / initial dependencies:** Document Core acceptance contracts; Persistence durability contracts; coordination with Page Flow and PDF & Print. These are candidate relationships for Stage G, not a fixed sequence.
- **Acceptance conditions:** Page coordinate transforms are deterministic; selection and hit-testing remain correct under viewport changes; move/resize respects bounds; presentation-only changes do not mutate canonical document geometry; accepted changes pass Core and survive save/restore; Android and output integrations preserve page semantics.
- **Evidence and its limit:** Geometry/unit tests, interaction tests, Core/Persistence integration tests, device tests and PDF comparison. Unit tests alone do not prove device behavior or PDF/print fidelity; Run #34 alone does not prove the full production E1 scope.
- **Size / confidence:** M; medium confidence. The bounded minimum is clear, but production integration and output evidence remain open.
- **Preliminary priority / readiness:** High preliminary priority; partially ready with existing bounded work. Not a final order.
- **Risks / constraints:** Mixing workspace and document coordinates; allowing viewport state to alter logical page dimensions; treating bounded minimum evidence as full engine completion.
- **Possible sub-work boundary for G/I:** Keep MS-013 (bounded minimum and its evidence) distinct from MS-001 (full production engine and integration) as potential sub-work packages if dependency or readiness analysis requires it. No extra WP is created now.

### E2-WP-001 — Canonical text model, shaping and measurement
- **Required outcome:** A technology-neutral text model and consistent Arabic/English/mixed-direction shaping, measurement and layout semantics.
- **Architectural owner:** E2 — Text Engine.
- **Related layers/components:** Domain owns text structures, shaping policy and measurement semantics; Application coordinates edits; Presentation supplies editing interaction; Infrastructure may host replaceable Flutter-specific measurement adapters. Related systems: E1, Page Flow, Document Core, Persistence and PDF & Print.
- **Covered records:** MS-002.
- **Scope boundary:** Includes TextBlock/TextRun, shaping, BiDi, Arabic/English, measurement and precise layout. Excludes question identity, general canvas transforms, app-theme scaling and PDF implementation details.
- **Existing work:** The functional specification and ownership boundaries exist; implementation parity and PDF shaping/output evidence are not fully established.
- **Prerequisites / initial dependencies:** E1 page geometry; Document Core and Persistence contracts; Page Flow measurement inputs; PDF & Print output consumption.
- **Acceptance conditions:** Text structure and content survive edit/save/restore; Arabic, English and mixed-direction runs render and measure correctly; shaping and line layout are stable; no overlap or disappearance occurs; framework-specific types do not leak into canonical Domain contracts.
- **Evidence and its limit:** Arabic/English/mixed-language corpus, shaping and measurement tests, serialization round-trip, device tests and PDF comparison. Flutter text tests do not by themselves prove PDF shaping or physical-print fidelity.
- **Size / confidence:** L; medium confidence. Scope is clear but language, font and output integration cases are broad.
- **Preliminary priority / readiness:** High; partially ready, with implementation and parity evidence open.
- **Risks / constraints:** Flutter types leaking into Domain; conflating UI scaling with document text measurement; inconsistent Flutter/PDF shaping.

### E3-WP-001 — Mathematics and Matrix engine, including feasibility gate
- **Required outcome:** A structured, editable mathematical and matrix representation with parsing, validation, operations, restoration and reliable rendering, after feasibility evidence is accepted.
- **Architectural owner:** E3 — Mathematics & Matrix Engine.
- **Related layers/components:** Domain owns expression and matrix semantics; Application coordinates editing use cases; Presentation owns symbol/matrix interaction; Infrastructure hosts replaceable parser/renderer adapters. Related systems: E1, E2, Document Core, Command & History, Persistence and PDF & Print.
- **Covered records:** MS-003, MS-014, MS-023, MS-024.
- **Scope boundary:** Includes typed mathematical source, parser/renderer feasibility, operations, validation, offline use, matrices and RTL Math. CAS is deferred (MS-062); WebView is not mandatory. Excludes UI symbol-picker ownership and persistence implementation.
- **Existing work:** The feasibility gate and expected evidence are documented; parser/renderer, corpus, round-trip, offline, Android, PDF, performance and licensing proof remain incomplete.
- **Prerequisites / initial dependencies:** E2 text-direction compatibility; E1 geometry; Core/Persistence contracts; a bounded feasibility decision before committing to full capability.
- **Acceptance conditions:** Editable structured source remains canonical; parser rejects invalid structures; matrix dimensions and cells remain valid; serialization/restore preserve mathematical meaning; offline and performance requirements are demonstrated; Android and PDF outputs preserve meaning.
- **Evidence and its limit:** Bounded PoC, representative expression/matrix corpus, parser/validation tests, round-trip tests, offline/device/performance checks and PDF comparison. A PoC does not prove full engine completion or release readiness.
- **Size / confidence:** L–XL; low confidence because final size depends on parser, renderer and technology feasibility.
- **Preliminary priority / readiness:** Medium-high preliminary priority; blocked by feasibility evidence.
- **Risks / constraints:** Premature technology selection; treating WebView or CAS as mandatory; confusing visual formula images with editable structured source.
- **Possible sub-work boundary for G/I:** Separate MS-014 feasibility/technology gate from full E3 implementation (MS-003 and dependent capabilities). G/I may model the gate as a prerequisite sub-work package if evidence shows independent acceptance is useful. No additional WP is created now.

### E4-WP-001 — Geometry semantics, constraints and validation
- **Required outcome:** Structured geometric objects with stable properties, relationships and constraints that remain correct through editing, save/restore and output.
- **Architectural owner:** E4 — Geometry Engine.
- **Related layers/components:** Domain owns geometric meaning and validation; Application coordinates edits; Presentation supplies drawing tools; Infrastructure provides technical adapters. Related systems: E1, Document Core, Persistence, Page Flow and PDF & Print.
- **Covered records:** MS-004, MS-026.
- **Scope boundary:** Includes geometric shapes, properties, relations and constraints. Excludes general canvas coordinate transforms (E1), pagination (Page Flow), persistence mechanisms and 3D editing (deferred MS-065).
- **Existing work:** Some geometry behavior exists in the application, but a complete dynamic semantic engine and relationship validation are not established.
- **Prerequisites / initial dependencies:** E1 coordinate contracts; Core acceptance; Persistence; Page Flow and output integration.
- **Acceptance conditions:** Shape properties and dimensions remain consistent; defined relationships are validated; resizing preserves semantic data; geometry survives save/restore and final output.
- **Evidence and its limit:** Geometry/constraint tests, integration tests, save/restore tests and PDF/device comparisons. A correct-looking drawing does not prove semantic relationship validity.
- **Size / confidence:** M; low-to-medium confidence because the release boundary and current implementation depth need further evidence.
- **Preliminary priority / readiness:** Medium; partially ready.
- **Risks / constraints:** Moving E1 responsibilities into E4; expanding into 3D without approval.

### E5-WP-001 — Chemistry engine, curriculum and feasibility gate
- **Required outcome:** A validated Release One chemistry capability with structured formulae/equations, supported scientific semantics and a feasible renderer, bounded by the approved C1–C4 and F1–F4 scope.
- **Architectural owner:** E5 — Chemistry Engine.
- **Related layers/components:** Domain owns chemical structures and rules; Application coordinates editing; Presentation owns formula interaction; Infrastructure supplies replaceable renderer/parser adapters. Related systems: E2, Document Core, Persistence and PDF & Print.
- **Covered records:** MS-005, MS-015, MS-025.
- **Scope boundary:** Includes C1–C4/F1–F4, formulae, reactants/products, coefficients, symbols and required validation. JSME and WebView are not mandatory; do not expand beyond approved Release One scope.
- **Existing work:** Release One component/function boundaries are accepted; curriculum evidence, renderer feasibility and complete integration are not proven.
- **Prerequisites / initial dependencies:** Curriculum validation and bounded feasibility; E2 text; Core/Persistence contracts; output verification.
- **Acceptance conditions:** Supported formula/equation structures remain editable; invalid structures are rejected; coefficients, subscripts and charges preserve meaning; balancing is validated where required by supported scope; save/restore preserves structure; renderer and PDF output meet agreed cases.
- **Evidence and its limit:** Curriculum-reviewed corpus, structure/validation tests, bounded renderer PoC, round-trip, device and PDF tests. Rendering a formula as an image does not prove a structured chemical model.
- **Size / confidence:** L; low confidence due to curriculum and renderer gates.
- **Preliminary priority / readiness:** Medium-high; blocked by gate evidence.
- **Risks / constraints:** Scope creep beyond C1–C4/F1–F4; premature library commitment; confusing presentation formatting with chemical-domain semantics.
- **Possible sub-work boundary for G/I:** Separate MS-015 curriculum/technology feasibility gate from full E5 implementation (MS-005 and MS-025). G/I may model the gate independently if its acceptance and dependencies differ. No additional WP is created now.

### E6-WP-001 — Asset identity, lifecycle, references and recovery
- **Required outcome:** A reliable asset lifecycle with stable identity, metadata, reference tracking, integrity checks, import coordination and recovery.
- **Architectural owner:** E6 — Assets Engine.
- **Related layers/components:** Domain owns AssetId, metadata, references and lifecycle semantics; Application coordinates asset use cases; Presentation displays asset interactions; Infrastructure/Persistence own physical storage mechanisms. Related systems: Document Core, Persistence and PDF & Print.
- **Covered records:** MS-006.
- **Scope boundary:** Includes asset identity independent of file paths, references, integrity and lifecycle. Excludes database/file-system implementation ownership and PDF import workflow ownership; PDF & Print owns selection/parsing/page extraction, while E6 owns resulting asset semantics.
- **Existing work:** Ownership contracts are documented; complete production lifecycle, migration, storage integrity and restore evidence remain open.
- **Prerequisites / initial dependencies:** Persistence storage and backup contracts; Core document references; PDF & Print import coordination.
- **Acceptance conditions:** Asset identity is stable across path changes; referenced assets are not deleted; missing assets are reported; backup/restore preserves references; failed asset operations do not silently corrupt documents.
- **Evidence and its limit:** Asset lifecycle/reference tests, backup/restore and failure-injection tests, integrity checks. Physical file existence alone does not prove document-reference integrity.
- **Size / confidence:** L; medium-low confidence because cross-system recovery cases remain.
- **Preliminary priority / readiness:** High; partially ready.
- **Risks / constraints:** Deleting shared assets prematurely; conflating asset semantics with persistence mechanics.

### E7-WP-001 — Question model, builder, identity and insertion
- **Required outcome:** A coherent semantic model for exams, questions, parts, groups, matching relations, variants, ordering and insertion.
- **Architectural owner:** E7 — Exam & Question Engine.
- **Related layers/components:** Domain owns question/exam semantics; Application coordinates use cases; Presentation provides editor controls; E1 owns spatial interaction; E2 owns text; Command & History and Document Core govern changes.
- **Covered records:** MS-007, MS-022, MS-027, MS-033, MS-034, MS-035.
- **Scope boundary:** Includes Question Builder, multi-version exams, matching questions, general editor controls, new-question versus existing-question-element insertion, and above/below/left/right insertion. Excludes text shaping, math/chemistry semantics and grade-catalog decisions.
- **Existing work:** Some editor behaviors exist; complete typed model, stable identity, migration and integration are not established.
- **Prerequisites / initial dependencies:** Core acceptance; Command & History; E1/E2 contracts; Page Flow for insertion/reflow.
- **Acceptance conditions:** Question identity survives edits and movement; parts/groups and matching relations remain valid; variants preserve identity and differences; standalone question creation is distinct from adding an element to an existing question; all four insertion directions behave correctly.
- **Evidence and its limit:** Domain model and invariant tests, command/undo tests, migration/round-trip tests and multi-page device tests. UI success alone does not prove identity or restore integrity.
- **Size / confidence:** L; medium-low confidence due to multiple related capabilities and migration.
- **Preliminary priority / readiness:** High; partially ready.
- **Risks / constraints:** Modeling questions as unrelated visual elements; changing identity during reorder; mixing element insertion with question creation.

### E7-WP-002 — Exam management and Grade Grid
- **Required outcome:** An editable exam model with question-linked grades, cross-page numbering/distribution and the approved Grade Grid behavior.
- **Architectural owner:** E7 — Exam & Question Engine.
- **Related layers/components:** Domain owns exam/question/grade semantics; Application coordinates exam management; Presentation owns exam/grade UI; Page Flow owns page distribution; Persistence owns durable storage; PDF & Print owns output.
- **Covered records:** MS-039, MS-041, MS-079, MS-080.
- **Scope boundary:** Includes exam type, grade, filtered subject, period, unique name and editable project independent of PDF; grade association to logical question identity; approved six normal question rows and aggregate rules. Excludes unresolved grade catalog MS-040, grade-entry UI/blank-template decision MS-073, fourth-page/21-question decision MS-072.
- **Existing work:** Run #1967 shows bounded exam-management and Grade Grid behavior. It does not prove full 12-item matrix integration, 30-day deleted-item retention, permanent deletion, independent PDF retention or physical-print acceptance.
- **Prerequisites / initial dependencies:** E7-WP-001 identity; Page Flow; Persistence; PDF & Print; owner decisions for MS-040/MS-072/MS-073 before affected behavior is frozen.
- **Acceptance conditions:** Grades remain tied to question identity; no real question is hidden/displaced for totals; local subtotal uses the next unused question slot only if available; whole-exam total uses the approved aggregate cell; exam project remains independent of PDF.
- **Evidence and its limit:** Full 12-item Grade Grid test matrix, multi-page tests, migration/save/restore and physical print samples. Three-page test coverage does not prove a fourth page is prohibited; UI tests do not resolve grade-entry location.
- **Size / confidence:** L; low-to-medium confidence because page flow, persistence and pending decisions affect boundaries.
- **Preliminary priority / readiness:** High; partially ready.
- **Risks / constraints:** Confusing visible question numbers with identity; encoding unresolved decisions as fixed behavior.

### E7-WP-003 — Table editing, controls and page/final-paper previews
- **Required outcome:** A structured editable table workflow with explicit cell modes, controls and previews across the first page, second page and final paper.
- **Architectural owner:** E7 owns table/question semantics; Page Flow owns distribution; PDF & Print owns final output. Presentation owns the table panel.
- **Related layers/components:** Domain E7; Application workflow coordination; Presentation panel/controls; Infrastructure only for replaceable technical adapters. Related systems: E1, Page Flow and PDF & Print.
- **Covered records:** MS-030, MS-031, MS-032.
- **Scope boundary:** Includes rows, columns, cells, text/numeric mode, title/help/back/number pad/add/confirm/cancel controls and three preview states. Numeric aggregation semantics remain pending MS-071; no aggregation behavior is committed here.
- **Existing work:** Requirements are documented; complete integrated table editor and multi-page/final-paper preview are not proven.
- **Prerequisites / initial dependencies:** E7 question/table model; E1 positioning; Page Flow; PDF & Print preview/output contracts.
- **Acceptance conditions:** Cell modes are distinct; all controls have defined behavior; first/second-page previews reflect actual page distribution; final-paper preview reflects composed output; edits survive save/restore.
- **Evidence and its limit:** Interaction tests, multi-page test cases and comparison of preview with final PDF. Preview success does not decide numeric aggregation while MS-071 remains pending.
- **Size / confidence:** M; medium-low confidence because preview/output integration remains open.
- **Preliminary priority / readiness:** Medium; not established as implemented.
- **Risks / constraints:** Treating text as numeric data; inferring sum/average semantics; conflating page preview and final-paper preview.

### TCH-WP-001 — Teacher-facing editing operations
- **Required outcome:** Three teacher-facing operations that preserve the domain identity and integrity of the affected content: edit an image in a question, move/swap a complete question, and enlarge a selected text span.
- **Architectural owner:** Distributed by capability: E6 image/assets; E7 question identity; E2 text; E1 spatial selection. This WP coordinates the feature experience; it does not become a new engine.
- **Related layers/components:** Presentation Editor; Application use-case orchestration; Domain E2/E6/E7; Command & History, Document Core and Persistence.
- **Covered records:** MS-019, MS-020, MS-021.
- **Scope boundary:** Includes only the three recorded teacher operations and their cross-engine integrity. Excludes taking over asset, question or text rules from their owners.
- **Existing work:** Requirements are recorded; no accepted production implementation for all three operations is established.
- **Prerequisites / initial dependencies:** E6-WP-001 for image identity; E7-WP-001 for question identity; E2-WP-001 for text; Command & History and Core for accepted reversible changes.
- **Acceptance conditions:** Image editing preserves AssetId/references; moving a question moves the complete semantic unit; text enlargement affects only the selected span; each operation preserves save/restore and applicable undo/redo behavior.
- **Evidence and its limit:** Feature-specific tests, cross-engine integration, device interaction and save/restore tests. Visual success alone does not prove identity/reference integrity.
- **Size / confidence:** L; low confidence because three separate capabilities cross several owners.
- **Preliminary priority / readiness:** High; low/partial readiness.
- **Risks / constraints:** Feature UI bypassing engine contracts; partial moves; broken asset references.

### SYS-DC-WP-001 — Document Core acceptance authority and compatibility
- **Required outcome:** One authoritative document-level acceptance boundary with immutable snapshots, identity, candidate validation, integrity and non-destructive compatibility/migration.
- **Architectural owner:** Document Core System.
- **Related layers/components:** Cross-layer system: Domain contracts; Application acceptance coordination; Infrastructure persistence/migration adapters; Presentation cannot bypass Core. All engines are validation participants.
- **Covered records:** MS-008, MS-016.
- **Scope boundary:** Includes document identity, snapshots, candidate validation/acceptance/rejection, canonical graph integrity and compatibility boundaries. Excludes reimplementing engine rules, storage mechanics and command history.
- **Existing work:** Architectural contracts exist; production no-bypass, complete acceptance and migration evidence remain open.
- **Prerequisites / initial dependencies:** Engine validation contracts; Command & History; Persistence; E6 asset semantics.
- **Acceptance conditions:** Exactly one authority accepts/rejects a complete document; relevant engine validation is coordinated; rejected candidates do not become canonical; accepted snapshot matches the validated revision; migration/restore does not silently lose or reinterpret data.
- **Evidence and its limit:** Contract tests across engines, bypass tests, concurrency and migration/restore tests. A Core interface or one-engine test does not prove all application paths obey the boundary.
- **Size / confidence:** XL; low confidence because it is central and cross-system.
- **Preliminary priority / readiness:** Very high; blocked by missing integration proof.
- **Risks / constraints:** Parallel sources of truth; partial acceptance; conflating in-memory acceptance with durable persistence.

### SYS-CH-WP-001 — Command lifecycle, history and reversible operations
- **Required outcome:** A deterministic command lifecycle with execute, reject, cancel, undo, redo, restore and history publication consistency.
- **Architectural owner:** Command & History System.
- **Related layers/components:** Domain command contracts; Application use-case coordination; Presentation actions only express intent; Infrastructure may support recovery. Related systems: Core, Persistence and all engines.
- **Covered records:** MS-009.
- **Scope boundary:** Includes document command lifecycle and reversible changes. Excludes engine business rules, final document acceptance and permanent storage.
- **Existing work:** Production state is recorded as PHASE HOLD; obligations IG-01–IG-08 remain open.
- **Prerequisites / initial dependencies:** Core acceptance; Persistence revision/durability; engine command contracts.
- **Acceptance conditions:** Successful committed changes alone enter history; rejected/cancelled operations leave no partial state; undo/redo are deterministic; compound operations preserve identity; failure does not desynchronize history.
- **Evidence and its limit:** Lifecycle, undo/redo, cancellation, compound-operation, concurrency and failure-recovery tests. One simple undo test does not prove all engine operations or restore paths.
- **Size / confidence:** L; low confidence due to cross-engine obligations.
- **Preliminary priority / readiness:** High; blocked/held pending production contracts.
- **Risks / constraints:** Treating ViewModel actions as domain commands; recording success before Core acceptance.

### SYS-PER-WP-001 — Durable persistence, transactions and recovery
- **Required outcome:** Durable, consistent storage of accepted document states, revisions and assets with transactions, backup, restore and crash recovery.
- **Architectural owner:** Persistence System.
- **Related layers/components:** Infrastructure owns database/files/backup mechanisms; Application orchestrates use cases; Domain contracts come from Core/E6; License Center may affect entitlement but not data ownership.
- **Covered records:** MS-010, MS-057.
- **Scope boundary:** Includes Revision/CAS, transactions, durability, backup/restore, asset consistency and license-independent exam-data access: Trial expiry becomes read-only without deletion; Pro expiry falls back to Base. Excludes deciding Offline Grace duration (MS-068).
- **Existing work:** Storage implementation exists, but production atomicity, full recovery, asset integrity and retention/deletion behavior are not fully proven.
- **Prerequisites / initial dependencies:** Document Core, Command & History, E6 lifecycle, and License & Entitlement contract. Exam data remains independent of entitlement state.
- **Acceptance conditions:** Only accepted states are committed as durable accepted states; conflicts are handled explicitly; restore preserves document and asset references; Trial expiry does not delete data; Pro expiry does not remove Base access or data.
- **Evidence and its limit:** Transaction/CAS tests, crash/failure injection, backup/restore and entitlement-transition tests. Local restore success does not prove every device-loss or storage-corruption scenario.
- **Size / confidence:** XL; low confidence due to cross-system recovery and entitlement boundaries.
- **Preliminary priority / readiness:** Very high; partial readiness.
- **Risks / constraints:** Data loss; inconsistent database/file references; entitlement state controlling data survival.

### SYS-PF-WP-001 — Page Flow, pagination and long-question continuation
- **Required outcome:** Deterministic content measurement/distribution across pages, overflow handling, continuation and reflow without losing question identity or content.
- **Architectural owner:** Page Flow System.
- **Related layers/components:** Domain/Application page distribution contracts; Presentation displays pages; E1/E2/E3/E4/E5/E6/E7 provide owned layout semantics; PDF & Print consumes final distribution.
- **Covered records:** MS-011, MS-067.
- **Scope boundary:** Includes pagination, measurement coordination, overflow, continuation, reflow and long-question rule. Does not resolve a fourth-page prohibition or 21-question global cap (MS-072).
- **Existing work:** L1 is partial, L2 unmet; PF-CF-01–09 remain open and PF-E6 is conditional.
- **Prerequisites / initial dependencies:** E1 page geometry; E2 text measurement; E7 question identity; relevant E3/E4/E5 content measurement; PDF & Print.
- **Acceptance conditions:** Move a whole question if remaining printable space is insufficient; split only when question height exceeds a full printable page; split at paragraph/line boundaries while preserving identity, order and content; no duplication or loss.
- **Evidence and its limit:** Multi-page tests, long/short question cases, boundary-space tests and PDF comparisons. Passing three-page cases does not establish a global page or question cap.
- **Size / confidence:** L; medium-low confidence because edge cases and cross-engine content are broad.
- **Preliminary priority / readiness:** High; partial readiness.
- **Risks / constraints:** Semantically invalid splitting; losing content; treating a tested page count as a policy limit.

### SYS-PDF-WP-001 — PDF import, output, print and external handoff
- **Required outcome:** Separate but coordinated workflows for PDF import/page extraction, final PDF generation, print preparation, external open and sharing.
- **Architectural owner:** PDF & Print System.
- **Related layers/components:** Infrastructure owns PDF/file/print adapters; Application coordinates import/export/handoff; Presentation owns preview and user interaction; E6 owns asset identity; Core owns final document acceptance; Page Flow owns pagination.
- **Covered records:** MS-012, MS-029, MS-036.
- **Scope boundary:** Includes PDF selection/parsing/page extraction and import transformation; final PDF composition; A4 output; print handoff; external open/share. Drive/WhatsApp are examples, not mandatory vendor dependencies. Excludes asset identity/lifecycle ownership.
- **Existing work:** PDF import/export and print behaviors exist partially; snapshot/resource consistency, renderer parity and physical-print acceptance remain open.
- **Prerequisites / initial dependencies:** Core accepted snapshot; Page Flow; E1/E2/E6; Android platform handoff.
- **Acceptance conditions:** Import preserves selected page order and creates valid document/asset references; final output is independent of editor screenshots; output matches accepted document state and Page Flow; fonts, direction, geometry and assets are preserved; print/open/share handoffs report outcomes safely.
- **Evidence and its limit:** Reference PDFs, import/extraction tests, output page comparisons, device handoff tests and physical print samples. Successful PDF generation does not prove physical print fidelity or every external application integration.
- **Size / confidence:** XL; low confidence due to distinct import/output/print/platform workflows.
- **Preliminary priority / readiness:** High; partial readiness.
- **Risks / constraints:** Confusing PDF import with final PDF generation; mismatched snapshot/resources; vendor-specific dependencies.
- **Possible sub-work boundary for G/I:** Keep PDF import/extraction distinct from final PDF output/printing/sharing if G finds different mandatory dependencies, owners or validation paths. This is a potential sub-work split only; no additional WP is created now.

### TPL-WP-001 — Protected school template and global page settings
- **Required outcome:** Consistent school-paper layout settings and background controls across every page while preserving protected template geometry and identity.
- **Architectural owner:** E1 owns page-space/layout semantics; Presentation owns controls; PDF & Print owns final rendering. Project Owner controls any exception to protected template boundaries.
- **Related layers/components:** Domain E1; Presentation settings; Application preference/use-case coordination where applicable; Page Flow and PDF & Print.
- **Covered records:** MS-028, MS-037, MS-038, MS-044.
- **Scope boundary:** Includes Header & Layout within protected boundaries, ready-made and white/blank backgrounds, global header/question-box/seat-number/frame/decorations/background decoration/light ruling settings across all pages, and preservation of geometry/positions/identity. Constrained header text/font/size editing remains pending MS-046; no general template editor is implied.
- **Existing work:** Current template and partial UI exist; applying all settings consistently across every page and final output is not proven.
- **Prerequisites / initial dependencies:** E1 page geometry; Page Flow; PDF & Print; separation from app-wide theme settings.
- **Acceptance conditions:** Every global setting applies to all pages; ready-made and blank/white backgrounds work; protected geometry and positions remain stable; final PDF matches accepted settings without unintended shifts.
- **Evidence and its limit:** Template reference cases, multi-page tests, PDF comparisons and physical print samples. A settings-screen test does not prove print fidelity.
- **Size / confidence:** L; medium confidence because boundaries are clear but multi-page output is broad.
- **Preliminary priority / readiness:** High; partial existing work.
- **Risks / constraints:** Confusing application theme with paper styling; silently expanding constrained settings into unrestricted template customization.

### LEG-WP-001 — Legacy impact and functional parity checkpoints
- **Required outcome:** A traceable two-level legacy assessment: L1 architectural impact/adaptation and L2 functional parity plus teacher acceptance.
- **Architectural owner:** Cross-feature; each engine/system owner validates its own domain, coordinated by Architecture and Project Owner.
- **Related layers/components:** Domain/Application/Presentation/Infrastructure across E1–E7 and all five shared systems.
- **Covered records:** MS-018, MS-042.
- **Scope boundary:** L1 assesses architectural impact and required adaptation without claiming implementation. L2 checks functional parity and teacher acceptance across workflows, persistence, assets, numbering, PDF, printing and devices. It does not require copying legacy implementation or violating V5.
- **Existing work:** L1 is recorded as partially in progress; L2 is not started/established as complete. Run #1967 is a frozen baseline and only proves the behaviors actually tested there.
- **Prerequisites / initial dependencies:** Defined engine/system scopes; available implementation evidence; reference workflows and teacher acceptance criteria.
- **Acceptance conditions:** Every legacy function has an impact/adaptation classification; differences have rationale or owner decision; critical parity workflows pass edit/save/restore/assets/numbering/PDF/print/device checks; teacher acceptance is recorded.
- **Evidence and its limit:** L1 impact matrix, L2 behavioral comparison, device tests and teacher sign-off. Selected passing paths or Run #1967 do not prove complete parity.
- **Size / confidence:** XL; low confidence because it spans many owners and the parity matrix is broad.
- **Preliminary priority / readiness:** High as a validation checkpoint; L2 readiness low.
- **Risks / constraints:** Claiming parity from samples; using legacy behavior to override V5.
- **Possible sub-work boundary for G/I:** Preserve L1 (MS-018) as an architecture-review checkpoint separately from L2 (MS-042) functional parity/teacher acceptance. G/I may treat them as distinct sub-work packages where dependencies and evidence differ; no additional WP is created now.

### INF-REL-WP-001 — Remote release and secure update gate
- **Required outcome:** A secure release-policy and Android update lifecycle covering policy retrieval, integrity verification, user consent, installation handoff and recovery.
- **Architectural owner:** Infrastructure — Release Control.
- **Related layers/components:** Infrastructure policy service/signing/release records; Application update orchestration; Presentation update UX; Android platform integration.
- **Covered records:** MS-047, MS-048, MS-049, MS-050, MS-051.
- **Scope boundary:** Includes minimum/latest version, update mode/notes/APK URL/hash, stale/invalid policy handling, optional/mandatory UX, download/progress/cancel/retry/errors, SHA-256/package/signature checks, signing continuity, post-install verification, service security/audit/history/rollback. Excludes user licensing.
- **Existing work:** Build ADR-002 defines requirements; complete secure production service/workflow is not established.
- **Prerequisites / initial dependencies:** Application identity and signing continuity; secure owner-controlled release policy; Android installer handoff; data-preservation/recovery contract.
- **Acceptance conditions:** Invalid/stale policy is safely handled; downloaded APK hash/package/signature are verified; Android consent is respected; installed version is checked; failed updates preserve app data; release policy and rollback are auditable.
- **Evidence and its limit:** Policy response tests, signed APK verification, install/upgrade/failure/recovery tests on supported devices and audit records. CI or successful download alone does not prove device installation/update safety.
- **Size / confidence:** L; low-to-medium confidence because service operations and signing continuity need proof.
- **Preliminary priority / readiness:** Very high as a required gate before first public APK; blocked pending implementation/evidence.
- **Risks / constraints:** Signing-key loss; malicious or stale policy; data loss; bypassing Android consent.

### INF-LIC-WP-001 — License Center, entitlement security and administration
- **Required outcome:** A secure Trial/Base/Pro entitlement service and responsive Arabic RTL-first administration workflow for codes, customers, devices, renewals and audit.
- **Architectural owner:** Infrastructure — License & Entitlement; security responsibilities shared with service/key custodians.
- **Related layers/components:** Infrastructure service/database/keys; Application entitlement checks; Presentation admin dashboard; Persistence remains owner of exam data and its durability.
- **Covered records:** MS-052, MS-053, MS-054, MS-055, MS-056, MS-058, MS-059, MS-060.
- **Scope boundary:** Includes license lifecycle, customer/device administration, activation codes with CSPRNG ≥128 bits, Hash/HMAC storage, rate limiting and atomic redemption; Android Keystore/device certificate identity; key IDs/rotation; audit events; RTL-first responsive dashboard; secret isolation; Trial/Base/Pro policy and free-tier cost/quota verification. Offline Grace duration remains pending MS-068. License state must not own or delete exam data.
- **Existing work:** ADR-001 defines product/security requirements; production service, admin operations and security evidence are not established.
- **Prerequisites / initial dependencies:** Secure backend and key management; Persistence contract for license-independent data; owner decision on Offline Grace before its duration is fixed.
- **Acceptance conditions:** Codes are unpredictable, hashed and rate-limited; redemption is atomic; device identity uses the approved key/certificate contract; lifecycle events are auditable; dashboard is Arabic RTL-first and responsive with role controls; Supabase service-role credentials and signing secrets are never exposed in APK/browser/repository; entitlement expiry does not delete exam data.
- **Evidence and its limit:** Security tests, key/certificate lifecycle tests, authorization/audit tests, RTL/responsive UI tests, secret scanning and entitlement-transition tests. Dashboard UI success does not prove backend security or secret isolation.
- **Size / confidence:** XL; low confidence because security, operations, commercial policy and administration are coupled.
- **Preliminary priority / readiness:** Medium preliminary priority; Phase 3 scope per the approved register, not authorization to open Phase 3. Low readiness.
- **Risks / constraints:** Secret leakage; treating device binding as absolute protection; fixing 30-day grace without owner decision; tying data survival to license status.

### GOV-WP-001 — Phase 2 exit evidence and requirements governance
- **Required outcome:** A reviewable evidence package for Phase 2 exit conditions, with traceability to the controlling functional requirements v1.2.
- **Architectural owner:** Architecture / Cross-system; Project Owner retains gate approval.
- **Related layers/components:** All layers, E1–E7, five shared systems, requirements governance and test evidence.
- **Covered records:** MS-017, MS-082.
- **Scope boundary:** Includes boundary/contract, recovery, technology, data, renderer, performance, legacy parity and owner-acceptance evidence; maintains v1.2 requirements traceability. It does not implement engines or close Phase 2 automatically.
- **Existing work:** Gate criteria and controlling reference are documented; Phase 2 remains open.
- **Prerequisites / initial dependencies:** Evidence from engine/system WPs; E3/E5 feasibility gates; Persistence and PDF & Print; LEG-WP-001.
- **Acceptance conditions:** Every exit condition has evidence directly relevant to that condition; gaps and conflicts are explicit; requirements map to v1.2 or higher-authority decisions; Project Owner reviews the evidence and records the gate decision.
- **Evidence and its limit:** Exit matrix, test/integration/device/PDF/print evidence as relevant and owner decision record. Audit-document completion or green CI alone does not prove exit.
- **Size / confidence:** M; low-to-medium confidence because evidence volume depends on other WPs.
- **Preliminary priority / readiness:** High as a governance gate; readiness blocked until evidence exists.
- **Risks / constraints:** Mistaking documentation completion for technical completion.

### GOV-WP-002 — Phase 3 entry and paid-launch readiness separation
- **Required outcome:** Two independent, auditable decisions: opening Phase 3 only after Phase 2 closure and explicit owner authorization; paid-launch readiness assessed separately.
- **Architectural owner:** Project Owner / Architecture; Infrastructure supplies release/licensing evidence for paid launch.
- **Related layers/components:** Project governance; Release Control and License & Entitlement for commercial readiness.
- **Covered records:** MS-074, MS-075.
- **Scope boundary:** Defines evidence and separation of the two gates. Does not open Phase 3, revive Phase 2.5, or make Monetization-Ready a Phase 3 entry condition.
- **Existing work:** Separation is already decided; no current authorization to open Phase 3.
- **Prerequisites / initial dependencies:** GOV-WP-001 and Phase 2 closure evidence; INF-REL-WP-001 and INF-LIC-WP-001 for paid-launch readiness.
- **Acceptance conditions:** Phase 3 entry record proves Phase 2 closure and explicit owner approval; paid-launch record separately proves commercial/release requirements. Neither substitutes for the other.
- **Evidence and its limit:** Separate gate checklists and owner decisions. A checklist does not prove approval or satisfaction of its conditions.
- **Size / confidence:** M; medium confidence because the governance boundary is clear but future evidence is not available.
- **Preliminary priority / readiness:** Medium-high; readiness depends on future gate evidence.
- **Risks / constraints:** Imposing final phase order during F; reviving abolished Phase 2.5 or a standalone Monetization-Ready entry gate.

### UI-WP-001 — Central Theme System, Settings and application navigation
- **Required outcome:** A centralized theme system with independent Light/Dark/System modes and coherent Settings/navigation ownership, without changing exam-paper styling.
- **Architectural owner:** Central Theme System / Application UI; Presentation owns visual composition, Application owns preference use cases, Infrastructure persists preferences.
- **Related layers/components:** Presentation theme and navigation components; Application preference contracts; Infrastructure preference storage; Settings Feature consumes the central theme contract.
- **Covered records:** MS-088.
- **Scope boundary:** Includes three independent theme modes, central theme ownership, Settings page, persistent bottom navigation and agreed item order/placement, no duplicated paper-format/question-management/editor controls, and non-operational placeholders for future-owned settings. Excludes paper-template redesign, document semantics, PDF/print styling and NOON brand redesign.
- **Existing work:** Prior UI work and documented decisions exist; complete centralized theme/settings/navigation acceptance is not proven by the scope record alone.
- **Prerequisites / initial dependencies:** Presentation foundations and preference contracts; separation from document/template settings; explicit authorization for any later code changes.
- **Acceptance conditions:** Light/Dark/System are distinct and behave as selected; theme changes do not mutate document/page/PDF semantics; Settings does not duplicate controls owned elsewhere; bottom navigation remains visible in Settings and follows the approved arrangement; placeholders are clearly non-operational.
- **Evidence and its limit:** Theme-state tests, navigation/settings tests and device tests in light/dark/system modes. A single-device pass does not prove all device sizes/accessibility.
- **Size / confidence:** M; medium confidence because scope is recorded but full cross-device implementation evidence remains open.
- **Preliminary priority / readiness:** Very high preliminary priority due to the owner-approved UI-first direction; partial readiness. This is not a final schedule or execution permission.
- **Risks / constraints:** Mixing app theme with exam-paper format; making placeholders operational before their owning systems exist.

## 4. Reverse traceability — every candidate record assigned once

| WP-ID | Covered MS records |
|---|---|
| E1-WP-001 | MS-001, MS-013 |
| E2-WP-001 | MS-002 |
| E3-WP-001 | MS-003, MS-014, MS-023, MS-024 |
| E4-WP-001 | MS-004, MS-026 |
| E5-WP-001 | MS-005, MS-015, MS-025 |
| E6-WP-001 | MS-006 |
| E7-WP-001 | MS-007, MS-022, MS-027, MS-033, MS-034, MS-035 |
| E7-WP-002 | MS-039, MS-041, MS-079, MS-080 |
| E7-WP-003 | MS-030, MS-031, MS-032 |
| TCH-WP-001 | MS-019, MS-020, MS-021 |
| SYS-DC-WP-001 | MS-008, MS-016 |
| SYS-CH-WP-001 | MS-009 |
| SYS-PER-WP-001 | MS-010, MS-057 |
| SYS-PF-WP-001 | MS-011, MS-067 |
| SYS-PDF-WP-001 | MS-012, MS-029, MS-036 |
| TPL-WP-001 | MS-028, MS-037, MS-038, MS-044 |
| LEG-WP-001 | MS-018, MS-042 |
| INF-REL-WP-001 | MS-047, MS-048, MS-049, MS-050, MS-051 |
| INF-LIC-WP-001 | MS-052, MS-053, MS-054, MS-055, MS-056, MS-058, MS-059, MS-060 |
| GOV-WP-001 | MS-017, MS-082 |
| GOV-WP-002 | MS-074, MS-075 |
| UI-WP-001 | MS-088 |

**Coverage check:** 63 distinct MS IDs assigned; no duplicate assignment; no Candidate for Work Package record omitted. Each package's forward list and this reverse map must agree. The actual Master Scope Register is updated with the same WP-ID for each of these 63 records only.

## 5. Teacher-visible feature traceability

| Teacher-visible feature | Required capabilities | V5 architectural owners | Work Packages | Primary acceptance condition |
|---|---|---|---|---|
| Edit image inside a question (MS-019) | Asset identity/references/integrity; question association; spatial selection | E6 assets; E7 question semantics; E1 interaction | E6-WP-001; TCH-WP-001 | Image edit preserves AssetId and references through save/restore |
| Move/swap a complete question (MS-020) | Question identity, semantic relationships, ordering, reversible change and reflow | E7; Command & History; Page Flow | E7-WP-001; TCH-WP-001; SYS-CH-WP-001; SYS-PF-WP-001 | Whole question moves with identity/relations/order intact |
| Enlarge a selected text span (MS-021) | Text-span selection, shaping/measurement, question context and reflow | E2; E7; E1 | E2-WP-001; E7-WP-001; TCH-WP-001 | Only selected span changes; surrounding content and question semantics remain intact |

TCH-WP-001 coordinates the teacher-facing workflows; it does not take over E2/E6/E7 domain ownership. A feature linked to multiple WPs does not imply a fixed execution sequence; Stage G must validate the dependency type and necessity.

## 6. Pending decisions — retained without binding execution WPs

| MS record | Owner decision required | WP treatment |
|---|---|---|
| MS-040 | Select the authoritative grade catalog and final grade range for exam creation | Pending Decision; no binding WP |
| MS-046 | Approve exact editable header fields/reference and template-owner approval | Pending Decision; no binding WP |
| MS-068 | Approve or replace the proposed 30-day Offline Grace duration | Pending Decision; no binding WP |
| MS-071 | Define numeric table aggregation semantics | Pending Decision; no binding WP |
| MS-072 | Decide whether a fourth page is prohibited and whether a global 21-question cap applies | Pending Decision; no binding WP |
| MS-073 | Decide grade-entry UI location and separately resolve the blank handwriting-template conflict | Pending Decision; no binding WP |

These records remain visible in the Master Scope Register and are not among the 63 WP-covered candidates. A WP may be adjusted or added only after the relevant decision and owner review.

## 7. Other dispositions — no Work Package required at this time

### Deferred — 3 records
| MS record | Subject | Treatment |
|---|---|---|
| MS-062 | CAS for E3 | Deferred; not a current commitment |
| MS-064 | JSME/WebView mandatory technology for chemistry | Deferred; neither is mandatory for Release One |
| MS-065 | 3D geometry editing | Deferred; not part of current E4 commitment |

### Duplicate — 12 records
| Duplicate MS record | Primary record / pointer |
|---|---|
| MS-043 | MS-018 |
| MS-045 | MS-038 |
| MS-061 | MS-014 |
| MS-063 | MS-015 |
| MS-066 | MS-012 and MS-006 ownership boundary |
| MS-069 | MS-068 |
| MS-070 | MS-046 |
| MS-083 | MS-040 |
| MS-084 | MS-057 |
| MS-085 | MS-013 evidence pointer |
| MS-086 | MS-039, MS-041 and MS-042 baseline evidence pointer |
| MS-087 | MS-008–MS-012 shared-system audit evidence pointer |

### Superseded — 4 records
| MS record | Superseded subject | Current treatment |
|---|---|---|
| MS-076 | Phase 2.5 | Abolished; not revived |
| MS-077 | Standalone Monetization-Ready gate for Phase 3 entry | Paid-launch readiness remains separate |
| MS-078 | Old Grade Grid Q14/Q21 replacement scheme | Superseded by the owner-approved Grade Grid rules represented in MS-079/MS-080 |
| MS-081 | Requirements specification v1.1 | Requirements v1.2 (MS-082) is controlling |

No new WPs are created for Deferred, Duplicate or Superseded records. Pending Decision records are also excluded from binding execution packages until the relevant decision is made.

## 8. Preliminary sizing, priority and readiness rules

- S/M/L/XL are relative scope estimates, not time estimates.
- Confidence is qualitative and reflects the evidence and boundary clarity currently available.
- Unresolved is appropriate when a gate or owner decision prevents a responsible estimate.
- Priority/readiness entries are preliminary and are not final rankings or schedule commitments.
- Dependencies in each WP are candidate prerequisites/relationships only. Stage G must distinguish mandatory dependency, coordination, integration and optional relationship.
- No resource availability or delivery duration is assumed.

## 9. Stage F gate submission and limitations

The proposed register contains 22 WPs covering the 63 Candidate records, with forward and reverse traceability, teacher-feature traceability, explicit pending decisions, and documented non-candidate dispositions. Each WP identifies owner, layers/components, result, boundaries, existing-work state, initial prerequisites/dependencies, acceptance conditions, evidence and limits, size/confidence, preliminary priority/readiness and risks.

**Evidence limit:** This is a planning artifact derived from the approved scope and architecture. No new source-code, test, CI, device, build, APK or Run #1967 inspection was performed. Existing-work statements retain the evidence limits recorded in the Master Scope Register. No implementation completion is claimed.

**Not authorized:** Stage G dependency mapping; final phase allocation or execution order; roadmap construction; Phase 4 approval; implementation; code/test/CI/build/APK/device work.

**Gate status:** READY FOR CLOSURE-GATE REVIEW — awaiting Project Owner approval. Stage F is not closed until explicit owner approval.
