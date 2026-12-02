# Phase 2 — Future Compatibility Matrix (E1–E7)

**Date:** 2026-12-02  
**Branch:** `phase-2-engine-map`  
**Controlling decision:** `PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md` §50 — **Future Expansion Without Core Rebuild** (OWNER-APPROVED).  
**Status:** Initial consolidated architecture-compatibility assessment — documentation/planning only; detailed owner contracts and implementation gates remain separate.

---

## 1. Purpose and governing interpretation

This matrix translates the owner-approved Future Expansion Without Core Rebuild standard into engine-by-engine architectural preparation, deferred implementation boundaries, dependencies and verification expectations.

The current product remains a focused exam editor. The architecture must accommodate known future requirements without requiring a foundational rewrite of E1–E7, replacing canonical user data, breaking existing documents/assets, or transferring semantic ownership to the wrong engine/shared system.

This is a **compatibility assessment**, not a reopening of the seven-engine functional audit. The owner has closed the seven-engine audit at **21 approved levels (three per engine)**. Nothing in this matrix changes those levels, their functional scope, acceptance criteria or the seven-engine count. Any conflicting older progress snapshot in the register is historical and must not be used to reopen the closed audit.

### 1.1 Status vocabulary

| Classification | Meaning |
|---|---|
| **Approved architecture requirement** | A binding architectural direction already approved by the owner; detailed implementation parameters may remain open. |
| **Approved deferred capability** | A capability or extension boundary explicitly accepted for later delivery; implementation is not authorized by this matrix. |
| **Specified maturity capability** | A capability already present in the approved engine-level maturity specification; its implementation belongs to the applicable roadmap phase and is not automatically a separate post-launch promise. |
| **Candidate — not approved** | A possible future product capability requiring a separate scope, owner, dependency, security/privacy and acceptance decision. |
| **Open technical decision** | A concrete contract, schema, technology or policy detail that must be resolved by its accountable owner before the affected interface is frozen. |

A candidate must never be presented as an approved feature. A specified L3 capability must not be moved into the first release merely because its architecture is considered here.

### 1.2 Delivery-stage interpretation

- **Phase 2:** define and reconcile the minimum data, identity, versioning, ownership, extension, migration, offline, recovery and output contracts needed by known future requirements. Write justified architecture/contract tests. Do not implement deferred user-facing features.
- **Phase 3:** implement the approved current product capabilities and the specific deferred work packages already assigned to Phase 3, in dependency order and after their entry gates pass. Phase 3 is not blanket authorization for every L3-A candidate.
- **Post-launch / separately approved update:** implement only capabilities explicitly classified as post-launch or candidate scope after a separate owner decision and acceptance plan.
- **No stage assigned:** retain as a candidate or open decision until the owner assigns a delivery gate.

---

## 2. Cross-engine foundation required now

These are the minimum shared architectural foundations that prevent the known extension paths from becoming destructive or engine-specific rewrites. They do not authorize speculative frameworks or inactive product features.

| Foundation | Required rule | Primary owners | Phase 2 evidence expected |
|---|---|---|---|
| Stable identity and references | Persistent pages, questions, parts, content blocks, geometry objects and assets use stable owner-issued identities. Identity is independent of array position, visible numbering, coordinates, filenames and transient UI state. | Document Core; E1–E7; E6 for AssetId | Identity/relationship contracts; reorder/reflow/restore fixtures; no index-derived identity. |
| Versioned domain payloads | Each persisted engine payload and relevant catalog/manifest has an explicit version and owner. Unknown/newer payloads must be rejected, preserved opaquely only where proven safe, or quarantined under an explicit policy; never silently dropped or defaulted. | Each engine; Document Core; Persistence | Version-domain map; serialization round-trip and unknown-version policy tests; migration design. |
| Explicit extension seams | Future content types, node/operation families, media classes and specialist adapters enter through narrow, versioned, testable contracts. No universal plugin framework is presumed. | Respective engine; Document Core | Extension-point inventory and contract tests or test doubles. |
| Semantic/derived-state separation | Canonical authored source and meaning remain separate from layout, page fragments, preview, renderer output, viewport/camera, cache and other derived/transient state. | Document Core; E1–E7; Page Flow; PDF & Print | Canonical-versus-derived field map; regenerate-derived-state tests; output snapshot contract. |
| Ownership-preserving mutation | Engine changes pass through the shared mutation/acceptance lifecycle. No engine writes directly to Persistence or takes ownership of another engine's semantics. | Document Core; Command & History; Persistence; E1–E7 | Producer-to-admission map; no-bypass and atomicity test definitions. |
| Non-destructive migration | Existing documents and user-authored source remain readable; migrations are deterministic, versioned, idempotent, recoverable and backed by authentic legacy fixtures. | Document Core; Persistence; affected engine | Version transition matrix; open/migrate/save/reopen and rollback fixtures. |
| Asset indirection and integrity | Document content stores stable AssetId references, not absolute paths as sole identity. Asset bytes, catalog, reference graph, staging, integrity and deletion lifecycle remain E6-owned. | E6; Document Core; Persistence; Backup/Restore | Asset manifest/reference contract; checksum, missing/corrupt, failed-restore and cross-device fixtures. |
| Offline and subscription continuity | Core authoring, access to owned data, save/restore and recovery do not depend on network or an active subscription. Optional connected capabilities must degrade safely and must not make user data inaccessible after subscription expiry. | Product Owner; Persistence; E6; affected engines; future service layer | Offline acceptance requirements; entitlement/data-access separation; subscription-expiry data-retention scenario. |
| Deterministic output | PDF/Print consumes a stable accepted source and matching layout/resource projections, not a screenshot of the editor viewport as canonical document content. | PDF & Print; Document Core; Page Flow; E1–E7; E6 | Stable-snapshot and semantic-output contract tests; asset-resolution and text/vector parity fixtures. |

