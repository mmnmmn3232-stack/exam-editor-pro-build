# G4 — Command & History L2 Mutation Coverage Matrix (Working Audit)

- Repository: `mmnmmn3232-stack/exam-editor-pro-build`
- Branch: `phase-2-engine-map`
- Gate: G4 — IN PROGRESS
- Round: 1A — first-pass route-to-operation classification
- Date: 2026-12-02
- Status: **AUDIT WORKING BASELINE — proposed policies; owner approval is explicitly pending where marked**
- Authority: G1 CH-G1-R01…R12; approved DEC-CH-G2-01/-02; G3 Bundles A/B/C; shared-system and engine boundaries.
- No code, schema, tests, CI, APK, or production behavior changed.

## 1. Classification rules

1. A route observed in G1 is evidence of a current source path, not proof of runtime behavior or future product scope.
2. A command is the logical user-visible canonical mutation, not every internal setter, reflow calculation, or database write.
3. Command & History coordinates commands and inverse/replay. E1–E7 own domain payload semantics; E6 owns asset lifecycle; E7 owns question/grade semantics; Page Flow owns pagination/reflow; Document Core admits canonical candidates; Persistence commits accepted candidates.
4. Read-only navigation and output do not create history entries unless they change canonical document state.
5. “Proposed” is not “approved”; “Unverified” is not “absent”. Unknown scope and owner decisions remain explicit.
6. All future command execution must comply with DEC-CH-G2-01 and G3 implementation contracts. The present matrix does not claim those contracts exist in production.

## 2. G1 route coverage

