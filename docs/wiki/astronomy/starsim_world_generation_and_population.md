# StarSim World Generation, JSON Loading, and Small-Body Population

> **Status:** Design intent and targeted source observations; implementation gaps remain open.
> **Last updated:** 2026-12-08

## Purpose and boundary

StarSim is GalaxyGame's **world-building system**. It establishes star systems and celestial bodies, completes or generates system data, writes generated JSON where applicable, and loads saved system JSON into the game database. It is not the mission simulator and does not execute mission phases, task actions, or mission outcomes.

Keep three related but distinct responsibilities visible:

1. **Generate or complete world data** — produce a system seed or complete an existing seed while preserving supplied information.
2. **Persist and load world data** — save generated JSON where required and build database records from saved JSON.
3. **Materialize additional physical bodies** — establish or instantiate members of large populations such as asteroid belts, Kuiper-belt objects, and Oort-cloud objects when the game needs individual records.

Terrain/map generation and resource-deposit discovery are separate capabilities. Do not fold them into StarSim merely because they concern a celestial body.

## Current generation and loading paths

The principal services are:

- `StarSim::SystemGeneratorService` — chooses the system-generation route.
- `StarSim::ProceduralGenerator` — creates procedural system seeds and completes existing seeds through hybrid-generation methods.
- `StarSim::SystemBuilderService` — reads a named system's JSON and creates the corresponding database records.
- `StarSim::AccretionSimulationService` — optional planet-generation path used by the procedural generator when accretion mode is enabled.

### Predefined JSON

For a system known to `Lookup::StarSystemLookupService`, `SystemGeneratorService` normally delegates to `SystemBuilderService`. The builder normalizes supported celestial-body JSON structures, creates stars, then non-satellite bodies, then satellites so parent bodies exist before moons.

The seed setup in `galaxy_game/db/seeds.rb` demonstrates this JSON-to-database role directly: it invokes `SystemBuilderService` for `sol-complete` and `AOL-732356`. The saved JSON remains the input to world construction; this loading step is not mission execution.

### Hybrid completion

Hybrid generation starts from an existing seed, preserves supplied bodies and their source information, and fills missing system content. The generic hybrid path is distinct from generating a system from scratch and from the Alpha Centauri-specific path. Preserve this distinction in tests, tasks, and documentation.

### Procedural generation from scratch

For an identifier without a predefined JSON record, `SystemGeneratorService` asks `ProceduralGenerator` for a system seed and writes the generated JSON outside the test environment. The current source then calls a separate `fallback_build` method rather than passing the in-memory seed through `SystemBuilderService`.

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
