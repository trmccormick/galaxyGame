# Survey, Body Characterization & Resource Discovery

**Status:** Established gameplay direction; generation/discovery ownership and runtime integration remain open for implementation review.  
**Scope:** StarSim, hybrid/procedural body generation, survey missions, geological discovery, and AI Manager planning.

This page defines how GalaxyGame turns incomplete astronomical knowledge into progressively better in-game knowledge. It applies to asteroids and other small bodies, moons, planets, and generated systems. It is a foundational capability, not a Phobos/Deimos-specific feature.

## 1. Core principle: distinguish the body from what is known about it

A celestial body can exist in the game before its detailed composition or resource distribution is known to the player or AI Manager.

Keep these concepts separate:

1. **Known source information:** real astronomical observations, catalogs, published classifications, and other evidence available for the body.
2. **Derived properties:** values calculated from known measurements and physical constraints, with the calculation and source provenance retained.
3. **Generated properties:** plausible values created where real information is unavailable. They must be consistent with the body's known or generated physical characteristics and reproducible from the generation inputs/seed.
4. **Survey observations:** measurements collected by in-game survey operations. Observations are evidence, not automatically accepted truth.
5. **Accepted discoveries / active estimates:** the current best characterized values, including confidence, uncertainty, and any unresolved conflicts.
6. **Authoritative physical inventory:** the underlying material that can actually be extracted, stored, processed, or depleted.

The game must not treat an unknown property as zero, absent, or proof that a resource does not exist. Nor should a survey create physical material simply because it reveals a deposit.

## 2. Real-data, hybrid, and procedural starting points

The same discovery framework must work regardless of how the body entered the game.

- **Real-data body:** use available observations and published properties as the starting evidence. Preserve source, date/epoch, units, measurement limits, and provenance. Do not imply that a broad published classification provides detailed knowledge of every location or the interior.
- **Hybrid body:** preserve supplied real/source fields. Derive constrained missing values where possible, and generate only the remaining unknowns. Keep observed, derived, and generated values distinguishable.
- **Procedurally generated body:** generate a plausible starting characterization from body class, physical properties, formation/context inputs, and other available constraints. Record the generation method and seed so the hidden world model is reproducible.
- **Incomplete or early test data:** allow a body to enter play with plausible but incomplete information. Do not block ordinary play on exhaustive scientific completeness, and do not silently rewrite the original generation seed when later evidence improves the active model.

The generator should establish a plausible underlying model even when it has no real-world measurements to use. Survey missions progressively reveal estimates from that model.

## 3. Body classifications provide priors, not fixed resource manifests

A broad classification is a starting constraint, not a complete composition declaration.

For example, an asteroid classified as a **rubble pile** can inform probable structural characteristics: it may be an aggregate of constituent material, have substantial porosity, contain voids and irregular internal packing, and exhibit variation between surface material and deeper regions. That classification does not tell the game the exact mineralogy, resource grades, deposit locations, depth, or accessible quantities.

Likewise, other asteroid classes, moons, and planetary types should have their own plausible priors and physical constraints. The generator may draw on known astronomical relationships and real-world body examples, but must not turn a broad class into a guaranteed resource list.

For bodies without sufficient real data, the generated model should be spatially variable where appropriate. Composition and resource distribution need not be uniform across the whole body. A survey of one site should not automatically characterize every other site or the entire interior.

**Important:** Phobos and Deimos must not receive fixed resource compositions in advance. Their classifications and any available source information provide priors; survey results determine what the game reveals about their individual bodies and sites.

## 4. Survey progressively reduces uncertainty

Survey is an operational mission that deploys suitable assets and instruments. Different survey capabilities reveal different kinds of information and have different coverage, resolution, depth, cost, and confidence.