| Operation ID | G1 route / operation | Owner and producer | Current source evidence | Canonical state / required command | Core + Persistence | Undo / redo disposition | Grouping, failure and acceptance |
|---|---|---|---|---|---|---|---|
| CH-L2-01 | Create document | Document lifecycle; Home `ExamHomePage._create` | CH-G1-R01, direct DB save | Create-document command; creates one canonical document identity and initial content | Core admission required; Persistence commits accepted creation | Proposed reversible within same open session: undo creation removes the in-session document; redo recreates same logical identity. Cross-session deletion/identity policy needs Core/Persistence contract | Single logical command. Failure leaves no visible created document/history entry. AC-CH-01 create→undo→redo; owner confirmation of deletion semantics required |
| CH-L2-02 | Open/select document | Home/editor navigation | CH-G1-R01/R02 context; exact association path only partially established | No canonical mutation; session association only | No Core mutation or Persistence write solely for opening | Excluded from history; does not clear any other open document's history | Switching active document selects its independent history; closing discards that document's history per DEC-CH-G2-02. AC-CH-02 switch A→B→A |
| CH-L2-03 | Edit title/subject metadata | Document metadata; editor controllers/Save | CH-G1-R02 | Metadata command; exact changed fields and prior values | Core validates canonical envelope; Persistence commits accepted candidate | Reversible; redo reapplies exact new values | Coalesce consecutive edits to same field only within one uninterrupted editing gesture/focus session; Save is not a command boundary. Failure retains prior accepted state and cursor. AC-CH-03 edit→undo→redo |
| CH-L2-04 | Add question | E7 question structure + relevant content engines; `ExamQuestionsPage.onAdd` | CH-G1-R03 | Add-question command; E7 owns question/part identity, ordering and grade semantics; engine payloads remain engine-owned | Core admission; Persistence commit | Reversible by removing exact inserted question graph; redo restores same identities and payload | One question creation is one logical command; internally generated numbering/reflow is included, not separate commands. AC-CH-04 add→undo→redo preserving IDs/order |
| CH-L2-05 | Edit question | E7 + participating E1–E6; `onEdit` | CH-G1-R03 | Update-question command; domain delta supplied/validated by owning engine(s) | Core admission; Persistence commit | Reversible via exact prior canonical question state; redo exact accepted result | One editor submission is one command even if multiple fields/engine payloads change. Reject stale/missing target without moving cursor. AC-CH-05 compound question edit round-trip |
| CH-L2-06 | Delete question | E7; `onDelete` | CH-G1-R04 | Delete-question command; remove logical question group and dependent references under owner contracts | Core admission; Persistence commit; E6 asset retention/cleanup deferred to asset lifecycle contract | Reversible only while required payload/assets are retained; redo reapplies deletion. If inverse dependencies unavailable, block undo without cursor movement | One logical question group deletion is one command; no partial deletion. AC-CH-06 delete→undo→redo with attached media |
| CH-L2-07 | Add page | Page Flow; editor `_addPage` | CH-G1-R05 | Add-page command; Page Flow defines page identity/order and layout rules | Core admission; Persistence commit | Reversible; redo restores same page identity and position | Single command. Selected-page UI state is not canonical unless explicitly modeled. AC-CH-07 add→undo→redo |
| CH-L2-08 | Delete page | Page Flow; `_deleteCurrentPage` | CH-G1-R06 | Delete-page command; Page Flow defines disposition of page content and minimum-page constraints | Core admission; Persistence commit | Reversible only with complete page/content snapshot; redo restores exact deletion | Compound with any required content relocation; no partial page deletion. If page cannot be restored exactly, reject undo without cursor movement. AC-CH-08 delete populated page round-trip |
| CH-L2-09 | Edit sheet settings | Sheet/template owner (Document Core envelope + applicable engine); settings page | CH-G1-R07 | Update-sheet-settings command; only changed canonical settings fields | Core admission; Persistence commit | Reversible field snapshot; redo exact values | One settings submission = one command; no-op values produce no command. AC-CH-09 settings round-trip |
| CH-L2-10 | Add/replace/remove logo | E6 asset lifecycle + sheet-settings owner; pick/remove/default callbacks | CH-G1-R07 | Asset-reference command; bytes and stable asset identity remain E6-owned | Core admission for reference change; Persistence exact accepted candidate; E6 stage/promote/retain/cleanup per G3-04 | Proposed compensated/reversible while both old/new assets retained; no destructive cleanup while reachable from History | Replace is one compound command (old ref→new ref); partial asset/document outcome forbidden. AC-CH-10 replace→undo→redo with byte/reference integrity |
| CH-L2-11 | Import PDF / embedded project | PDF & Print importer + Document Core/Page Flow/E6; editor upload/menu | CH-G1-R08 | Import-document-content command; importer creates candidate, Core admits; Page Flow owns page composition; E6 owns imported assets | Core admission once for complete candidate; Persistence commit once for accepted import | Proposed reversible as one compound command if complete prior state and assets are retained; redo reuses stable imported identities. Embedded-project replacement follows same whole-document rule | One import action is one command, not per page/element. Failure before commit leaves original document/history unchanged; post-commit recovery follows G3 A/B/C. AC-CH-11 import→undo→redo including assets |
| CH-L2-12 | Restore backup (multi-document) | Persistence/backup service; Settings import | CH-G1-R09 | Restore-batch operation; exact product scope (replace/merge/skip conflicts) and document-set semantics Unverified | Core admission per resulting canonical document; Persistence owns batch durability/recovery | Undecided pending owner scope decision. Do not model each DB write as an independent user undo by assumption | Proposed single batch boundary if user sees one restore action; atomic all-or-nothing preferred, but actual multi-document atomicity is a G5/Persistence contract. AC-CH-12 injected failure leaves documented batch outcome |
| CH-L2-13 | Legacy import (multi-document) | Legacy importer + Document Core/Persistence | CH-G1-R10 | Import-batch command; converted canonical docs; legacy conversion semantics owned by importer/domain owners | Core admission per document; Persistence batch/partial outcome contract required | Undecided pending import UX and batch contract; imported docs must not silently appear as partially undoable set | One user-started batch boundary; atomicity vs explicit partial results requires owner decision. AC-CH-13 duplicate/conflict/partial-failure cases |
| CH-L2-14 | Delete saved document | Document lifecycle; DB delete API | CH-G1-R11: caller not found in inspected 20-file Dart scope | Scope and reachable producer Unverified; do not create a production command route until owner confirms feature | If supported: Core lifecycle admission + Persistence delete/tombstone contract | Undecided; permanent delete should not be silently reversible unless retained snapshot/asset contract exists | Owner disposition required: supported feature, future feature, or excluded. AC deferred until disposition |
| CH-L2-15 | Insert tool output | E1/E2/E3/E4/E5/E6/E7 according to result; tool page | CH-G1-R12: no caller found in inspected 20-file Dart scope | Integration Unverified. If connected, insertion becomes the relevant engine-owned add/update command, not a generic tool-specific mutation model | Core admission + Persistence after producer integration | Follow the host operation's inverse/replay contract; no history entry for isolated tool-local calculations | AC deferred until reachability and supported insertion UX are confirmed |
| CH-L2-16 | Engine content edits | E1 Arabic/text; E2 math/matrix; E3 geometry; E4 SVG/graphics; E5 chemistry; E6 assets; E7 exam/question structures | Engine functional audit declarations; production command routes not evidenced by G1 baseline | Each engine emits a typed domain mutation/delta; CH wraps it as a command without interpreting payload semantics | Core admission; Persistence accepted candidate; engine supplies validation and deterministic inverse/replay or explicit compensation | Reversible only where engine declares stable inverse/replay; otherwise compensated/non-reversible with owner rationale. No blanket assumption that every engine operation is undoable | Atomic compound when one user action spans engines (e.g. question + math + asset). AC-CH-16 per-engine and cross-engine round-trip; evidence Unverified pending source/owner conformance |
| CH-L2-17 | Reorder/move/renumber questions; grades/marks; grouping | E7; question editor | G4 coverage prompt; not individually evidenced as G1 routes | Typed E7 semantic command(s); preserve stable question identity; E7 owns semantic ordering and grading rules | Core admission; Persistence commit | Reversible; redo exact order/marks/group structure | A single explicit reorder gesture is one command; derived numbering is recomputed, not stored as independent edits. Grade-grid/mark change is one logical edit per user submission. AC-CH-17 reorder and grade round-trip; exact UX scope Unverified |
| CH-L2-18 | Page reorder/move content/reflow/overflow/page settings | Page Flow; editor + engines as content producers | G1 has add/delete page and question reflow, but no separate page-reorder route proven | Page Flow command contract; content identities remain stable; reflow is derived output unless canonical page assignment is stored | Core admission; Persistence commit | Reversible from exact pre-operation canonical placement; redo deterministic. Pure derived reflow is not a separate command | One user drag/move is one command; multi-item relocation is compound. AC-CH-18 move across pages round-trip; support status Unverified |
| CH-L2-19 | Header/other sheet assets and image add/replace/remove | E6 + sheet/content owner | Logo route CH-G1-R07; general image operations are coverage prompts only | Asset-reference command plus owner-specific content mutation | Core admission; Persistence; E6 lifecycle/retention | Reversible/compensated only with retained old/new bytes and references; else reject inverse or mark non-reversible with approval | One image insertion/replacement gesture = one command; E6 asset staging is internal compound work. AC-CH-19 asset reference and byte identity |
| CH-L2-20 | Export/print/PDF output | PDF & Print; output action | G4 coverage prompt; no G1 canonical mutation route | Read-only snapshot request; must identify accepted canonical state plus current unsaved in-memory candidate according to output contract | No document commit solely for export; snapshot hand-off to PDF & Print; Persistence involvement only if explicit save requested | Excluded from history; export does not clear or add history entries | Snapshot capture must not mutate document or cursor. AC-CH-20 export after unsaved edit uses the defined current candidate |
| CH-L2-21 | Undo / redo / new command after undo | Command & History | No production implementation found in G3 R53 baseline; target behavior defined here | History cursor transitions over accepted commands only | Core admission + Persistence hand-offs for replayed canonical candidates; G3 contracts govern outcome reconciliation | Undo moves cursor only after successful inverse admission/commit; redo only after successful replay admission/commit. New command after undo discards redo branch after successful commit, not before | Failed/stale inverse/replay leaves document and cursor unchanged. AC-CH-21 failure and branch tests |
| CH-L2-22 | Grouping/coalescing/order/history limits/lifecycle | Command & History; engine/feature provides gesture boundary | Target workflow policy; no production history evidence | Deterministic ordered history entries; grouping by one user-intent boundary | Commit success precedes history publication under G3 Bundle B | Save preserves history; close discards; reopen starts fresh; each open document/session owns independent history (DEC-CH-G2-02) | Coalesce only semantically identical adjacent edits within one explicit gesture; never merge across save? Save itself does not clear, but gesture boundary still closes. History limit must be bounded; numeric budget/depth deferred to measured Phase 3 feasibility. Eviction only from oldest applied entries and must not invalidate pending inverse dependencies; if safe eviction cannot be proven, stop recording and surface limit rather than corrupting history. AC-CH-22 lifecycle/resource/branch matrix |