**Important:** The shared-system reconciliation is controlling for system ownership and current dispositions. This matrix does not close Document Core, Command & History, Persistence, Page Flow or PDF & Print.

---

## 3. Engine-by-engine future compatibility matrix

## 3.1 E1 — Page & Canvas Engine

**Known future capabilities**

| Capability | Classification / delivery | Architectural preparation required now | Deferred implementation / gate |
|---|---|---|---|
| Lasso/freeform selection | Specified maturity capability; Phase 3 per E1 L3 | Selection intent must be shape/region-capable; hit-testing contract must distinguish containment, crossing and overlap; selection must not mutate domain semantics. | Implement after stable scene identity, hit-test and gesture-arbitration contracts. |
| Element rotation | Specified maturity capability; Phase 3 per E1 L3 | Define transform representation, stable transform origin/center semantics, units and round-trip rules; separate viewport transforms from persisted object transforms. | Implement after canonical coordinate and transform contracts are accepted. |
| Advanced group transforms | Specified maturity capability; Phase 3 per E1 L3 | Group identity/relationship and transform composition must preserve each element's domain semantics and stable IDs. | Implement after E1 group and peer-engine transform hand-offs are tested. |
| Advanced editing/interaction modes | Specified maturity capability; Phase 3 per E1 L3 | Extensible interaction-mode registration/routing, explicit gesture ownership, cancellation and hand-back semantics; specialized editors retain their own semantic ownership. | Add modes incrementally; no general-purpose plug-in framework. |
| Large-scene performance, spatial indexing and cache strategy | Specified maturity capability; Phase 3 L3 hardening | Indexes/caches are derived and rebuildable; invalidation keys bind to source revisions; viewport/camera state remains transient. | Profile representative large documents; implement only measured optimizations. |
| Multi-page scene presentation | Approved product architecture requirement; Phase 2 contract, implementation per approved roadmap | Page identity/order and page geometry are canonical; page fragments/layout are derived; stable page-to-question/content references survive reflow. | Page Flow and E7/E2 contracts must be settled before production pagination/reflow implementation. |

**Minimum E1 foundations to establish in Phase 2**

1. Canonical page-space coordinate frame, units, origin, axis direction, precision and conversion policy shared with E4 and PDF & Print.
2. Stable scene-item identity and explicit distinction between persisted object transforms and transient camera/viewport transforms.
3. Normalized interaction intents and gesture arbitration, including text caret/range selection versus page-element selection and specialist-editor gestures.
4. Hit-test/query contracts that can later support freeform regions and advanced spatial indexing without changing semantic ownership.
5. Group/transform contracts that preserve peer-engine payloads and submit mutations through Document Core and Command & History.
6. Derived cache/index invalidation tied to canonical source revision, never treated as authoritative document state.

**Dependencies:** E2 text bounds/caret routing; E3 math object bounds; E4 geometry coordinates and semantic hit testing; E5 chemistry object bounds; E6 asset references; E7 question/content identity and page fragments; Document Core; Command & History; Page Flow; PDF & Print.

**Proposed architecture verification cases (not execution claims):**
- E1-FC-01: persist/reopen an object transform while changing viewport zoom/pan; canonical geometry remains unchanged by camera movement.
- E1-FC-02: transform a mixed group containing text, geometry and assets; identities and owner payloads remain unchanged.
- E1-FC-03: replace a derived spatial index/cache and verify query results and rendered output remain identical to canonical source.
- E1-FC-04: reflow a logical question across pages without changing question/content identity or semantic order.

**Risk if omitted:** later lasso/rotation/group tools become coupled to ad hoc element types, while viewport coordinates or page-fragment indices become accidental persisted identities.

---

## 3.2 E2 — Text Engine

**Known future capabilities**

| Capability | Classification / delivery | Architectural preparation required now | Deferred implementation / gate |
|---|---|---|---|
| Independent character/span enlargement | Approved deferred requirement; contract in Phase 2, early Phase 3 implementation | Versioned TextBlock/TextRun model; stable run/range identity or deterministic range anchoring; per-run style/size; bidi/RTL, wrapping, shaping and PDF measurement compatibility. | Implement early Phase 3 after E1/E2/E6/E7 contracts stabilize; separate acceptance tests. |
| Advanced rich formatting and contextual controls | Specified maturity capability; Phase 3 L3 | Formatting must be range/run-based and renderer-independent; actions target the exact selected range. | Implement only supported product formatting after the text payload and selection contracts. |
| Rich clipboard | Specified maturity capability; Phase 3 L3 | Define supported rich payload, source preservation, paste sanitization and deterministic fallback for unsupported content. | Implement with Android clipboard/IME and cross-app round-trip evidence. |
| Advanced typography and font management | Specified maturity capability; Phase 3 L3 | Separate semantic style intent from resolved font files/metrics; version font references and fallback policy; do not bind canonical text to editor-only font state. | Expand typography/font embedding only after licensing, fallback and PDF compatibility review. |
| Complex mixed-script editing and long-document optimization | Specified maturity capability; Phase 3 L3 | Preserve paragraph/run boundaries, direction, Unicode source, selection and composition state; measurement must be deterministic and revision-aware. | Implement advanced workflows and performance optimizations against Arabic/Latin/diacritic stress corpora. |

