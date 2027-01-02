---
title: Infrastructure — Master Table of Contents
category: Infrastructure
status: Active Index
last_updated: 2026-12-11
---

# Infrastructure

This directory is the home for infrastructure wiki pages. It covers pre-player logistics pipelines, atmospheric harvesting, surface habitats, power options, terraforming pathways, planetary protection, modular orbital panel swarms, and related architectural references.

---

## Master Pipeline

### Pre-Player Era Logistics

The **primary pre-player pipeline narrative** is:

[`pre_player_era_logistics_pipeline.md`](./pre_player_era_logistics_pipeline.md)

This page walks the Sol bootstrap and later expansion options: Luna foothold → L1 Depot → second depot near LEO → main station / shipyard infrastructure → Mars and Belt options. It also covers the Venus-Luna Sabatier volatile loop and Heavy Tug propulsion economy. Beyond the required Sol dependencies, development is option-driven. Read this first to understand how off-world industry bootstraps.

### Supporting Pre-Player Docs (Linked References)

| Document | Summary |
|----------|---------|
| [`pre_player_era_logistics_architecture.md`](./pre_player_era_logistics_architecture.md) | Architecture overview — system-level view of pre-player logistics flows and service boundaries. |
| [`pre_player_era_logistics_station_construction_pipeline.md`](./pre_player_era_logistics_station_construction_pipeline.md) | Station-specific construction pipeline details (phases, gates, dependency chains). |