## 3. Proposed common workflow policies (owner confirmation where marked)

| Policy ID | Proposed rule | Status / owner |
|---|---|---|
| CH-POL-01 Logical unit | One user-intended canonical outcome = one command; internal setters, numbering, reflow and asset staging are not separate commands | Proposed; Project Owner approval required |
| CH-POL-02 Compound action | Cross-feature/engine work caused by one gesture is one compound command; all-or-nothing at the canonical outcome boundary. Partial outcomes only where product explicitly exposes partial completion | Proposed; Project Owner + affected owners; G3 contracts constrain later implementation |
| CH-POL-03 Coalescing | Coalesce only adjacent same-target/same-semantic edits during one uninterrupted gesture; never coalesce across a distinct user action | Proposed; Project Owner approval required |
| CH-POL-04 Ordering | Accepted commands are totally ordered per document session by successful commit/publication order; no timestamps as sole ordering authority | Derived from DEC-CH-G2-02 and G3-B; details G5 |
| CH-POL-05 Redo branch | A new command after undo discards the redo branch only after the new command is accepted and committed; failed new command preserves redo branch | Proposed; Project Owner approval required |
| CH-POL-06 Unavailable inverse | Reject undo/redo with actionable error; document and cursor unchanged; do not skip or partially apply participant | Proposed; Project Owner + engine owners |
| CH-POL-07 Asset retention | Assets referenced by any retained undo/redo state remain reachable; cleanup cannot invalidate inverse/replay | Required by E6/G3-04 direction; technical contract later |
| CH-POL-08 Resource limit | Bounded history with measured memory/asset budget; no arbitrary fixed depth selected in audit. Eviction only when dependency-safe; otherwise refuse new history capture safely and surface explicit limitation | Proposed; Project Owner approval and Phase 3 measurement |
| CH-POL-09 Lifecycle | Save preserves in-memory history; close discards it; reopen starts new history; independent history per open document/session | **Approved: DEC-CH-G2-02** |
| CH-POL-10 Cursor safety | Cursor changes only after inverse/replay outcome is authoritatively accepted; failure, stale target or indeterminate outcome does not advance cursor until G3 reconciliation resolves | Required by G3 Bundles A/B; implementation contract deferred |
| CH-POL-11 Read-only output | Export/print requests capture a defined document snapshot and do not themselves create commands or alter History | Proposed; PDF & Print/Core owner confirmation in G5 |
| CH-POL-12 Restore batches | **Approved policy:** one user-initiated backup/legacy restore is one batch boundary; default expected outcome is all-or-nothing. Any permitted partial result must be explicitly surfaced with per-document outcomes; silent partial success is prohibited. | Owner-approved G4 Round 1B/1C; exact UX, conflict handling, technical atomicity and recovery remain assigned to G5 / Persistence |

