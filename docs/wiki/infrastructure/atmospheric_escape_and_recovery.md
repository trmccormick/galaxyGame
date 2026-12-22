# Atmospheric Escape, Retention & Recovery

> **Code Alignment Status:** `DESIGN INTENT + SOURCE REVIEW`  
> *Last Audited:* 2026-12-09  
> *Audit Summary:* Owner intent is established below; current StarSim/TerraSim implementation has been statically reviewed. Existing behavior is simplified and its production cadence remains unresolved.

> **Wiki section:** Player / Infrastructure · **Status:** design intent — planetary rates and technology effects require game-specific calibration

## ESTABLISHED INTENT (2026-11-10)

Atmospheric escape is a natural loss of planetary material and therefore another part of the game's resource economy. It is not a separate pollution, damage, or mandatory terraforming subsystem. The same gas inventories and composition model used by atmospheric harvesting and transfers should represent natural losses and any recovered material.

All planets can lose atmospheric constituents. The mechanisms and rates depend on the body, its atmosphere, gravity, upper-atmosphere conditions, stellar radiation and wind, and magnetic environment. Earth is not a perfectly closed system simply because it has a global magnetic field. Venus has an induced magnetosphere but no intrinsic global dipole. Mars has no present-day global dipole field and experiences solar-wind interaction as well as photochemical escape.

The gameplay opportunity is to let technology change the balance between:
- atmospheric material naturally escaping to space;
- material retained by the planet;
- material deliberately harvested from the atmosphere or upper atmosphere;
- escaping material intercepted and recovered in space; and
- gases replenished through industrial, geological, or imported sources.

This is an additional resource-harvesting and resource-retention path alongside surface mining, subsurface extraction, ice/volatile harvesting, and conventional atmospheric harvesting. It is optional. It must not become a mandatory progression gate or a fixed technology sequence.

## Planetary reference context

These are scientific context, not runtime constants or prescribed game rates. Escape rates vary with solar activity, season, atmospheric state, measurement method, and which processes are included. Particle counts for different species cannot be compared directly without converting by particle mass. Gross ion outflow is also not always equal to net permanent atmospheric loss because some material can be trapped and later returned.

| Body | Present-day context | Gameplay-relevant distinction |
|---|---|---|
| Earth | Hydrogen escapes; oxygen and other ions also flow out through polar/magnetospheric pathways. Some outflow is trapped or returned, so gross outflow must not be mistaken for net loss. | A strong intrinsic magnetic field changes and often limits direct solar-wind erosion, but does not eliminate atmospheric escape. |
| Venus | Hydrogen escapes through photochemical and ion processes. Oxygen and other heavy ions are also removed through solar-wind interaction with the induced magnetosphere and upper atmosphere. | No intrinsic global dipole; its massive CO₂ atmosphere is not being rapidly stripped away today. Hydrogen/water-related loss and ion escape are more relevant than treating the entire CO₂ inventory as quickly depleted. |
| Mars | Present-day escape includes photochemical neutral escape, ion escape, sputtering, and hydrogen-related processes. MAVEN-based estimates put total present-day loss on the order of 1–2 kg/s, with substantial variation by process and solar conditions. | Its weak present-day global magnetic protection and thin atmosphere make solar-wind-driven loss especially relevant. Historical loss over geological time is much larger than the present-day rate. |

Scientific grounding for these distinctions includes the review *Atmospheric Escape Processes and Planetary Atmospheric Evolution* (2020); MAVEN-based estimates summarized by Jakosky et al., *Loss of the Martian atmosphere to space* (2018); Venus Express ion-escape measurements (Fedorov et al. 2011 and subsequent Venus Express studies); and studies of Earth's polar ion outflow and ion return (Seki et al. 2001; Kislyakova et al. 2020). These references describe real planetary processes, not fixed game balance values.

Historical atmospheric loss must be kept separate from the current rate. For example, estimates that Mars lost at least roughly 0.8 bar of CO₂ over its history do not mean it loses that amount at the present-day rate. Likewise, modeled historical escape from early Earth or Venus should not be applied as a modern constant.

## Technology and harvesting opportunities

Technology may create several approaches. These are options to evaluate based on local conditions, available resources, infrastructure, and expected return; they are not approved fixed recipes.

### 1. Atmospheric retention and shielding

Planetary or orbital infrastructure could reduce some escape mechanisms by changing the body's interaction with stellar wind and energetic particles. An artificial magnetic shield is one proposed example, including concepts positioned upstream near a star–planet Lagrange region.

