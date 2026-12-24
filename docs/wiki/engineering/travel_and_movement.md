---
title: Travel, Transit, and Mobile-Entity Movement
category: Engineering
status: EVIDENCE SUMMARY — architecture reconciliation remains open
last_updated: 2026-12-19
---

# Travel, Transit, and Mobile-Entity Movement

This page consolidates the durable distinctions and current evidence needed to reason about GalaxyGame travel. It is not a final movement-engine specification. It records owner-confirmed gameplay intent, an initial source snapshot, known defects, and questions that must be resolved before implementation work is split.

**Evidence snapshot:** Rails branch `upgrade/rails-8.2`, repository snapshot `24bc606750c4f6959172614aeab58fb541667d06`, inspected 2026-12-19. The findings below are source inspection, not a fresh runtime or RSpec verification. Recheck the exact branch and commit before acting.

## 1. Keep three kinds of movement distinct

GalaxyGame has related but different spatial problems:

1. **Natural celestial-body motion.** StarSim initializes and may evolve planets, moons, and other natural bodies using orbital data and game time. This is not spacecraft transit.
2. **Manufactured craft travel.** Craft launch/depart, follow an in-system transfer or inter-system route, rendezvous/dock, arrive, and possibly land. Transfer planning and execution are separate responsibilities.
3. **Surface-unit movement.** A deployed robot or vehicle receives an order, travels over a body's surface to a worksite, and then performs an activity. Its mobility, terrain/path constraints, and operating state differ from spacecraft transit.

The Space and Surface Operations design keeps the player-facing activity models and interfaces distinct. Shared concepts such as destination, route, movement state, progress, and reporting do not make them one simulation or one UI. See [Space and Surface Operations](../player/space_and_surface_operations.md) and [StarSim architecture](../design/starsim_and_protection_classes.md).

## 2. Established gameplay and presentation intent