## 4. Acceptance scenario index (definitions only; no tests authored or run)

- AC-CH-01 create → undo → redo, preserving document identity and visible list state.
- AC-CH-02 switch between two open documents; each history remains isolated; close/reopen resets only the closed document's history.
- AC-CH-03 metadata edit → undo → redo; no-op and coalescing boundaries.
- AC-CH-04/05 add/edit question including multi-engine payloads; preserve identity and semantic order.
- AC-CH-06 delete question with media; undo restores exact question and referenced asset bytes.
- AC-CH-07/08 add/delete populated page; preserve page identity, content placement and order.
- AC-CH-09/10 settings and logo replacement round-trip; failure cannot orphan/destroy referenced assets.
- AC-CH-11 PDF/embedded import as one compound document outcome; undo/redo restores exact prior/imported state.
- AC-CH-12/13 backup/legacy batch conflict and injected failure outcomes; no undocumented partial state.
- AC-CH-16/17/18/19 engine, question-order/grade, page-flow and asset cross-engine inverse/replay.
- AC-CH-20 export after unsaved edit; exact snapshot selection and no History mutation.
- AC-CH-21 undo/redo failure, stale target and redo-branch preservation/disposal.
- AC-CH-22 history limit, coalescing, deterministic ordering, save/close/reopen and document switching.

