# Galaxy Game Wiki

An original space-colonization and planetary simulation game: settlements, industrial logistics, markets, and AI-driven expansion across the solar system and beyond. It draws selectively on ideas from many games and applications without reproducing any one of them.

This folder is the **live wiki** — the front door for players, contributors, and agents continuing work.

---

## How this wiki relates to everything else

> **Development sequencing:** work is owner-selected and deployment-driven, not selected automatically from available drafts or agents. The current agreed gates and scope-control rules are in [Status and Gaps](status_and_gaps.md#development-work-selection-and-deployment-gates). Agents must not create parallel work or advance to another draft solely because capacity is available.


| Material | Role |
|----------|------|
| **This folder (`docs/wiki/`)** | Live entry: orientation, design intent, open options, and in-repo status/gaps |
| **Task / work-order files** | Disposable work orders and a **harvest source** for intent — not design truth. When updated, they should link **here** |
| **`docs/wiki_reorganization/`** | Planning / archaeology archive — not day-to-day navigation |
| **`docs/architecture/`, `docs/developer/`, etc.** | Retired reference and harvest sources; extract useful, verified intent into the wiki, but do not maintain or synchronize these documents |

**Rule:** Topic pages hold durable design intent, rationale, and verified code context. Unresolved project decisions, investigation findings, and actionable gaps are managed through the project's separate work-review process. Work orders reference the relevant topic pages. Older task piles are ore to harvest, not a second documentation tree.

---

## Navigation by category

| Directory | Description |
|-----------|-------------|
| [**astronomy/**](astronomy/) | Celestial systems, star maps, and procedural system generation (StarSim) |
| [**logistics/**](logistics/) | Hauling, markets, financial engines, AI manager, and market bootstrapping |
| [**player/**](player/) | Orientation, getting started, player roles, discoveries, and optional world flavor |
| [**storyline/**](storyline/README.md) | Narrative arc, Snap history, post-Snap expansion, and faction context |
| [**infrastructure/**](infrastructure/README.md) | Pre-player logistics architecture, atmospheric harvesting, and planetary protection |
| [Worldhouse Engineering](infrastructure/worldhouse_engineering.md) | Geological enclosures, incremental construction and occupancy, atmospheric establishment and conditioning |
| [Settlement Thermal Management](infrastructure/settlement_thermal_management.md) | Settlement-level heat recovery, distribution, heat pumps, thermal storage, and heat rejection |
| [**engineering/**](engineering/) | Station construction, expansion protocols, and post-snap reconnection |
| [**technical/**](technical/) | System commands, ISRU fabrication, precursor missions and research possibilities, biology & terraforming, and ballistic corridors |
| [**ui/**](ui/) | Interface design intent, visual identity, and reviewed user experiences |

---

## UI & Experience

The [UI & Experience wiki](ui/README.md) is the design authority for Player, Admin, and AI Manager interfaces. The [Admin Celestial Body View](ui/05_admin_celestial_body_view.md) page distinguishes intended future experience from the current legacy Rails 7 implementation and records the direction for porting views into the separate UI prototype. Admin tool boundaries—including **Map Studio** (initial terrain / geographic data), Digital Twin, and separation from TerraSim and AI Manager—are summarized in [Admin Dashboard and AI Manager](ui/03_admin_and_ai_manager.md).

---

## Player

Orientation and game-facing systems (what the game is trying to be, and how it plays).

| Page | Notes |
|------|--------|
| [Getting started](player/getting_started.md) | Run the game, first session |
| [Player roles and alignment](player/player_roles_and_alignment.md) | Roles and alignment (verify against code) |
| [First hour & entry state](player/first_hour_and_entry_state.md) | What players meet at entry: active starts, AWS timing, dashboard |
| [Settlement progression & footholds](player/settlement_progression_and_footholds.md) | Settlement evolution stages, first foothold requirements, expansion gates |
| [Eden disconnect & emergent history](player/eden_disconnect_and_emergent_history.md) | Snap event, post-isolation emergent states, system recovery protocols |
| [Settlement ownership and governance](player/settlement_ownership_and_governance.md) | Distinction among Settlement, Colony, corporation, and player; ownership vs governance relationships |
| [Optional discoveries & Easter eggs](player/easter_eggs_and_discoveries.md) | Optional mysteries, scientific milestones, historical artifacts, humorous events, and science-fiction-inspired discoveries |
| [Martian Ascension — Optional Strategic Storyline](player/martian_ascension_storyline.md) | Optional Mars-focused strategic arc: terraforming, resource partnerships, economic self-sufficiency, and political autonomy |
| [Space and Surface Operations](player/space_and_surface_operations.md) | Intended gameplay boundary between spacecraft-based space operations and planetary surface operations; craft autonomy, operational groups, routes, activities, and asynchronous execution |

---

## Logistics & Markets

| Page | Notes |
|------|--------|
| [AI Manager economic loops](logistics/ai_manager_economic_loops.md) | AI Manager market interaction, debt/austerity, Virtual Ledger, stockpile buffers |
| [AI Manager & autonomous coordinators](services/ai_manager.md) | AI Manager responsibilities, decision-making, mission execution, and settlement development intent; external world-map examples as learning references (not playable imports); does not generate terrain (StarSim / Map Studio) |
| [Logistics and hauling](logistics/logistics_and_hauling.md) | Transport and hauling intent |
| [Player inventory and settlement storage](logistics/player_inventory_and_settlement_storage.md) | Player-owned inventory, docked-craft capacity, base storage, market orders, and automated craft operations — working intent |
| [Resource and market logistics](logistics/resource_and_market_logistics.md) | Resources ↔ markets (strongest market page) |
| [Market and AI bootstrapping](logistics/market_and_ai_bootstrapping.md) | Market models + AI construction bootstrap |
| [Financial engine](logistics/financial_engine.md) | GCC/USD, peg, market friction |
| [Markets, EAP & GCC/USD peg](markets/markets_eap_and_peg.md) | Canonical consolidation: markets pair + EAP ceilings + GCC/USD calibration peg |
| [EAP & AI Manager escalation](logistics/eap_and_ai_manager_escalation.md) | Earth Anchor Price escalation paths |
| [Import order & cycler models](logistics/import_order_and_cycler_models.md) | Import orders and cycler transit models |
| [Terraforming economic integration](logistics/terraforming_economic_integration.md) | Seed path vs brute-force economics — see also [Terraforming options](infrastructure/terraforming_options.md) for the mechanical pathways |
| [Skimmers & mixed volatiles](logistics/skimmer_and_mixed_volatiles.md) | Venus skimmer as in-flight processor; mixed-volatiles inventory; tanks = capacity, inventory = ledger |

---

## Astronomy & Celestial Systems

| Page | Notes |
|------|--------|
| [Sol System Reference](astronomy/sol_system_reference.md) | Concrete Sol system reference: bodies, roles, infrastructure milestones, wormhole context |
| [Scenario: Super Mars](astronomy/scenario_super_mars.md) | Super-Mars test-bench scenario |
| [System blueprints](astronomy/system_blueprints.md) | Documents **StarSim**: procedural system generation and loading JSON systems to initialize that part of the game (not manufacturing unit/structure blueprints) |
| [StarSim world generation and population](astronomy/starsim_world_generation_and_population.md) | StarSim's world-building boundary, saved-JSON loading, small-body populations/materialization, and separation from resource-deposit discovery |
| [Celestial systems](astronomy/celestial_systems.md) | Per-system documentation **template** (fill per system; not a Sol dump by itself) |
| [Starsim & Protection Classes](astronomy/starsim_and_protection_classes.md) | Astrophysics / PPC physics expansion only — not the StarSim generation entry. Generation and code reality: [StarSim architecture](design/starsim_and_protection_classes.md). |

---

## Design & Architecture

| Page | Notes |
|------|-------|
| [StarSim architecture](design/starsim_and_protection_classes.md) | Canonical StarSim generation, unit boundaries, CelestialBody contracts, code reality. PPC/radiation detail: [Starsim & Protection Classes](astronomy/starsim_and_protection_classes.md). |
| [Gameplay Principles](design/gameplay_principles.md) | GalaxyGame identity and high-level principles for science-grounded, strategic, exploratory, long-horizon, and automated gameplay |\n| [Operational and economic feedback loop](design/operational_and_economic_feedback_loop.md) | Cross-system model connecting infrastructure requirements, AI Manager coordination, missions and ships, industrial production, markets, and player activity |

---

## Infrastructure & Engineering

| Page | Notes |
|------|--------|
| [Atmospheric harvesting](infrastructure/atmospheric_harvesting.md) | Gas / atmosphere harvesting |
| [Atmospheric escape, retention & recovery](infrastructure/atmospheric_escape_and_recovery.md) | Natural atmospheric loss as resource depletion; technology options for retention and orbital recovery |
| [Contamination & biosafety](infrastructure/contamination_and_biosafety.md) | Biological contamination risk, containment engineering, biosafety practices, and the relationship to planetary protection |
| [Power options](infrastructure/power_options.md) | Power generation and distribution across phases (surface, orbital, and deep-space) |
| [Fusion power and fuel strategy](infrastructure/fusion_power_and_fuel_strategy.md) | Lunar He-3 recovery and export, strategic fusion fuel, advanced-craft power, and the distinction between fusion reactors and fusion drives |
| [Settlement infrastructure](infrastructure/settlement_infrastructure.md) | Settlement and structure design intent, with a code-verified note and open items |
| [Surface habitat options](infrastructure/surface_habitat_options.md) | Surface habitat thought exercise: dome pressurization, oxygen setup, power gate |
| [Life-support systems & waste recycling](infrastructure/life_support_systems_and_waste_recycling.md) | Unit-based habitat life support, waste and water recovery, existing processing units, integrated HVAC assumptions, and facility scaling |
| [Station construction options](engineering/station_construction_options.md) | Options for station build pipelines |
| [Mars Settlement Development Path](engineering/mars_settlement_development_path.md) | Optional preferred Mars vision: industrial/logistics hub linking inner and outer Sol; legacy concepts retained, moon strategy under reconsideration |
| [Venus Settlement and Planetary Transformation Options](engineering/venus_settlement_options.md) | Optional orbital/cloud-city settlement concepts, Project Elysium alternatives, and separate WasteGate concept |
| [Interstellar communications](engineering/interstellar_communications.md) | Light-speed EM plus store-and-forward relays and physical carriers; portals and wormholes shorten carrier routes, not signal travel time. **Resolved:** historical FTL-communications discrepancy documented. |
| [Game time and simulation loop](engineering/game_time_and_simulation_loop.md) | Proposed shared game clock, simulation advancement flow, pause/speed behavior, and code gaps |
| [Unit & Manufacturing blueprints](engineering/unit_and_manufacturing_blueprints.md) | Canonical wiki entry for crafted equipment JSON schemas, build pipelines, and operational data roles (design intent only) |
| [Material data and reference pricing](engineering/material_data_and_pricing.md) | Material template direction, provenance, reference-price hierarchy, and BOM mass consistency |
| [HLT Prototype demonstration](engineering/hlt_prototype_demonstration.md) | Experimental HLT Prototype scope, data-first preparation, reuse, and mission-validation boundary |
| [Lunar Construction Equipment](engineering/lunar_construction_equipment.md) | Construction equipment family intent: RH earthmoving, RS microwave sintering, and candidate hauling/excavation/loading/grading capabilities |
| [HLT Mk1 early variant reference](engineering/hlt_mk1_early_variant_reference.md) | Historical Starship-named HLT Mk1 standard, landing, lunar, cargo, and landing-cargo fitting suggestions to preserve and reconcile with current manifests |
| [Small satellite platforms](engineering/small_satellite_platforms.md) | New reusable small Mk1 GCC-mining/communications platform and alternate fits |
| [System B expansion protocol](engineering/02_system_b_expansion_protocol.md) | System B expansion protocol design |
| [Terraforming options](infrastructure/terraforming_options.md) | Pressure-first protection path, refined Venus→Mars mass-driver pipeline, softer longer-horizon options |
| [Propulsion classes & heavy-tug economy](infrastructure/propulsion_and_heavy_tug_economy.md) | HLT Mk tiers, tug propulsion progression (nuclear → fusion → continuous fusion), slag propellant economy, L1 staging, tug ↔ cycler/mass-driver relationships; OPEN gap list |
| [Modular orbital panel swarms](infrastructure/modular_orbital_panel_swarms.md) | Deployment, operation, and planetary roles of modular orbital panel swarms (Venus solar-shade, Mars solar-reflector); candidate design intent |

*Full pre-player logistics architecture, pipeline details, and planetary protection live under [Infrastructure](infrastructure/) — see that index for the complete table of contents.*

---

## Technical

Agent and implementer reference for **continuing work** — status, conventions, and operational orientation inside this repo. This wiki is for durable project knowledge, not work tracking.

| Page | Notes |
|------|--------|
| [Status and gaps](status_and_gaps.md) | In-repo documentation posture, known gaps, where to dig (no external status repo) |
| [Release and branching workflow](technical/release_and_branching_workflow.md) | Proposed development, integration, stable-release, and release-maintenance branch lifecycle; open for refinement |
| **Work review** | Work tracking and unresolved-item triage are maintained separately from this project wiki. |
| [Migration log](migration_log.md) | Which legacy documents have been absorbed into the wiki |
| [AI Manager logic](logistics/ai_manager_logic.md) | Canonical front door for AI priority loops, ACM boundaries, and system behavior |
| [System commands](technical/system_commands.md) | Console / simulation command reference (re-verify names before relying on them) |
| [GalaxyGame Visual Bible & Image Production](technical/visual_asset_generation_and_image_bible.md) | Blueprint-driven, individually generated visual assets; catalog, blueprint, exploded-view, icon, sprite, and consistency standards |
| [Generating star systems](technical/generating_star_systems.md) | Verified Rake commands for generating, listing, and clearing StarSim JSON seed files |
| [Optional game-data generation](technical/optional_game_data_generation.md) | Experimental, optional generation of structured game data; intended scope, current implementation limits, and separation from core game runtime |
| [Ballistic corridor](technical/venus_mars_ballistic_corridor.md) | Ballistic transit corridors between Venus and Mars |
| [Precursor mission deployment](technical/precursor_mission_deployment.md) | Initial precursor missions and deployment |
| [Missions V2 — Current Plan and Intent](technical/missions_v2_current_plan_and_intent.md) | Current Luna/L1/LEO mission progression, HLT harvesting roles, V2 data reconciliation, and Claude handoff guidance |
| [Generic Settlement Deployment](technical/generic_settlement_deployment.md) | Generic NPC settlement deployment pattern, manifest evolution, planetary adaptation, and missions v1 task carryover |
| [Precursor discoveries & research opportunities](technical/precursor_discoveries_and_research_opportunities.md) | Possible research value of unusual discoveries; technology-tree audit required before any new research paths are considered |
| [ISRU fabrication chain](technical/isru_fabrication_chain.md) | In-situ resource utilization fabrication pipelines |
| [Deposit plausibility rules](technical/deposit_plausibility_rules.md) | Lazy survey spawn, science-grounded deposit principles, stored_volatiles budget (DIRECTION) |
| [Biology — overview](technical/biology/README.md) | Biology subfolder: biosphere simulation, terraforming seeds |
| [Biosphere simulation](technical/biology/biosphere_simulation.md) | Biosphere simulation design |
| [TerraSim — Environmental Simulation, Calibration & Evolution](technical/terrasim.md) | Natural-world simulation, historical calibration, environmental events, terraforming, and future tuning direction |
| [Titan elevation data generation](technical/titan_elevation_data_generation.md) | Historical Titan topography-to-elevation processing, retained source/intermediate products, runtime rendering evidence, and unresolved provenance questions |
| [Celestial Body & Sphere Data Model](technical/celestial_body_and_sphere_data_model.md) | Established CelestialBody/sphere ownership, JSON-driven initialization, material inventories, and mass-accounting semantics |
| [Celestial-Body Sphere Models & Environmental Interactions](technical/sphere_models_and_interactions.md) | Sphere data ownership, cross-sphere processes, different world types, and a code-inspection snapshot of current TerraSim behavior |
| [Geosphere terrain data & initial surface state](technical/geosphere_terrain_and_initial_surface_data.md) | Existing terrain generation, Geosphere persistence, Earth layer-import path, and Surface View data assembly |
| [Geosphere materials & stored volatile reservoirs](technical/geosphere_materials_and_volatile_reservoirs.md) | Layer inventories, JSON initialization, volatile reservoirs, ISRU reads, material transfers, and mass-accounting verification |
| [Hydrosphere water inventories & cross-sphere cycling](technical/hydrosphere_water_inventories_and_cycle.md) | Existing water-body and liquid inventories, initialization paths, atmosphere exchange, terrain coverage, and mass/unit verification |
| [Atmosphere gas inventories & evolution](technical/atmosphere_gas_inventories_and_evolution.md) | Planetary gas records, JSON initialization, pressure/mass calculations, TerraSim greenhouse and loss behavior, transfers, and unit/accounting gaps |
| [Biosphere ecology & cross-sphere interactions](technical/biosphere_ecology_and_cross_sphere_interactions.md) | Biosphere records, StarSim generation/persistence, life-form and biome simulation, atmospheric effects, soil coupling, and callback/tick verification |
| [Terraforming seeds](technical/biology/terraforming_seeds.md) | Terraforming seed design |
| [Portals & AWS](technical/portals_and_aws.md) | Intra-system portals (EM ignition / fusion maintain, environmental variants); Artificial Wormhole Stations; institutional network control |
| [Natural wormholes & EM](technical/natural_wormholes_and_em.md) | Mass threshold, counterbalance, EM ejection/harvest/reset; natural vs AWS pairing |
| [EM numeric design questions](technical/em_numeric_design_questions.md) | Collected numeric OPEN questions (yield curves, stockpile caps, portal ignition cost, AWS draw, Snap yields); no values invented |

*Setup, testing, and full architecture overviews live under `docs/developer/` and `docs/architecture/`. Crafted equipment schemas are documented in [Unit & Manufacturing blueprints](engineering/unit_and_manufacturing_blueprints.md).*

---

## Section status

Front door and section map are in place. Topic pages carry status banners; many details still need verify-against-code. Prefer [Status and gaps](status_and_gaps.md) and the topic pages over archaeology under `wiki_reorganization/`.

Portal and AWS design lives under [Portals & AWS](technical/portals_and_aws.md). Natural wormhole physics and EM harvesting live under [Natural wormholes & EM](technical/natural_wormholes_and_em.md).

## Wiki Standards & Conventions

All files in `docs/wiki/` follow these rules. New pages must comply:

1. **File names:** strict `lower_snake_case` — `file_name.md`. No Title-Case, no kebab-case.
2. **Links use explicit relative paths** with accurate `../` depth matching the source file's subdirectory level (e.g., a file two directories deep under `docs/wiki/` uses `../../` to reach `docs/wiki/`).
3. **All incoming links must resolve against tracked files** (`git ls-files`). Before merging, verify every new relative path exists in `git ls-files docs/wiki/`.
4. **Anchor links:** use lowercase with hyphens (`#section-title`) matching the first `#` heading exactly.
5. **No links out of the wiki.** `docs/wiki/` is the source of truth. Older documentation (`docs/architecture/`, `docs/developer/`, `docs/agent/`, `docs/design/`, `docs/wiki_reorganization/`, etc.) is retired reference and harvest material: read it when useful, extract only relevant and still-valid intent into the wiki, and record the harvest as plain text in the [Migration log](migration_log.md). Do not maintain, synchronize, or edit those older documents unless the owner explicitly asks.
6. **Labels.** The page banner describes the whole page: `VERIFIED AGAINST CODE`, `PARTIALLY IMPLEMENTED`, or `DESIGN INTENT`. A page that contains design the code does not implement cannot be `VERIFIED AGAINST CODE`. Section labels: `ESTABLISHED INTENT` (owner-confirmed; add the date), `DIRECTION` (under discussion, not final), `OPEN` (undecided), `RETIRED / DO NOT USE`. A number with no source is tagged `[PROPOSED / PLACEHOLDER]`; such numbers are design notes only and are never a data source for the runtime UI (see ui/README.md).
7. **Code notes are dated.** A "verified against code" section names the commit it was checked at. Keep it short: design intent first, code facts second.
8. **Wiki vs. code conflicts.** If the wiki is only stale on a detail of current behavior, update it from the code. If the difference could be a design change, ask the owner. If the owner's intent needs a code change, write a thin task (rule 9). Do not change the wiki to match code that is wrong.
9. **Thin tasks.** A task states what to build, links to the one wiki page that holds the design, and lists acceptance criteria. Design text belongs in the wiki, not in the task.
10. **Intent that affects gameplay or UI.** Record it in the wiki as `ESTABLISHED INTENT` before work starts, with a list of its undecided implementation details. Then compare it with the code and open one thin task per gap.
11. **Moving content.** Move content into the wiki before removing or merging any page. Delete duplicates instead of leaving pointer stubs, update every inbound link in the same commit, and add a row to the [Migration log](migration_log.md). Add no new information unless the owner states it; mark the rest `OPEN`. Do not edit files outside `docs/wiki/`.
12. **Checks.** Verify links and anchors case-sensitively against `git ls-files`, on Linux or CI (macOS ignores case).

These standards were standardized during Phase B of the repository hygiene sweep (2026-11-01). See [Status and gaps](status_and_gaps.md) for details.