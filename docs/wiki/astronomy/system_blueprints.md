> **Wiki section:** Development · **Status:** needs review against current game — documents StarSim (system generation and JSON system loading), not manufacturing unit blueprints

# System Blueprints & Procedural Generation Spec
> **Code Alignment Status:** `DESIGN INTENT`  
> *Last Audited:* 2026-12-06  
> *Audit Summary:* Targeted source audit updated for generic hybrid completion, JSON output integrity, and identifier handling. Owner-shared historical hybrid experiments were added on 2026-12-30 as evidence only; they do not change the source-audit date or establish a current schema. Provider integration, persistence lifecycle, and other sections retain their stated open/partial status.

> **Scope:** Master design-by-contract specification for Galaxy Game's procedural star system generation engine. Grounded in `star_sim/system_generator_service.rb` and `star_sim/procedural_generator.rb` as reviewed during Phase 3. All field names, structures, and constants reflect actual source code — no invented fields.

---

> **Boundary:** This page documents **StarSim** system and celestial-body generation (seeds, JSON systems, procedural and predefined paths). It does **not** document **Map Studio** body-terrain or geographic map generation. For Admin terrain preparation and external map examples as learning references, see [Admin Dashboard and AI Manager](../ui/03_admin_and_ai_manager.md) and [Admin Celestial Body View](../ui/05_admin_celestial_body_view.md).

## 1. Component Map

| Role | Class / Path |
|---|---|
| Entry point | `StarSim::SystemGeneratorService` |
| Procedural seed generation | `StarSim::ProceduralGenerator` |
| Predefined system construction | `StarSim::SystemBuilderService` |
| Accretion-based generation (optional) | `StarSim::AccretionSimulationService` |
| System lookup / existence check | `Lookup::StarSystemLookupService` |
| Generated file output path | `GalaxyGame::Paths::GENERATED_STAR_SYSTEMS_PATH` |
| Predefined system JSON path | `Lookup::StarSystemLookupService::SYSTEMS_PATH` |
| Planet template files | `GalaxyGame::Paths::TEMPLATE_PATH` |

---

> **Related architecture note:** [StarSim World Generation, JSON Loading, and Small-Body Population](starsim_world_generation_and_population.md) clarifies the boundary between world generation, JSON-to-database loading, later physical-body materialization, and resource-deposit discovery.

## 2. Generation Paths

`SystemGeneratorService#generate!` branches on whether the solar system's identifier exists in `Lookup::StarSystemLookupService`:

### Path A — Predefined System

If `StarSystemLookupService#system_exists?` returns `true`, the service delegates to `StarSim::SystemBuilderService.new(name: @solar_system.identifier).build!`. The builder reads the corresponding JSON file from `SYSTEMS_PATH` and constructs ActiveRecord objects directly.

**Special case — Alpha Centauri (`AC-01`):** Uses `ProceduralGenerator#generate_hybrid_system_from_seed` to load the ground-truth seed from `alpha_centauri.json`, lock in Proxima Centauri b with a fixed atmosphere (`90% N2, 10% CO2`), and procedurally fill the remaining orbits around Alpha Centauri A (1.23 AU) and B (0.71 AU). The hybrid result is written to `alpha_centauri_hybrid.json` before being passed to `SystemBuilderService`.

A generic version of hybrid seeding is also available via `ProceduralGenerator#generate_hybrid_system_from_seed_generic`, which preserves all bodies from a seed file and fills per-star orbital gaps without name-based logic.

### Path B — Random Procedural System

If the system identifier is not found in the lookup service, `generate_random_system` runs:

1. `StarSim::ProceduralGenerator#generate_system_seed` produces the full seed hash.
2. Outside test environment, the seed is written to `GENERATED_STAR_SYSTEMS_PATH` as `generated_{identifier}_{timestamp}.json`.
3. The solar system's `name` and `identifier` are updated from the seed and saved (bypassing validations).
4. `fallback_build` consumes the seed hash and creates ActiveRecord objects directly.

### Path C — Prize Target System

`ProceduralGenerator#generate_system_seed_with_prize_targets` wraps the standard seed generation and ensures the first 3 wormhole shift events produce a system containing at least one of the prize template planets (`TPL-A01` or `TPL-A05`) from `alien_world_templates_v1.1.json`.

### Path D — Accretion Mode

When `ProceduralGenerator` is initialized with `use_accretion: true`, `generate_celestial_bodies_via_accretion` replaces the standard body generation. It runs `AccretionSimulationService` per star using a dust disk model (inner limit 0.1 AU, outer limit 40 AU, band width 0.5 AU). Asteroids are not produced by accretion mode.

---

### Seed completion versus generation from scratch; real-star matching

**OWNER-CONFIRMED DESIGN INTENT — 2026-11-24**

StarSim has distinct ways to establish a playable system. Do not conflate them:

- **Complete an existing system seed:** Start from whatever information is available for a system—such as a curated real-system record—and use the completion/hybrid path to preserve and build on that information. The seed may be rich or sparse; completion does not imply an exhaustive inventory.
- **Generate a system from scratch:** Use the fully procedural path when the game needs a system without attempting to complete an existing system seed. This remains a valid option; it is not required when a suitable real astronomical anchor is available.
- **Associate a from-scratch generated system with a real star:** When the available real information identifies a star but provides little or no planetary-system information, GalaxyGame may select a suitable cataloged star and generate a planetary system around that real star. The real star supplies its identity and known astronomical position; StarSim generates the unknown system content. This is not the same as claiming that the generated planets or architecture are observed.

In the broad sense, every system remains incomplete and may contain generated or later-spawned content. The distinction above is about the generation route: completing an existing seed versus generating a system without completing a seed. A real-star match can anchor the latter without turning it into seed completion.

Matching should use the available stellar constraints. Spectral type may be the only known property, but when available, mass, luminosity, temperature, metallicity, age, multiplicity, and other relevant measurements can improve candidate selection. SIMBAD criteria searches may support searches by stellar type/class and other available characteristics; the exact searchable fields and query behavior must be verified against the provider. Matching criteria and confidence thresholds remain OPEN; do not imply that spectral type alone uniquely identifies a suitable star.

**Catalog-informed generation-path selection — OWNER-CONFIRMED INTENT (2026-11-25):** When a suitable real star is being considered as an anchor, use the available planetary-system catalog information to select the appropriate generation route:

- **Known planetary information is available:** Retrieve the relevant host-star and planet records and pass the observed information into StarSim's hybrid generation/completion path. Preserve the cataloged planets and their measured parameters as observed inputs; StarSim may generate only the missing content required by the system model.
- **A real star is identified but no planetary information is available in the queried catalog:** The star may be used as an optional real-world identity and position anchor for a planetary system generated from scratch. StarSim generates the planetary architecture; the absence of a catalog record is not evidence that the star has no planets in reality.
- **No suitable real star is found, no usable catalog/astrometric data is available, or no real anchor is wanted:** Use the existing JSON-seed and procedural-generation routes. Pure procedural generation is a fully valid final fallback and does not require a real-world counterpart.

This is a routing preference based on available evidence, not a claim that the catalog is complete. In particular, "no known planets" means no planetary information was found in the queried source, not that the star is planetless. API availability, successful no-match, and provider errors must remain distinct outcomes; none should prevent the existing generation paths from working.

Preserve the real catalog identity, identifiers, measured position, coordinate frame/epoch, source, and provenance. Keep generated planetary properties distinguishable from observed stellar properties. A candidate match is an association used to anchor a playable system, not evidence that the generated planetary system exists in astronomical observations. Do not invent a real position when no suitable real star is selected or no usable astrometry exists.

These routes are options, not mandatory categories or a fixed progression. A system with extensive real data may still need completion; a sparsely described real star may anchor a from-scratch generated system; and a fully generated fictional star/system remains available when appropriate. Survey and simulation activity can continue to add or spawn objects after initial creation.

**Generated galaxies and uncharted space — FUTURE DIRECTION (2026-11-25):** A wormhole may connect to a generated universe or region with no known real-world stellar anchor points, no catalog coverage, and no available constellation data. This is a valid unexplored state, not a generation or mapping failure. StarSim may generate a coherent local stellar neighborhood / local-bubble candidate for such a region without asserting that it corresponds to a known Milky Way neighborhood. A later survey or catalog match may optionally associate suitable generated stellar content with real astronomical objects when evidence supports it; no such pairing is required. The exact generation and pairing workflow remains future work. Player-created constellation naming is outside the scope of this generation/API work.