## 5. Open owner dispositions (do not silently infer)

1. Confirm the proposed logical-command unit, compound all-or-nothing boundary, coalescing, redo-branch rule and unavailable-inverse behavior (CH-POL-01/02/03/05/06).
2. Decide whether document deletion is an in-scope user feature (CH-L2-14).
3. Complete G5 definition and evidence for backup/legacy restore UX, conflict handling, and technical feasibility of the approved all-or-nothing default; any permitted partial result must be explicitly reported per document (CH-L2-12/13; CH-POL-12).
4. Confirm whether tool-produced results are intended to be insertable into the document and their supported entry point (CH-L2-15).
5. Confirm exact supported question ordering, grading, image and page move operations; the matrix currently records these as coverage obligations where G1 did not prove a route.
6. Confirm output snapshot selection for unsaved edits jointly with Document Core and PDF & Print (CH-POL-11; resolve integration details in G5).

## 6. Explicitly deferred to G5 / Phase 3

- Core candidate admission receipt and exact candidate binding; Persistence commit/reconciliation, outbox/inbox and History publication recovery: G3 Bundles A/B.
- E6 stable AssetId, reference graph, staging/finalization, retention and cleanup: G3 Bundle C.
- Engine-specific inverse/replay and compound conformance: engine owner contracts and Phase 3 proof; no domain semantics transferred to CH.
- Page Flow canonical placement/reflow contract and representative move cases.
- Restore batch transaction/partial-result contract.
- Numeric history depth/memory budget: Phase 3 measurements, not an arbitrary audit guess.
- Device/runtime evidence and all execution tests: Phase 3.

## 7. Current round disposition

This first-pass matrix accounts for all 12 G1 route IDs and separates confirmed source routes from coverage prompts and unverified product scope. It does **not** close G4: operation coverage and policy owner decisions remain to be reconciled, and G5 cross-system details remain deferred. No requirement is marked Present/Verified and no production implementation is implied.


## G4 Round 1B — policy adjudication package (2026-12-02)

This section converts the open workflow-policy discussion into one coherent recommended baseline for owner disposition. It does not claim owner approval merely because the audit is progressing.