**Minimum E2 foundations to establish in Phase 2**

1. Retain the owner-approved conceptual **TextBlock + TextRun** direction; complete its concrete versioned payload and migration contract without changing the approved model direction.
2. Represent paragraph direction, run-level style and mixed bidi content explicitly; do not flatten the canonical source to one string plus whole-element style fields.
3. Separate text source, shaping/layout measurements, selection/caret state and renderer-specific output.
4. Define stable measurement units and bounds shared with E1, Page Flow and PDF & Print.
5. Define how run/span formatting survives copy, move, question reordering, save/reopen, backup/restore and legacy migration.
6. Preserve source Unicode and Arabic text semantics; no unapproved normalization, trimming or rewriting.

**Dependencies:** E1 page placement/gesture routing; E7 question content and mixed block ordering; Document Core typed payload/versioning; Persistence migration; Page Flow measurement/fragmentation; PDF & Print shaping/font output; E6 for any referenced inline image/resource.

**Proposed architecture verification cases:**
- E2-FC-01: enlarge one Arabic character/span in mixed Arabic/Latin text; neighboring runs, diacritics, bidi order and wrapping remain stable.
- E2-FC-02: save/reopen and backup/restore a document with multiple independently styled runs; run boundaries and style survive.
- E2-FC-03: change renderer/font resolution while preserving canonical authored text and semantic style intent.
- E2-FC-04: move/reorder a question containing rich text without losing run identity, source order or formatting.

**Risk if omitted:** span enlargement, rich formatting and mixed-script editing would require a breaking conversion from flat text to structured runs after users already have authored content.

---

## 3.3 E3 — Mathematics & Matrix Engine

**Known future capabilities**

| Capability | Classification / delivery | Architectural preparation required now | Deferred implementation / gate |
|---|---|---|---|
| Additional symbolic domains and advanced algebra | Specified maturity capability; Phase 3 L3 | Typed/versioned expression representation; explicit node/operation families; validation/precondition contracts; stable source preservation. | Add domains and transformations with correctness fixtures and bounded behavior. |
| Advanced/specialized matrix algorithms | Specified maturity capability; Phase 3 L3 | Keep matrix semantics and operations explicit; algorithm implementation must be replaceable without changing canonical matrix data. | Add algorithms only after correctness and performance comparison. |
| CAS replaceability | Specified maturity capability; Phase 3 L3; technology choice remains deferred | Stable product-owned CAS adapter; canonical AST independent of a vendor/library; explicit capability and diagnostic mapping. | Technology evaluation and later substitution test; do not select a CAS prematurely. |
| Large-expression/matrix performance and numerical robustness | Specified maturity capability; Phase 3 L3 | Define benchmark profiles, numeric precision/error policy, cancellation and recovery semantics; caches remain derived. | Implement measured optimizations and robustness improvements. |
| Advanced editor workflows and rendering | Specified maturity capability; Phase 3 L3 | Preserve AST invariants and separate semantic expression from renderer/editor representation; stable PDF adapter. | Add advanced workflows after selection/history/accessibility contracts. |

**Minimum E3 foundations to establish in Phase 2**

1. Canonical typed and versioned math/matrix model independent of TeX/HTML, WebView and any candidate CAS.
2. Product-owned parser/operation/renderer adapters with explicit capability, error, source-preservation and version contracts.
3. Stable matrix dimensions, cell identities/order and expression-node relationships where needed by editing/history.
4. Deterministic measurement and rendering hand-offs to E1, E2, Page Flow and PDF & Print.
5. Explicit numeric precision, tolerance and error-bound policy for operations where results are numerical.
6. Offline core processing and recoverable diagnostics; no network or provider requirement for core editing.

**Dependencies:** E1 placement/interaction; E2 surrounding prose, bidi and text layout; E7 question/content model; Document Core; Command & History; Persistence; PDF & Print; Page Flow.

**Proposed architecture verification cases:**
- E3-FC-01: serialize and reopen typed expressions/matrices across a schema-version transition without changing authored source or semantic structure.
- E3-FC-02: replace the symbolic backend with a test double behind the adapter; canonical document payload remains unchanged.
- E3-FC-03: add a new node/operation family through a versioned extension point; existing node fixtures and PDF mapping remain valid.
- E3-FC-04: cancel/fail a long computation; no partial result is committed to canonical document state.

**Explicit boundary:** calculus and any other mathematical domain not included in the approved current scope must not be silently added to E3 L1/L2 or inferred from the general extensibility requirement. Any such domain requires an explicit scope and acceptance decision.

---

## 3.4 E4 — Geometry Engine

**Known future capabilities**

| Capability | Classification / delivery | Architectural preparation required now | Deferred implementation / gate |
|---|---|---|---|
| Non-operational 3D architectural foundation | Approved pre-launch future-readiness requirement, assigned to E4 L3 | Extensible coordinate and point/vector representation; primitive/solid/surface type contracts; spatial transform representation; camera/projection interfaces. | Contract/schema verification only. No 3D UI, renderer, camera interaction, construction, measurement or editing before launch. |
| Operational 3D geometry | Explicit post-launch scope; separate owner approval required | Avoid hard-coding the 2D semantic model to screen coordinates; keep 2D contracts explicit and versioned; define the narrow extension boundary. | Post-launch plan, technology review, scope and acceptance approval before implementation. |
| Loci, theorem/proof automation, CAD, projective/non-Euclidean systems | Explicitly excluded from current pre-launch scope; no approval as future commitments | Do not distort the current 2D model with speculative subsystems. Record only that future scope requires a separate decision. | No implementation or detailed design task until separately approved. |