A shield must not be modeled as a universal switch that stops all atmospheric loss. Its effectiveness depends on field geometry, stellar-wind conditions, ionosphere response, and the escape mechanism. Magnetic fields can also channel energy into ion outflow, so the net effect must be represented conservatively and based on the technology's modeled capability.

### 2. Upper-atmosphere and exosphere harvesting

Specialized orbital or high-altitude equipment could attempt to collect useful atmospheric constituents before they escape. This is distinct from skimming dense lower-atmosphere gas: the accessible material, density, particle charge, collection method, and throughput are different.

Collection should transfer only the mass actually captured into craft or facility inventory. Do not treat all particles observed escaping as readily recoverable, and do not assume capture is energetically or economically worthwhile.

### 3. Orbital interception and recovery

Orbital infrastructure may be able to intercept a fraction of escaping neutral or charged material, process it, and store usable constituents. Magnetic or electrostatic collection is a possible high-technology direction for charged particles. This is speculative engineering and should remain an optional technology path until a credible implementation and cost model are established.

Recovered material becomes inventory at the collecting facility. It does not automatically return to the planet's atmosphere.

### 4. Monitoring and adaptive management

Orbital sensors and atmospheric observations can estimate composition, escape trends, and stellar-weather effects. The AI Manager can use these estimates to compare the value of retention infrastructure, direct harvesting, orbital recovery, replenishment, or importing resources.

The AI Manager should evaluate these as alternative or complementary approaches rather than follow a scripted sequence. A planet with abundant accessible gas may favor conventional atmospheric harvesting; a resource-poor or valuable atmosphere may justify retention or recovery infrastructure.

## Simulation intent

Reuse the existing atmospheric gas model and gas-transfer/accounting paths. This design does not call for a separate atmospheric-loss inventory or particle-by-particle simulation.

At the appropriate simulation interval:
1. Estimate natural loss by relevant gas species using a simplified body/environment profile.
2. Remove that mass from the existing atmospheric gas quantities.
3. Apply any supported retention technology as a modifier to the relevant loss mechanisms, not as an arbitrary global percentage applied to every gas.
4. If a harvesting facility captures material, transfer the captured mass into its existing storage/inventory path and account for collection efficiency and operating cost.
5. Let the existing composition, pressure, and atmospheric calculations reflect the changed gas quantities.

Keep the model proportionate to gameplay importance. A periodic aggregate adjustment is sufficient; detailed plasma physics, individual particle tracking, and high-frequency atmospheric fluid dynamics are out of scope. Solar activity may modulate losses at a coarse level if the simulation already represents or can reasonably expose that environmental input.

Local operational emissions and natural escape are separate causes that affect the same atmosphere. Emissions add gas where released; natural escape removes gas from the planetary atmosphere. Recovered escaping material goes to facility inventory. Do not assume instantaneous planet-wide mixing unless that is how the existing atmosphere model works.

## Open implementation questions

- Which atmospheric gas quantities and update methods are authoritative in the current code?
- Does the active simulation already model any atmospheric escape, stellar-wind forcing, magnetic protection, or return of escaping ions?
- What is the smallest useful species-dependent loss model supported by current body and star data?
- Which technology effects can be represented with existing properties or infrastructure capabilities?
- Can an existing harvester/storage/transfer path represent upper-atmosphere or exosphere recovery without creating a parallel inventory system?
- What simulation interval and rate calibration keep the effect meaningful without making it computationally expensive?

Do not invent fixed loss rates or technology effectiveness values to close these questions. Treat scientific measurements as calibration references, not direct game constants. Any implementation should be checked against current code and tested for constituent mass balance, stable long-term behavior, and technology effects.

## Related wiki pages

- [Atmospheric harvesting](atmospheric_harvesting.md) — conventional harvesting from planetary atmospheres.
- [Skimmers & mixed volatiles](../logistics/skimmer_and_mixed_volatiles.md) — atmospheric intake, processing, exhaust, and gas cargo accounting.
- [Terraforming options](terraforming_options.md) — planetary atmosphere development and alternative terraforming approaches.


## Source review — current implementation and design gaps — 2026-12-09

The following is a static source review of the current implementation. It updates the implementation questions above; it does not replace the established gameplay intent or approve new rates.

### What exists now

