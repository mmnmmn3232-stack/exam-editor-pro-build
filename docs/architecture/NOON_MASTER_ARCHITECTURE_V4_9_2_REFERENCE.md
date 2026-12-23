# NOON MASTER ARCHITECTURE

## Repository Architecture, Ownership & Implementation Governance

**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`   **Baseline commit:** `217a9cb4169d6d64522e8ecfdbcd16417408a039`   **Architecture:** Feature-oriented Layered Modular Monolith   **Document status:** Integrated Review V4.9.2 — Approved Revision (scope-limited); other governing decisions retain their stated approval status.  **Revision scope:** Two additional approved architectural clarifications: cross-layer result and error contracts, and Backup and Restore ownership boundaries. V4.9.1 content and baseline are retained except for these explicitly identified additions and the necessary revision-status updates.   **Authority:** Intended repository-wide governing architecture

**Revision note:** V4.9.2 carries forward V4.9.1, including the owner-approved third amendment on ownership of Repository contract definitions, and adds two further approved clarifications. The Cross-Layer Result and Error Contracts are inserted into §2.2, with a governing cross-reference in §2.4. Backup and Restore Ownership Boundaries are added under §5.3 Persistence. These additions clarify outcome ownership, classification, translation and preservation across layers, and the division of backup/restore responsibilities among Application, Command & History, Persistence, E6, other responsible engines and Document Core. They do not change the four-layer model, feature/engine/system counts, dependency direction, repository baseline or implementation status, and do not resolve detailed implementation protocols. The earlier V4.9 Appendix E authority-register clarification for ADR-001 and ADR-002 is retained. This documentation revision is approved only within the stated revision scope; it does not constitute final approval of the entire master architecture, implementation, deployment, Phase 3 authorization or publication to the repository.

---

# 1. PURPOSE AND AUTHORITY

This document defines the repository-wide architecture, responsibility ownership, dependency rules, implementation boundaries, acceptance criteria, transition strategy and governance requirements for NOON.

It is the intended governing reference for the entire repository, not merely for one branch, feature, engine or migration effort.

It establishes:

- The architectural model.
- The four logical layers and their dependency direction.
- The four functional features.
- The seven specialized engines.
- The five shared systems.
- Shared Presentation Foundations.
- Ownership boundaries and architectural invariants.
- The existing repository baseline.
- The future mapping of current code.
- Implementation and acceptance requirements.
- Repository governance and change control.

This document does not claim that the future architecture has already been implemented.

No source rewrite, database migration, branch modification, merge, release or repository settings change is authorized merely by this document.

Approval of the architecture establishes architectural direction. It does not automatically authorize implementation, migration, publication, repository configuration changes or release activities. Each such activity requires its own applicable authorization.

For this V4.9.2 review document, statements must be read using the following evidence and decision labels:
- **Proposed governing decision — pending final approval:** a target architectural rule proposed by this document but not yet approved by the user.
- **Existing verified invariant:** a current behavior supported by identified code or test evidence, limited to the inspected scope.
- **Existing implementation observation:** a description of current code structure or behavior; it is not automatically a target decision or proof of repository-wide behavior.
- **Open design decision:** a matter whose detailed contract, policy or choice remains unresolved.
- **Implementation accepted:** a status that may be used only after the applicable implementation and verification evidence exists.

Approval of this master document must not be used to imply that a standalone ADR was published, a repository setting was changed, or an implementation requirement was completed.

# 2. PROPOSED GOVERNING ARCHITECTURE — PENDING FINAL APPROVAL

## 2.1 Architecture model

**Feature-oriented Layered Modular Monolith**

NOON remains one Flutter application organized by functional features and supported by four flexible logical layers.

**Framework-alignment boundary:** The four-layer model (Presentation, Application, Domain and Infrastructure), its ownership rules and its dependency direction are NOON-specific architectural decisions. They are not presented as a four-layer architecture prescribed by Flutter. Flutter's own guidance strongly emphasizes separation of concerns through UI and Data layers, with Views/ViewModels and Repositories/Services; it treats an additional Domain layer as conditional on complexity. NOON deliberately adopts a more explicit four-layer model to govern its engines, shared systems, document acceptance boundaries and cross-feature workflows. This is a project-level design choice, not a claim about Flutter's mandatory architecture.

The architecture is not a collection of independent microservices. It is a modular monolith with explicit responsibility and dependency boundaries.

## 2.2 Four logical layers

### Presentation

Owns:

- Screens and widgets.
- User interaction.
- Rendering and visual feedback.
- Views and ViewModels as the default organizational pattern for non-trivial presentation flows.
- Presentation-specific state.
- Shared application UI design definitions.
- Shared responsive and adaptive layout policies.

Presentation organization follows Flutter's strongly recommended View / ViewModel separation as the default for each meaningful UI feature: a View represents the feature's coherent UI surface, and its corresponding ViewModel owns that View's presentation logic and UI state. The View renders display-ready state and forwards user intent; the ViewModel exposes immutable or read-only UI state, manages presentation-specific loading/error state and invokes the appropriate application-facing contract. A View is a coherent collection of Widgets, not an individual Widget by definition; therefore, do not create a separate ViewModel for every small or purely presentational widget. A narrowly scoped exception may omit a separate ViewModel only for a genuinely trivial view with no independent presentation logic, asynchronous work, coordination or meaningful state beyond simple local widget interaction; the exception and reason must be documented when it departs from the feature default. This is a proportional implementation rule, not a general exemption for complex screens. ViewModel actions are presentation-level requests: they are not themselves NOON document commands, do not confer document-change authority and must not bypass the Application, Command & History or Document Core contracts. ViewModels must not absorb domain rules, persistence implementation details or cross-engine ownership.

Must not own:

- Permanent document truth.
- Database implementation details.
- Engine domain rules.
- Final document acceptance authority.

### Application

Owns:

- Use-case orchestration for meaningful application workflows and cross-boundary coordination.
- Coordination of operations across domain contracts.
- Application workflows.
- Transaction coordination where required.
- Calls to domain services and infrastructure-facing ports.
- Application-facing contracts for user preferences, including appearance preferences.

Application use cases are not required as ceremonial wrappers around every trivial method or single repository call. Introduce or retain a use case when it expresses an application workflow, coordinates multiple collaborators, enforces an application-level sequence or failure policy, or provides a meaningful reusable/testable boundary. A ViewModel may invoke a read-only Repository contract directly for a simple query when that query requires no application workflow, cross-repository coordination, application policy or protected boundary; the contract must remain an inward-defined abstraction, and Presentation must never access its Infrastructure implementation. Use an Application query/use case when the read requires orchestration, transformation governed by application policy, coordination, authorization or a stable workflow boundary. Where a NOON invariant requires an Application boundary—particularly for document commands, candidate mutation, acceptance, history, persistence coordination, import/restore or other protected workflows—that boundary remains mandatory regardless of workflow size. No direct Repository call may be used to bypass those boundaries or create a competing owner of shared state. This proportionality rule must not be used to let Presentation or ViewModels bypass required Application contracts.

Must not become a replacement for domain ownership or a universal state container.

### Domain

Owns:

- Stable domain concepts.
- Domain rules belonging to the relevant engine or domain system.
- Domain contracts and invariants.
- Document and question semantics.

Domain is a logical architectural layer containing concepts, contracts, invariants and rules owned by their respective domain engines and systems.

Domain is not a centralized implementation owner for all business rules.

Each engine retains ownership of its own domain rules, validation policies and internal models. Shared domain concepts must not become a mechanism for transferring engine-specific responsibilities into a centralized domain module.

Cross-engine coordination must occur through explicitly defined contracts and orchestration boundaries without violating ownership.

### Infrastructure

Owns:

- Database adapters.
- File-system and platform adapters.
- External package integrations.
- Concrete persistence and recovery mechanisms.
- Technical implementations of inner contracts.
- Concrete storage and restoration adapters for application preferences.

Infrastructure may depend on the inner contracts and types needed to implement them. It must not depend on hidden implementation details of the domain.

Infrastructure provides technical implementations and adapters. It does not acquire ownership of business rules merely because those rules depend on storage, rendering or platform services.

### Cross-Layer Result and Error Contracts

#### 1. Purpose and Scope

Architectural contracts that cross NOON's layer boundaries and produce outcomes or failures affecting correctness, state consistency, recovery, retry, or user reporting must use explicit, technology-neutral result and error semantics.

These contracts establish how successful outcomes, rejected operations, and failures are represented, translated, and propagated across architectural boundaries without losing their meaning or the information required for correct handling, recovery, or reporting.

This rule applies to relevant contracts crossing Presentation, Application, Domain, and Infrastructure. It does not require every interaction between layers to introduce a dedicated result or error type where no such architectural distinction is necessary.

It does not establish a new layer, shared system, engine, or centralized error-handling owner.

#### 2. Contract Ownership

The ownership of each result or failure contract follows the architectural responsibility that the contract represents, as established by this architecture and its approved ownership decisions.

A layer, engine, shared system, or component defines the result and failure semantics of the contracts for which it is the responsible architectural owner. Physical placement or implementation location alone does not establish ownership.

A contract consumer must respect the meaning and authority of the owning contract. It must not independently redefine the owner's success criteria, rejection rules, or failure semantics.

Where a contract crosses multiple responsibility boundaries, each boundary must preserve the distinction between the responsibility it owns and the outcome supplied by the other responsible components.

#### 3. Outcome Classification

Contracts must distinguish materially different outcomes whenever that distinction affects correctness, state consistency, recovery, retry, or user reporting.

Depending on the responsibility involved, these may include:

- Successful completion.
- Domain rejection or validation failure.
- Contract violation or invalid operation.
- Unavailable or unsupported capability.
- Transient technical failure.
- Concurrency or revision conflict.
- Indeterminate operation outcome, where completion or durable commitment cannot yet be established.
- Failure occurring after an earlier stage has successfully completed, including post-commit publication or notification failure.

These categories are illustrative, not a mandatory universal enumeration. Each responsible contract owner defines the exact outcomes and distinctions required by that contract's architectural responsibility.

In particular, a domain rejection must not be represented as an infrastructure failure, and an indeterminate durable outcome must not be reported as a confirmed failure or success without the evidence required to establish that result.

#### 4. Translation and Propagation

A layer may translate an outcome received from a lower-level contract into an outcome appropriate to its own boundary.

Such translation must preserve:

- The essential meaning and classification of the original outcome.
- The relevant operation and state context.
- Any information required to determine whether the operation completed, was rejected, or remains indeterminate.
- The recovery or retry implications, where applicable.
- The distinction between failures occurring before and after an irreversible or durable side effect.

Infrastructure must translate technology-specific failures into the failures defined by the relevant inward-facing contracts. Database exceptions, file-system errors, platform exceptions, and framework-specific types must not leak across inward-facing architectural boundaries.

Translation must not silently convert one materially different outcome into another.

#### 5. Layer Responsibilities

The cross-layer handling of outcomes must respect the responsibilities of the four architectural layers:

- Domain: Defines and returns domain-owned decisions, validation outcomes, and domain failures. It must not depend on Infrastructure-specific exception types or technical implementation details.
- Infrastructure: Implements inward-facing contracts and translates technical failures into the contract-defined outcomes appropriate to the capability it implements. It does not redefine domain or application policy.
- Application: Coordinates outcomes across application workflows and translates them into application-facing results where required. It must preserve relevant distinctions from the underlying domain and infrastructure outcomes and must not claim completion when a required workflow stage has not completed.
- Presentation: Receives application-facing outcomes, or the explicitly permitted read-query outcomes, and determines how to communicate them through the user interface. It must not independently reinterpret domain decisions, persistence guarantees, or operation completion.

These responsibilities do not make any layer a universal owner of all errors. Ownership remains with the contract and architectural responsibility that define the relevant behavior.

#### 6. Preservation of State and Completion Guarantees

The reported outcome of an operation must accurately reflect the stage reached and the guarantees actually achieved.

In particular:

- Successful in-memory acceptance must not be represented as successful durable persistence unless the required durable commitment has been established.
- A failed post-commit publication or notification must not be reported as though the preceding durable commitment had necessarily failed.
- An indeterminate durable operation must remain distinguishable from a confirmed rejection or confirmed successful commitment until its state is resolved according to the applicable recovery contract.
- A failure in a later workflow stage must not erase or misrepresent a successfully completed earlier stage.
- Retry or recovery must follow the owning contract's rules and must not create duplicate effects, inconsistent state, or a competing source of truth.

Specialized acceptance, command, history, persistence, recovery, engine, and shared-system contracts remain authoritative for their respective lifecycle and state guarantees.

#### 7. No Lossy Generic Failure Handling

Distinct outcomes must not be collapsed into a generic success/failure response when doing so would discard information required for:

- Correctness and state consistency.
- Determining whether an operation completed.
- Retry and recovery decisions.
- Concurrency and revision handling.
- Accurate user reporting.
- Preserving the authority of the responsible engine or shared system.

A simplified presentation message is permitted, provided that the underlying application-facing outcome retains the distinctions required for correct handling.

#### 8. Relationship to Specialized Contracts and Implementation Choices

This rule establishes consistency across architectural boundaries. It does not replace, duplicate, or weaken specialized contracts and decisions defined elsewhere in this architecture or in its governing audit documents.

It does not mandate a particular programming-language construct, exception hierarchy, Result/Either type, error-code format, serialization scheme, or error-handling library. Those implementation choices must satisfy the ownership, propagation, and preservation requirements established by this rule.

The detailed behavior of each engine and shared system remains governed by its own approved responsibility, lifecycle, and acceptance contracts.

#### 9. Evidence and Compliance

The existence of this architectural rule does not establish that current implementations comply with it.

Compliance must be demonstrated through evidence tracing representative contracts across:

- Their defining architectural owners.
- Their callers and consumers.
- Any translation or propagation between layers.
- The preservation of outcome meaning and relevant context.
- The handling of retry, recovery, and state consistency.
- Tests covering materially distinct success, rejection, failure, and indeterminate outcomes where applicable.

Implementation compliance must be assessed from actual source code and executed verification evidence, not inferred from the presence of documentation or declared interfaces.

## 2.3 Composition Root

App Composition / Composition Root exists outside the four logical layers.

It is responsible for:

- Constructing application dependencies.
- Connecting contracts to concrete implementations.
- Managing application-level dependency lifecycles.
- Configuring feature and system services.
- Connecting the implementations required by shared Presentation Foundations.
- Initializing application configuration, including the initial appearance configuration.

It is not a fifth application layer.

Dependency Injection (DI) is the governing mechanism for supplying required collaborators across architectural boundaries. The Composition Root is the primary place where concrete implementations are selected, constructed and connected to inner-layer contracts. Dependency lifetimes must be explicit and aligned with application, feature, screen and operation scopes; disposal and replacement behavior must be defined where relevant. Features and domain objects must not create hidden service-locator dependencies or instantiate infrastructure adapters directly. Constructor injection is preferred where practical because it makes dependencies explicit and testable.

Flutter's architecture guidance recommends the Provider package for dependency injection. NOON should therefore evaluate Provider as the default DI candidate, while confirming compatibility with the repository's pinned Flutter/Dart versions, package constraints, existing project mechanisms, dependency scopes and lifecycle requirements before adoption. Provider's DI role does not make it a mandatory global state-management system; any use to expose ViewModels or listenable state remains a separate, scoped presentation decision.

When citing Flutter guidance, preserve its stated recommendation strength rather than flattening every item into a rule: **Strongly recommend** identifies foundational practices (including UI/Data separation, MVVM Views/ViewModels, Repository pattern, dependency injection and abstract Repository classes); **Recommend** identifies practices the Flutter team expects to improve most applications (including go_router and selected conventions); **Conditional** identifies practices useful only in particular circumstances (including a separate Domain layer and ChangeNotifier/Listenables for widget updates). These labels describe Flutter guidance, not automatic NOON mandates. NOON translates them into its own governing rules only where this document explicitly makes that choice and explains the project-specific reason.

It does not own design rules, design tokens, theme semantics or responsive layout policies.

## 2.4 Dependency direction

The governing rule is inward dependency.

Cross-layer result and error handling must comply with the ownership, translation, propagation, and outcome-preservation requirements defined in §2.2.

- Inner layers define the contracts they require.
- Infrastructure implements those contracts.
- Composition Root connects the implementations to the contracts.
- Presentation depends on application-facing interfaces rather than database or file-system implementations.
- Domain must not depend on Flutter widgets, database packages or platform-specific APIs.
- Domain and Infrastructure must not acquire reverse dependencies on Presentation merely to consume shared presentation definitions.

The physical folder structure does not determine the dependency direction.

A dependency must be evaluated by its architectural responsibility and direction, not merely by its import path or folder name.

Repository contracts represent the application's/domain's required access to a coherent set of domain data and operations. Consistent with Flutter's strong recommendation to use abstract repository classes, each NOON Repository must expose an inward-defined abstract contract, with its concrete implementation or adapter supplied by Infrastructure (or the explicitly designated outer data layer). The contract is the stable dependency boundary used by callers and tests; concrete storage/API implementations must not leak inward. This requirement applies to Repository classes specifically and does not require an abstract interface for every helper, service, adapter or implementation class. Repositories are the source-facing boundary for the data they own, and callers must not bypass them to access database or file-system details. A repository is the appropriate owner of data-access policy for its responsibility, including relevant caching, source coordination, retry and data-source error translation where required. When a repository is the authoritative access boundary for a data set, callers must not create competing copies that become alternative sources of truth. A shared in-memory or cached representation may be exposed through an appropriately scoped repository contract; its consistency, invalidation and lifecycle rules must be explicit. A repository must not depend on another repository as a shortcut for cross-feature orchestration; coordination of multiple repositories belongs in an Application use case or an explicitly owned domain service when the coordination is genuinely domain logic.

Services are named by responsibility rather than used as a generic alternative to repositories. In Flutter's architecture guidance, a data Service is a focused adapter around an external data source or platform capability (for example an HTTP API, file access or a platform SDK); it normally encapsulates source-specific interaction and should not become an owner of application state or business policy. In this architecture, that concept maps primarily to an Infrastructure service/adapter behind an inner-layer contract when the dependency crosses an architectural boundary. The broader terms Application Service and Domain Service are separate NOON classifications: Application Services coordinate use cases, while Domain Services contain domain behavior that does not naturally belong to one entity/value object. These categories must not be conflated. A technical data Service should remain focused on source-specific communication and should not become an application-state store, cache authority or business-policy owner. Repository-level caching, retry and consistency policy belongs with the Repository when it is part of the data responsibility; low-level protocol or SDK mechanics remain in the Service/adapter. Do not place business rules in Infrastructure adapters, let repositories become generic external-service wrappers, or create overlapping abstractions without a concrete responsibility distinction. Abstract contracts are required for Repository boundaries as stated above. For non-Repository classes, introduce abstractions where they protect an inner-layer dependency boundary, enable substitution/testing, or represent a stable capability—not mechanically for every class.

## 2.5 Ownership of Repository Contract Definitions

### 2.5.1 Purpose and scope

This section establishes how NOON determines the architectural owner of a Repository contract and how that ownership relates to the four logical layers and the five shared systems. It clarifies the placement and responsibility of Repository contracts; it does not create a new layer, feature, engine or shared system, and it does not alter the inward dependency rule in §2.4.

The ownership of a Repository contract is determined by the architectural responsibility and policy represented by the contract, and by the layer or domain that owns the required behavior. It is not determined solely by the immediate consumer, the physical file location, or the technical name assigned to the abstraction.

### 2.5.2 Ownership dimensions

Repository contract ownership must be assessed by distinguishing:

- **Contract definition:** the inner architectural layer or domain that defines the required capability and its stable boundary.
- **Behavioral and policy ownership:** the owner that determines the meaning, rules, invariants and policy the contract must preserve.
- **Implementation ownership:** the outer technical layer that supplies the concrete adapter or implementation.
- **Consumption and orchestration:** the feature, use case, engine or system that invokes the contract and coordinates it with other capabilities.

These dimensions are related but are not interchangeable. Consuming a Repository does not automatically make the consumer its contract owner; implementing a contract does not transfer ownership of its domain policy to Infrastructure; and coordinating a workflow does not transfer the underlying data or domain responsibility to the coordinator.

### 2.5.3 Layer ownership of Repository contracts

**Application** owns the definition of a Repository contract when the required capability exists to support an application-owned use case or workflow, and its contract expresses the data access needed by that application responsibility. Application may coordinate calls to multiple independent Repository contracts when the use-case workflow requires it. This coordination does not make Application the owner of the repositories' internal data-access policies.

**Domain** owns the definition of a Repository contract when the contract is required directly by domain logic and expresses a domain-owned capability or domain data boundary. Placing a contract in Domain does not transfer the rules of an engine or shared domain system to a centralized Domain implementation. The relevant engine or system retains ownership of its own semantics, validation rules and invariants.

**Infrastructure** supplies concrete Repository implementations and technical adapters for the inward-defined contracts. It may implement database, file-system, network or platform-specific access, and the technical mechanisms required to fulfill the contract. Infrastructure does not become the owner of application workflows, domain policies or engine semantics merely because its implementation performs the underlying I/O.

**Composition Root** constructs and connects the selected Repository implementations to their inward-defined contracts. It owns dependency assembly and lifecycle wiring, not the Repository's domain meaning, application policy or data-access responsibility. It must not become an alternative location for Repository contracts or business coordination.

The physical placement of a contract and its implementation must follow these ownership rules and the dependency direction in §2.4. A folder convention alone is not sufficient evidence of correct ownership.

### 2.5.4 Ownership and consumption controls

A Repository contract must have one clear architectural owner for its required behavior and policy. Other layers, features, engines or systems may consume it through the defined abstraction without acquiring ownership of that responsibility.

The existing proportionality rule in §2.2 remains in force: a ViewModel may call a read-only Repository contract directly for a simple query only when no Application workflow, cross-repository coordination, application policy, authorization or protected boundary is involved. This exception does not permit Presentation to access an Infrastructure implementation, create a competing source of truth, or bypass mandatory Application boundaries for document commands, candidate mutation, acceptance, history, persistence coordination, import or restore.

When an operation requires coordination across multiple independent Repository contracts as part of an application workflow, that coordination belongs in the relevant Application use case. By contrast, coordination among multiple data sources that are all within the responsibility of one Repository remains part of that Repository's own data-access policy and implementation boundary. **Application coordinates multiple independent repositories when the use-case workflow requires it; a Repository coordinates the multiple data sources that belong to that Repository.**

### 2.5.5 Repository contracts and shared-system contracts

A contract belonging to a shared system is not automatically a Repository contract merely because it exposes methods, data or an interface. Its classification depends on the responsibility it represents.

A shared-system contract that defines a system capability, lifecycle, decision authority, command behavior, pagination behavior or output operation must remain classified according to that system responsibility. A Repository contract is appropriate when the abstraction specifically represents access to a coherent set of data and related data operations under one Repository's responsibility.

The five shared systems retain their independent ownership and authority boundaries: Document Core owns final candidate acceptance; Command & History owns the command lifecycle and history coordination; Persistence owns durable storage, revisions and recovery; Page Flow owns pagination and content distribution; and PDF & Print owns final output and printing. The existence of a Repository used by one of these systems does not transfer the system's authority to that Repository, and a shared-system contract must not be reclassified as a Repository solely to fit a preferred folder or pattern.

### 2.5.6 Contracts spanning multiple responsibilities

A contract that appears to combine multiple responsibilities must be examined against the actual behavior, policy and lifecycle it represents. Where the responsibilities have distinct owners, the contract must be narrowed, separated or explicitly coordinated through the appropriate owner boundaries rather than silently combining those authorities in one Repository.

A single Repository may coordinate multiple underlying data sources when those sources jointly fulfill one coherent data responsibility owned by that Repository. This is not the same as coordinating independent repositories or taking ownership of another engine's or shared system's rules.

In particular, Command & History is the owner of the command lifecycle and coordination of history, undo and redo. It does not own the final authority to accept or reject a document candidate, and it does not own responsibility for durable saving. Document Core retains final document acceptance authority, while Persistence retains durable storage and recovery responsibility.

### 2.5.7 Evidence and application limits

This section defines the target architectural ownership rules. It does not assert that every existing Repository, interface, service or call site has already been inspected or conforms to these rules. Actual conformance must be established through source-level tracing of contract definitions, consumers, implementations, dependency wiring and relevant tests.

The amendment does not authorize code changes, repository restructuring, dependency adoption, schema changes, migrations, branch operations, CI changes, builds, releases or Phase 3 work. Such work requires its own explicit authorization and evidence-based acceptance. Existing implementation observations and open technical contracts remain governed by their respective audit records.

## 2.6 Shared Presentation Foundations

Presentation includes two shared foundations supporting consistent visual design and adaptive user experience across the four functional features.

They are:

1. Central Design & Theme System.
2. Responsive & Adaptive Layout Framework.

These foundations are internal shared responsibilities within the Presentation layer.

They are not:

- Additional logical architecture layers.
- Additional specialized engines.
- Additional shared document systems.
- Independent functional features.
- Replacements for existing engine or system responsibilities.

They are consumed by the four functional features through explicit presentation-facing interfaces and components.

The Composition Root remains responsible for application-level construction and dependency wiring. It does not become the owner of design rules or responsive layout policies.

## 2.7 Central Design & Theme System

**Owner:** Central Design & Theme System, within Presentation.

Responsibilities:

- Centralized design tokens.
- Semantic color definitions.
- Typography and text styles for application UI.
- Shared spacing and sizing conventions.
- Shapes and elevation.
- Icon presentation rules.
- Shared component themes.
- Light, Dark and System appearance configurations.
- Accessibility-related visual rules.
- Consistent visual behavior across application features.

### Ownership boundaries

- Settings owns the user-facing appearance preference interface.
- Application owns the preference use case and required application-facing contracts.
- Infrastructure owns concrete preference storage and restoration adapters.
- Presentation owns the visual theme definitions and their application to UI.
- Composition Root connects the required implementations and initializes the application configuration.

The theme system must not own or alter:

- Permanent document content.
- Exam question semantics.
- Exam template geometry.
- A4 page dimensions.
- Document-specific colors and formatting.
- PDF output appearance merely because the application theme changes.

Application UI appearance and document appearance are separate concerns.

The home page is a visual reference for NOON's established application identity during the identity-consolidation process. It is not the technical owner of the theme system.

The home page must consume the centralized theme system like the other application features. It must not retain an independent, conflicting source of shared theme definitions.

During identity consolidation, the home page's established visual identity is used as a reference for aligning other application interfaces. This does not authorize redesigning the home page merely to make it resemble other screens.

Future approved changes to the central theme system must apply consistently across the application, including the home page.

## 2.8 Responsive & Adaptive Layout Framework

**Owner:** Responsive & Adaptive Layout Framework, within Presentation.

Responsibilities:

- Viewport information and available layout constraints.
- Breakpoint definitions.
- Shared layout policies.
- Responsive component behavior.
- Adaptive navigation presentation.
- Responsive dialog policies.
- Shared screen sizing and constraint conventions.
- Orientation adaptation.
- Accessibility-aware layout behavior.
- Consistent adaptation across the four functional features.

The framework may use Flutter mechanisms such as `LayoutBuilder`, `MediaQuery`, `SafeArea`, `ConstrainedBox` and other appropriate layout primitives.

It does not require one universal widget or implementation mechanism for every screen.

### Ownership boundaries

- It owns application UI adaptation, not document geometry.
- It does not replace Page Flow.
- It does not own text shaping or document text measurement, which remain E2 responsibilities.
- It does not own workspace coordinate transformations, which remain E1 responsibilities.
- It does not redefine A4 dimensions or the logical size of an exam page.
- It must preserve document identity and relevant presentation state when layout constraints change.

The distinction between viewport dimensions and document dimensions is mandatory.

Viewport changes may alter the editor's available presentation space. They must not silently redefine the logical dimensions of the document, page geometry or pagination semantics.

# 3. FUNCTIONAL FEATURES

Features are functional product boundaries, not additional architecture layers.

A feature does not need to contain files in all four layers.

## 3.1 Home Feature

**Owner:** Home Feature.

Responsibilities:

- Home screen presentation.
- Navigation entry points.
- Starting exam creation workflows.
- Displaying home-level summaries.
- Consuming shared theme definitions and responsive layout policies.

Outside its ownership:

- Permanent exam storage.
- Exam domain rules.
- Engine internals.
- Database implementation.
- Independent ownership of shared design tokens or application-wide responsive policies.

Outputs:

- Home presentation.
- Navigation requests.
- Application requests to create or open exams.

Acceptance criteria:

- Home behavior works through application-facing contracts.
- It does not access the database directly.
- Navigation does not create duplicate ownership of exam state.
- Home presentation can evolve without changing exam persistence.
- Shared design definitions are consumed rather than unnecessarily duplicated.
- Home-specific content and navigation behavior remain under Home Feature ownership.

## 3.2 Exam Management Feature

**Owner:** Exam Management Feature.

Responsibilities:

- Listing and organizing exams.
- Opening and renaming exams.
- Requesting deletion.
- Initiating supported restore and import workflows.
- Consuming shared design components, theme definitions and responsive layout policies.

Outside its ownership:

- SQLite implementation.
- Permanent file management.
- Document acceptance rules.
- Question and grade semantics.
- Independent ownership of shared dialog and layout policies.

Outputs:

- Exam summaries.
- Management commands and requests.
- Results of open, rename, delete and restore workflows.

Acceptance criteria:

- Data operations pass through application contracts.
- Feature code does not access database implementations directly.
- Opening an exam restores its valid identity and content.
- Deletion and restoration preserve the asset integrity rules.
- Failures are presented without falsely reporting success.
- Shared dialogs and layout conventions use the common Presentation Foundations where applicable.

## 3.3 Editor Feature

**Owner:** Editor Feature.

Responsibilities:

- Editing interface.
- User interaction and presentation state.
- Coordinating editing use cases.
- Presenting engine outputs.
- Submitting changes through command and application contracts.
- Consuming shared presentation foundations for editor controls, panels, dialogs and surrounding navigation.

Outside its ownership:

- Engine domain rules.
- Permanent persistence implementation.
- Final document acceptance authority.
- Independent ownership of question and asset identities.
- Application-wide theme definitions.
- Shared responsive policy definitions.

Outputs:

- Editing requests.
- Commands.
- Presentation state.
- Rendered document view.

Acceptance criteria:

- No direct database writes from editor presentation.
- Engine rules are invoked through explicit contracts.
- Document acceptance is delegated to Document Core.
- Editing operations preserve stable identities.
- The editor can reopen and display the accepted document consistently.
- Application UI appearance remains separate from editor workspace presentation.
- Theme and viewport changes do not mutate accepted document state or logical page geometry.

The editor must maintain a strict separation between:

- Application UI appearance.
- Editor workspace presentation.
- Document content and formatting.
- Exam template geometry.
- Final PDF output.

## 3.4 Settings Feature

**Owner:** Settings Feature.

Responsibilities:

- Application preferences.
- Appearance preference selection.
- Light, Dark and System preference presentation.
- Language-related and other supported user-facing preference interfaces.
- Preference update requests.

Outside its ownership:

- Central theme definitions.
- Design tokens.
- ThemeData construction.
- Concrete preference persistence mechanisms.
- Responsive framework implementation.
- Permanent exam data.
- Engine rules.

Outputs:

- Typed preference values.
- Preference update requests.
- Updated presentation configuration.

Acceptance criteria:

- Preferences use explicit application-facing contracts.
- Storage implementation is hidden behind Infrastructure.
- Preference changes do not corrupt exam data.
- Theme behavior remains consistent across features.
- Settings owns preference interaction, not theme implementation or storage.
- Theme preference changes are submitted through application-facing contracts.

The presence of a language-related preference category does not independently authorize introducing a new application-language selector or changing the application's current localization behavior.

Application interface localization and document content direction are separate concerns. Document language, text direction and content formatting remain governed by the applicable document and content contracts.

# 4. SEVEN SPECIALIZED ENGINES

Each engine owns its own domain rules. No engine may become a universal owner of another engine's internal rules.

## 4.1 E1 — Page & Canvas Engine

**Owner:** E1.

Responsibilities:

- Page and canvas workspace concepts.
- Coordinate systems.
- Workspace transformations.
- Selection and interaction geometry.
- Spatial interpretation of elements.

Does not own:

- Automatic content pagination.
- Question semantics.
- Text shaping rules.
- Permanent storage.
- Application viewport breakpoint policies.

Outputs:

- Coordinate and transformation results.
- Selection results.
- Workspace interaction models.

Acceptance criteria:

- Coordinate transformations are deterministic.
- Selection remains correct under zoom and pan.
- Workspace changes do not mutate permanent document content.
- Spatial behavior is independently testable.
- Viewport adaptation does not redefine workspace coordinate semantics.

## 4.2 E2 — Text Engine

**Owner:** E2.

Responsibilities:

- Text structures and segments.
- Text shaping and measurement.
- Bidirectional text behavior.
- Arabic and English layout.
- Text-specific formatting and layout rules.

Does not own:

- Question identity.
- General page coordinate transformations.
- Final document persistence.
- User interface ownership.
- Application-wide responsive layout policies.

Outputs:

- Structured text models.
- Measurement results.
- Text layout results.

Acceptance criteria:

- Arabic, English and mixed-direction text behave correctly.
- Shaping, diacritics and measurement are tested.
- Text does not overlap or disappear during layout.
- Editing and output preserve the intended text content.
- Application text scaling and responsive UI adaptation do not replace document text measurement responsibilities.

## 4.3 E3 — Mathematics & Matrix Engine

**Owner:** E3.

Responsibilities:

- Mathematical expression semantics.
- Expression structures.
- Matrix structure and dimensions.
- Mathematical validation and transformation.

Does not own:

- UI symbol-picker implementation.
- Document persistence.
- General-purpose image capture as the canonical representation.

Outputs:

- Structured mathematical expressions.
- Matrix models.
- Validation and layout data.

Acceptance criteria:

- Expressions retain editable structure.
- Matrix dimensions and cell content remain valid.
- Serialization and restoration preserve mathematical meaning.
- Rendering is not the only retained representation.

## 4.4 E4 — Geometry Engine

**Owner:** E4.

Responsibilities:

- Geometric shape semantics.
- Shape properties.
- Geometric relationships and constraints.
- Geometry-specific validation.

Does not own:

- General canvas coordinate transformations.
- Page-flow decisions.
- Persistence implementation.

Outputs:

- Structured geometric objects.
- Shape properties and relationships.
- Geometry validation results.

Acceptance criteria:

- Shape dimensions and properties remain consistent.
- Geometric relationships are validated where defined.
- Editing and resizing preserve semantic data.
- Geometry survives save, restore and output operations.

## 4.5 E5 — Chemistry Engine

**Owner:** E5.

Responsibilities:

- Chemical formula structures.
- Reactants and products.
- Coefficients and equation semantics.
- Chemical notation and validation rules.

Does not own:

- Generic text rendering.
- Document persistence.
- Presentation-only chemical formatting.

Outputs:

- Structured chemical equations.
- Formula and coefficient data.
- Validation results.

Acceptance criteria:

- Invalid structures are rejected according to defined rules.
- Equation balancing is validated when required by the supported scope.
- Subscripts, charges and notation retain their meaning.
- Save and restore preserve the structured representation.

## 4.6 E6 — Assets Engine

**Owner:** E6.

Responsibilities:

- Stable asset identity.
- Asset metadata.
- Asset lifecycle.
- Asset references and reference tracking.
- Import and recovery coordination at the domain boundary.

Does not own:

- Database engine implementation.
- Whole-document acceptance.
- Feature-specific business semantics.
- Concrete file-system storage mechanisms.

Outputs:

- AssetId.
- Asset metadata.
- Reference information.
- Import and recovery results.

Acceptance criteria:

- Assets have stable identities independent of file paths.
- Shared assets are not deleted while referenced.
- Missing assets are detected and reported.
- Backup and restore preserve asset relationships.
- Failed asset operations do not silently corrupt document references.

E6 owns asset identity, semantics, references and lifecycle contracts. Persistence owns durable storage mechanisms. The physical existence of an asset file does not transfer asset-domain ownership to Persistence.

## 4.7 E7 — Exam & Question Engine

**Owner:** E7.

Responsibilities:

- Exam and question semantics.
- Question identity.
- Question groups and segments.
- Question ordering.
- Grade association and exam-specific rules.

Does not own:

- Whole-document acceptance.
- Database implementation.
- General page-flow decisions.
- Text shaping.

Outputs:

- Exam and question models.
- Stable identities.
- Ordering and segmentation data.
- Grade associations.

Acceptance criteria:

- Question identity survives editing and reordering.
- Segmented questions remain complete and ordered.
- Grades remain associated with the correct question identity.
- Invalid or ambiguous legacy data is not silently converted.
- Serialization and restoration preserve question semantics.

# 5. FIVE SHARED SYSTEMS

The five systems are cross-layer responsibilities. They are not a fifth layer and must not be forced into one layer.

Architectural ownership is independent of the physical source-code location or implementation layer of a component.

A shared system may own an architectural responsibility while its adapters or technical implementations reside in Infrastructure. The physical location of an implementation does not transfer ownership of the underlying domain rules or contracts.

## 5.1 Document Core

**Owner:** Document Core System.

Responsibilities:

- Receive a candidate document state.
- Coordinate the required validation by relevant engines.
- Determine whether the candidate state is accepted or rejected.
- Produce a clear acceptance result or rejection reasons.
- Maintain the document-level acceptance boundary.

Does not own:

- Reimplementation of engine rules.
- Engine identity and domain semantics.
- Database writes.
- File-system operations.
- Command history ownership.

Outputs:

- Accepted document state.
- Rejection result with reasons.
- Document integrity validation outcome.

Acceptance criteria:

- There is one final authority for document acceptance.
- Invalid candidate states are not accepted.
- Engine validation is coordinated without duplicating engine ownership.
- Rejection reasons are explicit and testable.
- No presentation component can bypass the acceptance authority.
- A partially validated or internally inconsistent candidate is not accepted.
- The accepted result corresponds to the same candidate version that was validated.
- Concurrency and conflicting modifications have explicit handling rules.

Document Core owns document-level acceptance coordination and integrity boundaries. It must not become a centralized implementation of all document business rules.

Validation remains owned by the relevant engines and domain systems. Document Core coordinates their results and applies document-level acceptance conditions.

## 5.2 Command & History

**Owner:** Command & History System.

Terminology boundary: a Flutter ViewModel action/command is a presentation-level method or request that communicates user intent to an Application use case. A NOON document command is a separate domain-operation object or contract governed by Command & History. A ViewModel action may initiate a use case that constructs or dispatches a NOON document command, but it is not itself that command, cannot commit history, cannot accept a document and cannot bypass the relevant engine validation or Document Core acceptance boundary. The two uses of the word “command” must remain distinct in names, contracts and tests.

Responsibilities:

- Represent changes as commands.
- Coordinate command execution.
- Support undo and redo.
- Group related changes.
- Preserve operation ordering and identity.
- Coordinate the history lifecycle with document acceptance.

Does not own:

- Domain rules belonging to engines.
- Final document acceptance.
- Permanent persistence.
- Database implementation.

Outputs:

- Executed command results.
- Undo and redo operations.
- History state.
- Compound operation results.

Acceptance criteria:

- Accepted operations can be reversed and reapplied according to their contract.
- Rejected operations do not enter history as successful committed changes.
- Grouped text edits do not create excessive history entries.
- Compound operations preserve question and asset identities.
- History behavior is deterministic and independently tested.
- Undo and redo operations pass through the applicable validation and acceptance boundaries.
- History state remains consistent when an operation fails.

A UI/ViewModel action is only a presentation request; it is not evidence that a NOON document command was created or executed. Command creation or dispatch does not mean that a change has been accepted. An operation must not be recorded as a successful committed document change before the applicable acceptance conditions have succeeded.

The exact relationship between application use-case invocation, NOON command execution, candidate-state generation, acceptance and history commitment must be defined in the implementation contracts.

## 5.3 Persistence

**Owner:** Persistence System.

Responsibilities:

- Save accepted document states.
- Restore documents and revisions.
- Manage durable data representation.
- Coordinate database and file consistency.
- Support backup and recovery.
- Preserve durable document and asset references.

Does not own:

- Question or engine domain semantics.
- Document acceptance decisions.
- Presentation state.
- User-interface rendering.
- Asset identity or asset-domain lifecycle semantics.

Outputs:

- Saved document records.
- Restored document states.
- Revision information.
- Backup and recovery results.

Acceptance criteria:

- Database and file references remain consistent.
- Partial failures have defined recovery behavior.
- Data loss is prevented or explicitly reported.
- Backups include required referenced assets.
- Restore operations have validation and rollback or equivalent recovery guarantees.
- Clearing temporary cache never deletes permanent exam data or assets.
- Only accepted document states are committed as durable accepted document states.
- Storage failure after in-memory acceptance is explicitly reported and handled.
- Revision and recovery behavior is deterministic and testable.

In-memory acceptance and durable persistence are separate guarantees.

Successful document acceptance does not automatically mean that durable storage has completed successfully.

The architecture must define how the application handles a persistence failure after acceptance, including retry, recovery, dirty-state reporting and protection against accidental loss of the accepted in-memory state.

E6 owns asset identity and lifecycle rules. Persistence owns the durable mechanisms used to store asset data and references.

An asset must not be physically deleted while a valid document or other governed owner still references its AssetId. Orphan cleanup must be an explicit, bounded policy that accounts for pending saves, revisions, backups, restore staging and concurrent reference changes. A missing or unavailable physical asset must be reported as an integrity/recovery condition; it must not be silently converted into a different asset identity.

### Backup and Restore Ownership Boundaries

Backup and restore are cross-system workflows and must not be treated as responsibilities owned exclusively by Persistence. They do not constitute an additional shared system.

The responsibilities are divided as follows:

- **Application Layer:** Orchestrates the application-level backup and restore use cases through the required contracts. This orchestration does not transfer ownership of the underlying operation lifecycle, technical mechanisms, asset semantics, or document acceptance to the Application layer.

- **Command & History:** Coordinates the Backup and Restore operation workflow and lifecycle, preserving the applicable command, history, and operation/publication consistency requirements. This coordination does not make Command & History the owner of backup storage, technical container formats, or physical archive implementation.

- **Persistence:** Owns the outer technical container format and its versioning, physical backup-package assembly and extraction, durable storage, retrieval, commit/recovery mechanisms, and the consistency of persisted database and file data. Persistence does not own asset-domain staging, identity, or semantic asset-manifest validation, and it does not determine final document acceptance.
- **E6 — Assets Engine:** Owns asset identity, AssetId, asset-specific manifest entries, asset-domain metadata and references, asset bytes and their integrity, asset lifecycle, and the semantic definition and validation of the asset manifest. E6 does not own the physical packaging, extraction, or durable storage mechanisms for asset files.

- **Other Responsible Engines:** Each engine responsible for a domain-specific payload retains ownership of validating that payload's semantic integrity and validity within its domain. Technical extraction or retrieval by Persistence does not replace this validation.

- **Document Core:** Owns the final document-level integrity evaluation and the sole authority to accept or reject a reconstructed candidate document. Successful extraction, retrieval, or domain-specific validation does not, by itself, constitute final document acceptance or make the reconstructed candidate canonical.

Each responsible owner must preserve its authority throughout the workflow. No component may assume another owner's acceptance, validation, or completion responsibility merely because it coordinates or technically executes part of the operation.

This ownership definition establishes responsibility boundaries only. It does not prescribe a frozen call graph, transaction protocol, or detailed execution sequence. Those implementation details remain subject to the applicable technical design and verification requirements.

## 5.4 Page Flow

**Owner:** Page Flow System.

Responsibilities:

- Content distribution across pages.
- Overflow detection.
- Content continuation and relocation.
- Pagination planning.
- Coordination with relevant engines according to the content types involved.

E1, E2 and E7 are primary coordination participants, but they do not constitute an exclusive list.

Page Flow may coordinate with E3, E4 and E5 when mathematical, geometric or chemical content requires their domain-owned layout or measurement information. It may coordinate with E6 when asset information is required for valid content distribution or rendering.

Does not own:

- Text shaping and measurement rules.
- Question semantics and identity.
- General canvas interaction.
- Permanent storage.
- Application viewport adaptation or responsive UI breakpoints.
- Internal domain validation of individual content engines.

Outputs:

- Page distribution plans.
- Element positions and continuation information.
- Overflow results.
- Pagination decisions.

Acceptance criteria:

- Pagination is deterministic for equivalent accepted input and equivalent layout conditions.
- Elements are not lost or duplicated.
- Question groups and segments remain coherent.
- Overflow behavior is explicit.
- Reflow does not destroy identity or semantic structure.
- Engine-owned content rules remain within their respective engines.
- Viewport changes do not redefine logical document dimensions or pagination semantics.

Page Flow coordinates distribution. It does not duplicate, replace or override the content semantics, internal layout rules or validation policies owned by the relevant engines.

## 5.5 PDF & Print

**Owner:** PDF & Print System.

Responsibilities:

- Generate final PDF output from accepted document data.
- Prepare print-ready output.
- Coordinate sharing and printing adapters.
- Preserve final document layout and content.

Does not own:

- Editor screenshot capture as the canonical document source.
- Engine domain rules.
- Document acceptance.
- PDF preview or import semantics merely because they use PDF packages.
- Application UI theme definitions.

Outputs:

- Final PDF.
- Print-ready document.
- Sharing and printing operation results.

Acceptance criteria:

- Final output is generated independently of editor screenshots.
- Text, fonts, direction, geometry and assets are preserved.
- Output corresponds to the accepted document state.
- Page count and pagination agree with Page Flow.
- PDF preview, PDF import and final PDF generation have separate contracts and tests.
- Application theme changes do not alter final PDF semantics or document-specific appearance.

PDF-related operations must have explicit responsibility boundaries:

- Final PDF generation belongs to PDF & Print.
- PDF preview belongs to the relevant preview/presentation workflow and its technical adapters.
- PDF import belongs to the import workflow, including compatibility transformation and applicable document acceptance.
- Printing and sharing use explicit output and platform adapter contracts.

The use of a shared PDF package does not merge these responsibilities into one undifferentiated operation.

# 6. CROSS-ENGINE AND CROSS-SYSTEM OWNERSHIP RULES

The following boundaries are mandatory:

1. E1 owns workspace coordinates; Page Flow owns content distribution.
2. E2 owns text shaping and measurement; E7 owns question semantics.
3. E4 owns geometric meaning; E1 owns general workspace transformations.
4. E6 owns asset identity and reference semantics; Persistence owns durable storage.
5. E7 owns question and grade semantics; Document Core owns whole-document acceptance.
6. Command & History organizes changes; it does not independently approve document validity.
7. Document Core coordinates validation; it does not repeat engine rules.
8. Persistence stores accepted state; it does not decide whether the document is semantically valid.
9. PDF & Print consumes accepted document data and layout results; it does not use the editor's visual screenshot as the source of truth.
10. Central Design & Theme System owns shared application UI design definitions; features must not independently duplicate shared design tokens without a documented reason.
11. Settings owns appearance preference interaction, not the visual theme implementation or its storage adapter.
12. Responsive & Adaptive Layout Framework owns shared application layout policies, not document pagination or document geometry.
13. Viewport constraints must remain separate from logical document dimensions.
14. Application theme changes must not mutate document content, exam template geometry or final PDF semantics.
15. Responsive layout changes must preserve stable document, page, question and asset identities.
16. Document-specific colors and formatting must not be moved into the application theme merely because they are represented visually.
17. Shared Presentation Foundations must not introduce reverse dependencies from Domain or Infrastructure into Presentation.
18. Page Flow may coordinate with any relevant engine through explicit contracts without acquiring ownership of that engine's domain rules.
19. Persistence failure after acceptance must not be misrepresented as document rejection or durable-save success.
20. Every path that introduces or replaces an accepted document state must pass through the applicable document integrity and acceptance boundary.

# 7. DOCUMENT CHANGE AND ACCEPTANCE FLOW

The conceptual responsibility sequence is:

1. Presentation receives user interaction; a View/ViewModel action forwards the user intent.
2. Application coordinates the requested use case.
3. Command & History creates or organizes the NOON document command when the use case requires a document change.
4. The command is executed against an appropriate candidate state.
5. Relevant engines apply and validate their domain rules.
6. Document Core evaluates the candidate document state and coordinates document-level validation.
7. Document Core accepts or rejects the candidate.
8. After successful acceptance, Command & History commits the operation as an accepted history change according to its contract.
9. Persistence saves the accepted state when the workflow requires durable saving.
10. Presentation reflects the resulting accepted state, persistence status or rejection.

This is a responsibility model, not a requirement that every transient interaction immediately writes to the database.

The intended data flow is unidirectional: a View/ViewModel presentation action reports user intent to an Application use case; Application coordinates the command and relevant engine contracts; the engines apply their own rules to an isolated candidate; Document Core coordinates document-level integrity and acceptance; Command & History commits the accepted operation only after acceptance succeeds; Persistence records the accepted revision when required by the save policy; Presentation then reflects the accepted state and the actual persistence status. No stage may report a later stage as successful before that stage has completed.

Candidate working state must not be the same mutable object graph as the accepted state unless the implementation proves isolation and safe rollback/replacement semantics.

Command creation, candidate execution, document acceptance, history commitment and durable persistence are distinct stages.

A rejected candidate must not be committed as an accepted document change or recorded as a successful committed history operation.

An accepted in-memory state must not be reported as durably saved until the required persistence operation has succeeded.

A persistence failure after acceptance must be handled explicitly. The application must preserve the distinction between:

- A rejected candidate.
- An accepted in-memory document state.
- A successfully persisted document state.
- A pending or failed persistence operation requiring recovery.

The exact contracts, transaction semantics, concurrency behavior and recovery guarantees must be designed before implementation.

Accepted document models and revisions must be treated as immutable from the perspective of consumers: an accepted state is not modified in place. A change produces an isolated candidate state (or an equivalently controlled reversible working state), which is validated and either accepted as a new state or rejected. This does not prohibit mutable transient editing buffers when they are isolated from accepted state and cannot mutate it through shared references. The same default applies to data models and state snapshots passed across architectural boundaries: prefer immutable values or read-only consumer contracts so one layer cannot silently mutate another layer's state. Presentation state exposed by a ViewModel should likewise be immutable or read-only to its View and other consumers wherever practical. This is not a requirement to make every internal object deeply immutable; mutable implementation details are acceptable when ownership is singular, mutation is controlled, and no shared reference can mutate an accepted document or another layer's authoritative state.

Candidate validation must be tied to the exact candidate revision/version being evaluated. If the underlying accepted revision changes concurrently, the candidate must be rejected, rebased or revalidated according to an explicit concurrency contract; stale validation results must not authorize acceptance.

All operations that introduce or replace an accepted document state must pass through the applicable acceptance boundary. These include:

- New document creation.
- Opening persisted documents.
- Importing documents from external or legacy formats.
- Restoring documents from backups.
- Applying document commands.
- Reapplying operations through Redo.

Validation requirements may differ by operation, but no entry path may bypass required integrity and acceptance checks.

Legacy migration and format conversion must preserve valid identity and document relationships. They must not silently invent identities, alter document semantics or conceal unresolved data inconsistencies.

# 8. STATE MANAGEMENT STRATEGY

State management is selected according to responsibility, lifecycle, complexity and required observability.

Possible mechanisms include:

- `setState` for local temporary widget state.
- `ValueNotifier` for simple bounded observable values.
- `ChangeNotifier` for ViewModels where state and feature logic justify it.
- Provider for dependency provision, with ViewModel exposure/listening only where an explicitly chosen presentation pattern requires it.

The Provider package is Flutter's recommended practical mechanism for dependency injection. NOON should evaluate it as the default DI candidate and adopt it only after confirming pinned-toolchain compatibility, dependency scope, lifecycle/disposal behavior, testability and fit with existing mechanisms. Provider is not a mandatory architectural layer, a universal state-management system or a requirement for every screen; its optional use to expose ViewModels/listenable state is distinct from its DI role.

Provider is not:

- The owner of permanent document truth.
- A replacement for repository contracts.
- A universal global state store.
- A substitute for Document Core or the engines.
- A mechanism for centralizing all feature and engine state.

A ViewModel is the default presentation-facing state holder corresponding to each meaningful feature View (a coherent collection of Widgets), rather than to each individual Widget. Only a genuinely trivial view with no independent presentation logic, asynchronous work, coordination or meaningful state beyond simple local widget interaction may omit a separate ViewModel; document the reason for the exception. It may expose immutable or otherwise safely observable view state, translate user actions into application use-case calls, coordinate presentation loading/error states and map results into display-ready state. Its actions are not NOON document commands and must not perform history commitment, document acceptance or direct persistence. It must not own durable truth, perform direct database/file operations, or duplicate domain validation. Prefer unidirectional data flow: user intent flows inward through an application use case, and resulting state flows outward to the View. State exposed across a ViewModel boundary should be immutable or treated as read-only by consumers wherever practical. A ViewModel may hold presentation-specific transient state, but it must not create a competing authoritative copy of repository-owned or accepted document data. Shared state must have an explicit owner and lifecycle; multiple ViewModels may observe or derive presentation state from the same owning Application/Repository contract, but must not independently become sources of truth for the same data.

Flutter recommends the Provider package for dependency injection. For NOON, Provider should be the default DI candidate to evaluate, subject to pinned Flutter/Dart and package compatibility, explicit scopes, lifecycle/disposal behavior, testability and migration risk. This recommendation concerns dependency provision; it does not prescribe Provider as the application's universal state-management solution. ViewModel exposure/listening through Provider is a separate presentation choice. Existing mechanisms such as setState, ValueNotifier and ChangeNotifier remain valid when their scope and lifecycle are appropriate.

ViewModels and application-facing state holders must not become alternative owners of domain rules.

The application must not introduce a global App Store that combines all engine ownership.

The strategy is progressive. This target-state default does not authorize a blanket conversion of existing screens; any implementation rollout requires its own scoped assessment, sequencing and approval.

The introduction, expansion or replacement of a state-management dependency requires compatibility review, dependency justification and appropriate migration planning.

Dependency injection must remain a Composition Root concern rather than a reason to introduce a global state architecture. Flutter recommends the Provider package for DI; NOON should evaluate it as the default candidate and record any decision to adopt or retain an alternative against the pinned Flutter/Dart toolchain, package compatibility, explicit dependency scopes, lifecycle/disposal needs, testability, migration risk and existing project mechanisms. Provider's recommended DI role does not make it a mandatory global state-management choice or require its use on every screen.

Existing state-management mechanisms must not be replaced solely to achieve uniformity.

# 9. EXISTING REPOSITORY BASELINE

## 9.1 Baseline verification

Repository: `mmnmmn3232-stack/exam-editor-pro-build`

Commit: `217a9cb4169d6d64522e8ecfdbcd16417408a039`

Verified recursive tree:

- 125 entries total:
  - 99 files.
  - 26 directories.
- No truncated tree response.

The inventory proves path existence. It does not prove that every file's content, call sites or runtime behavior has been inspected.

## 9.2 Existing application foundations

The reviewed baseline includes:

- Flutter application startup and theme.
- Home and settings interfaces.
- Exam management and editing interfaces.
- Exam document and page models.
- Question editing and ordering operations.
- A programmatic A4 template.
- Grade-grid rendering and calculations.
- Math, matrix, geometry and chemistry tool interfaces and structured data.
- SQLite persistence.
- JSON serialization.
- Permanent and temporary storage separation.
- Backup and restore services.
- Legacy import support.
- PDF export and printing paths.
- Automated tests for selected behavior.

These are existing foundations, not proof that the seven engines and five systems are complete.

## 9.3 Current implementation assessment

| Area | Existing foundation | Current limitation established by reviewed evidence |
|---|---|---|
| E1 | A4 pages, zoom, pan and element presentation | Independent coordinate, selection and transformation engine not established |
| E2 | Text input, formatting and initial Arabic/English behavior | Complete shaping, measurement and bidirectional correctness not established |
| E3 | Math and matrix tool interfaces and structured data | Full editor insertion and persistence integration not established |
| E4 | Shape tools and structured geometry data | Complete independent geometry engine not established |
| E5 | Chemical equation interface and structured data | Scientific validation and full integration not established |
| E6 | File storage and asset handling | Stable AssetId and complete reference lifecycle not established |
| E7 | Exam, question, page and grade foundations | Complete identity and typed domain contracts not established |
| Document Core | Exam document model | Central candidate acceptance authority not established |
| Command & History | Editing operations | Unified command history and Undo/Redo not established |
| Persistence | SQLite, JSON and backup/restore | Full DB/files consistency and recovery guarantees not established |
| Page Flow | Multiple pages and editor-side redistribution | Independent automatic content flow not established |
| PDF & Print | PDF export and printing | Independent vector/text renderer not established |

# 10. EXISTING CODE-TO-ARCHITECTURE MAPPING

The following is the future responsibility mapping. It is not a claim that the files already follow the target architecture.

| Existing path | Future responsibility | Decision |
|---|---|---|
| `lib/main.dart` | Composition Root entry | Keep and evolve |
| `lib/app/exam_editor_app.dart` | Presentation composition and application theme installation | Keep and evolve; connect shared Presentation Foundations |
| `lib/app/app_theme.dart` | Central Design & Theme System integration and theme configuration | Keep and evolve; separate preference storage concerns |
| `lib/features/home/noon_home_page.dart` | Home presentation consuming shared design and responsive policies | Keep and evolve; centralize shared design values |
| `lib/features/exams/exam_home_page.dart` | Exam Management presentation consuming shared foundations | Keep and evolve; unify shared styling and layout policies |
| `lib/features/settings/settings_page.dart` | Appearance and application preference presentation | Keep and evolve; retain preference UI ownership |
| `lib/features/editor/exam_editor_page.dart` | Editor presentation and workspace UI integration | Keep and evolve; separate application UI styling from document appearance and geometry |
| `lib/features/editor/exam_management_pages.dart` | Responsive management dialogs and presentation | Keep and evolve; apply shared dialog and layout policies |
| `lib/features/editor/exam_tools_page.dart` | Tool interfaces and adapters | Separate UI from engine logic |
| `lib/features/editor/math_symbol_picker.dart` | E3 presentation | Keep |
| `lib/features/editor/question_layout.dart` | E2/E7 layout integration | Separate text measurement from UI |
| `lib/features/editor/question_side_panels.dart` | E7 presentation | Keep and evolve |
| `lib/features/editor/question_template_picker.dart` | Editor presentation | Keep |
| `lib/features/editor/yemen_emblem.dart` | Visual presentation component | Keep if used |
| `lib/models/exam_document.dart` | Domain models and serialization boundary | Evolve; separate mapping where justified |
| `lib/widgets/exam_paper_template.dart` | Document presentation | Keep rendering; remove business ownership |
| `lib/widgets/exam_grade_grid.dart` | Grade grid presentation | Separate grade rules from drawing |
| `lib/widgets/purple_exam_template_painter.dart` | Programmatic rendering | Keep |
| `lib/widgets/samsung_style_date_picker.dart` | Presentation component | Keep if required |
| `lib/data/app_storage.dart` | File storage adapter | Keep and evolve |
| `lib/data/backup_service.dart` | Backup orchestration and adapters | Split |
| `lib/data/exam_database.dart` | Database repository implementation | Keep and evolve behind contract |
| `lib/data/legacy_import_service.dart` | Legacy import adapter and transformation | Keep compatibility; separate transformation from persistence |

## 10.1 Specific evidence limitations

- ExamDocument is a model, not Document Core.
- The reviewed editor path stores editing state locally and saves through ExamDatabase.
- The exam management feature also accesses ExamDatabase directly in reviewed paths.
- AppStorage separates permanent storage from temporary cache.
- The storage test verifies that cache clearing preserves permanent data and assets.
- The reviewed backup export path includes certain element assets; a missing logo file may be skipped in that path.
- A single atomic restore transaction across database and files was not established in the reviewed restore path.
- Question group and segment metadata exist; complete centralized segment integrity validation was not established.
- Stable page identity was not present in the reviewed ExamPage model.
- The reviewed PDF export path captures page images using RepaintBoundary.toImage() and embeds those images in PDF.
- Tool interfaces and structured results exist for E3, E4 and E5; complete end-to-end editor integration was not established.

These findings are limited to the inspected files and paths. They must not be generalized into claims about every possible call site without additional evidence.

Where the inspected evidence does not demonstrate a capability, the correct conclusion is **not established by inspected evidence**, not that the capability is definitively absent throughout the repository. Repository-wide absence claims require a sufficiently complete search of relevant definitions, call sites, generated code and runtime paths.

## 10.2 Shared Presentation Foundations — Existing Evidence and Limitations

The baseline contains an initial theme implementation.

`lib/app/app_theme.dart` already provides:

- Light and dark theme definitions.
- Theme mode selection.
- System appearance support.
- A theme state observable through ValueNotifier.
- Preference persistence through SharedPreferences.

`lib/app/exam_editor_app.dart` already connects the theme to the Material application shell and responds to theme changes.

`lib/features/settings/settings_page.dart` provides a user-facing appearance selection interface.

These are existing foundations. They must be evolved rather than replaced without evidence.

Existing implementation qualification: `app_theme.dart` currently uses SharedPreferences directly. This is an existing implementation coupling, not the target ownership arrangement. The intended architecture separates the appearance preference contract in Application from the concrete storage and restoration adapter in Infrastructure. This separation must be introduced incrementally without discarding the existing theme behavior or ValueNotifier merely for structural reasons.

The reviewed screens also contain local visual definitions and layout calculations.

Examples include:

- Local color and typography definitions in the Home screen.
- Mixed ThemeData and local styling in Exam Management.
- Editor-specific visual definitions.
- LayoutBuilder and viewport calculations in the editor.
- Local dialog constraints in management pages.
- ConstrainedBox and SafeArea usage in Settings.

These findings establish that responsive and theme-related mechanisms exist, but do not establish a complete centralized design system or a repository-wide responsive framework.

## 10.3 Existing Theme and Responsive Tests

The baseline includes relevant tests:

- `test/noon_home_page_test.dart`
- `test/settings_navigation_test.dart`
- `test/dark_mode_icon_visibility_diagnostic_test.dart`
- `test/widget_test.dart`

The Home tests cover selected light/dark appearance and screen-width behavior.

The Settings navigation tests cover theme changes and their propagation across selected navigation paths.

The diagnostic tests cover selected icon visibility behavior under appearance modes.

These tests are retained as regression foundations. Their existence does not establish complete theme or responsive framework acceptance.

# 11. IDENTITY AND DATA MODEL STRATEGY

## 11.1 Document identity

Document identity must be stable and independent of display titles or file paths.

## 11.2 Page identity

The reviewed ExamPage model does not expose an independent stable page ID.

Future page identity must be explicit and backward-compatible.

## 11.3 Question identity

E7 owns question identity, grouping, segmentation, ordering and grade semantics.

Question identity must survive:

- Editing.
- Reordering.
- Segmentation.
- Pagination.
- Save and restore.
- Export.

## 11.4 Grade identity

The current model contains a legacy positional grade representation.

The future canonical representation must associate grades with stable question identity, with explicit compatibility conversion and ambiguity handling.

## 11.5 Asset identity

E6 must establish stable AssetId values independent of physical paths.

Document references must point to stable asset identities rather than relying exclusively on paths.

An asset must not be deleted while it remains referenced.

Persistence stores asset data and references but does not redefine asset identity or lifecycle semantics.

# 12. PERSISTENCE, BACKUP AND RECOVERY

Persistence owns durable storage and recovery, not document semantics.

Requirements:

- Repository contracts.
- Schema versioning.
- Compatibility mapping.
- Database/file consistency.
- Staged restore.
- Rollback or equivalent recovery behavior.
- Missing asset detection.
- Backup completeness verification.
- Permanent/cache separation.
- Explicit handling of persistence failure after document acceptance.
- Revision consistency and recovery behavior.

The existing AppStorage implementation must be preserved as a foundation because its permanent/cache separation has test evidence.

Cache clearing must never remove:

- Exam database records.
- Saved exams.
- Permanent images.
- School logos.
- Permanent settings.

A migration is required only when a real schema or data-compatibility change requires it.

Restore and import operations must pass through the applicable integrity and acceptance checks before a resulting document state becomes accepted.

Opening or restoring a persisted revision must verify its schema/version compatibility, identity relationships and required integrity conditions before the resulting in-memory state is treated as accepted. Persistence stores accepted snapshots or revisions according to the defined save policy; it is not required to persist every transient keystroke or unaccepted working-buffer change. A successful in-memory acceptance and a successful durable write remain separate outcomes.

# 13. COMMAND & HISTORY

Existing editing operations should be evolved rather than replaced wholesale.

Initial implementation scope:

- Explicit command contract.
- Execute, undo and redo.
- Compound commands.
- Text edit grouping.
- Question-group integrity.
- Rejected-command handling.
- History commitment after successful document acceptance.
- Defined behavior when an operation, acceptance step or persistence operation fails.

A session-scoped history can be the initial implementation. Durable history storage is not mandatory at the beginning.

The history system must not become the document acceptance authority.

Command creation, candidate execution and accepted history commitment are separate stages.

Undo and redo must pass through the applicable validation and acceptance rules. They must not bypass document integrity checks.

# 14. PAGE FLOW

Page Flow must become an independent system with explicit contracts.

Requirements:

- Content measurement integration.
- Overflow detection.
- Page distribution.
- Continuation and split behavior.
- Preservation of element and question identity.
- Deterministic pagination.
- No missing or duplicated content.
- Coordination with all relevant engines through explicit contracts.

E1, E2 and E7 are primary coordination participants. E3, E4, E5 and E6 may participate whenever their content, geometry, measurement or asset information is required.

Existing editor-side redistribution is a foundation, not a completed Page Flow system.

Responsive viewport adaptation is not Page Flow. A viewport change may alter the presentation of the editor interface, but it must not redefine the logical dimensions of the exam page or silently change document pagination semantics.

# 15. PDF & PRINT

Final document output must not depend on a screenshot of the editor.

The system must consume accepted document data and page-flow results.

Separate contracts are required for:

- Final PDF generation.
- PDF preview.
- PDF import.
- Printing.
- Sharing.

Packages may be shared where technically appropriate, but responsibilities and acceptance tests remain distinct.

PDF preview and import must not be assigned to final-output generation merely because they use PDF-related dependencies.

PDF import must use the applicable compatibility transformation and document acceptance boundaries.

Application UI theme changes must not alter document-specific formatting or final PDF semantics.

# 16. EXTERNAL DEPENDENCIES

Preliminary responsibility mapping:

| Dependency | Responsibility |
|---|---|
| material_ui | Presentation |
| sqflite | Infrastructure / Persistence |
| path_provider | Infrastructure |
| path | Infrastructure |
| file_picker | Infrastructure / E6 |
| image_picker | Infrastructure / E6 |
| image | Infrastructure / E6 |
| pdf | Infrastructure / PDF output |
| pdfx | Infrastructure / PDF viewing |
| syncfusion_flutter_pdf | Infrastructure / PDF processing, subject to actual use |
| printing | Infrastructure / PDF & Print |
| flutter_math_fork | E3 rendering integration |
| shared_preferences | Infrastructure / preferences |
| uuid | Identifier generation utility |
| share_plus | Infrastructure / sharing |
| cross_file | Infrastructure |
| phosphor_icons | Presentation |
| cupertino_icons | Presentation |
| xml | Infrastructure where required |
| provider | Flutter-recommended DI package to evaluate as the default candidate; adoption remains subject to pinned-toolchain compatibility, explicit scopes and lifecycle/disposal tests. Optional ViewModel exposure is a separate presentation choice; not a global state-management mandate |

This is a responsibility classification, not a completed package necessity, license or security audit.

Before removing or replacing any dependency, inspect actual usage, supported platforms, compatibility, maintenance, license and security implications.

The presence of a dependency in this table does not mandate its introduction or universal use.

The architecture must not create reverse dependencies from Domain or Infrastructure into Presentation.

# 17. TESTING STRATEGY

Testing must cover unit, integration, persistence, rendering, compatibility and architecture boundaries.

Required cross-system acceptance scenarios include:

1. Create an exam, add a question, save, close and reopen while preserving identity and grade.
2. Edit Arabic and English text, undo and redo, and preserve text direction and layout.
3. Insert mathematical, matrix, geometric and chemical content and preserve editable structure after save and restore.
4. Share an asset between elements, remove one reference and preserve the asset while other references remain.
5. Split and distribute an extended question without losing or duplicating segments.
6. Simulate partial restore failure and verify database/file recovery.
7. Generate a PDF independently and compare it with the accepted document.
8. Reject an invalid candidate state and verify that it is not accepted or recorded as a successful command.
9. Simulate persistence failure after document acceptance and verify that the application distinguishes accepted in-memory state from durable-save success.
10. Verify that imported and restored document states pass the applicable integrity and acceptance checks.

Tests must verify behavior and invariants, not merely widget presence.

The test portfolio should use each test level for the behavior it can meaningfully observe:

- **Unit tests:** domain rules, engine logic, use cases, repository/service contracts and adapters with controlled dependencies, ViewModel state transitions, command lifecycle rules and pure layout/breakpoint policies. Prefer small deterministic Fakes with explicit behavior when testing contracts and collaboration boundaries; use mocks selectively for narrow interaction assertions rather than making mock expectations the primary proof of behavior.
- **Widget tests:** rendering and interaction of Views and components, state-to-UI updates, loading/error/empty states, theme modes, RTL, text scaling, focus/semantics where testable, constrained layouts and representative viewport sizes.
- **Integration tests:** complete user-facing workflows across feature, Application, engine, Document Core, Command & History and Persistence boundaries; include save/restore, import, failure/recovery and navigation paths that are material to correctness. Where the app combines Router-managed pages with Navigator-pushed routes, dialogs, sheets or other imperative routes, test the actual route-stack behavior: push/pop ordering, back handling, nested navigation, route removal/replacement, restoration where supported, and the effect of removing a page-backed route on imperative routes above it. Cover only the combinations used by the application, but verify their observable behavior rather than assuming the two navigation APIs have identical lifecycle semantics.
- **Real-device or representative platform tests:** behavior that depends on operating-system lifecycle, platform plugins, actual rendering/performance, input methods, accessibility services, file pickers, printing/sharing or device-specific constraints. Use the supported device matrix and manual accessibility checks where automation cannot establish the result.

Use Fakes where they provide a controlled, behaviorally meaningful substitute for a repository, service, clock, storage boundary or platform capability. Fake implementations must honor the relevant contract and must not silently simplify away the behavior under test. Mocks may be appropriate for verifying a narrow interaction or an exceptional call boundary, but tests should primarily assert observable outcomes and invariants rather than implementation call counts. Include focused tests for Composition Root wiring, dependency scopes and disposal. Where Router and imperative Navigator routes coexist, include integration coverage for route-stack ordering, back behavior, nested navigation and route removal/replacement interactions that the application actually relies on; do not infer correct behavior solely from isolated unit or widget tests. Not every rule requires every test type; select the smallest portfolio that gives credible evidence for the risk and contract. The presence or successful execution of a test suite does not prove untested behavior. Static analysis, dependency checks and CI are complementary evidence; they do not replace runtime, device or manual accessibility verification where those are required.

## 17.1 Central Design & Theme System

Required verification:

1. Unit tests for design token consistency and semantic mappings.
2. Unit tests for Light, Dark and System preference behavior.
3. Integration tests for preference persistence and restoration.
4. Failure and recovery tests for unavailable or invalid stored preferences.
5. Widget tests covering shared components under supported appearance modes.
6. Golden tests for selected visual invariants.
7. Accessibility tests for contrast and text scaling.
8. Regression tests proving that application theme changes do not mutate document content or template appearance.
9. Tests confirming that the home page consumes the shared theme definitions without retaining a conflicting shared theme source.

## 17.2 Responsive & Adaptive Layout Framework

Required verification:

1. Unit tests for breakpoint definitions and layout policies.
2. Widget tests across representative viewport sizes.
3. Tests for responsive dialogs and shared components.
4. Tests for navigation adaptation.
5. Tests for orientation changes.
6. Tests for text scaling and content overflow.
7. Integration tests confirming that editor state survives layout reconstruction.
8. Tests for large-screen and foldable behavior within the declared support scope.
9. Regression tests proving that viewport changes do not alter A4 document geometry or Page Flow semantics.

## 17.3 Cross-Foundation Acceptance Scenarios

The following scenarios must be included in the future test plan:

- Change appearance mode while navigating across features.
- Change appearance mode while editing an exam.
- Restore appearance preference after application restart.
- Change viewport constraints while preserving editor state.
- Increase text scaling without overlapping essential controls.
- Display management dialogs under constrained viewport dimensions.
- Verify that application UI theme changes do not alter document content or PDF output.
- Verify that responsive editor layout does not modify the logical dimensions of the exam page.
- Verify that home, exam management, editor and settings consume the shared foundations consistently.

These are required future tests, not claims of completed implementation testing.

# 18. IMPLEMENTATION AND TRANSITION STRATEGY

## 18.1 Preserve before replacing

The existing repository contains useful foundations.

The default strategy is:

- Keep proven functionality.
- Evolve models and contracts.
- Split mixed responsibilities.
- Add tests around existing behavior.
- Rebuild only when evidence shows that evolution cannot meet requirements.

## 18.2 No blanket migration

The architecture does not require a wholesale rewrite or a Strangler Migration as a mandatory strategy.

Data migration is needed only when a genuine schema or compatibility change requires it.

Any migration must include:

- Backup.
- Compatibility mapping.
- Validation.
- Rollback or recovery.
- Regression tests.

## 18.3 Incremental implementation

Implementation must be bounded and dependency-aware.

A suggested order:

1. Repository inventory and architecture governance.
2. Identity contracts for documents, pages, questions and assets.
3. Engine contracts and ownership.
4. Document Core acceptance boundary.
5. Application orchestration and repository contracts.
6. Persistence consistency and recovery.
7. Command & History.
8. Page Flow.
9. Independent PDF output.
10. Feature-level integration and full regression testing.

This is a roadmap, not authorization to start all items simultaneously.

The order is a suggested dependency-aware sequence. Detailed implementation plans may refine sequencing when supported by evidence, without weakening ownership boundaries or acceptance requirements.

## 18.4 Shared Presentation Foundations Transition

The existing theme implementation and responsive mechanisms are retained as the starting point.

The transition must be incremental.

The intended sequence is:

1. Establish design-token ownership and semantic design contracts.
2. Evolve the existing theme implementation.
3. Separate appearance preference contracts from concrete storage.
4. Centralize shared component styling where justified.
5. Establish viewport information and shared breakpoint policies.
6. Establish responsive layout and dialog conventions.
7. Integrate the foundations into the four features incrementally.
8. Add cross-feature, accessibility and regression tests.

The implementation must not begin with an unnecessary wholesale replacement of AppTheme, ValueNotifier or existing Flutter layout primitives.

Navigation remains an application/presentation composition concern and must preserve feature ownership and navigation-state correctness. Flutter's architecture recommendations identify go_router as the preferred routing approach for most Flutter applications. Flutter's navigation guide also explains that small applications with simple navigation and deep-linking requirements may use Navigator directly, while applications with more advanced routing, deep-linking or multiple Navigator requirements should use Router with a routing package such as go_router. NOON must therefore evaluate go_router as its preferred candidate, not treat it as an automatic migration mandate. A documented assessment may retain the existing imperative Navigator implementation when it demonstrably satisfies NOON's requirements and the benefits of migration do not justify added complexity, compatibility risk or regression exposure. When using Navigator imperatively, prefer explicit Route objects such as MaterialPageRoute where appropriate; do not treat the older named-route mechanism (for example, MaterialApp.routes and pushNamed) as the default or preferred general-purpose routing approach, because Flutter documents limitations in deep-link behavior and browser history support and does not recommend named routes for most applications. NOON must assess its actual navigation requirements, nested flows, state restoration, deep links, platform behavior, testability, compatibility, pinned package versions and migration risk before selecting or changing a routing solution. The go_router evaluation must also record a current package-health assessment against the exact candidate version: compatibility with the pinned Flutter/Dart toolchain and required plugins; maintenance and support signals; release and breaking-change history; relevant open issues or regressions; documented API stability; and the project's ability to test and maintain the integration. These signals inform the decision but must not be reduced to a simplistic release-frequency threshold or treated alone as proof that a package is healthy or unhealthy. **Current package-status note (checked 2026-12-22):** pub.dev identifies go_router 18.2.1 as feature-complete; the Flutter team states that its primary focus is bug fixes and stability, with no active plan for new feature development while community contributions remain welcome. This is a maintenance-direction disclosure, not evidence that the package is abandoned or unsuitable. The assessment must therefore distinguish feature development from bug-fix/stability support and must not use the absence of planned new features as a standalone rejection criterion. The same pub.dev snapshot lists Dart SDK 3.12 as the minimum for version 18.2.1; this is a version-specific compatibility fact, not a requirement for NOON unless that exact package version is selected. Check the repository's actual pinned Flutter/Dart toolchain and dependency lock before drawing a compatibility conclusion. Any adoption of go_router requires a documented comparison and a separately approved migration plan that protects existing behavior. If Router-managed pages and imperative Navigator routes coexist, their route-stack interaction and back/removal behavior must be explicitly tested. For imperative Navigator routes, use the current PopScope API rather than deprecated WillPopScope: canPop expresses the pre-pop permission, and onPopInvokedWithResult reports whether the attempted pop succeeded (including a canceled attempt); it is not a late veto mechanism. PopScope can block popping its enclosing Route, including a Router-managed page-backed Route. However, it cannot veto declarative route removal or replacement initiated by Router route-state changes. Such operations require the selected Router or routing-package guard APIs (for example, the relevant go_router navigation/exit guard APIs for the pinned version). Page.canPop is a page-level pop policy on the Page associated with a Route. It may be set on Page objects supplied directly through Navigator.pages or returned by a Router/routing-package pageBuilder (for example, a MaterialPage returned by GoRoute.pageBuilder). When false, it blocks the associated Route from being popped; it does not by itself govern every declarative route-state change or arbitrary route removal. It is not a universal substitute for routing-package guard APIs: use the selected package's route-exit or navigation guards (for example, GoRoute.onExit and, where supported and appropriate, GoRouter.onEnter) for the corresponding route-removal or navigation policy. Verify the selected combination with integration tests on the navigation paths actually used by NOON. This architecture decision does not authorize changing, removing, hiding, relocating or redesigning protected navigation paths or the existing bottom navigation bar.

The proposed directory structures are implementation options, not mandatory architecture requirements.

Possible organization:

```text
lib/core/presentation/
  design_system/
  responsive/
