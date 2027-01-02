> **Wiki section:** UI & Experience · **Status:** ESTABLISHED DESIGN INTENT; editor, API, and execution integration are not yet implemented as a complete workflow
> **Last Updated:** 2026-11-23

# Mission Profiles, Templates, Tasks, and Execution

This page defines how Admins and Players assemble reusable mission guidance from existing GalaxyGame templates and task definitions, assign operational targets, and observe execution. It complements [Admin Dashboard and AI Manager](03_admin_and_ai_manager.md), [Player View Architecture](02_player_view_architecture.md), and [AI Manager & Autonomous Coordinators](../services/ai_manager.md).

## 1. Core model

**ESTABLISHED INTENT — OWNER-CONFIRMED 2026-11-23**

Mission authoring is assembly of existing GalaxyGame building blocks. It is not a requirement to hand-write a new mission engine, duplicate task definitions, or manually prescribe every execution step.

Keep three related but distinct layers:

1. **Reusable task definitions:** Individual operational capabilities maintained in the shared Task Library. A task describes a unit of work and its requirements, inputs, parameters, constraints, and expected result as appropriate. Tasks are referenced by missions; mission profiles do not create private duplicate task definitions.
2. **Mission templates:** Reusable starting structures for common operational objectives and flows. Templates are location-independent where the operation permits and can organize task references, objectives, requirements, and relationships. Admins curate the shared template catalog.
3. **Mission profiles and configured runs:** A mission profile is a named, reusable set of guidance assembled from one or more templates and existing task definitions. A deployed mission/run is a particular execution configured for its actual target body/site, available assets, and current conditions. Runtime progress, task state, decisions, and outcomes belong to the run, not to the reusable template.

A mission is a repeatable operational flow toward an outcome—often establishing, supplying, or expanding a settlement—not merely one task or a rigid checklist. The AI Manager uses the profile as guidance, then selects, sequences, combines, and adapts available tasks to current conditions, dependencies, resources, capabilities, and delegated authority. The profile does not force a fixed sequence when conditions require a different valid plan.

### Mission data directories and scope (owner-confirmed 2026-12-25)

- `missions/` is the original mission collection across GalaxyGame; it is not limited to Luna.
- `missions/tasks_v2/` is the first extraction attempt for repeatable, reusable, world-agnostic JSON operations. Its intended scope is broader than Luna and the definitions are intended for both Player and AI Manager use.
- `missions_v2/` contains the prepared updated mission files currently under test; this prepared set is Luna-focused.

Do not confuse the prepared Luna mission set with the shared task library. A mission may reference reusable task definitions, but it does not turn the shared library into a Luna-only collection. This is the intended directory responsibility; actual file presence, reference resolution, and execution support must still be verified independently.

**Example:** A Venus atmospheric-harvesting mission is a repeatable flow: dispatch a suitably configured harvester, collect the atmosphere's current composition, return to the receiving location, offload into available storage, assess turnaround requirements, and repeat when operational conditions permit. Individual tasks implement reusable actions; the mission profile expresses the larger repeatable objective and operating guidance.

### Parameterized, reusable task execution

A task definition describes a reusable operation; a mission plan supplies the values for a particular execution. The task system must support passing parameters from the mission profile/plan, manifest, target, assigned craft, and validated outputs of prerequisite tasks. A task must not hardcode a particular equipment model when the operation is shared by a family of variants.

For example, one generic inflatable-tank deployment task receives the tank unit identifier from the manifest, along with the deployment site and applicable configuration. It resolves the supplied unit/blueprint and performs the common deployment routine: validate site and infrastructure prerequisites, deploy and connect the tank, partially inflate it, then arrange protective-shell printing. Mk1, Mk2, and Mk3 variants use the same task routine with their own manifest identity and supported parameters. The task engine must expose and validate the parameters and prerequisites needed by both NPC AI and future Player plan authoring.