Survey operates at more than one scale. An **orbital survey** is a body-level characterization pass: it can estimate overall composition, identify likely material classes and broad resource-bearing regions, and report confidence/uncertainty at the resolution supported by its instruments. It does not, by itself, establish exact deposit coordinates, depth, grade, recoverable quantity, or mine-ready accessibility. A body-level composition estimate must not be presented as a precise resource map.

A **local prospecting survey** follows at selected candidate sites. Higher-resolution mapping, geophysical instruments, surface sampling, or probes can narrow the location and characterize a particular deposit. The exact method and confidence depend on equipment, coverage, and depth sensitivity. A mining plan should require local evidence appropriate to its extraction method; orbital composition alone is not sufficient to select a specific mine face or claim a precise deposit.

Potential observation families include:

- Remote optical and spectral observations for broad surface/material characterization.
- Thermal observations for surface and subsurface-property clues.
- Shape, rotation, and close-range mapping for terrain, boulder fields, slopes, hazards, and operating conditions.
- Radar, gravity, seismic, or other geophysical observations for constraints on internal structure, layering, density distribution, voids, and material boundaries.
- Surface sampling and laboratory analysis for more direct identification at specific locations.
- Subsurface probes or drilling where the mission has the equipment and access to perform them.

These are capability categories to evaluate against existing game assets and mission systems, not a requirement to implement every instrument at once.

A survey result may provide:
- probable composition or material classes;
- estimated proportions or ranges where justified;
- confidence and uncertainty;
- spatial coverage and resolution;
- estimated depth or sensitivity range;
- at orbital scale: broad candidate resource-bearing regions and composition estimates, with explicit spatial-resolution limits;
- at local prospecting scale: candidate deposit location, grade/concentration, quantity, depth, and accessibility estimates when supported by the instruments and coverage;
- terrain, hazards, cavities, voids, and possible protected-site features;
- provenance, instrument/method, timestamp, and links to supporting observations.

A survey may be inconclusive, partial, or contradictory. Repeated or more capable surveys should refine the same persistent body/site/discovery knowledge rather than create duplicate discoveries. A later result may revise an earlier estimate; retain the history and evidence behind that revision.

Do not imply that a surface spectrum confirms the deep interior, that one sample represents an entire body, or that every survey can identify exact quantities. Match the claim to the capability and coverage of the survey.

## 5. Discovery, geological inventory, and extraction

The runtime architecture must preserve the distinction between knowledge and physical state.

- A survey gathers evidence and may establish or refine a persistent discovery.
- A discovery is a characterized estimate/record; it is not itself a new physical resource.
- The authoritative geological inventory represents the material that physically exists in the modeled world, whether fully characterized yet or not.
- Extraction consumes/debits that inventory and transfers material through the normal resource-accounting path.
- Estimates of total quantity, accessible quantity, recoverable quantity, and economically viable quantity must not be conflated.

The exact implementation boundary between initial resource-distribution generation, lazy materialization of undiscovered deposits, local-prospecting-triggered discovery, and the geological inventory remains an architecture question. This is an early gameplay dependency, not something to postpone until Phobos/Deimos: before constructing Luna's PSR ice mines or other mine facilities, validate the lazy materialization path. The first validation should be automated RSpec coverage outside the game runtime/demo loop. The tests must establish deterministic materialization from pre-existing hidden inventory, idempotency across repeated surveys/requests, no resource duplication or minting, and correct extraction/depletion accounting. Do not assume those behaviors are already tested or implemented. Existing design notes have described both initial generation and survey-triggered placement. Inspect and reconcile current models, services, fixtures, and tests before selecting ownership. If a deposit record is first materialized when surveyed, it must represent a deterministic part of the already-defined underlying world/inventory; survey must not mint resources.

## 6. AI Manager behavior

The AI Manager should reason from the knowledge actually available to it, not from hidden generated truth.