**Future validation example — Eden / Aki Gaia:** Use this existing generated system as a practical test of catalog matching and the generation routes. Its JSON seed already includes a Milky Way-related property; inspect the actual seed and its other generated stellar/system properties and treat those values as candidate-search constraints, not as proof of an astronomical identity. Explore three legitimate outcomes:

1. Identify a suitable real Milky Way star with no known planetary information in the queried catalogs. If its known stellar properties are a defensible match, it can optionally anchor the generated planetary system while StarSim retains its generated architecture.
2. Identify a real star/system with known planets whose observed properties plausibly correspond to the generated system. In that case, test the hybrid route using the cataloged host-star and planet data.
3. If a strong known-system match is found, investigate whether adapting the JSON seed to reflect the cataloged stellar and planetary properties is preferable. Preserve source/provenance and distinguish observed values from generated or adapted values; do not silently overwrite the original generated seed or represent generated properties as observations.

Compare the quality and implications of these alternatives rather than forcing a match or deciding in advance that the seed must remain unchanged. If no defensible correspondence exists, retain Eden / Aki Gaia as a valid generated system without a real-world anchor. This is a future validation and design exercise, not a requirement for the current API client tasks.


### Eden real-star identification — bounded AI Manager search

**OWNER-CONFIRMED STORYLINE / API USE — 2026-12-05; MATCHING IMPLEMENTATION OPEN**

After the Snap, Eden's natural-wormhole aperture is gone; the displaced connection is in System B. Sol must identify Eden's real stellar location from historical observations and surviving system constraints before an independent AWS target can be selected. Knowing that Eden is in the Milky Way is not sufficient to determine its precise real-space location.

The astronomy integrations are intended to support this investigation by comparing Eden's available stellar/system characteristics with real catalog records. The current provider clients and their consumer integration still require validation; this storyline direction does not claim that the full Eden-matching workflow is already implemented. Candidate quality and the number of usable candidates depend on the actual data available from the providers. Do not assume every candidate has complete stellar or planetary data, and do not treat missing catalog data as evidence that a star or planet does not exist.

The AI Manager should keep the search deliberately bounded: select no more than **10 plausible real-star candidates** for a given Eden identification effort. The actual pool may be smaller when the available evidence is strong or sparse. Candidate selection and survey priority may be randomized within the evidence-supported pool, with match quality and data confidence used as weights. Randomization must not turn unsupported stars into plausible matches or exclude the eventual Eden match.

The AI Manager catalogs candidates, ranks and dispatches survey missions, records observations, eliminates candidates that conflict with the evidence, and updates the remaining candidate confidence. Early surveys may fail to identify Eden; their results still refine the search. The game should guarantee eventual identification once the required research/survey milestones are met. The uncertainty is which candidate is confirmed and how the investigation unfolds, not whether the main storyline can reconnect Eden.

Preserve observed catalog values, source identifiers, coordinate frame/epoch, uncertainties, and provenance separately from generated or simulated system content. A real-star association is a targeting/identity decision; it does not make procedurally generated planets or architecture observed facts. Exact candidate scoring, confidence thresholds, survey count, and guaranteed-progress mechanics remain OPEN. The candidate cap is a game-level search constraint, not a claim that only 10 real stars in the Milky Way could physically match.

### Main-game astronomical data integrations: SIMBAD and NASA Exoplanet Archive

**OWNER-CONFIRMED DIRECTION — 2026-11-24**

GalaxyGame should have built-in, reusable integrations with two public astronomical data services. These are intended capabilities of the main game, not merely external research references or a one-time manual import. They should make targeted source data available to StarSim and the mapping/navigation systems when useful.

1. **SIMBAD** — use for astronomical object identity and cross-identification: catalog identifiers and aliases, object classifications, coordinates/astrometry, and available stellar or other object measurements. This is especially useful for finding real stellar anchors, validating identities, and obtaining sourced positions for Galaxy View. SIMBAD is a literature-linked object database, not a complete census of all stars; do not treat absence from SIMBAD as proof that an object does not exist.
2. **NASA Exoplanet Archive** — use for confirmed exoplanet discoveries and their host-star/system and planet parameters. This can supply known planetary-system information for seed completion, constrain StarSim, and help distinguish systems with observed planets from systems whose planetary architecture must be generated. The archive's confirmed-planet tables are not exhaustive inventories of every planet in a system; a missing planet record is not proof that no other planets exist.

**Intended main-game uses**
- StarSim can look up a real star, evaluate candidate matches using its known stellar characteristics, and use its real identity and astrometry as an anchor for a system generated from scratch when no useful planetary seed exists.
- StarSim can enrich and complete an existing real-system seed using known host-star and confirmed-planet information while generating only the unknown content needed for a playable system.
- Galaxy View and related mapping can use sourced astronomical identities and positions without requiring a complete planetary-system record.
- System View and survey/discovery mechanics can keep observed catalog information distinct from generated or spawned content and from what the player has discovered.

**Integration scope and data handling**
- Build these as reusable main-game integrations/services so StarSim and mapping can use the same normalized, source-aware records; do not implement separate ad hoc API calls in each consumer.
- Use targeted lookups and modest, relevant datasets rather than attempting to ingest either service's entire catalog. Data availability should guide generation and mapping, not become a prerequisite for creating or exploring a system.
- Retain source identifiers, aliases, source service, retrieval/measurement context, coordinate reference frame and epoch where available, uncertainties, and provenance. Keep observed values separate from generated values; do not overwrite generated simulation history when new catalog information is later found.
- Treat remote service availability as an enrichment opportunity, not a hard dependency for loading or simulating systems. Cached/retained data and the existing generation paths must remain usable when a service is unavailable.
- Respect each service's published access guidance and design conservative request behavior, caching, and failure handling.

The service endpoints and query protocols reviewed as suitable starting points are SIMBAD TAP (/simbad/sim-tap/sync, with listed mirrors) and NASA Exoplanet Archive TAP (/TAP/sync). The exact mirror/fallback policy, query set, refresh cadence, cache/storage design, normalization schema, and implementation boundaries remain OPEN. This direction does not authorize bulk ingestion or commit to a specific API client architecture.

**Current source status — reviewed 2026-11-29:** The main application now contains `Astronomy::BaseTapClient`, `Astronomy::Result`, `Astronomy::SimbadClient`, and `Astronomy::NasaExoplanetArchiveClient`. RSpec unit specifications exist for these classes, but the provider-client specs use injected/doubled transport clients and fixture responses. They do not verify that the live providers accept the current ADQL queries or return the assumed response schema. The clients have not yet been validated against live provider endpoints in this review, and code search found no use of the provider clients in the StarSim or system-lookup consumer paths. Treat them as implemented but externally unvalidated and not yet integrated.

The present SIMBAD query/parser and NASA field mapping need provider-backed checks before their results are relied on. For the current game/UI work, validate the fields actually needed for identity, known system data, and map placement. A complete 3D galactic position is not a prerequisite for associating a real-system identity or displaying the catalog position information that is available. See [Astronomy Shared Services](shared_services_integration_boundaries.md) and the project-wide review register in the separate project review process.


### Galaxy-scale locations, identity, and wormhole connections

**FUTURE DIRECTION / GAMEPLAY CONTEXT — 2026-11-29**

GalaxyGame can include systems in the Milky Way and other galaxies. The Milky Way is the expected primary region; Andromeda is one example of a possible neighboring-galaxy destination. This does not require every generated system to have a precise real-space location.

Keep the practical distinctions clear:

- **System identity and galaxy membership** identify what a system is and which galaxy or generated region it belongs to.
- **Map position** places a system in Galaxy View when a useful real or generated position is available. Some generated or uncharted systems may have no such position.
- **Wormhole connectivity** describes which systems are connected. The Wormhole Network is a graph, not a physical-distance map; a wormhole can connect systems whose wider-space positions are unknown.
- **AWS destination acquisition** is a separate gameplay question: knowing a system's identity or approximate map location does not automatically mean it can be targeted independently.

The Sol–System B connection, Alpha Centauri, the Local Bubble, and Eden remain useful examples for exploring how system identity, map position, survey knowledge, and AWS targeting may develop. They are not a fixed implementation sequence or a requirement to build a complete galaxy-coordinate framework now. See [Portals & AWS](../technical/portals_and_aws.md).