**Minimum E4 foundations to establish in Phase 2 / pre-launch L3**

1. Preserve the approved complete dynamic 2D geometry scope and its product-owned semantic model.
2. Keep coordinate frame, units, precision/tolerance, geometric identity, construction provenance and dependency graph explicit.
3. Separate geometry semantics from E1 canvas placement, camera, generic gesture and selection infrastructure.
4. Define the narrow 3D-compatible representation boundary described in the approved E4 L3 scope, without adding operational code paths.
5. Keep vector rendering and PDF mapping separate from viewport screenshots and UI state.
6. Ensure constraints/dependency recomputation and derived geometry can evolve without changing stable object identity or persisted source meaning.

**Dependencies:** E1 canonical page-space coordinates and interaction routing; E2 label/text metrics; E3 shared numeric/vector operations; E6 for raster references; E7 question-content embedding; Document Core; Command & History; Persistence; PDF & Print.

**Proposed architecture verification cases:**
- E4-FC-01: validate 2D coordinate/transform contracts without assuming screen pixels are canonical geometry.
- E4-FC-02: validate versioned 3D point/vector, primitive/solid/surface and transform schemas using non-operational fixtures only.
- E4-FC-03: confirm no 3D UI, renderer, interaction or construction path is introduced by the pre-launch foundation.
- E4-FC-04: serialize/reopen 2D construction dependencies and verify deterministic recomputation and vector-output mapping.

**Risk if omitted:** a 2D-only representation based on screen-space values could force a breaking model conversion before a separately approved 3D extension. The solution is a narrow abstract boundary, not premature 3D implementation.

---

## 3.5 E5 — Chemistry Engine

**Known future capabilities**

| Capability | Classification / delivery | Architectural preparation required now | Deferred implementation / gate |
|---|---|---|---|
| Specialized molecular-structure editors | L3-A candidate; not approved as a release-one or automatic L3 commitment | Chemical model must distinguish semantic molecular data from specialist editor/renderer state; specialist surface remains optional and replaceable. | Separate scope, technology/license review, scientific validation and acceptance approval. |
| Apparatus/experiment drawing tools | L3-A candidate; not approved | Keep diagrams/experimental apparatus as typed content or referenced assets with clear E4/E6/E7 ownership; do not conflate with chemical formula semantics. | Separate product/ownership decision and acceptance plan. |
| Advanced typed quantitative chemistry | L3-A candidate; not approved | C2/C3/C4 boundaries and scientific validation results must allow future operation families without changing current formula/equation source. | Separate domain, curriculum, correctness and performance specification. |
| Secondary-stage curriculum support | Outside current release scope; future expansion must be possible | Curriculum/reference data must be versioned and separated from engine code; curriculum profile/track metadata must be explicit. | Separate approved curriculum coverage and content-data plan before implementation. |
| Full chemistry question bank and AI question generation | Explicitly outside current release-one scope; separate approval required | E5 must expose semantic authoring/validation contracts without owning a cloud question bank or AI provider integration. | Separate E7/product/service design and owner approval. |

**Minimum E5 foundations to establish in Phase 2**

1. Preserve the approved C1–C4 decomposition and F1–F4 release-one boundary; do not revive historical C1–C6 or superseded level proposals.
2. Keep Flutter/Dart as application foundation. WebView remains a bounded, optional, replaceable specialist surface only for the math/chemistry editors; it does not own canonical chemical data, app lifecycle, save/restore or persistence.
3. Preserve typed chemical source, formula/equation structure, validation diagnostics and teacher intent independently from specialist editor output.
4. Keep scientific validation advisory and non-destructive; distinguish correct, uncertain/needs review and confirmed error without silently rewriting teacher content.
5. Version local curriculum/reference data and define provenance, edition, track and applicability. Curriculum differences are data/profile concerns, not duplicated chemistry engines.
6. Keep core authoring, formula/equation processing, supported validation, preview and save/restore offline.