| Policy | Recommended disposition | Why this is the least-surprise safe rule | Boundary / later proof |
|---|---|---|---|
| CH-POL-01 Logical command unit | **Adopt:** one completed user-intent that changes canonical document state is one command; implementation setters and derived recalculation are not commands | Matches user-visible intent and prevents noisy/inconsistent history | Engine adapters must emit one typed mutation per completed intent; Phase 3 |
| CH-POL-02 Compound action | **Adopt:** one gesture spanning multiple owners is one compound command; canonical outcome is all-or-nothing. No silent partial success | Prevents question-without-image, page-without-content, or half-applied cross-engine outcomes | G3 reconciliation/outbox and E6 compensation contracts remain prerequisites; G5 maps integration |
| CH-POL-03 Coalescing | **Adopt:** coalesce only consecutive edits to the same semantic target/property during one continuous gesture; terminate at gesture completion, target change, command-type change, explicit commit boundary, or focus/session end | Keeps typing/dragging usable without merging distinct user actions | Gesture boundaries supplied by feature owners; Phase 3 UX integration |
| CH-POL-04 Ordering | **Retain:** deterministic per-document-session order follows accepted commit/publication sequence; wall-clock timestamps are metadata only | Avoids clock ties/skew and preserves a single history cursor | G5 confirms cross-system ordering and publication recovery |
| CH-POL-05 Redo branch | **Adopt:** after undo, a new command invalidates the redo branch only after that new command is authoritatively accepted and committed; rejected/failed/indeterminate command does not destroy redo | Avoids loss of redo on failed edits | Depends on G3 authoritative outcome/reconciliation |
| CH-POL-06 Unavailable/stale inverse | **Adopt:** fail the entire undo/redo operation; preserve canonical document and cursor; show actionable failure; never skip a participant or partially replay | Prevents silent document corruption and cursor/document divergence | Engine inverse availability and asset retention proven in Phase 3 |
| CH-POL-07 Asset retention | **Retain as mandatory:** all assets reachable from current state or retained history states stay available; cleanup only after no retained state can reference them | Required for exact undo/redo of media changes | E6 lifecycle contract G3-04; Phase 3 evidence |
| CH-POL-08 Resource limits | **Adopt:** bounded history, but no fixed count/byte threshold in audit. Evict only oldest applied entries whose dependencies are proven safe; never evict entries needed by redo/current inverse. If safe retention cannot be guaranteed, reject recording of the new history operation with explicit user-visible limitation rather than corrupting state | Safe failure is preferable to lossy or broken history | Numeric budget and fallback UX require Phase 3 device measurements |
| CH-POL-09 Lifecycle | **Already approved; unchanged:** save preserves session history; close discards it; reopen starts fresh; each open document/session has independent history | Binding DEC-CH-G2-02 | No re-approval |
| CH-POL-10 Cursor safety | **Mandatory:** move cursor only after authoritative inverse/replay success; unresolved/indeterminate outcome blocks further history transitions until reconciled | Prevents cursor drift | G3 Bundles A/B |
| CH-POL-11 Output snapshot | **Recommend:** export/print is read-only and captures the latest in-memory canonical candidate, including unsaved edits; it does not implicitly save or create a history entry | What the user sees in the editor is what the output should represent; implicit save would be surprising | Core/PDF owner to confirm snapshot API in G5 |
| CH-POL-12 Restore batches | **Recommend:** one user-initiated restore is one batch boundary; preflight conflicts before applying. Default to all-or-nothing. If technical/product constraints require partial completion, it must be an explicit reported outcome with per-document results, never silent partial success | Avoids ambiguous mixed restore state | Backup/legacy owners + Persistence must decide actual atomicity and UX in G5 |

### Consolidated owner disposition — APPROVED (2026-12-02)

**Project Owner decision: APPROVED as recommended, without amendment.** This approval covers the complete G4 Round 1B policy baseline CH-POL-01 through CH-POL-12. In particular, CH-POL-01/02/03/05/06/08/11/12 are approved product-level policies; CH-POL-04/07/09/10 remain binding or derived constraints and are retained unchanged. DEC-CH-G2-02 remains the prior binding lifecycle decision and is not reopened.

Approval establishes the Phase 2 audit policy baseline only. It does not establish production implementation, technical conformance, requirement presence, or test evidence. Numeric history limits, implementation mechanisms, cross-system transaction/recovery guarantees and device measurements remain deferred to their assigned later gates.

### Remaining scope decisions (separate from policy approval)

- CH-L2-14 document deletion: not proven reachable in inspected source; classify as **out of current evidenced scope** unless product owner explicitly requires it.
- CH-L2-15 tool-output insertion: not proven reachable; classify as **out of current evidenced scope** unless an engine owner identifies an actual supported insertion workflow.
- CH-L2-17 question reorder/renumber/grade/grouping, CH-L2-18 page move/reorder, CH-L2-19 general image operations: retain as **required capability coverage prompts** only where they are in approved product requirements; route/source evidence and exact UX remain unverified. Do not treat these prompts as proof of implementation.
- CH-L2-12/13 restore: preserve as supported migration/restore workflow candidates; precise batch behavior remains G5 owner contract.
 
### Round 1B disposition

The policy baseline is owner-approved without amendment as recorded above. G4 remains OPEN solely for the remaining operation-scope reconciliation and completion of its exit traceability; owner policy adjudication is no longer a blocker. No code, tests, CI, APK or runtime behavior was changed or verified.

## G4 Round 1C — owner approval and scope adjudication (2026-12-02)

**Owner decision:** The complete CH-POL-01…CH-POL-12 policy baseline is APPROVED without amendment.

