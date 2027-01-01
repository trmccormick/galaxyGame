# StarSim World Generation, JSON Loading, and Small-Body Population

> **Status:** Established design intent with substantial existing implementation; targeted tuning, verification, and code organization remain in progress.
> **Last updated:** 2026-12-30

## Purpose and boundary

StarSim is GalaxyGame's **world-building system**. It establishes star systems and celestial bodies, completes or generates system data, writes generated JSON where applicable, and loads saved system JSON into the game database. It is not the mission simulator and does not execute mission phases, task actions, or mission outcomes.

**This is not a greenfield subsystem.** The project already contains substantial StarSim generation, hybrid-completion, JSON, and database-construction functionality. Current work should start by understanding and exercising those existing capabilities. The expected work is primarily tuning generation behavior, verifying contracts and edge cases, correcting specific gaps, and reorganizing overlapping code where useful—not replacing the system with a new architecture.

Keep three related but distinct responsibilities visible:

1. **Generate or complete world data** — produce a system seed or complete an existing seed while preserving supplied information.
2. **Persist and load world data** — save generated JSON where required and build database records from saved JSON.
3. **Materialize additional physical bodies** — establish or instantiate members of large populations such as asteroid belts, Kuiper-belt objects, and Oort-cloud objects when the game needs individual records. This is a separate population/lifecycle concern and is not a prerequisite for current StarSim stabilization.

Terrain/map generation and resource-deposit discovery are separate capabilities. Do not fold them into StarSim merely because they concern a celestial body.

## Established design intent

The following describes what StarSim is intended to do. These are design responsibilities, not a list of features that must all be newly implemented.

- **Known/predefined systems:** use curated or otherwise available system JSON as the source for constructing the game world.
- **Hybrid completion:** start from an existing system seed, preserve the supplied information and bodies, and procedurally fill missing content needed by the game. A seed may be sparse or rich; completion does not mean inventing a complete observed inventory.
- **Procedural systems:** generate a coherent system from scratch when no suitable predefined seed is available. This remains a valid path and must not depend on an external astronomy provider.
- **Real-star anchoring and catalog enrichment:** when useful data exists, real catalog identity, astrometry, and known planetary information may anchor or constrain generation. Observed values and generated values must remain distinguishable, with provenance retained. A real-star match is optional; unavailable catalog data must not block world creation.
- **JSON as the world-data handoff:** generated or curated system JSON is a durable representation used by the world-building pipeline. `StarSim::SystemBuilderService` is the JSON-to-database construction path for named/predefined system data; the Sol and Gaia calls in `galaxy_game/db/seeds.rb` demonstrate this use. Do not assume every orchestration path currently uses the same loader: the random procedural path has a separate `fallback_build` implementation whose coverage needs verification.
- **Initial world state versus ongoing simulation:** StarSim establishes the initial system and body data. It does not own mission execution, and it should not silently become the owner of later environmental evolution, terrain/map authoring, or player survey state. Generated values are an initial model, not immutable truth; other systems may refine them as better information becomes available.

### Converging hybrid-completion experiments (2026-12-30)

Owner-shared Alpha Centauri experiments demonstrate the intended seeded-completion workflow in practice: start with partial known system data, retain the supplied stars and known planets, let StarSim add missing planetary/world content, and produce a completed system usable by the game. The examples show template-derived additions and game-facing planetary attributes alongside the retained astronomical seed. The owner reports that this workflow has been exercised successfully, while emphasizing that StarSim still needs substantial tuning and is not the current main priority.