- Recognize when a target body or site is unknown or insufficiently characterized.
- Identify which survey evidence is needed for the next decision.
- Recommend or arrange a suitable survey when authorized and when required assets are available.
- Keep dependent mining, construction, or settlement missions pending until their required evidence exists.
- Evaluate returned observations and discoveries, including uncertainty and conflicting evidence.
- Select follow-on prospecting, extraction, processing, fabrication, site preparation, or expansion based on discovered conditions and operational constraints.
- Request more survey work when the expected value of additional information justifies its cost.
- Avoid assuming that two bodies with the same broad classification have identical resources or require identical outpost architectures.

The AI Manager may use discovered data to compare development options, but it must not use hidden generated composition as if it were already known to the operator.

## 7. Example: a generated rubble-pile asteroid

1. StarSim creates an asteroid and classifies it as a rubble pile. Its physical and material model is generated from plausible constraints and a recorded seed; the exact composition and deposits remain unknown to the player.
2. An orbital survey maps shape, surface properties, and candidate material regions. The result reports probable material classes and uncertainty, not a guaranteed mine plan.
3. A higher-resolution survey or sample mission investigates one candidate site. Its evidence refines the composition and deposit estimate for that location.
4. The AI Manager evaluates whether the discovered material, access, power, equipment, and logistics justify a small mining operation.
5. Extraction consumes the corresponding geological inventory. Further surveys may reveal additional sites or revise earlier estimates.

This example is illustrative of the intended data flow, not a fixed asteroid composition or a claim that the full pipeline is already implemented.

## 8. Implementation status and required review

Current wiki intent already describes survey as a prerequisite/discovery operation, persistent survey findings, survey-based refinement of generated properties, and the separation between resource generation, discovery, and extraction. It also records unresolved ownership between StarSim, AI Manager, and possible supporting services.

This page clarifies the intended behavior; it does **not** claim that the complete generation-to-survey-to-discovery pipeline is implemented.

The implementation task must inspect:
- all active StarSim generation paths, including real-data loading, hybrid seed completion, and procedural generation;
- body classifications and available physical inputs;
- current celestial-body, sphere, geological-feature, deposit, and inventory models;
- survey/scouting mission definitions, execution services, assets, and results;
- discovery persistence, resource lookup, and extraction accounting;
- AI Manager prerequisite detection and follow-on planning;
- existing specs, factories, rake scripts, and test/demo paths.

Separate verified behavior, reusable existing code, missing capability, historical/legacy behavior, and unresolved design decisions. Record contradictions in `NEEDS_REVIEW.md` rather than silently choosing between conflicting ownership assumptions.

### Prior-work reconciliation notes

The earlier resource-deposit work is relevant prior art, not a greenfield specification:

- The GalaxyGame source contains a `ResourceDeposit` model, migration, factory, and model spec. The model currently validates required fields, nonnegative/current-vs-initial mass, and exactly one location. Its spec constructs an unsaved `ResourceDeposit.new` and checks those validations; the factory's `to_create` deliberately raises unless a `DepositSpawner` creates the record. This is not a test of lazy materialization or survey behavior.
- The migration enforces location-column exclusivity but has no uniqueness constraint for a deposit's body/site/material identity. The model has no deterministic materialization key or idempotency behavior. A non-unique index on the depositable association is not an idempotency guarantee.
- A repository-wide source search at the inspected main-branch snapshot (`2d057a6c8d31c6f340d3a56730b78991aa708a8e`) found no `DepositSpawner`, `DepositSpawnerService`, `PlausibilityEngine`, or production `ResourceDeposit` creation/caller path. The old architecture plan still lists these as NEW/TODO. This is a source-search finding, not proof that no untracked/local work exists.
- The Geosphere already stores volatile reservoirs by compound and location, including locations such as `polar_caps`, `surface_ice`, and `subsurface`. That is useful prior inventory state, but it is not yet connected to spatially located `ResourceDeposit` records. The separate Geosphere audit documents that current processing paths can read stored volatiles without decrementing the reservoir; do not treat those paths as a proven mass-conserving PSR mining transaction.
- The May 2026 review-folder designs describe plausibility, equipment gating, and lazy deposit-record creation on survey. Some examples use randomized deposit/cluster creation. Preserve the useful geological constraints and equipment-visibility concepts, but do not carry forward random resource creation. Any lazy record materialization must deterministically represent a portion of pre-existing hidden inventory and preserve mass accounting.
- The 2026-08-02 data-driven celestial-body-generation task is stored under completed but explicitly says its completion claims were false and it was reopened. It is not evidence that general body-generation work is complete; inspect its NEEDS_REVIEW #7 record and current StarSim implementation.
- The review-folder GeosphereInitializer procedural-architecture note proposes deriving geosphere properties from physical parameters, preserving JSON-specified > computed > nil precedence, distinguishing observed/modeled/generated confidence, and avoiding rand()-based derivation. Treat these as prior design proposals to verify against the current initializer and StarSim consumers, not as proof that the full procedural path exists.
- The older seismic-survey task concerns asteroid structural integrity for relocation/hollowing, not mineral/resource characterization. Small-body terrain generation is also a separate terrain capability.