For current integration, prioritize stable system identity, optional real-system association, usable map positions where available, local system positions, and explicit wormhole links. Do not invent coordinates for unanchored systems or prevent them from existing and being reachable through the network. More precise cross-galaxy positioning and targeting can be added if gameplay later requires it.


### Game-first plausibility, catalog enrichment, and in-place world refinement

**OWNER-CONFIRMED DESIGN INTENT — 2026-11-25**

StarSim exists to create plausible, interesting, playable star systems and worlds. GalaxyGame is a game, not a scientific certification exercise: an imperfect generated value is not automatically a defect that must block play. The generator's purpose is to provide useful starting worlds, interesting planetary/map opportunities, and enough coherent information to support gameplay. It does not have to produce exhaustive scientific datasets or know every property of every body at initial generation.

Use real astronomical catalog data when it is available and useful. Catalog observations can provide stronger starting values, identify real stars and known planets, and help constrain or improve generated systems. Missing catalog information remains unknown; it is not evidence that an object or planet does not exist. Real data is an enrichment and grounding opportunity, not a requirement for every generated system.

StarSim should also improve over time. Better scientific knowledge, templates, generation algorithms, constraints, and catalog integrations may make future output more accurate and plausible. Improvements to the generator are welcome, but they do not imply that every existing system must be regenerated whenever the generator changes.

**Existing generated systems are expected to remain adjustable in place.** An administrator reviewing a system JSON or its saved world records may identify implausible, inconsistent, incomplete, or otherwise undesirable values. The administrator can correct saved values directly or arrange follow-up in-game survey missions to investigate and refine them. Player survey missions may likewise produce evidence that updates authoritative saved values for the relevant world or other object. This is a general capability, not an Eden-only exception.

The intended refinement behavior is:
- Update the relevant properties of an existing star, planet, moon, or other object without regenerating the system.
- Preserve existing celestial bodies, stable identifiers, parent/child relationships, and references. A value correction is not a reason to remove a planet or replace the system.
- Allow discoveries to fill previously unknown information and allow better evidence to refine earlier generated or inferred estimates.
- Keep the origin and confidence/context of information understandable: generated starting values, catalog observations, player survey observations, derived/inferred values, and deliberate administrative adjustments should not be silently conflated. The exact provenance/history schema remains OPEN.
- Treat survey missions as gameplay activities that can trigger updates to the saved world state when their results warrant it; do not require a full system regeneration to apply a finding.

The game need not simulate every uncertainty or demand perfect agreement with real astronomy. Favor coherent, plausible worlds and meaningful gameplay. Where a mismatch matters, it can be addressed through improved generation, catalog enrichment, administrative review, or in-game discovery and refinement. These are complementary ways to improve the same persistent game world.

## System starting information, StarSim completion, and ongoing discovery

**OWNER-CONFIRMED DESIGN INTENT — evolving project understanding (2026-11-20).** GalaxyGame is unfinished and its system-generation design is still being explored and adjusted. This page records the current understanding reached while investigating JSON fixture defects; it is not a declaration that the overall StarSim architecture or data-directory layout is final.

### Active-system lifecycle, archival, and reactivation

**OWNER-CONFIRMED DESIGN INTENT — 2026-10-31; clarified 2026-11-20.** System existence in the game's retained data is distinct from being loaded into the active database and continuously processed by the simulation.

- A system is kept active while it has an active player presence or an active connection through the artificial wormhole network or a live natural wormhole. Stabilization satellites can keep a natural wormhole live, so a system being harvested through that route remains accessible and active.
- Once a system has no active player presence and no active wormhole-network connection—such as an explored, unsettled system whose natural wormhole has been shifted away—it can be exported to JSON and unloaded from the active database/simulation.
- The export preserves the system's current state and relevant information to the practical extent possible. The purpose is to stop processing an inaccessible system while retaining enough state to restore it later.
- If the system is reconnected or selected for settlement, its archived JSON can be loaded back into the database and active simulation can resume. Reloading the system record and establishing a current wormhole route are separate operations; an archived JSON export does not itself make the system reachable.

This lifecycle is an intended performance/persistence behavior, not a claim that automatic unload/reload is fully implemented. The exact export schema, completeness guarantees, trigger evaluation, background-job behavior, and restoration/consistency checks remain to be verified and designed against the evolving code.

### On-demand frontier generation and a bounded active universe

**OWNER-CONFIRMED DESIGN DIRECTION — 2026-11-20; implementation details OPEN.** GalaxyGame may create new star systems as exploration needs fresh destinations. Natural-wormhole discoveries can provide access to a genuinely unknown system, at which point StarSim can generate its starting system data and establish a new survey, exploration, and harvesting opportunity. This is distinct from reconnecting to a previously known system, which should restore its archived state rather than generate a replacement.

This supports a persistent but dynamically expanding universe without requiring every possible system to be generated, loaded, or simulated at once:

- Keep systems with active players, active network connections, or ongoing operational value in the active simulation.
- Archive systems that no longer need continuous processing, preserving their state so they can be restored if a future natural-wormhole connection or other gameplay event makes them relevant again.
- Generate new systems when a genuinely new frontier is revealed and gameplay calls for a destination, rather than pre-generating a vast inventory simply to reach a target count.
- Treat the active system population and the universe's retained/possible system population as different quantities. New discoveries can refresh exploration and harvesting opportunities while archival limits unnecessary active-world bloat.

This is a design opportunity, not a commitment to infinite generation, a fixed active-system cap, or automatic generation at every wormhole. The rules governing when a new system is generated, how novelty and quality are maintained, how system identity and history are preserved, and how generation is balanced against performance and gameplay remain OPEN. A natural wormhole may just as validly reconnect to a known or archived system.
 
### Starting information is not a complete system

A JSON file in the system-data tree is not, by itself, a complete or exhaustive playable system.

- **Sol is the only fixed, manually authored system baseline.** Its data has special preservation importance, but it is still an incomplete representation of the real Sol system. Not every real object or property is known or modeled. StarSim may generate or add further objects/details in Sol too.
- **Every other system begins as incomplete starting information.** This includes real astronomical systems with substantial known data, real systems with only a small amount of known data, and systems whose starting conditions are generated. The available information varies in quantity and confidence; none of these inputs should be treated as a finished playable inventory.
- Real-system source data records what is currently known or supplied. It does not imply that all planets, moons, minor bodies, orbital details, or physical properties are known.

### StarSim completion and population

StarSim uses the available starting information to establish a playable system. It must retain and use known information appropriately while completing or generating additional system content. Initial completion does not make the resulting inventory exhaustive or permanently closed.

This applies to Sol as well as every other system. A generated output is a snapshot/result of a generation or completion process, not a claim that every object in the real or simulated environment has been represented.

### Survey missions, discovery, and additional detail

Survey missions are part of how systems gain additional detail over time. Survey activity can help bring newly discovered objects and information into the represented/available system, including supporting the spawning or addition of further objects/details as exploration proceeds. The exact division between an object already existing in the simulation, its generation/spawning, its discovery, and when it becomes visible or known must be checked against the evolving mission and StarSim implementation; do not collapse those concepts into one assumed mechanic.

Keep distinct:
- **Simulated world state:** the objects and conditions currently represented in the simulation.
- **Available starting information:** the known or supplied data used to initialize or complete a system.
- **Discovered/recorded knowledge:** information obtained through surveys and made available to the relevant game actors.

These categories may overlap, but they are not automatically identical. Surveying is not simply a UI operation that reveals a guaranteed complete pre-authored catalog.

### Current data organization — observed, not finalized

The current main-app data tree includes `data/json-data/star_systems/` and `data/json-data/generated_star_systems/`.

- `star_systems/` currently contains Sol data and real-system source records of varying completeness. It is not a directory containing only complete playable systems. For non-Sol systems, these files are incomplete starting information for StarSim.
- `generated_star_systems/` contains generated system outputs/fixtures, including hybrid completions and fully generated examples. These outputs are also not exhaustive inventories and may be replaced or regenerated.
- Alpha Centauri illustrates a known-real-system input being completed by StarSim: `star_systems/alpha_centauri.json` is the known-data input; a generated hybrid output is a separate artifact.
- Eden is a role/selection requirement, not a permanent assignment to one generated file. Its essential requirement is that the selected system provide better terraforming targets than Sol. The current `AOL-732356` instance has been a working candidate, but the generated instance may be replaced.
- Other generated prototype examples, including FR-488530 and DJEW-716790, are replaceable test data, not permanent game-system identities.

