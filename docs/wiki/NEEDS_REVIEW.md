# Needs Review

> **Wiki section:** Technical · **Status:** focused open questions, not an implementation task list  
> **Last reviewed:** 2026-12-07

This page tracks concrete unresolved questions and verified implementation gaps that affect GalaxyGame gameplay, simulation behavior, system data, APIs, and player-facing systems. It is a review register, not an implementation task list or a request to build comprehensive infrastructure without a gameplay need. Do not duplicate or redirect work already being handled separately in the external `agent-tasks` repository.

## 1. GalaxyGame API and dashboard integration

**Question:** What data does the existing Python/JavaScript dashboard need, and how should the GalaxyGame API provide it?

The dashboard is a separate application written by the owner's friend. It connects to EVE Online's API; GalaxyGame is reusing selected JavaScript and interaction patterns, not porting EVE Online or adopting its game model.

- Inventory the actual data consumed by the reusable JavaScript (map nodes, identifiers, positions, links, labels, selected-object details, and route information).
- Define GalaxyGame API responses that adapt the game's existing models and relationships to those needs.
- Change the JavaScript where its current assumptions or features do not support GalaxyGame's views and navigation.
- Keep game rules and authoritative state in GalaxyGame. The API is the translation boundary; it must not force the database or game model to imitate the source dashboard.
- Keep Galaxy View (physical neighborhood), System View (local system layout), and Wormhole Network (connectivity) distinct.

**Scope guardrail:** Reuse working JavaScript where it helps. Do not preserve EVE-specific assumptions merely for compatibility, and do not build a generalized mapping framework before a concrete view needs it.

### Player route finding and alternative paths

**Established intent:** The player should be able to request a route from their current/starting system to a selected destination. GalaxyGame's navigation service searches the wormhole network and can return multiple alternative paths; the player is not restricted to the single shortest path. The original BFS implementation is the foundation to tune and extend.

**Review needed:**
- Reconcile `WormholeNavigator` with the current `Wormhole` model. The inspected navigator queries `origin_system_id`, `destination_system_id`, and `status`; the model instead uses `solar_system_a_id`, `solar_system_b_id`, and the `stability` enum.
- Implement network traversal as bidirectional. The current model's `one_way` enum and traversal handling conflict with the owner's confirmed design that wormholes are not one-way; do not carry that legacy behavior into the API or player UI.
- Decide which connection states should appear on the network map and which should qualify as currently viable for a specific route. Keep network visibility distinct from traversal eligibility.
- Determine how route alternatives should be found, ranked, and presented. Shortest path is useful, but the player should be able to compare other viable paths; the number of alternatives and comparison criteria are not yet fixed.
- Inspect the actual `fleet_map.js` / `chain.js` inputs and interactions before finalizing the API contract. The API adapts GalaxyGame's authoritative data; the JavaScript may be changed as needed.

The network map is a connectivity graph, not an astronomical map. Physical distance, plotted map position, constellation, and galaxy membership do not define wormhole adjacency. Do not prescribe a more elaborate routing algorithm or fixed ranking policy before the real use cases and current code are reviewed.

## 2. Generated systems and real astronomical identities

**Question:** How should a generated GalaxyGame system be associated with a real astronomical system or star when a useful match exists?

The intended options remain:
- Use a real-system seed and complete it with generated content.
- Generate a system around a real star when its identity and position are known but its planetary system is not.
- Keep a fully generated system with no real-world counterpart when no defensible match is available or no match is wanted.

Preserve the distinction between a real star's identity/known data and generated planets or other generated content. A catalog no-match is not proof that no real object or planet exists. Do not force a match just to give every generated system a real identity.

**Review needed:** Check the existing identifiers, JSON seed conventions, and current SIMBAD / NASA Exoplanet Archive clients to determine the smallest reliable association and lookup behavior. Matching thresholds and richer provenance can remain simple or deferred until actual use requires more.

## 3. Minimum spatial data needed by the game and maps

**Observed code issue:** `SpatialLocation` stores X/Y/Z without storing units or a frame, and celestial-body initialization can create a zero-coordinate placeholder. Consumers therefore need a reliable way to interpret a position and avoid treating an uninitialized placeholder as a calculated location.