This evidence reinforces the existing design intent; it does not establish a finalized JSON contract or prove that every value is scientifically validated. Historical examples expose follow-up questions around stable identifiers, per-star orbital relationships and calculations, physical consistency/units, atmosphere representation, duplicated environmental attributes, and the distinction between observed data, generated/template-derived content, and game-specific state. The examples and their limits are documented in [System Blueprints & Procedural Generation](system_blueprints.md#hybrid-completion-experiments-are-converging--historical-evidence-2026-12-30).

Treat the old outputs as experimental comparison material. Recheck each issue against current source and tests before creating or updating an implementation task. Do not revive the examples as a canonical schema, expand current priorities, or redesign StarSim around them.

## Progressive astronomical accuracy and playability

**The acceptance question is whether a generated system is good enough to play on, not whether every generated value is scientifically exact.** StarSim already provides the generation routes; imperfect realism in some procedural outputs is a tuning concern unless it prevents the system from functioning or creates a gameplay-breaking contradiction.

Generated data may be approximate, incomplete, or incorrect. This is expected to be manageable through two complementary improvement paths:

- **Generator tuning:** improve generation rules and defaults over time. These changes improve future generated systems; they do not require every existing system to be regenerated.
- **Survey and observation:** gameplay systems can update the existing system's data as players or NPCs obtain better observations. Surveying may correct, refine, or increase confidence in previously generated estimates.

This is a progressive-accuracy model: initial data makes a system available for play, and later generator improvements and in-game observations improve its quality. The game should retain enough source/provenance and uncertainty information to distinguish observed facts from generated estimates where the data model supports it.

### How to classify generation findings

When tests or reviews identify an unrealistic or inconsistent value, classify its impact before creating a fix task:

1. **Playability defect:** prevents generation, persistence, loading, or normal gameplay, or creates a contradiction that breaks a game system. Address within stabilization when in scope.
2. **Accuracy/tuning issue:** scientifically unrealistic or imprecise, but the system remains usable. Record it for bounded generator tuning; it need not block playability.
3. **Survey-correctable information:** an initial estimate or unknown that can reasonably be refined through later observation. Preserve this as a supported gameplay improvement path rather than forcing perfect initial generation.
4. **Future enhancement:** quality or realism improvement that does not affect the current playable path. Keep it in the appropriate future-work lane.

Surveying updates the game's knowledge of modeled bodies and properties; it does not create physical bodies or resource deposits merely because something was surveyed. The survey/knowledge implementation remains outside StarSim's responsibility, even though StarSim's generated data must be suitable for later refinement.

The intended generation routes are options, not a mandatory sequence. A known system may be loaded directly; an incomplete seed may be hybrid-completed; a real star with no useful planetary seed may anchor a system generated from scratch; and a fully procedural system without a real-world counterpart remains valid.

## Existing implementation and current work posture

The principal services already present include:

- `StarSim::SystemGeneratorService` — selects and orchestrates a system-generation route.
- `StarSim::ProceduralGenerator` — creates procedural system seeds and completes existing seeds through hybrid-generation methods.
- `StarSim::SystemBuilderService` — reads named system JSON and creates the corresponding database records.
- `StarSim::AccretionSimulationService` — optional planet-generation path used by the procedural generator when accretion mode is enabled.

Work should proceed from the current implementation and its tests:

1. Confirm the intended output contract and preserve existing source/observed data during hybrid completion.
2. Tune procedural generation quality and consistency using focused audits and tests, rather than assuming the generator needs to be rewritten.
3. Verify JSON serialization, identifier handling, body-category coverage, and the database-loading paths.
4. Reorganize or extract shared code only where the audit demonstrates duplication or inconsistent behavior, keeping the established generation routes intact.
5. Validate the astronomy provider clients and integrate them as optional enrichment where appropriate; provider availability must not become a hard dependency for procedural generation or JSON loading.

A source-level discrepancy is an investigation item until a focused test or runtime check confirms its impact. Do not turn an observed implementation difference into an automatic mandate for a broad refactor.

## Current generation and loading paths

`SystemGeneratorService#generate!` selects a route based on whether the solar-system identifier exists in `Lookup::StarSystemLookupService`:

### Predefined JSON

For a system known to `StarSystemLookupService`, `SystemGeneratorService` normally delegates to `SystemBuilderService.new(name: identifier).build!`. The builder reads the corresponding JSON file and constructs ActiveRecord objects.

The seed setup in `galaxy_game/db/seeds.rb` demonstrates this JSON-to-database role directly: it invokes `SystemBuilderService` for `sol-complete` and `AOL-732356`. The saved JSON is the input to world construction; this loading step is not mission execution.

### Sol JSON file roles and source selection — source audit 2026-12-31

The owner has clarified that the two Sol files have different current roles and that neither is final or frozen:

- `sol.json` is an intentionally slim testing subset (16 bodies, with `celestial_bodies` grouped into category arrays).
- `sol-complete.json` is the fuller current Sol dataset (49 bodies, with `celestial_bodies` as a flat array). It is the more complete current reference, not an immutable or finalized data/schema contract.
- Future work is expected to adjust and extend Sol JSON. Do not interpret “complete” as exhaustive or permanently complete; Sol itself remains an evolving, incomplete baseline that StarSim may extend.

The current source has a concrete selection discrepancy:

- `Lookup::StarSystemLookupService#fetch('Sol')` and `#fetch('SOL-01')` explicitly prefer `sol.json`, falling back to `sol-complete.json`. The code comment identifies the smaller file as the scaled-down testing version.
- `galaxy_game/db/seeds.rb` directly invokes `SystemBuilderService.new(name: 'sol-complete')`, which resolves the fuller file by its filename.
- `SystemGeneratorService#generate_from_predefined_data` passes the existing system identifier to `SystemBuilderService`. For a Sol identifier of `SOL-01`, that builder calls the special-case lookup and therefore selects `sol.json`.
- `SystemBuilderService#normalize_celestial_bodies_structure` supports both the grouped-hash and flat-array body shapes. The builder's ability to normalize both shapes does not establish which file each application path should select.
- The existing `StarSystemLookupService` spec verifies that Sol can be found by name and identifier, but does not assert the selected source filename or compare the resulting body inventory.

Consequently, the seed entry point and the identifier-based predefined-system path can construct different Sol body inventories from the same current data directory. This is a source-level finding; no runtime comparison or gameplay impact was established in this documentation review. The UI prototype currently mirrors the same lookup preference, and its read-only development mount does not settle the main-app source policy.

**Open decision:** establish whether these entry points are intentionally meant to use different Sol records, or whether they should share an explicit source-selection rule. If the slim file is intended only for testing, determine how that test role is selected without silently making it the default for identifier-based system construction. Preserve the ability for Sol's fuller record and schema to evolve. Do not change lookup code, seed behavior, JSON files, or production/API behavior until the owner confirms the policy. Add focused source-selection assertions only after that policy is agreed.

The two supplied Earth records match for the Planetary fields previously compared, but that narrow equality does not resolve the broader Sol inventory difference or the source-selection decision.

### Hybrid completion

Hybrid generation starts from an existing seed, preserves supplied bodies and their source information, and fills missing system content. The generic hybrid path is distinct from generating a system from scratch and from the Alpha Centauri-specific path. Preserve this distinction in tests, tasks, and documentation.

### Procedural generation from scratch

For an identifier without a predefined JSON record, `SystemGeneratorService` asks `ProceduralGenerator` for a system seed and writes the generated JSON outside the test environment. The inspected source then calls a separate `fallback_build` method rather than passing the in-memory seed through `SystemBuilderService`.

**Observed integration gap to verify:** the inspected `fallback_build` path creates stars and a limited set of planets directly; it does not appear to materialize all body categories emitted by the seed, including the generated asteroid collection. Treat this as a source-level finding requiring a focused test/runtime confirmation, not as a completed diagnosis or permission for an immediate refactor.

### Accretion mode

The current accretion path returns empty asteroid data. Do not assume that the optional accretion route also creates asteroid belts or small-body populations.

## Small-body populations: design intent and open implementation

Distinguish a **population model** from the **individual physical bodies** that belong to it.

- Explicitly placed or strategically important anchor asteroids may be represented as individual bodies in the system's source JSON.
- Large populations such as asteroid belts, Kuiper-belt objects, and Oort-cloud objects can be represented by population parameters (for example, region, density, and estimated population) without eagerly creating a database row for every object.
- Individual asteroids or other small bodies may be materialized when the game needs to interact with them. The population definition and the materialization policy are separate concerns.
- A body does not come into physical existence because a survey discovers it. Survey changes what the player or AI knows about an already-defined physical population or body. The exact materialization trigger, persistence policy, and population-generation algorithm remain open for a later design/code audit.

This is consistent with the earlier owner direction that placed anchor asteroids remain explicit while belt, Kuiper, and Oort populations are described by parameters and their individual members can be encountered through survey. That older direction is retained as design context, but the current implementation and exact lifecycle still need reconciliation.

### Current source observations (2026-12-08)

The following are source observations, not validated runtime behavior:

- `ProceduralGenerator#generate_system_seed` currently requests 5–15 individual asteroids on its ordinary procedural path.
- `ProceduralGenerator#generate_asteroids` samples mass and radius independently before deriving density. This can produce physically inconsistent values and should be reviewed against the existing open Eden/AOL-732356 data note; do not silently rewrite old system JSON.
- `AsteroidBeltGenerator` and `OortCloudGenerator` exist as separate classes. Repository-wide code search did not find callers for their `generate` methods. Confirm call sites and intended ownership before reusing or replacing them.
- `SystemBuilderService` has a generic body-creation pass and recognizes asteroid body types. The separate procedural `fallback_build` path is narrower, so the two loading routes should not be assumed equivalent.

## Keep physical bodies separate from resource deposits

A physical asteroid, moon, or planet is part of the world model. A resource deposit is an inventory/availability model associated with a physical location or body.

Survey and prospecting may reveal or refine knowledge of a deposit that already exists in the modeled world. They must not create the physical asteroid or create physical resource inventory merely because a survey ran. Resource-deposit persistence, plausibility, extraction, and depletion have their own design/task lane; do not combine them with asteroid-body population generation.

## Deferred work boundary

The small-body population/materialization audit is a later StarSim follow-up, not part of current StarSim stabilization. It should reconcile the existing generators, database loading paths, the open Eden/AOL-732356 data-quality note, and prior owner decisions before proposing implementation.

Do not pull general terrain-quality work, terrain rendering/acquisition, wormhole/network generation, or resource-deposit spawning into the current StarSim stabilization sequence. The existing small-body terrain and geosphere architecture notes remain separate future concerns unless a concrete dependency is demonstrated.

## Source references

- `galaxy_game/app/services/star_sim/system_generator_service.rb`
- `galaxy_game/app/services/star_sim/procedural_generator.rb`
- `galaxy_game/app/services/star_sim/system_builder_service.rb`
- `galaxy_game/app/services/star_sim/asteroid_belt_generator.rb`
- `galaxy_game/app/services/star_sim/oort_cloud_generator.rb`
- `galaxy_game/db/seeds.rb`
- [System Blueprints & Procedural Generation](system_blueprints.md)


## Historical StarSim plans and current disposition — 2026-12-09

A review of the older StarSim architecture notes and retained task proposals found several useful ideas that should remain discoverable, but they do not all belong in the current stabilization sequence. The following dispositions prevent old proposals from being mistaken for current implementation requirements.

### Retained generation and data-model ideas

- **Data-driven body generation:** The earlier work to remove world-specific hardcoding and keep generated body properties in data was a useful foundation. The associated task was marked completed, but its completion history includes a reopened/false-completion warning. Later focused magnetosphere work is recorded separately. Treat the current code and tests—not the old completion claim—as evidence for any remaining hardcoding or missing generated fields.
- **Derived geosphere properties and confidence:** An older proposal called for deriving geological activity, tectonic activity, crust composition, regolith properties, and weathering from physical inputs, with supplied JSON taking precedence over derived values and unknown values remaining unset. It also proposed distinguishing observed, modeled, and generated data confidence. This remains a potentially useful design direction, but the proposal's old field list, service path, and migration instructions are not current specifications. Revisit only against current sphere models, source JSON, and actual consumers; do not automatically add a confidence enum or wire a TerraSim initializer into seeded-system loading.
- **Small-body dynamics and populations:** Older architecture notes referred to transient asteroids, Kuiper-belt objects, comets, and interstellar visitors with lifetimes and spawn rates. The current small-body audit preserves the broader population/materialization question while separating population definitions from individual persisted bodies. The exact lifecycle, movement/dynamics, and persistence policy remain open; the older dynamic-population description is not an implementation contract.
- **Progressive world refinement:** The older fidelity-tier idea is better expressed by the current progressive-accuracy model above: known JSON, hybrid completion, and fully procedural generation are valid routes; catalog observations can enrich them; and later surveys or administrative corrections can refine existing bodies without wholesale regeneration.

### Historical proposals that remain separate from StarSim

- **Weathering, erosion, and terrain regression:** The old StarSim overview described a weathering engine that regresses lush goal-state maps into barren starting states and required all terrain generation to pass through a regression filter. This conflicts with the current boundary: StarSim establishes system/body data; Map Studio and terrain services prepare geographic data; TerraSim models environmental evolution. The old overview's weathering-engine ownership and mandatory regression-filter directive are historical, not current StarSim requirements.
- **Civ4/NASA terrain fusion and protoplanet terrain:** Older proposals for multi-octave erosion, shoreline smoothing, Vesta-based protoplanet terrain, crater generation, and terrain-pattern learning may still contain useful terrain-quality ideas. They belong in the separate terrain/Map Studio future-work lane, not in current StarSim generator stabilization. Reassess them only when a concrete body/terrain requirement is prioritized and current terrain code/data are inspected.
- **Wormhole anchors and topology:** The old `STARSIM_GENERATION_RULES.md` couples star-system generation to Saturn-mass anchor preference, a 5 AU exclusion buffer, wormhole connectivity caps, brown-dwarf hubs, and dual-link topology. These are wormhole placement/network rules, not general StarSim world-generation rules. The separate legacy task to make wormhole generation consume that file is not part of current StarSim stabilization. Any retained network rule must be reviewed against current wormhole design and code before use.
- **Radiolytic decay, transient-object velocity, KBO transfer, and terraforming terrain hooks:** These appeared in an old missing-hooks inventory. They are not confirmed missing StarSim capabilities or approved requirements. Their ownership belongs with the relevant resource, orbital/dynamics, TerraSim, or terrain systems if a concrete gameplay need is established.

### Review rule for remaining historical tasks

Do not delete or revive a historical task solely because its title mentions StarSim. First extract its underlying problem or useful design idea, compare it with current wiki intent and current source, and classify it as already covered, completed but requiring evidence, deferred to another subsystem, or still an unresolved requirement. The current stabilization sequence remains the bounded work in the StarSim phase README; deferred ideas do not block it.



## Older generation proposals — source review and design options — 2026-12-09

This section records useful older design work that was compared with the current implementation. Historical task files are research inputs, not implementation specifications. The game-design objective is a coherent, plausible and playable persistent universe; generation should provide enough structure for exploration, settlement, resources, and later refinement without requiring a high-fidelity scientific model for every property.

### 1. Geosphere generation and data provenance

**What the older proposal got right**

The old `GeosphereInitializer` architecture proposed deriving geological activity, tectonic activity, crust composition, regolith depth/particle size, and weathering-related properties from physical context such as mass, density, age, and orbital environment. It also proposed the precedence order **explicit seed data → derived value → unknown**, and warned not to overwrite hand-authored seeded worlds with generic procedural defaults. These remain useful principles.

**What source review shows now**

- `TerraSim::GeosphereInitializer` still exists. It selects materials and activity using body-class switches and random values; its current implementation is not the proposed physics-derived initializer.
- `StarSim::PlanetarySeedGenerator` also exists, but is a small independent seed helper. The old March architecture note's statement that both classes were dead code is therefore stale as a description of current files. No production call path from the current system-generation entry points to these helpers was established in this review.
- The current main `StarSim::ProceduralGenerator` path still creates several geosphere values using random ranges, including geological activity, tectonic activity, and core/mantle/crust mass fractions.
- `StarSim::PlanetBuilder#build_data` is another older/simple generation path with placeholder atmospheric, hydrospheric, geosphere, and biosphere values. It should not be mistaken for the authoritative complete generation path.
- Seeded JSON is loaded separately by `SystemBuilderService#create_geosphere`; that path reads supplied geosphere attributes and should remain distinct from any future procedural derivation.

**Options**

1. **Keep current lightweight randomized generation.** Lowest effort and adequate for disposable background systems, but it can create internally inconsistent worlds and makes repeatable comparison harder.
2. **Use bounded, physically informed derivation.** Derive a small set of gameplay-relevant properties from existing body mass, radius/density, age, rotation, orbit/stellar environment, and composition inputs. Use ranges or qualitative bands where the science is uncertain. This is the recommended direction for generated systems because it improves plausibility without building a detailed geology simulator.
3. **Build a detailed layered geology model.** Derive mineral proportions, internal structure, crust evolution, regolith, and weathering in depth. Defer this until gameplay needs those details; it risks duplicating TerraSim and creating expensive data requirements.

**Recommendation:** Option 2, with the old precedence rule retained. Missing inputs should remain unknown or receive an explicitly identified broad estimate—not be silently filled with Earth defaults. Keep environmental change/weathering in TerraSim. Do not wire the existing TerraSim initializer into seeded-system loading.

**Provenance design choice:** A single `data_confidence` enum on the whole Geosphere is a useful first sketch but too coarse if some properties are catalog-observed, others generated, and others derived. Prefer property-level origin/provenance metadata (observed/catalog, hand-authored seed, generated, derived, survey-updated, administrator-adjusted), with source/context and uncertainty where available. A simpler body-level summary can be added for display, but should not replace property-level history. This is a proposed direction, not an existing schema.

### 2. Magnetosphere and atmospheric protection

The older data-driven generation work exposed a real need: a single hardcoded or zero-valued magnetosphere stub could not distinguish worlds. The focused follow-up task reports that a calculation was subsequently implemented in `ProceduralGenerator`, including a core-state/dynamo gate and parent-body influence for moons. Current source contains that calculation.

That completion should not be interpreted as a fully validated planetary dynamo model. It uses simplified game heuristics and tunable thresholds. Preserve the distinction between an intrinsic dynamo field, an induced field (Venus is a useful example), remanent crustal magnetism, and external/parent-body influence where the available data supports it. Do not force every source value through a terrestrial dynamo formula or overwrite known JSON baselines.

**Options:** retain the current heuristic as a gameplay approximation and document its limits; replace it with a more detailed physical model only if atmospheric evolution requires the added fidelity; or use explicit sourced/seeded field values where known and apply a bounded estimate only to unknown generated bodies. The third option, combined with the current lightweight calculation, best fits progressive accuracy.

### 3. Biosphere, habitability, and life history

Older biosphere tasks contain useful questions about ancient habitability, lost water, extinction, and the difference between current conditions and planetary history. They also proposed a strict rule that a biosphere record should exist only when surface liquid water is currently possible, with Earth as the only present example. That rule should not be carried forward as a universal design law.

Current `ProceduralGenerator#generate_biosphere_data` only attempts biosphere generation when enabled and when a body is terrestrial with atmosphere and a positive liquid-water state-distribution value. This is a generation gate, not a complete model of life, past habitability, or every possible biosphere. The current code also distinguishes an absent biosphere result from a generated biosphere record; consumers and persistence behavior need to be considered before changing that contract.

**Options**

1. **Earth-like life only:** use surface liquid water as a practical initial gate. Simple and understandable, but excludes subsurface oceans, non-Earth biochemistry, and extinct/historical life.
2. **Separate habitability from life:** model environmental suitability/potential independently from whether life actually exists. Life can be absent, unknown, extinct, microbial, or complex; current and historical water are separate facts. This is the recommended design direction.
3. **Procedurally populate life broadly:** generate life forms and complexity across many suitable worlds. This creates more gameplay variety but risks making life too common and undermining exploration/discovery.

**Recommendation:** Option 2. A world can be potentially habitable without life; can have evidence of past habitability without being habitable now; or can have a biosphere that is unknown to the player. Do not infer life from liquid water alone. Let explicit catalog/seed data override generated estimates. Keep artificial worldhouse ecosystems separate from a planet's natural biosphere, so players can build enclosed biomes on otherwise sterile worlds. The game may use configurable rarity or scenario controls later, but no frequency or complexity thresholds are established here.

### 4. Celestial identity and naming

The old naming task proposed three rigid tiers and a settlement-triggered replacement of catalog names, plus one naming convention per system and exactly one primary world. Those details are not aligned with the current owner-confirmed naming intent and should not be revived as requirements.

The durable idea is the separation of **stable identity** from **names and aliases**. Current persisted bodies use a stable identifier, a primary name, and a simple string alias list. The current `PlanetNameService` selects names from category pools and suffixes; it does not implement the old full system-level naming architecture. Its use of an in-memory used-name set and database planet-name lookup is not a substitute for durable global identity or contextual alias management.

**Recommended direction:** keep identifiers permanent and names mutable/multiple. Support scientific/catalog designations, common/proper names, cultural or historical names, and player/settlement names as distinct name records or contextual aliases. A settlement may trigger a naming opportunity, but it should not erase a catalog designation or force all bodies in a system into one convention. Multiple worlds can be primary settlement targets for different factions or purposes. Preserve the source and context of names where useful. The existing plain-string alias array is a compatibility starting point, not the final rich naming model.

### 5. Small-body terrain and surface detail

The older Vesta- and mission-data-based terrain proposals contain useful future options: composition-aware profiles, crater and boulder distributions, low-gravity surface characteristics, and real mission data as references. Their proposed AI pattern-learning pipeline, new service/class inventory, and requirement to generate terrain for all small bodies are not justified by current StarSim scope.

**Options:** (a) simple type-based terrain profiles for broad system coverage; (b) generate or refine terrain maps on demand for bodies that become survey, landing, mining, or settlement targets; (c) build high-resolution mission-data-driven terrain for selected notable bodies. A combination of (a) and (b) is the recommended gameplay-first approach, with (c) reserved for bodies where detailed terrain changes mission or settlement decisions. StarSim can supply body class, size, composition, and physical context; Map Studio/terrain services own map generation and presentation. Do not require a full terrain grid for every asteroid or KBO merely because it exists in the system.

### Design questions to retain for future owner review

- Which geosphere properties materially affect exploration, mining, settlement, or TerraSim outcomes, and therefore deserve physical derivation first?
- Should provenance be represented per property from the beginning, or should the first iteration use a simpler source/origin field with an upgrade path?
- How should the game represent potential habitability, current life, extinct life, and player knowledge without conflating them?
- Which small bodies need only a population/profile record, and which gameplay events should trigger detailed body or terrain materialization?
- When should settlement/player naming become available, and how should it coexist with catalog and cultural names?

These are design options and proposed priorities, not approved implementation changes. The current StarSim stabilization drafts remain the bounded near-term work.