```

The final file structure must be justified by actual responsibilities and dependency boundaries.

No file should be created merely to satisfy a predefined folder template.

# 19. REPOSITORY GOVERNANCE SYSTEM

The intended governance system consists of:

1. This master architecture document.
2. GitHub Repository Rulesets.
3. CODEOWNERS.
4. CI architecture checks.
5. Pull Request template.
6. Architecture Decision Records.
7. Exception register.
8. Periodic architecture review.

The document defines rules. Repository settings enforce merge conditions. CI checks enforce only the constraints that can be reliably automated.

Rulesets do not understand architectural meaning automatically.

Automated checks should enforce, where technically feasible:

- Prohibited dependency directions.
- Domain independence from infrastructure and presentation frameworks.
- Restrictions on direct infrastructure access from Presentation.
- Engine ownership boundaries where enforceable.
- Restrictions against duplicated shared presentation foundations.
- Separation between application presentation and document-output systems.

Human architectural review remains necessary for:

- Semantic ownership decisions.
- Cross-engine coordination.
- Domain contract correctness.
- Responsibility changes.
- Architectural exceptions.
- Rules that cannot be reliably inferred from imports or file structure.

CI success must not be interpreted as proof of complete architectural correctness.

CODEOWNERS defines file-level review responsibility. It does not independently establish ownership of every domain rule referenced by a file.

Repository Rulesets govern merge conditions and branch operations; CODEOWNERS routes file-level review; CI can enforce only checks that are encoded and reliable (for example, selected import/dependency constraints). None of these mechanisms independently understands semantic domain ownership or proves that a behavior satisfies its contract. Those matters still require architecture review and appropriate tests.

Every significant shared contract or cross-boundary change must identify the relevant architectural owners and required reviewers.

No repository settings change is implied until explicitly approved.

# 20. ADR AND EXCEPTION POLICY

Every significant architectural decision must record:

- Decision ID.
- Context.
- Decision.
- Alternatives.
- Consequences.
- Compatibility impact.
- Status.

ADR status must distinguish:

1. An architectural decision approved within this master document.
2. A standalone ADR record actually published in the repository.
3. A proposed decision that has not yet been approved.

An ADR identifier listed in this document does not prove that a corresponding standalone ADR file exists.

A decision becomes a published ADR only when its corresponding record has been created and reviewed through the repository's governance process.

Every exception must record:

- Exception ID.
- Affected module.
- Violated rule.
- Justification.
- Risk and containment.
- Owner.
- Approving authority.
- Review or expiry condition.
- Migration plan.

Every exception must have an explicit scope and review condition. Temporary exceptions must not silently become permanent.

No undocumented permanent exception is permitted.

# 21. ACCEPTANCE CRITERIA

The architecture is accepted as implemented only when:

- Dependency direction is verified.
- Each engine has an explicit contract and domain ownership.
- Each shared system has an explicit contract and boundary.
- Features do not directly own infrastructure implementations.
- Document Core is the final document acceptance authority.
- Document Core coordinates validation without duplicating engine rules.
- Persistence has tested consistency and recovery guarantees.
- Persistence failure after acceptance has defined handling.
- Question and asset identities remain stable.
- Page Flow is deterministic and preserves content.
- Page Flow coordinates with all relevant content engines through explicit contracts.
- PDF output is independent of editor screenshots.
- PDF preview, import and final generation have distinct contracts.
- Automated tests verify cross-system invariants.
- Architecture checks detect enforceable dependency violations.
- Shared application UI design definitions have a clear central owner.
- Appearance preference ownership is separate from theme implementation.
- Theme preference persistence is accessed through appropriate contracts.
- Light, Dark and System behavior is verified.
- Shared design tokens are not unnecessarily duplicated across features.
- Responsive layout policies have explicit ownership.
- Viewport and document dimensions remain separate.
- Layout reconstruction preserves relevant editor and navigation state.
- Text scaling and accessibility behavior are tested.
- Application theme and responsive behavior do not alter document semantics, A4 geometry or final PDF output.
- Import, restore and document-opening workflows pass the applicable integrity and acceptance checks.
- History records only successfully accepted document changes as committed operations.

The existence of this document alone does not satisfy implementation acceptance.

Architectural approval and implementation acceptance are separate milestones.

# 22. RISK REGISTER

| Risk | Mitigation |
|---|---|
| Rewriting working features unnecessarily | Preserve and evolve existing foundations |
| Multiple owners for the same permanent state | Explicit ownership and identity contracts |
| Direct infrastructure access from features | Application-facing contracts and architecture checks |
| Asset loss during deletion or restore | Asset identity and reference tracking |
| Ambiguous question grade mapping | Stable question identity |
| Undo/redo corrupting compound edits | Command contracts and grouping tests |
| Page flow losing content | Deterministic pagination and identity tests |
| Raster-only PDF output | Independent renderer |
| Historical documents conflicting with current architecture | Supersession and ADR register |
| Overly broad refactoring | Bounded implementation phases |
| Duplicated application design definitions | Central token ownership and cross-feature review |
| Theme preference coupled to concrete storage | Application contract and Infrastructure adapter |
| Responsive UI changing document geometry | Explicit viewport/document separation and regression tests |
| Layout reconstruction losing editor state | Stable identities and state-preservation integration tests |
| Persistence failure after acceptance | Explicit dirty-state, retry and recovery behavior |
| Import or restore bypassing document integrity | Common acceptance boundary with operation-specific validation |
| Document Core becoming a centralized business-rule engine | Engine-owned validation and explicit coordination contracts |

# 23. CURRENT DECISIONS AND OPEN WORK

## 23.1 Proposed governing decisions — pending final approval

- Feature-oriented Layered Modular Monolith.
- Four logical layers.
- Composition Root outside the layers.
- Four functional features.
- Seven specialized engines.
- Five shared systems.
- Inward dependency direction.
- Engine-owned domain rules.
- Document Core as final document acceptance authority.
- Cross-layer shared systems.
- Preserve and evolve existing foundations.
- Cache clearing must preserve permanent data.
- Shared Presentation Foundations are part of the Presentation layer.
- Central Design & Theme System is a shared Presentation responsibility.
- Responsive & Adaptive Layout Framework is a shared Presentation responsibility.
- Neither foundation is an additional engine, document system or logical layer.
- Settings owns appearance preference interaction, not theme implementation.
- Application UI appearance is separate from document appearance.
- Responsive viewport adaptation is separate from document geometry and Page Flow.
- Existing theme and layout mechanisms must be evolved incrementally rather than replaced without evidence.
- Flutter recommends the Provider package for dependency injection; NOON should evaluate it as the default DI candidate subject to pinned-toolchain compatibility, explicit scopes, lifecycle/disposal behavior and testability. Its DI role does not make it mandatory as a global state-management system or for every screen; ViewModel exposure through Provider remains a separate scoped presentation choice.
- Flutter strongly recommends View/ViewModel separation in the UI layer. NOON uses one corresponding ViewModel as the default for each meaningful feature View; a View is a coherent collection of Widgets, not each Widget. A documented exception is limited to a genuinely trivial view with no independent presentation logic, async work, coordination or meaningful state; no ViewModel is created per small presentational widget.
- Each Repository exposes an inward-defined abstract contract implemented by Infrastructure, consistent with Flutter's strong recommendation for abstract repository classes; this requirement applies to Repository classes, not mechanically to every helper/service/adapter. Services retain distinct technical, application or domain responsibilities.
- Repository contract ownership is determined by the responsibility, behavior and policy represented by the contract, not solely by its consumer or physical location. Application owns contracts required by application workflows; Domain owns contracts required directly by domain logic; Infrastructure supplies implementations; Composition Root wires them. Shared-system contracts are classified by their actual system responsibility and are not automatically Repository contracts. Application coordinates multiple independent repositories for a use-case workflow, while one Repository coordinates the multiple data sources within its own responsibility. The third amendment is owner-approved; implementation conformance remains unverified.
- Cross-layer result and error contracts preserve outcome ownership, material outcome distinctions, translation context, completion guarantees and recovery implications across architectural boundaries; they do not create a centralized error owner or mandate a particular implementation construct.
- Backup and restore remain cross-system workflows, not an additional shared system or a Persistence-exclusive responsibility; Application, Command & History, Persistence, E6, other responsible engines and Document Core retain their stated ownership boundaries.
- Flutter recommends go_router for most applications; NOON must evaluate it as the preferred candidate, including exact-version toolchain compatibility and package health. The assessment must record that go_router 18.2.1 is currently described by its publisher as feature-complete, with bug-fix/stability focus and no current plan for new feature development; this status is neither abandonment nor an automatic reason to reject it. The 18.2.1 Dart 3.12 minimum applies only if that version is selected. A documented assessment may retain imperative Navigator when it adequately meets actual requirements and migration complexity/risk outweighs the benefit. Prefer explicit Route objects such as MaterialPageRoute over named routes; Flutter does not recommend named routes for most applications. For imperative Navigator routes, use PopScope rather than deprecated WillPopScope: canPop is the pre-pop policy and onPopInvokedWithResult reports the outcome, not a late veto. PopScope can block popping its enclosing Route, including a Router-managed page-backed Route, but it cannot veto declarative route removal or replacement initiated by Router route-state changes; use the selected Router/routing-package guard APIs for those operations. Page.canPop is a page-level pop policy and may be set on Page objects supplied through Navigator.pages or returned by a Router/routing-package pageBuilder (for example, MaterialPage from GoRoute.pageBuilder); it blocks popping the associated Route but does not govern every declarative route-state change or arbitrary route removal. It is not a replacement for package-specific route-exit/navigation guards such as GoRoute.onExit or, where supported and appropriate, GoRouter.onEnter. No blanket migration is authorized.
- Command execution, document acceptance, history commitment and durable persistence are distinct stages.
- Document Core coordinates document-level acceptance without replacing engine-owned validation.
- E6 owns asset identity and lifecycle semantics; Persistence owns durable storage.
- Page Flow coordinates with all relevant engines without taking ownership of their domain rules.

- Repository-owned shared data and cache policy have one explicit owner; technical data Services remain source adapters rather than application-state stores.
- Application use cases express meaningful workflows and required NOON boundaries without ceremonial one-to-one wrappers around trivial operations; simple read-only queries may use Repository contracts directly when no application policy, orchestration or protected workflow is involved.
- Cross-layer models and presentation state are immutable or read-only to consumers wherever practical; isolated mutable working buffers remain permitted.
- Testing favors deterministic Fakes and observable outcomes, with mocks used selectively and Composition Root/lifecycle wiring tested where material; Router/Navigator coexistence and route-stack interactions are covered by integration tests wherever the application uses both mechanisms.

The governing decisions listed above remain subject to the final approval status stated for this master architecture. The third amendment on Repository contract ownership, incorporated in §2.5 of V4.9.1, and the two additional clarifications incorporated in V4.9.2—Cross-Layer Result and Error Contracts in §2.2 and Backup and Restore Ownership Boundaries under §5.3—have been explicitly approved by the project owner within their stated scopes. These approvals do not constitute final approval of the entire master architecture or approval of the other governing decisions listed above. None of these decisions claims that the corresponding implementation is complete, that standalone ADR records have been published, or that repository enforcement has been configured.

## 23.2 Open design work

- Page ID schema and legacy conversion.
- AssetId and reference tracking contracts.
- Canonical question-grade identity.
- Document revision model.
- Command grouping and compound command semantics.
- Database/file consistency protocol.
- Persistence failure and recovery behavior after acceptance.
- Candidate-state isolation and concurrency handling.
- Page Flow overflow and continuation rules.
- Detailed coordination contracts between Page Flow and relevant engines.
- PDF renderer and font strategy.
- PDF preview and import contracts.
- Dependency lifecycle and composition.
- Automated architecture enforcement.
- Detailed design-token taxonomy and semantic color definitions.
- Theme preference failure and recovery behavior.
- Theme initialization and restoration lifecycle.
- Typography and text-scaling policy.
- Accessibility contrast and component requirements.
- Breakpoint definitions and viewport classification.
- Adaptive navigation behavior.
- Responsive dialog and shared component policies.
- Orientation and foldable-device support scope.
- Editor viewport and document geometry integration.
- Cross-feature theme and responsive regression coverage.
- Detailed ADR records and repository governance implementation.

These are detailed design and implementation work items. They remain open and must be resolved through the applicable design and approval process. They do not, by themselves, imply that the proposed ownership model has been approved.

# 24. CHANGE CONTROL

Any proposed architectural change must include:

1. The existing rule affected.
2. The reason for change.
3. Evidence or requirement.
4. Alternatives considered.
5. Impact on engines, systems and features.
6. Data and compatibility implications.
7. Tests and migration strategy.
8. ADR update.

No architectural rule should be weakened merely to accommodate an unexamined implementation shortcut.

Changes to protected or independently governed project areas require their own applicable review and authorization.

# 25. FINAL GOVERNING PRINCIPLE

NOON must evolve as one coherent modular application with explicit ownership, stable domain boundaries, inward dependencies and independently testable systems.

The existing application is the starting foundation, not disposable legacy by default.

The target architecture is not achieved by folder rearrangement alone. It is achieved when ownership, contracts, behavior, data integrity, dependencies and tests all enforce the same model.

The two Shared Presentation Foundations strengthen the Presentation layer without changing the architecture's fundamental structure or its established counts.

---

# APPENDIX A — COMPLETE REPOSITORY TREE

## A.1 Verified inventory

Baseline commit: `217a9cb4169d6d64522e8ecfdbcd16417408a039`

- 125 entries total:
  - 99 files.
  - 26 directories.
- Recursive tree response not truncated.

## A.2 Directories

```text
.github/
.github/workflows/
assets/
assets/fonts/
assets/images/
docs/
docs/architecture/
docs/architecture/reference/
docs/governance/
docs/legacy-app-recovery/
docs/plans/
docs/project/
docs/rebuild/
lib/
lib/app/
lib/data/
lib/features/
lib/features/editor/
lib/features/exams/
lib/features/home/
lib/features/settings/
lib/models/
lib/widgets/
scripts/
test/
test/models/
```

## A.3 Files

```text
.github/CODEOWNERS
.github/pull_request_template.md
.github/workflows/artifact-audit.yml
.github/workflows/change-control.yml
.github/workflows/controlled-apk-artifact-cleanup.yml
.github/workflows/flutter-ci.yml
.gitignore
FONT-INVENTORY.md
README.md
REQUIREMENTS_SPEC_v1.2.md
analysis_options.yaml
assets/fonts/aldewantom.ttfassets/fonts/arial.ttf
assets/fonts/font.ttf
assets/fonts/font700.ttf
assets/fonts/g4_5899792387474983077.ttf
assets/fonts/nasa_n.ttf
assets/fonts/nasa_soft154.ttf
assets/fonts/nasa_soft160.ttf
assets/fonts/nasa_soft44.ttf
assets/fonts/nasa_soft55.ttf
assets/fonts/s4_5904295987102353672.ttf
assets/fonts/u4_5899792387474983078.ttf
assets/images/noon_home_background.png
assets/images/noon_home_dark.png
assets/images/noon_home_light.png
assets/images/school_logoV2.jpg
assets/images/school_logo_noon.png
docs/GRADES-ISSUE-1-PROGRESS.md
docs/UI-FOLLOWUP-PROGRESS.md
docs/architecture/ADR-001-LICENSE-CENTER-AND-MONETIZATION.md
docs/architecture/ADR-002-PERMANENT-RELEASE-CONTROL-AND-IN-APP-UPDATES.md
docs/architecture/CUSTOMIZATION_AND_VISUAL_IDENTITY_REQUIREMENTS.md
docs/architecture/MATERIAL_UI_MIGRATION_BATCH_PLAN.md
docs/architecture/MATERIAL_UI_TARGET_ARCHITECTURE.md
docs/architecture/MATERIAL_UI_UNIFICATION_TRACKER.md
docs/architecture/PHASE-2_5_SCOPE_AND_EXIT_GATE.md
docs/architecture/PHASE-2_ROADMAP_PROGRESS_AUDIT.md
docs/architecture/PHASE-3_EXECUTION_ROADMAP.md
docs/architecture/PURPLE_GRADE_GRID_DYNAMIC_LAYOUT_HANDOVER.md
docs/architecture/PURPLE_GRADE_GRID_DYNAMIC_LAYOUT_PROGRESS.md
docs/architecture/PURPLE_GRADE_GRID_DYNAMIC_LAYOUT_SPEC_AND_EXECUTION_PLAN.md
docs/architecture/TECHNOLOGY_FOUNDATION_REVIEW\.md
docs/architecture/reference/baseline_before_material_ui_migration.pdf
docs/governance/CHANGE_CONTROL_POLICY.md
docs/legacy-app-recovery/README.md
docs/plans/IMAGE_FEATURE_AND_REMOTE_UPDATE_FIVE_DAY_EXECUTION_PLAN.md
docs/plans/MATERIAL_UI_BATCH4_PROGRESS_AUDIT.md
docs/plans/TEMP_DARK_MODE_ICON_VISIBILITY_INVESTIGATION.md
docs/plans/TEMP_DARK_MODE_ICON_VISIBILITY_ROUND7_CI_EVIDENCE.md
docs/plans/TEMP_DARK_MODE_ICON_VISIBILITY_ROUND8_RECOMMENDATION.md
docs/plans/TEMP_PURPLE_TEMPLATE_FRAME_DELAY_INVESTIGATION.md
docs/project/PROJECT_AUDIT_REGISTER.md
docs/project/PROJECT_HANDOFF_AND_AUDIT_REGISTER.md
docs/project/SESSION_HANDOFF_2026-12-06.md
docs/rebuild/DYNAMIC_QUESTION_SIDE_PANELS.md
docs/rebuild/EXAM_TEMPLATE_MEASUREMENT_MAP.md
docs/rebuild/PROGRAMMATIC_A4_TEMPLATE.md
lib/app/app_theme.dart
lib/app/exam_editor_app.dart
lib/data/app_storage.dart
lib/data/backup_service.dart
lib/data/exam_database.dart
lib/data/legacy_import_service.dart
lib/features/editor/exam_editor_page.dart
lib/features/editor/exam_management_pages.dart
lib/features/editor/exam_tools_page.dart
lib/features/editor/math_symbol_picker.dart
lib/features/editor/question_layout.dart
lib/features/editor/question_side_panels.dart
lib/features/editor/question_template_picker.dart
lib/features/editor/yemen_emblem.dart
lib/features/exams/exam_home_page.dart
lib/features/home/noon_home_page.dart
lib/features/settings/settings_page.dart
lib/main.dart
lib/models/exam_document.dart
lib/widgets/exam_grade_grid.dart
lib/widgets/exam_paper_template.dart
lib/widgets/purple_exam_template_painter.dart
lib/widgets/samsung_style_date_picker.dart
pubspec.lock
pubspec.yaml
scripts/verify_change_scope.py
test/app_storage_test.dart
test/bilingual_exam_test.dart
test/dark_mode_icon_visibility_diagnostic_test.dart
test/exam_document_test.dart
test/exam_grade_grid_test.dart
test/exam_loading_transition_diagnostic_test.dart
test/exam_tools_page_test.dart
test/math_symbol_picker_test.dart
test/models/exam_document_test.dart
test/noon_home_page_test.dart
test/question_layout_test.dart
test/question_side_panels_test.dart
test/question_template_picker_test.dart
test/settings_navigation_test.dart
test/widget_test.dart
```

## A.4 Inventory scope limitation

This is a complete tree listing for the specified baseline commit. It is not proof of full content inspection for every listed path.

---

# APPENDIX B — COMPLETE FILE RESPONSIBILITY MAPPING

The future mapping of application source files is recorded in Section 10.

Additional repository groups:

| Group | Future classification | Decision |
|---|---|---|
| `.github/CODEOWNERS` | Governance | Keep and align with module ownership |
| `.github/pull_request_template.md` | Governance | Keep and evolve |
| `.github/workflows/*` | CI and governance | Keep; add architecture checks |
| `.gitignore` | Repository configuration | Keep |
| `analysis_options.yaml` | Static analysis | Keep and strengthen |
| `pubspec.yaml` | Dependency declaration | Keep and review |
| `pubspec.lock` | Dependency resolution | Keep |
| `scripts/verify_change_scope.py` | Repository automation | Keep and extend carefully |
| `README.md` | Project documentation | Update |
| `REQUIREMENTS_SPEC_v1.2.md` | Requirements documentation | Reconcile with approved product decisions |
| `FONT-INVENTORY.md` | Asset documentation | Keep and update |
| `assets/fonts/*` | Font assets | Keep pending licensing and usage review |
| `assets/images/*` | Visual assets | Keep pending usage review |
| `docs/*` | Documentation and evidence | Classify under Appendix E |
| `test/*` | Verification | Keep and expand |

## B.1 Shared Presentation Foundations — Repository Classification

| Group | Future classification | Decision |
|---|---|---|
| Shared theme definitions | Presentation / Central Design & Theme System | Evolve existing implementation |
| Appearance preference UI | Settings Feature / Presentation | Keep and evolve |
| Preference application contract | Application | Define explicitly |
| Preference storage adapter | Infrastructure | Isolate behind contract |
| Shared responsive policies | Presentation / Responsive & Adaptive Layout Framework | Establish incrementally |
| Feature-specific responsive composition | Presentation | Integrate through shared policies |
| Document and template styling | Relevant document and engine ownership | Keep independent from application theme |
| A4 page dimensions and geometry | Document/template ownership | Protect from viewport adaptation |

The two shared foundations are Presentation responsibilities. They do not constitute additional architecture layers, engines, shared document systems or functional features.

---

# APPENDIX C — KEEP / SPLIT / EVOLVE / REBUILD REGISTER

| Area | Decision | Rationale |
|---|---|---|
| Application shell | Evolve | Existing foundation |
| Home and settings | Keep / Evolve | Existing functionality and tests |
| Exam management | Split / Evolve | Direct infrastructure access |
| Editor | Split incrementally | Concentrated responsibilities |
| Exam document model | Evolve | Preserve compatible data foundation |
| A4 template | Keep / Evolve | Valuable programmatic rendering |
| Grade grid | Split / Evolve | Separate grade rules from drawing |
| Math and matrix tools | Evolve | Preserve existing structured data |
| Geometry tools | Evolve | Strengthen domain contracts |
| Chemistry tools | Evolve | Strengthen scientific validation |
| AppStorage | Evolve | Preserve proven permanent/cache separation |
| ExamDatabase | Evolve | Add repository contract |
| BackupService | Split / Evolve | Strengthen integrity and recovery |
| LegacyImportService | Keep / Split | Preserve compatibility |
| PDF output pipeline | Rebuild bounded output subsystem if required | Current reviewed path is raster-oriented |
| Command & History | Build missing capability around existing operations | Editing logic already exists |
| Page Flow | Evolve existing page behavior | Multi-page foundation exists |
| Tests | Keep / Expand | Preserve regression evidence |
| Existing AppTheme | Evolve | Working theme foundation exists |
| Theme preference interface | Keep / Evolve | Existing Settings ownership |
| Theme preference persistence | Split / Evolve | Separate preference contract from storage adapter |
| Shared design tokens | Establish | Shared definitions are not yet fully centralized |
| Existing responsive layout mechanisms | Keep / Evolve | Useful Flutter primitives already exist |
| Responsive layout policies | Establish | Shared framework is not yet established |
| Existing Home responsive behavior | Keep / Evolve | Preserve tested behavior and centralize shared policies |
| Editor viewport calculations | Keep / Evolve | Protect document geometry while improving viewport handling |
| Shared responsive dialogs | Establish / Evolve | Consolidate repeated dialog behavior where justified |

A rebuild requires evidence that evolution cannot meet acceptance criteria. It must include compatibility, backup, migration, tests and rollback planning.

No blanket rewrite is authorized.

No blanket conversion of every fixed value or color is authorized.

Document-specific formatting and geometry remain outside the application theme.

---

# APPENDIX D — DEPENDENCY RESPONSIBILITY MAP

The preliminary dependency classification is recorded in Section 16.

It is not a completed package necessity or alternative evaluation.

Before replacement or removal, inspect actual usage, license, maintenance, platform compatibility, security and performance.

Shared Presentation Foundations must not introduce reverse dependencies from Domain or Infrastructure into Presentation.

A dependency's classification does not independently authorize its introduction, removal, replacement or universal use.

---

# APPENDIX E — EXISTING DOCUMENTATION REGISTER

| Document group | Classification | Authority and treatment |
|---|---|---|
| MATERIAL_UI_TARGET_ARCHITECTURE.md | Specialized UI architecture | Retain compatible presentation decisions |
| MATERIAL_UI_MIGRATION_BATCH_PLAN.md | Specialized migration plan | Historical execution reference |
| MATERIAL_UI_UNIFICATION_TRACKER.md | Specialized progress tracker | Preserve evidence |
| PHASE-2_5_SCOPE_AND_EXIT_GATE.md | Phase scope | Historical phase evidence |
| PHASE-2_ROADMAP_PROGRESS_AUDIT.md | Phase audit | Preserve findings |
| PHASE-3_EXECUTION_ROADMAP.md | Execution roadmap | Reconcile milestones |
| TECHNOLOGY_FOUNDATION_REVIEW\.md | Technology assessment | Retain valid technical findings |
| Purple grade-grid documents | Template-specific references | Preserve measurements and constraints |
| Rebuild documents | Component and template specifications | Retain compatible requirements |
| CHANGE_CONTROL_POLICY.md | Governance | Reconcile with repository governance |
| docs/architecture/ADR-001-LICENSE-CENTER-AND-MONETIZATION.md | Specialized product and architecture decision | Authoritative only for licensing, entitlements and monetization within its defined scope; formal pre-Phase-3 gate approval remains required |
| docs/architecture/ADR-002-PERMANENT-RELEASE-CONTROL-AND-IN-APP-UPDATES.md | Specialized product decision and architectural principle | Authoritative for the permanent release-control and in-app-update requirement for distributable Android releases; implementation remains subject to Phase 2 requirements and verification gates |
| Project audit and handover documents | Project evidence | Preserve and reconcile |
| Session handover | Historical context | Retain as history |
| Legacy recovery README | Recovery documentation | Retain if relevant |
| docs/plans/* | Plans and investigations | Mark current, completed, superseded or open after review |

The binary baseline PDF is listed but its internal content has not been fully inspected.

## E.1 Authority rule

The NOON master architecture becomes repository-wide authority only after approval and publication.

Older documents remain historical or specialized references unless explicitly superseded. A specialized ADR may be authoritative within its explicitly defined subject matter and scope without becoming a repository-wide architecture authority.

ADR-001 governs its approved product and architectural decisions concerning licensing, entitlements and monetization within its stated scope. Its required formal pre-Phase-3 gate approval remains mandatory; its approval does not itself authorize implementation.

ADR-002 governs the permanent product and architectural requirement for release control and in-app updates across distributable Android releases. Its implementation remains subject to the applicable Phase 2 requirements, verification and release gates; recording the decision does not establish that the release-control service or updater has been implemented or deployed.

Neither ADR independently authorizes changes to the master architecture, overrides its general rules, or proves implementation completion. Where a specialized ADR and the master architecture appear to conflict, the conflict must be documented and resolved through an explicit decision or an approved supersession document before the conflicting direction is applied. Historical evidence must not be silently deleted.

---

# APPENDIX F — GAP REGISTER AND CLOSURE CONDITIONS

| ID | Gap | Closure condition |
|---|---|---|
| F-01 | Document Core acceptance | Contract, validation orchestration, rejection semantics and tests |
| F-02 | Command & History | Command lifecycle, undo/redo, grouping and tests |
| F-03 | Direct database access | Repository contracts and removal of feature-level direct access |
| F-04 | Asset identity | AssetId, metadata and reference tracking |
| F-05 | Backup completeness | Explicit missing-asset policy and integrity tests |
| F-06 | Restore consistency | Staging, validation, rollback and recovery tests |
| F-07 | Cache isolation | Preserve existing invariant and expand adapter tests |
| F-08 | Page identity | Stable page ID and backward-compatible conversion |
| F-09 | Question segmentation | Validate count, uniqueness, ordering and completeness |
| F-10 | Grade identity | Stable question-ID association and legacy conversion |
| F-11 | Page Flow | Layout contract, overflow policy and deterministic pagination |
| F-12 | PDF output | Independent renderer and text/vector regression tests |
| F-13 | PDF preview/import | Separate contracts and tests |
| F-14 | E3/E4/E5 integration | End-to-end insertion, editing, persistence and export tests |
| F-15 | Chemistry validation | Defined scientific rules and validation tests |
| F-16 | E1 independence | Coordinate, selection and transformation contracts |
| F-17 | E2 fidelity | Shaping, measurement and multilingual tests |
| F-18 | Editor responsibility concentration | Incremental use-case decomposition |
| F-19 | Application orchestration | Explicit application services where justified |
| F-20 | Composition Root | Dependency wiring and lifecycle tests |
| F-21 | Architecture enforcement | Automated checks for enforceable rules |
| F-22 | Documentation reconciliation | Supersession map and authority register |
| F-23 | Package audit | Usage, license, compatibility and necessity review |
| F-24 | Binary PDF review | Inspect if required for a specific decision |
| F-25 | Central design-token ownership | Defined semantic token taxonomy and ownership |
| F-26 | Theme preference contract | Explicit application-facing preference contract |
| F-27 | Theme persistence and recovery | Tested restoration and failure behavior |
| F-28 | Theme initialization lifecycle | Stable appearance initialization and restoration |
| F-29 | Typography and accessibility | Defined text scaling, contrast and component behavior |
| F-30 | Responsive breakpoint policy | Explicit viewport classification and tested policies |
| F-31 | Adaptive navigation | Defined navigation adaptation and state preservation |
| F-32 | Responsive dialogs | Shared dialog constraints and behavior verified |
| F-33 | Editor viewport separation | Verified separation between viewport and document geometry |
| F-34 | Cross-feature presentation integration | Shared foundations consumed consistently by the four features |
| F-35 | Presentation regression coverage | Theme and responsive tests cover required invariants |

## F.1 Evidence labels

- Verified: direct code or reproducible test evidence.
- Partially verified: some behavior established.
- Not established: reviewed evidence does not demonstrate the capability.
- Not inspected: no content-level conclusion.
- Blocked: a specific dependency prevents closure.
- Closed: acceptance conditions and evidence recorded.

Do not convert a limited search result into a repository-wide absence claim.

The existence of F-25 through F-35 does not mean that all underlying mechanisms are absent. It means that the complete shared foundation has not yet been established and verified.

Gap closure requires recorded evidence. A design decision, planned implementation or successful build alone does not close an implementation gap.

---

# APPENDIX G — ARCHITECTURAL DECISION AND EXCEPTION REGISTER

## G.1 Proposed architectural decisions recorded in this document

| ID | Decision | Status |
|---|---|---|
| ADR-NOON-001 | Feature-oriented Layered Modular Monolith | Proposed governing decision — pending final approval |
| ADR-NOON-002 | Four logical layers | Proposed governing decision — pending final approval |
| ADR-NOON-003 | Composition Root outside the layers | Proposed governing decision — pending final approval |
| ADR-NOON-004 | Four functional features | Proposed governing decision — pending final approval |
| ADR-NOON-005 | Seven specialized engines | Proposed governing decision — pending final approval |
| ADR-NOON-006 | Five cross-layer systems | Proposed governing decision — pending final approval |
| ADR-NOON-007 | Inward dependency direction | Proposed governing decision — pending final approval |
| ADR-NOON-008 | Engine-owned domain rules; Document Core acceptance | Proposed governing decision — pending final approval |
| ADR-NOON-009 | Shared systems are not an extra layer | Proposed governing decision — pending final approval |
| ADR-NOON-010 | Preserve and evolve existing foundations | Proposed strategy — pending final approval |
| ADR-NOON-011 | Dependency Injection as a governing principle; evaluate Flutter-recommended Provider package as the default DI candidate, subject to toolchain, scope and lifecycle validation; optional ViewModel exposure remains separate | Proposed conditional strategy — pending final approval |
| ADR-NOON-012 | Cache clearing preserves permanent data | Existing verified invariant — limited to the cited baseline test evidence |
| ADR-NOON-013 | Central Design & Theme System is a shared responsibility within Presentation | Proposed governing decision — pending final approval |
| ADR-NOON-014 | Responsive & Adaptive Layout Framework is a shared responsibility within Presentation | Proposed governing decision — pending final approval |
| ADR-NOON-015 | Application UI appearance is separate from document appearance and PDF semantics | Proposed governing invariant — pending final approval |
| ADR-NOON-016 | Viewport adaptation is separate from document geometry and Page Flow | Proposed governing invariant — pending final approval |
| ADR-NOON-017 | Existing theme and responsive mechanisms are evolved incrementally | Proposed transition strategy — pending final approval |

These identifiers are proposed decision-record identifiers used to track the subjects listed in this master document. They are not evidence that standalone ADR files exist, have been approved, or have been published.

The scope-limited approval and issuance of V4.9.2 does not change the statuses of the entries above: they remain proposals or existing verified invariants as individually labeled, pending the applicable approval and evidence. Approval of the two V4.9.2 clarifications is not final approval of this master document. Each standalone ADR still requires its own actual record and applicable review. Architectural approval, ADR publication, implementation, repository enforcement and implementation acceptance are separate milestones.

## G.2 Open design decisions and unresolved implementation contracts

- Stable page ID schema.
- AssetId and reference tracking.
- Canonical question-grade representation.
- Document revision model.
- Command grouping semantics.
- DB/files consistency protocol.
- Persistence failure and recovery behavior after acceptance.
- Candidate-state isolation and concurrency handling.
- Page Flow overflow and continuation.
- Page Flow coordination contracts with relevant engines.
- PDF renderer and font strategy.
- PDF preview and import contracts.
- Dependency lifecycle.
- Architecture enforcement scope.
- Detailed design-token taxonomy.
- Theme preference failure and recovery.
- Theme initialization and restoration lifecycle.
- Typography and text-scaling policy.
- Accessibility contrast and component requirements.
- Breakpoint definitions and viewport classification.
- Adaptive navigation behavior.
- Responsive dialog and shared component policies.
- Orientation and foldable-device support scope.
- Editor viewport and document geometry integration.

These are detailed design and implementation items. They remain open because their detailed contracts and implementation decisions have not yet been resolved; issuing the scope-limited V4.9.2 revision does not settle them.

## G.3 Exception requirements

Each exception must include an ID, affected module, violated rule, justification, risks, containment, owner, approving authority, review condition and migration plan.

No undocumented permanent exception is permitted.

---

# APPENDIX H — FINAL REVIEW AND ACCEPTANCE RECORD

## H.1 Review scope, evidence classification and limitations

The architecture document has undergone an integrated consistency review covering its logical structure, ownership model, dependency principles, implementation strategy and governance proposals.

The review distinguishes document-level consistency from repository implementation verification.

The Flutter alignment check used the following primary documentation, checked for this revision: [Flutter architecture recommendations](https://docs.flutter.dev/app-architecture/recommendations); [Flutter app architecture guide](https://docs.flutter.dev/app-architecture/guide); [Flutter UI layer case study](https://docs.flutter.dev/app-architecture/case-study/ui-layer); [Flutter data layer case study](https://docs.flutter.dev/app-architecture/case-study/data-layer); [Flutter navigation and routing](https://docs.flutter.dev/ui/navigation); [PopScope API](https://api.flutter.dev/flutter/widgets/PopScope-class.html); [Flutter Page.canPop API](https://api.flutter.dev/flutter/widgets/Page/canPop.html); [go_router GoRoute API](https://pub.dev/documentation/go_router/latest/go_router/GoRoute-class.html); [go_router GoRouter API](https://pub.dev/documentation/go_router/latest/go_router/GoRouter-class.html); and [Provider package documentation](https://pub.dev/packages/provider). Package APIs must still be checked against the version pinned by the repository before implementation. The recommendations page explicitly classifies guidance as Strongly recommend, Recommend or Conditional; its current hierarchy was preserved in this revision. The current [go_router package page](https://pub.dev/packages/go_router) describes version 18.2.1 as feature-complete, with bug-fix/stability focus and no current plan for new feature development; the [version history](https://pub.dev/packages/go_router/versions) lists Dart SDK 3.12 as the minimum for 18.2.1. These are time- and version-specific public package facts checked on 2026-12-22, not evidence of NOON's installed dependency versions.

The V4.9.1 third amendment adds §2.5 on Repository contract ownership, with the existing Shared Presentation Foundations subsections renumbered to §§2.6–2.8. V4.9.2 adds Cross-Layer Result and Error Contracts after the four layer definitions in §2.2, adds the corresponding cross-reference in §2.4, and adds Backup and Restore Ownership Boundaries under §5.3 Persistence. These two additions are approved within the V4.9.2 revision scope. They preserve the existing simple-read exception and all shared-system authorities; they do not change the four-layer model, feature/engine/system counts, dependency direction or repository baseline, do not settle detailed technical protocols, do not claim source-level conformance, and do not authorize implementation, deployment, Phase 3 work or GitHub publication. The V4.8.5 editorial refinement changes only the Provider sentence in §2.3 from “Flutter's architecture recommendations recommend” to “Flutter's architecture guidance recommends”; no technical meaning or decision changes. The V4.8 review retains the prior V4.4–V4.7 consistency work on presentation separation, dependency injection, repository/service responsibility boundaries, navigation selection, command terminology, state ownership, proportional use-case boundaries, immutable cross-layer state and testing practices. This revision adds three bounded clarifications: (1) the four logical layers are a NOON-specific architecture choice, not a Flutter-prescribed structure; (2) Flutter recommendation strengths are distinguished as Strongly recommend, Recommend and Conditional; and (3) go_router is currently described by its publisher as feature-complete, with bug-fix/stability focus and no current plan for new feature development. That status is neither abandonment nor a standalone reason to reject the package. Version 18.2.1 lists Dart SDK 3.12 as its minimum, but this does not establish NOON compatibility because the repository's pinned Flutter/Dart versions and dependency lock were not inspected in this document-only revision. Existing View/ViewModel, abstract Repository contract, Provider-as-DI-candidate, Navigator flexibility, named-route caution and PopScope/Router guard clarifications remain unchanged. This is a document-level alignment update; it does not certify package compatibility, inspect every repository call site or authorize adoption, migration or implementation. V4.8.6 adds one bounded technical clarification: `Page.canPop` may be set on Page objects returned by Router/routing-package `pageBuilder` as well as Pages supplied directly through `Navigator.pages`; it blocks popping the associated Route but does not replace route-exit or navigation guards supplied by the routing package. This correction is reflected in §18.4, §23.1 and H.2. No other content is intentionally changed.

| Review area | Document-level result | Limitation |
|---|---|---|
| Architectural consistency | V4.9.2 revision approved and issued within its stated scope; approval of the entire master architecture remains pending | Does not prove implementation conformance |
| Code accuracy | Selective evidence alignment only | Not an exhaustive audit of all files, call sites, generated code or runtime paths |
| Execution completeness | NOT ASSESSED — implementation has not been authorized or evaluated in this review | No implementation or operational-readiness conclusion is made |

The existing theme and responsive mechanisms are acknowledged as partial foundations. Their existence does not establish that the target shared foundations have been fully implemented.

The repository tree inventory is complete for the specified baseline commit. The source inspection is selective, not a full audit of every file and call path.

These review statements do not certify:

- Complete source-code conformance.
- Exhaustive file-level verification.
- Successful migration.
- Complete engine or system implementation.
- Operational readiness.
- Successful device validation.
- Completion of all automated or manual acceptance tests.

Repository implementation status must be established independently through evidence-based audits and verification activities.

## H.2 Publication gate

Before publication:

1. Verify final formatting and internal references.
2. Verify appendix numbering.
3. Confirm no conflict between main sections and appendices.
4. Confirm all open decisions remain explicitly open.
5. Confirm no implementation claim is stated as completed without evidence.
6. Obtain explicit approval for publication.
7. Verify that Shared Presentation Foundations are integrated consistently into Sections 2, 3, 6, 10, 17, 18, 21 and 23.
8. Verify that Appendices B, C, F and G reflect the same ownership decisions.
9. Verify that no wording classifies either foundation as an additional layer, engine or shared document system.
10. Verify that the existing theme and responsive implementation is described accurately as a partial foundation rather than a completed system.
11. Verify that document geometry, template appearance and PDF semantics remain protected from application theme and viewport changes.
12. Verify that command execution, acceptance, history commitment and persistence are described as distinct stages.
13. Verify that Page Flow coordination does not transfer engine ownership.
14. Verify that E6 and Persistence ownership remain separate.
15. Verify that ADR identifiers are not presented as proof of standalone ADR publication.
16. Verify that each meaningful UI feature follows the default View/ViewModel pair recommended by Flutter; a View is a coherent collection of Widgets, not an individual Widget. Verify that any exception omitting a ViewModel is narrowly limited to a genuinely trivial view with no independent presentation logic, async work, coordination or meaningful state, and that the reason is documented. Do not create a ViewModel per small presentational widget or move domain rules into Presentation.
17. Verify that Dependency Injection remains a Composition Root concern; Provider is evaluated as Flutter's recommended DI package subject to pinned-toolchain compatibility, explicit scopes and lifecycle/disposal tests, without treating it as mandatory global state management or a requirement for every screen.
18. Verify that every Repository exposes an inward-defined abstract contract implemented by Infrastructure, consistent with Flutter's strong recommendation for abstract repository classes; do not mechanically require abstract interfaces for every non-Repository class. Verify that Repository, Application Service, Domain Service and Infrastructure Adapter responsibilities are not conflated.
19. Verify that go_router is evaluated as Flutter's recommended routing approach for most applications, including exact-version package health and toolchain compatibility. Record its current feature-complete status (bug-fix/stability focus; no current plan for new feature development) without treating this as abandonment or an automatic rejection. Treat the Dart 3.12 minimum as specific to go_router 18.2.1, and verify the actual pinned NOON toolchain before claiming compatibility. A documented NOON-specific assessment may retain imperative Navigator when it adequately meets actual requirements and migration complexity/risk outweighs the benefit; no mandatory migration or protected navigation change is implied.
20. Verify that ViewModel actions remain presentation requests and cannot be confused with, or bypass, NOON document commands and acceptance.
21. Verify that Flutter-style external data Services/adapters are distinguished from NOON Application Services and Domain Services.
22. Verify that unit, widget, integration and real-device tests are assigned according to their observable responsibilities, without treating CI success as proof of device behavior.
23. Verify that the state-management mechanism list is valid Markdown with one bullet per mechanism.
24. Verify that Repository-owned data, caching, retry, invalidation and shared-state ownership have explicit boundaries and that technical data Services do not become application-state owners.
25. Verify that Application use cases are used proportionately for meaningful workflows, that simple read-only Repository queries may avoid ceremonial Use Case wrappers, and that mandatory NOON Application boundaries cannot be bypassed.
26. Verify that cross-layer data and ViewModel state are immutable or read-only to consumers wherever practical, without prohibiting isolated mutable working buffers.
27. Verify that deterministic Fakes, outcome-focused assertions, Composition Root wiring/lifecycle tests and material navigation integration tests are included in the testing strategy.
28. Where Router-managed pages and imperative Navigator routes coexist, verify the relevant route-stack ordering, back handling, nested navigation and route removal/replacement behavior through integration tests.
29. Verify that named routes are not prescribed as the default general-purpose navigation approach; where imperative Navigator navigation is retained, explicit Route objects are preferred as appropriate. For imperative routes, verify that PopScope replaces deprecated WillPopScope, canPop is the pre-pop policy, and onPopInvokedWithResult reports the result of the attempt rather than acting as a veto. Verify explicitly that PopScope is not relied upon to prevent removal of Router-managed page-backed routes; those routes use the selected Router/routing-package guard APIs, with Page.canPop understood as a page-level pop policy that may be set on Page objects supplied through Navigator.pages or Router/routing-package pageBuilder, but not as a replacement for package-specific route-exit/navigation guards.

## H.3 Final status

**Integrated Review V4.9.2 — Approved Revision (scope-limited); other governing decisions retain their stated approval status**

V4.9.2 incorporates two approved clarifications: Cross-Layer Result and Error Contracts in §2.2, with a cross-reference in §2.4; and Backup and Restore Ownership Boundaries under §5.3 Persistence. Approval and issuance apply only to this revision scope. The other governing decisions retain their stated approval status, and the entire master architecture remains pending final approval. No implementation conformance or operational readiness is asserted.

The existing architecture model remains unchanged:

- Four logical layers.
- Four functional features.
- Seven specialized engines.
- Five shared systems.
- Composition Root outside the four layers.

The two shared Presentation Foundations do not increase these counts.

The architecture document remains subject to explicit final user approval before it can become repository-wide authority or be published.

The repository tree inventory is complete for the specified baseline. The source inspection is selective, not a full audit of every file and call path.

No GitHub file has been created or modified by this document. No branch, merge, protection rule, CI setting or release has been changed.

**Governing principle:** Preserve proven foundations, establish explicit ownership, evolve incrementally, and rebuild only when evidence justifies it.