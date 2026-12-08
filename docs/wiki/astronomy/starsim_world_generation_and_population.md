# StarSim World Generation, JSON Loading, and Small-Body Population

> **Status:** Established design intent with substantial existing implementation; targeted tuning, verification, and code organization remain in progress.
> **Last updated:** 2026-12-08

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