The current directory arrangement may not be the best long-term organization. Separating real astronomical reference data, incomplete seeds, authored baselines, and generated/completed outputs may eventually be useful, but **no directory migration or taxonomy is decided here**. First understand the generator, lookup/loading paths, provenance needs, and UI discovery behavior. Document the current arrangement accurately; do not treat it as a finalized architecture.



### Galaxy-wide playable scale and system count

**OPEN GAMEPLAY / WORLD-SCALE QUESTION — OWNER-RAISED 2026-11-20**

The total number of star systems needed to create a satisfying GalaxyGame experience has not been decided. GalaxyGame should not assume that it needs thousands of systems simply because EVE Online uses a very large star-system universe or because some of its map and navigation concepts are useful references.

The relevant design question is what scale supports the intended gameplay: meaningful exploration and discovery, strategically distinct destinations, resource and settlement opportunities, useful natural-wormhole network topology, and enough room for network expansion without creating large amounts of low-value or operationally inaccessible content. The quality, diversity, relationships, and accessibility of systems may matter more than raw count.

No target, minimum, maximum, density, or required number of systems is established. Do not select an EVE-like count, generate systems merely to reach a large number, or treat the current set of generated examples as a target universe size. The appropriate scale should be evaluated against actual gameplay needs and the costs of generating, surveying, retaining, loading, and simulating systems. This is a design question, not a decision to constrain the universe to a small fixed count.


### Mixed-source Local Bubble network scalability exercise

**OWNER-CONFIRMED FUTURE TEST DIRECTION — 2026-11-20; scope and implementation OPEN**

A controlled scalability exercise may combine two kinds of systems in one test network:

- **Known Local Bubble systems:** Use the existing real-system seed identities and the astronomical properties actually present in those files. The seed collection is limited and is expected to expand; do not assume every seed already contains right ascension, declination, a complete spatial position, or a constellation association. Where those fields are absent, a separate, provenance-tracked astronomical reference catalog may augment the UI/test dataset without silently changing the original seed values. The seed collection is not expected to contain 1,000 systems.
- **Procedurally generated systems:** Generate a separate batch through StarSim and retain their generated provenance. They are ordinary test systems; this exercise does not require bespoke or unusually diverse worlds.

StarSim should complete/populate the known-system seeds where information is missing, while keeping observed/source-supplied properties distinguishable from generated or estimated completion. The EVE Dashboard's existing constellation/system-location information is a relevant basis for displaying the known Local Bubble portion; confirm its actual data path and coverage before treating it as a complete 1,000-system visualization solution.

The two groups can be combined into a modest initial test batch and later expanded. A future stress target may approach 1,000 systems, but that is a scalability benchmark—not a current gameplay requirement, a required seed-catalog size, or a commitment to populate 1,000 real Local Bubble stars. The purpose is to exercise system creation/completion, location-aware display, AWS deployment, network topology, and large-network management using both real seed inputs and procedural generation.

The network should be deliberately connected rather than assigning exactly one AWS installation to every system. AWS deployment count and placement are determined by the topology and the applicable counterbalance/placement rules: some systems may need one installation, while junction or multi-link systems may require two or more. Use complete standard AWS installations; do not create bespoke station variants for this benchmark.

For this controlled infrastructure test, EM resource availability/production restrictions may be bypassed so they do not prevent construction. This exception does **not** bypass AWS placement, counterbalance geometry, endpoint/pairing requirements, or network-connectivity validation. The exercise is a test harness, not normal gameplay economics or a claim that the full 1,000-system workflow is implemented.

---

## Real-system astronomical reference data and the Sol neighborhood UI

**OWNER-CONFIRMED UI / CATALOG DIRECTION — 2026-11-24**

The curated `data/json-data/star_systems/` collection already contains a deliberately selected set of real nearby star-system seeds. This is an initial library, not a complete census; expanding the real-system library is planned. The existing seed files remain incomplete starting information for StarSim and should not be treated as complete playable systems.

For the Sol-centered Player Galaxy View, the separate `galaxy-game-ui` prototype may build a derived astronomical reference fixture by joining those existing seed identities to published astrometric data and IAU constellation boundary geometry. This UI fixture is a presentation input, not a change to StarSim's seed schema or authoritative game state.

The derived reference data may include:
- source identity and the matching curated seed filename/identifier;
- right ascension and declination, including their stated epoch/reference frame when available;
- distance/parallax and its source;
- Cartesian spatial coordinates derived from the astrometric inputs, with an explicitly documented coordinate convention;
- optional IAU constellation association and the boundary geometry used to derive/display it;
- source attribution, precision/epoch limitations, and differences between published values and values already present in the seed.

Do not silently overwrite source seed values when a reference catalog differs. Retain both values with provenance or record the discrepancy for review. Do not invent coordinates for systems whose source records lack them. Do not require a complete planetary inventory to display a known star system in the astronomical neighborhood.

Constellation membership is a sky-direction relationship, not a physical 3D region. It may be absent or unknown for generated systems and for real systems with insufficient astrometry. The Local Bubble is a separate physical-region concept; its boundary must not be inferred from constellation boundaries or from the extent of the current seed list.

The UI fixture may be reorganized or replaced as the prototype evolves. The long-term application representation of astronomical reference catalogs, constellation boundaries, coordinate epochs, physical regions, and links from systems to those records remains OPEN. No main-app seed schema, database schema, or StarSim generation behavior is changed by this UI work.

---

## Implementation cross-check — current source audit

**SOURCE-VERIFIED PARTIAL AUDIT — 2026-11-20.** This section records the current behavior found in the main-app source. It takes precedence over historical implementation claims in frozen documents. It does not replace the owner-confirmed design direction above.

### Seed lookup and generated outputs

- `Lookup::StarSystemLookupService` loads JSON from both the curated `STAR_SYSTEMS_PATH` and `GENERATED_STAR_SYSTEMS_PATH`. Its lookup prefers curated records before generated records.
- The lookup service therefore treats curated and generated JSON as distinct source classes; the presence of a JSON record does not mean it is a fully populated or currently active database system.
- `scripts/local_bubble_expand.rb` is a batch runner that reads JSON seed files, calls the generic hybrid method, and writes timestamped outputs under `GENERATED_STAR_SYSTEMS_PATH`. It is an available development/processing script, not evidence that production scouting uses batch pre-generation.
- The active source audit did not establish a completed archive/restore lifecycle or a fully implemented on-demand frontier-generation workflow. Those remain design intent/open implementation work.

### Generic hybrid completion is currently narrow

The current `StarSim::ProceduralGenerator#generate_hybrid_system_from_seed_generic` implementation:

- Expects `celestial_bodies` to be an array when categorizing seed bodies.
- Preserves recognized seed-body categories and adds the body-level `from_seed: true` marker.
- Places unrecognized body types into the terrestrial-planet collection as a fallback.
- Checks each star for an existing linked terrestrial planet and adds one if none is found, using a terraformable template when available or the procedural planet path otherwise.
- Does **not** currently fill missing gas giants, ice giants, dwarf planets, asteroids, or additional terrestrial populations as a general completeness target.

The body-level `from_seed` marker is useful but is not a complete per-property provenance model. It does not by itself distinguish observed values from estimated/generated values within a mixed or completed body. The mixed-source Local Bubble benchmark will need that distinction preserved or strengthened; do not assume this method already provides it.

### JSON output integrity and identifier audit (source verified 2026-12-06)

This is a targeted audit of the generator and its output-contract spec. It records observed code separately from intended behavior. The spec defines expectations; it is not evidence that the suite currently passes.

**Output-contract expectations in the spec**
- Recursively reject hashes containing keys that become identical after conversion to strings (for example, `:atmosphere` and `"atmosphere"`). JSON serialization can write both keys, while a JSON parser retains only one value.
- Require generated terrestrial planets to have non-empty identifiers.
- Check identifier uniqueness across stars, every celestial-body category, and nested moons.
- Check that hybrid completion preserves seed bodies and distinguishes retained bodies from generated additions.

