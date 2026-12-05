# Small Satellite Platforms

> **Code Alignment Status:** `DESIGN INTENT`
> *Last Updated:* 2026-12-05
> *Page Role:* Owner-confirmed direction for the new small Mk1 GCC-mining and communications satellite. Platform data and runtime capabilities remain subject to review.

## Mk1 platform role — ESTABLISHED INTENT (2026-12-04)

GalaxyGame requires a new, smaller Mk1 satellite platform suitable for GCC mining and communications. The existing generic satellite was determined to be too large for the immediate prototype requirement and is deferred to Mk2; it should not be resized or repurposed as the Mk1 merely to avoid defining the smaller platform.

The new Mk1's primary fit combines GCC mining and communications. The mining satellite needs communications for its own operation and, when deployed appropriately, its communications equipment can also provide relay service. The combined platform therefore may satisfy a relay requirement without a separate dedicated relay satellite, provided the actual deployment and coverage requirements are met.

## Reusable platform and configurations — ESTABLISHED INTENT (2026-12-04)

The Mk1 is intended to be a reusable small platform rather than a one-purpose disposable satellite. Candidate configurations include:

- **GCC mining + communications/relay:** primary combined mission fit;
- **Communications-only:** a communications or relay deployment;
- **Survey:** a survey mission fit;
- **Additional GCC mining:** another mining deployment or configuration.

These are configuration options for a common platform where compatible, not an assumption that every fit has identical hardware. Evaluate existing chassis, mounting interfaces, power, computer, communications, mining, and supporting equipment before proposing new assets.

## Data and implementation boundary

- The platform blueprint defines the host and its interfaces; operational data and installed components define its configuration.
- Reuse and tune existing equipment, mining units, computers, communications hardware, and power components where their interfaces and performance are suitable.
- The oversized generic satellite is not the Mk1 baseline; its future Mk2 role remains separate.
- A recommended fit is a configuration recipe, not free equipment. Each component must be acquired or manufactured, transported, and installed.
- Trace each required capability from the JSON definition through the code that consumes it. Separate data that exists from behavior that is actually implemented.
- Do not invent a new satellite schema or duplicate a component merely because a second platform uses it. Compatibility and mounting requirements still matter.

No specific Mk1 mass, dimensions, power rating, orbit, communications range, mining throughput, or final component list is established by this page. Those values must be verified or researched during the focused data review; do not promote an earlier reported estimate into a specification without confirmation.

## Relationship to HLT Prototype

The HLT Prototype demonstration may deploy a satellite as part of its payload, but the experimental prototype vehicle and the reusable operational Mk1 satellite are distinct design subjects. The prototype mission review identifies what satellite capability its demonstration requires; this page owns the reusable small Mk1 platform's role and configuration direction. The integrated mission-profile test remains in the HLT Prototype Launch workstream.

## Cross-references

- [Unit & Manufacturing Blueprints](unit_and_manufacturing_blueprints.md) — shared equipment, fit, inventory, and build conventions.
- [HLT Prototype Demonstration](hlt_prototype_demonstration.md) — separate experimental vehicle and mission scope.
- [Propulsion Classes & Heavy-Tug Economy](../infrastructure/propulsion_and_heavy_tug_economy.md) — HLT vehicle-family roles.