**Scope dispositions:**
- **CH-L2-14 — delete saved document:** out of the current evidenced scope. No command route is added unless a supported product requirement and reachable workflow are established.
- **CH-L2-15 — insert tool output:** out of the current evidenced scope. No generic insertion command is assumed without a supported insertion workflow and owning feature contract.
- **CH-L2-12/13 — backup and legacy restore:** retain as batch workflow candidates. One user-initiated restore is one batch boundary; default expected outcome is all-or-nothing. Any permitted partial result must be explicitly surfaced with per-document outcomes. Exact UX, conflict policy and technical atomicity/recovery are assigned to G5 and the Persistence/restore owners.
- **CH-L2-17 — question reorder/renumber/grades/grouping:** retain as coverage obligations only to the extent required by approved E7 product scope. E7 owns semantic rules; no current implementation route is inferred.
- **CH-L2-18 — page reorder/move/reflow:** retain as Page Flow coverage obligations only where approved product scope requires them. Derived reflow is not an independent command; an explicit user move is one logical command.
- **CH-L2-19 — general image operations:** retain as E6/owning-engine coverage obligations only where approved product scope requires them. Asset staging/retention remains E6-owned; no unverified producer route is asserted.
- **CH-L2-20 — output snapshot:** export/print reads the latest in-memory canonical candidate, including unsaved edits, and does not implicitly save or mutate History. Snapshot hand-off mechanics remain a G5 integration detail.

**G4 remaining work:** complete the row-by-row exit reconciliation for CH-L2-01…CH-L2-22, ensuring each row is either in evidenced/approved scope or explicitly excluded/deferred with owner and later-gate assignment, and trace every supported operation to its acceptance scenario and evidence method. G4 remains OPEN until that reconciliation is recorded. This is still audit/specification work only; no implementation, test authoring/execution, CI, APK, device, PDF or print work is authorized.


## G4 Round 1D — row-by-row exit reconciliation (2026-12-02)

This reconciliation completes the coverage-classification and traceability pass for CH-L2-01…CH-L2-22. Source-backed means a route was found in the bounded G1 baseline; it does not mean Command & History, Core admission, or runtime behavior is implemented. Conditional means the operation is retained only where approved product scope requires it. Acceptance cases are specifications for later verification, not executed tests.

