# Precursor Mission Deployment Sequence
> **Code Alignment Status:** `DESIGN INTENT`  
> *Last Audited:* 2026-11-01  
> *Audit Summary:* Design intent specification. Code implementation pending or unverified as of audit baseline.

> **Wiki section:** Technical · **Status:** target design intent — canonical precursor deployment sequence, power bridge mechanics, and tether transition; no runtime enforcement currently exists.

> **Cross-link:** For the ISRU fabrication chains (3D-printed and CNT) that are deployed during the precursor mission, see **[ISRU Fabrication Chain](./isru_fabrication_chain.md)**.

> **Cross-link:** For the Solar Tri-System volatile loop and atmospheric processing at L1 Depot, see **[Terraforming Economic Integration](../logistics/terraforming_economic_integration.md)** and **[Venus–Mars Ballistic Corridor (Brute-Force Loop)](./venus_mars_ballistic_corridor.md)**.

---

## Scope

This document defines a baseline set of deployment prerequisites for a common robotic precursor pattern. The listed local operations have real dependencies (for example, power and qualified feedstock are required before the first major printed structure), but this is not a global schedule for every mission or settlement workstream. Other missions, production, construction, and logistics may proceed concurrently when their own prerequisites are satisfied. World-specific adaptations and optional settlement paths remain possible.

**Authority:** This document promulgates requirements from `docs/architecture/isru/README.md`. The sequence is canonical for all worlds, regardless of equipment naming updates. Mismatches between this design and implementation are logged as architectural gaps for human review.

---

## Luna mission progression and concurrent workstreams — 2026-12-04

The deployment steps below describe local prerequisites for a specific robotic deployment pattern. They are **not** a global, strictly sequential schedule for the Luna buildout or for all feature development.

For Luna, robotic precursor missions progressively deliver the equipment and infrastructure needed to make the base human-habitable. Initial N₂ and CH₄ come from Earth. The first human mission begins PSR ice mining; the water-to-H₂/O₂ processing chain and the supporting equipment must be planned into the earlier deliveries and first crew mission. PSR mining itself does not start during the robotic precursor period.

After crew arrival, robotic lava-tube sealing and development continue alongside mining, production, local manufacturing, and transport-system development. Workstreams may proceed concurrently whenever their actual equipment, power, material, safety, and operational dependencies are satisfied.

Earth, Luna, and L1 are foundational priorities. The previously documented L1 Depot → identical near-LEO Depot → L1 shipyards path is a candidate orbital-logistics buildout, not a universal mandatory sequence for all later development. The AI Manager should evaluate whether and when each investment is justified; prerequisites remain binding within a selected plan. See [Lunar ISRU and Remote Gas Operations](lunar_isru_and_remote_gas_operations.md) for the fuel and resource progression.

## 1. Precursor Deployment Pattern

The following is a planning pattern, not a fixed equipment sequence for every world or mission. The HLT Prototype's specific solar installation, early tank-storage role, and lunar-night behavior are recorded in [HLT Prototype Demonstration](../engineering/hlt_prototype_demonstration.md). Do not treat its passive solar frame as a standardized rig or assume that every precursor mission uses the same panel count, mounting arrangement, or power configuration.

```
Step 1: Land & deploy robots ──────────────────────────► Surface operations begin
Step 2: Establish communications and the available power system ─► Initial support online
Step 3: Regolith harvesting units deployed ─────────────► Raw feedstock available
Step 4: First 3D-printed structure (solar array support) ► Full solar farm construction
```

### Step 1 — Land & Deploy Robots

| Action | Detail |
|--------|--------|
| Precursor robotic mission lands on target world | Hard-coded landing and deployment |
| Robots deployed for surface operations | First operational capability of the mission |
| No construction possible yet | Dependent on Steps 2 and 3 completing first |

### Step 2 — Establish Comms & Power Infrastructure

This step has two sub-phases that happen in sequence:

#### 2a. Deploy the mission's temporary solar support equipment

For the HLT Prototype, CAR robots mount a passive four-point solar support frame to the craft, attach four separate panels, wire them in series or parallel as required, and connect their output through a unit port. The frame is a component, not a rig, unit, or module; the electrical connection is a unit port, not a rig port. Other precursor missions may use different compatible solar equipment and deployment arrangements.

| Property | Detail |
|----------|--------|
| **Purpose** | Provide additional daytime electrical generation for the HLT and early deployment |
| **Power source** | Four separate solar panels mounted to the passive frame and connected to the craft through a unit port |
| **Duration** | An early support arrangement; panels and components may later be reused or reconfigured |
| **Distinction** | This temporary equipment is separate from the later permanent settlement solar farm |
| **Installation** | CAR robots mount the frame, attach and wire the panels, and connect them to the craft |

#### 2b. Comms & Power Network Online

| Component | Detail |
|-----------|--------|
| RTG (Radioisotope Thermoelectric Generator) | Baseline survival/standby power when solar generation is unavailable; for the HLT Prototype's lunar night, this means keeping batteries warm and minimal essential systems online, not powering active robot work |
| Temporary solar equipment | Provides additional daytime power through the craft's unit port where fitted |
| Solar farm support structure | First thing produced after Step 3 (see Step 4), where this is the selected local buildout |

### Step 3 — Deploy Regolith Harvesting & Extraction Units

