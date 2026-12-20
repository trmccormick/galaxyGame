> **Wiki section:** Technical · **Status:** living summary — update when the project baseline or major gaps change; do not treat as a full issue tracker

# Status and Gaps

Same-repo orientation for contributors and agents: what this documentation set treats as solid, what is in flux, and where to read more **inside galaxyGame**.

This page is not a complete bug list. Prefer code, specs, and the topic pages linked from the [wiki Home](README.md) over old task narratives.

---

## Development work selection and deployment gates

Development work is organized around the capabilities required by the next observable deployment milestone. The wiki records durable design intent and known dependencies; mission files describe what must be deployed, in what order, and what capabilities each mission requires; draft tasks turn the remaining work into small, independently actionable units.

**Simulation progress is the acceptance test for development work.** A passing unit test, isolated bug fix, refactor, or cleanup is not sufficient justification by itself. Prioritize defects that block the next required deployment step or a capability that step needs. Prefer validation that exercises the real simulation path with persisted game entities and observable state changes. Record unrelated defects for later rather than expanding the active scope.

- **The owner controls selection and dispatch.** Agents must not select another draft, start an adjacent audit, expand scope, or dispatch themselves.
- **The owner may deliberately use otherwise-idle agent capacity.** When the current priority work is not using an agent, the owner may direct Qwen or another agent to complete a small, bounded, independent preparation task—even when that capability is needed in a later deployment milestone. This is productive backlog preparation, not a change to the deployment dependency order.
- **Keep tasks independently actionable.** Split work by distinct deliverable and responsibility so an agent can complete, report, and verify one bounded piece without owning a monolithic workstream. Keep related tasks together in one workstream folder; the folder README records dependencies, sequencing, and safe opportunities for parallel preparation.
- **Mission files are part of planning, not merely final test inputs.** Develop and maintain mission definitions alongside the wiki and task drafts. They make deployment requirements concrete and expose which blueprints, units, facilities, operational data, logistics, and runtime capabilities are needed and when.
- **Harvest review material continuously.** Move useful design intent into canonical wiki pages, turn genuine remaining work into focused template-compliant drafts, update the relevant drafts README, and retire stale or superseded review files after their value has been preserved. Do not create a new task for every observation; record unresolved decisions in the wiki when implementation-time judgment is more appropriate.
- **Draft folders and phase numbers are organizational.** They are not an autonomous queue or a fixed global execution sequence. A task's presence or readiness does not authorize dispatch.
- **Respect hard dependencies and file ownership.** Future work can be prepared early only when it is genuinely independent of active work and does not overlap files, decisions, or runtime paths currently being changed. Never bypass a required prerequisite to reach an integration test.

### Current agreed progression — 2026-12-11

1. **StarSim and JSON preparation:** SPEC-04 has reached its reviewed GO state and its synthesis is recorded; the requested Claude final review remains a separate closeout step. Continue the selected StarSim work without reopening completed scope. Continue the required equipment/blueprint/data preparation without overlapping active edits.
2. **Mission-file development and HLT Prototype preparation:** develop the prototype mission/profile/task definitions alongside the required hardware and operational data. Mission files should express the intended deployment and make missing prerequisites visible; they are not a substitute for actual blueprints, operational data, or runtime capability.
3. **HLT Prototype Rake validation:** run the integrated prototype only after its mission definition, required blueprints, operational data, manifest references, and fit inputs are reconciled. Validate real persisted game entities and observable outcomes. The prototype does not require AI Manager autonomy.
4. **Luna/Sol capability preparation:** continue harvesting and organizing future infrastructure work into focused drafts and mission-driven dependencies. Small independent preparation tasks may be assigned to Qwen during otherwise-idle capacity when the owner directs it; they must not interfere with higher-priority active work.
5. **AI Manager and later expansion:** schedule strategic runtime and later world/industry capabilities when the relevant mission or deployment milestone requires them. Preserve their design and actionable work in the backlog without treating their later need as a reason to leave useful independent preparation undone.

The owner may deliberately redirect agent capacity to an independent future task. Such a scheduling choice does not change the underlying deployment dependencies or authorize an agent to choose follow-on work.
---

## Documentation posture

| Area | Posture |
|------|---------|
| [Unit & Manufacturing blueprints](engineering/unit_and_manufacturing_blueprints.md) | DESIGN INTENT ONLY — canonical entry for crafted equipment JSON schemas, build pipelines, and operational data roles |
| [Material Data and Reference Pricing](engineering/material_data_and_pricing.md) | DESIGN INTENT — canonical material template, provenance, and reference-price conventions; current material records still need content review |
| [HLT Prototype Demonstration](engineering/hlt_prototype_demonstration.md) | DESIGN INTENT — prototype-only scope and data-first preparation; no implementation validation claimed |
| [Small Satellite Platforms](engineering/small_satellite_platforms.md) | DESIGN INTENT — new reusable small Mk1 platform role; specifications and runtime capabilities remain to be reviewed |
| [AI Manager Logic](logistics/ai_manager_logic.md) | CANONICAL FRONT DOOR — single entry for AI priority loops, ACM boundaries, and system behavior; deep specs linked out to `docs/architecture/ai_manager/` (frozen docs) |
| [Wiki Home](README.md) | Live front door (Player / Development / Technical); navigation by category table added 2026-10-28 |
| Topic pages under `docs/wiki/` | Intent and options; many still need verify-against-code |
| `docs/architecture/`, `docs/developer/`, `docs/gameplay/` | Deep reference — quality varies by age |
| `docs/wiki_reorganization/` | Planning / archaeology only — not day-to-day navigation |

**Rule:** Design intent and open options live on wiki topic pages. Ephemeral work lists are not a second design wiki.