These files expand on the primary pipeline narrative with focused detail. They link into each other; see [Core Industrial Rules](#core-industrial-rules) for cross-cutting constraints.

---

## Atmospheric Harvesting

→ [`atmospheric_harvesting.md`](./atmospheric_harvesting.md)

Extraction economics, Earth atmosphere baseline, and Venusian-analog harvesting targets. See [Planetary Protection](#planetary-protection--environmental-governance) for environmental caps that bound extraction yields and rates.

---

## Planetary Protection & Environmental Governance

→ [`planetary_protection_environmental_governance.md`](./planetary_protection_environmental_governance.md)

Planetary protection protocols, environmental governance frameworks, and ecological compliance rules for colonization activities across celestial bodies. Governs Class-0 sanctuaries and atmospheric caps.

Related engineering and biological controls are documented in [Contamination & Biosafety](./contamination_and_biosafety.md), which covers screening, containment, residual risk, Seeds, Bio-Nurseries, and Worldhouses without duplicating the broader governance policy.

---

## Life Support & Waste Recycling

→ [`life_support_systems_and_waste_recycling.md`](./life_support_systems_and_waste_recycling.md)

Unit-based habitat life support, settlement waste and water recovery, existing processing-unit designs, integrated habitat HVAC assumptions, and facility scaling.

## Settlement Thermal Management

→ [`settlement_thermal_management.md`](./settlement_thermal_management.md)

Settlement-level recovery, distribution, heat pumps, thermal storage, heat rejection, and the open audit of existing thermal tracking.

---

## Worldhouse and Settlement Gameplay Intent

→ [`worldhouse_settlement_gameplay_intent.md`](./worldhouse_settlement_gameplay_intent.md)  
Owner-confirmed gameplay intent for persistent, player-directed settlement development; flexible Worldhouse purposes and environmental conditions; nested containment and gas recovery; local industry; automation; remote operations; and the Settlement management context.

## Worldhouse Engineering

→ [`worldhouse_engineering.md`](./worldhouse_engineering.md)  
Structural and geological-feature engineering, enclosure segments, construction, and atmospheric establishment. This page records code-alignment findings separately from the broader gameplay intent.

## Regolith Construction and Printed Enclosures

→ [`regolith_construction_and_printed_enclosures.md`](./regolith_construction_and_printed_enclosures.md)

Early regolith-printed tank protection, the intended expansion to configurable printed enclosures, and the boundary between existing implementation and future construction capabilities.

---

## Surface Habitats & Power

→ [`surface_habitat_options.md`](./surface_habitat_options.md)  
Design options for surface (or near-surface) habitats that become available once power, logistics, and industrial base are mature: a thought exercise on dome pressurization, oxygen setup and power.

→ [`power_options.md`](./power_options.md)  
Power generation and distribution strategies across phases (surface, orbital, deep-space). Covers solar arrays, nuclear thermal reactors, RTGs, and hybrid grids.

---

## Modular Orbital Panel Swarms

→ [`modular_orbital_panel_swarms.md`](./modular_orbital_panel_swarms.md)

Shared technology family for Venus solar-shade functions (optional / progressive) and Mars solar-reflector functions. Covers the swarm tracking model (spatial location + counts by panel type/configuration), optional additive capabilities (solar collection, hydrogen capture, energy beaming), and the local-station → service-craft → bot operations loop. Production side lives in the technical ISRU Fabrication Chain page.

---

## Artificial Magnetosphere

→ [`artificial_magnetosphere.md`](./artificial_magnetosphere.md)

L1 magnetic dipole shield design intent for Mars atmospheric retention. Covers the preferred L1 dipole concept, construction materials, staging, power-source questions, and open quantitative gaps. Exotic Matter is not part of the current magnetosphere power design. Historical work explored EM as an alternative energy source; the “EM-Core” tier and its mechanism remain unresolved. Prerequisite for high-throughput Venus→Mars mass-driver injection.

---

→ [`terraforming_options.md`](./terraforming_options.md)  
Planetary-scale atmosphere modification options: raw-gas pressure-first path (protection of population and infrastructure), refined Venus→Mars mass-driver pipeline (O₂/N₂ + CNT shells), and softer longer-horizon approaches (gradual Venus siphon, Titan, KBOs). Magnetosphere prerequisite applies to high-throughput injection methods.

→ [`propulsion_and_heavy_tug_economy.md`](./propulsion_and_heavy_tug_economy.md)  
Propulsion classes (HLT Mk tiers), tug propulsion progression (nuclear → fusion → continuous fusion), slag propellant economy, L1 build/staging pipeline, and tug ↔ cycler/mass-driver relationships.

---

## Core Industrial Rules

1. **No Magic Spawns:** Station construction is an active, physical engineering process requiring localized or imported mass, equipment, and structural assembly time.
2. **Cislunar logistics and fuel progression:** The required orbital milestone order is **L1 Depot → identical near-LEO Depot → L1 shipyards**. Luna-built hydrolox transport works with mass-driver infrastructure to move lunar-produced materials toward L1; its final vehicle architecture, division of work, and throughput remain under design. Earth AstroLift remains unchanged. Early N₂ and CH₄ imports from Earth remain valid; PSR ice mining begins with the first crew and supports H₂/O₂ and later hydrolox production. HLT Mk2 Venus CO₂ enables full-scale lunar methane production and local HLT refuelling, intended to be available before or during L1 Depot construction. Do not treat Venus harvesting or methane synthesis as a prerequisite for initial Luna habitation or PSR mining.
3. **Slag Propellant Economy:** Asteroid relocation tugs utilize the 70% waste slag generated during laser hollowing (Rule B mechanics) as reaction mass propellant (`slag_fuel_id`) for self-sustaining long-haul transit.
4. **Structural Anchoring:** Station builds around bodies without natural moons require captured, repositioned asteroids to act as physical structural anchors, preventing catastrophic failure events (e.g., the Eden Snap Event).

---

## Related Architecture References

| Resource | Purpose |
|----------|---------|
| `docs/architecture/stations/` | Station classification and component modules. |
| `docs/architecture/patterns/settlement_patterns.md` | Deterministic settlement evolution patterns. |
| `docs/architecture/asteroid_conversion_logic.md` | Hollowing rules, density thresholds, structural transformation parameters. |
| `docs/architecture/systems/asteroid_conversion_physics.md` | Physical mechanics and conversion efficiency functions. |
```
