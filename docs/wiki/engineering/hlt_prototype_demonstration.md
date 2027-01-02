# HLT Prototype Demonstration

> **Code Alignment Status:** `DESIGN INTENT`
> *Last Updated:* 2026-12-22
> *Page Role:* Owner-confirmed scope and design boundary for the experimental HLT Prototype demonstration. This page does not define the operational HLT Mk1 or the full Luna precursor program.

## Purpose and scope — ESTABLISHED INTENT (2026-12-04)

The HLT Prototype is an experimental technology-demonstration vehicle. It is separate from the operational HLT Mk1 and is not the first vehicle of the operational Mk1 fleet. The immediate work target is the HLT Prototype demonstration mission only, not the complete Luna precursor run.

The core HLT Prototype hardware concept has been designed. The RS-100 modular craft chassis and its optional microwave-sintering attachment are separate unfinished equipment design work; they must not be treated as part of the completed core design. The task is to finish and reconcile the prototype's materials, templates, blueprints, operational data, variants, and fittings, then inspect the existing code against those concrete requirements. Reuse and tune existing assets wherever possible. Identify genuinely missing capabilities and make only the code changes demonstrated to be necessary; do not rebuild systems that already support the required behavior. A bug fix or passing test is not an end in itself: prioritize defects that block this demonstration or a required simulation capability, and validate the real mission path through observable game-state effects. Record unrelated defects for later instead of expanding the prototype scope.

## Deployment gate and scope control

The prototype is a directed scenario and the first end-to-end operational demonstration. The Rake task is a controlled simulation/test harness for establishing and validating the real deployed entities; it must not substitute mock entities or hide missing runtime behavior. The complete demonstrator also includes the AI Manager operational loop after the satellite, landed base, robots, and supporting equipment are available. Keep the deployment harness and the subsequent AI-managed operations distinct as stages, but treat both as part of the prototype's overall acceptance objective.

The AI Manager must be able to consume status reports from the Luna base, assess the reported state, assign or adjust work for deployed robots, and evaluate subsequent reports. The communications path matters: a report being generated at Luna, transmitted through the lunar-orbit satellite, received on Earth, and consumed by the AI Manager are separate observable events. Do not model this as instantaneous delivery or treat a local log message as proof of successful remote communication.

The Rake is gated on the required equipment blueprints and operational data being complete and reconciled with the selected manifest. Manifest entries, task affinities, or placeholder records are not substitutes for actual blueprint definitions. The relevant equipment naming pass must settle before dependent manifest and mission references are finalized. Confirm the fit inputs needed by the Rake before beginning integration.

Do not start the Rake early by mocking missing hardware or inventing temporary identifiers. If a required blueprint or runtime capability is missing, record the specific blocker and return it to the owner for prioritization. Do not automatically create or dispatch adjacent repair tasks.