**Review needed:**
- Establish the minimum context needed to interpret each position (for example, local system coordinates versus a system's wider map position) and its units.
- Distinguish an unavailable/uninitialized position from a valid position at the origin.
- Confirm the intended `spatial_context` and `locationable` association semantics before changing or extending their use.
- Use the existing orbital data and calculation code where it is adequate; identify only the specific local-position behavior needed by System View and gameplay.

A complete coordinate transformation framework, detailed uncertainty model, and universal ephemeris service are not prerequisites unless a defined game mechanic needs them.

## 4. Astronomy provider validation and use

**Observed code:** `Astronomy::BaseTapClient`, `Astronomy::Result`, `Astronomy::SimbadClient`, and `Astronomy::NasaExoplanetArchiveClient` exist with isolated RSpec specifications. Those specs use fixtures and injected/doubled transport; they do not establish live provider compatibility. The inspected StarSim and lookup paths do not yet consume the clients.

**Review needed:**
- Verify the current query fields and response parsing against each provider.
- Correct the known SIMBAD query/parser identifier-field mismatch if confirmed.
- Keep provider errors, malformed responses, and successful no-match results distinct.
- Integrate targeted lookups only where they help real-system association, seed completion, or map display.

Live provider access should enrich the game, not prevent generation, loading, or play when a service is unavailable. Bulk ingestion, elaborate normalization, long-term cache policy, and detailed provenance storage are not immediate prerequisites.

## 5. Player navigation presentation and mission-planning integration

**Question:** How should the coordinated Space navigation views present the same craft and destination state at different spatial scales, and how should player selections reach the existing mission/AI Manager design?

**Established intent:** Galaxy View is physical astronomical geography; Wormhole Network is the independent inter-system connectivity graph; System View is a top-down star-system navigation map; and Planetary System View is a focused, top-down parent-centered orbital view. The same craft, reported position, destination, and itinerary should remain identifiable when the player changes scale. These are remote navigation/command views, not cockpit controls.

**Review needed:**
- Inspect the original EVE Dashboard Fleet View JavaScript against the current GalaxyGame adaptation and identify where the current implementation has drifted. Reuse useful source behavior (map scope, marker hierarchy, selective labels, pan/zoom, selection, and route presentation); add GalaxyGame-specific JavaScript where the source does not cover the required view. Do not treat EVE Dashboard as EVE Online or import its API/domain rules.
- Determine a practical visible-neighborhood/range and label-density policy for Galaxy View. The map should remain readable and focused; zoom/scope should reveal more context without displaying every label and detail at once.
- Reconcile the latest direction to visually distinguish wormhole-connected systems in Galaxy View with the existing stellar spectral-class node-fill rule. Decide whether connectivity uses a separate ring, halo, outline, marker, or another treatment; do not silently overload the same color channel.
- Define the useful top-down System View and focused Planetary System View presentation. Keep parent-centered moon orbits, permit schematic display scaling for legibility, and avoid crowding the view with every system object. Identify which orbital/craft/location data already exists and what is missing.
- Define how selected craft, current reported position, destination, active leg, and planned stops remain synchronized across Galaxy, Wormhole, System, and Planetary System views without conflating physical coordinates and network-layout coordinates.
- Define destination drill-down from system to planet/moon to a specific settlement, station, depot, or facility. A body with multiple destinations must allow the player to choose the intended one.
- Clarify how direct destination/route instructions and full mission planning relate in the UI. The intended mission foundation is `missions_v2`, but its pieces are not yet connected; inspect the current implementation before defining a UI/API contract. Do not create a parallel mission engine or assume the existing JSON/task schema is final.
- Preserve the remote-command lifecycle: player operating location, selected map location, craft location, command delivery/receipt/acceptance, execution, and acknowledgment are distinct. Existing authorized craft/AI Manager work may continue during communication gaps; new remote orders are not instantaneous.

- Decide the player-facing mission-authoring experience independently of the internal `missions_v2` representation. The JSON currently serves as an example of structure/intent; players should not be assumed to author raw JSON. Evaluate whether mission instances are persisted in database JSONB or another representation; no persistence choice is made here.
- Decide how reusable task definitions are stored and versioned. Keeping tasks as JSON remains an option, but is not yet a locked requirement. Keep player mission intent, persisted mission instance data, task definitions, and AI Manager execution responsibilities distinct.
- Define the minimum player inputs for a useful mission (asset, destination/itinerary, objectives, constraints, completion conditions) and which details the AI Manager should determine. Avoid exposing internal task composition unless a deliberate advanced workflow requires it.
These are design and integration questions, not a request to settle exact layouts, coordinate algorithms, color palette, API schemas, mission JSON fields, or route-selection rules in advance.

## 6. Autonomous NPC markets, price discovery, and dynamic transport

**Established direction:** GalaxyGame markets must function before player participation. NPC settlements and corporations create supply and demand from known inventories, consumption, construction/maintenance needs, production capability, and transport availability. Earth spot estimates, BOM/material costs, local production estimates, and current delivered transport costs provide initial pricing information. Completed NPC and player trades progressively inform local prices. The 80% NPC buy / 90% NPC surplus-sell EAP figures are candidate thin-history mechanisms, not locked policy.

**Established direction:** transport costs are not fixed. As the AI Manager builds and operates logistics infrastructure—launch staging, LEO/L1 depots, refueling, local propellant supply, orbital shipyards, transports, and cycler/freight routes—effective costs should generally decline on routes that gain usable capacity. Infrastructure must be operational, supplied, connected, and available; its capital, maintenance, fuel, and operating costs remain part of the economy. The legacy 1320 USD/kg constant is a bootstrap reference, not a universal permanent rate.

**Review needed:**
- Connect route-cost calculation to actual operational infrastructure, provider rates, route availability, and capacity. The inspected `Logistics::TransportCostService` has category rates, route modifiers, and a physics fallback, but `in_situ_refueling_available?` is a placeholder that always returns false.
- Verify that EAP and all import/landed-cost consumers use the dynamic route-cost service consistently. Identify remaining hard-coded uses of `INITIAL_TRANSPORTATION_COST_PER_KG`; decide which are intentionally legacy bootstrap references and which must be replaced.
- Define how new infrastructure changes per-unit costs: route legs, fuel availability, provider competition, throughput/utilization, recurring cargo volume, capital amortization, maintenance, and downtime. Do not invent a global percentage discount.
- Implement/verify autonomous NPC-to-NPC orders and trades so pre-player markets generate real inventories, financial transfers, and completed-trade price history.
- Complete buy-side matching and reconcile the existing player-sell-to-NPC-buy path with NPC buyers and sellers trading with one another.
- Connect AI Manager consumption, construction, production, stockpile, and import decisions to market orders and physical logistics; the market must not create goods without inventory/production/transit backing.
- Define the local price-history method and confidence rules: transaction weighting, sample/volume sufficiency, recency/staleness, market location and resource/grade identity, and handling of thin or disrupted markets.
- Decide whether local production cost remains a soft NPC ask consideration after local history becomes reliable, and how it interacts with the observed market price and current import alternative.

**Current implementation observations:** market order/trade/price-history components and NPC bid/ask calculation exist. The current code records price history on trade execution and checks a configurable history threshold, but complete NPC-only market formation and end-to-end AI Manager integration are not established. `Market::Marketplace#find_matching_orders` returns no matches for buy orders (the current matching path is sell-side only); the NPC synthetic buy offer also has a fixed 1,000-unit capacity. Treat this as a design/implementation gap, not a claim that autonomous market bootstrapping is complete.
- - **Sabatier/material pricing direction (2026-12-11 — DECIDED):** Local-production eligibility must be evaluated from the complete available supply and production chain: natural resources, existing inventories, delivered/imported feedstocks, and installed production/process capability. A finished product can be locally manufactured from imported inputs, but those inputs' purchase and landed delivery costs must be included in its local production cost. Compare that complete cost—including local extraction/processing, energy, equipment operation, maintenance/replacement, facility overhead, and applicable losses—with the landed cost of importing the finished product. Regional demand and inventory turnover also matter: Luna hydrolox can be locally produced from water-derived hydrogen and oxygen and consumed by nearby transports; faster turnover reduces cumulative boiloff exposure by reducing storage time, without changing the fuel's physical boiloff rate. Similarly, Luna methane can be manufactured through Sabatier using locally derived hydrogen and imported CO2, with the CO2 landed cost included. Material-level world-specific `pricing.lunar_production.available` and `facility_required` flags are not canonical. The existing calculator/spec reconciliation remains a scoped implementation draft; the old task is retired in favor of that draft. No code, spec, or material JSON was changed. See the market wiki's section on local production and regional supply chains.

- **Documentation/code cross-check:** `technical/system_commands.md` still describes Earth import transactions as posting at the 1320 USD/kg constant. Verify the actual command/service path and update that page to distinguish a deliberate bootstrap fallback from current dynamic route pricing. `MissionPlannerService` also uses the constant when no target location is available; verify that this is an intentional no-route fallback rather than the normal pricing path. Scenario/template pages such as `scenario_super_mars.md`, `atmospheric_harvesting.md`, and `celestial_systems.md` still use the constant as a fixed import baseline and should be reviewed for whether they are illustrative baselines or need dynamic landed-cost wording.
- **Procurement priority — candidate, not locked:** Grok proposed trying player buy-order supply first, then offering player missions, then considering local production, followed by peer/Earth imports using landed cost, availability, and delivery time. Validate this sequence against the AI Manager's survival mandate, stockpile urgency, communications delay, player availability, liquid GCC, and the real cost of local production. Do not treat the proposal as implemented or owner-locked until reviewed.

## 7. Settlement bootstrap, GCC funding, and player market opportunities

**Established direction:** The initial NPC settlement must bootstrap and operate before players can use it. It needs baseline local production and maintenance capacity; player participation is an additional economic opportunity, not a prerequisite for settlement survival. Authorized Virtual Ledger funding may support initial bootstrap imports, but that is distinct from ordinary GCC available for ongoing market purchases and player payouts.

**Established direction:** NPC buy orders and player missions/contracts must be funded. A settlement cannot post a buy order unless it can pay for the purchase, and cannot offer a mission unless it can fund the promised payout. The settlement needs ongoing GCC inflows from economic activity to support imports, operations, and player purchases. Debt and financial condition influence discretionary expansion and services, while essential survival and maintenance remain protected.

**Established direction:** Local production capability, strategic reserves, other NPC suppliers, and imports provide alternatives to unreasonable player prices. NPCs retain their baseline production capacity after player arrival and may redirect it when player supply is attractive; they can resume production or use another fallback if player supply becomes too expensive, unavailable, or unreliable. Genuine emergencies may justify higher prices when alternatives cannot meet critical needs in time.

**Review needed:**
- Define the Virtual Ledger bootstrap authority, eligible import costs, limits, accounting treatment, and transition from bootstrap funding to ordinary settlement finances.
- Establish the GCC funding and accounting model: sources of settlement income, operating expenses, import payments, reserves, player payouts, and debt/credit obligations.
- Define the affordability check and reservation of funds for buy orders, missions, contracts, and other payable commitments; ensure funds cannot be promised more than once.
- Determine how local production capacity is represented and compared with player supply, including inputs, equipment availability, maintenance, throughput, production time, and opportunity cost.
- Determine reserve targets and how consumption, resupply delay, uncertainty, and criticality affect them.
- Define when NPCs may use emergency purchasing and how emergency prices/shortages affect subsequent production, reserves, and supplier planning. Reconcile the emergency override with the AstroLift structural-enforcement assumption that buyers can wait for the next shipment; waiting may not be viable for a time-critical need.
- Determine how debt, available GCC, recurring income, repayment obligations, and operating costs influence discretionary expansion and services without compromising essential operations.
- Keep the 80/90 EAP bands, procurement ordering, reserve formulas, emergency price rules, and debt thresholds as options until separately decided. Do not convert illustrative mechanisms into fixed rules.

**Current funding/code observations:** `GuaranteedMarketSale` checks the settlement account balance for its guaranteed-purchase path, but this is not a general reservation/funding system for market commitments. The inspected NPC/colony overdraft permission has no explicit credit limit in `Financial::Account#can_overdraft?`. `MissionContractService` can create reward-bearing contracts without verifying settlement affordability, while `RewardService` currently routes payouts through a system reward account rather than a settlement-specific mission budget. `Financial::VirtualLedgerService` records ledger entries; it does not itself implement the complete payment policy or execute physical inventory transfers. These are partial foundations, not proof that the intended funding safeguards are in place.

**Scope note:** These are connected design and implementation questions for the settlement economy and AI Manager, not independent market, mission, treasury, or expansion features. No implementation sequence or exact financial formula is selected here.

## 8. AI Manager task execution and autonomous settlement operation

**Established direction:** The initial settlement must be able to operate its essential facilities, maintain assets, produce locally available goods, and establish its bootstrap economy before players arrive. AI Manager task execution therefore needs to produce real, verifiable state changes; logging that an action happened is not equivalent to executing it.

**Observed code gaps:** The inspected `AIManager::TaskExecutionEngineV2` contains placeholder handlers that log and return success without performing the represented operation:
- `construct_structure` does not construct a structure.
- `transfer_resource` does not move inventory.
- `manufacture` does not produce goods.
- `check_unit_state` does not check the unit state.
- Unknown actions may be skipped while returning success, and some handlers also return success when the settlement is missing.

**Review needed:**
- Trace the actual task definitions and execution path used for settlement bootstrap; identify which actions are real, which are placeholders, and which are not wired to `missions_v2/tasks`.
- Ensure a task reports success only after its required state change or validation has actually occurred. Missing settlements, unsupported actions, insufficient inputs, unavailable equipment, and failed transfers must produce meaningful failure or blocked outcomes.
- Verify that construction, inventory transfer, manufacturing, maintenance, and state-check operations update the authoritative game state and preserve their resource, capacity, and funding constraints.
- Determine the smallest end-to-end bootstrap scenario that demonstrates essential facilities operating before players arrive; do not treat a logging-only task run as evidence of autonomous operation.

This is a critical implementation gap for the intended pre-player settlement, but it is not an instruction to implement or test the work tonight. Keep the broader task-execution architecture and exact action contracts open until the current task definitions and code paths are reconciled.

## 9. Luna precursor, fuel production, and cislunar logistics reconciliation

**Owner-confirmed direction (2026-12-04):** Robotic precursor missions prepare Luna for the first crew. Initial N₂ and CH₄ are imported from Earth. PSR ice mining begins with the first human mission, which initiates the water-to-H₂/O₂ production pathway. HLT Mk2 later harvests Venus CO₂ and some supplemental N₂ for lunar methane synthesis; HLT Mk3 later harvests Titan hydrocarbons and N₂. Hydrolox and mass-driver infrastructure support Luna-built material transport toward L1. The orbital milestone order is L1 Depot, an identical near-LEO Depot, then L1 shipyards. Workstreams are concurrent where dependencies permit.

**Verified documentation/data conflicts requiring reconciliation:**
- `docs/mission_profiles/LUNA_BASE_ESTABLISHMENT.md` still contains older Tier/import assumptions that put PSR mining later and Venus/Titan deliveries into early Luna supply.
- `galaxy_game/data/json-data/missions_v2/profiles/precursor_mission_profile_v1.json` still describes a concurrent Venus harvesting launch and makes the Venus arrival a habitat-pressurization gate.
- `galaxy_game/data/json-data/missions_v2/tasks/task_venus_harvest_arrival_v2.json` and `task_titan_harvest_arrival_v2.json` contain early payload assumptions that must be reassessed against Mk2/Mk3 timing and the revised supply plan.
- `galaxy_game/lib/tasks/lunar_precursor_mission_validation.rake` still groups Titan/Venus deliveries before Luna ISRU and L1/LEO supply validation. Its sequence and assumptions need review; do not treat its current order as authoritative mission design.
- The existing `luna_mission.rake` uses manifest `required_hardware` and `consumables` to seed inventory. Preserve this evidence when reviewing equipment provisioning rather than inventing a new manifest resources section.
- Older ISRU Rake files contain duplicated/stubbed production logic and hardcoded yields. Inventory and classify them before reusing them as validation evidence.
- Current code has more than the August 2026 baseline described in older summaries, but the paths are not yet one coherent production loop. LunaOperationsSimulationService#calculate_blueprint_production contains fixed TEU/PVE cycle assumptions and a hydrogen-output calculation based on H2O inventory; the inspected path does not visibly consume that H2O as a feedstock. It also models a scalar Mixed Volatiles output.
- AIManager::ISRUEvaluator reads deployed processing units, operational JSON, geosphere stored_volatiles, atmosphere gases, and power availability to estimate production rates. Its methane_capable? check looks for an atmospheric-processing unit with CH4 in output_resources; it does not itself verify the intended Sabatier reaction using Venus-delivered CO2 plus PSR-derived H2.
- The older asset audit identifies TEU Mk1 and PVE Mk1 as regolith/volatile-processing assets, not proof of a dedicated PSR ice-mining system. The PSR miner, extraction-to-water handling, site-to-base transfer, purification, and first-crew operating setup must be identified separately.
- ISRUEvaluator's class comments describe PVE as operating standalone on raw_regolith, while its pve_capable? helper checks whether the first operational-data input is processed_regolith. Reconcile the actual blueprint, operational-data input, service assumptions, and production behavior before mapping PVE into a mission manifest.
- Manufacturing::MaterialProcessingService#complete_job can resolve zero-amount outputs from stored_volatiles and add H2O or individual non-water volatile items. The inspected method does not decrement the underlying Geosphere stored_volatiles reservoir, so resource conservation and double-extraction behavior need verification.
- No end-to-end path has yet been verified from PSR ice mining through water extraction/processing, electrolysis, cryogenic H2/O2 storage, hydrolox production, and lunar transport refueling. Do not equate a capability estimate or a Rake success message with an operational production loop.
- The existing Rake entry points have different scopes and should not be treated as interchangeable: luna_mission:execute runs the V2 task engine; luna:simulate_operations advances the separate daily operations service; lunar_base:pipeline reads an older manifest/profile path; infrastructure:cislunar_setup provisions organizations/accounts and records a contract but does not construct depots; structures:validate_assembly uses mocked lookup data and does not prove real depot assembly.
- Source check (2026-12-11, commit `59f2aeac7d4431576ede43044fea31dc72c5260c`): `luna_mission.rake` builds a phase index from the selected profile/mission plan, but then iterates a hardcoded legacy `execution_order` (`power_comms`, `isru_deployment`, `gas_processing`, `robot_logistics`). The current combined precursor plan's newer phase IDs therefore are not selected by that loop. Treat this as a defect in the legacy harness, not a reason to restore the old combined plan or add a Rake-owned topological scheduler. The active mission direction requires the Rake to exercise EngineV2's public mission-execution interface; loader and current mission-data reconciliation come first.
- The old lunar_base:pipeline and newer luna_mission:execute use different mission-data locations and execution engines. Confirm the intended active path before extending either one.
- The Rake inventory should also include lunar_base:pipeline, luna:simulate_operations, infrastructure:cislunar_setup, and structures:validate_assembly alongside the existing precursor/ISRU scripts. Their outputs and stubbing boundaries must be classified before they are selected for integrated mission validation.

**Review questions (no quantities or vehicle specifications are selected here):**
1. Which precursor deliveries prepare power, storage, landing access, comms, construction, and the first crew's PSR mining operation?
2. Which mining, water-processing, electrolysis, gas-conditioning, liquefaction, cryogenic storage, and transfer components must arrive from Earth, and which structures/components can be manufactured from lunar materials?
3. What production and reserve capacities are required for crew support, hydrolox transport, and later methane synthesis?
4. How do mass drivers and hydrolox-powered lunar transports divide the surface-to-L1 logistics work, and what receiving/handling capability is required at L1?
5. Which existing Rake tasks are reliable integrated tests, which are component-level checks, and which contain stubs or stale hardcoded mission order?
6. How should the second depot reproduce the L1 Depot design near LEO, and what additional capabilities gate L1 shipyard construction?

Do not edit application JSON, blueprints, operational data, or Rake implementation as part of this documentation reconciliation. Record verified code behavior separately from intended design, and keep unresolved quantities, yields, and engineering choices open until supported by the relevant data and code.

## Related canonical pages

- [StarSim architecture](design/starsim_and_protection_classes.md)
- [System Blueprints & Procedural Generation](astronomy/system_blueprints.md)
- [Astronomy Shared Services](astronomy/shared_services_integration_boundaries.md)
- [Player View Architecture](ui/02_player_view_architecture.md)
- [Game Time and Simulation Loop](engineering/game_time_and_simulation_loop.md)
- [Portals & AWS](technical/portals_and_aws.md)
- [Status and Gaps](status_and_gaps.md)


## Sol buildout and large-craft planning — remaining engineering questions (2026-12-04)

The owner-confirmed strategic direction is documented in the AI Manager, pre-player logistics, propulsion, Mars, and Venus pages. The following details remain open and should be resolved through capability-definition and engineering review rather than assumed in roadmap drafts:

- **HLT Mk2 / Venus:** Exact deployment window after Luna habitation and the start of PSR mining remains OPEN — there is no firm timing tie to L1 Depot construction. Full-scale lunar methane production requires both Mk2 (Venus atmospheric mixture including CO₂) and PSR-derived H₂ for the Sabatier reaction. The depot network is primarily craft fuel supply; methane refuel service at depots depends on the methane production chain being online. A hydrolox-assisted construction path does not require Mk2 — Luna-based transports can use hydrolox while available as an availability choice, reducing early methane demand during depot build-out (with mass drivers). HLT Mk2 is not an early precursor or Mk1 role.
- **Lunar methane and depot economics:** Required production ramp, HLT refuelling demand, storage/transfer losses, depot inventory, and the cost reduction versus Earth-exported methane and other imports.
- **HLT Mk3 / Titan:** Deployment window, remote-harvester architecture, number of harvesters, throughput, N₂/hydrocarbon composition and processing, delivery routes, and demand model for Luna, L1 shipyards, and new ships.
- **Earth-export fallback:** How procurement and landed transport costs are represented when local/remote supply leaves a deficit; imports remain available rather than automatically blocking development.
- **Cyclers:** Route/trajectory, duration, docking and temporary staging requirements for early footholds (including Phobos/Deimos mining setup). Cyclers are reusable transport and are not permanent stations.
- **Tugs:** Maximum asteroid size/mass and relocation envelope; which smaller belt bodies are practical; distinguish tug asteroid relocation from Phobos/Deimos movement.
- **Atlas:** Vehicle architecture, propulsion, target interface, achievable body-mass range, power/reaction-mass/thermal requirements, construction and operating costs, and feasibility/timing for Phobos and Deimos. Atlas remains under design; prior target-installed propulsion is an exploratory concept, not a finalized specification.
- **Mars options:** Feasibility and relative costs of in-place moon development, tug-delivered asteroid conversion, imported facilities, and eventual Atlas-scale work.
- **Venus options:** Compare imported stations, tug-delivered asteroid conversion, and a cycler as a temporary foothold for CNT production and station construction. Validate extractable feedstocks, CNT yields, complete station BOM coverage, and the limits of local manufacture.
- **AI Manager option scoring:** Define reusable capability/strategy interfaces and evaluation inputs (resources, environment, infrastructure, logistics, economics, risks, and goals). Sol should supply test cases, not a bespoke script for every procedural or hybrid system. No complete scoring framework is claimed implemented by this documentation.

These are review questions, not a new implementation task list. Do not invent numerical thresholds, fleet counts, deployment dates, or guaranteed economics.

## Engineering data review — computer, radiator, and material references (2026-12-05)

The recent Claude session produced proposed advanced-computer operational-data corrections and preliminary radiator sizing. These are **draft findings**, not approved data or specifications. The working JSON files have not yet been reconciled against the current local source files and adopted templates.

- The proposed advanced-computer correction treats electrical power draw as heat generation (35 kW active), and proposes revised mass, volume, and hash-rate values based on a terrestrial mining-hardware reference. Validate the source inputs, calculations, field names, and current template before accepting any values.
- The earlier source data reportedly listed 35 kW electrical draw but only 12 kW heat generation. This discrepancy needs correction or explanation; do not treat either value as approved solely from the transcript.
- The Mk1 fit excludes the optional EVE-inspired coprocessor modification. Do not include its proposed power/heat values in the Mk1 radiator load. The broader terminology and role of rigs versus mounting frames is covered by the engineering data review and related task drafts; the wormhole-anchor item remains unreviewed.
- Radiator sizing estimates are preliminary calculations from reported thermal assumptions and a cited surface-performance estimate. They are not a selected radiator specification. Confirm the actual heat load, radiator operating temperature, emissivity/area assumptions, mass basis, and operational-data conventions before adopting a design.
- The advanced-computer blueprint may reference `gold_wire`, `circuit_boards`, and `assembly_hardware`. Their existence and definitions have not yet been verified. This is a follow-up check for the later blueprint/material review, **not a blocker for the current draft planning work**. Do not create substitute materials or change IDs merely to satisfy the proposed draft.
- Keep the distinction between reported source-file contents, Claude's proposed corrections, owner-approved design intent, and values verified against the current code/data. No implementation or JSON update is authorized by this review entry.

The detailed inspection and approval steps belong in the corresponding draft tasks in `agent-tasks`; this entry records only the cross-cutting open questions and prevents preliminary values from being mistaken for approved specifications.



## 10. Survey discovery and legacy resource-deposit spawning

**Owner-confirmed intent (2026-12-07):** Survey operations reveal or refine knowledge about resources that already exist in the modeled physical world. A survey does not create physical resources. Lazy creation of a ResourceDeposit/discovery record is acceptable only when it deterministically materializes a portion of an already-defined hidden geological inventory; it must not randomly mint deposits or alter the physical resource total.

**Observed prior work and source:**
- GalaxyGame source contains the ResourceDeposit model, migration, factory, and model spec. The model spec constructs an unsaved instance and tests validations only; the factory's persistence hook deliberately raises unless a DepositSpawner creates the record.
- The migration enforces location-column exclusivity but does not provide a unique body/site/material key. The model has no idempotent materialization behavior.
- Repository source search at main snapshot `2d057a6c8d31c6f340d3a56730b78991aa708a8e` found no DepositSpawner, DepositSpawnerService, PlausibilityEngine, or production ResourceDeposit creation/caller path. The older architecture plan lists these as NEW/TODO.
- Geosphere stored_volatiles already represents compound/location reservoirs, but no connection from those reservoirs to spatial ResourceDeposit records was found. The existing Geosphere audit flags processing paths that read reservoir values without decrementing them.
- The May 2026 review-folder design records survey as the canonical MVP trigger and proposes lazy deposit-record creation. Other legacy examples use random cluster counts/amounts and describe survey as creating deposits; preserve useful geology/equipment constraints but do not adopt random physical resource creation.
- The 2026-08-02 data-driven celestial-body-generation task is marked completed but explicitly says its completion claims were false and it was reopened; see the existing body-generation review record (#7).

**Review needed:**
- Trace the current ResourceDeposit model and its consumers, plus any generated or stored geological inventory representation.
- Determine whether the hidden physical distribution is generated/persisted up front or deterministically materialized when a location is first characterized. In either case, repeated surveys must resolve to the same underlying physical inventory and must not duplicate or mint resources.
- Reconcile the old plausibility, equipment-gating, DepositSpawner, and trigger-integration tasks with the current survey wiki and active StarSim implementation.
- Keep observations, accepted discoveries, and physical inventory separate. Extraction alone changes the authoritative remaining inventory.

The durable design intent is settled; the exact implementation ownership and persistence/materialization boundary remain open. The related audit is grouped under the Astronomy and Survey Foundation drafts in the external agent-tasks repository. Do not duplicate that task list here.


## 11. TransitEngine spec failures — Dec 6 evidence reviewed (2026-12-11)

The September 29 TransitEngine refactor task has been retired and replaced by a focused draft in the external `agent-tasks` repository. The December 6 full-suite log is the latest full-suite baseline; no new full-suite run is requested.

The run completed **4,963 examples, 146 failures, and 53 pending** in 21 minutes 27 seconds. The six TransitEngine failures are:
- `spec/services/mission/transit_engine_spec.rb:66` — Earth→Venus transfer window: expected arrival 10 Jun 2030, got 15 Jan 2030.
- `spec/services/mission/transit_engine_spec.rb:84` — Earth→Mars transfer window: expected 259 transit days, got 0.
- `spec/services/mission/transit_engine_spec.rb:124` — scheduled departure: expected arrival 10 Jun 2030, got 15 Jan 2030.
- `spec/services/mission/transit_engine_spec.rb:148` — `has_arrived?` before arrival: expected false, got true.
- `spec/services/mission/transit_engine_spec.rb:164` — `days_remaining` before arrival: expected positive, got -100.
- `spec/services/mission/transit_engine_spec.rb:169` — `days_remaining` on arrival day: expected 0, got -146.

**Root cause identified in the current GitHub source snapshot:** `orbital_data` reads JSONB `orbital_elements` and normalizes key spelling with `transform_keys`, but the block returns downcased strings and never symbolizes them. The December 6 log shows populated string-keyed JSONB orbital data for Earth, Venus, and Mars, including numeric `semi_major_axis` values. Downstream helpers such as `orbit_radius_km` read symbol keys (for example `:semi_major_axis`), so those lookups resolve as nil/zero. When both orbital radii resolve to zero, `compute_transit_days_dynamic` delegates to `fallback_transit_days`, which returns zero for two present orbital hashes with zero radii. The zero-day result then propagates into arrival dates, `has_arrived?`, and `days_remaining`.

The fallback warnings printed later in the spec run belong to explicit fallback-characterization examples; they do not explain these six failures. The old September task's broad hardcoded-vs-dynamic diagnosis was incomplete.

**Adjacent contract checks in the focused draft:**
- The logged `orbital_elements` hashes include `semi_major_axis`, `eccentricity`, `inclination`, and `mean_anomaly`, but not `orbital_period_days`. The CelestialBody records do have a model-level `orbital_period` value, while the phase/synodic helpers expect `orbital_period_days` inside the orbital hash. Reconcile these through the existing canonical data source; do not add duplicate or invented orbital values.
- Verify the Hohmann transfer-time expression and units. The current method halves `r1 + r2` into `semi_major_sum` and then divides by `8μ`; compare that implementation carefully with its documented expression based on `(r1 + r2)^3 / (8μ)`. Do not accept or change transit durations until the derivation is verified.

**Version caveat:** the supplied log does not establish its Git commit/branch or Docker image identity. The key-type defect is directly visible in the current GitHub source snapshot and is consistent with the logged JSONB values and observed results, but the December 6 local source version must be correlated before implementation.

The focused draft `tasks/drafts/transit-engine-orbital-data/2026-12-11-MEDIUM-BUGFIX-TRANSIT-ENGINE-ORBITAL-DATA-CONTRACT.md` covers key normalization, orbital-period mapping, formula validation, and targeted regression tests. Preserve the topology guard and existing missing-data fallback. Do not alter expected durations by guesswork, edit star-system JSON, weaken topology checks, or rerun the full suite. No application code or specs were changed.

## 12. Asset Registry development-time boundary discrepancy — 2026-12-11

The completed B1/C1 Asset Registry work has a remaining source-level contract question. B1's architecture says Asset Registry/orchestration is development-time only, does not search the repository by asset_id, and must not introduce a Rails runtime dependency on docs/. Current source review found `galaxy_game/app/services/asset_registry.rb` under the Rails services tree; its default Visual Definition/Render Template paths use `Rails.root.join('docs', ...)`, and `resolve` calls `discover_from_filesystem`. `galaxy_game/app/services/catalog_service.rb#catalog_data` constructs an AssetRegistry and calls `resolve(asset_id)`. The AssetRegistry spec exists, but no tests or runtime route were executed in this review. This is a static contract discrepancy, not yet proof of a production failure. The D1 verification task is deferred under `tasks/review/deferred-cleanup/`; revisit after the gameplay/UI/asset capability-definition work is prioritized. Do not change code, schemas, JSON, or blueprints as part of this note.

## 13. Catalog I-beam detail-view integration gap — 2026-12-11

The old D2 task is not complete merely because B2/C2/C3 and a task labelled C4 are marked complete. Static inspection found `CatalogController#resolve_asset_id_for_blueprint` calls `AssetRegistry#find_asset_by_blueprint_id` only if that method exists; otherwise it falls back only for RH-400. The current `AssetRegistry` source does not define `find_asset_by_blueprint_id`. `CatalogController#show` sets `@catalog_contract` through this helper, and the view displays the B2 section only when that contract exists. Therefore the I-beam Component case appears not to reach the detail view through the generic path. The controller spec inspected contains RH-400 contract tests but no I-beam controller/view test.

C2's service-level work does record the Component rule (Blueprint + Visual only, no Operational Data), so this is specifically a controller/view integration gap, not proof that the data contract itself is absent. The C4 identifier is also ambiguous: a completed task named C4 is the I-beam component case, while the C4 synthesis report documents Visual Profile resolution; the component task's completion report remains a placeholder. No browser or spec execution occurred in this review. D2 is preserved in `tasks/review/deferred-cleanup/`; after the 06 capability-definition work is prioritized, reconcile the C4 history and create a current bounded implementation/verification task for generic asset identity resolution and I-beam detail-view coverage. No code, JSON, or blueprint changes were made.

## 14. Surface asset integration remains unimplemented — 2026-12-11

The B3 contract expects the surface renderer to consume pre-computed manifest entries keyed by unit identity, with transparent sprite paths and optional animation/damage metadata. Current `galaxy_game/app/assets/javascripts/surface_view.js` instead loads a fixed 16-image legacy `/assets/unit_sprites/sprite_NN.png` set, keeps `KNOWN_ASSETS` empty, reads `sprite_index` from the unit grid, and defaults `showUnits` to false. Its comments explicitly gate the legacy sprites as malformed/placeholder quality. This is not C5's B3 manifest integration. C5 remains deferred under `tasks/review/deferred-cleanup/`; D3 is also deferred because it depends on C5. Do not enable, re-crop, or treat the legacy sprites as production assets. No generated assets were changed.

## 15. Catalog image path containment — security follow-up remains open (2026-12-11)

The current detail-image path is `admin_catalog_image_path` → `GET /admin/catalog/image/*path` → `Admin::CatalogController#catalog_image`, not the old C3b task's assumed `/api/assets/*path`. The controller still builds `JSON_DATA.join(params[:path])` and uses `file_path.to_s.start_with?(catalog_dir.to_s)` before `File.exist?`/`send_file`; this is a lexical prefix check, not canonical real-path containment. The retained security drafts identify traversal and sibling-prefix bypasses, with separate core realpath, symlink, and HTTP-verification work: `review/old-drafts/2026-10-17-HIGH-BUG-FIX-CATALOG-IMAGE-CONTAINMENT-A-CORE-REALPATH.md`, `...-B-SYMLINK-CASES.md`, and `...-C-HTTP-VERIFICATION.md`. The old C3b task's combined image-URL scope is stale and is archived under `tasks/review/superseded/`; do not dispatch it. The three containment items still require individual review before any promotion or dispatch. `ApplicationController` currently contains no authentication callback, but actual `/admin` HTTP authentication must be verified in a controlled environment before making an exposure claim or probing bypasses. No code was changed.

## 16. Catalog index image resolution remains blocked — 2026-12-11

Current `admin/catalog/index.html.erb` renders `/images/#{entry[:thumbnail_path]}` only when `entry[:has_image]` is true. `CatalogService#build_entry` derives that thumbnail by replacing `.json` with `.png` in the blueprint-relative path, and `image_exists?` checks the corresponding path under `JSON_DATA/images`. This is not B2 catalog_render resolution; absent derived files produce placeholders, and present files are not proven to be canonical catalog renders.

The 2026-10-15 Phase 1 synthesis for the index-image task stopped correctly. Its blockers remain: (1) deterministic blueprint-to-asset identity mapping is missing (`find_asset_by_blueprint_id` is referenced but absent), (2) no approved runtime metadata source/bridge is established, (3) no deterministic primary catalog-render selection rule exists for multiple candidates, and (4) catalog-image serving containment remains unresolved. Do not proceed to Phase 2, use `files.first`, infer IDs from filenames, or hardcode RH-400. The task is preserved in `tasks/review/deferred-cleanup/`; revisit only after the identity, metadata, representation-selection, and serving-security decisions are resolved. No code or asset files were changed.

## 17. Blueprint-to-AssetRegistry identity contract remains unresolved — 2026-12-11

B2 distinguishes blueprint_id (canonical game-data identity) from AssetRegistry asset_id (canonical visual identity). Current Admin::CatalogController reads blueprint_data['id'] or ['blueprint_id'] and calls AssetRegistry#find_asset_by_blueprint_id only if it exists; the current AssetRegistry source does not define that method. AssetRegistry#resolve accepts asset_id, and the controller's only fallback is an RH-400-specific constant. No general deterministic mapping contract is implemented or approved.

The 2026-10-16 architecture research task is preserved under tasks/review/deferred-cleanup/. When catalog/asset UI work is prioritized, review the authoritative source of blueprint identity, mapping ownership/storage, uniqueness/cardinality, and missing/ambiguous behavior. Do not infer IDs from filenames, normalize strings, fuzzy-match, select the first registry entry, or hardcode RH-400 as the general rule. This is an owner-approved architecture decision, not implementation authorization.

## 18. Legacy terrain-quality investigation — deferred for Map Studio capability definition (2026-12-11)

The 2026-04-17 task in review/design spans Earth GeoTIFF source/render quality and exoplanet terrain-generation/learned-pattern quality. Current wiki intent separates Map Studio (initial terrain/geographic preparation and generation), TerraSim (environmental simulation/projection), and Celestial Body View (inspection/presentation). The current UI-state page already records a coarse/blurry Earth map and says to inspect source data, generated derivatives, processing, and map delivery separately. The task's proposed docs/testing/terrain_quality_audit.md is absent. Move the old task to review/deferred-cleanup; do not treat it as a UI implementation task or create a duplicate visual-asset draft. Revisit after Map Studio/terrain-generation capability definition, with separate evidence for input quality, generator/provenance, processing/resolution, and display delivery. No code or data changed.

## 19. Emergency player mission design — valid future feature, deferred (2026-12-11)

The July 5 research task concerns the player-facing mission offer in Step 2 of the existing AI Manager escalation ladder. The current wiki already places the offer after a destination buy order expires and before direct market scanning. Current EmergencyMissionService call sites exist in OperationalManager and EscalationService, but source remains placeholder-level: procurement failure always returns true, Earth Anchor prices and quantities are hardcoded, reward uses both a 1.5 factor and a 2.0 multiplier, mission creation returns an in-memory hash, and broadcast is log-only. No player acceptance/rejection or GCC payout path is present in this service. The old task is a post-entry gameplay design candidate, not an MVP blocker; preserve it under tasks/review/deferred-cleanup/ until player mission/economy work is prioritized. Do not treat code constants as approved reward rules or create a new player mission type by assumption. No code changed.

## 20. Spin-Gravity Core detailed design — defer old August proposal (2026-12-11)

The current wiki retains the planned underground two-pod Spin-Gravity Core Mk I concept (0.38 g to 1.0 g, crew conditioning/sleep-cycle support), but the August 1 task's exact RPM/ramp rates, weekly exposure/health effects, mandatory settlement/specialist gates, excavation/anchor/bearing specs, emergency braking, power allocation, cost/build time, and Mk II/Mk III scaling are not established current decisions. It contains an internal power mismatch (250 kW blueprint figure versus 180–220 kW sustained allocation), and its Phase 3 label is not a current task sequence. The detailed design task is preserved under tasks/review/deferred-cleanup/ pending reconciliation with current blueprint/operational-data and the active power-budget work. No local JSON or blueprints were changed.

## 21. Low-gravity slag storage — open future small-body design question (2026-12-11)

The current orbital-body conversion wiki records two exploratory reaction-mass preparation paths (tug-only processing or cycler-first staged equipment/stockpile) but no storage mechanism for slag inside a hollowed low-gravity cavity. Containment, retrieval/loading, and temporary staging versus permanent depot storage remain undecided. The August 16 task's wall-bundle and loose-floating options were brainstorms, not decisions. Narrow the scope to suitable small asteroids within the Tug's actual capability; do not imply Tug Mk1 can move Phobos/Deimos (Atlas is the large-body option). This design question is deferred and does not block unrelated buildouts; any placeholder in a future small-body task must be labelled unresolved. No implementation or data change is authorized.

## 22. Mars MOXIE-analog atmospheric processing — design intent migrated (2026-12-11)

The August 21 user design note is now represented in docs/wiki/engineering/mars_settlement_development_path.md. Mars is planned to use standard on-site atmospheric processing: compress Mars air, separate multiple outputs, produce O2 from CO2 via a MOXIE component, and capture N2/trace gases from the same intake for buffer gas. Normal production is continuous/on-site, not a Luna-style harvester-and-transport loop. Shortfalls from leaks, damage, or population growth should trigger local repair/capacity expansion or a temporary top-off; the AI Manager's escalation remains body-aware. Exact unit name, throughput, power, storage arrangement, and expansion mechanism remain OPEN. The existing Argon-as-human-buffer substitute rule is complementary; Argon does not replace agricultural N2. No blueprint, operational data, or code was changed.


## 23. Game-time progression and 24-hour operational accounting — future design review (2026-12-11)

**Owner clarification:** Use one 24-hour *game-time day* as the intended accounting window for reconciling long-running operations such as GCC mining output, battery charge/discharge, and robot activity. This means 24 hours of simulated game time, not one real-world hour and not a wall-clock operating cycle. Operational results should reconcile across the same game-day window even if the simulation advances through many smaller ticks.

**Still unresolved:** The game tick duration and game-time-to-real-time/processing relationship are not decided. A tick might represent a minute, an hour, or another interval; do not infer or hard-code one from the 24-hour accounting convention. Real-world elapsed time should not become the basis for mining output, battery behavior, robot usage, or other simulation outcomes unless the owner explicitly chooses a real-time mechanic.

**Review timing and scope:** Revisit this cross-cutting design question with Claude as the project approaches integrated Rake and game-loop testing, when the actual advancement/caller path can be evaluated. This is future simulation-time design work, **not a numbered phase task and not an HLT Prototype phase deliverable**. Do not create a duplicate implementation task or block current backend-readiness planning on choosing the tick now. The HLT backend-readiness notes may use the 24-hour game-day accounting target while keeping tick duration and real-time conversion open.

## 24. Travel, movement, and authoritative position lifecycle — architecture decisions open (2026-12-20)

The December 19 travel-and-movement capability review compared the current Rails 8 branch (`upgrade/rails-8.2`, commit `a5e511e900c39f03af2c8c4c3e7ca3c9b444097d`) with the existing wiki and related drafts. It found useful but disconnected or incomplete foundations: StarSim system/body generation and initial spatial records; `Mission::TransitEngine` transfer planning; craft and spatial-location associations; legacy cycler scheduling/progress; isolated robot task methods; game-time processors; and fixture-backed Space Operations UI. The source review did not establish a coherent runtime path for natural orbital evolution, persistent craft transit, physical surface-unit movement, or live movement API/UI state.

**Important status:** The related travel-and-transit documents are draft/review material. The options and questions below are deliberately unresolved. Their inclusion here does not approve a schema, algorithm, fidelity level, implementation sequence, or task dispatch. Preserve the distinction between established owner intent, source observations, and decisions still requiring owner review.

### Established boundaries to preserve

- Natural celestial-body orbital evolution, manufactured spacecraft transit, and surface-unit movement are separate movement domains. They may share useful lifecycle concepts, but should not be forced into one movement algorithm.
- Keep the existing `Mission::TransitEngine` as the transfer-planning foundation and retain its focused orbital-data repair as a separate workstream. Transfer estimates and arrival helpers are not proof of persistent transit execution or position updates.
- GalaxyGame owns authoritative simulation state. The UI consumes that state; it must not invent trajectories, physical positions, or movement progress.
- Space Operations and Planetary Surface Operations remain distinct activity models.
- The planetary/celestial view is SimEarth-inspired and substantially documented but not fully integrated; the strategic surface view is Freeciv/Civilization II-inspired and only a crude, partial implementation exists; no SimCity-inspired settlement view exists. These are different scales over a future coherent world model, not three separate simulations.
- Space Operations has a separate EVE Dashboard presentation/interaction inspiration. Reusable JavaScript examples do not establish GalaxyGame APIs or authorize EVE-specific domain assumptions.
- The HLT workstream owns the scenario-specific question of post-landing AI Manager responsibility. Do not duplicate its bootstrap/Manager handoff review here.

### Review needed — natural celestial motion and spatial semantics

- What is the minimum initial-position and orbital-evolution behavior needed for the next gameplay milestone? Which bodies need dynamic positions first, and which can remain static?
- Which existing orbital elements and StarSim calculations are sufficiently authoritative for position calculation? What source, epoch, units, and parent-body relationship define each initial state?
- What minimum spatial context is required to interpret a position (coordinate frame/reference body, units, and time/epoch)? How should a valid position at the origin be distinguished from an uninitialized placeholder or unavailable position?
- Should natural-body positions be calculated on demand from persisted orbital inputs, advanced through controlled simulation updates, or use a hybrid of deterministic calculation and persisted snapshots/events? The historical linear velocity-vector proposal is not an approved choice.
- What position precision and update cadence are justified by gameplay? Do not assume full N-body simulation, per-tick writes, or a universal coordinate-transformation framework.

### Review needed — spacecraft transit and execution

- What is the minimum honest spacecraft travel model for the next scenario: which launch/departure, transit, progress/position reporting, arrival, rendezvous, docking, and landing states must be represented?
- Which parts of the existing craft/location/docking models can support that lifecycle, and which persistent execution record or event information is actually missing?
- Should craft position be calculated from persisted trajectory/movement inputs, updated as controlled snapshots, or represented with a hybrid? Determine how the choice handles game-time jumps, fractional time, pause/resume, route changes, retries, and worker failure.
- What is the minimum trajectory fidelity required for gameplay? Which calculations can be simplified while remaining explicit about what is estimated versus physically simulated?
- How should cycler scheduling and cargo-progress code relate to the canonical craft transit lifecycle? Its current wall-clock progress behavior should not silently become the authoritative game-time or physical-position model.

### Review needed — surface-unit orders and physical movement

- What is the minimum expected surface mobility for the first strategic surface experience: direct point-to-point movement, waypoint routes, terrain-aware pathing, or another deliberately simplified model?
- What location representation identifies the celestial body, and what separate authoritative coordinates identify the unit's position on that body's surface? What units, local frame, terrain/map reference, and validity semantics are required?
- Should unit orders be stored as a queue, a current assignment plus history, or another minimal representation? Existing `Units::Robot` task methods, generic `BaseUnit` records, and settlement-bound jobs do not yet establish a complete unit-order contract.
- What persisted state and observable effects prove that a movement order was executed rather than merely assigned or copied into `operational_data['last_location']`?
- Which unit types are mobile, and how should active-unit specialization be established when inventory deployment currently creates generic `BaseUnit` records in some paths?

### Review needed — simulation clock and runtime ownership

- What is the canonical game-time advancement entry point, and which normal runtime component owns recurring processing for StarSim, craft transit, cyclers, surface movement, settlements, and AI Manager decisions?
- How should manual time jumps, scheduled advancement, and ordinary ticks share one processing contract? The existing wiki's coordinated-clock principles are design direction, not proof that the inspected Rails 8 code currently implements them.
- What is the intended relationship between game-time duration, tick size, processing cadence, and real-world elapsed time? The existing 24-hour game-day accounting direction does not decide tick duration or real-time conversion.
- What idempotency, ordering, concurrency, and recovery guarantees are required when a worker retries or a large time jump crosses multiple movement/arrival events?
- Which existing job/scheduler paths are genuinely invoked in the deployed runtime, including the initial enqueue/start path? Do not infer recurring operation from a job class or self-rescheduling code alone.

### Review needed — AI Manager and HLT boundary

- At the HLT landing/settlement-initialization boundary, what exact persisted conditions indicate that local operations are ready for Manager responsibility?
- Is `AIManager::Manager` expected to select and orchestrate deployment through `TaskExecutionEngineV2`, use it as a lower-level execution service, or coordinate another existing path? The current relationship is not established by class presence.
- What is the smallest Manager-owned deployment and robot-operation loop required by the HLT demonstrator, without reopening the broader AI Manager strategy/teaching workstream?
- What normal runtime owns Manager ticks after the finite bootstrap Rake exits?
- Which post-landing decisions can execute locally at Luna, and which reports/commands must traverse the intended delayed/store-forward satellite communications path?
- Reconcile the observed V2 inventory metadata mismatch, generic unit creation, task-dispatch gap, and demonstrator Rake interface mismatch in the existing HLT handoff review. Do not turn this section into a duplicate HLT implementation task.

### Review needed — API, reporting, and view integration

- What minimum API contract exposes authoritative current position, origin, destination, route/active leg, movement state, game-time timestamp, provenance/validity, and last-known information without conflating physical coordinates with map-layout coordinates?
- Which state is calculated on demand, persisted as a snapshot, or emitted as an event? How should remote clients distinguish current, last-known, stale, unavailable, and merely projected positions?
- What movement/operational events must be exposed for the UI to show departure, progress, arrival, landing, unit movement, worksite arrival, and subsequent work?
- How should the same authoritative surface-unit position support both the strategic surface map and the future detailed settlement view while preserving their different scales and interactions?
- Which EVE Dashboard JavaScript modules are actual adapted code versus reference-only examples, and what concrete GalaxyGame API data do they require? Keep the existing UI/API readiness draft as the downstream consumer workstream.

### Scope and sequencing guardrails

The Rails 8 stabilization priority remains unchanged. After stabilization, the owner may choose bounded work based on dependencies and gameplay need. The existing TransitEngine orbital-data repair, StarSim natural-body evolution, persistent craft transit, surface-unit movement, HLT Manager handoff, and UI/API integration are distinct scopes; they may have dependencies, but should not be merged into a universal movement-engine task. No follow-up implementation task is approved or created by this review entry.

