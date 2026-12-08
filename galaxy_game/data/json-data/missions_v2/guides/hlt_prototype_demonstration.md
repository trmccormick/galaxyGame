# HLT Prototype Demonstration

**Status:** Current demonstration mission intent  
**Project placement:** Phase 03 prototype launch; Phase 01 StarSim stabilization and Phase 02 JSON/data preparation can proceed in parallel.

## Purpose

Demonstrate a limited HLT delivery and deployment workflow against the developing mission system. This is a prototype exercise, not the full Luna precursor program and not the operational HLT Mk1 role.

The demonstration should validate that the game can configure and execute a small, coherent mission package and produce useful results. It should exercise selected delivery and surface-deployment capabilities without pretending that a complete settlement or mature ISRU chain has been established.

## Intended scope

The current prototype direction includes:

- A small GCC mining and communications satellite deployment.
- HLT delivery of a deliberately limited prototype payload.
- Deployment of selected sample robots/equipment to exercise landing and surface operations.
- Surface landing-site preparation, including a landing-pad demonstration if the selected equipment and test conditions support it.
- A separate radiator work item where required by the prototype hardware setup.
- A Rake demonstration that invokes the intended EngineV2 public mission workflow and reports results.

The precise equipment list and manifest must follow the current prototype profile, reviewed blueprints, and operational data. Earlier README material describing a five-item fixed payload, an 800 kg payload limit, or a mandatory “Phase 0” schedule is historical draft material, not an approved specification.

## Boundaries

- The prototype is not HLT Mk1 and does not redefine the HLT vehicle family.
- It is not the full Luna precursor mission and does not deliver the complete habitat, ISRU, or crew-support package.
- It does not begin PSR ice mining.
- It does not prove that the complete in-game AI Manager lifecycle is implemented.
- It must not become a hardcoded Luna mission runner.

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