| Row | Reconciled disposition | Owner / route basis | Acceptance and evidence method | Remaining assignment |
|---|---|---|---|---|
| CH-L2-01 | In scope; canonical create | Document lifecycle; G1-R01 | AC-01: trace create/save/identity; later undo-redo test | G5 Core/Persistence; runtime proof later |
| CH-L2-02 | Session/navigation only; not canonical mutation | Home/editor; G1-R01/R02 context | AC-02: verify switching adds no mutation/history and histories remain isolated | Session lifecycle proof later |
| CH-L2-03 | In scope; canonical metadata mutation | Editor metadata/save; G1-R02 | AC-03: trace changed fields/prior values; later round-trip/coalescing test | G5 Core/Persistence |
| CH-L2-04 | In scope; canonical question creation | E7 + participating engines; G1-R03 | AC-04: stable question identity/order; later compound round-trip | G5 engine/Core/Persistence edges |
| CH-L2-05 | In scope; canonical question edit | E7 + participating engines; G1-R03 | AC-05: trace editor submission/delta; later compound inverse/replay | G5 engine/Core/Persistence edges |
| CH-L2-06 | In scope; canonical question deletion | E7; G1-R04 | AC-06: trace target/dependencies; later restore question and asset references | G5 E6 retention/recovery |
| CH-L2-07 | In scope; canonical page creation | Page Flow; G1-R05 | AC-07: trace page identity/order; later add-undo-redo | G5 Page Flow/Core/Persistence |
| CH-L2-08 | In scope; canonical page deletion | Page Flow; G1-R06 | AC-08: trace populated-page disposition; later exact round-trip/failure test | G5 Page Flow atomicity |
| CH-L2-09 | In scope; canonical sheet-settings mutation | Sheet/template owner; G1-R07 | AC-09: trace canonical fields; later no-op and round-trip | G5 Core/Persistence |
| CH-L2-10 | In scope; canonical asset-reference mutation | Settings owner + E6; G1-R07 | AC-10: separate reference from bytes; later byte/reference integrity test | G5 E6 AssetId/retention/cleanup |
| CH-L2-11 | In scope; compound canonical import | Importer + Core/Page Flow/E6; G1-R08 | AC-11: trace import entry/candidate; later whole-document undo/failure test | G5 import admission/persistence/asset recovery |
| CH-L2-12 | Batch workflow candidate; exact UX unresolved | Backup/Persistence; G1-R09 | AC-12: trace producer/per-document writes; later injected failure proves atomic or explicit partial result | G5 batch UX/conflicts/atomicity |
| CH-L2-13 | Batch workflow candidate | Legacy importer + Core/Persistence; G1-R10 | AC-13: trace conversion/batch boundary; later duplicate/conflict/partial-failure matrix | G5 batch contract |
| CH-L2-14 | Excluded from current evidenced scope | G1-R11: no caller found for delete API in inspected baseline lib Dart scope | No active AC; reopen only with supported requirement and reachable producer | No current assignment; reassess only if scope changes |
| CH-L2-15 | Excluded from current evidenced scope | G1-R12: no tool-result caller/integration in inspected baseline source | No active AC; reopen only with evidenced insertion workflow and owner contract | No current assignment; reassess only if scope changes |
| CH-L2-16 | Conditional E1-E7 coverage obligation; not a proven generic route | Each engine owns payload semantics; G1 does not prove production command participants | AC-16: later engine conformance and cross-engine inverse/replay fixtures | G3 Bundles A/C; G5 edge mapping; proof later |
| CH-L2-17 | Conditional E7 coverage obligation; exact UX unverified | E7 owns semantic order/grades; no separate G1 route | AC-17: confirm approved scope, then later preserve IDs/order/marks in round-trip | E7 scope; G5 only cross-system edges |
| CH-L2-18 | Conditional Page Flow obligation; explicit move route unproven | Page Flow; G1 proves add/delete and question reflow only | AC-18: separate explicit move from derived reflow; later cross-page round-trip | G5 Page Flow/Core/Persistence |
| CH-L2-19 | Conditional E6/engine obligation; general image routes unverified | E6 owns asset lifecycle; G1 proves logo route only | AC-19: later producer trace and stable reference/byte identity | G5 E6/engine ownership |
| CH-L2-20 | Read-only output; not a mutation/history command | PDF & Print; G1 identifies output as read path | AC-20: verify latest in-memory candidate incl. unsaved edits; no save/history mutation | G5 snapshot hand-off; output proof later |
| CH-L2-21 | Required History workflow; production implementation not evidenced | Command & History; G3-R53 found no production command/history module in inspected tree | AC-21: later stale/failure/cursor/redo-branch tests against authoritative commit outcome | G3 Bundles A/B; G5 integration; implementation proof later |
| CH-L2-22 | Required History policy workflow; production implementation not evidenced | Command & History; DEC-CH-G2-02 and approved G4 policies | AC-22: later ordering/gesture/resource/lifecycle test matrix | Numeric budget requires Phase 3 measurement; G3/G5 dependencies |

### Reconciliation result

- Source-backed canonical routes: CH-L2-01 and -03…-13. CH-L2-12/-13 remain batch workflow candidates; exact batch UX and atomicity belong to G5.
- CH-L2-02 is session/navigation only. CH-L2-20 is read-only output; neither is a canonical mutation command.
- CH-L2-16…-19 are conditional coverage obligations, not implementation claims.
- CH-L2-14/-15 are excluded from current evidenced scope under the owner-approved Round 1C disposition.
- CH-L2-21/-22 are required History workflows, but production implementation is not evidenced.
- Each row now has a scope disposition, owner/route basis, acceptance reference or explicit non-activation reason, evidence method, and later assignment.

### G4 exit assessment

The G4-specific exit criteria are MET at the audit/specification level: all 22 rows have explicit dispositions; supported and conditional operation families have undo/redo or read-only treatment; exclusions have rationale; CH-POL-01…12 are approved and recorded; and technical/cross-system proof is assigned to G5 or a later implementation/verification stage. No acceptance case is represented as an executed test.

**G4 disposition: CLOSED — L2 COVERAGE AND HISTORY WORKFLOW SPECIFICATION COMPLETE (2026-12-02).** This does not close G5/G6 or establish implementation or technical conformance. G5 remains NOT STARTED. Command & History implementation remains under the separate PHASE HOLD. No code, schema, API, migration, tests, CI, APK, device, PDF or print work was performed or authorized.