| Action | Detail |
|--------|--------|
| Surface regolith collection units deployed | Automated harvesting begins |
| Regolith composition analyzed | SiO₂, FeO, and trace elements evaluated (see [ISRU Fabrication Chain](./isru_fabrication_chain.md)) |
| Additive blending as needed | Feedstock qualified for fabricator acceptance |

### Step 4 — First 3D-Printed Structure: Solar Array Support

The **first** 3D-printed structure on any world is always the **support array for the solar panels (solar farm)**:

| Property | Detail |
|----------|--------|
| Produced by | Mk1 I-beam printing unit using qualified regolith |
| Purpose | Enables full permanent solar farm buildout |
| Timing gate | Cannot begin until Step 3 (harvesting + feedstock qualification) completes |
| Significance | Marks the transition from temporary power (Solar Expansion Rig) to permanent power infrastructure |

### Sequence Gate Summary

```
[Land robots] ──► [Mount Solar Expansion Rig + Comms/RTG] ──► [Harvest regolith → qualify feedstock]
                                                                          │
                                                                          ▼
                                                    [Mk1 fabricator prints solar array support]
                                                                          │
                                                                          ▼
                                                   [Full permanent solar farm construction begins]
```

**Critical constraint:** Power and comms must be online **before** any major construction. The first use of 3D printing is always for the solar array/farm support — never for habitats or other infrastructure first.

---

## 2. Power Bridge: Temporary Solar Support and Nighttime Standby

### Design Purpose

The Solar Expansion Rig solves the power gap problem during the earliest phase of settlement:

| Time Window | Power Source | Duration |
|------------|-------------|----------|
| **Initial landing / solar unavailable** | RTG baseline standby power | Essential survival loads only; not active robot work during lunar night |
| **Daylight with temporary solar equipment** | RTG baseline plus solar generation | Daytime deployment and other loads according to the mission's power budget |
| **Permanent solar farm operational** | Permanent solar farm plus available backup/standby sources | Sustained power for settlement growth |

### Key Characteristics

| Characteristic | Detail |
|---------------|--------|
| Robot installation | CAR robots perform the physical mounting, panel installation, wiring, and connection |
| Reusable equipment | Panels and compatible supporting components may be recovered and reused; recycled or locally harvested materials may be used for replacements or new arrangements where suitable |
| Distinct from permanent farm | Temporary craft-mounted equipment is separate from the later permanent settlement solar farm |
| Power boundary | The RTG's lunar-night role is reduced-power survival/standby, not active robot operation |

---

## 3. Tether Transition: From USD Dependency to Zero Import Ratio

### The Earth-Launch Constraint

During the precursor mission and early Phase 1 (Work Camp), settlement production is **100% dependent on Earth-side manufacturing** for high-complexity components.

### Component Tier System

| Tier | Source | Examples | Currency |
|------|--------|----------|----------|
| **Tier 1** | Local ISRU | Regolith, O₂, H₂O, I-Beams (3D-printed on-site) | GCC |
| **Tier 2** | Regional Sol trade | Refined Alloys, Glass (future orbital trade via L1/Depot) | GCC |
| **Tier 3** | Earth launch (import) | `ruggedized_electronics`, `high_strength_actuators` | USD (5× baseline transport cost) |

### USD Import Multiplier

All Earth-sourced Tier 3 transactions use **USD at a 5.0× multiplier** of the Earth baseline price. This is defined in `lunar-precursor-ai_profile_v1.json`. This elevated cost drives the AI Manager's prioritization of local production and tether severance.

### Maintenance Crate Requirement

Every CAR-300 deployment must include a **Maintenance Crate** with:
- **Minimum:** 250 kg of Tier 3 spares
- **Purpose:** Survival during transition to Phase 2 before local ISRU can produce replacements
- **Currency impact:** Consumes Earth-funded maintenance budget; each crate depletes the tether buffer

### Strategic Goal: Tether Severance

The AI Manager's primary long-term objective is to **decrease the USD Import Ratio toward zero** by transitioning as many Tier 2/3 requirements to local Tier 1 ISRU production before the initial Earth-funded maintenance crate is exhausted. Complete severance means:
- Zero USD imports — all components sourced via Tier 1 (ISRU) or Tier 2 (Sol trade)
- Full settlement self-sufficiency independent of Earth supply chains
- All transactions settled in GCC, not USD

### Tether Severance Progression

```
Phase 1: 100% Tier 3 (USD imports) — Maintenance crate depleting
    ↓
Phase 1.5: Tier 1 ISRU scales up — I-beams, panels, basic structures local
    ↓
Phase 2: Tier 2 Sol trade activates — refined alloys via L1/Depot orbital logistics
    ↓
Phase 3+: Tether Severance complete — Zero USD imports, full GCC economy
```

---

## 4. World-Invariant Deployment Rules

The deployment sequence is **canonical for all worlds**, not just Luna. The following rules apply universally:

| Rule | Detail |
|------|--------|
| Order cannot be reordered | Power/comms before construction; first print always solar array support |
| Equipment names may evolve | The intent (solar farm support as first structure) is fixed, even if item names change |
| Equipment and terminology are mission-specific | Do not classify a passive solar support frame as a rig; the HLT Prototype frame is a component, and its panels connect through a unit port |
| Tether severance is the AI Manager's priority | All ISRU expansion decisions are evaluated against their impact on reducing USD import ratio |

---

*Last verified against: `docs/architecture/isru/README.md` — canonical architecture spec. No runtime enforcement currently exists.*