---

## What is in better shape (documentation)

- **Markets (docs):** [Markets, EAP, and GCC/USD Peg](markets/markets_eap_and_peg.md) is the canonical authority for market formation, EAP, NPC pricing, and price discovery. [Resource and market logistics](logistics/resource_and_market_logistics.md) and [Market and AI bootstrapping](logistics/market_and_ai_bootstrapping.md) are supporting/legacy implementation notes; reconcile older assumptions against the canonical page.
- **Getting started:** [Getting started](player/getting_started.md) matches the Docker-oriented run path in the project README.
- **Logistics vs finance split:** [Logistics and hauling](logistics/logistics_and_hauling.md) is transport intent; [Financial engine](logistics/financial_engine.md) is currency/peg/friction. Do not mix them.
- **StarSim (docs):** [System blueprints](astronomy/system_blueprints.md) covers StarSim — system generation and loading JSON systems to initialize that part of the game. It is **not** about manufacturing unit/structure blueprints.
- **Scenarios / atmosphere:** [Scenario: Super Mars](astronomy/scenario_super_mars.md) and [Atmospheric harvesting](infrastructure/atmospheric_harvesting.md) are useful design/test-bench material; confirm constants against `config/initializers` when implementing.

---

## Known documentation gaps

| Gap | Notes |
|-----|--------|
| Celestial systems | [Celestial systems](astronomy/celestial_systems.md) is a **template**, not a filled Sol (or other) system page |
| Player roles / factions | [Player roles and alignment](player/player_roles_and_alignment.md) is detailed; treat as intent until matched to current models/UI |
| Earth spot price → EAP → settlement import policy | [Markets, EAP, and GCC/USD Peg](markets/markets_eap_and_peg.md) now records owner intent: estimated Earth spot price is blueprint/catalog reference data; EAP is calculated per destination; import fees are separate settlement/colony policy. Current `Tier1PriceModeler` still falls back from blueprint/material pricing fields to legacy fields, centralized YAML, and rarity inference. Blueprint price schema/basis, route-cost inputs, settlement fee policy/authority, and EAP enforcement require code review. The previously recorded processing/refining adjustment is superseded by the 2026-11-29 owner clarification: no refining multiplier is applied to the shipped-item Earth estimate. |
| Eden system candidate (`AOL-732356`) | Provisional early generated candidate, not a permanent Eden assignment. Eden only needs to provide better terraforming targets than Sol; a different dynamically generated system may be selected if this candidate is unsuitable. Previously observed issues include orbital periods inconsistent with the 0.147-solar-mass star, an M0V label inconsistent with its mass/radius/temperature, implausible densities for Eden IV and asteroids, and template-derived rocky-planet insolation/temperatures. These are candidate-data quality observations, not locked design requirements or a reason to reconstruct this file; adjust or replace the candidate as appropriate. |
| GalaxyGame system data, astronomy lookups, and dashboard API | **Focused integration work; partially implemented.** The game needs stable system identity, optional association with real astronomical systems/stars, usable local positions, optional wider map positions, and separate wormhole links. `SpatialLocation` currently stores X/Y/Z without units or a validity marker, and celestial-body creation can supply zero-coordinate placeholders. SIMBAD/NASA clients exist with fixture-based specs but have not been validated against live providers or integrated into the inspected StarSim/lookup paths. The API should adapt GalaxyGame data for the reused Python/JavaScript dashboard; the JavaScript may also be changed where GalaxyGame needs capabilities the source application lacks. No comprehensive coordinate framework or full astronomy platform is a prerequisite. See [StarSim architecture](design/starsim_and_protection_classes.md), [System Blueprints](astronomy/system_blueprints.md), [Astronomy Shared Services](astronomy/shared_services_integration_boundaries.md), [Player View Architecture](ui/02_player_view_architecture.md), and the project-wide review register at `agent-tasks/projects/galaxyGame/NEEDS_REVIEW.md`. |
| System starting data, StarSim completion, and survey discovery | **Evolving design intent; implementation and data organization require continued review.** Sol is the only fixed, manually authored baseline, but even Sol is incomplete and StarSim may add objects/details there. Every other system starts from incomplete information, whether substantial known real-system data, sparse real-system data, or generated starting conditions. StarSim completion/population does not create an exhaustive inventory. Survey missions help add newly discovered objects and details over time, potentially supporting further spawning/addition. Keep simulated world state, supplied starting information, and discovered knowledge distinct; verify exact mechanics in code before treating them as implemented. Current `data/json-data/star_systems/` holds Sol plus real-system records of varying completeness; `generated_star_systems/` holds generated outputs. This layout is current practice, not a settled taxonomy. Future separation of reference data, incomplete seeds, and generated outputs is an OPEN organizational question; do not migrate directories as part of JSON repair. See [System Blueprints](astronomy/system_blueprints.md). |
| Active-system persistence, JSON export/unload, and reload | **OWNER-CONFIRMED DESIGN INTENT; Admin implementation outstanding.** Keep a system active while it has player presence or an active AWS-network/live-natural-wormhole connection. Once it has neither, export its current state and relevant retained information to JSON, then unload it from the active database/simulation so it is no longer continuously processed. A system can later be reconnected or selected for settlement, reloaded from its archive, and returned to active simulation; loading the system and establishing a live route are separate operations. Stabilization satellites keep a natural route live and therefore preserve access/active status while harvesting continues. This is an intended Admin/dashboard performance capability, not a claim of complete implementation. See [System Blueprints](astronomy/system_blueprints.md), [Natural Wormholes & EM](technical/natural_wormholes_and_em.md), and [Admin Dashboard & AI Manager](ui/03_admin_and_ai_manager.md). |
| System-property refinement and survey calibration | **Remaining work; not a prerequisite for system availability.** Inspect StarSim generation/loading to calculate properties derivable from existing inputs; support player survey observations for properties that require measurements; establish the responsible AI Manager/supporting-service path to calibrate and reconcile evidence and update active system maps/body properties. Preserve original StarSim seed data and raw observation provenance/uncertainty. Early test-generated values may remain provisional while systems are used and explored. See [StarSim and Protection Classes](design/starsim_and_protection_classes.md), [AI Manager](services/ai_manager.md), [TerraSim](technical/terrasim.md), and [Admin Celestial Body View](ui/05_admin_celestial_body_view.md). **Audit:** existing survey missions, observations/models, StarSim load path, AI Manager integration, and update/persistence path; do not assume implementation or ownership. |
| Map / world-generation learning pipeline (existing work and target capability) | **Partial source audit; continue audit, not greenfield build.** Owner-confirmed target: game-generated initial geography for known and procedurally generated worlds; reconstruction from real data; learning from human-designed maps as examples/options rather than authoritative truth; hybrid generation; geological resource and natural-feature identification; and candidate settlement-site discovery (including natural shelters such as Mars lava tubes). AI Manager should evaluate candidates against mission/strategic needs; TerraSim can assess environmental viability. Exact service boundaries and schema remain OPEN. Current main contains: Map Studio selected-source blending through `PlanetaryMapGenerator`; heuristic `ResourcePositioningService`; a separate Earth-specific `EarthMapGenerator` workflow with learning-data persistence; NASA DEM helper methods not shown connected to Map Studio; and an optional Map Studio learning-status JSON read that is not consumed by its generation action. These experiments are not the intended end-state pipeline. Intent and options: [Admin Dashboard and AI Manager — Map Studio](ui/03_admin_and_ai_manager.md). **Still inspect:** retained artifacts/provenance; training outputs and consumers; Arda/Mars experiment inputs/outputs; current Geosphere data contracts; feature/resource evidence and candidate-site evaluation; and output-quality criteria. Preserve and evaluate existing work before deciding what to consolidate or replace. |
| TerraSim gameplay scope, cross-sphere coupling, and timescales | **Owner-confirmed design refinement.** TerraSim is a simplified, physically informed planetary model intended to support meaningful terraforming and planetary management—not a complete planetary simulation or SimEarth recreation. Important matter/energy transfers and feedbacks between spheres must be represented so interventions produce plausible, consequential outcomes. Prioritize atmospheric and surface conditions; model hydrological and biological interactions where they materially affect those conditions and management. The Geosphere is primarily important for its effects on surface conditions, other spheres, and resource availability; detailed geological evolution for its own sake is lower priority. Process rates and delays must reflect relevant timescales, distinguishing intervention execution time, environmental response time, and simulation advance interval. Exact equations, rates, and fidelity remain implementation/calibration decisions. The CelestialBody/sphere records and JSON-driven initial-state model are established implementation, not missing architecture; see [Celestial Body & Sphere Data Model](technical/celestial_body_and_sphere_data_model.md). The remaining evaluation concerns TerraSim process coverage, coupling, and calibration; see [TerraSim](technical/terrasim.md) and [Sphere Models & Interactions](technical/sphere_models_and_interactions.md). |
| AI Manager task execution and settlement bootstrap | **Foundational dependency; immediate prototype priority.** The AI Manager makes strategic choices and directs work, but depends on `TaskExecutionEngineV2` to load/dispatch tasks and on domain services/deployed units to produce persisted, observable outcomes. Its limited current connection to executable capabilities is therefore partly downstream of the incomplete/unverified execution foundation; do not build a parallel Manager executor. The inspected EngineV2 path still has placeholder handlers for construction, resource transfer, manufacturing, and unit-state checks that can log and return success without performing the action. Establish and verify the required Luna/HLT EngineV2/Rake path first; gate Manager strategic/runtime wiring on a working Luna Rake baseline. Funding checks for settlement buy orders and mission payouts also need reconciliation. See [AI Manager](services/ai_manager.md), [Mission Profiles, Tasks, and Execution](ui/07_mission_profiles_tasks_and_execution.md), and the project-wide review register at `agent-tasks/projects/galaxyGame/NEEDS_REVIEW.md` §7–8. |
| Digital Twin what-if projection and planning workflow | **Owner-confirmed direction; implementation is mostly scaffolding/stubs in the inspected path.** Digital Twin should duplicate an existing celestial body's world state for isolated accelerated what-if scenarios; TerraSim calculates environmental outcomes. Admin uses a visual, planetary-view-based laboratory with additional scenario controls. AI Manager uses a structured, programmatic scenario/projection interface, closer to an RSpec test or Rake task, and evaluates machine-readable results rather than operating the Admin UI. Both workflows should use the same underlying scenario/projection capabilities. Admin and AI Manager should eventually receive cost and execution-time estimates for interventions/plans, alongside environmental-response timelines. Current controller behavior includes mock data and placeholder interventions; both DigitalTwinService implementations raise NotImplementedError. No complete TerraSim-backed cloning/projection, scenario comparison, or cost/time estimate pipeline was established by this source check. See [Admin Dashboard and AI Manager — Digital Twin](ui/03_admin_and_ai_manager.md) and [TerraSim](technical/terrasim.md). |
| Legacy surface/orbital economy assumptions | The retired `ECONOMIC_ENGINE_SURFACE_VS_ORBITAL.md` describes surface settlements as "infinite resource generators" and includes unverified fixed water-loss and near-zero mass-driver cost assumptions. These are not current gameplay rules; retain only the broad surface/orbital logistics distinction where supported by current ISRU and transport pages. |
| **Resolved direction (owner, 2026-11-23; clarified 2026-11-30):** non-competitive actor; EAP = Earth spot estimate + current route-specific transport (no duplicate refining factor); demand-driven orders; NPC markets operate before players; completed trades drive local price discovery; infrastructure buildout can lower transport costs. The 80/90 band remains a candidate thin-market mechanism, not a locked rule. See [Markets, EAP, and GCC/USD Peg](markets/markets_eap_and_peg.md), [AI Manager Logic](logistics/ai_manager_logic.md), and [AI Manager Economic Loops](logistics/ai_manager_economic_loops.md). Virtual Ledger has account-balance and transaction-history foundations, but the complete credit/payment policy and gameplay loop remain unverified. |
| Command reference drift | [System commands](technical/system_commands.md) may name services or baselines that have moved — re-check before scripting around them |
| Architecture sprawl | Large trees under `docs/architecture/` and legacy `docs/agent/` are uneven; prefer wiki entry pages first |
| Cryptomining satellite under-performance | First deployed orbital asset produces far lower GCC in the live loop (~100 GCC) than expected. Suspected false-positive low-power mode despite oversized panels + battery. Possible causes: instantaneous solar check instead of buffered (solar + battery SoC), discharge-rate limits, tick-order problems, or initial-state differences between rake tests and live loop. Code / configuration / power-state investigation needed; not a design-intent change. |