Tasks may depend on operational services as well as physical equipment. A connected planetary umbilical hub is a common connection point through which compatible craft and equipment can exchange power, data, gases, and fluids. The task must verify that the required services are actually available; the mere presence of a hub is not sufficient. Cargo is different: connection does not teleport or merge inventories. Physical cargo movement belongs to logistics operations.

## 2. Admin, NPC AI, and Player responsibilities

**ESTABLISHED INTENT — OWNER-CONFIRMED 2026-12-22; extends the shared mission architecture confirmed 2026-11-23**

All participants use the same mission-plan definitions, reusable task library, parameter contract, and execution system. There is no separate NPC mission engine and no separate Player mission engine. The difference is who authors and manages a plan, whose assets it governs, and what authority applies.

- **NPC AI:** The AI creates, selects, and adjusts mission plans for NPC-controlled assets under NPC objectives, standing policies, simulation rules, and its delegated authority. NPC plans are the initial practical use cases while the task and mission-plan system is being developed.
- **Players:** Players will eventually create, customize, save, and assign plans for their own assets through a straightforward UI. They assemble plans from available reusable tasks and configure supported parameters, destinations, conditions, and policies; they do not need to write JSON or create a second execution system. The Player UI follows once the underlying tasks and plan capabilities are ready.
- **Admin:** Admin pages provide access to NPC mission plans and their execution. Authorized Admins can inspect plans and runs, install or select custom missions, and adjust NPC plans or behavior where permitted. Changing an NPC's standing behavior policy is distinct from editing one individual mission plan. Admin does not replace the NPC AI or create a parallel execution engine.
- **Shared capabilities:** Task definitions, mission-plan representation, parameter validation, prerequisite evaluation, scheduling/execution, and operational outcomes are shared. Interfaces apply role-, ownership-, and authority-aware views and actions over the same underlying system.

Admin mission tooling therefore has three connected responsibilities: maintaining the shared task/template catalog, managing or configuring NPC mission plans and behavior, and observing live/recent mission runs. These responsibilities remain distinct from one another; authoring screens do not replace operational monitoring.

## 3. Template-first Player profile creation

**ESTABLISHED INTENT — OWNER-CONFIRMED 2026-11-23**

Creating a new Player mission profile begins by loading the available template catalog, not by opening a blank document.

1. Load and present all available mission templates supported by the profile builder.
2. Let the Player choose a new name for the mission profile and select the template material to use as its starting point.
3. Copy the selected template definition(s) into a new, independently editable Player profile. Never edit or overwrite the shared source templates.
4. Preserve the template's structure, objectives, requirements, and task references as applicable.
5. Let the Player adapt the profile and select additional existing task definitions from the shared Task Library. Store references to those tasks; do not fork or duplicate their definitions.
6. Configure mission-specific parameters, constraints, preferences, and permitted asset scope.
7. Assign or discover the target location according to the mission type (Section 5).
8. Validate the assembled profile and save it as a Player-owned reusable mission profile.

Whether a particular profile is based on one template or combines selected reusable template material must follow the existing mission/template format; do not invent a new composition schema before auditing the source files. The copy operation creates the Player's own profile, not ownership of or edit rights to shared templates and task definitions. Later changes to shared definitions require an explicit compatibility/version policy; do not silently rewrite saved Player profiles.

## 4. Admin authoring and JSON editing

**ESTABLISHED INTENT — OWNER-CONFIRMED 2026-11-23**

Admin needs tools to maintain both shared tasks and reusable mission templates/profiles. The authoring interface must work with existing GalaxyGame JSON definitions and schemas rather than introducing a parallel Rails-only data model.

Use a **custom JavaScript JSON editor** integrated into the existing Rails/Stimulus UI. This is a GalaxyGame editor component, not a commitment to a particular third-party gem or editor package. It should support:

