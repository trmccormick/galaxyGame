# Needs Review

> **Wiki section:** Technical · **Status:** active open questions, not an implementation task list  
> **Last reviewed:** 2026-11-29

This page records unresolved questions that affect more than one subsystem or UI view. It is a design/review queue, not a work-order tracker. Do not duplicate or redirect work already being handled separately in the external `agent-tasks` repository. Existing StarSim SPEC work remains separate; this page records cross-cutting dependencies and findings only.

## Spatial representation and astronomical data

### NR-01 — Coordinate frames, units, origins, and transformations

**Concern:** `spatial_locations` persists X/Y/Z floats without recording units, coordinate frame, origin, epoch, or transformation history. Existing architecture describes different unit conventions by spatial context, but the record itself does not identify them.

**Review questions**
- What distinct spatial levels must be represented: galaxy/extragalactic reference, star-system frame, stellar/barycentric frame, parent-relative orbital frame, planetary/surface frame, and local facility/craft frame?
- Which frames are inertial or otherwise stable, and which are context-relative?
- How are units and transformations represented and validated?
- What precision/range/uncertainty is needed for Galaxy View versus System View, transit planning, and AWS destination acquisition?
- How can systems in other galaxies or generated unanchored regions be represented without forcing them into Milky Way coordinates?

**Guardrail:** Do not infer a frame or unit from coordinate magnitude, and do not assume every system is heliocentric. A generated system may have valid local coordinates while its absolute galaxy-scale position remains unknown.

### NR-02 — SpatialLocation validity and association semantics

**Observed code:** `CelestialBodies::CelestialBody#ensure_spatial_location` creates a `(0,0,0)` record when none exists. The current model/schema has no explicit validity/source status. `SpatialLocation` has both `spatial_context` and `locationable` polymorphic associations; celestial-body spatial locations currently use the `spatial_context` association.

**Review questions**
- What record represents an object's own position versus the coordinate context in which another object is located?
- Is the current `has_one ... as: :spatial_context` association intentional, and how should solar-system, star, planet, moon, craft, and wormhole endpoint relationships compose?
- How is an uninitialized placeholder distinguished from a valid origin position?
- Should validity, source, epoch/time, frame, units, and uncertainty be attributes of a position record, a related observation/state record, or both?
- How should uniqueness be scoped when multiple objects can legitimately share a coordinate (for example, parent/child origin conventions or co-located facilities)?

### NR-03 — Authoritative celestial positions and orbital propagation

**Concern:** Initial generation, current-position state, orbital elements, and browser display fallback are different things. The current `Mission::TransitEngine` is useful for transfer planning but its present approximations do not establish a general authoritative 3D ephemeris service. StarSim's future game-clock-driven position updates remain design intent.

**Review questions**
- Which service owns initial positions and ongoing propagation?
- How are multi-star/barycentric systems, parent-relative moons, eccentric orbits, orbital phase/epoch, and missing orbital elements handled?
- How does propagation consume the authoritative game-clock interval exactly once, including delayed workers and pre-player time jumps?
- What position update cadence and numerical fidelity are needed by simulation consumers versus UI rendering?
- How are the immutable generation seed, active position state, and surveyed observations kept distinct?

### NR-04 — Astronomy provider clients: live validation and response correctness

**Observed code:** `Astronomy::BaseTapClient`, `Astronomy::Result`, `Astronomy::SimbadClient`, and `Astronomy::NasaExoplanetArchiveClient` exist. RSpec unit specifications exist, but provider-client specs use injected/doubled transport and fixture JSON. This review did not execute the specs or make live provider requests. The clients are therefore implemented, but live provider behavior is unvalidated.

**Review questions**
- Do both live endpoints accept the current URLs, TAP paths, ADQL syntax, selected tables, and column names?
- Does the SIMBAD query/parser agree on the identifier columns? The query selects `mainid` and `alias`, while the parser also reads `identifier`.
- Are SIMBAD RA/Dec frame and epoch semantics correctly represented? Are distance/parallax and uncertainty fields needed for 3D placement available and requested?
- Do NASA Exoplanet Archive table names, default parameter-set semantics, host-name matching, units, and returned uncertainty fields match the parser assumptions?
- Are malformed JSON, unexpected response shape, empty body, genuine zero rows, rate limits, redirects, provider errors, and timeouts distinguishable? Current provider parsers appear to turn malformed or structurally unexpected successful responses into empty/no-match results.
- What live smoke tests and repeatable fixtures should be maintained without making ordinary generation depend on network availability?

**Guardrail:** A successful empty query is not evidence that an object or planet does not exist. Provider absence, provider failure, malformed response, and true no-match must not collapse into one outcome.

### NR-05 — Shared normalized records, provenance, and matching

**Concern:** Current `Astronomy::Result` is a transport/result wrapper whose metadata is informal; it is not a durable astronomical observation or provenance schema.

**Review questions**
- What is the shared normalized representation for identifiers, aliases, classifications, stellar parameters, planet parameters, coordinates, units, epochs, uncertainty, and source references?
- How are raw provider payloads or enough source detail retained for audit/reprocessing?
- How are direct observations distinguished from generated, inferred, transformed, surveyed, and administratively corrected values?
- How are multiple provider records reconciled without silently overwriting generated history?
- What matching confidence and conflict policy is appropriate for associating a catalog star/system with an existing generated seed?

### NR-06 — Galaxy-scale position versus identity, knowledge, connectivity, and AWS targetability

**Concern:** Galaxy membership, physical position, knowledge quality, wormhole connectivity, and AWS target acquisition are separate facts. A system can be known and reachable through a wormhole while its absolute position remains uncertain; an approximate plotted position does not prove an AWS-quality target solution.

**Review questions**
- What spatial reference is used across the Milky Way and other galaxies, and how are galaxy-local frames related to any wider frame?
- How are generated or unanchored regions represented without fabricated astronomical coordinates?
- What survey observations improve position knowledge, and how are uncertainty and confidence accumulated?
- What precision, uncertainty, and frame requirements define a viable independent AWS target? These thresholds are not established.
- How do natural/artificial wormhole edges remain independent of physical distance and map proximity?

### NR-07 — UI data contracts across Galaxy View, System View, and Wormhole Network

**Concern:** The UI has distinct physical-geography, local-system, and network-topology views. They need shared source-aware data without inventing positions or promoting temporary display fallbacks to simulation truth.

**Review questions**
- What API payloads provide system identity, galaxy membership, position/frame/epoch/units, validity, provenance, uncertainty, survey/discovery state, and network connectivity?
- Which fields are authoritative simulation state versus derived map projections or display-only fallbacks?
- How do views communicate unknown, approximate, stale, and surveyed information without exposing unnecessary internal confidence machinery?
- How do remote endpoints remain visible in the Wormhole Network when outside the currently selected Galaxy View context?
- What is the contract for synchronizing selected-system/craft context across views without conflating coordinate spaces?

## Related canonical pages

- [StarSim architecture](design/starsim_and_protection_classes.md)
- [System Blueprints & Procedural Generation](astronomy/system_blueprints.md)
- [Astronomy Shared Services](astronomy/shared_services_integration_boundaries.md)
- [Player View Architecture](ui/02_player_view_architecture.md)
- [Game Time and Simulation Loop](engineering/game_time_and_simulation_loop.md)
- [Portals & AWS](technical/portals_and_aws.md)
- [Status and Gaps](status_and_gaps.md)