## Draft pages added (2026-11-04 owner and Gemini brainstorm; unverified)

These topics now have a draft wiki home. The pages are first drafts from a brainstorm and are not yet verified:

| Topic | Draft page | Status |
|-------|---------------|--------|
| AI Manager economic behavior (debt/austerity, NPC bands, Virtual Ledger, stockpile targets) | [AI Manager Economic Loops](logistics/ai_manager_economic_loops.md) | DIRECTION — some ESTABLISHED anchors |
| Surface / near-surface habitats (thought exercise on dome pressurization and power) | [Surface Habitat Options](infrastructure/surface_habitat_options.md) | DESIGN INTENT (thought exercise) |
| Power generation and distribution across phases | [Power Options](infrastructure/power_options.md) | DIRECTION |
| Settlement evolution stages, first foothold requirements, expansion gates | [Settlement Progression & Footholds](player/settlement_progression_and_footholds.md) | DIRECTION (draft) |
| Eden disconnect: snap physics, residual EM field, reconnection sequence, emergent post-isolation states | [Eden Disconnect & Emergent History](player/eden_disconnect_and_emergent_history.md) | DIRECTION — snap physics and reconnection sequence (tug and EM harvesters cross, sats stabilize, tug moves the WS, cycler brings the upgrade, harvesters dock at the AWS) confirmed by the owner 2026-11-05; Eden's state and emergent archetypes OPEN |
| Portal rules (mass limits, EM consumption, pairing) + AWS inter-system networking | [Portals & AWS](technical/portals_and_aws.md) | DIRECTION — EM ignition / fusion maintain; environmental variants; institutional network; Level 4b still OPEN |
| Natural wormhole physics, mass limits, EM harvest/reset | [Natural wormholes & EM](technical/natural_wormholes_and_em.md) | DIRECTION / OPEN |
| Venus skimmer processing + mixed volatiles inventory model | [Skimmers & mixed volatiles](logistics/skimmer_and_mixed_volatiles.md) | DIRECTION |
| Atmosphere modification / terraforming pathways (pressure-first protection, refined mass-driver, softer options) | [Terraforming options](infrastructure/terraforming_options.md) | DIRECTION / OPEN (unreviewed Gemini draft) |
| Deposit plausibility (lazy survey spawn, science-grounded rules, stored_volatiles budget) | [Deposit Plausibility Rules](technical/deposit_plausibility_rules.md) | DIRECTION |