- loading an existing task, template, or profile document;
- readable structured editing for common fields and relationships;
- direct raw JSON editing for advanced users;
- synchronized structured and raw representations of the same document;
- formatting and syntax validation;
- schema- and reference-aware validation where authoritative schemas exist;
- useful validation messages for missing task references, incompatible parameters, unresolved locations, and unmet prerequisites;
- preview/diff before saving and clear save/cancel behavior;
- preservation of source identity, version/provenance, and ownership boundaries.

Admin Task Editor edits shared task definitions. Admin Mission/Template Designer assembles reusable flows by selecting task definitions and expressing relationships, conditions, and desired outcomes supported by the actual format. Player Mission Profile Editor reuses the component but restricts editing to Player-owned profile fields and permitted references. The Player does not receive the shared Task Editor or shared Template Manager.

The editor must load and preserve existing formats. Before implementation, audit the actual template catalog, mission profile files, task files, schema/version mechanisms, and missions_v2 structure. Do not infer that similarly named legacy and V2 directories are interchangeable.

## 5. Mission target and location assignment

**ESTABLISHED INTENT — OWNER-CONFIRMED 2026-11-23**

A mission's target is not always a generic location string. Location selection depends on the mission environment and the information currently known about the target.

For a surface mission:

1. Select the **celestial body** (planet, moon, or other supported body).
2. Determine whether the intended surface site is already known and sufficiently characterized.
3. If known, select the specific site using the location representation supported by the game: for example a named region/site, coordinates, settlement, natural feature, or discovered deposit.
4. If the site is unknown or insufficiently characterized, select or create a prerequisite **survey mission** for that body/area. The follow-on operational mission must retain a dependency on the survey result rather than pretending the target is already known.
5. After survey results are available, select the discovered/validated site and configure the follow-on mission.

Other mission environments may target an orbital location, station, route, system, settlement, or other supported object. The editor should present target selectors appropriate to mission and task types rather than forcing every mission through a surface-site picker.

### Survey as a prerequisite and discovery operation

Survey is an operational mission in its own right, not merely a UI search step. It deploys suitable survey assets to gather information and can establish persistent discoveries for later operations. For geological deposits, survey characterizes/discovers a deposit record; it does not create the underlying material. Subsequent mining or extraction must debit the authoritative geological inventory and transfer extracted material through the normal resource-accounting path. Repeated surveys should update the same persistent deposit/discovery record rather than create duplicate deposits.

A mission profile may express a dependency such as: survey the selected body/region → evaluate discovered sites → use a qualifying site for the follow-on surface operation. The AI Manager should recognize unresolved target knowledge and missing survey prerequisites, recommend or arrange the survey when authorized, and keep the dependent mission blocked or pending until the required evidence exists.

**Example:** To create a lunar polar-resource mining mission, the Player selects Luna. If a suitable PSR deposit/site is already surveyed, they can select it. If not, they first create or select a survey mission for the relevant polar region, using suitable survey robots. Once the survey identifies and characterizes a qualifying deposit, the mining mission can use that discovered target.

## 6. Operational mission views

**ESTABLISHED INTENT — OWNER-CONFIRMED 2026-11-23**

Admin must retain mission execution and oversight views in addition to library and authoring tools. These screens observe actual running and recent mission runs; they are not replaced by template-building screens.

The operational workspace should support, as available from authoritative execution data:

- **Missions:** running, queued, completed, delayed, blocked, and failed runs.
- **Mission detail:** current task, progress, execution events, assets, resources, target, dependencies, exceptions, and results.
- **Planner:** proposed plans and replanning activity.
- **Decisions:** recorded AI Manager choices, rationale, evidence, constraints, and authority.
- **Patterns / learning:** reusable strategies and evidence from outcomes, without fabricating learning claims.
- **Performance:** operational outcomes and metrics.
- **Task Workbench:** task-level planning, assignment, execution, and troubleshooting.

Player operational views are scoped to the Player's own missions and assets. Admin may inspect broader/global operations and additional diagnostics using the same underlying records and, where appropriate, shared view components.