- `TerraSim::AtmosphereSimulationService#simulate_atmospheric_loss` already removes mass from the existing per-gas atmospheric inventory. The August 2 task's original claim that no loss mechanism existed is stale.
- The runtime calculation uses a binary `has_magnetosphere` gate. When the flag is true, `calculate_solar_wind_factor` returns `0.00001`, and the loss method skips values at or below that threshold. In practice, that means this path applies no loss for a flagged body; it does not represent partial protection.
- Without the flag, the runtime factor uses inverse-square scaling from the first recorded stellar distance, with a fallback when distance is unavailable. It then applies fixed gas-name multipliers (H₂, He, N₂, O₂, Ar, CO₂, H₂O, CH₄; unknown gases default to the CO₂-like factor).
- The gas masses and aggregate atmospheric mass are updated with `update_columns`. This avoids callbacks, but the path does not refresh gas percentage/ppm fields through the normal removal path, and it does not recalculate pressure in the same method.
- The `days` argument accepted by `AtmosphereSimulationService#simulate(days = 1)` is not used to scale atmospheric loss or the other operations in that service. Therefore the configured loss is currently per service invocation, not a verified per-day or per-year rate.
- `StarSim::AtmosphereGeneratorService` has a separate generation-time escape approximation. It estimates thermal escape and adjusts H₂ and He percentages using magnetosphere strength; it does not model the same per-species runtime mass-loss path.
- The StarSim magnetosphere calculation and the completed parent-influence work are generation-time heuristics. The parent influence is a static bonus for qualifying moons, not an orbital-position- or time-varying model of a parent's magnetosphere.
- The source tree contains multiple TerraSim update paths. The production game-time review has not yet established a single regular cadence for planetary simulation. A service implementation must not be mistaken for proof that every body receives a predictable atmospheric-loss tick.

- The April 17, 2026 `Atmospheric Evaluator` task proposed a separate `AtmosphericEvaluatorService` for retention metrics and seasonal/dust-storm triggers, but the current source tree has no such service file. The existing runtime loss path remains `TerraSim::AtmosphereSimulationService#simulate_atmospheric_loss`; the StarSim generator has a separate generation-time approximation. The old task's proposed service and event integration were not implemented and should not be treated as an existing subsystem or duplicated without a fresh design review.

See [Atmosphere Gas Inventories & Evolution](../technical/atmosphere_gas_inventories_and_evolution.md) for the detailed source and orchestration audit, and [TerraSim](../technical/terrasim.md) for the unresolved elapsed-time contract.

### Design implications and options

1. **Keep the current aggregate approach as the game-scale foundation.** It already uses the authoritative gas records and can remain a periodic, per-species mass adjustment. First establish when it runs and what elapsed interval one invocation represents.
2. **Do not treat magnetosphere presence as a universal on/off atmospheric-retention switch.** A magnetic environment can alter solar-wind-driven escape, but thermal, photochemical, and other loss mechanisms continue. Venus's induced magnetosphere is not equivalent to Earth's intrinsic dipole; Mars's historical loss is not its present-day rate.
3. **If refinement is justified, separate broad loss mechanisms rather than adding arbitrary per-gas constants.** A small number of game-scale mechanism groups could distinguish thermal/light-species escape from stellar-wind/ion processes. Body gravity, upper-atmosphere temperature/composition, stellar environment, and intrinsic/induced/parent magnetic context should influence only the mechanisms they plausibly affect. Do not implement this until the data and gameplay use are clear.
4. **Keep historical evolution separate from present-day loss.** For catalog/reference bodies, current observed atmosphere and known historical evidence should seed the world. If a scenario needs an evolving history, use coarse, evidence-based epochs or milestones; do not apply a present-day escape rate across geological time.
5. **Keep recovery optional and inventory-compatible.** Upper-atmosphere/exosphere capture or orbital interception should transfer only captured material into existing facility/craft storage. It should not create a parallel atmospheric inventory or become a mandatory progression gate.

### Review questions retained

- What is the authoritative production simulation cadence for atmosphere updates, and how should elapsed game time scale loss?
- Should the next bounded work be a code/accounting/cadence verification of the existing heuristic, or a design proposal for a small mechanism-based refinement? Do not assume the latter is required.
- Which gas percentage/ppm consumers need immediate refresh after loss, and should pressure be recalculated in the same update or in a coordinated later stage?
- Which current gameplay decisions actually consume atmospheric retention/loss outcomes beyond environmental state and AI world-state inputs?
- What is the smallest useful treatment of induced and parent magnetic environments without pretending to model detailed magnetospheric geometry?

No rates, technology effectiveness values, or implementation changes are approved by this review.
