# Missions V2 — Mission Guide Index

**Status:** Owner-confirmed intent; structured mission packages remain under reconciliation  
**Reviewed:** 2026-12-08

This directory contains the human-readable intent guides for the current Missions V2 buildout. Read the relevant guide before changing profiles, plans, manifests, phases, or tasks.

## Authority and boundaries

- The active GalaxyGame wiki defines durable strategic and system intent.
- These guides explain mission objectives, boundaries, dependencies, and relationships.
- Profiles identify mission configurations and references.
- Plans organize phases and dependencies.
- Manifests describe the cargo and equipment for a particular mission instance.
- Phases compose reusable tasks; task definitions describe reusable operations.
- EngineV2 is intended to resolve and execute the configured mission through its public interface. A Rake script is a test harness, not a parallel mission orchestrator.

A guide may cover a related mission family when several profiles implement one larger operational objective. This does **not** combine those profiles into one mission or make them dependent on a rigid global sequence.

**Historical material:** The July 2026 `luna_precursor_mission_focus.md` and earlier HLT Prototype README text are retained as source history only. Their older combined precursor sequence, “Phase 0” framing, fixed payload assumptions, and PSR-mining timing are superseded by these guides and the current wiki intent.

## Current guide set

| Guide | Missions / mission families covered | Status |
|---|---|---|
| [HLT Prototype Demonstration](hlt_prototype_demonstration.md) | HLT Prototype, satellite deployment, landing/deployment demonstration | Current demonstration scope |
| [Luna Settlement Establishment](luna_settlement_establishment.md) | Precursor Landing 1, Precursor Landing 2, First Human Mission | Active foundation; split sequence is authoritative |
| [Luna Supplies and Propellant](luna_supplies_and_propellant.md) | Luna Landing Tanker, Hydrolox Production, Supplies + Methane Production, Earth Tanker Contingency | Active supporting capabilities; packages need reconciliation |
| [Cislunar Infrastructure](cislunar_infrastructure.md) | L1 Depot, near-LEO Depot, L1 Shipyards, L1 Asteroid Tug | Required milestones; depot mission packages still to be authored |
| [Remote Resource Harvesting](remote_resource_harvesting.md) | HLT Mk2 Venus deployment and routine; HLT Mk3 Titan deployment and operations | Reusable harvesting pattern; separate hardware fits |

## Current strategic progression

1. Establish the Luna settlement through two robotic precursor landings and the first human mission.
2. The first human mission begins PSR water-ice mining; precursor missions prepare the site but do not start mining.
3. Build Luna's local production and logistics capabilities. Early methane and nitrogen are imported from Earth.
4. Develop the Venus HLT Mk2 supply loop for CO₂ and supplemental nitrogen; use PSR-derived hydrogen for later lunar methane synthesis.
5. Establish the L1 Depot, then a separate near-LEO Depot with equivalent core capability, then L1 shipyards.
6. Develop the later Titan HLT Mk3 harvesting program as the strategic focus moves toward Earth-led expansion.

This is a milestone/dependency direction, not a requirement to serialize every independent task or workstream. Work may proceed concurrently when its actual inputs, equipment, assets, and prerequisites are available.

## Review rules

- Do not promote every phase, task, old profile, or exploratory example into a separate mission.
- Do not assume a profile or plan is correct because it exists.
- Do not create a planet-specific profile when the operational objective is reusable and world/site data plus craft fit can express the difference.
- Do not invent payload, mass, throughput, performance, cost, or schedule values. Resolve them from reviewed blueprints, operational data, and code.
- When intent is unclear, update the guide/wiki first. When a template cannot express approved intent, correct the template. When code cannot execute an approved template, record a focused implementation task.
- Keep Claude's active blueprint and operational-data work isolated; these guides state mission intent and do not replace hardware definition work.

## Canonical wiki reference

See [Missions V2 — Current Plan and Intent](../../../../../docs/wiki/technical/missions_v2_current_plan_and_intent.md) for the detailed mission inventory, known snapshot conflicts, EngineV2 boundary, and handoff instructions.