- Spacecraft are autonomous operational assets. Players issue destinations, missions, and high-level instructions; they do not directly pilot craft.
- Previously authorized craft work may continue during communication gaps. New remote instructions are not effective until delivered and acted upon.
- Surface vehicles and mobile units belong to Planetary Surface Operations, not the Space Fleet Manager.
- The UI presents GalaxyGame's authoritative state. It must not invent authoritative craft trajectories, surface movement, or position updates.
- **Space Operations presentation reference:** The GalaxyGame Space Operations views draw presentation/interaction inspiration from the separate EVE Dashboard application. Selected JavaScript modules are being ported/adapted as examples to tune those views against a working GalaxyGame API. This is a separate UI reference from the SimEarth-inspired planetary/celestial view, Freeciv/Civ II-inspired initial surface view, and future SimCity-inspired settlement view. EVE code is an interaction/presentation reference only; GalaxyGame API/backend state remains authoritative. See the [GalaxyGame UI JavaScript reuse and porting plan](https://github.com/trmccormick/galaxy-game-ui/blob/main/docs/wiki/javascript-reuse-and-porting-plan.md).
- Current craft-reported state, a player's last-known information and its age, and projected future events are different facts and must remain distinguishable.
- Launch/deployment, travel, arrival/landing, and subsequent AI Manager operation are separate readiness gates.

These are design intentions, not proof that the complete runtime paths are implemented.

## 2A. ESTABLISHED INTENT — Craft transit is date-, orbit-, and technology-dependent (owner, 2026-12-24)

Craft transit duration is a **calculated outcome**, not a fixed property of a destination pair. A value such as "Earth to Venus takes 146 days" may be retained as a historical/reference example, test fixture, or explicitly labelled planning estimate. It must not be treated as the authoritative runtime duration for every departure, and it must not be generalized to procedurally generated systems.

A transit calculation must account for the conditions and capabilities relevant to the proposed journey:

- **Departure epoch and geometry:** the proposed launch date in authoritative game time; the origin and destination bodies' positions and orbital velocities at that epoch; their orbital elements and relevant gravitational environment; and the available departure geometry or launch window.
- **Craft and mission state:** craft mass and configuration, payload, available propellant/reaction mass, propulsion system, thrust, efficiency/specific impulse, acceleration limits, and available delta-v. The craft's technology and engineering generation affect these capabilities.
- **Transfer trajectory and maneuvers:** the feasible route/trajectory and its maneuver profile, including departure, cruise/coasting, course corrections, braking, and destination approach. A faster transfer may be possible at a greater propellant, energy, thermal, or structural cost; the planner must not assume that the minimum-energy transfer is the only available option.
- **Arrival requirement:** the requested arrival condition matters. A high-speed flyby, rendezvous, orbital capture, docking, and powered landing are different mission outcomes. When the order requires orbit or landing, arrival time must include the time and capability needed to reduce destination-relative velocity and satisfy that condition. A craft that cannot meet the required capture/landing conditions has not successfully arrived merely because it reached the destination's vicinity.

The engine should calculate a feasible transit duration and resulting arrival game-time from the launch conditions, selected trajectory, craft capabilities, and required arrival condition. Two departures between the same bodies can therefore have different durations, and two craft departing under the same orbital conditions can have different durations because their propulsion, mass, and braking capabilities differ. A destination pair alone is insufficient to determine an arrival date.

This intent applies to both known and procedurally generated systems. Generated worlds and systems must use their own orbital data and gravitational parameters; Sol-specific constants must not be required for general transit calculation. Technology progression should change the set of feasible trajectories and the attainable travel times as craft designs and propulsion systems improve. Better technology may enable higher acceleration, more efficient propellant use, greater delta-v, improved braking/capture, or new propulsion modes. It does not simply subtract a fixed number of days from a destination's travel-time constant.

**Model fidelity may evolve.** The intended gameplay contract is date-, orbit-, and craft-dependent calculation; it does not require the first implementation to be a complete high-fidelity n-body trajectory optimizer. A staged model may use clearly stated approximations (for example, patched-conic or Lambert-style transfer planning, simplified maneuver/capture models, and bounded search over launch opportunities), provided it uses the actual system/orbital data and craft performance inputs and does not disguise a fixed route-duration table as a physical calculation. The selected fidelity, tolerances, and optimization strategy remain implementation decisions.

The planner must distinguish:
- **Estimated/planned arrival:** a prediction based on the current launch plan and available data.
- **Actual arrival:** the simulation event when the craft satisfies its required arrival condition.
- **Infeasible/unknown:** no valid trajectory or sufficient data/capability is available; do not silently return zero days or fabricate a fixed duration as if it were calculated.

Legacy route constants may temporarily support compatibility or isolated tests while the calculation path is repaired. Such a fallback must be explicit and observable, and must not become the long-term design authority or be presented as date-specific physics. Any test using a fixed number of days must state that it is testing a fixture/baseline rather than asserting a universal physical transit duration.

This is owner-confirmed gameplay intent. It does not assert that the current TransitEngine, cycler scheduler, or runtime movement processor already implements it.

## 3. Existing travel-related code — what it does and does not establish

### Transfer planning: `Mission::TransitEngine`

Source: `galaxy_game/app/services/mission/transit_engine.rb`.

The service contains orbital-data lookup, transfer-window and duration calculations, delta-v/synodic-period helpers, `schedule_departure`, and arrival/day-remaining helpers. Its class documentation describes it as a stateless computation service returning hashes; callers own the state of which craft are in transit. In particular, `schedule_departure` calculates a window and returns a transit-record hash. That method alone does not establish a persisted mission or craft execution record, nor does it advance a craft's spatial coordinates.

The current topology guard is deliberately restrictive. The transportation notes record that the retained dynamic calculation path accepts only a same-system, parentless planet-lineage proxy. Parent-centric moons such as Luna are rejected in this path. The precursor `luna_mission:phase_timing` scenario therefore labels Earth→Luna as a static seven-game-day duration; Earth→Venus remains on the engine path. The seven-day value is a legacy scenario fixture/current behavior, not an approved universal transit duration or the intended physics contract established above. Passing the proxy is not proof of physically correct transfer planning.

**Known calculation defect:** `orbital_data` normalizes JSONB keys to strings while downstream helpers such as `orbit_radius_km` read symbol keys. The transportation gap record documents a zero radius and zero-day result for the checked seeded Earth record, with six pre-existing `transit_engine_spec.rb` failures attributed to this mismatch. Treat those as recorded findings to reverify, not as a claim that tests were rerun for this page.

The focused repair remains in the agent-tasks [TransitEngine Orbital Data workstream](https://github.com/trmccormick/agent-tasks/tree/main/projects/galaxyGame/tasks/backlog/drafts/transit-engine-orbital-data). Do not duplicate that repair in a broader movement task.

### Cycler/logistics progress: legacy path requiring caller verification

Source: `galaxy_game/app/jobs/inter_location_logistics_job.rb` and `galaxy_game/app/jobs/cycler_scheduler_job.rb`.

The inspected logistics job selects `CyclerTransport` records marked `in_transit`, calculates progress from `Time.current - departure_time` divided by `travel_time_days`, updates a percentage, and completes arrival by transferring the cargo manifest to a destination settlement and marking the record arrived. It also schedules new departures through a separate orbital-mechanics calculator and scheduler job.

This is meaningful existing transit/logistics behavior, but it must not be conflated with the `Mission::TransitEngine` path or assumed to be the canonical game-time movement processor. The caller/scheduling chain, wall-clock versus game-clock semantics, position updates, and relationship to actual `Craft::BaseCraft` records still require source tracing.

### Spatial coordinates: `Location::SpatialLocation`

Source: `galaxy_game/app/models/location/spatial_location.rb`.

The model stores three coordinate components and exposes a Euclidean `distance_to` plus `update_location` to replace the coordinate values. The inspected model does not itself define a route, destination, trajectory, movement lifecycle, update cadence, game-time timestamp, coordinate units, or reference-frame contract.

`Craft::BaseCraft` has a `has_one :spatial_location` association. That association is not evidence that craft movement is executed or that every craft has a valid current position.

### Surface robots: `Units::Robot` and `Units::BaseUnit`

Source: `galaxy_game/app/models/units/robot.rb` and `galaxy_game/app/models/units/base_unit.rb`.

The inspected `Units::Robot#move_to` consumes a fixed battery amount and stores the requested target in `operational_data['last_location']`; it does not update a persisted spatial coordinate in that method. `execute_current_task` calls `move_to` for a move task and then removes the task from its queue.

The active-unit model boundary matters: `Units::BaseUnit` disables STI and the inventory/attachment paths commonly create BaseUnit records. The existence of a `Units::Robot` class does not prove that an inventory-created unit record receives or executes that behavior. The inspected `Game#process_units` loop calls `unit.operate(time_skipped)`; it does not call `execute_current_task`. The canonical scheduled simulation path and any alternate robot executor must be traced before concluding what runs in production.

### Game time and simulation scheduling

[Game Time and Simulation Loop](./game_time_and_simulation_loop.md) describes the intended shared clock and coordinated advancement contract, including fractional time, idempotent processing, and read-only time queries. That page explicitly marks coordinated processing details as direction/design intent rather than a verified implementation. Do not assume its proposed runner is already the active runtime path.

## 4. Why updating `SpatialLocation` on ticks is not the whole travel solution

A position update is only one stage of movement. A working travel lifecycle also needs to know:

- what initiated movement and whether departure is authorized;
- the origin/reference state and its coordinate frame, units, and time basis;
- the destination and any ordered route legs or waypoints;
- the movement model appropriate to the entity (craft transfer/trajectory versus surface mobility);
- the authoritative game-time interval being processed;
- current movement state, progress, interruption/pause, and arrival behavior;
- how a new authoritative position is derived and reported;
- how retries, large time jumps, and worker failures avoid lost or duplicated progress.

Repeatedly adding a delta to a stale coordinate is not automatically safe. Nor is straight-line interpolation automatically a valid interplanetary trajectory. A deliberately simplified game model may be sufficient, but its assumptions must be explicit.

A tick-based processor, query-time calculation from persisted movement inputs, and a hybrid of deterministic calculation plus controlled snapshots are all candidates. No single approach is approved here. A hybrid is worth evaluating because it can preserve a stable execution reference while supporting efficient read/API queries, but the correct choice depends on actual save/retry/time-jump and entity-volume requirements.

## 5. Minimum spatial and UI reporting distinctions

At minimum, consumers need to distinguish:

- **Current authoritative position:** position at a stated simulation time, with a declared context/frame and units.
- **Destination:** intended endpoint, not the current position.
- **Route/active leg:** planned path or ordered stops; a connector on a map is not necessarily a physical trajectory.
- **Movement state and progress:** preparing, departed/in transit, navigating, arrived/landed, blocked, paused, or other states actually supported by the game.
- **Last-known position:** what a remote player/UI has received, with its timestamp/age; it may differ from the craft's current local state.
- **Projected position/event:** a forecast, not an observed current state.

The UI/API readiness work for Space Operations is downstream of reliable simulation state. It must reuse the authoritative game contract and must not calculate movement to fill missing backend data. See the [Space Operations live API and spatial-data readiness draft](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxy-game-ui/tasks/hold_for_review/2026-12-12-HIGH-SPACE-OPERATIONS-LIVE-API-AND-SPATIAL-DATA-READINESS.md).

## 6. Three connected planetary scales and views

GalaxyGame's planetary experience has three distinct scales. These are presentation and interaction contexts over one coherent world model, not three independent simulations. The named games below are **design references for scale and interaction only**, not commitments to reproduce their rules or final appearance.

### Planetary / celestial view — SimEarth-inspired

The planetary or celestial view is the broadest of these three contexts. Its reference is **SimEarth**: a planet-scale view concerned with the celestial body, its environment, and large-scale planetary systems and change. Much of this concept is already documented in the GalaxyGame design material, but it has **not yet been fully built into the separate `galaxy-game-ui` project**. Treat the existing design as substantial written intent, not as evidence of complete UI implementation.

This view is not the same thing as a surface movement map or a settlement management view. It establishes the larger planetary context within which surface activity and settlements exist.

### Surface view — Freeciv / Civilization II-inspired

The initial surface view is a strategic, map-based view inspired by **Freeciv / Civilization II**. It is intended to make planetary-scale surface geography and movement legible at a higher level: units and equipment can be represented on the surface and moved between surface locations using a simplified strategic model.

This is an initial direction only. It is not a commitment to the final surface simulation, exact tile rules, or a recreation of either reference game. The movement model should be proportionate to the initial gameplay need and may evolve. **Current implementation status: only a crude, partial version of the surface view exists.** It should be treated as an early starting point, not as a completed strategic surface experience.

### Settlement view — SimCity-inspired

The settlement view operates at a more detailed, local scale and is inspired by **SimCity**. It focuses on a settlement and its immediate operational environment: buildings, infrastructure, facilities, units, equipment, construction, logistics, and local activity.

It is not a second strategic planetary map. It provides a richer view of what is happening within a settlement and its local area. **Current implementation status: no settlement view exists in any form.** This is a future view/design direction, not an existing interface awaiting refinement.

### Shared world state and boundaries

The surface and future settlement views are intended to become two scales onto the **same underlying surface environment**, not separate movement systems. A unit's authoritative surface location and movement state must remain coherent when represented at either scale. The views may aggregate or present detail differently, but must not invent conflicting positions or duplicate movement authority. This is a future integration constraint; it does not imply that a settlement view or shared cross-view implementation exists today.

Surface Operations uses the **celestial location** to establish which body is the operational context (for example, Luna or Mars). Celestial location identifies the body; it does not represent a unit's position on that body's surface. Surface movement is a separate capability that describes how units and equipment move across that surface.

Keep the following domains distinct:
- **Natural celestial motion:** movement/evolution of planets, moons, and other natural bodies.
- **Spacecraft transit:** manufactured craft travelling between orbital, planetary, and other space destinations.
- **Surface movement:** deployed units and equipment moving across the surface of a specific celestial body.

The planetary/celestial view may present the larger body context; the partially existing surface view is intended to present strategic surface movement; the not-yet-existing settlement view is intended to present detailed local operations. Surface Operations provides the operational context and consumes the appropriate surface capabilities; it should not be treated as the movement engine merely because it selects a celestial location.

The `galaxy-game-ui` project must eventually connect these view contexts to authoritative backend state. The SimEarth-inspired planetary/celestial design is largely written but its UI implementation is incomplete; only a crude, partial surface view currently exists; and there is no settlement view in any form. Do not assume that a planned view, mockup, or existing partial screen proves full integration.

## 7. Open questions for the consolidated review

1. Which launch, mission, cycler, and arrival paths create persistent execution state, and which only return hashes, update a percentage, or print scenario progress?
2. Which transit and movement processors are actually scheduled/called, and which clock do they use?
3. Which craft and unit records have valid spatial positions, and which coordinate frames/units are understood by consumers?
4. How do robot orders reach executable behavior on the actual active-unit record?
5. Should craft and surface movement share a small lifecycle/data contract while retaining separate movement strategies?
6. Which position values should be persisted on ticks/events versus calculated from immutable movement inputs at query time?
7. What is the smallest API/UI contract for current position, last-known position, destination, route, progress, and event history?
8. Which defects block the HLT demonstration, and which can be deferred without confusing deployment, travel, landing, or AI Manager takeover?

## 8. Related documentation and work

- [Space and Surface Operations](../player/space_and_surface_operations.md) — owner-confirmed activity-model boundary and remote-command intent.
- [Game Time and Simulation Loop](./game_time_and_simulation_loop.md) — shared clock direction; implementation remains to be verified.
- [StarSim architecture](../design/starsim_and_protection_classes.md) — natural-body initialization and spatial provenance.
- [Inventory Items and Active-Unit Lifecycle](./inventory_items_and_active_unit_lifecycle.md) — active-unit runtime and robot specialization boundary.
- [Import Order and Cycler Transport Models](../logistics/import_order_and_cycler_models.md) — transport/logistics design intent, including future cycler routes and rendezvous.
- [Transportation historical gap notes](../../wiki_reorganization/transportation/GAPS.md) — legacy audit notes, including TransitEngine topology/data defects; archaeology only, not the live wiki authority.
- [Travel and Transit draft workstream](https://github.com/trmccormick/agent-tasks/tree/main/projects/galaxyGame/tasks/backlog/drafts/travel-and-transit) — capability reconciliation and historical source inputs.
- [HLT deployment/operations synthesis](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/summaries/2026-12-12-SYNTHESIS-HLT-PROTOTYPE-DEPLOYMENT-AND-OPERATIONS-SEQUENCE.md) — existing demonstrator sequence; do not repeat its broad audit.

**Implementation boundary:** preserve and repair existing transit/logistics behavior where appropriate. Do not start a parallel transit engine, do not equate celestial orbital movement with craft travel, and do not treat `SpatialLocation` as a complete movement system.

## 7. Plan of work and dependency gates

This is the current **owner-facing roadmap**, not an authorization to start every phase. The capability-reconciliation draft in `agent-tasks` is the first bounded work item. Follow-up implementation scope and ordering remain subject to its evidence, the Rails 8 stabilization priority, and explicit owner selection. Keep this page as the durable domain plan; task files should contain only bounded work orders and link back here.

| Order | Work | Exit gate / dependency |
|---|---|---|
| 0 | **Protect the immediate Rails 8 stabilization work.** Record the exact stabilized branch/commit before relying on older movement findings. | Rails stabilization remains the immediate implementation priority. Movement investigation must not delay it; all source findings must be checked against the current commit. |
| 1 | **Reconcile existing travel and movement capabilities (read-only).** Trace callers, persistence, game-time basis, runtime scheduling, spatial state, API exposure, and the two end-to-end scenarios: craft Earth→Luna and a deployed surface unit→worksite. | Complete the existing [Travel and Transit capability-review draft](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/backlog/drafts/travel-and-transit/2026-12-19-HIGH-ARCHITECTURE-TRAVEL-AND-MOVEMENT-CAPABILITY-REVIEW.md). Review its evidence and recommendations before creating or dispatching implementation work. No code or wiki changes are part of that reviewer task. |
| 2 | **Repair the existing TransitEngine orbital-data contract as its own bounded workstream.** Reverify the recorded JSONB key mismatch and focused specs; preserve the existing service and its intended scope. | Use the separate [TransitEngine Orbital Data draft](https://github.com/trmccormick/agent-tasks/tree/main/projects/galaxyGame/tasks/backlog/drafts/transit-engine-orbital-data). Do not duplicate this repair in the broader movement work. Its relationship to the larger movement lifecycle should be decided from the capability review. |
| 3 | **Resolve the minimum authoritative time, position, and movement lifecycle contract.** Establish coordinate frame/units/time provenance, origin/destination/route, state/progress, arrival, last-known freshness, retries, idempotency, and large-time-jump behavior. Evaluate tick processing, query-time derivation, and a hybrid using actual runtime evidence. | Owner selects a proportionate model after the review. Keep natural-body evolution, spacecraft transit, and surface mobility as separate strategies; do not introduce a universal movement engine or speculative physics/pathfinding framework. |
| 4 | **Close spacecraft travel execution gaps.** Reuse the existing `Mission::TransitEngine` for transfer planning where appropriate, then address only demonstrated gaps in persisted departure/execution, authoritative position/progress, arrival/landing, and reporting. | The review identifies the real caller/persistence gaps and the owner approves bounded implementation tasks. Transfer estimates and arrival helpers alone do not satisfy this gate. |
| 5 | **Close surface-unit movement gaps independently.** Trace actual unit/order execution, active-unit record types, surface position, movement constraints, progress, and transition to work. | Use a surface-specific movement strategy. Do not infer runtime behavior from `Units::Robot` methods alone. The future settlement view and strategic surface view must read the same authoritative surface position/state rather than create separate movement authorities. |
| 6 | **Expose verified state through the GalaxyGame API.** Provide the minimum useful current position, destination, route/active leg, state/progress, arrival/event, and last-known/freshness information for the relevant workflows. | API serializers/endpoints must represent backend-authoritative values and distinguish current, last-known, and projected information. UI readiness work is downstream; fixtures remain scaffolding, not contracts. |
| 7 | **Integrate and mature the UI views against real contracts.** Continue the planetary/celestial view; improve the existing crude, partial strategic surface view; use adapted EVE Dashboard JavaScript examples to tune Space Operations once its API slice works. | The separate [GalaxyGame UI JavaScript reuse and porting plan](https://github.com/trmccormick/galaxy-game-ui/blob/main/docs/wiki/javascript-reuse-and-porting-plan.md) governs UI-side reuse and sequencing. The UI presents and interacts with authoritative state; it does not calculate authoritative movement. |
| 8 | **Design and build the settlement view as a later capability.** Define the local-scale settlement experience over the shared surface world model, including facilities, infrastructure, construction, equipment, logistics, and local activity. | No settlement view currently exists. Start this only when its concrete workflows and required authoritative data are understood; do not treat it as an existing screen or a prerequisite for the initial surface view. |

### View and movement work are related, but not interchangeable

- **Planetary/celestial view (SimEarth-inspired):** continue from the substantial existing design documentation and determine the remaining UI integration against real planetary/body data. This view presents body-scale context; it is not the spacecraft movement engine.
- **Strategic surface view (Freeciv / Civilization II-inspired):** improve the crude partial implementation as surface position and movement capabilities become reliable. It presents units/equipment at a strategic surface scale.
- **Settlement view (SimCity-inspired):** a future detailed local view, not currently implemented. It must share authoritative surface positions and movement state with the strategic surface view.
- **Space Operations (EVE Dashboard-inspired):** a separate operational presentation reference, not a fourth planetary scale and not a source of game rules. Adapted JavaScript is a tuning/reference aid once the relevant GalaxyGame API works. Replace EVE-specific schemas, terminology, endpoints, and assumptions with GalaxyGame contracts.

### Cross-workstream coordination

- **HLT deployment and AI Manager operation** remain separate readiness gates: successful deployment/landing does not prove travel execution is complete, and arrival does not itself prove AI Manager takeover/operation. Reuse the existing [HLT deployment/operations synthesis](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/summaries/2026-12-12-SYNTHESIS-HLT-PROTOTYPE-DEPLOYMENT-AND-OPERATIONS-SEQUENCE.md); do not repeat its broad audit here.
- The [Space Operations live API and spatial-data readiness draft](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxy-game-ui/tasks/hold_for_review/2026-12-12-HIGH-SPACE-OPERATIONS-LIVE-API-AND-SPATIAL-DATA-READINESS.md) is a downstream UI/API consumer workstream. Keep it linked, not duplicated.
- The review may recommend a different dependency order if source evidence supports it. It must not create follow-on tasks, silently promote drafts, or authorize implementation. The owner selects the next bounded work after reviewing the evidence.

