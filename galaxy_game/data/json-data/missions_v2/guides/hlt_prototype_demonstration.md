# HLT Prototype Demonstration

**Status:** Current demonstration mission intent  
**Project placement:** Phase 03 prototype launch; Phase 01 StarSim stabilization and Phase 02 JSON/data preparation can proceed in parallel.

## Purpose

Demonstrate a limited HLT delivery and deployment workflow against the developing mission system. This is a prototype exercise, not the full Luna precursor program and not the operational HLT Mk1 role.

The Prototype has two connected early-infrastructure objectives:

1. Deploy the small GCC mining and communications satellite.
2. Carry selected Luna hardware through a test landing and demonstrate selected surface deployment and landing-site preparation capabilities.

This is a **one-off precursor demonstration mission**, not a repeatable operational mission. Its mission profile and sequence may be specific to these objectives; they do not need to be forced into the recurring mission pattern intended for operational transports or atmospheric harvesters.

The demonstration should validate that the game can configure and execute this bounded mission package and produce useful results. It should exercise selected delivery, landing, and surface-deployment capabilities without pretending that a complete settlement or mature ISRU chain has been established. The one-off mission purpose does not justify a parallel mission engine: the test should still exercise the intended EngineV2 public workflow.

## Intended scope

The current prototype direction includes:

- Deployment of the small GCC mining and communications satellite as an early orbital/infrastructure objective.
- HLT delivery of a deliberately limited payload of selected Luna hardware.
- A test landing on Luna followed by selected equipment/robot deployment to exercise surface operations.
- Landing-area survey and preparation, including a landing-pad demonstration if the selected equipment and test conditions support it.
- A separate radiator work item where required by the prototype hardware setup.
- A Rake demonstration that invokes the intended EngineV2 public mission workflow and reports results.

The precise equipment list and manifest must follow the current prototype profile, reviewed blueprints, and operational data. Earlier README material describing a five-item fixed payload, an 800 kg payload limit, or a mandatory “Phase 0” schedule is historical draft material, not an approved specification.

## Boundaries

- The prototype is not HLT Mk1 and does not redefine the HLT vehicle family.
- It is not the full Luna precursor mission and does not deliver the complete habitat, ISRU, or crew-support package.
- It does not begin PSR ice mining.
- It does not prove that the complete in-game AI Manager lifecycle is implemented.
- It must not become a hardcoded Luna mission runner.

## Mission type and HLT fleet boundary

The Prototype is a limited-purpose demonstrator with a concrete early-infrastructure job. It is not a fourth operational HLT design and does not establish a growing sequence of prototype variants.

The intended operational HLT fleet is limited to three designs:

- **HLT Mk1:** the early general-purpose operational workhorse, grounded as closely as practical in existing or near-term spacecraft hardware.
- **HLT Mk2:** the specialized Venus atmospheric harvester.
- **HLT Mk3:** the specialized Titan atmospheric harvester.

The Prototype is separate from those three operational designs. Its unusual payload or mission sequence is acceptable when needed to perform its one-off satellite deployment and Luna landing demonstration. Do not create additional operational marks merely to accommodate a different mission payload; first consider whether an existing operational design can support it through a different equipment or cargo configuration.

## Relationship to reusable mission families

Do not confuse the Prototype's one-off mission profile with the reusable mission architecture being developed for other work:

- The generic NPC settlement-deployment plan is a world-agnostic deployment objective configured from planetary and site data. The Prototype demonstrates only selected landing and surface-deployment capabilities; it does not carry or establish the complete generic NPC settlement package. See [Generic Settlement Deployment](../../../../../docs/wiki/technical/generic_settlement_deployment.md).
- Atmospheric harvesting is a separate reusable mission family. Its launch point, harvesting destination/site, and return/delivery point are independently configured; the repeatable Harvest → Process → Store → Deliver cycle is shared while Mk2 and Mk3 use different world-specific craft fits. Do not impose that recurring cycle on the one-off Prototype. See [Remote Resource Harvesting](remote_resource_harvesting.md).

## Demonstration outcome

The demonstration should establish that the selected profile can be resolved by EngineV2, that the intended phases/tasks are discoverable and executable through the public interface, and that the run returns structured results sufficient to assess delivered assets, deployed equipment, state changes, and failures.

The Rake may establish external test-world conditions and report results. It must not duplicate profile/plan/phase/task loading, impose a mission-specific phase scheduler, seed generic mission inventory as an engine workaround, mutate EngineV2 internals, or invoke private task execution methods.

## Relationship to the buildout

The prototype is a bounded validation step ahead of the larger Luna settlement program. Its results may inform the later precursor mission packages, but it does not replace Precursor Landing 1, Precursor Landing 2, or the First Human Mission.

## Confirmed profile conflicts

The current profile still calls this “Phase 0 Landing Site Preparation,” sets its craft ID to `hlt_prototype_mk1`, and specifies an 800 kg payload capacity. These are stale draft values against current project intent: this is the Phase 03 HLT Prototype demonstration and it is not HLT Mk1. Correct the profile identity and validate payload capacity against the actual prototype blueprint before using the profile for execution.

## Open validation items

- Confirm the final prototype manifest against the current hardware blueprints and operational data.
- Confirm which satellite and sample-deployment capabilities are ready for the demonstration.
- Keep radiator requirements as a distinct work item until the hardware/thermal relationship is clear.
- Verify that the Rake exercises EngineV2 rather than reimplementing its orchestration.