**Verified implementation findings**
- **Template atmosphere-key collision:** template-derived terrestrial output can retain a string-keyed `"atmosphere"` from template data and then add a symbol-keyed `:atmosphere` from the generator. The collision is present in the audited template-generation path. See `galaxy_game/app/services/star_sim/procedural_generator.rb:558,642` and the fixture/spec checks in `galaxy_game/spec/services/star_sim/procedural_generator_output_contract_spec.rb:51-78`.
- **Generic hybrid identifier reuse:** `generate_hybrid_system_from_seed_generic` derives a template-generated planet identifier using `@planet_counter + 1` in its per-star fill loop, but does not advance the counter in that loop. More than one template-generated addition in the same invocation can therefore reuse the same identifier. The name generator formats the supplied counter; it does not reserve or check identifiers. See `procedural_generator.rb:26,232-254` and `galaxy_game/app/services/name_generator_service.rb:68-70`.
- **Hybrid entry points are distinct:** `generate_hybrid_system_from_seed` is the Alpha Centauri-specific path; `generate_hybrid_system_from_seed_generic` is the data-driven seed-completion path. The standalone `scripts/generate_hybrid_system.rb` runner calls the Alpha Centauri-specific method. The `scripts/local_bubble_expand.rb` batch runner calls the generic method. Do not use one runner as evidence that the other path has been exercised. See `procedural_generator.rb:113-259`, `scripts/generate_hybrid_system.rb:21-33`, and `scripts/local_bubble_expand.rb`.
- **Filename timestamps are not identity guarantees:** the inspected standalone hybrid runner and `starsim:generate_systems` Rake task format timestamps to second precision. A timestamp in a filename does not establish uniqueness of a system/body identifier or prevent two writes with the same identifier and timestamp from targeting the same path. See `scripts/generate_hybrid_system.rb:21-33` and `galaxy_game/lib/tasks/generate_star_systems.rake:39-42`.

**Not established by this audit**
- Hydrosphere and biosphere symbol/string collisions are not verified; do not report them as current defects.
- Whether the referenced alien-world template JSON files are tracked in Git was not checked.
- The output-contract spec was inspected but not executed as part of this documentation audit. Do not describe its expectations as passing tests.
- Stable identifiers across persistence/reload, a live-plus-archive uniqueness registry, and the full snap archive/unload/reconnect lifecycle are design intent documented elsewhere on this page, not implementation established by the inspected generator/runner.

**Spec references:** `galaxy_game/spec/services/star_sim/procedural_generator_output_contract_spec.rb:5-16,51-78,117-143`.

---
### Hybrid-completion experiments are converging — historical evidence (2026-12-30)

**OWNER-SHARED EXPERIMENT HISTORY — NOT A CURRENT SCHEMA OR SOURCE AUDIT**

The owner supplied two earlier Alpha Centauri experiment outputs for comparison. The starting seed described the Milky Way / Alpha Centauri identity, Alpha Centauri A and B, Proxima Centauri, and known Proxima Centauri b/c information. StarSim was then given that partial information and completed the system into a playable game-world result. The owner confirms that this basic seeded-completion workflow has been exercised successfully; generation still needs substantial tuning and is not the current main work priority.

The examples show the intended convergence:

- Retain the supplied system and stellar identities and preserve known seed bodies and their supplied values.
- Add missing planetary content around the relevant stars through procedural and template-based generation.
- Add game-useful world attributes such as geosphere, hydrosphere, atmosphere, volatile-reservoir, material-yield, terraforming-difficulty, and market fields where the generation path supplies them.
- Keep catalog/seed facts distinct from generated planetary architecture and game-specific simulation attributes.
- Produce a system that can be loaded and played; do not require the output to be an exhaustive or fully observed astronomical catalog.

The later test marked retained Proxima planets with `from_seed: true` and template-derived additions with `from_template: true`. These flags are useful experimental evidence of coarse body-level origin. They are not a finalized provenance schema, do not establish per-property provenance, and must not be assumed to describe the latest implementation. The two examples also use differing atmosphere and body-field shapes; they are historical test artifacts, not authoritative JSON contracts.

**Questions and follow-ups exposed by the examples — recheck against current source before creating fixes**

- **Stable identity:** the later example gives both generated planets the identifier `AC-01-b`; the retained Proxima planets have no identifiers in that example. Verify current identifier assignment and uniqueness across all stars, body categories, and nested bodies.
- **Host-star and orbit relationships:** generated bodies identify different parent stars and use `orbits[].around`. Verify that each orbit is tied to the intended star and that calculations use the correct host-star mass and luminosity. Multi-star orbital stability is a separate, broader concern; the examples do not validate it.
- **Orbital consistency:** the later example's top-level `orbital_period` values differ from the nested `orbits[].orbital_period_days` values. Establish the canonical meaning, units, and consistency rules for both fields before normalizing or removing either.
- **Physical plausibility and units:** validate period, insolation, temperature, albedo, mass, radius, density, and gravity together. Some temperatures in the earlier completed example are extreme; treat that as a quality signal to investigate, not proof that the current generator still emits those values.
- **Environmental data shape:** the examples vary between flat and nested atmosphere representations and between `atmosphere` and `atmosphere_attributes`. The earlier completed example also had differing top-level and nested `geological_activity` values. Compare producers, loader normalization, and consumers before selecting a canonical shape.
- **Hydrosphere coverage:** one completed example included `total_water_mass` and `surface_coverage`; the later test omitted a hydrosphere block. Neither example establishes that every generated body must have those fields or resolves the separate `state_distribution` semantics.
- **Origin and game state:** distinguish observed/seeded stellar and planetary facts, generated bodies, template-derived starting profiles, and game-specific values such as volatile reservoirs, material-yield bias, terraforming difficulty, and market status. Do not present game-generated values as astronomical observations.

These are experiment-derived review questions, not claims that every issue remains in current code. The source-verified 2026-12-06 output-contract findings above remain separately labeled and should be rechecked against the current branch before implementation. The detailed intent and playability boundary are in [StarSim World Generation, JSON Loading, and Small-Body Population](starsim_world_generation_and_population.md).

This evidence does not promote StarSim work, expand the current stabilization scope, or make the old example JSON a required output fixture. Keep the experiments available as historical comparison material while current priorities remain elsewhere.

### Scouting integration is not yet the proposed on-demand completion flow

Current `AIManager::WormholeScoutingService#execute_scouting_mission` creates a scouting wormhole, calls `load_system_data`, then deploys probes and analyzes the loaded data. `load_system_data` reads the named JSON file directly from the curated `data/json-data/star_systems` directory. The method does not currently call `StarSim::ProceduralGenerator` to complete the seed before probe deployment.

Current `process_natural_discovery` validates the discovery event and updates the wormhole contract; it does not generate or complete the target system.

Accordingly, the frozen `WORMHOLE_SCOUTING_INTEGRATION.md` proposal to add a `generate_complete_system_from_seed` workflow and populate all body categories is **not implemented in the inspected service**. Its proposed body-count targets and prize-evaluation changes are historical requirements/proposals, not current generator behavior or approved numerical rules. The owner-confirmed on-demand frontier direction remains valid design intent, but implementation must be reconciled with the current service and code before being described as operational.

### Historical StarSim rule proposals not adopted as current rules

The frozen `docs/architecture/logistics/STARSIM_GENERATION_RULES.md` proposes high-mass planetary anchors, a 5-AU natural-wormhole buffer, brown-dwarf hub preference, and dual-link topology. These are not established StarSim generation rules in the current wiki or by the source inspected for this audit. Do not import them as current constraints without owner confirmation and code verification.

The current Rails code contains a fixed value of three in several wormhole-generation and registration checks. **This is an existing implementation constraint, not an approved design limit.** The owner has clarified that a per-system limit may be needed, but its value and governing rule remain OPEN. The value may have originated in the Sol counterbalance arrangement, where existing large bodies such as gas and ice giants could provide substantial counterbalance; that historical rationale is plausible but has not yet been verified. Do not generalize the current value to every system. Any eventual limit should be evaluated against the system's available mass distribution, counterbalance geometry, and network topology.

### Terrain-generation material belongs outside StarSim

The frozen `docs/architecture/starsim/OVERVIEW.md` and `PROCEDURAL_INTENT.md` mix star-system generation with weathering, NASA elevation data, Civ4/FreeCiv terrain, and shoreline processing. Those terrain/map-generation topics belong with Map Studio and the relevant planetary simulation documentation, not this StarSim system-generation specification. The active wiki's StarSim/Map Studio boundary remains authoritative.