**Yemeni curriculum architecture rule:** use one shared content/reference foundation with explicit curriculum, edition, year and track metadata. A teacher may select the applicable track (including Aden/Sana'a where content differs) or customize the applicable content. Exclusions/deleted topics affect the selectable scope/profile; they do not physically erase shared source content. Do not fork C1–C4 or create separate E5 engines for curriculum variants. Detailed catalog governance and coverage remain implementation/design gates.

**Dependencies:** E2 for Arabic prose and inline text; E1 for placement/interaction; E3 only for explicitly delegated general mathematical operations; E6 for referenced media; E7 for question identity and content composition; Document Core; Persistence; PDF & Print.

**Proposed architecture verification cases:**
- E5-FC-01: load two curriculum profiles over the same content identity space; profile differences do not require duplicated engine implementations.
- E5-FC-02: add a new typed chemistry operation behind a versioned C2/C3/C4 contract while preserving existing formula/equation source.
- E5-FC-03: replace/disable the specialist editor surface; canonical chemical source remains readable, editable through supported fallback and recoverable.
- E5-FC-04: offline reopen and validate a document against the exact versioned local reference-data set recorded with that document/result.

**Risk if omitted:** curriculum-specific forks and specialist editor formats could become canonical storage, making secondary curriculum, new chemistry tools or replacement of WebView require engine-wide rewrites.

---

## 3.6 E6 — Assets Engine

**Known future capabilities**

| Capability | Classification / delivery | Architectural preparation required now | Deferred implementation / gate |
|---|---|---|---|
| Large/high-resolution media, many references, multi-page exams and large backups | Specified L3 scale/hardening capability; Phase 3 | Stable AssetId/catalog/reference graph; streamed/bounded processing; integrity metadata; storage and backup versioning. | Profile and optimize on representative named devices and large fixtures. |
| Process-death, disk-full, permission-loss and partial-write recovery | Specified L3 reliability capability; Phase 3 | Staging, verified writes, recoverable lifecycle states, compensation/reconciliation and reference-aware deletion. | Fault-injection and recovery implementation/evidence. |
| Storage/catalog migration and legacy path-based documents | Specified L3 migration capability; Phase 3 | Explicit legacy path adapter; versioned asset catalog/manifest; preserve original source/provenance; no path-as-identity assumption. | Implement deterministic migration after Core/Persistence contracts and authentic legacy fixtures. |
| Integrity, repair/relink and lifecycle concurrency | Specified L3 maturity capability; Phase 3 | Checksums, typed available/missing/corrupt states, stable reference ownership, trash/restore/purge rules and history-aware retention. | Implement repair/concurrency hardening and prove no live reference is purged. |
| Cloud sync/sharing, remote libraries, OCR/scanning, AI image processing, audio/video and new media classes | L3-A candidates; not approved | Keep the local AssetId and resolver contracts independent of any future remote transport/media class; do not make remote URLs canonical for offline content. | Each candidate needs separate product, privacy/security, storage, ownership and acceptance approval. |

**Minimum E6 foundations to establish in Phase 2**

1. Preserve the approved ID-based managed asset lifecycle; file path, filename, URI and checksum are not the asset's identity.
2. Maintain the approved storage responsibility split: application/database data under Android/data; managed media and backup/restore files under Android/media, subject to verified Android/scoped-storage implementation constraints.
3. Use staged intake, content validation, verified durable writes, catalog registration and only then a Core-accepted document reference.
4. Define reference-aware replacement/deletion, including undo/redo and in-flight operations; no deletion while a live or recoverable reference exists.
5. Define versioned backup manifest, stable-ID restore, checksum verification, rollback/reconciliation and offline resolution.
6. Preserve original asset bytes when creating derived image variants; exact pixel-edit operations remain governed by the owner-approved release-one image-edit scope.
7. Keep bundled application resources separate from user-managed assets unless explicitly promoted by a later owner decision.

**Dependencies:** E1 placement/transform; E7 question-owned ordered references; Document Core canonical reference admission; Command & History undo/redo; Persistence cross-store durability; Backup/Restore orchestration; PDF & Print resource resolution; Android storage/platform adapters.

**Proposed architecture verification cases:**
- E6-FC-01: move/rename a managed asset and restore it to a different storage root/device; AssetId and document references remain stable.
- E6-FC-02: fail after bytes are staged but before Core acceptance; no dangling document reference or unsafe orphan deletion remains.
- E6-FC-03: restore a versioned package with missing/corrupt/duplicate assets; existing valid documents remain intact and failures are explicit/recoverable.
- E6-FC-04: delete/reorder/undo a question with multiple asset references; no live or undo-restorable asset bytes are purged.
- E6-FC-05: open, edit, save and restore referenced assets offline; no network dependency is introduced.

**Risk if omitted:** absolute paths, mutable shared filenames or premature cleanup can corrupt old documents, multi-image questions, backups and future remote/local asset transitions.

---

## 3.7 E7 — Exam & Question Engine

**Known future capabilities**

| Capability | Classification / delivery | Architectural preparation required now | Deferred implementation / gate |
|---|---|---|---|
| Additional question kinds and assessment formats | Specified L3 extension seam; future kinds require product approval | Typed question/content model, stable IDs, ordered heterogeneous blocks and narrow versioned kind/renderer/validator adapters. | Add each new kind with owner, semantics, authoring, grading, pagination and output acceptance. |
| Large exams, high image counts, complex mixed content and multi-page regression | Specified L3 maturity capability; Phase 3 | Stable question identity/order independent of pages; fragments are derived references; E6 AssetIds; Page Flow measurement contracts; versioned document schema. | Stress/recovery/migration and regression implementation on representative documents. |
| Cloud question bank | Explicitly not included automatically; candidate | Keep local question/template identity and content model independent of remote catalog/sync. | Separate service, privacy, conflict, ownership and commercial approval. |
| Collaboration | Candidate; not approved | Mutation and revision contracts must not assume that a document is edited by only one future actor forever; no multi-user behavior is implemented by this requirement. | Separate concurrency, permissions, conflict-resolution and security plan. |
| Analytics and adaptive assessment | Candidates; not approved | Preserve structured question/mark/assessment semantics; keep analytics projections separate from canonical exam content. | Separate educational/product policy, data governance and acceptance decision. |
| AI question generation and OCR authoring | Candidates; not approved | Keep generated/imported content as an explicitly reviewed proposal; never bypass teacher confirmation, domain validation or Core admission. | Separate AI/OCR service, privacy, provenance, teacher-review and licensing decisions. |
| Audio/video questions and dynamic plugin marketplace | Candidates; not approved | Keep the current typed content model extensible without committing E7 to own media bytes or arbitrary executable plugins. | Separate media-class, security, storage, platform and marketplace governance. |

**Minimum E7 foundations to establish in Phase 2**

1. Stable logical identities for Test/Exam, Question, Part and content blocks; semantic order must not derive from page index, y-coordinate, fragment index or visible numbering.
2. Explicit question/part parent-child relationships and typed heterogeneous content blocks with stable ordering.
3. Multiple interleaved text/image/table/diagram/math/geometry/chemistry content blocks, with E6 AssetId references and E1-owned visual placement.
4. Keep marks attached to stable question/part identity; preserve the approved optional, integer-only grading policy and derive totals from canonical marks rather than storing competing authorities.
5. Separate numbering/display policy from persistent identity and semantic order.
6. Keep the starter template library and future template additions data-driven and editable; avoid a universal plugin framework.
7. Define schema/version/migration adapters for legacy free-form page elements and historical grade fields; no destructive reinterpretation.
8. Keep curriculum/grade/subject catalogs versioned and data-driven, with future stages/subjects possible without embedding a fixed maximum into the question engine.
9. Preserve separate editable project and exported PDF lifecycles; project deletion must not delete independently retained PDF deliverables.

**Dependencies:** E1 page placement and scene interaction; E2 text runs/measurement; E3 math content; E4 geometry content; E5 chemistry content; E6 asset identity/lifecycle; Document Core; Command & History; Persistence; Page Flow; PDF & Print.

**Proposed architecture verification cases:**
- E7-FC-01: move/reorder questions with different marks and nested parts; identity, parentage, canonical order and marks remain attached to the same logical questions.
- E7-FC-02: paginate/reflow a question containing mixed text and multiple images; block order and AssetIds survive save/reopen/restore.
- E7-FC-03: add a new typed question kind through a narrow extension contract; existing question kinds and shared-system ownership remain unchanged.
- E7-FC-04: migrate a legacy document repeatedly; migration is idempotent and preserves all recoverable question/grade/content data.
- E7-FC-05: add a template to the versioned catalog without changing the canonical question schema or hard-coded engine branches.

**Explicit candidate boundary:** AI question generation, cloud banks, collaboration, analytics, adaptive assessment, OCR authoring, audio/video and dynamic plugin marketplaces remain unapproved candidates. None is made a Phase 3 commitment by this matrix.

---

## 4. Cross-engine deferred work packages already identified

These are not new feature approvals. This section carries forward previously recorded owner decisions and prevents them from being lost inside engine-level rows.

| Work package | Owning engines/systems | Phase 2 obligation | Implementation timing / gate |
|---|---|---|---|
| Image editing inside a question | E1 + E6 + E7; E2 interaction hand-off; Core/Command/History/Persistence | Freeze interaction ownership, edit-mode entry/exit/confirm/lock behavior, image-variant/original policy, placement/reference mutation and recovery contracts. | Early Phase 3 after E1/E2/E6/E7 contracts stabilize; independent acceptance tests. |
| Move/swap/reorder questions | E7 + E1; E6 asset references; Core/Command & History/Page Flow/Persistence/PDF & Print | Freeze stable question identity/order, mixed-content preservation, mark/numbering consistency, atomic mutation, undo/redo and page reflow contracts. | Early Phase 3 after the affected shared/engine contracts and prerequisites pass. |
| Character/span enlargement | E2 + E1 + E7; Core/Persistence/PDF & Print | Freeze TextBlock/TextRun versioning, range/style semantics, RTL/Bidi/wrapping/measurement, migration and output contracts. | Early Phase 3 after E1/E2/E6/E7 contracts stabilize; independent Arabic/mixed-script acceptance tests. |
| Multi-page exams and page/question continuity | E1 + E7 + E2; Page Flow; Core/Persistence/PDF & Print | Preserve stable page/question identities, canonical page order, derived fragments, text measurement, totals/numbering continuity and output mapping. | Architecture compatibility in Phase 2; production implementation at the approved roadmap gate. Do not confuse this with the separate grading/multi-page-total handset-build trigger below. |
| Grading fields and multi-page total package | E7 + E1/Page Flow + Core/Persistence/PDF & Print | Preserve compatibility constraints only; do not advance this package in the roadmap or implement it early. | **Held for the first upcoming handset build; owner will explicitly notify when its timing arrives.** |
| Yemen multi-track curriculum | E5 reference/curriculum data + E7 grade/subject/catalog metadata | One shared curriculum content foundation with track/edition/year tags; track-specific inclusion/exclusion is data/profile behavior, not engine forks. | Contract and data-governance preparation in Phase 2; content mapping/coverage and runtime selection at their approved implementation gate. |
| Future school-platform expansion (15 domains) | Product architecture; E1–E7 and shared systems as applicable | Preserve extensible identities, catalogs, permissions, lifecycle, storage, reporting and service boundaries where already known; do not implement future domains or create speculative modules now. | Later separately planned product expansion; no current feature scope implied. |

**Sequencing safeguard:** Phase 2.5 is cancelled. No work package may be assigned to a revived Phase 2.5. Phase 2 architecture preparation stays in Phase 2; implementation follows the approved Phase 3 sequence or a later separately approved update.

---

## 5. Shared-system dependency and readiness matrix

The five shared systems remain distinct from E1–E7. Their ownership and current technical dispositions are controlled by `PHASE-2_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md` §18 and the specialist execution plans.

| Shared system | Required contribution to future compatibility | Current gate / limitation |
|---|---|---|
| Document Core | Stable canonical identities/relationships, typed payload admission, versioned envelope, immutable accepted snapshots, canonical-versus-derived boundary and non-destructive migration policy. | **OPEN / NOT CLOSED.** Its implementation-definition matrix and owner gates remain controlling. This compatibility matrix does not close Core or approve its physical schema/API. |
| Command & History | Atomic owner-directed mutations, preview/commit/cancel, undo/redo and reversible lifecycle for future transforms, question reorder, image editing and richer text. | **PHASE HOLD** until Core technical closure and separate owner authorization; IG-01…IG-08 remain open. |
| Persistence | Versioned document/catalog/asset storage, accepted-state commit, transaction/revision/CAS behavior, crash recovery and idempotent migrations. | Production conformance **NOT ESTABLISHED**; exact contracts and evidence remain separate gates. |
| Page Flow | Stable logical question/page relationships, measurement-driven pagination, derived fragments, overflow/continuity and cache invalidation. | PF-CF-01…09 remain open; PF-E6 remains conditional/provisional. |
| PDF & Print | Stable Core-accepted source snapshot; matching semantic/layout/resource projections; font/text/vector/asset fidelity; independent artifact lifecycle and platform/print acceptance. | **NOT READY / NOT ACCEPTED**; renderer, snapshot binding and output evidence remain open. |

**Cross-system non-bypass rule:** No future extension may write directly to Persistence, bypass Document Core admission, duplicate Command & History, store canonical page fragments as if they were logical questions, or let PDF & Print infer semantic content from viewport pixels.

---

## 6. AI assistant and connected-service boundary (outside E1–E7)

A possible future AI assistant (sometimes referred to in planning as E8) is **not an eighth engine in the seven-engine architecture** and is not included in the E1–E7 count.

The known future direction is provider-independent integration: isolate provider APIs from the engines, support more than one provider, manage model choice and centralized usage/quota/cost accounting, and preserve a clear distinction between free and paid model/service tiers. Provider selection, commercial terms, pricing, payment, quotas, data handling, deployment and execution remain unapproved decisions.

**Phase 2 compatibility requirement:** engine contracts must not depend directly on one AI provider. Any future AI-generated content must enter as a proposed artifact with provenance and teacher review, pass the owning engine's domain validation, and be admitted through Document Core. Core authoring and user-owned data remain usable offline and after subscription expiry.

**Deferred:** no AI provider, model, billing flow, quota system, AI question generation or production AI feature is authorized by this matrix. E5 chemistry AI generation and E7 general question generation remain distinct candidate use cases, not current engine responsibilities.

---

## 7. Consolidated risk register

| Risk | Affected areas | Consequence if not addressed | Required disposition |
|---|---|---|---|
| IDs derived from visible order/coordinates | E1, E4, E7, Core, Page Flow | Reorder/reflow/rotation changes identity or associates marks/assets with the wrong content. | Stable owner-issued IDs and identity-preservation tests. |
| Flat/unversioned content payloads | E2, E3, E5, E7, Core, Persistence | Rich text, new mathematical/chemical nodes or new question kinds require destructive schema redesign. | Typed/versioned payloads, explicit adapters and authentic migration fixtures. |
| Viewport/render output treated as canonical | E1–E5, Page Flow, PDF & Print | Editing or zoom changes semantic state; export diverges from authored content. | Canonical/derived separation and stable snapshot contract. |
| Asset paths used as identity | E6, E7, Core, Persistence, Backup/Restore | Broken links, cross-document overwrite, unsafe deletion or non-portable backups. | Stable AssetId, managed catalog, reference graph and safe restore. |
| Engine-specific forks for curriculum or future domains | E3, E5, E7 | Duplicate engines and inconsistent behavior across tracks/editions. | Shared domain model plus versioned profiles/catalog data. |
| Direct persistence writes or missing mutation lifecycle | All engines and shared systems | Undo/redo, recovery, concurrent updates and cross-engine operations become unsafe. | Core admission and Command & History boundaries; respect current authorization holds. |
| Unbounded speculative abstraction | All | Phase 2 complexity, premature dependencies and delayed current product. | Only build foundations traceable to a known requirement and a test. |
| Subscription/network coupled to user data | Persistence, E6, future AI/services | User loses access to owned documents/assets after expiry or offline use. | Separate entitlement from ownership/data access; offline and expiry tests. |
| Future candidates treated as approved features | E5, E6, E7, AI/service layer | Silent scope expansion and unplanned security/technical commitments. | Maintain explicit candidate status and separate approval gate. |

---

## 8. Phase 2 work sequence for this matrix

The following is a dependency-aware architecture sequence, not permission to bypass the controlling Phase 2 roadmap or shared-system holds.

1. **Trace requirement authority:** link each row to its controlling owner decision, engine section, roadmap item or candidate source. Resolve conflicting historical snapshots without rewriting the closed engine audit.
2. **Freeze minimum cross-engine invariants:** stable identity, semantic order, canonical/derived boundary, version domains, owner-specific payloads and mutation route.
3. **Complete the affected engine contracts:** prioritize E1 coordinates/transforms; E2 TextBlock/TextRun and measurement; E3 typed AST/matrix and adapter; E4 2D/3D boundary; E5 C1–C4 and curriculum metadata; E6 AssetId/reference/restore; E7 question/content/marks/order.
4. **Resolve shared-system prerequisites:** Core admission and schema evolution; Persistence commit/migration/recovery; Command & History lifecycle when its hold is lifted; Page Flow; PDF & Print stable snapshot and semantic output.
5. **Define architecture tests:** author only the contract/schema/serialization/migration/recovery cases needed to prove extension seams. Keep specified, authored, CI-executed, device-verified and output-verified evidence distinct.
6. **Assign Phase 3 implementation packages:** preserve the existing order and entry gates; the three teacher-requested features are early Phase 3 work after E1/E2/E6/E7 contracts stabilize.
7. **Owner review:** unresolved schema/API/technology/product choices remain visible and must not be inferred from this matrix.

### Phase 2 exit conditions for the future-compatibility track

- Every known material future capability has an approval classification and a traceable source.
- Each capability has an accountable semantic owner and all material shared-system consumers.
- The minimum present-day foundation is explicit and bounded.
- Deferred implementation stage and approval gate are explicit; candidates are not converted into commitments.
- Identity, versioning, migration, asset lifecycle, offline and output compatibility risks have a disposition.
- Critical extension points have defined architecture/contract/migration test cases.
- No existing owner-approved engine scope, level boundary, protected template, storage decision or phase sequence has been silently changed.

**Current track disposition:** INITIAL MATRIX AUTHORED — OWNER REVIEW / REQUIREMENT TRACEABILITY AND CONTRACT DETAIL REMAIN OPEN. No production code, schema, dependency, UI, test execution, CI/build, migration or runtime behavior is changed or claimed by this document.

---

## 9.1 Requirement-to-source traceability

The following references identify the controlling source for the material engine-level capabilities and cross-cutting work packages. Historical or superseded text must be read under the current authority rules in the referenced record.

| Matrix area | Controlling source reference | Traceability note |
|---|---|---|
| E1 future selection, transforms, advanced interaction and large-scene maturity | `PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md` §4.4–§4.5 | E1 L3 capability table and cross-engine ownership. |
| E2 span enlargement, rich editing, typography, clipboard and long-document maturity | `PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md` §5.4, §5.8.1 and §5.5 | TextBlock + TextRun conceptual decision and E2/E1/E7/PDF boundaries; roadmap §§91–97 assigns the three teacher requests' architecture/implementation timing. |
| E3 additional symbolic domains, advanced algebra/matrices, CAS replaceability and performance | `PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md` §6.4, §6.5 and §6.8 | L3 maturity/extension requirements and deferred technology/open-decision gates. |
| E4 2D/3D boundary and excluded geometry domains | `PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md` §7.2–§7.4; `PHASE-2_GEOMETRY_ENGINE_RESEARCH.md` sections C–G and its L3 criteria | The approved 3D foundation is non-operational; operational 3D is post-launch and separately approved. |
| E5 current chemistry scope, secondary curriculum boundary, C1–C4 architecture and L3-A candidates | `PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md` §8.0(A–G), §8.0-K.4, §8.14.7 and §8.14.9 | §8.0 is controlling; historical C1–C6 and superseded maturity text are not active requirements. |
| E6 scale, reliability, migration, repair, concurrency and L3-A media/cloud candidates | `PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md` §9.11.3–§9.11.6 and §9.11.12 | Current reconciled level allocation and candidate-only boundary supersede the earlier §9.6 draft. |
| E7 extensible question kinds, large-document maturity and excluded future candidates | `PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md` §15.4–§15.9, especially §15.6–§15.7 | Owner-approved product requirements and proposed level/acceptance material must retain their separate approval/evidence status; AI/cloud/collaboration/analytics/OCR/audio-video/plugin items remain candidates. |
| Teacher-requested image editing, question move/swap and span enlargement | `PHASE-2_ROADMAP_PROGRESS_AUDIT.md`, update “Legacy feature audit Level 1 moved into Phase 2; teacher-feature architecture groundwork” | Phase 2 architecture only; early Phase 3 implementation after E1/E2/E6/E7 contracts stabilize. |
| Grading fields and multi-page total handset trigger | `PHASE-2_ROADMAP_PROGRESS_AUDIT.md`, item `GRADING_AND_MULTI_PAGE_TOTAL — next handset build trigger` | Explicitly held for the first upcoming handset build; do not schedule or implement before owner notice. |
| Shared-system ownership, mutation, asset, Page Flow and output dependencies | `PHASE-2_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md` §18.1–§18.8 | Controlling integrated five-system map and CF-01…CF-12 carry-forward obligations. |
| Document Core schema, identity, typed payload and migration gates | `PHASE-2_DOCUMENT_CORE_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md` §§2–6 | The matrix does not approve physical schema/API or close Core. |
| Yemen multi-track curriculum, future 15-domain school platform and hybrid storage | Owner-approved project decisions in the project continuity record | These decisions are included as architecture constraints; their detailed contracts and data-governance artifacts remain to be consolidated into the relevant Phase 2 work packages. |

## 9. Controlling source records

- `PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md` §50 — Future Expansion Without Core Rebuild (owner-approved governing standard).
- `PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md` §§4–10 and §15 — E1–E7 responsibilities, maturity capabilities, approved boundaries and E7 detailed audit.
- `PHASE-2_GEOMETRY_ENGINE_RESEARCH.md` — owner-approved E4 2D scope and non-operational 3D foundation boundary.
- `PHASE-2_ROADMAP_PROGRESS_AUDIT.md` — Phase 2 scope, teacher-requested feature preparation, Phase 3 entry sequencing and handset-build trigger.
- `PHASE-2_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md` §18 — controlling five-system ownership, lifecycle, dependency and carry-forward map.
- `PHASE-2_DOCUMENT_CORE_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md` — Document Core work packages, schema/migration and integration gates.
- Owner-approved project decisions recorded in the project continuity context — hybrid Android/data and Android/media storage responsibility; Yemen multi-track curriculum model; future school-platform extensibility; and the three teacher-requested feature timing.

**No item in this matrix supersedes a more specific owner-approved source. Where a detailed technical parameter is not yet frozen, the matrix records the required design outcome rather than inventing an implementation choice.**
