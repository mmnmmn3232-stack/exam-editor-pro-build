# NOON MASTER ARCHITECTURE V5

## Repository Architecture, Ownership & Implementation Governance

**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`   **Baseline commit:** `217a9cb4169d6d64522e8ecfdbcd16417408a039`   **Architecture:** Feature-oriented Layered Modular Monolith   **Document status:** V5 — Independent Integrated Revision (documentation-only); inherited and added decisions retain their respective approval status.   **Revision scope:** V4.9.2 retained as the baseline, with amendments four and five and all three axes of amendment six integrated into their corresponding architectural ownership sections.   **Authority:** Intended repository-wide governing architecture, subject to the approval and implementation boundaries stated in this document.

**Revision note:** V5 preserves the complete substantive V4.9.2 baseline and integrates the approved/additional architectural policy texts into their corresponding sections. Amendment 3 (retained from V4.9.1) occupies §§2.5.1–2.5.7 on Repository contract ownership; amendment 4 is placed in §2.5.8 on Data Access Contracts; amendment 5 under E2 Text Engine (§4.2); amendment 6 axis 1 under persistence and versioned migration (§12); axis 2 under Document Core integrity and persistence recovery (§§5.1 and 12); and axis 3 under restore, revision and concurrency policy (§12), with explicit ownership cross-references in Document Core, Command & History, Persistence and the document-change flow (§§5.1–5.3 and 7). The original V4.9.2 file and source policy file remain unchanged. This documentation revision does not authorize implementation, migration, tests, builds, deployment or release.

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

For this V5 review document, statements must be read using the following evidence and decision labels:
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

The third amendment (incorporated in §§2.5.1–2.5.7 from V4.9.1) does not authorize code changes, repository restructuring, dependency adoption, schema changes, migrations, branch operations, CI changes, builds, releases or Phase 3 work. Such work requires its own explicit authorization and evidence-based acceptance. Existing implementation observations and open technical contracts remain governed by their respective audit records.

### 2.5.8 Additional Architectural Boundary Requirement — Data Access Contracts

Data access must use the appropriate inward-defined contracts. Application workflows and protected operations must use their required Application-facing contracts. A ViewModel may invoke a read-only Repository contract directly only for a simple query that satisfies the narrow exception defined in §2.2 and the ownership and consumption controls in §2.5.4. Feature code must never access Infrastructure implementations or database details directly.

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

- Home behavior works through application-facing contracts, except for simple read-only Repository queries explicitly permitted under §§2.2 and 2.5.4.
- It does not access the database or Infrastructure implementations directly.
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

- Data operations pass through application contracts, except for simple read-only Repository queries explicitly permitted under §§2.2 and 2.5.4.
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

### Additional Architectural Boundary Requirement — E2 Text Measurement Implementation Boundary

E2 retains architectural ownership of text shaping policy, text measurement semantics, layout constraints, and the meaning of the resulting text-layout data.

E2's canonical text models, domain rules, and inward-facing contracts must remain independent of Flutter-specific types and APIs.

Flutter-dependent text measurement mechanisms, including TextPainter, may be used as replaceable technical implementations behind an E2-owned text-layout contract. Their concrete adapters must reside outside the Domain layer, with Infrastructure providing the technical implementation and the Composition Root responsible for dependency construction and wiring.

No Flutter-specific types, objects, or lifecycle requirements may leak into E2's canonical text model or inward-facing contracts. The adapter must translate framework-specific inputs and outputs into the technology-neutral types and declared measurement units required by E2, and must manage the lifecycle and disposal of framework-owned resources internally.

The use of Flutter's text-layout implementation does not transfer text-domain ownership to Infrastructure, nor does it establish PDF shaping or output fidelity. PDF & Print must continue to consume the canonical text semantics through its own output implementation and remain subject to the approved Flutter/PDF comparison requirements.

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

Document Core also retains ownership of document-level identity and canonical graph integrity when compatibility, migration, corruption handling or restore produces a candidate. It remains the sole authority for accepting or rejecting the complete reconstructed candidate. The detailed corruption-integrity and recovery policy is specified in §12 and does not transfer technical migration or storage ownership to Document Core.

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

Command & History coordinates the logical restore workflow, operation identity, ordering, and the consistency of accepted history/publication outcomes. It does not own the technical backup container, durable revision assignment, or final document acceptance. Restore revision-conflict and concurrency obligations are specified in §12.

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
- **E6 — Assets Engine:** Owns asset identity, AssetId, asset-specific manifest entries, asset-domain metadata and references, semantic asset-byte integrity and content-equivalence rules, asset lifecycle, and the semantic definition and validation of the asset manifest. E6 does not own the physical packaging, extraction, or durable storage mechanisms for asset files.

- **Other Responsible Engines:** Each engine responsible for a domain-specific payload retains ownership of validating that payload's semantic integrity and validity within its domain. Technical extraction or retrieval by Persistence does not replace this validation.

- **Document Core:** Owns the final document-level integrity evaluation and the sole authority to accept or reject a reconstructed candidate document. Successful extraction, retrieval, or domain-specific validation does not, by itself, constitute final document acceptance or make the reconstructed candidate canonical.

Each responsible owner must preserve its authority throughout the workflow. No component may assume another owner's acceptance, validation, or completion responsibility merely because it coordinates or technically executes part of the operation.

This ownership definition establishes responsibility boundaries only. It does not prescribe a frozen call graph, transaction protocol, or detailed execution sequence. Those implementation details remain subject to the applicable technical design and verification requirements.

Persistence owns the authoritative durable revision and commit boundary, database/schema migration mechanisms, backup container and physical recovery mechanisms. It must enforce the revision and baseline conditions specified in §12, while Document Core retains final candidate acceptance and each engine retains its domain semantics.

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

Restore and recovery workflows must follow the ownership and ordering requirements in §12. Presentation and Application may initiate and orchestrate these workflows but must not bypass the Command & History lifecycle, Document Core admission, or Persistence's authoritative revision/commit boundary.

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

## 12.1 Legacy Document Compatibility and Versioned Migration

Legacy document compatibility and migration must preserve the meaning, identity, and integrity of existing user data. Compatibility must not rely on silent reinterpretation, unverified defaults, or destructive conversion.

### Version-domain separation

Each version identifier must belong to one explicitly defined version domain and have a clearly assigned authority and compatibility meaning. These domains may include:

- Database schema version.
- Canonical document schema version.
- Engine-owned or typed-payload schema version.
- Backup or import container format version.
- Canonicalization or serialization-contract version, where applicable.

A version identifier from one domain must not be treated as the version identifier of another domain. A database migration does not, by itself, constitute a document-schema migration, and a document-schema migration does not, by itself, constitute a database migration.

### Supported legacy versions and compatibility

The supported historical document versions and their compatibility requirements must be explicitly identified using verified source evidence and representative historical data.

No historical version may be declared supported, and no migration path may be approved for it, until authentic, provenance-backed historical samples for each applicable source form have been inventoried, and the responsible domain and payload owners have provided the applicable compatibility declarations.

For each supported legacy version, the applicable compatibility or migration path must be defined before that version is treated as safely convertible to the canonical document representation.

The absence of a known migration path must not be interpreted as permission to load, rewrite, or normalize the document using current-schema assumptions.

Compatibility handling must distinguish, as applicable, between:

- A supported document that can be read without migration.
- A supported document that requires an explicit versioned migration.
- A document containing unsupported or unrecognized data requiring a defined compatibility decision.
- An unsupported historical version for which safe conversion has not been established.
- An unknown future version that must not be interpreted as an older supported version.

### Migration ownership and semantic preservation

Persistence owns the technical detection and execution of database-schema migrations and the technical handling of the outer backup-container format, including its version detection and version-specific technical processing, within its established ownership. It must not determine document-schema compatibility or interpret or migrate engine-owned payload semantics.

Document Core owns the document-envelope compatibility boundary, including the definition of document-schema compatibility requirements and the governance of document-level migration rules and adapter responsibilities. The exact historical document-version support boundary must be explicitly approved by the project owner, based on verified historical evidence and the applicable compatibility declarations from the responsible domain and payload owners. Document Core retains sole authority over final document-level integrity evaluation and acceptance of the resulting candidate document state. This responsibility does not prescribe a physical document representation or a specific migration mechanism.

Each responsible engine retains ownership of the semantic interpretation, compatibility declarations, and migration rules for its own domain data and payloads. Where an engine-owned payload requires migration, that engine owns the corresponding semantic adapter and conversion rules. Persistence must not independently invent or redefine engine-owned semantics when transforming legacy data.

Successful decoding, technical extraction, or migration does not, by itself, constitute document acceptance.

Application-level workflows must use the required application contracts and preserve these ownership boundaries. No migration mechanism may create a competing document-acceptance authority.

### Non-destructive migration and source preservation

A migration must preserve the original source data until the resulting representation has passed the applicable validation and acceptance requirements and the required recovery safeguards are established.

Legacy values, identities, relationships, and domain meaning must not be discarded, reassigned, or silently normalized merely to fit a newer representation.

Where a legacy representation is ambiguous, incomplete, or cannot be mapped without changing its meaning, the ambiguity must be surfaced for an explicit compatibility decision. The system must not fabricate a canonical value or silently select an interpretation.

Unknown fields, unsupported payload types, and unrecognized version information must follow an explicitly defined compatibility policy. Their preservation, quarantine, rejection, or other handling must not be inferred from permissive deserialization behavior.

### Migration correctness and repeatability

Every approved migration path must be versioned and traceable, identify its source and target versions, and make its outcome verifiable.

Repeated opening, saving, or execution of an already completed migration must not duplicate data, shift positional associations, alter stable identities, or produce unintended semantic changes.

Migration must occur only when an actual schema or data-compatibility change requires it. Merely opening a legacy document must not trigger an unnecessary or destructive rewrite.

The previous valid source representation must remain recoverable until the migration outcome has satisfied the applicable integrity, acceptance, and recovery requirements.

### Verification requirements

Compatibility and migration acceptance must be demonstrated using representative fixtures from each supported historical version and the relevant domain-specific legacy representations.

Verification must cover, as applicable:

- Reading and reopening supported legacy documents.
- Preservation of document, page, question, and asset identities and relationships.
- Preservation of legacy values and domain meaning.
- Correct conversion into the approved canonical representation.
- Repeated migration and open/save idempotency.
- Explicit handling of ambiguous, malformed, unsupported, and unknown-version data.
- Preservation of the original source when conversion or validation fails.
- Document Core acceptance of the resulting candidate before it becomes canonical.

The existence of a migration rule or adapter does not establish implementation compliance. Compliance requires source-level evidence and executed verification against the applicable compatibility and integrity requirements.

## 12.2 Corrupted Document Integrity and Recovery Policy

### 1. Purpose and Scope

Document corruption and recovery must be handled in a manner that protects the original source, preserves recoverable user data, and prevents incomplete, inconsistent, or unverified content from becoming an accepted canonical document.

Recovery must not rely on guessed values, fabricated relationships, silent data omission, or unverified reconstruction. All recovered document candidates remain subject to the same applicable integrity and acceptance requirements that govern other document states.

### 2. Distinguishing Partial and Complete Corruption

Corruption must be classified according to its actual effect on the document's structure, data, relationships, and ability to undergo reliable validation.

- Partial corruption: Damage confined to identifiable portions of the document, where unaffected portions may remain independently readable or recoverable. Partial corruption may still prevent acceptance of the original document as a whole.
- Complete corruption: Damage that compromises the document's essential structure, identity, or relationships to the extent that its overall integrity cannot be reliably established, even if individual data components remain recoverable.

The classification must be evidence-based. The fact that some content remains readable does not establish that the document is sufficiently intact to be accepted.

Complete corruption of the original document does not, by itself, establish that every individual data component is unrecoverable. Recoverable components may still be extracted or reconstructed where their integrity and meaning can be independently established, but they remain subject to the applicable candidate acceptance requirements.

Partial corruption must not automatically result in rejection of every recoverable piece of data, nor may it justify accepting the document while unresolved inconsistencies remain.

### 3. Missing Data and Contradictory Data

Integrity evaluation must distinguish between missing data and contradictory data.

- Missing data means that an expected value, component, payload, or relationship is absent or cannot be retrieved. Its absence must not be silently interpreted as a valid default or as evidence that the data was intentionally omitted.
- Contradictory data means that available values, identities, references, relationships, or structural declarations conflict with one another or violate applicable domain invariants.

The determination that data is missing must be based on the applicable versioned schema and the responsible owner's declared applicability and required-data rules. The absence of an optional or non-applicable field must not, by itself, be classified as corruption.

Missing data may be recoverable where its correct value or representation can be established from an authoritative, verifiable source under an explicit owner-defined rule.

Contradictory data must not be resolved by silently choosing one value, overwriting another, or inventing a reconciliation. Resolution requires an explicit rule owned by the responsible domain authority and must remain subject to document-level validation.

Where the available evidence cannot establish a reliable interpretation, the affected data must remain unresolved and must not be treated as valid.

### 4. Safe Repair Without Guesswork

Repair is permissible only when the correction is deterministic, evidence-based, and supported by an explicit rule from the owner responsible for the affected data.

A repair must not:

- Invent missing values, identities, or relationships.
- Repurpose an existing identity for a different entity. Any authorized identity remapping required when materializing a new standalone recovered document must follow the applicable owner-defined identity and reference-mapping rules while preserving source provenance.
- Silently discard contradictory values or unresolved content.
- Infer domain meaning from incomplete or ambiguous information without an authoritative rule.
- Conceal the fact that the source was damaged or that a repair was applied.

The responsible engine or system must retain ownership of the semantic rules used to repair its data. Persistence may perform technical recovery operations within its ownership but must not independently redefine or repair engine-owned semantics.

If safe repair cannot be established, the affected data must remain unresolved and the recovery process must report that limitation.

### 5. Partial Document Recovery and Its Boundaries

Partial recovery may be attempted when identifiable portions of the original document can be retrieved or reconstructed without compromising their established meaning, identities, or relationships.

A partially recovered result must be treated as a separate candidate derived from the damaged source, not as an automatically accepted replacement for the original document.

The recovery process must:

- Identify the content successfully recovered and the content that remains missing, damaged, or unresolved.
- Preserve the identities and relationships of recovered entities wherever their validity can be established.
- Avoid fabricating replacement content or silently omitting unresolved relationships.
- Retain sufficient provenance to distinguish the original source from the recovered candidate and identify the recovery operation.
- Subject the resulting candidate to the applicable engine validations and Document Core's final document-level integrity and acceptance evaluation.

Partial recovery does not authorize acceptance of an internally inconsistent candidate. If the recovered result cannot satisfy the applicable document integrity and acceptance requirements, it must remain unaccepted.

Where a recovered subset is proposed as a new standalone document, it must be evaluated as a distinct candidate under the same applicable acceptance authority. Its derivation from a damaged source does not grant it automatic validity.

Where a recovered subset is materialized as a new standalone document, it must follow the applicable new-document identity and reference-mapping rules. Document Core retains ownership of the new document's document and page identities and canonical graph integrity. Each responsible engine retains ownership of its domain-specific identities and semantic reference mapping, including E6 asset identities and E7 question identities.

Its provenance must identify the damaged source and recovery operation without creating identity conflicts or implying that the new document is the original accepted document.

### 6. Conditions Requiring Rejection

A document candidate must be rejected when its integrity cannot be established under the applicable requirements.

Rejection is required, as applicable, when:

- Essential document structure is missing or irrecoverably damaged.
- Internal identities or relationships remain contradictory or invalid.
- Required domain validations cannot be completed or produce unresolved mandatory failures.
- Reconstruction would require guessing, fabricating values, or silently changing document meaning.
- The candidate remains incomplete in an integrity-critical aspect, or internally inconsistent under the applicable document and domain integrity requirements.
- Its integrity cannot be reliably established from the available source evidence.

Document Core retains sole authority to accept or reject the resulting candidate. Neither successful technical recovery nor the recovery of a readable subset overrides this authority.

Rejection of a candidate must not be misrepresented as proof that every part of the original source is unrecoverable. Recoverable data and the original source must remain protected wherever technically possible.

### 7. Original Source Preservation and Failure Records

The original damaged source must be preserved throughout diagnosis and recovery to the extent technically possible.

Recovery attempts must not overwrite, delete, or irreversibly modify the original source before the resulting candidate has passed the applicable validation and acceptance requirements and the required recovery safeguards have been established.

The recovery process must retain sufficient records to identify, as applicable:

- The original source and its available identity or revision information.
- The detected integrity failures and their affected document components.
- The evidence supporting the corruption classification.
- The repair or recovery actions attempted and their outcomes.
- The data successfully recovered and the data that remains missing or unresolved.
- The validation results and rejection reasons.
- The identity and provenance of any resulting recovery candidate.

Failure records must not be treated as proof of successful recovery or document acceptance. Their retention and technical storage must follow the applicable Persistence ownership and recovery requirements.

If recovery fails, the original source and the available failure evidence must remain protected. The system must report the outcome without claiming that the document was repaired, restored, or accepted.

Preservation requirements during diagnosis and recovery do not establish an indefinite retention or permanent non-deletion policy. Any subsequent retention, archival, or purge decision must follow the separately approved project-level retention policy. Until that policy is established, this section does not independently authorize permanent retention or deletion.

### 8. Ownership and Acceptance Boundaries

The established architectural ownership boundaries remain in force throughout corruption detection and recovery:

- Persistence: Owns technical detection and recovery of storage-level failures, durable retrieval and storage, and protection of persisted source data and recovery records. It does not own engine-domain semantics or final document acceptance.
- E1–E7: Each engine retains ownership of validating the integrity and semantic validity of its respective domain data and payloads. Any domain-specific repair must follow rules defined by the responsible owner.
- E6 — Assets: Owns asset identity, asset-byte integrity, reference validity, and asset lifecycle integrity. Missing or corrupted assets must be detected and reported without substituting a different asset identity.
- Page Flow: Retains ownership of page distribution, continuation, overflow, and pagination. Where recovery affects page distribution or continuation relationships, Page Flow must recompute its derived pagination results using a stable, Document Core-accepted source and the relevant engine-owned inputs, and verify the applicable Page Flow-owned distribution and continuation invariants. These checks do not constitute engine-domain validation or document-level integrity acceptance. Such derived results must not be treated as canonical document changes or as evidence of document acceptance. Any explicit user action that adopts a resulting page-placement or geometry decision as a canonical document change must follow the applicable Command & History workflow, E1-owned geometry semantics, Document Core acceptance boundary, and Persistence durability requirements. Page Flow does not acquire ownership of engine-specific content semantics or document-level acceptance.
- Command & History: Preserves the applicable operation and history consistency. A failed, rejected, or unconfirmed recovery must not be recorded as a successful accepted document change.
- Application Layer: Orchestrates the applicable recovery workflow through the required contracts without acquiring technical recovery ownership or document-acceptance authority.
- Document Core: Coordinates the required validations, evaluates document-wide integrity, and retains the sole authority to accept or reject every reconstructed candidate, including candidates produced through partial recovery. It also retains ownership of document and page identities and canonical graph integrity when a recovered subset is materialized as a new standalone document.

No component may bypass or weaken these ownership and acceptance boundaries because a recovery operation has successfully completed a technical step.

### 9. Verification Requirements

Recovery and corruption-handling compliance must be demonstrated through representative scenarios covering, as applicable:

- Partial corruption and complete corruption.
- Missing data and contradictory data.
- Deterministic repair supported by authoritative evidence.
- Ambiguous data for which safe repair cannot be established.
- Partial recovery with both recoverable and unrecoverable content.
- Rejection of incomplete or internally inconsistent candidates.
- Preservation of original source data and failure records during diagnosis and recovery.
- Preservation of identities and relationships during recovery.
- Failed and interrupted recovery operations.
- Document Core acceptance and rejection of reconstructed candidates.
- Verification that no unaccepted candidate becomes canonical.
- Preservation of derived page distribution and continuation results where recovery affects Page Flow responsibilities.
- Creation of standalone recovered documents without identity conflicts or loss of source provenance.
- Compliance with the separately approved retention, archival, and purge policy once established.

Passing a technical storage-integrity check or successfully recovering readable data does not, by itself, establish document-level integrity or acceptance.

The existence of a repair or recovery mechanism does not establish implementation compliance. Compliance requires source-level evidence and executed verification against the applicable integrity, ownership, recovery, and acceptance requirements.

## 12.3 Version Conflicts and Concurrent Changes During Restore

### 1. Purpose and Scope

This section (§12.3) defines architectural requirements governing version conflicts, concurrent changes, and recovery behavior during document restoration.

Its purpose is to ensure that restoration preserves document identity, revision integrity, admission correctness, persistence guarantees, asset consistency, and Command & History coherence.

The requirements apply across the seven engines and five shared systems. They define technology-neutral behavioral contracts and architectural obligations. They do not prescribe a concrete transaction protocol, storage implementation, synchronization primitive, or execution sequence beyond explicitly established ordering and consistency requirements.

This section (§12.3) must be interpreted together with:

- **Pre-integration historical baseline:** [NOON MASTER ARCHITECTURE V4.9.2 — Independent Source Copy](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/review/restore-concurrency-policy-final-review/docs/architecture/NOON_MASTER_ARCHITECTURE_V4_9_2_INDEPENDENT_SOURCE.md) — preserved read-only as the pre-V5 baseline from which this integrated document was derived. This §12.3 integrates the Axis 3 restore-concurrency policy into V5 without altering the scope-limited approval status of V4.9.2.

- **Primary Phase 2 functional-audit reference:** [PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/phase-2-engine-map/docs/architecture/PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md) — the controlling consolidated register for the seven engines and five shared systems, including their audited responsibilities, maturity, dependencies, evidence boundaries, and owner decisions. Use it as the primary reference when assessing engine/system scope, ownership, audit status, and open obligations. *(Note: a copy of this register also exists on `review/restore-concurrency-policy-final-review`; confirm which branch revision controls before closing an audit item.)*

- The applicable Document Admission Contract (DAC).

- The applicable Document Identity and Relationship contract (DIR).

- The applicable Command & History policies, including CH-POL-10 and CH-POL-12.

Where a requirement remains open or deferred in the governing architecture or audit register, this section (§12.3) must not be interpreted as independently approving or finalizing it.

Where this section (§12.3) restates a requirement established by a more specific or later governing decision, that decision remains authoritative. Nothing in this section (§12.3) may weaken an established requirement merely because an earlier baseline document uses broader or less specific wording.

Where this section (§12.3) identifies a required behavioral outcome but the governing contracts have not yet established the mechanism or precise ownership boundary needed to achieve it, that mechanism or boundary remains an open architectural obligation. The behavioral requirement must not be treated as approval of an unreviewed implementation.

The terms accepted, durably committed, published, delivered, and acknowledged describe distinct states. They must not be used interchangeably unless an applicable governing contract explicitly defines their equivalence.

### 2. Restore Baseline and Conflict Assessment

#### 2.1 Restore Baseline

A restore operation must be evaluated against an explicitly identified target-document baseline.

The baseline must provide sufficient information to determine whether the target document has changed since the restore operation was prepared or initiated.

The baseline must be associated with the target document identity and the relevant authoritative document-state context, including:

- The target Document ID and generation.

- The accepted durable DocumentRevision, where one exists.

- Any applicable accepted in-memory candidate.

- Any outstanding operation that can affect the target document.

- Any unresolved commit outcome that may affect the authoritative state.

A durable DocumentRevision is authoritative for durable revision ordering. Its conceptual form is Persistence-owned (generationId, sequence). A revision sequence must be interpreted within its document generation. A sequence number from a previous generation must not be treated as current merely because the Document ID is unchanged.

The absence of a previous durable revision must be represented explicitly when the applicable operation is creating a new document or performing an approved recreation flow. The system must not invent a previous DocumentRevision to represent that absence.

A DocumentRevision has the conceptual form (generationId, sequence). Persistence assigns a fresh collision-resistant generationId when a document identity is first created. The initial sequence is 1, and each subsequent successful replacement of that document advances the sequence by exactly one. Creation must atomically verify that the target identity is absent and establish the new record and its initial generation/revision. Deletion followed by recreation must establish a fresh generation starting at sequence 1; a prior `generationId` or `(generationId, sequence)` pair must never be reused. (Guaranteeing `generationId` non-reuse after hard deletion relies on collision-resistant ID generation or a separately defined registry/tombstone mechanism; that technical contract remains open.) Persistence alone owns generation and sequence assignment.

Checking the durable revision alone must not be treated as sufficient when another accepted candidate or an unresolved operation can affect the same target document.

A restore operation must not silently overwrite changes that occurred after its baseline was established, bypass a newer accepted candidate, or proceed on the assumption that an outstanding commit has failed when its outcome remains indeterminate.

The precise representation and lifecycle of the baseline, including whether it is session-bound or operation-bound, remain subject to the applicable approved consistency contract.

#### 2.2 Conflict Detection

Before applying a restore operation, the system must assess whether the target document's current state remains compatible with the baseline on which the restore was prepared.

The assessment must account for relevant durable revisions, accepted candidates, and outstanding operations affecting the same target document.

An authoritative expected-base-revision mismatch must invalidate the baseline and produce a revision conflict. The system must not treat such a mismatch as a warning that can be ignored or as permission to continue using the old candidate.

For a creation operation with no previous durable revision, the applicable contract must verify the continued absence of the target record at the authoritative persistence boundary. A concurrent creation or recreation that invalidates this condition must prevent the stale creation candidate from committing.

If the target has changed in another way that invalidates the baseline, the restore must not proceed as though the original baseline were still valid.

A detected revision conflict must require a new baseline assessment and a newly prepared candidate. The previous candidate must not be silently rebased or treated as though it had been admitted against the new state.

Where another operation has an indeterminate commit outcome, the system must reconcile that operation before making a conflicting restore decision that depends on whether the earlier operation committed.

A conflict assessment performed before the authoritative commit boundary does not, by itself, guarantee that the baseline remains valid at commit time. The applicable Persistence contract must protect the authoritative comparison and state transition against intervening changes.

#### 2.3 Session Context and Baseline Validity

The relationship between a restore baseline and the lifetime of an editing session requires an explicit approved consistency rule.

A session-bound baseline may be adopted as a design rule if the architecture formally establishes that closing a session terminates the baseline's validity and that reopening a document establishes a new baseline context.

Until that rule is explicitly approved and incorporated into the governing contract, session termination must not be treated as an independently established architectural requirement.

Regardless of session boundaries, the system must verify that the baseline remains valid against authoritative target-document state and all applicable accepted or unresolved changes before committing a restore.

A new editing session must not, by itself, make a stale candidate, receipt, or baseline valid again.

#### 2.4 Accepted but Not Yet Durably Committed Candidates

A candidate accepted by Document Core but not yet durably committed remains distinct from a durably persisted document revision.

Nevertheless, it must not be ignored when assessing a concurrent restore against the same target document.

The operation-coordination contract must ensure that a restore cannot silently bypass, overwrite, or incorrectly treat such an accepted candidate as though it did not exist.

The system must determine whether the accepted candidate or its outstanding operation affects the restore baseline. If it does, the restore must be coordinated against that state rather than relying solely on the last durable DocumentRevision.

The required behavior must prevent conflicting operations from committing in an order that invalidates an already accepted candidate or allows a stale restore to overwrite a newer accepted state.

An accepted in-memory candidate must not be represented as a new durable DocumentRevision unless the applicable persistence contract has actually committed it.

This requirement does not prescribe a particular locking, queueing, cancellation, or synchronization mechanism.

### 3. Document Identity and Restore Semantics

#### 3.1 Restore into the Same Document

Restoring an earlier historical state into the same document must preserve the identity of the target document.

The restored content represents a new durable state of that same document. It is a successful replacement within the existing document generation and must therefore advance the document's durable revision sequence by exactly one rather than moving the sequence backward, restoring a historical DocumentRevision, or reusing a historical revision number.

The restore must not erase the historical record of intervening durable revisions.

A same-record restore must preserve the valid identities belonging to that document and its owned entities according to DIR. It must not regenerate Page, Question, Part, Content Block, or Asset identities merely because an earlier historical state is being restored.

Ownership and identity preservation must follow the applicable contracts:

- Document identity and Page identity remain under their established Core ownership.

- Question and Part semantic identities remain under their established E7 ownership.

- Asset identity, asset references, and asset lifecycle remain under E6.

- Other owned identities must remain governed by their respective authoritative contracts.

Values such as grades and marks must remain associated with their owning Question or Part entities. They must not be detached from their owners or converted into unrelated identity records merely because a historical state is restored.

If a document is deleted and subsequently recreated, the new record must be protected by a new document generation. An old receipt or operation context from the previous generation must not be accepted as valid for the recreated record.

A conflict involving an existing Document ID must never result in a silent overwrite or silent merge.

DIR-DC-001 §14, decision 5, establishes the permitted outcomes for a conflict involving an existing Document ID: the outcome must be selected explicitly as either Replace Existing or Recover as an Independent Copy. Silent overwrite, silent merge, and creation of a second record with the same Document ID are prohibited.

This section (§12.3) does not establish a universal default or automatic selection between the two outcomes. The applicable workflow must make the choice explicit before proceeding, and the selected outcome must follow the approved identity-mapping contract.

Where Replace Existing is selected, it must preserve the destination Document ID and distinguish that identity from the identities of its owned entities. Selecting replacement does not authorize replacing the destination Document ID.

#### 3.2 Independent Copy

Creating an independent copy must establish a destination document with its own Document ID and destination-owned identities.

Identities owned by the destination document's respective subsystems must be remapped according to their ownership and identity contracts.

The copy operation must preserve valid internal relationships while ensuring that destination-owned identities do not incorrectly collide with or remain bound to the source document's owned entities.

Mark allocations are values owned by their corresponding Question or Part entities; the mark value itself is not a separate identity. The approved DIR-DC-001 policy requires duplicate Question/document operations to copy mark allocations as initial assessment-design values while issuing new semantic IDs and never sharing grade-record identity. For import into an existing document, marks are preserved only when source-owner mapping is unambiguous; otherwise source values are preserved for review and must not be guessed. These approved rules govern those operation types and must not be generalized into an unresolved blanket copy/import policy.

For the specific same-Document-ID conflict outcome Recover as an Independent Copy, the grade/mark value-handling rule remains open where DIR §8 leaves it unresolved; the approved duplicate/import defaults must not be silently extended to this distinct restore-conflict path.

The approved default grade representation is an optional typed integer mark owned directly by its Question or Part; a separate Grade Record entity/ID is not introduced by default. If E7 and the project owner later select a separate Grade Record entity for a defined need, it must have its own identity and exactly one Question-or-Part owner. The mark value itself does not become an identity by virtue of allocation.

Asset identity and lifecycle are governed by E6. E6 must determine whether an asset is shared or cloned and how AssetId and asset-reference mapping are handled. Independent-copy processing must not assume that every source AssetId is necessarily remapped.

#### 3.3 Identity and Relationship Integrity

The restore or copy operation must preserve valid references and relationships.

It must not produce:

- Dangling references.

- Invalid ownership relationships.

- Duplicate destination-owned identities.

- Cross-document aliases that violate the applicable ownership contract.

- Partially reconstructed document structures.

- References to assets that cannot be resolved under the applicable E6 contract.

If required identities, relationships, or assets cannot be resolved consistently, the operation must be rejected as a whole unless an explicitly approved contract permits a different outcome.

Questions and Parts remain E7-owned semantic entities. Pages and Document identity remain Core-owned. Page placements and visual fragments must not be substituted for semantic Question or Part identity.

Every copy/import operation that creates destination-owned entities must maintain a complete and consistent identity mapping for the applicable owned entities and their references before the destination candidate is committed.

#### 3.4 Provenance

Restore and independent-copy operations must retain the applicable provenance information needed to identify the source and nature of the operation.

The provenance record for every in-scope restore, import, or duplicate operation must include:

- Source Document ID, when a source document exists.

- The Operation ID assigned to the applicable logical document operation under the identity and retry rules in subsections 4.1 and 5.1 of §12.3.

- Origin or source kind.

- Operation timestamp.

- Identity-mapping or compatibility version.

These fields are mandatory. Source Document ID is conditional only on whether a source document exists. The Operation ID remains stable across eligible retries of the same logical document operation. A newly prepared or changed candidate that requires fresh Core admission begins a new logical document operation with a new Operation ID. A higher-level user-request or batch correlation identity, where required by an applicable approved contract, remains distinct from the Operation ID and is not mandatory otherwise.

These fields must be retained as provenance information rather than treated as substitutes for authoritative document identity, revision, or admission evidence.

Provenance must remain consistent with the applicable DIR ownership and identity contracts. It is audit metadata and must not, by itself, be treated as proof that source data is authentic or valid.

#### 3.5 Stable Snapshot for PDF, Print, and Applicable Preview Output

PDF and Print generation must consume one exact, stable document snapshot.

Where the applicable output contract covers preview generation, the same snapshot-consistency requirements apply to that preview path.

The output, layout, projections, and required resources must all correspond to that same snapshot. Output generation must not combine content, layout, or resources taken from different candidates or document revisions.

For the approved export/print workflow, the selected source must be the latest Core-accepted in-memory canonical candidate, including unsaved edits. It need not have a durable Persistence revision, provided it is a stable Core-accepted snapshot and all dependent layout, projections, and required resources are bound to that exact snapshot. Output generation must not implicitly save the candidate or create a History transition. PDF preview remains subject to its separate preview contract.

The precise eligibility rule for accepted but unsaved candidates must remain consistent with the governing output and admission contracts. This section (§12.3) does not independently expand the set of candidates eligible for output.

An accepted but unsaved candidate must not be represented as a durably saved document state. Generating PDF, Print, or applicable preview output from it must not implicitly save the candidate, create a durable document revision, or publish a History transition.

An unaccepted candidate, a rejected candidate, or a candidate whose admission context has been invalidated by a revision conflict must not be treated as a valid accepted output snapshot.

A candidate accepted earlier but subsequently invalidated by a revision conflict must not remain eligible merely because an earlier admission decision existed.

The snapshot selected for output must remain stable throughout generation. A concurrent document change must not cause output generation to mix different states.

A pending or indeterminate persistence operation must not cause output generation to infer that a candidate is durably saved or definitively unsaved. Output eligibility must be determined from the applicable accepted-snapshot contract, independently of an unsupported assumption about the unresolved commit outcome. *(Open contract detail: whether export/print may run against the latest Core-accepted in-memory candidate or must wait while `COMMIT_INDETERMINATE` is unresolved—and whether export/print reads the committed state per §12.3 subsection 7.4 or the latest Core-accepted in-memory snapshot per subsection 3.5 while an originating-session History Publication barrier is active—remains to be settled before implementation.)*

### 4. Concurrent Changes and Operation Coordination

#### 4.1 Logical Operation Coordination

A user-initiated restore or other higher-level workflow may coordinate one or more logical document operations. Each logical document operation has its own Operation ID, issued by the shared change gateway when that operation begins.

The Command & History shared system coordinates the workflow lifecycle and its relationship with the relevant engines and shared systems, within the ownership boundaries established by its governing contract.

The system must distinguish:

- The higher-level user-initiated workflow or batch, where applicable.

- The Operation ID identifying each logical document operation.

- The Candidate ID identifying each immutable candidate.

- The separate identities of its Request Result Delivery and History Publication obligations.

- Any higher-level request or batch correlation identity required by an applicable approved contract.

A retry of the same logical document operation under valid retry conditions retains its Operation ID and Candidate ID.

A revision-conflict recovery, or another change that requires a newly prepared candidate and fresh Core admission, begins a new logical document operation and must receive a new Operation ID and Candidate ID.

For a multi-document restore batch, each constituent document operation must retain its own independent Operation ID and Candidate ID. A batch correlation identity, where required, must not replace or be confused with those identities.

This coordination does not, by itself, establish a concrete cross-store transaction mechanism or global atomicity guarantee.

#### 4.2 Candidate Immutability

Each candidate submitted for admission must represent an immutable snapshot of the proposed document state.

If the candidate changes, it must be treated as a different candidate and must undergo the applicable admission process.

A candidate admitted against one baseline must not be silently reused against a different baseline.

A retry of the same immutable candidate is permitted only under the retry conditions established by the applicable admission and persistence contracts.

#### 4.3 Admission Authority and Producer Boundaries

Document Core remains the sole authoritative admission boundary for the complete candidate.

Engine-level validation and preflight checks do not replace Core admission.

A candidate must not be treated as accepted merely because individual engines or subsystems have completed their own validation.

Every production path capable of creating or committing a document state must pass through the applicable Document Core admission boundary and provide the required admission evidence to Persistence.

This includes, where applicable:

- New-document creation.

- Editor save.

- Import.

- Backup restore.

- Approved replacement operations.

- Independent-copy creation.

- Other document-producing or document-mutating paths.

No producer, adapter, import service, restore service, or raw-save path may bypass Core and commit an accepted document state directly to Persistence.

Persistence must not accept a producer's assertion that a candidate has already been accepted in place of the required Core-issued admission evidence.

The same boundary must apply to alternate, recovery, batch, and background paths. A path does not become exempt merely because it is not initiated through the ordinary editor interface.

#### 4.4 Concurrent Execution Contexts

The architecture must ensure that concurrent operations cannot bypass the authoritative baseline, admission, or persistence checks.

Any in-memory coordination mechanism must be evaluated against the execution contexts in which the relevant operations can actually run.

If operations can execute independently across isolates, processes, or other execution contexts, an in-memory guard confined to one context is not sufficient to establish global consistency.

Concurrency must also remain correct when asynchronous execution within one isolate permits other work to run between baseline assessment and durable commit.

The authoritative persistence boundary must protect the required comparison and state transition against concurrent changes, irrespective of whether the competing work originated in the same isolate or another execution context.

The concrete synchronization and concurrency-control mechanism remains an implementation decision and must not be inferred from this behavioral requirement alone.

#### 4.5 Ordering of Accepted Candidates and Durable Commit

The operation-coordination and persistence contracts must prevent an older candidate from committing after a newer accepted candidate or conflicting operation has invalidated its baseline.

The authoritative baseline comparison and durable state transition must account for relevant outstanding operations and accepted candidates, not merely the order in which individual asynchronous tasks began.

The implementation must preserve the required consistency outcome without assuming that an in-memory execution order alone establishes durable serialization.

An operation must not be considered safe to commit solely because its baseline check succeeded earlier. The applicable authoritative checks must still hold at the commit boundary.

### 5. Operation Identity, Admission Evidence, and Persistence

#### 5.1 Operation and Candidate Identity

The shared change gateway must issue an opaque Operation ID when each logical document operation begins.

Each immutable candidate must have a distinct Candidate ID.

Operation IDs and Candidate IDs must be opaque, offline-capable identifiers and must satisfy the identifier-strength requirements established by their applicable governing contracts. They must not be derived from document content fingerprints.

A retry of the same immutable candidate under a still-valid context must retain its original Operation ID and Candidate ID.

A BLOCKED operation may resume with the same candidate and identities only while the candidate remains unchanged and its admission context remains valid.

A definitive NOT_COMMITTED retry may retain the original Operation ID, Candidate ID, and unconsumed admission receipt only while all applicable retry conditions remain valid.

A revision-conflict recovery, or another change requiring a newly prepared candidate and fresh Core admission, must begin a new logical document operation and receive a new Operation ID, a new Candidate ID, and new Core admission evidence.

The previous Operation ID must not be reused with the new Candidate ID.

Persistence must reject reuse of an Operation ID with a different candidate.

A higher-level user-request or batch correlation identity is not mandatory unless required by an applicable approved contract. Where present, it must remain distinct from the Operation ID.

#### 5.2 Delivery Identities

Request Result Delivery and History Publication must use separate stable delivery identities.

Each delivery identity must be associated with its logical-operation Operation ID and delivery type, and must remain stable across retries of the same delivery obligation.

Delivery identities must be sufficiently unique for their defined delivery scope and must satisfy the applicable governing contract. An entropy requirement established for Operation IDs or Candidate IDs must not automatically be extended to delivery identities unless a governing contract explicitly establishes that requirement.

A batch correlation identity may be used where an approved contract requires it. It remains a correlation concept and must not be interpreted as a mandatory additional identity in every workflow.

The delivery identity must not be replaced merely because a delivery is retried, delayed, interrupted, or acknowledged more than once.

#### 5.3 Core Admission Receipt

A successful Core admission receipt must bind the admitted candidate to the complete relevant admission context.

The binding must include, at minimum:

- Decision identity and issuing Document Core authority.

- Operation ID.

- Candidate ID.

- Document identity and generation.

- Schema identity and version.

- Candidate revision or equivalent immutable snapshot identity.

- Canonicalization identifier/version (exam-document-c14n-v1).

- Canonical candidate fingerprint.

- Expected base DocumentRevision, where a base revision exists.

- Explicit no-base creation context, where applicable.

- Admission context.

- Validation policy and required validator-set versions.

- References to the validator attestations used.

- Decision timestamp.

- Trace or correlation metadata, where applicable, without creating a mandatory additional operation identity unless required by an applicable approved contract.

The canonicalization identifier/version and canonical candidate fingerprint must be bound together in the Core admission receipt and verified against the exact canonical bytes/content at commit. The applicable DAC establishes `exam-document-c14n-v1`, RFC 8785 canonical JSON, and SHA-256 over the exact UTF-8 canonical bytes. A canonicalization-version change is an explicit contract/version change; an existing receipt must not be reinterpreted under a different canonicalization identifier/version. Canonicalization identity/version is distinct from schema identity/version.

This section (§12.3) does not independently select or approve a different canonicalization algorithm, serialization standard, hash function, or fingerprint field set beyond the binding requirements established by DAC.

The fingerprint must cover the persisted semantic fields and references whose changes could affect validity, in accordance with that approved design.

The receipt must be opaque or otherwise protected against producer construction or alteration within the application's approved threat model.

It must not be transferable to a different candidate, document, baseline, schema, generation, or admission context.

The receipt must be consumed only as part of a confirmed successful durable commit outcome. A receipt must not be treated as consumed merely because a commit attempt was initiated or because a request was interrupted.

Where a commit is definitively NOT_COMMITTED, the receipt remains unconsumed only if the applicable retry contract permits reuse and the candidate and admission context remain valid.

For a new-document creation or an approved recreation flow where no previous durable revision exists, the receipt and commit contract must represent the absence of an expected base revision explicitly. It must not invent a previous DocumentRevision.

#### 5.4 Persistence Commit Boundary

Persistence must commit the exact candidate admitted by Document Core.

Before committing, Persistence must verify that the candidate fingerprint, document identity, generation, expected base revision or explicit no-base context, candidate/snapshot identity, and all applicable admission evidence and context still match the Core-issued receipt.

The verification must cover the complete receipt binding and its applicable context, not merely the candidate fingerprint and base revision.

For each successful durable document operation, the required durable commit must provide an all-or-nothing outcome covering:

- The accepted document state.

- The new durable DocumentRevision.

- The authoritative committed outcome for the Operation ID.

- The applicable admission-receipt consumption or recording.

- The durable asset-reference and asset-catalog state required by the accepted document.

- The durable Request Result Delivery intent associated with the successful operation.

- The durable History Publication intent associated with the successful durable document commit.

The approved Command & History policy requires both Request Result Delivery and History Publication intents for every successful durable document commit within its scope. Both intents are distinct and are created atomically with the committed document state and revision.

The durable operation outcome must distinguish a confirmed commit from a confirmed non-commit. COMMIT_INDETERMINATE is not a third durable document outcome to be written as though the transaction itself had atomically completed in an unknown state. It describes the system's inability to establish which authoritative outcome occurred and must trigger reconciliation.

For a successful durable document commit, all required records within the approved Persistence transaction boundary must be committed consistently. Subsequent delivery and acknowledgement lifecycles remain separate from the document commit.

The base-revision comparison and document-state write must be protected against concurrent changes as one atomic persistence boundary.

For creation or approved recreation where no prior durable revision exists, the applicable absence-of-record condition must be protected against concurrent creation or recreation at the authoritative persistence boundary.

The document state must not become durably committed while its required durable asset references or catalog state remain inconsistent or unresolved.

The physical asset bytes must satisfy the applicable E6 durability and resolvability requirements before the document commit is confirmed. This section (§12.3) does not imply that physical bytes in every external asset store participate in one global atomic transaction.

This requirement defines the required persistence outcome. It does not approve a particular database, transaction API, distributed transaction protocol, physical asset-storage transaction, or cross-store atomicity mechanism.

#### 5.5 Admission and Persistence Outcome Semantics

The following states must remain distinct and must preserve their applicable retry, identity, and recovery rules.

**`ACCEPTED`**

Document Core has accepted the exact candidate and issued the applicable receipt. Acceptance alone is not durable commitment.

**`BLOCKED`**

The admission decision cannot yet be completed because required validation, decision context, or operational prerequisites are unavailable or incomplete.

BLOCKED is non-final, produces no admission receipt, and must not proceed to Persistence.

The same unchanged candidate and identities may resume only while the admission context remains valid.

**`REJECTED`**

Document Core has made a definitive rejection.

The candidate must not proceed to Persistence, and the rejected attempt's identities must not be reused for a different candidate or a new attempt.

**`COMMITTED`**

Persistence has durably committed the exact admitted candidate.

Re-querying the same Operation ID must return the original committed outcome and DocumentRevision without repeating the mutation, even if later operations have changed the current document state.

**`NOT_COMMITTED`**

Persistence has authoritatively established that the relevant commit did not occur.

It remains queryable and retryable with the same identities and unconsumed receipt only while the candidate, receipt, and context remain valid under the applicable retry contract.

**`REVISION_CONFLICT`**

The expected base revision or other authoritative baseline condition is invalid.

The old candidate cannot be committed or retried as though its baseline remained valid. A new attempt and new admission are required.

**`COMMIT_INDETERMINATE`**

The system cannot yet establish whether the durable commit occurred.

This is an unresolved knowledge and reconciliation state, not proof of either commit or non-commit. Authoritative reconciliation is required before retry or definitive reporting.

A final user-facing result must not collapse these distinct states into a generic success or failure where doing so would conceal whether the document was durably committed.

The applicable contracts must define which states are authoritative operation outcomes, which are admission decisions, and which are temporary reconciliation states. They must not treat all of these terms as interchangeable values in one undifferentiated outcome field.

#### 5.6 Commit Indeterminacy and Revision Conflict

COMMIT_INDETERMINATE means that the system cannot yet determine whether the durable commit occurred.

The system must reconcile the operation using its original Operation ID and authoritative persistence evidence before retrying or reporting a definitive outcome.

A missing response, interrupted communication, or storage error must not be treated as proof of non-commit.

REVISION_CONFLICT means that the expected base revision no longer matches the authoritative target revision or that the applicable baseline has otherwise become invalid.

A revision conflict requires:

- A new baseline assessment.

- A newly prepared immutable candidate.

- A new Candidate ID.

- A new Operation ID for the new logical document operation.

- New Core admission evidence and receipt.

- A new expected base revision or explicit no-base creation context, as applicable.

The previous candidate, Operation ID, and admission receipt must not be reused as though the baseline had not changed.

A higher-level user-request or batch correlation identity may continue to associate the new logical document operation with the same user-initiated workflow only where an applicable approved contract requires it. It must not be confused with or substituted for the new Operation ID.

A revision conflict must not be treated as NOT_COMMITTED retry eligibility for the old candidate. It requires preparation and admission against the updated baseline.

Reconciliation of an indeterminate commit must not automatically create a new attempt. If reconciliation establishes COMMITTED, the original operation is complete. If it establishes NOT_COMMITTED, retry eligibility must be evaluated against the original candidate and admission context. If the baseline has become invalid, a new candidate and admission are required.

#### 5.7 Final No-Save Outcomes and Request Result Delivery

Final no-save outcomes, including Core rejection and revision conflict, must be recorded as durable Request Result Delivery obligations.

They must not create a History Publication for a document state that was not durably committed.

The system must retain sufficient authoritative outcome evidence and the corresponding stable Request Result Delivery identity to support reliable reporting, replay, and recovery of these final no-save outcomes.

A final no-save result must not be considered delivered merely because it was generated, placed in memory, or sent to a receiver.

The designated Request Result receiver must durably accept the result and its delivery identity before issuing the required acknowledgement.

The sending side must durably record the acknowledgement before treating the Request Result Delivery obligation as completed.

Repeated delivery of the same obligation must be idempotent at the receiver and must not produce duplicate user-visible or authoritative effects.

A final no-save outcome must not be reported while the commit outcome remains indeterminate.

A retryable NOT_COMMITTED result must not be converted into a final user-facing failure acknowledgement while the approved retry conditions remain available.

A NOT_COMMITTED attempt that remains retryable must preserve sufficient authoritative evidence to resume the same attempt under its original valid identities and unconsumed receipt.

The durable recording and recovery of a no-save Request Result Delivery obligation must not depend on a document commit having occurred.

The obligation must survive process interruption and must be recoverable without assuming that a document revision or History Publication exists.

The storage and reconciliation mechanism for no-save outcomes must be explicitly established by the applicable contract. This section (§12.3) requires durable recoverability but does not prescribe where the evidence must be stored or require it to be written through the document-commit transaction.

#### 5.8 Storage Failure and Outcome Classification

Storage failure, definitive non-commit, and commit indeterminacy must remain distinct concepts.

- STORAGE_FAILURE describes a storage-related failure condition. It does not, by itself, establish whether a durable commit occurred.

- NOT_COMMITTED is an authoritative outcome that may be reported only when sufficient evidence proves that the relevant commit did not occur.

- COMMIT_INDETERMINATE applies when the system cannot yet establish whether the commit occurred and reconciliation remains necessary.

A storage failure with proven non-commit may result in NOT_COMMITTED.

A storage failure without sufficient evidence to determine the commit outcome must remain COMMIT_INDETERMINATE.

No outcome classification may be inferred solely from a missing response, missing operation record, or generic storage error.

The absence of an operation record is not sufficient evidence of non-commit unless the applicable Persistence recovery and operation-status evidence establishes complete coverage for the relevant transaction and proves that the commit did not occur.

The operation-status and reconciliation contract must define how the system establishes authoritative coverage, including the treatment of interrupted writes, incomplete status records, and recovered commits. *(Blocking open dependency: queryable, authoritative `NOT_COMMITTED` outcomes cannot be satisfied until this operation-status ledger and coverage contract is finalized; see subsection 10.)*

### 6. Asset Lifecycle and Recovery

#### 6.1 Asset Preparation and Availability

Required assets must be durably staged, verified by E6, and promoted/registered into durable managed storage so they are resolvable before Core admission. Verification must cover the exact asset bytes, metadata, integrity, and required document references. The word "temporary" describes the staged asset's provisional lifecycle state; it does not mean that the staged bytes may be non-durable.

For restore, DAC-DC-001 R1-DAC-05 establishes the high-level sequence: E6 durably stages and verifies the bytes, then promotes/registers the verified resources into durable managed storage before the document commit is attempted. This pre-commit promotion/registration is distinct from post-commit finalization.

At the Persistence Commit boundary, Persistence must commit the accepted document state and its required durable document-to-asset reference/catalog state consistently. E6 retains ownership of AssetId, asset identity, reference meaning, and asset lifecycle semantics; Persistence owns the durable commit mechanism for the document and the required reference/catalog records. After confirmed Commit, E6 finalizes the same operation using its Operation ID. This post-commit finalization must not repeat the document commit. The exact physical staging/promotion, registry, and cross-store recovery mechanisms remain implementation obligations. This ordering does not imply one global transaction over external filesystem bytes or transfer E6 ownership to Persistence.

A candidate must not be accepted or committed on the assumption that a required asset will become durable or resolvable later if the applicable admission and commit contracts require it to be available at that point.

E6 must provide the applicable asset-resolution and integrity evidence for Core's admission process.

A candidate must not be accepted if it depends on missing, invalid, colliding, or unresolved required assets.

Asset verification and promotion are not substitutes for Document Core admission. E6's preparation, integrity, and reference-validation obligations must not be interpreted as independently accepting the complete document candidate.

#### 6.2 Durable Asset State at Commit

At the durable document Commit boundary, Persistence must commit the accepted document state and its required durable asset-reference and asset-catalog state consistently. E6 retains ownership of AssetId, asset identity, reference meaning, and lifecycle semantics; Persistence owns the durable commit mechanism for the document and required catalog/reference state.

The accepted document state must not become durable while its required asset references remain inconsistent or unresolved.

The physical bytes must satisfy the durability and resolvability requirements established by the approved E6 preparation and storage contract.

The persistence commit must establish the corresponding durable document-to-asset relationship and applicable catalog state within its approved transaction boundary.

E6 owns asset identity, registry semantics, reference meaning, ownership, and lifecycle rules. Persistence owns the applicable durable storage and commit mechanisms for the data under its responsibility.

Neither ownership boundary may be interpreted as transferring the other's responsibilities.

This obligation does not imply that the physical asset bytes and every external asset store participate in one global atomic transaction.

#### 6.3 Asset Identity Collisions

An existing AssetId must not be overwritten with different asset bytes or silently reassigned to a different asset identity.

Where the same AssetId and identical verified content are encountered, reuse may be idempotent only where permitted by E6's approved registry and ownership policy.

Where the same AssetId is associated with different bytes, inconsistent metadata, or an ambiguous mapping, the operation must be blocked or rejected according to the applicable E6 contract.

The system must not guess, silently replace the existing asset, or weaken the identity boundary.

Where content equivalence cannot be established reliably, the system must treat the mapping as unresolved rather than assume that the existing asset is interchangeable.

Asset collision handling must preserve all valid existing owners and references.

#### 6.4 Finalization and Compensation

E6 must finalize the relevant asset lifecycle operation in accordance with its approved contract after the system has authoritative evidence of the durable document outcome.

If the commit is definitively NOT_COMMITTED, E6 may perform the applicable compensation only after confirming that the assets are no longer required by:

- A valid retry.

- An accepted document state.

- A retained history state.

- A pending delivery obligation.

- An unresolved operation.

- Another valid owner or reference.

A NOT_COMMITTED determination alone must not trigger cleanup while the same operation remains retryable or while any applicable dependency or reference still requires the assets.

If the commit outcome is COMMIT_INDETERMINATE, the system must not perform cleanup or compensation that could destroy assets required by a commit that may already have succeeded.

If the durable document commit succeeded but E6 finalization did not complete, the document commit must not be repeated merely to retry asset finalization.

The outstanding E6 lifecycle obligation must instead remain recoverable and be reconciled using the applicable Operation ID and authoritative commit evidence.

Recovery must be capable of distinguishing an uncommitted operation from a committed operation whose asset finalization remains incomplete.

This section establishes lifecycle and recovery obligations. It does not approve a concrete promotion, compensation, rollback, or cross-store recovery protocol.

#### 6.5 Asset Integrity and Retention

Asset cleanup must not remove an asset that remains referenced by an accepted document or another valid owner.

Retention decisions must account for applicable references and obligations arising from:

- Accepted document states.

- Retained history states and any valid Undo/Redo-related references.

- Pending Request Result Delivery or History Publication obligations where they depend on the asset.

- Retryable or unresolved operations.

- Other valid owners established by E6.

Asset sharing, cloning, identity mapping, reference accounting, and lifecycle behavior must follow E6's approved ownership contract.

An asset must not be considered eligible for cleanup solely because it is absent from the latest visible document state if another valid retained state or outstanding obligation still depends on it.

### 7. Command & History Coherence

#### 7.1 History Publication and Commit Relationship

History Publication must not publish a candidate that has merely passed engine validation or Core admission but has not satisfied the authoritative document-state requirements established by the governing Command & History and Persistence contracts.

After a successful durable document commit covered by the approved Command & History policy, History Publication must use that exact committed DocumentRevision and must not precede confirmed Commit.

The approved trigger is the successful durable document Commit, not Core admission alone or an ambiguous use of the word "accepted". The same atomic Persistence commit must create both distinct durable obligations: Request Result Delivery and History Publication.

Final no-save outcomes, including Core rejection and revision conflict, create Request Result Delivery only. They must not create History Publication for a document state that was not durably committed.

Request Result Delivery and History Publication are independent obligations. The existence or completion of one must not be used as evidence that the other has completed.

History Publication is the distinct durable post-Commit delivery and acknowledgement obligation for the committed DocumentRevision. It does not replace, redefine, or by itself satisfy the command-acceptance or session-scoped History commitment described in §§7 and 13 of this master document (retained from the V4.9.2 baseline). Those command and session lifecycle semantics remain governed by those sections and the applicable approved Command & History contracts; this section adds the separate durable publication, acknowledgement, and cursor-integrity obligations.

#### 7.2 Delivery and Acknowledgement

History Publication must use its stable delivery identity across retries.

The designated history receiver, as defined by the applicable Command & History contract, must durably accept the History transition and its effect before issuing the required acknowledgement.

Receiver-side idempotency must prevent repeated delivery of the same obligation from applying the same History effect more than once.

The deduplication scope must distinguish the delivery obligation type and its stable Delivery ID.

The sending side must durably record the receiver's acknowledgement before treating the delivery obligation as completed or advancing the authoritative History cursor.

Command & History must advance its authoritative History cursor only after the required receiver acknowledgement has been received and its persistence has been established.

Repeated delivery must be handled idempotently. A repeated, delayed, or duplicated acknowledgement must not cause the same revision to be advanced more than once or cause the cursor to move beyond the acknowledged History sequence.

Request Result Delivery and History Publication are separate delivery obligations. Their identities, receivers, delivery states, durable acknowledgements, retries, and recovery must not be conflated.

Each obligation must be recoverable independently. Failure or delay in one delivery path must not erase, complete, or substitute for the other obligation.

Neither delivery retry may repeat the document commit.

#### 7.3 Ordering and Cursor Integrity

History transitions must be published and accepted in the order of their corresponding durable DocumentRevisions for each document. The system must not publish or advance History in a way that contradicts the authoritative durable revision sequence.

The authoritative History cursor is the highest contiguous sequence of revisions for which the required receiver acknowledgements have been received and durably recorded. A later acknowledged revision must not permit the cursor to skip an earlier revision whose required acknowledgement remains outstanding.

Cursor reconstruction after interruption must preserve the same contiguous-ordering rule and must be idempotent.

A persisted acknowledgement followed by interruption before cursor advancement must not cause the acknowledgement or History effect to be lost or duplicated.

The system must not infer that a revision has been published merely because a later revision has been acknowledged.

#### 7.4 Pending Publication and Mutation Coordination

While History Publication is pending in the originating live session, the document remains durably saved and reads remain available against the committed state. New mutations to that document, including restore and other document-changing operations, and Undo/Redo must remain suspended until the required ordered History acceptance and durable acknowledgement are complete.

The pending publication state must be preserved sufficiently to prevent mutation processing from resuming prematurely. A pending History Publication does not undo or invalidate the confirmed document Commit.

The system must not infer that a pending publication means the preceding document commit failed. The committed document remains saved if the authoritative commit succeeded, even when History Publication remains outstanding.

The concrete representation of pending state, enforcement mechanism, retry/transport behavior, and recovery implementation remain technical obligations.

This section (§12.3) does not independently establish a timeout, retry schedule, user-interface design, or manual recovery mechanism.

#### 7.5 Restart and Session Recovery

After process restart, the system must reconcile outstanding durable operation, Request Result Delivery, and History Publication obligations before enabling a new editable session or mutations that depend on their outcomes.

Once reconciliation settles, the new editing session must begin with an empty session-scoped Undo/Redo History stack. The previous session's in-memory stack must not be restored or represented as durable History.

The reconciliation process must preserve durable revision ordering and must not infer successful History Publication from the absence of a pending in-memory notification.

Recovery must be idempotent across repeated interruptions. It must not duplicate document commits, delivery effects, or History transitions.

Where a Request Result Delivery obligation exists independently of a document commit, restart recovery must reconcile it independently and must not assume that the document-commit record contains the complete evidence for that no-save result.

#### 7.6 Undo and Redo Safety

Undo and Redo must follow the same applicable Document Core admission and Persistence commit boundaries as other canonical document mutations.

The domain inverse or replay behavior remains owned by the responsible engines. Command & History coordinates the operation and its History transition without taking ownership of engine-specific semantics.

The Undo or Redo cursor must move only after the corresponding inverse or replay operation has achieved its required authoritative acceptance and durable commit outcome, together with the applicable History acceptance requirements defined by the governing CH contract.

A rejected, failed, stale, or indeterminate inverse/replay operation must not advance the cursor as though it had succeeded.

An indeterminate outcome must be reconciled before another History transition that depends on it.

A new command after Undo must not discard the redo branch before the new command has been authoritatively accepted and durably committed, subject to the applicable approved redo-branch policy.

This subsection preserves the applicable CH-POL-10 and approved redo-branch policies; it does not define engine-specific inverse algorithms or independently settle any open redo-branch decision.

### 8. Batch Semantics and Partial Outcomes

#### 8.1 Single-Document Restore

Restoration of one document must be atomic at the document-operation level.

The system must assess the applicable conflicts and baseline validity before committing the restored candidate.

A failed or rejected single-document restore must not leave an undocumented partially restored document state.

The durable outcome for that document must be all-or-nothing in accordance with the applicable Persistence contract.

#### 8.2 Multi-Document Restore Batch

A user-initiated restore involving multiple documents must be treated as one user-facing batch boundary for preflight, conflict assessment, progress reporting, and outcome presentation.

The approved default user-facing outcome for one user-initiated backup/legacy restore batch is all-or-nothing, as established by CH-POL-12. DAC-07's independent per-candidate partial-success policy governs multi-document import; it must not be transferred to backup/legacy restore. The reconciliation note referencing the G5-CH-08 summary (recorded in `PHASE-2_RESTORE_CONCURRENCY_POLICY_REVIEW_TRACKER.md`, line 165; the identifier `G5-CH-08` does not appear under that label in `PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md` on the review branch) observes that grouping import and restore together to describe independent per-document outcomes does not record a separate owner-approved amendment to CH-POL-12. Per-document operation identities and independent reconciliation do not change the restore batch's all-or-nothing user-facing default. Any explicitly permitted partial restore outcome must be reported with the actual result for each affected document.

This statement does not independently redefine the precise meaning of all-or-nothing under CH-POL-12. The governing policy and applicable G5/Persistence contracts must establish whether it means preflight rejection before any commit, coordinated commit, a recoverable batch outcome, or another explicitly approved behavior.

The batch boundary must not be misrepresented as proof that a concrete global atomic transaction across all documents or independent stores has been designed or implemented.

The technical means of satisfying the approved batch outcome remains subject to the applicable G5 and Persistence contract.

Each document restoration within the batch must have its own independently identifiable durable operation and outcome so that its status can be reconciled accurately.

Each constituent document operation must retain its own applicable:

- Candidate ID.

- Operation ID.

- Core admission result and evidence.

- Persistence commit outcome.

- Request Result Delivery obligation, where applicable.

- History Publication obligation, where applicable.

- Final queryable and recoverable status.

A batch correlation identity may group these operations for user-facing reporting where the applicable contract requires it. It must not replace or be confused with the independent document-operation identities.

A partial outcome is permitted only where an applicable approved restore contract explicitly allows it.

In that case, the system must report the partial result explicitly, with the actual outcome for every affected document.

Partial completion must never be silent or presented as global success.

The system must not assume that per-document operation identities alone authorize partial-success semantics.

Completed document operations must not be committed again merely because another item in the batch failed or the batch workflow was interrupted.

The batch workflow must preserve sufficient progress and outcome information to support accurate recovery and resumption without duplicating completed operations.

Where the approved all-or-nothing user-facing outcome cannot be achieved after some constituent document operations have already committed, the system must not conceal the resulting condition or claim that a global rollback has occurred.

The applicable approved batch and recovery contract must determine the permitted resolution and reporting behavior. This section (§12.3) does not invent a compensating transaction or rollback protocol.

No silent partial restoration is permitted.

#### 8.3 Import Distinction

Multi-document import must not be conflated with restoration of one document or with a multi-document restore batch.

Where the applicable Document Admission Contract defines independent per-candidate processing and partial-success accounting for import, those semantics must remain distinct from restore semantics.

Import and restore may share underlying admission or persistence obligations without thereby acquiring identical batch boundaries, identity rules, or outcome semantics.

The partial-success policy for import must not be transferred to restore merely because both workflows process multiple candidates.

#### 8.4 Outcome Reporting

The system must report the actual durable outcome.

It must not represent a partially completed multi-document workflow as globally successful when some document operations did not commit.

Likewise, a failed or rejected candidate must not be represented as a durable document change.

The reported outcome must distinguish completed document operations from pending, retryable, rejected, conflicting, blocked, or indeterminate items.

Where an approved contract permits a partial batch result, the reported outcome must identify each committed, non-committed, rejected, blocked, retryable, or indeterminate item accurately.

A batch-level status must not overwrite or obscure the authoritative status of an individual document operation.

The batch's progress and outcome accounting must reconcile with the actual constituent operation results. A batch must not be reported as fully completed while any required item remains unresolved or has not achieved the approved outcome.

#### 8.5 Atomicity Scope

The all-or-nothing requirement for an individual durable document operation must not be misinterpreted as an approved global transaction spanning multiple documents or independent stores.

The approved default user-facing all-or-nothing restore-batch outcome must likewise not be used to claim that a concrete cross-document transaction protocol or physical cross-store atomicity mechanism has already been approved.

Any broader technical atomicity guarantee or explicitly permitted partial restore outcome requires its applicable approved contract.

### 9. Verification Scenarios

The following scenarios define behavioral verification obligations. They do not, by themselves, establish that the relevant implementation or production evidence already exists.

Each scenario must be evaluated against the applicable approved contract.

Where a scenario depends on a deferred implementation decision, its expected result must remain a verification obligation rather than being treated as approval of that implementation decision.

Behavioral scenarios must be distinguished from architectural constraints that require static analysis, contract inspection, ownership review, or implementation evidence. A scenario listed here is not evidence that a test has been implemented, executed, or passed.

#### 9.1 Baseline and Conflict Verification

- Restore against an unchanged valid baseline.

- Restore after a durable target revision change.

- Restore after a concurrent accepted change.

- Detect a conflict before committing the affected candidate.

- Require a new baseline after revision conflict.

- Reject silent rebasing of an old candidate.

- Verify that an unchanged baseline does not produce a false conflict.

- Verify that a baseline is tied to the correct target document identity and generation.

- Verify that baseline validity is checked against authoritative revision evidence.

- Verify that a Core-accepted but not durably committed candidate is considered when assessing a concurrent restore.

- Verify that a restore cannot silently bypass or overwrite a newer accepted candidate.

- Verify that an unresolved commit on the target document is reconciled before a conflicting restore decision depends on its outcome.

- Verify that an expected-base-revision mismatch invalidates the baseline rather than being treated as a warning.

- Verify that an old-generation receipt or operation context is rejected after deletion and recreation of the document record.

- Verify that a new-document creation candidate is rejected or conflicted if another operation creates the same target record before its authoritative commit boundary.

- Verify that the absence of a previous durable revision is represented explicitly rather than fabricated as a revision value.

- Verify that session termination alone does not invalidate or validate a baseline unless the applicable session-consistency rule has been formally approved.

- Verify that reopening a document does not make an invalidated candidate or stale receipt valid again.

#### 9.2 Candidate and Admission Verification

- Candidate immutability after preparation.

- Candidate replacement requires a new Candidate ID.

- Core admission binds the exact candidate fingerprint.

- Core admission binds the expected base DocumentRevision or explicit no-base creation context.

- Core admission binds the correct document identity and generation.

- Core admission binds applicable schema, validator, and policy versions.

- Receipt integrity verification.

- Receipt consumption occurs only upon confirmed successful durable commit.

- Rejection of receipt reuse with a different candidate.

- Rejection of receipt reuse with a different baseline.

- Rejection of receipt reuse with a different document identity or generation.

- A candidate rejected by Core is not treated as accepted because engine-level validation succeeded.

- An asset-prepared candidate is not treated as Core-accepted solely because E6 verification succeeded.

- Core admission receipt includes decision identity, issuing authority, candidate/snapshot identity, validator-attestation references, decision timestamp, and applicable trace or correlation metadata, where required by the governing contract.

- The receipt binds the canonicalization identifier/version (exam-document-c14n-v1) together with the canonical candidate fingerprint, and Persistence verifies both against the exact canonical bytes/content at Commit.

- A producer cannot construct or alter a valid Core admission receipt through the supported application contracts.

- A new-document candidate does not invent a previous durable base revision.

- Persistence rejects an admission receipt whose applicable context no longer matches the authoritative commit context.

- A candidate whose admission context has been invalidated by revision conflict cannot be used as an accepted candidate for a later commit.

- A candidate accepted before a conflicting change is not treated as durably persisted merely because Core acceptance succeeded.

- The fingerprint and its verification follow the versioned canonicalization design approved by DAC without introducing an unapproved algorithm or version.

#### 9.3 Operation Identity and Persistence Verification

- The first successful creation establishes a fresh generationId and DocumentRevision sequence 1.

- Each subsequent successful replacement advances the sequence by exactly one within the same generation.

- Delete/recreate establishes a fresh generationId and starts its sequence at 1.

- Concurrent creation cannot establish multiple records or generations for the same previously absent Document ID.

- Operation ID remains stable across eligible retries of the same logical document operation.

- Candidate ID remains stable when retrying the same immutable candidate under a still-valid context.

- A newly prepared or changed candidate requiring fresh Core admission begins a new logical document operation and receives a new Candidate ID and a new Operation ID.

- Operation IDs and Candidate IDs satisfy the applicable approved opacity and identifier-strength requirements.

- Request Result Delivery and History Publication use distinct delivery identities.

- Delivery identities remain stable across retries of their respective obligations.

- Delivery identities are not incorrectly subjected to an unsupported entropy requirement.

- Persistence commits the exact Core-admitted candidate.

- Persistence rejects a candidate whose fingerprint differs from the admitted fingerprint.

- Persistence rejects a stale expected base revision.

- Base-revision comparison and document write are protected by one atomic persistence boundary.

- Durable document state and its new DocumentRevision are committed together.

- Required durable asset-reference and asset-catalog state is committed consistently with the document state.

- Required durable delivery intents are preserved for a committed operation, where required by the applicable contracts.

- A missing operation record alone is not interpreted as proof of non-commit.

- NOT_COMMITTED is reported only when authoritative evidence establishes non-commit.

- COMMIT_INDETERMINATE triggers reconciliation rather than an immediate retry.

- A storage failure without sufficient evidence of non-commit remains COMMIT_INDETERMINATE.

- A definitively NOT_COMMITTED attempt does not leave its admission receipt consumed as though the commit succeeded.

- A valid retry after NOT_COMMITTED retains the same Operation ID, Candidate ID, and still-valid unconsumed receipt.

- A successful commit consumes the applicable receipt as part of the confirmed durable outcome.

- Reusing the same Operation ID with a different Candidate ID is rejected.

- A proven COMMITTED operation returns its original result and DocumentRevision after later document writes without repeating the mutation.

- A BLOCKED attempt resumes only with the unchanged candidate and identities while its admission context remains valid.

- A REJECTED attempt does not proceed to Persistence or reuse its attempt identities for a different candidate.

- A new candidate created after revision conflict cannot be committed under the previous Operation ID.

- The no-base creation condition is checked authoritatively at the persistence boundary.

- A concurrent creation prevents a stale no-base candidate from committing as though the target were still absent.

- An interrupted commit does not cause receipt consumption to be inferred from request initiation alone.

- The successful commit outcome preserves all required delivery intents without conflating their later delivery states.

- COMMIT_INDETERMINATE is represented as an unresolved reconciliation state rather than as a confirmed durable commit outcome.

- Reconciliation of an indeterminate attempt returns the original committed result if the commit succeeded, without repeating the mutation.

- Reconciliation of an indeterminate attempt establishes NOT_COMMITTED only when authoritative evidence proves that the commit did not occur.

- An operation-status record that is incomplete or lacks authoritative coverage does not establish non-commit.

#### 9.4 Revision Conflict and No-Save Outcome Verification

- Revision conflict prevents the stale candidate from being committed.

- Revision conflict requires a new baseline.

- Revision conflict requires a new candidate.

- Revision conflict requires a new Candidate ID, a new Operation ID for a new logical document operation, and fresh Core admission evidence.

- The previous receipt cannot be reused against the new baseline.

- A higher-level user-request or batch correlation identity may remain associated with the workflow only where an applicable approved contract requires it.

- A separately initiated logical document operation receives its own Operation ID; a separate request-correlation identity is not mandatory unless an applicable approved contract requires it.

- Core rejection produces no durable document change.

- Revision conflict produces no durable document change.

- Final no-save outcomes use Request Result Delivery only.

- Final no-save outcomes do not create History Publication for an uncommitted document state.

- No-save outcome evidence remains recoverable after process interruption.

- The Request Result Delivery identity for a no-save outcome remains stable across retries.

- No-save delivery recovery does not depend on an assumed document-commit transaction.

- NOT_COMMITTED remains queryable and retryable while its retry conditions remain valid.

- Final outcome reporting does not occur while the commit remains indeterminate.

- A definitive non-commit determination requires sufficient authoritative evidence.

- A retry after a valid NOT_COMMITTED result does not silently change the original candidate or attempt identities.

- A retry after a revision conflict uses the newly prepared candidate, new attempt identities, and new admission evidence.

- No failed candidate is represented as a saved document state.

- BLOCKED is not represented as a final rejection or a durable no-save result.

- A final no-save outcome is not acknowledged while the commit outcome remains indeterminate.

- An old Operation ID cannot be reused with the new candidate created after revision conflict.

- A final no-save result creates a durable Request Result Delivery obligation.

- A no-save result is not considered delivered merely because it was generated or sent.

- Receiver acceptance of a no-save result is durable before its acknowledgement is issued.

- Sender acknowledgement is durably recorded before the no-save delivery obligation is completed.

- Repeated delivery of the same no-save result does not duplicate its authoritative or user-visible effect.

- Loss of a no-save delivery acknowledgement does not erase the durable result obligation.

- Recovery of a no-save result does not require or invent a document revision.

- A retryable NOT_COMMITTED result is not prematurely acknowledged as a final user-facing failure.

- The final no-save delivery identity remains distinct from any History Publication identity.

- A no-save delivery obligation remains recoverable even when no document commit or History Publication exists.

- A final no-save outcome is not produced from an unresolved commit outcome.

#### 9.5 Asset Lifecycle Verification

- Required assets are durably staged and verified by E6 before candidate acceptance.

- Asset bytes are verified.

- Asset metadata is verified.

- Asset integrity is verified.

- Required asset references are resolved.

- Missing required assets reject or block admission according to the applicable contract.

- Required asset bytes satisfy the applicable durability and resolvability requirements before the document commit is confirmed.

- Durable asset-reference and asset-catalog state are committed consistently with the document state.

- Asset finalization occurs only after authoritative confirmation of the durable document outcome, as required by E6.

- Compensation occurs only after definitive non-commit and confirmation that no valid retry or dependency requires the assets.

- No cleanup occurs while commit outcome remains indeterminate.

- Cleanup preserves assets referenced by accepted documents.

- Cleanup preserves assets required by retained history states or other valid references.

- Retryable or unresolved operations prevent premature asset cleanup where they still depend on the assets.

- Recovery reconciles outstanding asset obligations using authoritative operation evidence.

- A committed document whose E6 finalization remains incomplete is not committed again merely to retry finalization.

- E6 finalization can be recovered using the applicable Operation ID and authoritative commit evidence.

- Independent-copy asset sharing or cloning follows E6's approved identity and lifecycle contract.

- A collision involving the same AssetId and different bytes cannot overwrite or silently replace the existing asset.

- Same-ID/same-content reuse is idempotent only where E6's approved registry policy permits it.

- An ambiguous AssetId-to-content mapping is not treated as proven equivalence.

- A required asset cannot become unavailable between successful E6 verification and the durable document commit.

- Persistence does not commit a document state whose required asset-reference or catalog state is inconsistent.

- Asset cleanup does not remove resources required by an unresolved delivery or retained state.

- Asset recovery distinguishes a definitively uncommitted operation from a committed operation with incomplete E6 finalization.

- The approved high-level order distinguishes pre-commit availability from post-commit finalization: E6 durably stages and verifies required bytes and promotes/registers them into resolvable managed storage before Core admission/document Commit; Persistence commits the accepted document and required durable document-to-asset reference/catalog state; after confirmed Commit, E6 finalizes the operation by its Operation ID. Physical staging/promotion, registry and cross-store recovery mechanisms remain open.

#### 9.6 Command & History Verification

- History Publication does not publish a candidate that has not satisfied the applicable authoritative document-state requirements.

- Every successful durable document Commit covered by the approved CH policy creates both distinct durable obligations atomically: Request Result Delivery and History Publication; final no-save outcomes create Request Result Delivery only.

- History Publication uses the exact committed DocumentRevision and follows per-document DocumentRevision order.

- History Publication uses its stable delivery identity across retries.

- Repeated delivery is idempotent at the receiver.

- Receiver-side History acceptance and its effect are durable before acknowledgement.

- Sender-side acknowledgement is durably recorded before completion or cursor advancement.

- History transitions are accepted in per-document durable DocumentRevision order.

- While History Publication is pending in the originating live session, new mutations to the affected document remain suspended until ordered History acceptance and durable acknowledgement are complete.

- Restore remains suspended while the originating live-session History Publication barrier is active.

- Undo/Redo remains suspended while the originating live-session History Publication barrier is active.

- Reads remain available against the committed document state while the originating live-session History Publication barrier is active.

- After restart, outstanding durable obligations are reconciled before a new editable session is enabled; once reconciliation settles, the new session begins with an empty session-scoped Undo/Redo stack.

- A missing acknowledgement does not imply successful publication.

- A repeated acknowledgement does not advance History incorrectly.

- An acknowledgement for a later revision does not allow the cursor to skip an earlier unacknowledged revision.

- The History cursor represents the highest contiguous sequence of revisions whose required receiver acknowledgements have been durably recorded.

- A failed no-save operation does not create a History Publication for an uncommitted document state.

- Request Result Delivery and History Publication are recovered as separate obligations.

- A new session does not reuse the previous session's in-memory Undo/Redo stack as durable History.

- In the originating live session, normal mutations do not resume until the pending History Publication has been accepted in order and its acknowledgement has been durably recorded; after restart, outstanding obligations are reconciled before a new editable session begins.

- Delivery retry does not repeat the document Commit.

- An acknowledgement persisted before interruption but not yet reflected in the cursor is recovered idempotently without skipping a revision gap.

- A receiver that accepted a delivery but whose acknowledgement was lost safely handles replay of the same Delivery ID without duplicating the History effect.

- Undo/Redo cursor movement occurs only after the corresponding inverse/replay has achieved its required authoritative outcome and applicable History acceptance.

- A Request Result Delivery acknowledgement does not complete or advance History Publication.

- A History Publication acknowledgement does not complete Request Result Delivery.

- The sender does not mark a delivery complete before durably recording its receiver acknowledgement.

- Receiver acceptance without a returned acknowledgement is recovered without duplicate History effects.

- Sender acknowledgement persistence followed by interruption before cursor advancement is recovered without losing the acknowledgement.

- A later revision acknowledgement cannot advance the cursor over a missing earlier revision.

- After restart, no new editable session or dependent mutation is enabled until outstanding durable obligations have been reconciled.

- An indeterminate document commit is reconciled before a dependent History transition is treated as committed.

- The terminology of Core acceptance, durable document commitment, and History commitment is consistent across the governing contracts.

#### 9.7 Restore and Batch Verification

- A single-document restore is assessed against its valid target baseline.

- Conflict assessment occurs before committing the restore.

- A single-document restore has an all-or-nothing durable outcome.

- A failed single-document restore does not leave an undocumented partial document state.

- A multi-document restore batch reports each document operation's actual outcome.

- The default user-facing multi-document restore outcome follows the approved all-or-nothing policy.

- The precise all-or-nothing semantics are consistent with CH-POL-12 and the applicable G5/Persistence contract.

- A partial restore outcome is allowed only where an approved restore contract explicitly permits it.

- Any permitted partial outcome is explicitly reported with per-document results.

- Partial success is not concealed by a global success result.

- Completed document operations are not committed again when another batch item fails or the workflow resumes.

- Multi-document import follows its separate admission and partial-success semantics.

- Independent import candidates are not incorrectly treated as one restore transaction.

- Actual durable outcomes are reported accurately.

- No global multi-document transaction is assumed without an approved contract.

- A failure in one document operation does not silently leave an undocumented partial outcome for that document.

- A completed restore advances the target document's durable revision.

- Historical revision numbers are not reused.

- The source document's identity is not substituted for the target document identity.

- Independent-copy destination identities follow their respective ownership contracts.

- Asset identity mapping follows E6's policy.

- Provenance does not replace authoritative identity or revision evidence.

- A resumed batch does not duplicate an already completed durable document operation.

- Per-document operation identities are not interpreted as independent authorization for partial-success batch semantics.

- Each constituent document operation has its own Candidate ID and Operation ID.

- A batch correlation identity does not replace the individual document-operation identities.

- A batch with an unresolved constituent operation is not reported as fully completed.

- Batch progress accounting reconciles with the actual outcomes of its constituent document operations.

- An interrupted batch resumes without repeating completed durable operations.

- The default all-or-nothing user-facing policy is not silently replaced by import-style partial-success behavior.

- Where an approved partial restore outcome applies, every affected document's result is explicitly reported.

- A batch failure after one or more constituent document operations have already committed does not cause the system to claim that those commits were rolled back without authoritative evidence.

- The system does not invent a compensating transaction to conceal a partially committed batch.

- A completed item remains independently queryable after another item fails.

- A batch-level status does not overwrite the authoritative outcome of an individual document operation.

- DAC-07 multi-document import partial-success rules are not transferred to backup/legacy restore; restore follows CH-POL-12's all-or-nothing user-facing default unless an applicable approved restore contract explicitly permits a partial outcome.
- The batch outcome is not described as globally atomic unless an approved contract and implementation evidence establish that guarantee.

#### 9.8 Independent Copy and Relationship Verification

- Independent copy creates a new destination Document ID.

- Destination-owned identities are remapped according to their owning subsystem contracts.

- Source-owned identities are not incorrectly treated as destination-owned identities.

- Internal relationships remain valid after mapping.

- No dangling references remain.

- No duplicate destination-owned identities are introduced.

- Required assets remain resolvable.

- Asset sharing or cloning follows E6's approved policy.

- AssetId mapping is not assumed to require unconditional cloning or remapping.

- Provenance identifies the source document where applicable.

- Provenance identifies the applicable logical document operation by its Operation ID.

- Provenance retains the applicable origin or source kind and operation timestamp.

- Mapping and compatibility versions are retained.

- Grade and mark allocations remain associated with their owning Question or Part.

- Duplicate Question/document operations copy mark allocations as initial assessment-design values; import into an existing document preserves marks only when source-owner mapping is unambiguous and otherwise preserves source values for review without guessing. The mark value itself is not a separate identity; the approved default is a typed integer mark owned by its Question or Part, with no separate Grade Record entity/ID by default (any later E7/owner-approved separate entity must have its own identity and exactly one Question-or-Part owner). For Recover as an Independent Copy in a same-Document-ID conflict, grade/mark value handling remains open where DIR leaves that specific path unresolved.

- A failed identity or relationship resolution rejects the operation unless an approved alternative explicitly permits otherwise.

- A same-Document-ID conflict is resolved only by an explicit choice between Replace Existing and Recover as an Independent Copy; silent overwrite, silent merge, and creation of a second record with the same Document ID are prohibited.

- Page placements and visual fragments are not substituted for semantic Question or Part identity.

- A copy does not accidentally preserve source-owned identities as destination-owned identities where the applicable contract requires remapping.

- A destination copy does not inherit the source document's authoritative DocumentRevision or generation as its own.

- The identity mapping is complete before the destination candidate is committed.

- Asset sharing or cloning does not create invalid cross-document ownership aliases.

- A selected Replace Existing outcome preserves the destination Document ID according to the approved DIR identity contract; the detailed operation mechanism remains subject to its applicable contract.

- Recover as an Independent Copy creates a new destination Document ID and does not overwrite or merge into the existing same-ID record.

#### 9.9 PDF, Print, and Preview Snapshot Verification

- PDF and Print consume one exact, stable snapshot eligible under the applicable output contract.

- Output generation does not mix data from different candidate or document revisions.

- Layout, projections, and resources are derived from the same exact snapshot used by the output.

- Export/print uses the latest stable Core-accepted in-memory candidate, including unsaved edits, as its source snapshot; this does not imply that the candidate has been durably committed.

- Such an accepted but unsaved candidate is not misrepresented as durably saved.

- An unaccepted candidate is not treated as an accepted output snapshot.

- A revision change during output generation does not cause mixed-snapshot output.

- Required assets and resources correspond to the same snapshot.

- Output generation does not implicitly save the candidate or create a History transition.

- Output generation during COMMIT_INDETERMINATE does not assume either commit success or non-commit without authoritative reconciliation *(exact allow-vs-suspend eligibility during COMMIT_INDETERMINATE and during an active History Publication barrier remains an open contract detail per subsection 3.5)*.

- Output verification preserves the distinction between accepted state and durable persistence state.

- A candidate invalidated by revision conflict is not used as a valid accepted output snapshot.

- Where applicable, preview output follows the same stable-snapshot and admission requirements.

- A later accepted or durable change does not alter an output generation already bound to a different stable snapshot.

- Output generation does not treat Core acceptance as proof of durable document commitment.

- An output operation does not create an implicit Request Result Delivery or History Publication obligation for a document mutation that did not occur.

#### 9.10 Recovery and Failure Verification

The expected recovery outcome for the first two pre-commit restart scenarios remains an explicit open contract decision. The governing sources do not establish whether a prepared candidate (before admission) or a Core-admitted candidate and receipt (before durable commit) must be discarded, resumed, or re-admitted after process restart. Do not infer that in-memory candidate or receipt state survives restart, that a receipt remains valid after restart, or that restart alone proves COMMIT_INDETERMINATE. The recovery contract must define the applicable disposition and authoritative commit-status check before the implementation can claim a deterministic outcome.

- Restart after candidate preparation but before admission.

- Restart after Core admission but before durable commit.

- Restart after durable commit but before Request Result Delivery.

- Restart after durable commit but before History Publication acknowledgement.

- Recovery distinguishes definitive non-commit from indeterminate commit.

- Recovery does not infer non-commit solely from a missing record.

- Recovery preserves stable delivery identities.

- Recovery does not duplicate durable document revisions.

- Recovery does not publish History for a non-committed document state.

- Restart after durable commit but before E6 finalization.

- Recovery finalizes or reconciles the outstanding E6 obligation without repeating the document commit.

- Restart during compensation after definitive non-commit.

- Recovery does not clean up assets still required by a valid retry or retained reference.

- Recovery handles duplicate or delayed delivery acknowledgements idempotently.

- Recovery preserves the highest-contiguous-acknowledged History cursor ordering and never skips an earlier unacknowledged revision.

- Recovery reconciles outstanding History Publication and other durable delivery obligations before establishing a new editable session; the new session begins with an empty session-scoped Undo/Redo stack.

- Recovery of a multi-document restore batch does not recommit completed document operations.

- Restore is not allowed to proceed on an unresolved COMMIT_INDETERMINATE operation affecting the same target document without first reconciling the relevant outcome.

- Recovery after acknowledgement persistence but before cursor advancement reconstructs the correct contiguous cursor without duplicating the receiver effect.

- Recovery after deletion and recreation rejects receipts and operation contexts from the previous document generation.

- Repeated recovery interruptions converge without duplicate Commit, lost delivery obligations, cursor regression, or false success.

- Recovery after receiver acceptance but before sender acknowledgement persistence safely replays the same delivery obligation.

- Recovery after sender acknowledgement persistence but before delivery completion marking does not repeat the receiver effect.

- Recovery of a final no-save outcome does not require a successful document commit.

- Recovery preserves the stable Request Result Delivery identity of a final no-save result.

- Recovery does not acknowledge a final no-save result while its related commit outcome remains indeterminate.

- Recovery distinguishes a retryable NOT_COMMITTED attempt from a final no-save outcome.

- Recovery of a no-save delivery obligation remains possible when no document revision or History Publication exists.

- Recovery does not confuse the Request Result Delivery acknowledgement with the History Publication acknowledgement.

- Recovery after a committed document with incomplete asset finalization does not repeat the document commit.

- Recovery after an interruption during a multi-document batch preserves the actual result of each constituent document operation.

- Repeated batch recovery does not silently convert the approved all-or-nothing user-facing outcome into partial-success reporting.

- Recovery of a creation operation does not accept an old no-base context after another operation has created the target record.

- Recovery preserves the distinction between an accepted in-memory candidate and a durably committed revision.

- Recovery does not treat COMMIT_INDETERMINATE as a confirmed durable outcome.

- Recovery does not classify an operation as NOT_COMMITTED without authoritative evidence.

- Recovery of an indeterminate operation returns the original committed result if the original commit succeeded.

- Recovery of an indeterminate operation does not duplicate a successful document commit.

- Recovery of a confirmed non-commit preserves retry eligibility only while the original candidate and admission context remain valid.

#### 9.11 Concurrent Execution Verification

- Two restore operations prepared against the same baseline cannot both commit as though neither changed the target.

- A restore competing with a concurrent edit cannot bypass the authoritative baseline and persistence checks.

- A restore competing with another restore cannot produce an invalid or silently overwritten durable state.

- An asynchronous interleaving within one isolate between baseline assessment and commit cannot bypass the atomic persistence boundary.

- Where independent isolates or execution contexts are used, concurrent operations across those contexts cannot bypass authoritative consistency checks.

- A context-local in-memory guard is not treated as sufficient protection against operations executing independently in other contexts.

- A newer accepted candidate or unresolved operation cannot be bypassed by an older restore candidate.

- Concurrent operations cannot cause an older candidate to commit after its baseline has been invalidated by a newer accepted or committed state.

- A concurrent creation cannot allow two candidates to commit against the same previously absent target record.

- A concurrent deletion and recreation cannot cause an old-generation receipt to be accepted against the new generation.

- Concurrent delivery retries cannot apply the same History effect more than once.

- Concurrent acknowledgements cannot advance the History cursor beyond the highest contiguous sequence whose required receiver acknowledgements have been durably recorded.

- Concurrent Request Result Delivery and History Publication recovery cannot cause one obligation to be mistaken for the other.

- Concurrent asset finalization and compensation cannot remove an asset required by a committed or retryable operation.

- A concurrent document mutation cannot change the snapshot being consumed by an in-progress output operation.

- A commit attempt cannot rely solely on an earlier baseline check if the authoritative state changes before the commit boundary.

- Concurrent retries of the same Operation ID cannot produce duplicate durable mutations.

- Concurrent use of the same Operation ID with different candidates is rejected.

- Concurrent recovery cannot consume the same admission receipt for conflicting candidates.

- Concurrent creation and restore operations cannot bypass the authoritative no-base condition.

#### 9.12 Architectural Boundary Verification

- Every production document-writing path passes through the applicable Document Core admission boundary.

- A raw-save or alternate producer path cannot commit a document state without valid Core-issued admission evidence.

- Persistence rejects a producer assertion that substitutes for the required Core admission receipt.

- Engine-level validation alone cannot establish complete-candidate acceptance.

- E6 asset verification alone cannot establish complete-candidate acceptance.

- Application-level coordination does not assume ownership of Core admission decisions.

- Application-level coordination does not assume ownership of E6 asset identity or lifecycle semantics.

- Command & History coordinates operation and History lifecycle without taking ownership of engine-specific domain semantics.

- Persistence owns the applicable durable commit mechanisms without taking ownership of Core admission policy.

- E6 owns asset identity and lifecycle semantics without independently accepting the complete document candidate.

- The responsible engines retain ownership of the correctness of their respective domain data.

- No scenario or implementation evidence is represented as proof of production conformance unless the applicable verification has actually been performed and recorded.

- The distinction between Core acceptance, durable document commitment, History Publication, and delivery acknowledgement is maintained in the applicable contracts and implementation.

- An implementation does not treat COMMIT_INDETERMINATE as a confirmed durable commit or confirmed non-commit.

- The actual ownership and recovery boundaries for asset promotion, durable catalog state, and finalization are consistent with the approved E6 and Persistence contracts.

- The all-or-nothing semantics for multi-document restore are consistent with the approved CH-POL-12 and G5/Persistence contracts.

### 10. Architectural Status and Approval Boundaries

This section (§12.3) consolidates behavioral requirements and verification scenarios for restore conflicts and concurrent changes.

It does not independently:

- Approve a concrete Persistence transaction protocol.

- Establish a distributed or cross-store atomicity mechanism.

- Finalize Core receipt schemas or interfaces beyond the requirements already approved by DAC.

- Select or approve a canonicalization algorithm, fingerprint algorithm, or version not already approved by DAC.

- Finalize operation-ledger storage or reconciliation implementation.

- Approve the physical E6 staging/promotion, compensation, finalization, or crash-recovery mechanisms. The approved high-level lifecycle order is binding: E6 durably stages and verifies required bytes and promotes/registers them into resolvable managed storage before Core admission/document Commit; Persistence commits the accepted document plus required durable document-to-asset reference/catalog state; E6 finalizes the operation only after confirmed Commit. This distinguishes pre-commit promotion/registration from post-commit finalization without selecting their physical mechanisms.

- Reopen or redefine the approved same-Document-ID conflict outcomes. The permitted outcomes are already settled as an explicit choice between Replace Existing and Recover as an Independent Copy; no universal default is established.

- Reopen the approved duplicate Question/document and import-into-existing-document mark rules. Those rules are settled by DIR; only the mark-value handling for Recover as an Independent Copy in a same-Document-ID conflict remains open where DIR leaves it unresolved.

- Approve import, restore, copy, or identity-remapping implementation details beyond established contracts.

- Establish implementation completion or production conformance.

- Authorize work that remains deferred or not started in the V4.9.2 baseline (retained in V5) or the comprehensive audit register.

- Reopen or redefine the approved Command & History trigger for History Publication, per-document DocumentRevision ordering, contiguous acknowledged cursor, originating-live-session mutation/Undo/Redo barrier, or restart/new-session History behavior. These behavioral policies are settled; their technical mechanisms and executable proof remain open.

- Establish a concrete storage mechanism for independently recoverable no-save Request Result Delivery obligations.

- Establish the pre-commit restart recovery disposition for a prepared candidate or Core admission receipt: discard, resume, or re-admit. This remains open until an owner-approved recovery contract defines it.

- Approve or imply a global cross-document transaction or compensating rollback mechanism for multi-document restore batches. The approved user-facing all-or-nothing default remains binding; any broader technical atomicity or compensation guarantee requires a separate approved contract and evidence.

The requirements concerning durable asset-reference and catalog state define the required persistence outcome; they do not authorize a physical cross-store transaction design.

The requirements concerning accepted but unsaved candidates define the necessary consistency behavior; they do not independently establish a new durable revision model or a specific synchronization primitive.

The requirements concerning multi-document restore implement the approved CH-POL-12 default user-facing all-or-nothing outcome; any permitted partial outcome must be explicitly reported with per-document results. They do not approve global atomicity across the batch or a compensating rollback mechanism.

The requirements concerning final no-save outcomes establish the need for durable, independently recoverable Request Result Delivery obligations. They do not prescribe the physical storage location or implementation mechanism for those obligations.

The requirements concerning operation identity preserve the distinction between a higher-level user-initiated workflow or batch, each logical document operation, its immutable candidate, and its independent delivery obligations. A higher-level request or batch correlation identity remains optional unless required by an applicable approved contract. These requirements do not establish additional mandatory identity types beyond those required by the governing contracts.

The requirements concerning COMMIT_INDETERMINATE establish a reconciliation obligation. They do not create a third confirmed durable document outcome or authorize retry before the original operation's outcome has been established.

The requirements concerning asset availability and lifecycle establish the necessary integrity and recovery outcomes and the approved high-level ordering of pre-commit durable availability/promotion and post-commit finalization. They do not independently select the concrete mechanisms for staging, promotion, finalization, compensation, or cross-store recovery.

The requirements concerning History Publication and mutation coordination implement the behavioral policies already approved by the applicable CH contracts: the successful durable Commit trigger, per-document DocumentRevision ordering, contiguous acknowledged cursor, originating-live-session mutation/Undo/Redo barrier, and restart reconciliation followed by a new empty session History stack. Their concrete mechanisms and executable proof remain open. The separate pre-commit restart disposition for prepared or admitted in-memory candidate state remains an explicit open decision as stated above.

Open technical obligations must remain open until their applicable contracts, implementation decisions, and verification evidence have been reviewed and approved through the governing architectural process.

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

A session-scoped Undo/Redo history stack can be the initial implementation, and durable storage of the interactive Undo/Redo stack is not mandatory at the beginning.

**V5 integration reconciliation note:** Under the integrated Axis 3 policy (§12.3 subsection 7), interactive Undo/Redo stacks remain session-scoped and are discarded on restart (§12.3 subsection 7.5), whereas durable `History Publication` intents, receiver acknowledgements, and contiguous cursor integrity are required per committed `DocumentRevision` (§12.3 subsections 7.1–7.5). The exact durable effect persisted by the designated history receiver (for example, a durable revision-transition/publication log distinct from the non-durable Undo/Redo stack) must be explicitly defined in the Command & History implementation contract before implementation.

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

The governing decisions listed above remain subject to the final approval status stated for this master architecture. The third amendment on Repository contract ownership, incorporated in §2.5 of V4.9.1, and the two additional clarifications incorporated in V4.9.2—Cross-Layer Result and Error Contracts in §2.2 and Backup and Restore Ownership Boundaries under §5.3—have been explicitly approved by the project owner within their stated scopes. In V5, Amendments 4 (§2.5.8 Data Access Contracts), 5 (§4.2 E2 Text Measurement Implementation Boundary), and 6 Axes 1–3 (§§12.1–12.3, with cross-references in §§5.1–5.3 and §7) are integrated into their owning sections while preserving each policy's underlying approval status. These approvals do not constitute final approval of the entire master architecture or approval of the other governing decisions listed above. None of these decisions claims that the corresponding implementation is complete, that standalone ADR records have been published, or that repository enforcement has been configured.

## 23.2 Open design work

- Page ID schema and legacy conversion.
- AssetId and reference tracking contracts.
- Canonical question-grade identity *(default optional integer mark owned by Question/Part defined by DIR-DC-001; separate Grade Record entity option and Recover-as-an-Independent-Copy mark rule remain open)*.
- Document revision model *(conceptual `(generationId, sequence)` policy defined in §12.3 subsection 2.1; physical storage, hard-delete generation registry, and operation-status ledger/coverage contracts remain open)*.
- Command grouping and compound command semantics.
- Database/file consistency protocol *(high-level lifecycle ordering and commit-outcome semantics defined in §12.3; physical staging/promotion, cross-store recovery, and batch-atomicity protocols remain open)*.
- Persistence failure and recovery behavior after acceptance *(behavioral rules defined in §12.3; pre-commit restart disposition—discard, resume, or re-admit—and concrete storage mechanisms remain open)*.
- Candidate-state isolation and concurrency handling *(behavioral rules defined in §12.3; concrete synchronization/locking mechanisms and export/print eligibility during `COMMIT_INDETERMINATE` or active History Publication barriers remain open)*.
- Durable effect schema of the designated History Publication receiver (reconciling §13 with §12.3 subsection 7).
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
assets/fonts/aldewantom.ttf
assets/fonts/arial.ttf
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
docs/architecture/TECHNOLOGY_FOUNDATION_REVIEW.md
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
| TECHNOLOGY_FOUNDATION_REVIEW.md | Technology assessment | Retain valid technical findings |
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

The scope-limited approval and issuance of V4.9.2—and the documentation-only integration creating V5—do not change the statuses of the entries above: they remain proposals or existing verified invariants as individually labeled, pending the applicable approval and evidence. Approval of the V4.9.2 clarifications or integrated amendments is not final approval of this master document. Each standalone ADR still requires its own actual record and applicable review. Architectural approval, ADR publication, implementation, repository enforcement and implementation acceptance are separate milestones.

## G.2 Open design decisions and unresolved implementation contracts

- Stable page ID schema.
- AssetId and reference tracking.
- Canonical question-grade representation *(default integer mark owned by Question/Part defined by DIR-DC-001; separate Grade Record option and Recover-as-an-Independent-Copy mark rule remain open)*.
- Document revision model *(conceptual `(generationId, sequence)` policy defined in §12.3 subsection 2.1; physical storage, hard-delete generation registry, and operation-status ledger/coverage contracts remain open)*.
- Command grouping semantics.
- DB/files consistency protocol *(high-level ordering defined in §12.3; physical staging/promotion, cross-store recovery, and batch-atomicity protocols remain open)*.
- Persistence failure and recovery behavior after acceptance *(pre-commit restart disposition and concrete storage mechanisms remain open)*.
- Candidate-state isolation and concurrency handling *(concrete synchronization mechanisms and export/print eligibility during `COMMIT_INDETERMINATE` or active History Publication barriers remain open)*.
- History Publication receiver durable-effect contract (reconciling §13 with §12.3 subsection 7).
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

These are detailed design and implementation items. They remain open because their detailed contracts and implementation decisions have not yet been resolved; issuing the scope-limited V4.9.2 revision or integrating V5 does not settle them.

## G.3 Exception requirements

Each exception must include an ID, affected module, violated rule, justification, risks, containment, owner, approving authority, review condition and migration plan.

No undocumented permanent exception is permitted.

---

# APPENDIX H — FINAL REVIEW AND ACCEPTANCE RECORD

## H.1 Review scope, evidence classification and limitations

The architecture document has undergone an integrated consistency review covering its logical structure, ownership model, dependency principles, implementation strategy and governance proposals.

The review distinguishes document-level consistency from repository implementation verification.

The Flutter alignment check used the following primary documentation, checked for this revision: [Flutter architecture recommendations](https://docs.flutter.dev/app-architecture/recommendations); [Flutter app architecture guide](https://docs.flutter.dev/app-architecture/guide); [Flutter UI layer case study](https://docs.flutter.dev/app-architecture/case-study/ui-layer); [Flutter data layer case study](https://docs.flutter.dev/app-architecture/case-study/data-layer); [Flutter navigation and routing](https://docs.flutter.dev/ui/navigation); [PopScope API](https://api.flutter.dev/flutter/widgets/PopScope-class.html); [Flutter Page.canPop API](https://api.flutter.dev/flutter/widgets/Page/canPop.html); [go_router GoRoute API](https://pub.dev/documentation/go_router/latest/go_router/GoRoute-class.html); [go_router GoRouter API](https://pub.dev/documentation/go_router/latest/go_router/GoRouter-class.html); and [Provider package documentation](https://pub.dev/packages/provider). Package APIs must still be checked against the version pinned by the repository before implementation. The recommendations page explicitly classifies guidance as Strongly recommend, Recommend or Conditional; its current hierarchy was preserved in this revision. The current [go_router package page](https://pub.dev/packages/go_router) describes version 18.2.1 as feature-complete, with bug-fix/stability focus and no current plan for new feature development; the [version history](https://pub.dev/packages/go_router/versions) lists Dart SDK 3.12 as the minimum for 18.2.1. These are time- and version-specific public package facts checked on 2026-12-22, not evidence of NOON's installed dependency versions.

The V4.9.1 third amendment adds §2.5 on Repository contract ownership, with the existing Shared Presentation Foundations subsections renumbered to §§2.6–2.8. V4.9.2 adds Cross-Layer Result and Error Contracts after the four layer definitions in §2.2, adds the corresponding cross-reference in §2.4, and adds Backup and Restore Ownership Boundaries under §5.3 Persistence. These two additions are approved within the V4.9.2 revision scope. They preserve the existing simple-read exception and all shared-system authorities; they do not change the four-layer model, feature/engine/system counts, dependency direction or repository baseline, do not settle detailed technical protocols, do not claim source-level conformance, and do not authorize implementation, deployment, Phase 3 work or GitHub publication. The V4.8.5 editorial refinement changes only the Provider sentence in §2.3 from “Flutter's architecture recommendations recommend” to “Flutter's architecture guidance recommends”; no technical meaning or decision changes. The V4.8 review retains the prior V4.4–V4.7 consistency work on presentation separation, dependency injection, repository/service responsibility boundaries, navigation selection, command terminology, state ownership, proportional use-case boundaries, immutable cross-layer state and testing practices. This revision adds three bounded clarifications: (1) the four logical layers are a NOON-specific architecture choice, not a Flutter-prescribed structure; (2) Flutter recommendation strengths are distinguished as Strongly recommend, Recommend and Conditional; and (3) go_router is currently described by its publisher as feature-complete, with bug-fix/stability focus and no current plan for new feature development. That status is neither abandonment nor a standalone reason to reject the package. Version 18.2.1 lists Dart SDK 3.12 as its minimum, but this does not establish NOON compatibility because the repository's pinned Flutter/Dart versions and dependency lock were not inspected in that original document-only revision *(V5 review note: at baseline commit `217a9cb`, `pubspec.yaml` declares `environment.sdk: '>=3.14.0 <4.0.0'`, above `go_router 18.2.1`'s Dart `3.12` minimum; full plugin and lockfile compatibility still requires dedicated evaluation before any adoption)*. Existing View/ViewModel, abstract Repository contract, Provider-as-DI-candidate, Navigator flexibility, named-route caution and PopScope/Router guard clarifications remain unchanged. This is a document-level alignment update; it does not certify package compatibility, inspect every repository call site or authorize adoption, migration or implementation. V4.8.6 adds one bounded technical clarification: `Page.canPop` may be set on Page objects returned by Router/routing-package `pageBuilder` as well as Pages supplied directly through `Navigator.pages`; it blocks popping the associated Route but does not replace route-exit or navigation guards supplied by the routing package. This correction is reflected in §18.4, §23.1 and H.2. No other content is intentionally changed.

| Review area | Document-level result | Limitation |
|---|---|---|
| Architectural consistency | V4.9.2 approved within its stated scope; V5 integrates Amendments 4, 5, and 6 (Axes 1–3) as a documentation-only revision; approval of the entire master architecture remains pending | Does not prove implementation conformance |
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

**Integrated Revision V5 — Documentation-only integrated draft; retained V4.9.2 approvals remain scope-limited**

V4.9.2 incorporated two approved clarifications: Cross-Layer Result and Error Contracts in §2.2 (cross-referenced in §2.4) and Backup and Restore Ownership Boundaries under §5.3 Persistence. V5 retains that baseline (and V4.9.1's third amendment in §§2.5.1–2.5.7) and integrates Amendments 4 (§2.5.8), 5 (§4.2), and 6 Axes 1–3 (§§12.1–12.3, with cross-references in §§5.1–5.3 and §7), plus review reconciliation notes. Each underlying policy retains its own approval status, and the entire master architecture remains pending final approval. No implementation conformance or operational readiness is asserted.

The existing architecture model remains unchanged:

- Four logical layers.
- Four functional features.
- Seven specialized engines.
- Five shared systems.
- Composition Root outside the four layers.

The two shared Presentation Foundations do not increase these counts.

The architecture document remains subject to explicit final user approval before it can become repository-wide authority or be published.

The repository tree inventory is complete for the specified baseline. The source inspection is selective, not a full audit of every file and call path.

*(Historical baseline note: in the original pre-publication draft, no GitHub file had been created or modified. This V5 file is tracked as a documentation-only revision on the review branch; no application source code, merge, protection rule, CI setting or release has been changed.)*

**Governing principle:** Preserve proven foundations, establish explicit ownership, evolve incrementally, and rebuild only when evidence justifies it.