---

## 3. Seed Hash Structure

`ProceduralGenerator#generate_system_seed` returns a Ruby hash with the following top-level keys. This is the intermediate format consumed by `fallback_build` and written to JSON — it is **not** the same as the persisted ActiveRecord model structure.

```
{
  "galaxy"          => { ... },
  "solar_system"    => { ... },
  "metadata"        => { ... },
  "stars"           => [ ... ],
  "celestial_bodies" => {
    "terrestrial_planets" => [ ... ],
    "gas_giants"          => [ ... ],
    "ice_giants"          => [ ... ],
    "dwarf_planets"       => [ ... ],
    "asteroids"           => [ ... ]
  }
}
```

The hybrid generic path also includes `"moons"` as a key inside `"celestial_bodies"`.

**Wormholes are not part of the seed hash.** They are a separate system and are never generated or stored as part of system seed files.

### Dynamic wormhole network — owner-confirmed design intent

The wormhole network is not fixed by design and is separate from system seed data:

- **Natural wormholes** can shift through their lifecycle, potentially in response to reaching a mass limit; the Hammer Protocol can also deliberately force a natural exit to shift. A shift changes the current exit/connection and is distinct from an uncontrolled snap. The precise relationship between mass-limit exhaustion, shifting, and snapping remains to be reconciled in the natural-wormhole physics design.
- A natural shift can create a new survey opportunity. The AI Manager announces survey missions, players explore the newly accessible system, and survey findings establish whether it is a valuable prize with strong resource and terraforming targets.
- Discovery does not require immediate AWS construction or a forced shift. If a system is not selected for permanent reconnection or settlement, the AI Manager may deploy stabilization satellites and keep its natural wormhole open for as long as continued player harvesting is worthwhile and supportable.
- The AI Manager can later choose to use the Hammer Protocol to force the natural exit to shift, or remove the stabilization satellites and allow the wormhole to degrade naturally. These are distinct operational choices; neither is an automatic consequence of completing a survey.
- For a selected frontier, the AI Manager determines suitable AWS placement (potentially one or two stations in the new system) and coordinates construction while natural access remains open.
- Once the frontier AWS endpoint is ready, an active Sol-side AWS route serving another system can be disconnected and reassigned to connect Sol to the new station. The displaced route can be retargeted elsewhere, reorganizing rather than simply accumulating fixed links.
- After the artificial route provides durable access to Sol's industrial network, operators can use the Hammer Protocol to shift the natural exit to a new location and begin another survey cycle. If the system is not permanently integrated, the natural route can instead remain stabilized by satellites for ongoing harvesting; the AI Manager can eventually hammer it or remove the satellites and let it degrade naturally.
- **Artificial wormholes** can therefore be shut down and retargeted as part of deliberate network reconfiguration. System records and wormhole connection state remain distinct: a system may continue to exist in simulation/data while its former route is no longer active or accessible.
- Any UI, route planner, or network overview must use current connection state when determining available routes. Historical/configured connections are not proof of current traversability.

This is the owner's likely strategic expansion pattern, not yet a locked rule or an automatic result of every natural shift or survey. The AI Manager evaluates survey evidence, resource/terraforming value, infrastructure and logistics costs, and network priorities. Exact persistence, timing, event handling, AWS placement/pairing, route-reassignment mechanics, and runtime implementation must still be checked in code as the wormhole systems evolve.

### `galaxy` block

| Field | Type | Notes |
|---|---|---|
| `"name"` | String | Galaxy name; defaults to `"Milky Way"` |
| `"identifier"` | String | Galaxy identifier; defaults to `"MILKY-WAY"` |

### `solar_system` block

| Field | Type | Notes |
|---|---|---|
| `"name"` | String | Generated by `NameGeneratorService#generate_system_name` |
| `"identifier"` | String | Derived: `system_name.upcase.gsub(/\s+/, '-')` |

### `metadata` block

| Field | Type | Notes |
|---|---|---|
| `"naming_status"` | String | Always `"scientific_catalog"` at generation time |
| `"original_scientific_id"` | String | Set only after `rename_system_for_settlement` runs |
| `"vetted_for_system_a"` | Boolean | Set only on vetted system loads |

**Naming lifecycle:** Systems are generated with scientific catalog identifiers. When a player or AI initiates settlement, `rename_system_for_settlement` replaces the identifier with a proper settlement name via `NameGeneratorService#generate_star_proper_name` and updates `naming_status` to `"settlement_named"`.

### Story-system naming exception: `AOL-732356`

**OWNER-CONFIRMED EDEN ROLE AND EARLY-TUNING INTENT — 2026-11-25:** Eden is intended to be the first system reached through the wormhole from Sol. Its defining gameplay requirement is that it offer better terraforming targets than Sol, not that it be an immutable or exact representation of a particular real astronomical system. The current `AOL-732356` JSON is a working generated candidate, not a locked final system identity or untouchable seed. It may be replaced by another generated system, manually adjusted, or deliberately tuned early in development to meet the role's gameplay and terraforming requirements.

Manual intervention is valid. This includes adjusting the system's stellar or planetary properties, changing its generated architecture where appropriate, and replacing temporary/generated working names with names selected for the setting. Names such as `Eden-A`, `Eden II`, or `Gas Giant 17` in the current JSON are working generated labels, not names that must be preserved. A final system name and body names may be chosen later; **Gaia** and **Aki Gaia** remain possibilities rather than decisions established here. Avoid confusing a temporary generated label with a locked proper name.

The existing JSON identifies the galaxy as **Milky Way** and the system as **Eden** (`AOL-732356`), with a generated M0V star and a collection of generated bodies. Those values can inform candidate matching and future tuning, but they do not prove that this is a real Milky Way system. The choice among retaining the generated candidate, matching it to a real star/system, adapting it to a known system, or selecting a different generated candidate should be made against the primary requirement: better terraforming opportunities than Sol. Preserve stable internal identifiers and references when renaming; a display/proper-name change must not accidentally create a different body or system identity.

This Eden-specific flexibility is an intentional exception to treating a generated JSON fixture as a fixed input. It does not authorize presenting manually adjusted or generated values as astronomical observations; retain provenance and distinguish observed, generated, and manually adapted values.

### General naming intent: stable identity, flexible names, and aliases

**OWNER-CONFIRMED DESIGN INTENT — use this as the guide when reviewing or tuning name generation.** A celestial body's identity must be independent of the names used for it. Its stable identifier establishes which world it is; names describe how that world is referred to. Changing, adding, translating, or selecting a different name must not create a new body or change its identifier.

A single celestial body may have multiple valid names or aliases at the same time. These may come from different languages, cultures, naming traditions, scientific or astronomical conventions, historical periods, local usage, or informal nicknames. Names that look like different naming systems or styles are not necessarily names for different worlds. For example, **Earth**, **Sol III**, **Sol Prime**, and **Topaz** could be alternative names or designations for the same world in a particular setting; they are illustrative possibilities, not a fixed mapping.

Name generation should remain flexible and may select names from different traditions or patterns. **Prime**, Roman-numeral designations, and distinctive thematic names are naming possibilities, not universal rules that determine a body's physical role, orbital order, or uniqueness. A generated name such as Sol Prime does not imply that the world must be the primary habitable planet, and Sol III does not necessarily identify a different world. The same world may be known by different names in different languages or contexts.

When the naming model is tuned, preserve enough context to distinguish a body's names and their usage where useful (for example, language, culture or naming tradition, designation type, and historical or local context). Do not assume one universally preferred name, a one-name-per-body relationship, or a one-to-one relationship between a naming pattern and a distinct celestial body. Alias/name resolution must resolve all recognized names to the same stable body identity.

This section records intended behavior; it does **not** claim that the current generator, JSON format, or persisted model fully supports multilingual names and contextual aliases today. Verify the implementation and data model before treating those capabilities as complete.

#### Current persisted model — verified 2026-11-19

The current Rails implementation already separates a celestial body's stable identity from its names, but supports only a simple alias list:

- `celestial_bodies.identifier` is a required, unique string column and is the stable internal identity used to refer to the body.
- `celestial_bodies.name` is a separate string column for the body's primary stored name. The `CelestialBody#name` method falls back to `identifier` when the name column is blank.
- `celestial_bodies.properties` is a non-null JSONB column. `CelestialBody` exposes `aliases` through `store_accessor :properties`; aliases are currently stored as an array of plain strings.
- The shared `CelestialBody` model provides `all_names`, `has_alias?`, `add_alias`, `remove_alias`, and `find_by_name_or_alias`. Planet subclasses inherit this behavior; it is not planet-only.
- `all_names` combines the primary name and aliases. Name/alias lookup also checks the stable identifier.

**Current limitation:** Alias entries have no structured attributes. The implementation does not currently record a name's designation type, language, cultural or naming tradition, source/authority, historical period, or validity. The existing alias array therefore cannot fully represent the richer naming intent above. The current model also does not establish a separate canonical/preferred-name policy beyond the `name` column.

**Design direction, not implemented:** Keep the stable identifier and existing primary-name field. Evolve the names/aliases stored in the celestial body's `properties` metadata into structured name records when this capability is implemented. Each record should retain the name and relevant context (such as name type, language, cultural tradition, source, and historical/validity information). Do not imply that this richer structure or its resolution rules already exist in the Rails model or current JSON import path.

The code review confirmed the shared implementation in `app/models/celestial_bodies/celestial_body.rb`, the inherited planet model in `app/models/celestial_bodies/planets/planet.rb`, and the `celestial_bodies` table migration. The current database stores `identifier` and `name` as separate columns and `properties` as JSONB.


**Scientific grounding:** Prefer naming practices recognizable from real astronomy over arbitrary fictional rules. In particular, keep scientific designations distinct from proper/common names. A designation may be catalog- or survey-based and may combine letters and numbers; exoplanet designations commonly build on the host star's designation with a lowercase letter. That letter convention is generally tied to discovery order, not necessarily orbital order. A proper name can coexist with the scientific designation; it does not have to replace it. Real astronomy does not have one universal exoplanet naming convention, so GalaxyGame should not impose one rigid pattern on every generated system.

For multilingual naming, retain names in their language of origin where appropriate and support transliteration or language-specific forms. Do not assume every language form is a literal translation: names may be inherited, culturally distinct, historical, or locally used. Keep the stable body identity and the relationship among its designations, proper names, and aliases explicit. Use the scientific designation as a reliable disambiguating reference, while allowing context-appropriate names to be displayed.

This is a science-inspired design direction, not a claim that GalaxyGame must reproduce every IAU rule or approval process. The goal is credible, recognizable astronomical conventions with room for fictional systems, cultures, and naming histories.
---

### `stars` array

Each entry is produced by `ProceduralGenerator#generate_stars`. Spectral type is selected by weighted probability (M: 76%, K: 12%, G: 7.6%, F: 3%, A: 0.6%, B: 0.1%, O: 0.01%).

| Field | Type | Notes |
|---|---|---|
| `"name"` | String | From `NameGeneratorService#generate_star_name` |
| `"identifier"` | String | `star_name.upcase.gsub(/\s+/, '-')` |
| `"type"` | String | Spectral class e.g. `"G2V"`, `"M5V"` |
| `"mass"` | Float | Solar masses |
| `"radius"` | Float | Meters |
| `"luminosity"` | Float | Solar luminosity units |
| `"temperature"` | Float | Kelvin |

When stars are created as AR objects (in `fallback_build`), additional fields are set: `type_of_star`, `life` (`"main_sequence"`), `age`, `r_ecosphere`, and a `properties` hash containing `"spectral_class"` and `"stellar_class"`.

---

## 4. Celestial Body Seed Fields

### Terrestrial Planets

Produced by `generate_terrestrial_planets` (procedural path) or `generate_from_template` (template path, ~40% of planets via `TERRAFORMABLE_CHANCE = 0.4`).

**String-keyed fields (present in all terrestrial planet seeds):**

| Field | Type | Notes |
|---|---|---|
| `"name"` | String | Scientific catalog identifier initially; e.g. `"TEST-SYSTEM-P1"` |
| `"identifier"` | String | Same as name at generation; sanitized by `sanitize_identifiers!` |
| `"type"` | String | Always `"terrestrial"` |
| `"mass"` | Float | kg |
| `"radius"` | Float | meters |
| `"density"` | Float | Derived: `mass / volume` |
| `"gravity"` | Float | m/s², derived |
| `"albedo"` | Float | 0.1–0.6 procedural; clamped 0.05–0.9 from template |
| `"surface_temperature"` | Float | Kelvin; recalculated from orbit after placement |
| `"size"` | Float | Earth radii: `radius / 6.371e6` |
| `"known_pressure"` | Float | atm |
| `"geological_activity"` | Integer | 10–90 |
| `"geosphere_attributes"` | Hash | See below |
| `"from_template"` | Boolean | `true` if derived from alien_world_templates |
| `"orbits"` | Array | Single-entry array; see orbit structure below |

**Optional string-keyed fields:**

| Field | Type | When present |
|---|---|---|
| `"moons"` | Array | 60% of terrestrial planets; produced by `generate_moons_for_planet` |
| `"market_status"` | String | `"unclaimed_procedural"` on procedural and hybrid systems |
| `"from_seed"` | Boolean | `true` when body is preserved from a seed file in hybrid mode |

**Symbol-keyed fields (added after generation, not serialized to JSON by default):**

| Field | Notes |
|---|---|
| `:atmosphere` | Hash from `AtmosphereGeneratorService#generate_composition_for_body` |
| `:hydrosphere` | Hash from `HydrosphereGeneratorService#generate` |
| `:biosphere` | Hash from `ProceduralGenerator#generate_biosphere_data` |

When `generate_planet_at_orbit` is used (hybrid seeding), these are instead stored as string-keyed `"atmosphere_attributes"`, `"hydrosphere_attributes"`, and `"biosphere_attributes"` so they serialize to JSON correctly.

**`"geosphere_attributes"` hash:**

| Field | Type | Notes |
|---|---|---|
| `"geological_activity"` | Integer | 10–90 |
| `"tectonic_activity"` | Boolean | ~40% chance |
| `"total_crust_mass"` | Float | kg; 1–5% of body mass |
| `"total_mantle_mass"` | Float | kg; 60–70% of body mass |
| `"total_core_mass"` | Float | kg; 25–35% of body mass |

**`"orbits"` array entry:**

| Field | Type | Notes |
|---|---|---|
| `"around"` | String | Star name or `"Primary Star"` |
| `"semi_major_axis_au"` | Float | AU |
| `"eccentricity"` | Float | 0.0–0.3 |
| `"inclination_deg"` | Float | degrees |
| `"orbital_period_days"` | Float | Kepler's Third Law: `sqrt(a³) * 365.25` |
| `"distance"` | Float | Same value as `semi_major_axis_au` |

### Gas Giants

Produced by `generate_gas_giants`. Placed further out (orbit index offset +3).

| Field | Type | Notes |
|---|---|---|
| `"name"` | String | `"Gas Giant {n}"` |
| `"identifier"` | String | `"GAS_GIANT-{n}"` |
| `"type"` | String | `"gas_giant"` |
| `"mass"` | Float | 10–1000 Earth masses |
| `"radius"` | Float | 4–20 Earth radii |
| `"density"` | Float | Derived |
| `"gravity"` | Float | Derived |
| `"albedo"` | Float | 0.4–0.9 |
| `"surface_temperature"` | Float | Kelvin |
| `"orbits"` | Array | Same structure as terrestrial |
| `:atmosphere` | Hash | Symbol key; from `AtmosphereGeneratorService` |
| `:hydrosphere` | Hash | Symbol key; from `HydrosphereGeneratorService` |

### Ice Giants

Produced by `generate_ice_giants`. Placed further out (orbit index offset +5). Same field structure as gas giants with:
- `"type"` = `"ice_giant"`
- Mass range: 10–50 Earth masses
- Radius range: 3–5 Earth radii
- Albedo: 0.5–0.8

### Dwarf Planets

Produced by `generate_dwarf_planets`. Placed furthest out (orbit index offset +7).
- `"type"` = `"dwarf_planet"`
- Mass range: 0.01–0.1 Earth masses
- Radius range: 0.1–0.5 Earth radii
- Same core fields as gas giants; no `"geosphere_attributes"`

### Asteroids

Produced by `generate_asteroids` (5–15 per system).

