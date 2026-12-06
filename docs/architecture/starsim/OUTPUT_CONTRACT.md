# StarSim Output Contract

**Status:** Source-audited contract and implementation notes  
**Source audit:** 2026-12-06  
**Scope:** JSON output shape, key integrity, hybrid seed preservation, and identifier handling. This page distinguishes observed implementation from owner-confirmed design intent.

## 1. Output integrity contract

Generated system data is expected to be serializable as JSON without silently losing values.

### Required properties

- Hashes must not contain two keys that become identical after conversion to strings (for example, `:atmosphere` and `"atmosphere"`). JSON serialization can emit both keys, while a JSON parser retains only one value. The output-contract spec defines and recursively checks this collision condition.
- Generated terrestrial planets must have non-empty identifiers.
- Identifiers must be unique across stars, celestial bodies in every category, and nested moons within a system.
- Seed bodies retained by hybrid generation must retain their source data; generated additions must be distinguishable from retained seed bodies.

These are contract expectations, not a claim that every current generation path satisfies them. The output-contract spec exercises procedural generation, template generation, and generic hybrid completion. Its identifier example explicitly collects identifiers from stars, all body categories, and nested moons.

**Source references**
- `galaxy_game/spec/services/star_sim/procedural_generator_output_contract_spec.rb:5-16` — recursive symbol/string key-collision detection.
- `galaxy_game/spec/services/star_sim/procedural_generator_output_contract_spec.rb:51-78` — procedural and template collision examples.
- `galaxy_game/spec/services/star_sim/procedural_generator_output_contract_spec.rb:117-143` — identifier collection, non-empty terrestrial identifiers, and uniqueness expectation.

## 2. Current hybrid-generation behavior

There are two hybrid methods and they must not be conflated:

- `generate_hybrid_system_from_seed` is the earlier Alpha Centauri-specific path. It preserves the seed stars and selected Proxima Centauri b data, then adds planets at configured Alpha Centauri A/B orbits.
- `generate_hybrid_system_from_seed_generic` is the data-driven path. It copies the seed's galaxy, system id/name/identifier and stars; categorizes seed bodies; marks retained bodies with `from_seed: true`; and fills a star's missing terrestrial-planet minimum.

The generic path currently:
- expects `celestial_bodies` to be an array for seed-body categorization;
- preserves recognized seed body categories and sends unrecognized types to the terrestrial-planet collection;
- adds a terrestrial planet only when a star has no linked terrestrial planet;
- uses a terraformable template when one is loaded, otherwise uses the procedural planet path;
- does not implement a general population target for gas giants, ice giants, dwarf planets, asteroids, or moons.

The standalone runner `scripts/generate_hybrid_system.rb` calls the Alpha Centauri-specific `generate_hybrid_system_from_seed` method, not the generic method exercised by the output-contract hybrid spec. The two paths have different behavior and must be tested/documented separately.

**Source references**
- `galaxy_game/app/services/star_sim/procedural_generator.rb:113-166` — Alpha Centauri-specific method.
- `galaxy_game/app/services/star_sim/procedural_generator.rb:168-216` — generic method setup and seed-body categorization.
- `galaxy_game/app/services/star_sim/procedural_generator.rb:219-259` — generic per-star terrestrial fill.
- `scripts/generate_hybrid_system.rb:21-33` — runner calls the Alpha Centauri-specific method and writes a timestamped JSON file.

## 3. Identifier rules

### 3.1 Current implementation — source verified

- The generic hybrid method copies the seed system identifier and star records into its output.
- Retained seed bodies are copied into categorized output collections and marked `from_seed: true`; the method does not assign missing identifiers to those seed bodies.
- For template-generated terrestrial planets, the generic fill derives an identifier from the system identifier and `@planet_counter + 1`.
- The generic fill loop does not increment `@planet_counter` between additions. With more than one template-generated addition in the same invocation, the same counter value can be reused. This conflicts with the uniqueness expectation in the output-contract spec.
- The constructor initializes `@planet_counter` to zero.
- The name generator formats the supplied counter into a suffix; it does not itself check existing identifiers or reserve identifiers across saved systems.

**Source references**
- `galaxy_game/app/services/star_sim/procedural_generator.rb:11-28` — counter initialization.
- `galaxy_game/app/services/star_sim/procedural_generator.rb:172-177` — seed system identity and stars copied into generic output.
- `galaxy_game/app/services/star_sim/procedural_generator.rb:188-216` — seed-body preservation and `from_seed` marking.
- `galaxy_game/app/services/star_sim/procedural_generator.rb:232-254` — generic fill and repeated counter-derived identifier.
- `galaxy_game/app/services/name_generator_service.rb:68-70` — planet identifier formatting.

### 3.2 Owner-confirmed design intent — not a statement of current implementation

The following identifier and lifecycle decisions are design intent:

1. A procedurally generated system may exist before it is matched to a known astronomical system. Lack of a real-star match does not make the generated system invalid.
2. A generated system and its bodies need stable identifiers that survive persistence and reload. Names and later astronomical matching must not silently replace stable identity.
3. Before allocating an identifier, the system should check the relevant live and archived identifier sets to prevent reuse.
4. When a snap disconnects a system, the disconnected system should be archived as data and unloaded from the active world. It remains recoverable rather than being treated as deleted.
5. Reconnection or reuse of archived systems is an AI Manager decision, not an automatic consequence of retaining an old in-memory object.

These rules describe the intended lifecycle. The inspected generator and runner do not establish a complete save/reload identity guarantee, a live-plus-archive uniqueness registry, or the archive/unload/AI Manager reconnection lifecycle. Those implementation capabilities remain **unverified / not established by this source audit**.

## 4. Known output-contract defects and open checks

| Area | Audit result | Evidence / qualification |
|---|---|---|
| Atmosphere key collision on template path | **Verified defect** | The template path adds a symbol-keyed `:atmosphere` while template data can contain string-keyed `"atmosphere"`; the output-contract spec includes a string-keyed atmosphere fixture and checks for collisions. |
| Generic hybrid template identifiers | **Verified defect in current loop logic** | The counter-derived identifier uses the same `@planet_counter + 1` for each addition; the counter is not advanced in that loop. |
| Hydrosphere key collision | **Unverified** | No claim that current template inputs produce this collision. |
| Biosphere key collision | **Unverified** | No claim that current template inputs produce this collision. |
| Template JSON files tracked in Git | **Unverified** | The loader references v1.1 and v1.0 filenames, but this audit did not establish their tracking status. |
| Persistence/reload and archive lifecycle | **Unverified** | Not established by the inspected generator and runner. |

The output-contract spec is a test definition, not evidence that the suite currently passes. Run the relevant spec in the project environment before treating the contract as passing.

## 5. Source files audited

- `galaxy_game/app/services/star_sim/procedural_generator.rb`
- `galaxy_game/app/services/name_generator_service.rb`
- `galaxy_game/spec/services/star_sim/procedural_generator_output_contract_spec.rb`
- `scripts/generate_hybrid_system.rb`

This page records source-observed behavior separately from owner-confirmed intent. Re-audit the referenced code when the generator, output schema, persistence path, or system lifecycle changes.