## Gaps with a draft home (2026-11-04; not yet resolved)

These were listed as open or missing. The draft pages above now cover them, pending verification:

| Gap | Draft page |
|-----|-----------|
| AI Manager market behavior, debt-driven austerity, inter-NPC clearing, NPC buy/sell bands | [AI Manager Economic Loops](logistics/ai_manager_economic_loops.md) — consolidates intent from brainstorm; adds missing austerity/80-90 band/ledger rules |
| Surface habitat design options (thought exercise only, not a planned structure type) | [Surface Habitat Options](infrastructure/surface_habitat_options.md) |
| Power generation and distribution strategies across phases (surface, orbital, deep-space) | [Power Options](infrastructure/power_options.md) — power infrastructure evolution |
| Settlement tier progression, early foothold requirements, expansion gates between tiers | [Settlement Progression & Footholds](player/settlement_progression_and_footholds.md) — tiered evolution from early foothold |
| Post-snap behavior of disconnected systems, emergence rules, reconnection mechanics | [Eden Disconnect & Emergent History](player/eden_disconnect_and_emergent_history.md) — snap event + emergent states + recovery protocols |
| Atmosphere modification / pressure-first protection / Venus→Mars mass-driver pathways | [Terraforming options](infrastructure/terraforming_options.md) |
| Portal technology and AWS networking | [Portals & AWS](technical/portals_and_aws.md) — intra-system low-mass + pairing as live design; inter-system details still open |
| What a new player meets at entry (active starts, AWS timing, dashboard) | [First Hour and Entry State](player/first_hour_and_entry_state.md) |

