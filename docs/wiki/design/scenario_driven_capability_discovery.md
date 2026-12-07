# Scenario-Driven Capability Discovery

**Status:** Established planning approach  
**Scope:** GalaxyGame design discovery, capability planning, mission examples, settlement scenarios, and draft-task organization.

## Purpose

GalaxyGame planning should use concrete future gameplay scenarios to discover capabilities and dependencies before implementation is scheduled. Discussions about missions, settlements, mining outposts, transport, and infrastructure are not only exercises in specifying those individual examples. They are opportunities to find missing shared systems, reconnect previously planned work, preserve useful design ideas, and expose assumptions that need review.

A scenario is a planning and validation tool. It is not automatically an implementation commitment, and it does not impose a single fixed development sequence.

## Working method

For each useful scenario:

1. **Describe the intended outcome.** Keep the scenario grounded in the gameplay capability being explored; do not prematurely prescribe every implementation detail.
2. **Trace prerequisites.** Identify what must be known, what must physically exist, what equipment and services are needed, what evidence is required, and what must happen before the operation can work.
3. **Look both backward and forward.** Check whether a prerequisite was already designed, implemented, tested, moved to review, or planned for another phase. Also identify later consumers that may share the capability.
4. **Reconcile evidence.** Inspect the active wiki, current source, tests, completed work, handoffs, and relevant review tasks. Code and tests establish current behavior; historical task status alone does not.
5. **Preserve the discovery.** Put durable intent, rationale, boundaries, and unresolved decisions in the owning wiki page. Put anticipated work and dependencies in the appropriate draft group.
6. **Keep drafts thin.** A draft should identify the bounded gap, purpose, dependencies, expected evidence, and wiki links. Do not duplicate detailed design or force a draft into the dispatch template before it is genuinely ready.
7. **Keep status honest.** Drafting, moving, or linking work does not approve implementation. Promote only after separate review and readiness checks.

## Planning layers

- **Wiki:** Durable gameplay intent, system responsibilities, constraints, rationale, and unresolved decisions.
- **Draft folders:** Anticipated capabilities and bounded work, including prerequisites, dependencies, evidence, and links to the wiki. Related unfinished planning should be discoverable together rather than scattered across old review locations.
- **Source and tests:** The authority for what is currently implemented and verified. A design note, completion label, rake demonstration, or mission example is not by itself proof of runtime behavior.
- **Mission and scenario examples:** Concrete probes used to test whether the design has all required capabilities and whether dependencies have been connected to the right development groups.

## Example: Phobos and Deimos exposed an earlier Luna dependency

While considering the compositions and mining potential of Phobos and Deimos, it became clear that orbital characterization and local prospecting must be distinct. An orbital survey can identify broad composition and likely resource-bearing regions; it cannot automatically provide exact mine-ready deposit locations or quantities. Local prospecting at candidate sites supplies more detailed evidence.

Following that workflow exposed a shared dependency: lazy materialization of spatial resource-deposit records from pre-existing hidden geological inventory. That capability is needed not only by later Phobos/Deimos mining, but earlier by Luna's permanently shadowed-region (PSR) ice-mining workflow. The discovery therefore changes the dependency picture: materialization and its focused RSpec coverage must be validated before Luna mines rely on it, rather than being postponed until the later small-body outposts.

This does not mean surveying creates resources. Survey and prospecting reveal or refine knowledge of a modeled physical inventory. Lazy materialization creates or retrieves a deterministic game record for a portion of that already-existing inventory; it must not mint, duplicate, or restore material. Extraction consumes the authoritative remaining inventory.

## Applying this approach

Use this method during ongoing mission-example reviews and future planning discussions. When a scenario reveals work outside its immediate scope, capture it in the owning foundation group and link the downstream scenario to that prerequisite. Revisit earlier ideas when new context makes them relevant. Do not redesign an existing capability before checking its prior intent and current implementation.

Related design:
- [Survey, Body Characterization & Resource Discovery](../astronomy/survey_and_resource_discovery.md)
- [Mission Profiles, Templates, Tasks, and Execution](../ui/07_mission_profiles_tasks_and_execution.md)