| Field | Type | Notes |
|---|---|---|
| `"name"` | String | Sanitized to `"{SYSTEM}-AST-{n}"` by `sanitize_identifiers!` |
| `"identifier"` | String | Same format |
| `"type"` | String | `"asteroid"` |
| `"mass"` | Float | kg |
| `"radius"` | Float | meters |
| `"diameter_km"` | Float | `(radius * 2) / 1000` |
| `"density"` | Float | Derived |
| `"gravity"` | Float | Derived |
| `"albedo"` | Float | 0.05–0.3 |
| `"surface_temperature"` | Float | Kelvin |
| `"orbits"` | Array | Belt zone: 2.0–4.0 AU |

---

## 5. ActiveRecord Model Hierarchy

`fallback_build` maps seed data to the following AR model classes. The full planet subclass taxonomy is larger than what `fallback_build` currently samples — additional subclasses exist in the codebase and will require generator updates.

**Currently sampled by `fallback_build`:**

| Seed Type | AR Class |
|---|---|
| Terrestrial (procedural/template) | `CelestialBodies::Planets::Rocky::TerrestrialPlanet` |
| Super-Earth | `CelestialBodies::Planets::Rocky::SuperEarth` |
| Gas Giant | `CelestialBodies::Planets::Gaseous::GasGiant` |
| Ice Giant | `CelestialBodies::Planets::Gaseous::IceGiant` |
| Ocean Planet | `CelestialBodies::Planets::Ocean::OceanPlanet` |
| Small Moon | `CelestialBodies::Satellites::SmallMoon` |
| Large Moon | `CelestialBodies::Satellites::LargeMoon` |

**Known additional subclasses not yet mapped by the generator `[PENDING generator update]`:**

| AR Class | Namespace |
|---|---|
| `CelestialBodies::Planets::Rocky::LavaWorld` | Rocky |
| `CelestialBodies::Planets::Rocky::CarbonPlanet` | Rocky |
| `CelestialBodies::Planets::Ocean::HyceanPlanet` | Ocean |
| `CelestialBodies::Planets::Ocean::WaterWorld` | Ocean |

> **Phase 3 task:** The generator's `planet_types` array in `fallback_build` must be expanded to include all confirmed subclasses. Each addition requires corresponding `minimum_mass_for_type`, `minimum_radius_for_type`, `minimum_gravity_for_type`, `random_mass_for_type`, `random_radius_for_type`, `random_density_for_type`, and `random_gravity_for_type` case branches.

**All celestial body AR models share these base fields** (from `CelestialBody` factory):

`name`, `identifier`, `size`, `gravity`, `density`, `mass`, `radius`, `status`, `orbital_period`, `albedo`, `insolation`, `surface_temperature`, `known_pressure`, `properties` (JSONB)

**All bodies auto-create these AR associations after save:**

`Atmosphere`, `Hydrosphere`, `Geosphere`, `Biosphere`, `SpatialLocation` (x/y/z coordinates), `StarDistance`

---

## 6. The Validation Gap — Architectural Directive

> **CRITICAL PHASE 3 DEBT ITEM**

`SystemGeneratorService#fallback_build` and `ProceduralGenerator`'s generation methods do not validate generated orbital distances against `GameConstants::SAFE_DISTANCE_FROM_STAR` or `GameConstants::MAX_DISTANCE_FROM_STAR`. A planet or asteroid can be placed at an orbital distance that violates the macro spatial envelope and will be persisted silently.

Additionally, `fallback_build` uses `planet_class = planet_types.sample` with no weighting — body type distribution is currently uniform random across the 5 sampled types, which does not reflect realistic stellar system composition.

### Mandated Validation

The following exception and guard must be implemented in `UniverseRegistrationJob` (for JSON-path systems) and in `fallback_build` (for procedural AR-path systems) before Phase 4:

```ruby
class InvalidSystemBoundariesError < StandardError; end

def validate_orbital_distance!(body_name, semi_major_axis_au)
  distance_m = semi_major_axis_au * 1.496e11 # AU to meters

  if distance_m < GameConstants::SAFE_DISTANCE_FROM_STAR
    raise InvalidSystemBoundariesError,
      "'#{body_name}' at #{semi_major_axis_au} AU is inside the inner safety boundary (1 AU / #{GameConstants::SAFE_DISTANCE_FROM_STAR} m)"
  end

  if distance_m > GameConstants::MAX_DISTANCE_FROM_STAR
    raise InvalidSystemBoundariesError,
      "'#{body_name}' at #{semi_major_axis_au} AU exceeds the outer macro boundary (100 AU / #{GameConstants::MAX_DISTANCE_FROM_STAR} m)"
  end
end
```

Note: orbital distances in the seed are stored as AU (`semi_major_axis_au`). The macro constants are in meters. Conversion: `au * 1.496e11 = meters`. This conversion must be explicit in any validation — do not compare AU values directly against the meter constants.

### Coordinate Space Isolation Reminder

The macro spatial constants (`SAFE_DISTANCE_FROM_STAR`, `MAX_DISTANCE_FROM_STAR`) are in **meters** and apply to system-level orbital placement. The wormhole stabilizer constants (`STABILIZER_EFFECTIVE_RANGE = 100.0`) are in **local spatial grid units** and are entirely separate. These two systems must never be compared against each other. The commented-out `# MAX_DISTANCE_FROM_STAR = 1000.0` in `game_constants.rb` is a legacy artifact in local grid units and is not active.

---

## 7. Template System

`ProceduralGenerator` loads terraformable planet templates at initialization:

- Primary: `GalaxyGame::Paths::TEMPLATE_PATH/alien_world_templates_v1.1.json`
- Fallback: `GalaxyGame::Paths::TEMPLATE_PATH/alien_world_templates_v1.json`

Templates are filtered to `type == "terrestrial"` only. Required template fields (enforced by spec): `type`, `mass`, `radius`, `density`, `gravity`, `albedo`, `known_pressure`, `surface_temperature`, `geological_activity`, `geosphere_attributes`.

Template-derived planets are marked `"from_template": true`. Mass and radius receive ±5% variation via `generate_from_template`; density, gravity, and size are recalculated from the varied values. Albedo is also varied ±5% and clamped to `[0.05, 0.9]`.

Terraformable planets receive preferential orbital placement via `generate_optimized_orbital_parameters`, biasing toward the star's habitable zone. Procedural planets use `generate_orbital_parameters` which spaces planets by exponential distance from the star.

---

## 8. Gap Tracking & Known Issues

- [ ] **`fallback_build` — no orbital boundary validation:** Planets and moons are created without checking `SAFE_DISTANCE_FROM_STAR` or `MAX_DISTANCE_FROM_STAR`. Implement `validate_orbital_distance!` before Phase 4.
- [ ] **`fallback_build` — incomplete planet type coverage:** `LavaWorld`, `CarbonPlanet`, `HyceanPlanet`, `WaterWorld` are not yet in the `planet_types` sample array. Requires helper method branches for each new type.
- [ ] **`fallback_build` — uniform type sampling:** All 5 current types are sampled with equal probability. Should use weighted distribution reflecting realistic system composition (more terrestrial/rocky, fewer giants).
- [ ] **`generate_stars` stub vs full implementation:** `ProceduralGenerator#generate_stars` (the simple version, lines 36–45) produces only `name`, `identifier`, `mass`, and `galaxy` — it is a stub compared to the full `generate_stars` private method (lines 440–485) which includes full spectral class generation. The public stub must be removed or consolidated.
- [ ] **Symbol vs string key inconsistency in seed:** Sphere data (`:atmosphere`, `:hydrosphere`, `:biosphere`) is stored as symbol keys in the terrestrial planet seed but as string keys (`"atmosphere_attributes"`) in `generate_planet_at_orbit`. This inconsistency must be resolved before the seed format is treated as a stable contract.
- [x] **`known_pressure` field:** Set as `rand(0.1..2.0)` in procedural generation. **Unit confirmed: atm** — verified via sol-complete.json values (Venus=92, Earth=1.0, Mars=0.006) and consistent with `EARTH_ATMOSPHERE`/`HUMAN_LIFE_SUPPORT` constants.

---

*Last verified against: `star_sim/system_generator_service.rb`, `star_sim/procedural_generator.rb`, `spec/factories/celestial_bodies.rb` — Phase 3 (Integration & Restoration)*

*See also: [Shared Services Integration Boundaries](./shared_services_integration_boundaries.md)*
