# Remote Resource Harvesting — Venus HLT Mk2 and Titan HLT Mk3

**Status:** Reusable mission-family intent; deployment and operating packages require reconciliation.

## Objective

Operate persistent remote harvesting craft that acquire useful atmospheric resources, process what is practical onboard, retain recoverable cargo, and deliver it to a configured receiving depot or facility. The mission objective is reusable; the selected world, site, route, craft fit, and processing capability configure each deployment.

## Generic mission configuration

Every deployment must independently configure:

1. **Launch point** — where the craft and mission begin.
2. **Harvest destination/site** — the world, atmosphere, region, platform, or other operating location.
3. **Return/delivery point** — where cargo is delivered and the craft turns around.

Launch and delivery points may differ. Examples include Earth → Venus → Luna, Earth → Titan → Mars, or depot → harvest site → another depot.

The mission must evaluate world/site composition and availability, then select a craft fit with compatible propulsion, processing, storage, thermal/boiloff, landing or docking, communications, autonomy, and endurance capabilities. Do not assume every world has the same resources or that a Venus craft fit is suitable for Titan.

## Operating lifecycle

Separate the initial deployment from the persistent operating loop.

- **Deployment and qualification:** configure, build/fit, provision, and send the craft to its operating region; validate its ability to harvest and deliver.
- **Repeatable operations:** travel to the harvesting site, assess available resources, harvest, process/store useful cargo, travel to the configured delivery point, unload, exchange resources, refuel as needed, receive robotic inspection/minor service, and repeat.
- **Major maintenance:** send the craft to a shipyard for major repair, upgrade, refit, or replacement. It does not return to its original launch facility after every delivery.

The generic objective is Harvest → Process → Store → Deliver. Depot processing and marketplace activity are separate capabilities; the harvesting mission should not become a complete supply-chain manager.

## HLT Mk2 — Venus

Mk2 is the Venus atmospheric-harvesting fit. It supplies CO₂ to Luna for later methane synthesis and may provide some supplemental N₂. Do not assume Venusian nitrogen meets the full settlement requirement.

Mk2 is introduced after Luna habitation and the start of PSR mining, while Luna development continues. Its work is not gated on completion of the L1 Depot. Carbon feedstock must be available before full lunar methane production can be commissioned, but the harvester must not depend on completed methane production to begin its own operation.

The Venus program establishes the required local operating and support infrastructure first. Once that foothold is available, harvesting craft operate as a persistent Venus-system supply capability rather than repeating a full Earth-to-Venus deployment for every cargo delivery. The initial deployment/qualification mission and the repeatable Venus Harvest Routine are distinct plans over the same harvesting mission family. Local receiving, servicing, and transfer arrangements must be represented as infrastructure and logistics capabilities, not hidden inside the harvest effect.

## HLT Mk3 — Titan

Mk3 is the later Titan harvesting fit. Its deployment and operating plan has two distinct logistics stages; these are not competing route definitions.

**Early Sol stage — Luna supply:** Mk3 supports Luna before the Mars orbital-depot and core cycler loop is operational. The initial deployment establishes the Titan-side harvesting infrastructure and validates the Titan-compatible craft and receiving workflow. Early deliveries can return to Luna, where the mixed-volatile cargo enters Luna receiving storage and the shared Gas Separator / product tank farm.

**Mature Sol stage — Saturn/Titan planetary-system supply:** As Mars orbital depots and the core cycler loop become operational, the Saturn/Titan buildout expands in a manner similar to the Venus industrial buildout: establish the required local infrastructure first, then operate multiple persistent harvesters as a planetary-system supply capability. Cyclers carry harvested gases from the Saturn/Titan system to Mars orbital depots. The harvesters are not individually required to make every long-distance delivery to Mars; the cycler network provides the bulk transport leg.

Titan provides hydrocarbons and N₂, but the exact species mix, onboard processing, cargo allocation, route, and receiving destination must be derived from Titan/world data and the Mk3 blueprint. Do not assume every hydrocarbon is directly usable as methane or that the mixture is a fixed recipe.

Keep Mk3 deployment/first-craft validation distinct from persistent Titan fleet operations. Reuse the generic harvesting workflow with a Titan-compatible fit rather than creating a duplicate mission architecture.

## Depot and shipyard responsibilities

- **Harvester:** acquires, processes/stores cargo, and delivers.
- **Depot:** receives and unloads cargo, separates/stores/processes delivered gases as configured, exchanges resources, refuels, and provides routine service.
- **Logistics craft/tankers:** move materials between surfaces, depots, and facilities.
- **Shipyard:** performs major repair, construction, upgrades, and refits.

## Confirmed package conflicts

- The Titan operations plan hardcodes Luna as both launch and delivery location and assumes Luna LOX refueling. Keep Luna as the current example only; the reusable mission configuration must allow launch point, harvest site, and delivery point to vary independently.
- The Titan plan's methane/nitrogen extraction and methane-plus-LOX propulsion notes must be checked against Titan world/site data and the actual Mk3 blueprint. Treat any stated extraction rates or cargo quantities as unverified until that check is complete.
- The Venus initial deployment plan has a 150-day Venus-to-Luna transit, while the separate routine manifest describes a 90–120 day mission cycle. The full route/cycle definition needs reconciliation; do not silently treat both durations as compatible.

## Current package reconciliation

- The Venus Mk2 plan currently depends on methane-production completion even though Venus CO₂ is a feedstock for that production. Separate installation/readiness from methane commissioning.
- The Venus Harvest Routine plan describes a roughly 90–120 day cycle while one transit phase is listed as 150 days. Reconcile route and duration assumptions.
- The Mk3 deployment and operations plans reference phase files absent from the reviewed snapshot. Map the workflow to the reusable task catalog before creating replacement tasks.
- The task directory under the snapshot is a selected set, not necessarily the full reusable task library. Search the full catalog before authoring duplicates.
