# Power Options for Settlements and Homesteads

> **Code Alignment Status:** `DESIGN INTENT`  
> *Last Audited:* 2026-11-04  
> *Audit Summary:* DRAFT from an owner and Gemini brainstorm (2026-11-04), written up by Grok and Qwen. Not yet verified against code or frozen docs. Only points marked ESTABLISHED INTENT were stated by the owner.

**Status**: DIRECTION / OPEN  
**Last Updated**: 2026-11-04  
**Related**: [Fusion Power and Fuel Strategy](fusion_power_and_fuel_strategy.md), [Surface Habitat Options](surface_habitat_options.md), [Settlement Progression and Footholds](../player/settlement_progression_and_footholds.md)

This page is the wiki home for near-term and longer-term power options that unlock different scales of settlement and surface habitat. High continuous power density is the primary gate for comfortable, large-volume habitats (see the thought exercise in [Surface Habitat Options](surface_habitat_options.md)).

Exotic Matter (EM) is currently used by portal and Artificial Wormhole Station (AWS) technology. Other future uses may be possible, but they are not defined and are outside the scope of current power planning. This does not rule them out; revisit them if and when they become a focus. Fusion remains a separate candidate local power technology.

---

## Preferred Near-Term: Orbital Solar / Space-Based Power Beaming

**DIRECTION**

- Orbital solar concentrators or thin-film reflector arrays in suitable high orbit (areostationary or equivalent).
- Energy is collected above the atmosphere and dust, then beamed (microwave or laser) to a surface rectenna near the settlement or homestead.
- Advantages:
  - Continuous or near-continuous supply (no night, far less dust attenuation).
  - Bypasses the reduced solar flux at Mars distance and surface dust accumulation.
  - Scalable; additional orbital assets increase available power without expanding the surface footprint.
  - Uses physics and engineering approaches already studied for terrestrial space-based solar power.
- Enables the high-power homestead package (atmospheric compressors, active HVAC, pool thermal management, large-scale 3D printing, etc.).

**OPEN**
- Exact beam type, rectenna size, and conversion efficiency assumptions.
- Mass and deployment cost of the initial orbital assets.
- Vulnerability to orbital debris, station-keeping, or adversarial interference.
- Whether early footholds can bootstrap with small surface arrays and later upgrade to beamed power.

---

## Surface Solar + Storage

**OPEN / fallback**

- Conventional photovoltaic arrays with battery or other storage.
- Severely limited by:
  - Lower insolation at Mars distance.
  - Dust accumulation and global dust storms.
  - Long nights and seasonal variation.
- Suitable for low-power outposts, sensors, or early temporary modules.
- Insufficient by itself for a large high-power habitat without very large array + storage mass.

---

## Nuclear Options

**OPEN**

- Compact fission reactors (surface or buried).
- Radioisotope thermoelectric generators (RTGs) — useful for low continuous power (rovers, remote stations) but inadequate for habitat-scale loads.
- Fusion — a strategic high-density energy technology for advanced spacecraft and a possible later stationary-power option. It is not a prerequisite for the current Luna precursor fission baseline or the near-term Mars power direction. Craft applications and fuel strategy are documented separately in [Fusion Power and Fuel Strategy](fusion_power_and_fuel_strategy.md).

Nuclear sources remain valuable for baseload or for locations where orbital beaming is impractical, but they are not the preferred first solution for unlocking large surface habitats.

### Recovered long-term energy progression (historical design intent)

A frozen architecture document, `docs/architecture/systems/em_power_shield_tiers.md`, describes a broader technology progression:

- **Fusion-era local power:** fusion is characterized as a reliable, understood source for colonization-scale local loads, including surface cities, factories, and skimmers. The same source explicitly identifies high maintenance and heat-dissipation demands.
- **Exotic Matter (EM):** current design use is in portal and Artificial Wormhole Station (AWS) technology. Older design material also explored possible future applications, including EM-based energy generation, advanced shields or atmospheric-retention systems, tug/vehicle systems, and warp-drive propulsion. These examples are preserved as possible future paths, not current capabilities or selected designs. Their mechanisms, feasibility, costs, and relationship to the current EM supply model are undefined and outside current power-planning scope.

These examples are retained so they can be revisited if the technology and simulation later develop in that direction. They are not being discarded, but they should not be used as assumptions in current settlement, tug, shield, or propulsion planning. Current portal/AWS Exotic Matter requirements remain documented in the relevant wormhole and portal pages.

**Unresolved source conflict:** this page currently treats fusion as a longer-term aspirational option, while the frozen energy-progression document calls fusion reliable and understood in its “early colonization” era. The intended technology-era boundary and availability across different settlements require review. Broader EM applications remain possible future design space, not a current settlement-power model.

### Fusion implementation evidence — OPEN

A targeted repository search found no dedicated settlement fusion-reactor blueprint or operational-data specification. The code's `EnergyManagement::POWER_UNIT_TYPES` includes `fusion_reactor`, but the list is explicitly described in its comment as examples to adjust, not a verified reactor registry. A mega-station assembly validation task recommends a `nuclear_reactor_fusion` unit, and a natural-wormhole-anchor operational-data file includes that unit ID; neither establishes a deployable settlement reactor design.

The tug and propulsion references establish a spacecraft technology direction, not a stationary settlement-reactor specification. See [Fusion Power and Fuel Strategy](fusion_power_and_fuel_strategy.md) for the owner-confirmed advanced-craft role and the distinction between onboard fusion power and direct-fusion propulsion. A deployable stationary fusion plant still requires its own design. Reactor output, fuel cycle, efficiency, thermal rejection, maintenance, specialist components, manufacturing, and operating support remain OPEN. Imported fusion and locally supported fusion must remain distinct capability states in Mars planning.


---

## Power as a Progression Gate

**DIRECTION**

- Early AI footholds can operate on modest power (surface solar + storage, small reactors, or limited beamed power).
- The transition to high-power surface habitats (large domes with full atmospheric plants and gardens; see the thought exercise in the surface habitat page) is gated by the availability of continuous high-density power.
- Once orbital beaming or equivalent is online, the energy constraint relaxes and civil-engineering-scale surface construction becomes practical.

This keeps the early game focused on survival and industrial bootstrap while making the later large-habitat layer feel earned.

---

## Open Questions

- Minimum continuous kilowatts required to support a single high-power homestead versus a multi-homestead dome complex.
- How power is metered, priced, and allocated when multiple players or AI Managers share a beamed-power node.
- Failure and degradation modes (dust on rectenna, orbital asset loss, beam interruption) and required local backup.
- Whether players can eventually own or operate their own orbital power assets.

All specific numbers and ownership models remain **OPEN**.