The owner selects when Phase 03 becomes the next work item. Agent availability alone does not advance the prototype or authorize parallel work. The project-wide work-selection policy and current gates are recorded in [Status and Gaps](../status_and_gaps.md#development-work-selection-and-deployment-gates).

## Owner-established demonstration mission sequence (2027-01-02)

The HLT Prototype is the lunar landing craft for this demonstration. The mission does not begin with the HLT already in lunar orbit and does not use a separate vehicle to deliver it there. Represent the sequence through the currently supported simulation path, simplifying flight mechanics where necessary without inventing unsupported orbital or propulsion behavior:

1. **Launch from Cape Canaveral.** Create/track the HLT Prototype at Cape Canaveral with its approved demonstration payload, including the small GCC-mining/communications satellite intended for release.
2. **Travel to Luna and enter lunar orbit.** Track the HLT's outbound journey and lunar-orbit insertion with honest craft, location, and mission-state evidence.
3. **Release the satellite in lunar orbit.** The satellite becomes a separate orbital craft; its operating and communications state should be independently observable.
4. **Descend and land the HLT.** After satellite release, the HLT descends to and lands at the designated lunar location.
5. **Initialize the named settlement and hand over cargo.** Establish the settlement at the landed location and make the HLT's landed cargo available through the correct settlement inventory path.
6. **Hand operational control to the AI Manager.** The finite bootstrap ends after landing, settlement initialization, and cargo handoff. The AI Manager owns subsequent equipment deployment and robot operations; the bootstrap must not pre-deploy the surface payload or build out the settlement.

This sequence is established owner direction, not an open A/B/C flight-profile choice.

## Work order

1. Establish the intended equipment manifest and deployment sequence.
2. Reconcile the manifest's equipment identifiers and counts with current blueprints and operational data.
3. Determine whether the equipment's mass and packed dimensions fit the proposed HLT Prototype craft, including its payload capacity, cargo envelope, and mounting/port constraints.
4. Record conflicting, missing, or incomplete equipment data as deferred follow-up work; do not turn the manifest review into a redesign of the equipment.
5. Once the intended fit is established, inspect the deployment and landing capabilities required by the demonstration.
6. Inspect the current implementation against the concrete manifest and fit requirements, then record the smallest set of actual data and code gaps.
7. Validate the integrated demonstration through the dedicated HLT Prototype mission-profile test/workstream.

This is a practical dependency order for the prototype work, not a global schedule for Luna development or all GalaxyGame work.

## Reuse and implementation boundary

- Prefer existing blueprints, operational-data patterns, inventory items, lookup services, build/assembly paths, and deployment behavior.
- Existing records and code are evidence to inspect, not proof that every desired behavior is already implemented correctly.
- A mission description or Rake task states the desired outcome and validation target; it does not, by itself, establish the exact hardware specification.
- A recommended fit is a configuration recipe, not free equipment. Components must still be acquired or manufactured, transported, and installed through the game's normal systems.
- Do not invent a new spacecraft/equipment architecture or introduce bespoke simulation behavior without evidence that the existing patterns cannot support the demonstration.
- Keep the simulation at GalaxyGame's intended game scale. Use credible, sourced or defensibly estimated engineering values without turning the prototype into a complete real-world spacecraft design exercise.
- For this manifest pass, mass and physical dimensions are the decision focus. Record power, battery, mobility, control, thermal, and other operating-data issues for later work; do not redesign or repair those systems as part of cargo selection.

## Explicit exclusions

- **Operational HLT Mk1:** a separate vehicle for the subsequent Luna buildup precursor missions.
- **HLT Mk2:** the later Venus-harvesting program.
- **HLT Mk3:** the later Titan-harvesting program.
- **Full Luna precursor run:** not part of the immediate prototype demonstration scope.
- Broader settlement thermal-management design, general satellite architecture, and unrelated mission programs are outside this page unless a specific prototype requirement demonstrates a dependency.

For the operational HLT family and later marks, see [Propulsion Classes & Heavy-Tug Economy](../infrastructure/propulsion_and_heavy_tug_economy.md). For the broader Luna precursor sequence, see [Precursor Mission Deployment](../technical/precursor_mission_deployment.md); that page does not expand the scope of this demonstration.

## Craft capabilities, manufacture, ownership, and operation (owner-confirmed 2026-12-12)

Craft behavior is capability-driven, not craft-class-driven. The game should determine whether a craft can perform an operation from its available capabilities, installed equipment, resources, condition, and current operational state—not from a special workflow hardcoded for a particular craft class. Operations such as rendezvous, docking, cargo transfer, landing, surface delivery, and unit deployment are distinct capabilities or operations with their own requirements. A craft may perform an operation when it satisfies those requirements; its class name alone must neither grant nor prohibit the behavior.

Deployment must therefore be reusable across craft that possess the necessary capabilities. Do not make a craft-specific method such as `HeavyLander#deploy_units` the canonical deployment architecture. The existing `heavy_lander.rb` implementation is not an authoritative design reference for GalaxyGame's intended craft model; inspect it only when tracing obsolete assumptions or existing dependencies that need to be replaced. Do not repair or reuse it as the default deployment solution.

The identity and economic relationships of a craft are also independent:

- **Manufacturer / producer:** the organization that designs or builds the craft.
- **Owner:** the organization or person that owns the asset; ownership may change through purchase or transfer.
- **Operator:** the organization or person responsible for operating it; this may differ from the owner where the game supports that arrangement.
- **Home base:** the location where it is normally based, maintained, or supplied.
- **Capabilities and installed equipment:** determine what operations it can perform.
- **Mission assignment:** determines what it is currently tasked to do.

A craft's manufacturer does not permanently determine its owner, operator, route, or mission. For example, LDC may build a hydrolox transport primarily intended for Luna-to-L1 and Luna-orbit logistics and initially own and operate it. AstroLift or another organization may later purchase that same LDC-built craft and operate it in its own fleet. Conversely, LDC may purchase and operate an AstroLift-built HLT. Neither purchase changes the craft's manufacturer or its underlying capabilities.

The LDC hydrolox transport's primary economic role is the recurring two-way logistics connection between Luna and L1: carrying lunar-produced cargo to the L1 depot and bringing Earth-delivered cargo from the depot back to Luna. This is not limited to one-time delivery of L1 station construction materials. Its primary route and home base describe its intended fleet role, not a hard restriction preventing assignment to another location when its capabilities and mission requirements permit.

These distinctions should be represented separately in the game model. Do not encode manufacturer as owner, owner as operator, a craft class as a capability, or a primary route as an immutable travel restriction.

## Operational demonstrator and observable simulation (owner-confirmed 2026-12-12)

The HLT Prototype is intended to prove a functioning remote operation, not merely that a craft or cargo record can be placed at Luna. The demonstration has three connected operational stages:

1. **Orbital satellite operation:** deploy the small GCC-mining/communications satellite into its intended lunar orbit and verify that it is operating. Its orbital position and state must be represented by actual simulation data. It provides the communications path between the Luna base and Earth for this demonstration.
2. **Luna base establishment:** land the HLT Prototype at the intended surface location, establish or select the settlement there, and deploy the approved robots and support equipment through real application paths. Verify that deployed equipment exists as active, correctly located and associated game entities—not merely as manifest entries or copied inventory rows.
3. **AI Manager operation:** the Earth-side AI Manager receives and reads status reports from the Luna base, assesses the base and robot state, assigns or adjusts robot tasks, and observes the resulting reports. The prototype should demonstrate a working feedback loop between remote assets and the AI Manager.

The mission is successful only when the deployed assets can perform their intended sample operations and their results can be observed. For the initial surface sequence, preserve the approved SMR-500 survey, CAR-300 site-preparation, and subsequent SMR-500 lava-tube survey/mapping roles. Do not expand this into the full Luna precursor program.

### Communications and report evidence

The first validation surface is application logs, but logs must reflect real state transitions and message handling. Use distinguishable events for at least:

- base report created/generated;
- report queued or prepared for transmission;
- report transmitted through the satellite communications path;
- report received at Earth;
- report made available to and consumed by the AI Manager;
- AI Manager assessment or task decision recorded;
- resulting command/assignment delivered to the base or robot;
- robot task started, progressed, completed, or failed;
- subsequent base report reflecting the outcome.

These are separate stages. A generated report is not proof of transmission; transmission is not proof of Earth receipt; receipt is not proof of AI Manager consumption. Preserve the project's distance-dependent, light-speed/store-forward communications intent. Report freshness, delivery state, source, destination, and relevant timestamps should be observable. Do not make the path instantaneous merely to simplify the prototype.

### API and UI as part of the demonstrator

The GalaxyGame application is the authoritative source of simulation state and events. The API should expose the actual persisted operational data needed by galaxy-game-ui, rather than requiring the UI to invent or independently simulate mission activity. The API and UI work should be derived from the real deployed base and its operating/reporting behavior; do not freeze an API schema around mock fixtures before the source data is understood.

At minimum, the eventual API/UI integration needs to make available:

- current asset and settlement state, identity, type, and associations;
- orbital position/state for the satellite, with the reference frame, epoch, units, and orbital data needed to render its position correctly;
- surface position/location for the settlement, HLT, robots, and deployed equipment;
- operational state and robot task progress/results;
- communication/report lifecycle and report contents or summaries;
- AI Manager assessments, decisions, and assignments;
- timestamped event history, separate from current-state snapshots.

The Space Operations experience has complementary spatial views:

- **Orbital view:** show the satellite in its actual orbit around Luna and its current reported position/state. Use authoritative simulation orbital data; the UI must not invent physical orbital geometry.
- **Surface view:** show the settlement at its actual surface location and mark the HLT, robots, and deployed assets at their actual reported positions. As the settlement develops and robots move, the view should reflect those state changes.
- **Operational scrollers:** first display verified structured events in application logs, then expose the same event stream through the API for UI scrollers. The UI is a presentation of simulation events and state, not a second source of game behavior.

Current mock/fixture data in galaxy-game-ui remains useful for visual development, but it must be clearly distinguished from live GalaxyGame data. The API contract and integration sequence should be reviewed as a separate work package after the required simulation state and event sources have been identified.

### Prototype acceptance evidence

The integrated demonstration should be able to prove, using persisted state and traceable events, that:

- the satellite is deployed in lunar orbit and its operating/communications state is observable;
- the HLT has landed at the intended Luna surface location;
- the settlement exists at that location and deployed robots/equipment are active, correctly associated, and spatially located;
- at least the selected sample robot tasks actually execute and produce their expected persisted effects;
- a base status report is generated, transmitted through the satellite path, received on Earth, and consumed by the AI Manager;
- the AI Manager makes an observable operational decision or assignment based on received status;
- the subsequent robot activity and base report can be traced back through the same event/state chain;
- the API can expose the authoritative state and events needed for the orbital, surface, and scroller views.

Do not claim the full demonstrator is complete because a Rake prints success, an asset appears in inventory, a report is locally generated, or a UI fixture renders. Each stage needs evidence from its actual application path.

## Manifest review — historical working draft and current correction (2026-12-22)

The latest Claude working copy located in the session handoff is `hlt_prototype_manifest_v2`, version `2.3`. It describes a limited Phase 03 demonstration payload. The earlier draft count of 10 inventory entries representing 14 physical units included a Surface Preparation Unit Mk1 placeholder; that placeholder is not a built asset and is excluded from the corrected deployable list below (**9 inventory entries representing 13 physical units**):

| Item | Quantity | Demonstration role |
|---|---:|---|
| GCC mining/communications satellite Mk1 | 1 | Early orbital GCC generation and communications; deployed before the lunar landing portion |
| CAR-300 deployment robot | 2 | Landing-area preparation and deployment support |
| Surface communications relay Mk1 | 1 | Local communications support for robots and equipment |
| Robot charging port Mk1 | 1 | Charging interface for deployed robots |
| SMR-500 surveyor Mk1 | 1 | Landing-site survey and subsequent lava-tube exploration/mapping |
| Radioisotope thermoelectric generator | 1 | Continuous baseline power |
| Planetary umbilical hub | 1 | Distributes RTG power to the charging port and connected surface equipment |
| Solar support frame (passive component) | 1 | Physical frame with four panel mounting points; not a unit, module, or rig |
| Standard Mk1 solar panel | 4 | Separate power-generating panels mounted to the frame and electrically connected to the HLT |

The corrected deployable list above has 9 entries and 13 physical units: 9 distinct line items with the CAR-300 ×2 and solar panel ×4 quantities. The former Surface Preparation Unit Mk1/LSPU entry was only a placeholder; no such equipment was built or implemented. The current direction is an RS-100 modular craft chassis with microwave sintering as one optional attachment. Neither the RS-100 nor that attachment is complete or included as deployable manifest inventory. If landing-pad sintering remains in the demonstration scope, the RS-100 chassis and optional attachment must be designed, implemented, and integrated before that phase. The satellite is deployed before the lunar landing/deployment portion; the mission fit review must therefore distinguish initial launch mass from the mass retained by the HLT after satellite release and from the equipment later deployed on Luna. The v2.3 file is a Claude working artifact; confirm that this is the current local JSON before treating it as the active manifest.

### Solar support frame and panels — established design intent

The solar support frame is a **passive physical component**, not a unit, module, or rig. It has four mounting points and no active behavior or operational data of its own. The four standard Mk1 solar panels are separate power-generating equipment; they are not built into the frame.

The CAR robots perform the field installation: they mount the frame to the craft, attach the four panels to its mounting points, connect the panels electrically in series or parallel as appropriate for the craft's electrical requirements, and connect the resulting panel output to the craft through a **unit port**. This is an electrical connection to the craft, not a rig-port installation. Do not classify the frame itself as a rig or describe the panels as connected through a rig port.

The panels and supporting materials are reusable. After landing, the panels may continue supporting the HLT or a CAR-mounted system as needed while permanent settlement power infrastructure is being established. Recovered panels and compatible components may be reused, and equivalent support arrangements may be built or reconfigured using recycled materials and locally harvested materials where suitable. The frame remains a passive component; the robots perform the rigging, mounting, wiring, and connection work.

### Prototype HLT as initial Luna infrastructure — established design intent

After landing, the prototype HLT is intended to remain in service as an early operational base rather than being immediately dismantled or treated as a disposable lander. Its built-in tanks provide initial resource-storage capacity for the first harvesters before the permanent tank farm has been constructed. Its built-in solar power, optional solar expansion, tanks, and other equipment available in the early deployment support this initial setup. This gives harvesting operations somewhere to deliver and store resources while the settlement's permanent infrastructure is still being built.

The prototype's equipment can later be transferred, repurposed, recovered, or reused as the tank farm and other settlement infrastructure come online. The prototype therefore bridges the gap between the first landing and the establishment of permanent Luna facilities.

### Lunar-night standby and robot refuge — established design intent

During lunar daylight, CAR robots carry out deployment, installation, harvesting support, maintenance, and construction work. Before lunar night, they return to the HLT and enter sleep mode there. They are not expected to continue working during the lunar night.

The RTG provides **baseline survival/standby power only** during this period: enough to keep the robots' batteries warm and maintain the HLT's minimal essential systems. It is not intended to power active robot work or full HLT operations through the night. Solar generation supports daytime operation; the RTG allows the prototype and its sheltered robots to survive the night in a reduced-power state.

The detailed power budget and electrical sizing are being worked out separately. This page records the intended operating behavior and does not replace or pre-empt that engineering work.

### Relationship to the generic NPC settlement manifests

The three NPC base-deployment manifest iterations are the reference for the generic, world-agnostic settlement deployment plan that evolved from the original Luna work. Their common robotic core is CAR-300 ×2, SMR-500 ×1, and HRV-400 ×1. That baseline is intended to adapt to other worlds, including Mars, using planetary/site data.

The Prototype manifest includes the two CAR-300s and one SMR-500. The SMR-500 first surveys the landing area and identifies the preferred landing-pad location; after the CAR-300s prepare the site, it continues into the lava tube to explore and map it for later settlement planning. The HRV-400 resource harvester is not required for this demonstration payload, and no RH-family rover is part of the Prototype robot core or required for this demonstration. Do not copy the full NPC settlement inventory onto the Prototype. The RH family remains a separate surface-operations integration effort; its runtime class, equipment fit, and production behavior are not established by this Prototype manifest.

### Manifest identity and craft-fit checks

The manifest's `craft.id` currently remains `hlt_prototype_mk1` pending confirmation against the craft blueprint/registry. Do not silently treat that identifier as proof that the HLT Prototype is the operational HLT Mk1. Its metadata `pattern_class` correctly identifies the Phase 03 demonstrator.

The manifest does not establish a verified payload mass or fit. The old 800 kg profile value is stale/unverified and must not be used as an authoritative payload limit. The fit review must inspect the current HLT Prototype blueprint/variant and record:

- each manifest item's verified blueprint mass and packed dimensions, with quantity and subtotal;
- missing values and disagreements between blueprint and operational data, without choosing an arbitrary winner;
- total initial carried mass, mass after the satellite is released, and the retained/deployed equipment mass by mission stage;
- the HLT's verified payload-mass limit, cargo/stowage envelope, and relevant internal/external mounting ports;
- whether each item fits individually and whether the complete load fits by mass and physical envelope;
- which conclusions are confirmed, provisional, or blocked by missing/conflicting source data.

Use packed/stowed dimensions for cargo fit and deployed dimensions only for deployment/site-clearance considerations. Do not assume a total payload-mass check alone proves that the load physically fits.


### Prototype hull blueprint — incomplete working draft (Claude handoff, 2026-12-08)

Claude reports that a working copy of `heavy_lift_transport_prototype_bp.json` was drafted from the earlier HLT/Starship blueprint. The draft keeps the copied blueprint's 163,000 kg empty-mass value, leaves payload capacity and internal ports unchanged, increases external unit ports from 1 to 5, and adds compatible-unit references for the landing legs, landing radar, navigation unit, and power distribution unit. It also adds an `external_equipment_mounts` description, but Claude reports that the current code does not read that list. The earlier draft's rig-port count was zero. That is consistent with the clarified design: the passive frame is a component, and the panels connect through a unit port, not a rig port.

These are handoff-reported draft details, not independently verified current repository/local JSON facts. The actual working blueprint and all referenced item files must be inspected before a fit conclusion is made.

Open hull/fitting questions from that handoff:

- The passive solar support frame and the four separate solar panels must be represented according to their distinct classifications. Do not create or refer to a solar expansion unit merely to represent the frame; verify the actual component and panel records before updating compatible-item references.
- Claude found no `landing_radar` blueprint.
- It is unknown whether the 163,000 kg empty-mass figure already includes the reported 16,500 kg landing-leg mass. Avoid double-counting or omitting the legs until the source is checked.
- The modules list was left pending the decision about original item identifiers.
- Claude requested the output of a local `find` command to enumerate the actual engine, tank, navigation, power, landing-control, landing-gear, and cargo-management files. That output was not provided in the handoff, so the Prototype fit audit stopped before the complete equipment fit could be checked.
- The manifest still uses `craft.id: hlt_prototype_mk1`; confirm it against the actual prototype blueprint ID and registry. Do not infer that it is the operational HLT Mk1.

**Landing-leg identifier correction:** A later owner-confirmed review note establishes the intended inventory item identifier as singular `retractable_landing_leg`, quantity 3. Do not copy Claude's plural `retractable_landing_legs` or the v2.3 manifest's `landing_gear_system` wording as an approved item ID. The three legs are craft hardware, not cargo payload. Reconcile the blueprint/fit references to the owner-confirmed singular ID when the relevant local files are reviewed.

The hull's 5 external unit ports are a draft allocation, not a verified fit. The passive solar frame's physical mounting is separate from the panels' electrical connection through a unit port; do not allocate a rig port for the solar arrangement. Confirm the actual component IDs, mount types, port semantics, and mass accounting before treating the draft allocation as authoritative. The external-mount list is documentation only unless the runtime is shown to consume it.

### Deferred operational-data and runtime findings from Claude's handoff

These are not part of the manifest mass/dimension repair, but they may block a later integrated Rake test:

- The robot model is a specialized `Units::BaseUnit` and the creation path reportedly requires `mobility_type` in robot operational data. Claude's read-only inspection found that CAR-300 and SMR-500 lack it. Claude did not run tests, so treat the resulting unpack/deployment failure as a code-path risk to verify, not a reproduced test result.
- The robot template v1.1 parses; the older v1.0 template contains a `//` comment and is invalid JSON. Claude proposed a later template revision with physical properties, stowed mass/volume, mobility, and battery fields. No template redesign is authorized in the current manifest-fit task.
- The charging component Claude found is named `charging_ports_module`, not the manifest's `robot_charging_port_mk1`. The reported operational-data file has four power-output ports but a zero charge rate in every mode and contains a `//` comment that makes it invalid JSON. This is a component identity/data issue to reconcile later, not a reason to redesign batteries tonight.
- Claude reports that the craft charging dock methods are on `Craft::Transport::HeavyLander`, while the Prototype currently maps to `BaseCraft`; therefore the intended robot charging path may not be available on the Prototype. This was code inspection only, not a runtime test.

Keep these as bounded follow-up risks. The current work remains manifest composition and craft fit; do not fix robot runtime, mobility, batteries, charging, or craft inheritance as part of this pass.

### Robot data discrepancies — deferred, not part of manifest repair

The CAR-300 and SMR-500 files contain data-quality issues that affect confidence in their mass/dimension entries. Record them so a later focused task can reconcile the robot data; do not redesign or repair the robots as part of the manifest/fit pass.

- **CAR-300:** its blueprint lists 3.5 × 1.8 × 4.2 m and 4,500 kg, while its operational data lists 2.1 × 1.2 × 2.0 m and 1,200 kg. The difference is material to cargo planning. The operational record also has duplicate top-level `interfaces` keys and a zero battery capacity despite other battery-life/power fields. For this pass, flag the physical-data conflict and leave battery/schema repair deferred.
- **SMR-500:** its blueprint is missing physical properties, while its operational data lists 1.5 × 1.2 × 1.0 m and 180 kg. Mobility and some battery/recharge details are also absent. Use the available operational values only as provisional references and mark the blueprint gap; do not fill it in during this pass.

These discrepancies mean the final fit conclusion may be provisional or blocked for the robot entries. That is acceptable: report what is known, show the effect of the conflicting values where useful, and create a later bounded follow-up rather than expanding tonight's work into robot or battery redesign.

The manifest explicitly excludes habitats, full ISRU equipment, a tank farm, permanent solar-grid expansion, PSR mining equipment, atmospheric harvesting, and depot work. Keep this bounded scope separate from the full settlement deployment package.


### Mission plan/profile still carry the older Phase 0 framing

The Claude handoff's `hlt_prototype_mission_plan_v2.json` remains version 2.0 and describes a Phase 0 landing-site-preparation mission. The previously supplied `hlt_prototype_demonstration_profile_v2.json` also retains Phase 0 labels, the `hlt_prototype_mk1` craft reference, and an 800 kg payload-capacity value. The manifest v2.3 instead identifies the work as a Phase 03 HLT Prototype demonstrator. These artifacts have not yet been reconciled.

Record this as a later mission-data consistency task after the equipment manifest and craft fit are established. Do not treat the 800 kg profile value as authoritative, and do not rewrite the plan/profile while the selected craft payload and equipment fit remain unresolved.

## Validation boundary

The integrated prototype test belongs to the separate HLT Prototype Launch workstream. It should consume the reviewed manifest and fit assessment, then exercise the actual existing creation, inventory, build/assembly, attachment/deployment, and operating paths as far as they are usable, using real persisted game entities and state. It is a diagnostic demonstration of current behavior, not proof that the design or implementation is already correct. The test must expose failures and missing capabilities rather than simulate success.

## Cross-references

- [Unit & Manufacturing Blueprints](unit_and_manufacturing_blueprints.md) — canonical equipment-data, inventory, BOM, fit, and build conventions.
- [Material Data and Reference Pricing](material_data_and_pricing.md) — material definitions and costing conventions.
- [Propulsion Classes & Heavy-Tug Economy](../infrastructure/propulsion_and_heavy_tug_economy.md) — HLT family and Mk roles.
- [Precursor Mission Deployment](../technical/precursor_mission_deployment.md) — broader precursor deployment context.