These are audit starting points, not a replacement for checking current source, tests, data, and the active StarSim handoff.
 
## 9. Reuse shared StarSim and game assets before creating new systems

This capability should build on shared GalaxyGame data and services wherever their current contracts fit. Do not create a parallel survey-only astronomy, body, material, or inventory framework without first auditing the existing assets.

Known reuse candidates from the current wiki/source audit include:

- **StarSim generation paths:** `StarSim::SystemGeneratorService`, `StarSim::ProceduralGenerator`, `StarSim::SystemBuilderService`, and optional `StarSim::AccretionSimulationService`. Survey/discovery should complement these paths rather than create a second body-generation pipeline.
- **Shared astronomy lookup services:** `Astronomy::BaseTapClient`, `Astronomy::Result`, `Astronomy::SimbadClient`, and `Astronomy::NasaExoplanetArchiveClient` already exist in source with isolated specs. They are not yet validated against live providers or integrated into StarSim. Where useful, they can supply source observations/identity data; they are not themselves the in-game survey engine and must not be represented as one.
- **Celestial-body and sphere models:** existing body, sphere, and geosphere records may already hold physical characteristics or material state. Audit their actual fields, associations, units, initialization paths, and consumers before adding another composition store.
- **Existing material and inventory services:** reuse canonical material records, lookup services, inventory transfers, and extraction/depletion accounting. A survey discovery should reference the appropriate material identities rather than invent a second material catalog.
- **Geological features and natural structures:** inspect existing crater, cavity, geological-feature, and terrain/site representations for reusable spatial anchors and discovered-feature data. Do not assume these models already provide a complete survey/discovery lifecycle.
- **Mapping and resource-positioning work:** existing `PlanetaryMapGenerator`, `ResourcePositioningService`, and Earth-specific map-generation work are audit candidates, not automatically approved dependencies. Their scope and evidence semantics differ; reuse only the parts that fit after inspection.
- **Mission and AI Manager infrastructure:** reuse existing mission prerequisites, task execution, asset deployment, and AI Manager coordination where their current behavior supports survey operations. Avoid implementing a separate survey scheduler if the existing mission framework can express the work.

The shared astronomy integration boundary is explicit: StarSim and mapping should use common source-aware records and shared provider transport rather than ad hoc per-consumer API calls. The current astronomy clients expose informal result metadata, not a durable observation/provenance model. Astronomy::BaseTapClient is new and not fully tested/validated: isolated specs exist, but live-provider compatibility and consumer integration remain open. Treat it as existing work to verify and build on, not as a production-ready foundation or a reason to create another transport client. Survey work should define only the additional observation/discovery records actually required, and should not preemptively build an elaborate catalog cache or comprehensive astronomy schema.

