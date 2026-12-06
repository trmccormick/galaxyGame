# StarSim Architecture — OVERVIEW

## The Weathering Engine
Intent: Regress 'Goal-State' (Lush) maps into Barren starting states using NASA-derived erosion and weathering patterns. This enables realistic planetary evolution and supports both forward (terraforming) and backward (regression) simulation.

## Fidelity Tiers

### Tier 1 (Static)
- Full JSON (Sol system)
- All planetary and system data is precomputed and stored as static JSON.

### Tier 2 (Hybrid)
- Local Bubble (e.g., Alpha Centauri)
- Static data for known systems, procedural gap-filling for missing or uncertain data.

### Tier 3 (Procedural)
- Exotic systems (beyond Local Bubble)
- Fully procedural generation using 4X-balanced heuristics for playability and diversity.

## Dynamic Population
Logic for spawning transient objects (Asteroids, KBOs, Comets, Interstellar Visitors) that are not permanently stored in the base seed. These objects have lifespans and spawn rates governed by simulation rules, supporting dynamic and evolving system content.


---

*This document is the master reference for StarSim's architecture, weathering logic, fidelity tiers, and dynamic population mechanisms.*

## Known Issues & Mitigation

### StarSim JSON output and identifiers

See [StarSim Output Contract](OUTPUT_CONTRACT.md) for the source-audited JSON output contract, the distinction between the two hybrid-generation entry points, and identifier rules.

- **Verified — template atmosphere key collision:** template-derived output can contain both a string-keyed `"atmosphere"` from template data and a symbol-keyed `:atmosphere` added by the generator. This can lose data during JSON round-tripping. See `galaxy_game/app/services/star_sim/procedural_generator.rb:558,642` and `galaxy_game/spec/services/star_sim/procedural_generator_output_contract_spec.rb:58-78`.
- **Verified — generic hybrid identifier reuse:** the generic hybrid fill derives each template planet identifier from `@planet_counter + 1` without advancing the counter in the fill loop. Multiple additions can therefore reuse an identifier. See `galaxy_game/app/services/star_sim/procedural_generator.rb:232-254` and `galaxy_game/app/services/name_generator_service.rb:68-70`.
- **Unverified — hydrosphere and biosphere key collisions:** current template data has not been established to produce equivalent symbol/string collisions for these properties.
- **Unverified — template-file tracking:** the generator references `alien_world_templates_v1.1.json` and `alien_world_templates_v1.json`; whether those exact files are tracked in Git was not established by this audit.
- **Design intent, not verified implementation:** stable identifiers across save/reload, checks against live and archived identifiers before reuse, and archive/unload/reconnection behavior after a snap are documented in the Output Contract as owner-confirmed lifecycle intent. Do not treat these as implemented capabilities.

- **Civ4 Shoreline Flooding:** Current NASA/Civ4 fusion logic can result in unrealistic shoreline flooding and water encroachment on land tiles. This is a known artifact of the Civ4 tile mapping and procedural noise. 
- **Mitigation:** Implementation of a Regression Filter (see TerraSim) is required to correct shorelines and ensure realistic land/water boundaries. All future terrain generation must route through this filter.