Clearly distinguish reusable mission definitions from mission runs. Editing a profile must not mutate an already-running execution; a run should retain the profile/template/task versions or equivalent provenance used to create it.

### Plans assigned to craft, communications, and logistics

A mission plan may be loaded or assigned to a craft for execution. Once a craft has received a plan and has the onboard capabilities, resources, and authority to continue, it can carry out that plan without requiring a live connection to the player or NPC decision-maker for every step. New remote instructions, plan changes, and status/acknowledgment messages remain subject to the established communications network and its delivery delays. A command's delivery, its execution, and the return of confirmation are separate events; remote state must not be presented as instant or necessarily current. See [Interstellar Communications](../engineering/interstellar_communications.md).

The plan may include routine multi-step operations such as: land at a named base → transfer a specified cargo list → refuel if needed (including an authorized purchase where a supplier and funds are available) → verify readiness → proceed to the next location. These are compositions of reusable tasks and conditions, not hardcoded mission types.

Inventory inspection and physical cargo movement are separate. The UI should make it practical to inspect inventory across the player's accessible/connected crafts and base storage and request transfers between them, while preserving each inventory's actual location and ownership. A transfer request is not an instantaneous inventory move: logistics robots must be available, cargo must fit in the source/destination and transport capacity, and physical movement takes time. The hub's shared power/data/gas/fluid connections do not themselves move solid cargo. When communication is delayed, remote inventory/status information and transfer requests may also be delayed.

Exact logistics throughput, transfer-time formulas, queue priorities, communications presentation, and the amount of automation exposed to the player remain gameplay-tuning questions. Keep the model capable of representing these constraints without locking premature balance values; tune them against actual play once the systems are exercised together.

## 7. Shared API and domain boundary

**ESTABLISHED ARCHITECTURAL DIRECTION — OWNER-CONFIRMED 2026-11-23**

The API should expose shared game resources and operations with role- and ownership-aware authorization/projections. Do not build separate Player and Admin APIs that duplicate business rules.

Candidate resource concepts include world/system/celestial-body and discovered-location data; settlements and infrastructure; task definitions and task-library references; mission templates and Player-owned mission profiles; mission runs, task executions, dependencies, events, and outcomes; AI Manager decisions, policies, delegated authority, and evidence; asset/craft/rover availability and capability information; and survey observations and persistent discoveries.

The Player and Admin clients may receive different projections and authorized actions over the same underlying resources. Admin has shared-library management and global oversight permissions; Player has ownership-scoped profile management and asset-delegation permissions. Authorization and validation belong in the authoritative game application, not only in client-side visibility rules.

The prototype may use fixture data to design and test these workflows. A screen that needs information unavailable from the proposed API should expose that requirement during UI/API planning, before backend contracts are finalized.

## Execution foundation for AI Manager (ESTABLISHED ARCHITECTURAL DIRECTION)

Mission profiles and reusable task definitions are the work descriptions available to the execution layer; they are not the strategic decision-maker and do not execute themselves. The AI Manager determines which objective matters, selects and prioritizes appropriate work, and issues task direction. `TaskExecutionEngineV2` is the shared execution foundation intended to load and carry out those assignments through the supported task effects and domain services.

The operational chain is:

1. **AI Manager:** evaluates authoritative world state and chooses objectives, targets, priorities, and constraints.
2. **Mission/profile/task definitions:** describe reusable operations and their supported inputs and requirements.
3. **TaskExecutionEngineV2:** resolves and dispatches the selected work through the execution contract.
4. **Domain services and deployed units:** perform the actual construction, harvesting, processing, transfers, maintenance, and other supported operations.
5. **Authoritative state and operational feedback:** persist what changed and expose genuine progress, completion, failure, and blockers for the Manager's next decision.

