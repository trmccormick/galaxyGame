---
title: Pre-Player Era Logistics & Station Construction Pipeline
category: Infrastructure & Engineering
status: Approved Ground Truth — candidate paths subject to current owner direction
last_updated: 2026-12-31
related_docs:
  - docs/architecture/stations
  - docs/architecture/asteroid_conversion_logic.md
  - docs/architecture/systems/asteroid_conversion_physics.md
  - docs/architecture/patterns/settlement_patterns.md
---

# Pre-Player Era Logistics & Station Construction Pipeline
> **Code Alignment Status:** `DESIGN INTENT`  
> *Last Audited:* 2026-11-01  
> *Audit Summary:* Design intent specification. Code implementation pending or unverified as of audit baseline.

This article documents the physical construction dependencies for pre-player space infrastructure. The Sol bootstrap has an owner-confirmed depot/station order; beyond that foundation, the AI Manager evaluates local construction options rather than following one universal deterministic tree.

In this era, humanity lacks pre-existing deep-space cyclers or heavy tugs. Station construction is a **distinct physical engineering process** that precedes operational use—it is never an instant "spawn" or simple upgrade toggle. All orbital structures must be physically assembled from available materials, equipment, and logistics support. Earth, Mars, and Venus are core worlds for which some form of presence is intended; Earth, Luna, and L1 are foundational priorities. The detailed infrastructure sequence below is a candidate buildout path, not a universal mandatory order. The AI Manager evaluates which later facilities and fleets are worth the investment.

---

## 1. Core Engineering & Chemical Constraints

### The Earth Launch Bottleneck
Ships departing Earth's gravity well face extreme mass penalties. An L1 Depot, a second depot near LEO, and main station / shipyard infrastructure are candidate investments for reducing outbound craft fuel overhead. Their timing, necessity, scale, and sequence should be evaluated against the actual operating objectives and available alternatives.

### Luna resource and fuel progression

- **Early supply:** Initial Luna N₂ and CH₄ are imported from Earth. Robotic precursor missions progressively deliver the equipment and infrastructure needed for human habitation; they do not start PSR ice mining.
- **First human mission:** PSR ice mining begins with the first crew. The mission includes mining equipment and the support needed to extract water. Water processing and electrolysis provide H₂/O₂.
- **Hydrolox logistics:** As processing, liquefaction, storage, and transfer equipment become available, lunar H₂/O₂ supports hydrolox for Luna-built transport working with mass-driver infrastructure to deliver lunar-produced materials toward L1. This reduces imported methane use for bulk lunar material transport.
- **Later Venus Mk2:** After Luna is established and operating, HLT Mk2 brings Venus CO₂ for Sabatier methane production and some supplemental N₂. Do not assume Venusian N₂ is enough for the full Luna requirement.
- **Later Titan Mk3:** HLT Mk3 later brings Titan hydrocarbons and N₂. Titan harvesting is not part of the early Luna bootstrap or first-human-mission readiness.
- **Methane synthesis:** Venus-delivered CO₂ combines with PSR-derived H₂ through CO₂ + 4H₂ → CH₄ + 2H₂O. Track the water coproduct and recycling; methane is produced at Luna, not onboard the harvesting craft.



---

## 2. Foundational Priorities and Candidate Infrastructure Workstreams

Earth, Luna, and L1 are foundational priorities. Earth, Mars, and Venus are core worlds for which some form of presence is intended, but their roles, scale, technologies, infrastructure, timing, and implementation paths can vary. The diagram below records one previously described logistics investment path, not a mandatory universe-wide progression:

```
[Earth / Luna / L1 foundations] ──► [Evaluate depot / shipyard / fleet options] ──► [Evaluate Mars / Venus / Belt / other opportunities]
```