The task must produce a **reuse map** showing each candidate asset as:
- reusable as-is;
- reusable with a small adapter/extension;
- not suitable for this use;
- incomplete or unverified and requiring a separate prerequisite; or
- unresolved pending an owner decision.

Record concrete file/class references and evidence. Do not infer implementation from a wiki mention or class name alone.

## Related wiki references

- [StarSim, Unit Simulation Boundaries & Protection Classes](../design/starsim_and_protection_classes.md)
- [System Blueprints & Procedural Generation](../astronomy/system_blueprints.md)
- [Mission Profiles, Templates, Tasks, and Execution](../ui/07_mission_profiles_tasks_and_execution.md)
- [Admin Dashboard and AI Manager](../ui/03_admin_and_ai_manager.md)
- [AI Manager & Autonomous Coordinators](../services/ai_manager.md)
- [Celestial-Body Sphere Models & Environmental Interactions](../technical/sphere_models_and_interactions.md)


## 10. A managed shared astronomy / planetary-science package is an option, not a decision

StarSim and survey operations may eventually benefit from a common managed library for stable scientific/domain capabilities that both genuinely use. Candidate areas could include source adapters, neutral astronomy representations, coordinate/unit utilities, and reusable physical calculations. The actual boundary must be discovered from completed StarSim work, existing clients, their callers, and tests.

Keep ownership separate:

- StarSim owns system creation, procedural generation, seed completion, and generation orchestration.
- Survey/gameplay owns instruments, mission execution, observation collection, coverage, and discovery flow.
- GalaxyGame owns game-specific persistence, player/faction knowledge, authoritative resource inventory, extraction/depletion, AI Manager decisions, and mission orchestration.
- A shared library may own stable scientific/domain logic and neutral contracts only where multiple consumers demonstrably need them.

Compare retaining internal shared services, creating a bounded in-repository package, and extracting a separately versioned managed package. Prefer the least complex option that provides real reuse and manageable ownership. Do not assume a gem, separate repository, or package extraction is necessary.

This investigation must wait until current StarSim implementation/stabilization work settles. Inspect its resulting code, tests, decisions, and handoff before proposing package boundaries. Package extraction is not a prerequisite for survey implementation; a well-organized internal library may be sufficient.


## 10. Scenario-driven capability discovery and dependency planning

Mission examples and future-settlement scenarios are a continuing way to discover system requirements, not merely illustrations added after architecture is complete. Working through an operational example can expose a missing prerequisite, an existing design that was never connected to its consumer, a reusable capability shared by several worlds, or a stale assumption in an older task.

Use scenarios to ask: what must be known, what must physically exist, what equipment and services are required, what must happen first, what can be deferred, and which existing code/design already addresses part of the need? Then reconcile the answers against the wiki, source, tests, completed work, and review-task history. Capture durable intent and rationale here or in the owning wiki page; create or refine thin draft tasks for verified gaps and cross-group dependencies. A scenario is a discovery and validation tool, not automatic approval for implementation or a fixed sequence.

The Phobos/Deimos composition discussion illustrates this process. Asking how their individual resource potential would be characterized exposed the distinction between broad orbital composition surveys and local prospecting. Following that data flow exposed lazy deposit-record materialization as a shared capability. That capability is also required much earlier by Luna's PSR ice-mining workflow, so the dependency must be validated before Luna mines rely on it rather than waiting until the later small-body outposts.

Keep the planning layers connected:
- **Wiki:** durable intent, system boundaries, rationale, constraints, and unresolved decisions.
- **Draft task groups:** anticipated capabilities, bounded gaps, dependencies, evidence, and links to wiki authority. Draft status does not authorize dispatch.
- **Source and tests:** evidence of what is actually implemented and verified; do not treat a design note, rake demonstration, or task status as proof of runtime behavior.

See [Scenario-Driven Capability Discovery](../design/scenario_driven_capability_discovery.md) for the reusable planning method.