A successful loader call, handler return value, or log line is not proof that the assigned operation occurred. The execution path must be validated through persisted, observable domain outcomes. Event/status feeds must report real execution and domain records; missing producers are dependencies to resolve, not permission to invent Manager decisions or synthetic activity.

This is why the Manager may currently be wired to relatively few executable capabilities: strategic orchestration depends on EngineV2 and the domain systems being able to perform and report the work. Establish the required generic execution contracts and prove the Luna/HLT prototype path first. The Rake is a development harness and reference baseline, not the Manager's permanent operating script. Once the baseline is reliable, the Manager must independently plan and direct work through the shared execution layer without replaying Rake procedures.

**Scope boundary:** EngineV2/Rake readiness is both immediate prototype work and prerequisite foundation for AI Manager. This does not authorize premature AI Manager runtime implementation; strategic decision logic and Manager wiring remain gated on a working Luna Rake baseline.

## 8. Existing implementation and verification boundary

**SOURCE-VERIFIED DOCUMENTATION SNAPSHOT — 2026-11-23; not a complete runtime audit**

The repository contains legacy mission-profile and task work, a missions_v2 path family, mission/task JSON examples, and an older placeholder Mission Profile Builder controller. The existing Admin AI Manager mission, planner, decisions, patterns, and performance views are operational-oversight foundations, not a complete shared template/task authoring system.

The checked-in V2 test examples under `data/json-data/missions_v2/` are distinct from the generic task-library path expected by the engine. The repository currently tracks one precursor profile and two task JSON examples in that test directory. `TaskExecutionEngineV2#load_task_library` reads `GalaxyGame::Paths::TASKS_V2_PATH`, which resolves to `missions/tasks_v2/`; that directory is absent from the current tracked repository tree. The newer `MISSIONS_V2_TASKS_PATH` resolves to the checked-in test examples, but the generic loader does not use it. As a result, the generic loader does not discover the two checked-in V2 arrival tasks. Establish whether the broader draft task library exists outside the tracked tree and decide how the Luna test examples should be loaded before designing a live library integration. Do not describe either set as production-ready or assume the current engine composes and executes all task references.

The prototype's Admin Task Library, Mission Library, Player My Missions, Player detail/form, and operational oversight screens are UI foundations/fixtures. The Player form is not yet a persisted mission-profile editor. A complete custom JSON editor, template-copy workflow, task selection, target discovery, validation, persistence, and API integration remain to be implemented and reviewed.

Before implementation, inspect the current main-game source and data files again. Code wins for current behavior; owner-confirmed design intent in this page wins over stale placeholder comments or older proposed workflows when defining the target. Record unresolved schema and loader conflicts rather than silently choosing one.


### Legacy Luna Rake pipeline prototypes — source-verified snapshot (2026-12-19)

The two checked-in Luna pipeline Rake files remain prototypes rather than a verified V2 execution path:

- `lunar_base_pipeline.rake` and `lunar_base_with_isru_pipeline.rake` both instantiate the legacy `AIManager::TaskExecutionEngine`, read its internal `@task_list`, and use instance-variable mutation to attach settlement/mission state.
- Both scripts contain manual Earth/Luna creation fallbacks instead of relying solely on the canonical seeded Luna record.
- The non-ISRU script creates a `ConstructionJob` directly and manually fulfills material requests and marks the job/feature complete rather than exercising a verified construction-service lifecycle.
- The ISRU script defines a `LunarBaseProductionService` inside the Rake file. Its own comments identify database operations as stubs, although the script also performs direct inventory/material-pile mutations for demonstration.

These scripts are useful historical smoke-test prototypes, but they do not prove that the V2 task engine, mission profile, manufacturing services, construction services, inventory accounting, and settlement lifecycle work together end to end. The May 1, 2026 backlog task proposes replacing the legacy engine and direct service/model calls; its suggested constructor signature and service substitutions must be checked against the current APIs and data before any implementation. Do not treat the archived Rake scripts or the old task's proposed calls as a canonical execution contract.

## 9. Open implementation details