| Gap resolved | New canonical page |
|-------------|-------------------|
| Unit / manufacturing blueprints | [Unit & Manufacturing blueprints](engineering/unit_and_manufacturing_blueprints.md) — DESIGN INTENT ONLY, covers crafted equipment JSON schemas and build pipelines |
| AI Manager intent / priority logic | [AI Manager Logic](logistics/ai_manager_logic.md) — canonical front door (ACM boundaries, 3-tier priority loops, safety policies) |
| Market pricing & bootstrapping pair | [Resource and Market Logistics](logistics/resource_and_market_logistics.md) + [Market and AI Bootstrapping](logistics/market_and_ai_bootstrapping.md) — designated canonical wiki pair with cross-banners; EAP + peg/unpeg design intent added 2026-10-28 |
| Infrastructure TOC coherence | [Infrastructure/README.md](infrastructure/README.md) — restructured as master table of contents, pre_player_era content consolidated into [Station Construction Options](engineering/station_construction_options.md) |
| System commands verification posture | [System Commands](technical/system_commands.md) — banner updated to VERIFY AGAINST CODE with app/services/ runtime pointers |

---

## Game / implementation flux (high level)

Exact failure counts and branch tips change often. For this wiki:

- Prefer **running the app and specs in this repo** over memorized phase numbers in old markdown.
- Project README and `docs/README.md` may still contain historical phase language; when they disagree with current behavior, **code and current specs win**.
- Design is allowed to move: update the relevant **wiki topic** (intent + options table) rather than scattering new truth into one-off notes.

---

## Same-repo places to dig deeper

