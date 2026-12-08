# Luna Supplies and Propellant

**Status:** Current supporting mission intent; detailed packages require reconciliation.

## Objective

Keep the Luna settlement supplied while transitioning from Earth-imported consumables and propellants toward local production. The supporting missions establish delivery, storage, processing, and export capabilities; they are not one monolithic mission and do not replace the settlement-establishment missions.

## Mission components

### Luna Landing Tanker

Deliver initial Earth-origin methane and establish compatible surface storage and transfer support. Early Luna operations must not assume that local methane is already available. The tanker supports the import bridge and compatible HLT operations.

The existing plan includes tanker landing, fuel-depot preparation, methane offload, LOX storage/transfer interfaces, and fuel-quality checks. Treat the detailed equipment list, quantities, and sequence as draft data to reconcile against the current settlement and tanker hardware.

### Hydrolox Production

Establish the equipment and industrial chain required to produce propellant-grade liquid hydrogen and liquid oxygen (LH₂/LOX) from PSR-water-derived H₂/O₂. This becomes possible after the First Human Mission begins PSR mining and the water-processing/electrolysis feedstock path is available.

The complete production chain must account for conditioning, liquefaction, cryogenic storage, transfer, power, thermal management, and maintenance. Do not infer that water availability alone means propellant-grade hydrolox production is operational.

Hydrolox is intended for suitable Luna-built material-transport capability working with mass-driver infrastructure to move lunar-produced materials toward L1. It is not the default propellant for every spacecraft and does not replace methane for HLT harvesting operations.

### Luna Supplies + Methane Production

Install and commission the equipment needed for local methane production, including the Sabatier processing capability. Full production requires both carbon feedstock (delivered CO₂/appropriate carbon source) and hydrogen derived from PSR water.

Venus HLT Mk2 supplies CO₂ and some supplemental N₂. Venusian N₂ must not be assumed to satisfy the settlement's full nitrogen requirement. The Sabatier relationship is:

`CO₂ + 4H₂ → CH₄ + 2H₂O`

Equipment installation/readiness may precede feedstock availability. Do not make Venus harvesting depend on completed methane production: that is a circular dependency. Separate facility deployment, feedstock delivery, commissioning, and steady production in the structured plan.

### Earth Tanker Contingency

Provide imported methane when local production, storage, or delivery cannot meet demand. This is a conditional fallback selected by the AI Manager based on supply, demand, reserves, timing, and cost—not a fixed recurring mission that must always run.

## Two distinct propellant systems

| System | Feedstock path | Primary role |
|---|---|---|
| Methane (CH₄) | Venus-derived CO₂ + PSR-water-derived H₂ through Sabatier; Earth imports cover early needs and shortfalls | Compatible HLT harvesting and other methane-capable craft |
| Hydrolox (LH₂/LOX) | PSR water → electrolysis → H₂/O₂ → conditioning and liquefaction | Suitable Luna-built export/material transport working with mass drivers |

These systems are separate and can develop concurrently after their respective feedstock and equipment dependencies are satisfied. Do not merge them into a single fuel-production mission or assume one propulsion type fits every vehicle.

## Operating and economic intent

Earth exports cover deficits at a cost. Local production should reduce import dependence when the required feedstocks and industrial capacity exist. Depot and tanker logistics move gases and propellants between facilities; inventory and production rates must be derived from actual capacity and demand rather than invented in the guide.

## Open reconciliation

- Resolve the existing Venus Mk2 ↔ methane production circular dependency by separating installation/readiness from methane commissioning.
- Verify tanker offload and routine refueling against the actual surface/orbital location and craft operating model.
- Verify that hydrolox production, lunar export craft, and mass-driver plans are represented as distinct but coordinated capabilities.
- Do not import unverified engine specifications, mass, throughput, or production rates from older planning prompts.