### Luna settlement and industrial workstream (ongoing)
* **Heavy Lift Transports (HLTs):** Early starship-type craft carry out initial lifts from Earth to LEO/L1.
* **Luna Surface Extraction:** Robotic precursors prepare surface infrastructure and local construction. PSR ice mining begins with the first human mission; water processing/electrolysis then supports H₂/O₂ production.
* **Later HLT Mk2 Venus harvesting:** Delivers CO₂ and some supplemental N₂ after Luna is established and operating; not an early precursor requirement.
* **Later HLT Mk3 Titan harvesting:** Delivers hydrocarbons and N₂ after Luna is established and operating.
* **Candidate depot sequence:** One previously documented approach establishes the L1 Depot using Luna-sourced bulk output and Earth-sourced specialized/high-tech imports as needed, then an identical depot near LEO for Earth-side launch, refueling, and staging, then L1 shipyards. The AI Manager should evaluate whether and when each investment is justified rather than treating the sequence as mandatory in every scenario.

### Candidate orbital infrastructure investment: L1 shipyards
* **L1 Shipyards:** In this candidate path, constructed after both depots are established, using Luna-sourced bulk materials and Earth-sourced specialized/high-tech imports as needed. Other viable investment sequences remain open for AI Manager evaluation.
* **Capital Craft Fabrication:** L1 shipyards manufacture the first generation of **Heavy Tugs** (such as the Asteroid Relocation Tug variants) and deep-space **Cyclers**.

### Mars System Access & Industrial Options

Station construction at Mars is option-driven. See **[Station Construction Options](../engineering/station_construction_options.md)** for the full option set including L1 infrastructure sub-options (compact magnetic shield station early, modular CNT panel array later). Preferred early path does not require tugs or moon relocation; other paths remain valid when technology and survey support them.

* **Preferred early path:** Cycler + HLT from L1 → lean mining outpost on one moon (in place, Mk-I compatible, hollowing not required) → separate Mars orbital depot (seed fuel for cycler refueling) → station as capacity allows. Surface later.
* **Heavier in-place moon work:** Hollow/fit a moon as station or depot in natural orbit without relocating it.
* **Tug deployment & slag economy (when tug class exists):** Heavy tugs built at L1 can deploy to the Martian system. A later heavy tug class may capture, hollow, and optionally reposition bodies. Hollowing can convert on the order of ~30% of a body to structure and ~70% to waste slag processed to `slag_fuel_id` for tug propulsion — a self-sustaining loop for that craft class, not a requirement for the preferred early path. (Mk-I supports in-place conversion only, not repositioning.)
* **Import / pure orbital:** L1-built modules or complete stations assembled in Martian orbit remain valid bootstrap or parallel options.

Technology available at the time (cycler-only vs tug class, fusion, etc.) changes which path scores best. Do not treat tug + dual-moon hollow + slag as the only Phase 3 outcome.

### Belt Expansion & Asteroid Repositioning Options
* **Belt Operations:** Heavy tugs move into the Asteroid Belt to capture raw asteroids.
* **No-Moon Anchoring:** Asteroids are repositioned into orbit around moonless bodies (such as Venus, Eden, or System B) to act as physical structural anchors for AWS/WS stations, preventing structural instability and avoiding catastrophes like the Eden Snap Event.
* **System-Wide Cycler Routes:** Reusable cyclers provide recurring transportation services as routes become viable. The route network may become a durable logistics capability, but individual cyclers remain transport vehicles, not permanent stations or infrastructure nodes.

---

## 3. Station Construction vs. Operational Use

* **Physical Assembly:** Station construction is a distinct physical engineering phase requiring localized or imported mass, heavy equipment, and dedicated staging schedules. Stations can never be "spawned" or instantly toggled into existence.
* **Basic vs. Anchored Classification:**
  * **Pure Orbital Builds (e.g., LEO/L1 Depots):** Assembled directly in vacuum from Luna-sourced components and fuel networks without planetary body alteration.
  * **Planetary/Asteroid-Anchored Conversions:** Require heavy tug capture, laser hollowing, and slag reinforcement to establish permanent structural foundations.


## 4. Orbital shipyard project creation — source-verified implementation boundary (2026-12-19)

The repository contains an `OrbitalConstructionProject` model and an `OrbitalShipyardService`, but the inspected project-creation path is still partial:

- `OrbitalConstructionProject` belongs to a `Settlement::OrbitalSettlement` through `station`; it stores `craft_blueprint_id`, status, progress, and JSON-backed `required_materials`, `delivered_materials`, and `project_metadata`.
- The file also defines a top-level `OrbitalShipyardService.create_shipyard_project(station, blueprint_id)` stub outside the `Construction` namespace. It logs that implementation intent is unknown and creates a minimally populated project only when the argument responds to `settlement`; otherwise it returns `nil`. Do not treat this as the authoritative service entry point.
- The namespaced `Construction::OrbitalShipyardService#initialize(structure)` and instance `create_shipyard_project(blueprint_id)` load the craft blueprint and create a project associated with `@structure.settlement`, with `materials_pending` status and zero progress. The inspected method does not use the loaded blueprint to populate `required_materials` or call the existing `initialize_material_tracking` helper.
- The current service spec exercises the instance method. Its creation assertions check the project association, blueprint ID, initial status, zero progress, and that `delivered_materials` is a hash with zero values; they do not establish that required materials were derived from the blueprint or that the top-level class-method stub is a complete path.

The March 30 archived validation task refers to a generic `Project` model and older service assumptions. The current model is `OrbitalConstructionProject`. Treat shipyard project creation/material initialization as partially implemented until the authoritative entry point, blueprint-derived requirements, delivered-material initialization, and service call path are reconciled. The presence of a passing creation spec alone does not prove a complete physical shipyard construction workflow.

## Owner-confirmed economic purpose and post-depot transition (2026-12-04)

The L1 Depot, identical near-LEO Depot, and lunar methane-production program are intended to reduce the cost of Earth exports and the wider cislunar logistics chain. They do not eliminate Earth exports: Earth continues to fill deficits in materials, components, and resources that Luna or remote harvesting cannot yet supply, with the associated procurement and transportation cost. Local production and remote harvesting become valuable by reducing the quantity and cost of those imports.

The first human mission begins PSR ice mining. After the Luna base is inhabited and PSR mining has started, HLT Mk2 and Venus harvesting arrive while Luna's buildup continues. Full-scale lunar methane production requires both Mk2 (Venus atmospheric mixture including CO₂) and PSR-derived H₂ for the Sabatier reaction. Mk2 launch timing remains OPEN — it is not tied to L1 Depot construction. Depot fuel supply during construction logistics benefits from hydrolox-assisted transport: Luna-based transports planned on hydrolox while available, an availability choice that reduces early methane demand during depot build-out (with mass drivers). Methane refuel service at depots depends on the methane production chain being online; a hydrolox-assisted construction path does not require Mk2. The near-LEO Depot follows the L1 Depot. Once both depots are operational and lunar methane production is ramping up, Luna's primary infrastructure focus shifts to completing the L1 shipyards.

After shipyards are complete, production focus shifts toward cyclers and tugs. Cyclers are reusable transportation assets, not permanent infrastructure. They can deliver equipment and temporarily stage early operations (for example, near Phobos or Deimos during mining setup). Tugs can relocate suitable smaller asteroids up to a capability limit that remains to be established, but cannot move Phobos or Deimos. Atlas is the much larger Moon Mover, intended for bodies beyond tug capability; its design and performance remain open.

Earth develops HLT Mk3 and multiple Titan remote harvesters in parallel with Luna's L1 shipyard focus. Titan supply is intended to provide cheaper additional N₂ and another hydrocarbon source for expanding Luna, the shipyards, and new ships. Harvester count and throughput must be derived from demand. Earth exports continue to cover deficits at a cost.

The early Earth/Luna/L1 foundation is a strategic priority, and Earth, Mars, and Venus are core worlds for which some presence is intended. The form and scale of that presence are not prescribed by this pipeline. Later infrastructure and system buildouts—including near-LEO depots, shipyards, heavy tugs, cyclers, Mars/Venus programs, and Belt opportunities—are investments for the AI Manager to compare against needs, costs, available resources, and alternatives. Sol is an environment for testing options; the AI Manager should eventually score reusable strategies for each location rather than rely on a bespoke plan for every hybrid or procedurally generated system.