| Topic | Start here |
|-------|------------|
| Run / setup | [Getting started](player/getting_started.md), `docs/developer/setup.md` (frozen doc), root `README.md` |
| Docs map | `docs/README.md` (frozen doc) |
| Architecture overview | `docs/architecture/overview.md` (frozen doc, and subfolders as needed) — system-wide architecture intent; deep specs live in architecture subdirectories |
| Markets / economy | Wiki market pages above; [financial engine specs](logistics/financial_engine.md#architecture-cross-references); [AI Manager economic alignment](logistics/market_and_ai_bootstrapping.md#architecture-cross-references) |
| AI Manager | [AI Manager logic](logistics/ai_manager_logic.md); deep specs at `docs/architecture/ai_manager/` (frozen docs) |
| Testing habits | `docs/testing/`, practical testing notes under `docs/` |

---

## How to update this page

When you close a major gap or lock an option on a topic page, add a short dated line under a “Recent doc updates” list below (or adjust the tables). Keep this page short.

### Recent doc updates

- **2026-12-04** — Reconciled the Sol exodus foundation and later adaptive buildout strategy across AI Manager, propulsion, Luna logistics, Venus/Mars options, atmospheric harvesting, and task-draft READMEs. HLT Prototype is distinct from HLT Mk1; Mk1 supports Luna precursors; Mk2 launch timing remains OPEN (not gated on L1 Depot construction). Full-scale lunar methane requires both Mk2 (Venus atmospheric mixture including CO₂) and PSR-derived H₂ for the Sabatier reaction. Depot fuel supply during construction can use hydrolox-assisted logistics: Luna-based transports planned on hydrolox while available, an availability choice that reduces early methane demand during depot build-out (with mass drivers). Methane refuel service at depots depends on the methane production chain being online; a hydrolox-assisted construction path does not require Mk2. Mk3 Titan is a later Earth-led multi-harvester program. Clarified depot/export cost intent, cyclers as temporary-capable transport (not permanent stations), tug size limits, Atlas as the still-designed Moon Mover, and reusable AI Manager strategy scoring for generated systems. See [Migration Log](migration_log.md) and the project-wide review register at `agent-tasks/projects/galaxyGame/NEEDS_REVIEW.md`.
- **2026-12-01** — Thin-market NPC price seed clarified as global (not Luna-only): no local history → seed from best import-equivalent reference; local prints dominate when history exists; 80/90 remains DIRECTION/OPEN on exact %. Cross-link added to markets EAP page for reference-path selection.
- **2026-11-30** — Consolidated duplicate settlement-bootstrap/funding prose into the existing AI Manager Virtual Ledger, operating-mode, and pre-player sections; aligned EAP emergency wording and clarified that 80/90 figures remain candidate-only. Reduced duplicated local-valuation, market-formation, and transport explanations in the AI Manager page, leaving the Markets page as the canonical methodology; removed a repeated pre-player market-formation subsection from the Markets page while retaining location-specific and cycler-trade details. Added code-backed funding and task-execution gaps to the project-wide review register at `agent-tasks/projects/galaxyGame/NEEDS_REVIEW.md`. No implementation work was undertaken.
- **2026-11-29** — Mars moon outposts: Luna settlement pattern as Phobos/Deimos test baseline (not mandatory live strategy); AI Manager scoring alternatives recorded on station construction options.
- **2026-11-28** — HLT exploratory Mk path (Mk1 Luna ops; Mk2 Venus / Mk3 Titan later); depot-first refueling proposal; Atlas whole-moon relocation vs smaller Asteroid Relocation Tug; lunar-built orbital bulk transport and LH2/LOX export proposal; propulsion wording aligned with Earth-import early CH4/N2 test profile.
- **2026-11-26** — Worldhouse engineering page: sealed tubes/valleys; occupancy independent of full-tube pressurization.
- **2026-11-27** — Historical interim note: initial Luna test profile used Earth-import CH₄/N₂ and local LOX, with Venus/Titan harvesting deferred. Its tentative “Venus HLT Mk1” wording and open mark assignment were superseded by the 2026-12-04 owner clarification: HLT Mk1 is for Luna precursor logistics, HLT Mk2 is Venus harvesting, and HLT Mk3 is Titan harvesting.
- **2026-11-23** — Confirmed AI Manager's non-competitive market role, EAP reference, and demand-driven participation; 80/90 thin-market figures remain a candidate mechanism rather than locked policy. Virtual Ledger clarified as inter-NPC credit.
- **2026-11-21** — Continued frozen gameplay-source review: retained logistics-provider and player hauling-contract concepts as DIRECTION; rejected unbounded surface-resource, fixed ECLSS-loss, and legacy market-maker assumptions; confirmed the current Luna ISRU wiki already reconciles much of the older Luna lifecycle material. See [Logistics and Hauling](logistics/logistics_and_hauling.md) and [Migration Log](migration_log.md).
- **2026-11-21** — Harvested high-level gameplay principles from legacy design references; clarified the candidate first local player loop; documented repeatable universe snapshots for AI validation; updated the owner-confirmed Sol bootstrap sequence (Luna → L1 Depot → near-LEO Depot → main station/shipyards). See [Gameplay Principles](design/gameplay_principles.md) and the [Migration Log](migration_log.md).
- **2026-11-21 / 2026-11-22** — Sphere / TerraSim harvest: geosphere, hydrosphere, biosphere, and atmosphere inventory pages plus cross-sphere interaction notes under technical/. Map Studio target capabilities and Digital Twin vs TerraSim / Admin vs AI Manager workflow clarifications under UI. Skimmer extraction → craft cargo → mixed-volatiles producer path audits (code-alignment notes, not new design locks). AWS-as-optional player operating base and communications-latency market notes recorded as DIRECTION.
- **2026-11-19** — Added [Deposit Plausibility Rules](technical/deposit_plausibility_rules.md) (lazy survey spawn, science-grounded principles, `stored_volatiles` budget). Sulfur binder option recorded on [ISRU Fabrication Chain](technical/isru_fabrication_chain.md); AI Manager stockpile priority for non-local critical items clarified on [AI Manager Economic Loops](logistics/ai_manager_economic_loops.md).
- **2026-11-20** — Expanded StarSim system-data intent after reviewing generated-JSON defects: Sol is the only fixed authored baseline but remains incomplete; all other systems start from incomplete information; StarSim completion and ongoing survey-driven discovery/addition are distinct from an exhaustive inventory. Recorded the current `star_systems/` / `generated_star_systems/` roles as provisional, with future data-directory organization left OPEN.
- **2026-11-18** — Recorded cryptomining satellite live-loop under-performance (power/battery state) as a known configuration issue needing review.
- **2026-11-07** — Committed harvest `d7ce08fb`: portals/AWS energy model and variants; new [Natural wormholes & EM](technical/natural_wormholes_and_em.md); new [Skimmers & mixed volatiles](logistics/skimmer_and_mixed_volatiles.md); source-at-the-time acceptance of the 80/90 EAP NPC band (later superseded by the 2026-11-23 owner clarification that these figures are candidate-only); LEO vs L1 depot roles on resource/market logistics.
- **2026-10-29** — Promoted settlement infrastructure intent (unsourced tier and growth-stage details moved to its OPEN block; see Migration log) into `infrastructure/settlement_infrastructure.md`; linked from wiki Home and Infrastructure TOC. Active task tracking and sprint status reside in the external `agent-tasks` repository; `docs/wiki/` is reserved for enduring design intent and architecture specs.
- **2026-10-28** — Categorical directory reorganization (`astronomy/`, `logistics/`, `player/`, `infrastructure/`, `engineering/`, `technical/`); all Home-page link repairs; new "Navigation by Category" IA table on the Home page; `planetary_protection_environmental_governance.md` design-only spec added to infrastructure.
- **2026-10-29** — Aligned Financial Engine (logistics/financial_engine.md) with canonical market pair: added explicit GCC/USD peg, EAP ceiling terminology and `resource_and_market_logistics.md` + `market_and_ai_bootstrapping.md` as canonical authority pointers; updated wiki/README.md link.
- **2026-10-28** — P0/P1 wiki consolidation pass: created [Unit & Manufacturing Blueprints](engineering/unit_and_manufacturing_blueprints.md) as canonical entry (separate from StarSim); updated [AI Manager Logic](logistics/ai_manager_logic.md) as single front door for AI priorities/ACM boundaries; designated [resource_and_market_logistics.md](logistics/resource_and_market_logistics.md) + [market_and_ai_bootstrapping.md](logistics/market_and_ai_bootstrapping.md) as canonical market pair with cross-banners; restructured [Infrastructure TOC](infrastructure/README.md); added System Commands VERIFY AGAINST CODE banner and archival supersede note to wiki_reorganization/README.md.
- **2026-10-28**: Synchronized market pair with EAP, USD/GCC calibration peg, post-unpeg interface roles, and target design intent status.

### Phase C code alignment & cross-linkage (2026-11-01)

- **Item C.1 — Code Alignment Banners**: Standardized 3-line blockquote banners (`DESIGN INTENT` / `PARTIALLY IMPLEMENTED` / `VERIFIED AGAINST CODE`) across all 7 target wiki specs plus player roles page — committed, pushed (`origin/main`) ✅
  - `technical/system_commands.md`: PARTIALLY IMPLEMENTED (3 of 4 claimed services don't exist)
  - `markets/markets_eap_and_peg.md`: PARTIALLY IMPLEMENTED (marketplace/NPC pricing verified; unpeg mechanics design intent)
  - `logistics/financial_engine.md`: PARTIALLY IMPLEMENTED (ledger structure exists; settle_with_usd stubbed) — **glitch fixed: stray table-row `|` removed from canonical authority block** ✅
  - `logistics/ai_manager_logic.md`: PARTIALLY IMPLEMENTED (task_execution_engine.rb verified; coordinators pending)
  - `infrastructure/atmospheric_harvesting.md`: DESIGN INTENT (constants defined, no AtmosphereProcessor service)
  - `infrastructure/settlement_infrastructure.md`: VERIFIED AGAINST CODE (settlement/* models match codebase) ✅
  - `engineering/unit_and_manufacturing_blueprints.md`: VERIFIED AGAINST CODE (blueprints, base_unit, fabricator match) ✅
- **Item C.2 — Code Verification Audit**: Verified each page's design claims against live code; reported missing services and stubbed implementations ✅
- **Item C.3 — Celestial Systems Template**: Fleshed out `astronomy/celestial_systems.md` with code-grounded generation specs (StarSim::ProceduralGenerator seed fields, spectral type weights, wormhole compliance rules), 5 architecture cross-links, and Generation Paths Reference table — committed, pushed (`origin/main`) ✅
- **Item C.4 — Architecture Cross-Linkage**: Added Architecture Cross-References sections to 4 pages; fixed absolute paths → relative links in 2 files; all 16 new relative links verified against `git ls-files` with zero broken refs — committed, pushed (`origin/main`) ✅
- **Item C.5 — Player Roles & Alignment Refresh**: Added DESIGN INTENT banner to `player_roles_and_alignment.md`; documented that FactionStandingEngine, AccountabilityService, and PlayerDashboardController do not exist; Player model confirmed minimal (name, active_location, basic associations) — committed, pushed (`origin/main`) ✅
- **Cross-link maintenance**: Updated `status_and_gaps.md` architecture/developer directory references to clickable wiki links (was bare text); fixed `financial_engine.md` markdown glitch (stray table-row `|` in prose block) ✅

### Phase B hygiene sweep (2026-11-01)

- **Global naming standardization** — All wiki files across `logistics/`, `engineering/`, `player/`, `technical/`, `infrastructure/` renamed to strict `lower_snake_case`. Legacy Title-Case / kebab-case filenames removed.
  - Items B.1 (Logistics & Engineering): committed, pushed (`origin/main`) ✅
  - Item B.2 (Player, Technical, Infrastructure): committed, pushed (`origin/main`) ✅
- **Global link integrity verification** — All 194 internal wiki relative links and all 30 cross-wiki links verified against tracked files; zero broken paths found. ✅

### Documentation updates (2026-11-02)

- **Player independence** — Added "Staying Put Is Valid Play" section to [`player/getting_started.md`](player/getting_started.md): documents that remaining at one location is a valid long-term play style; expansion is optional. Originally classified as POSSIBLE DESIGN; promoted to ESTABLISHED INTENT in the same session (2026-11-02).
- **NPC footholds for player businesses** — Added section to [`infrastructure/settlement_infrastructure.md`](infrastructure/settlement_infrastructure.md): players may establish and operate businesses at NPC footholds without building private settlements. Originally classified as POSSIBLE DESIGN; promoted to ESTABLISHED INTENT in the same session (2026-11-02).
- **Player economic roles** — Added section to [`logistics/resource_and_market_logistics.md`](logistics/resource_and_market_logistics.md): harvesting, manufacturing, trading, and logistics as distinct player business types that can support other settlements. Originally classified as POSSIBLE DESIGN; promoted to ESTABLISHED INTENT in the same session (2026-11-02).
- **Autonomous cargo ships** — Added section to [`logistics/logistics_and_hauling.md`](logistics/logistics_and_hauling.md): distinguishes autonomous navigation (baseline) from configurable commercial activity (optional layer). Originally classified as POSSIBLE DESIGN; promoted to ESTABLISHED INTENT in the same session (2026-11-02).
- **Interstellar communications (NEW PAGE)** — Created [`engineering/interstellar_communications.md`](engineering/interstellar_communications.md): establishes light-speed electromagnetic communication with distance-dependent delays; store-and-forward relay network via stations and ships; dedicated data couriers for high-bandwidth transfers. Wormholes provide physical transit only, not instant messaging. **Resolved:** the historical discrepancy with `WORMHOLE_NETWORK_INTENT.md` (which contained an entry never reflecting owner intent) is documented in the wiki page itself; the external file was not modified (frozen documentation). Classified as ESTABLISHED INTENT (2026-11-02).
- **AI Manager expansion scouting** — Added GAP 6 and section to [`services/ai_manager.md`](services/ai_manager.md): AI Manager should scout and evaluate unconnected systems before committing permanent network connections. Originally classified as POSSIBLE DESIGN; promoted to ESTABLISHED INTENT in the same session (2026-11-02).
- **Wiki README navigation** — Added interstellar communications entry to Engineering section of wiki Home page with conflict flag.
## EM resource economy and AI Manager valuation — owner-confirmed direction; design gaps remain (2026-11-25)

The wiki now records the intended EM supply relationship across [Natural Wormholes & EM](technical/natural_wormholes_and_em.md), [Portals & AWS](technical/portals_and_aws.md), [Markets, EAP, and GCC/USD Peg](markets/markets_eap_and_peg.md), and [AI Manager Economic Loops](logistics/ai_manager_economic_loops.md).

**Established direction:** natural wormholes generate EM; former natural-wormhole systems can retain finite harvestable EM fields; harvesting depletes those fields; both players and AI Manager can harvest; AWS stations and portals consume EM; the WTC coordinates AWS supply; and the AI Manager can use market procurement/imports when local supply and stockpiles are insufficient. EM has no Earth reference price and no EAP.

**Pricing paths to investigate:** (1) defensible real-world comparisons/analogues, or (2) a simplified cost estimate from measurable operating inputs until sufficient transaction history exists. The AI Manager should then be able to use market-history averages at an appropriate system or settlement location. Player listing prices remain player-determined; AI Manager reference pricing is not a player price control.

**Review gaps:** determine whether useful real-world analogues exist; design a simplified cost estimate if not; establish the transition criteria and history window for market averages; determine system-versus-settlement aggregation and thin-market fallbacks; inspect existing NPC pricing/procurement behavior; and resolve EM field quantities, depletion, ejection, station/portal consumption, stockpile targets, WTC replenishment, storage/listing fees, and local/import procurement behavior.

This is design documentation only. The complete EM field/resource simulation and EM-specific valuation behavior have not been implemented. No numerical values or formulas were introduced.

## 2026-11-30 — Market bootstrap and dynamic transport review

The canonical market specification and AI Manager economic-loop pages now state that NPC markets must function before players arrive, using known Earth/catalog prices, BOM/material estimates, local production capability, inventories, operating demand, and NPC trade. Completed NPC and player transactions progressively inform local prices; the 80/90 EAP figures remain candidate thin-history options only, not an adopted bootstrap policy.

Transport is explicitly dynamic: operational depots, refueling, local propellant, shipyards, transports, and cycler/freight capacity should reduce effective costs on supported routes. The legacy 1320 USD/kg constant is a bootstrap reference, not a universal permanent rate.

**Implementation gaps:** `TransportCostService` has route/category pricing scaffolding, but its inspected in-situ refueling check is a stub and full live-infrastructure integration into EAP is unverified. Market models, NPC price calculation, trade execution, and price history exist, but autonomous NPC-to-NPC trading, complete buy-side matching, and end-to-end AI Manager market/procurement integration remain incomplete or unverified. See [Markets, EAP, and GCC/USD Peg](markets/markets_eap_and_peg.md), [AI Manager Economic Loops](logistics/ai_manager_economic_loops.md), and the project-wide review register at `agent-tasks/projects/galaxyGame/NEEDS_REVIEW.md`.

**Settlement economy intent (2026-11-30):** The initial settlement must bootstrap and operate without players, using authorized Virtual Ledger funding for bootstrap imports only. Ongoing buy orders and player missions/contracts require available GCC to honor payouts; the settlement needs economic inflows to fund imports and player purchases. Local production, reserves, NPC suppliers, and imports protect against unreasonable player pricing, while emergency purchases remain possible when critical needs cannot wait. Debt and financial condition shape discretionary expansion and services, not essential survival or maintenance. These are connected design constraints; reserve levels, debt thresholds, funding details, and pricing/procurement formulas remain open options. See [Markets, EAP, and GCC/USD Peg](markets/markets_eap_and_peg.md), [AI Manager Economic Loops](logistics/ai_manager_economic_loops.md), and the project-wide review register at `agent-tasks/projects/galaxyGame/NEEDS_REVIEW.md`.


## 2026-12-08 — missions_v2 mission plans and Claude handoff

Added [Missions V2 — Current Plan and Intent](technical/missions_v2_current_plan_and_intent.md) as the shared handoff for the current mission snapshot. It distinguishes the HLT Prototype from operational Mk1, records the split Luna Precursor Landing 1 / Landing 2 / First Human Mission progression, separates hydrolox material-export logistics from methane harvesting propulsion, documents L1 Depot → near-LEO Depot → L1 shipyard ordering, and clarifies Zenith's orbital construction role versus Luna transport/mass-driver delivery.

The page also records snapshot-level data conflicts: the older combined Luna plan schedules PSR mining before crew arrival; the Landing 1 manifest reference does not match the filename and the plan/profile include habitat deployment absent from the manifest; the methane and Venus Mk2 plans contain a circular dependency; the Venus routine's cycle duration conflicts with its transit phase; the HLT Mk3 plans reference missing phase files; the L1 tug uses a different draft structure; and depot profiles/plans are not yet present. The latest Luna Rake is documented as a test harness that currently performs manual mission orchestration and invokes a private task executor, not as the desired EngineV2 contract.

A companion guide set was added to the local missions_v2 snapshot for direct mission-by-mission context. No mission JSON, blueprints, operational data, Rake implementation, application code, or runtime behavior changed.

## 2026-12-04 — Luna mission and fuel progression

The current owner-confirmed direction is recorded in [Lunar ISRU and Remote Gas Operations](technical/lunar_isru_and_remote_gas_operations.md) and linked logistics/precursor pages:

- Robotic precursors prepare Luna for human habitation; PSR ice mining begins with the first human mission.
- Early N₂ and CH₄ are imported from Earth. PSR water processing/electrolysis is the planned H₂/O₂ source for later hydrolox production.
- Hydrolox and mass-driver infrastructure support Luna-built material transport toward L1; the exact vehicle/mass-driver split and production capacities remain open.
- HLT Mk2 later harvests Venus CO₂ and some supplemental N₂ for lunar methane production. HLT Mk3 later harvests Titan hydrocarbons and N₂.
- Robotic lava-tube work and other industrial/settlement work continue concurrently where dependencies permit.
- Orbital milestone order: L1 Depot, an identical near-LEO Depot, then L1 shipyards.

**Current reconciliation gap:** the supplied 2026-12-08 missions_v2 snapshot still contains stale combined Luna sequencing, a methane/Venus circular dependency, missing HLT Mk3 phase references, and draft L1 tug structure. The latest Luna Rake also manually orchestrates loading and execution rather than demonstrating the intended public EngineV2 workflow. The current mission intent and source-backed reconciliation list are now maintained in [Missions V2 — Current Plan and Intent](technical/missions_v2_current_plan_and_intent.md). Mission JSON and runtime code were not changed as part of this wiki update.