- Exact canonical template directories and schemas, and the concrete references from the prepared Luna mission set under `missions_v2/` to the broader reusable task library under `missions/tasks_v2/`; the original `missions/` collection remains a separate, broader source of mission examples and operational knowledge.
- The actual schemas and version/compatibility rules for templates, profiles, phases, tasks, and mission runs.
- Whether and how multiple templates can contribute to one profile under the existing formats.
- The location/site identity and survey-result contracts used by the mission/task data.
- How survey missions publish persistent discoveries and how dependent missions consume them.
- The custom editor's structured controls and validation implementation.
- Save/versioning, profile cloning, task/template update compatibility, and mission-run provenance.
- Exact API endpoints and response projections, after shared resource and authorization requirements are mapped.

These are implementation and schema questions; they do not reopen the established task/template/profile separation, template-first creation, shared AI Manager, or survey-before-unknown-site workflow.


## 10. Prototype UI mapping and current checkpoint

**PROTOTYPE DESIGN / IMPLEMENTATION NOTE — 2026-11-23**

The UI prototype should express the workflows above as navigable workspaces, not create one page per task file or treat task definitions as executable mission plans.

Current Admin AI Manager prototype destinations include:

- **Operations overview:** selected-system context, work requiring attention, current objectives, and links into operational work.
- **Task Workbench:** task queue, task detail/provenance, proposed plan review, and execution/activity inspection. These are replaceable mock fixtures and do not dispatch assets or alter simulation state.
- **Decision Log:** decision rationale, source, authority, outcome, and linked task context.
- **Mission Monitor / run detail:** operational runs and history, kept distinct from reusable definitions.
- **Shared Task Library:** reusable task catalog and task inspection.
- **Mission Library:** reusable mission/template examples and their task references.

The Task Library has navigable task-detail and Task Definition Editor routes. The editor is seeded from the two checked-in experimental V2 arrival-task examples (Venus and Titan), not invented production records. It provides synchronized structured fields for name, description, and prerequisite references alongside raw JSON editing, formatting, syntax checking, and a client-side document preview. It does not persist changes, edit repository files, validate against an authoritative schema, resolve task references, validate effects, or change mission runs. Referenced prerequisite placeholders without complete source documents remain inspection-only.

The next design/implementation work is the Admin Mission Template Designer: assemble reusable flows by selecting existing task definitions and expressing supported objectives, requirements, and relationships. Audit actual template/profile formats before adding composition controls. Keep authoring separate from live/recent mission-run monitoring and preserve source/version/provenance boundaries.

The legacy AI Manager performance, planner, and patterns screens remain in the prototype inventory but contain placeholder/mock presentation and controls. Do not label fixture values as live performance or claim that inert controls perform real simulation actions. Reconcile these pages against the established operational workspace requirements before deciding whether to retain, reshape, or retire them.


## 11. Mission examples as capability-discovery probes

Mission examples should be used throughout design and planning to discover missing capabilities and dependencies, not only to demonstrate a workflow after it has been designed. A concrete mission can reveal that a planned operation depends on a shared system that was never included in its original phase, or that an older design already contains useful intent worth preserving.

When a scenario exposes a dependency, trace it beyond the immediate mission: identify earlier consumers, shared systems, existing code and tests, related wiki decisions, and older task records. Capture the durable decision in the owning wiki page and create or refine a thin draft in the appropriate capability group. Link downstream mission drafts to shared prerequisites rather than duplicating their design. Keep scenario-derived work in draft until separately reviewed and approved; examples do not authorize implementation or force a fixed mission sequence.

For example, planning Phobos and Deimos mining prompted questions about composition and prospecting. Following those questions exposed deterministic lazy resource-deposit materialization as a shared prerequisite, including for the earlier Luna PSR ice-mining workflow. The survey and resource-discovery wiki and the astronomy foundation draft group own that shared capability; the moon-outpost plan remains downstream and provisional.
