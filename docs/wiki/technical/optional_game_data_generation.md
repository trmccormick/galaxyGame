# Optional Game-Data Generation

**Status:** DESIGN INTENT / EXPERIMENTAL IMPLEMENTATION REVIEW  
**Last reviewed:** 2026-12-30

## Purpose

GalaxyGame should not require every item of game data to be hand-authored. Hand-authored early technology and foundational equipment establish the initial technology base. Optional generation may help prepare later structured data, including future technology that has no direct real-world equivalent.

This is a development/data-preparation capability. It is not a prerequisite for running, playing, or testing the game. A machine without an LLM, model runtime, or sufficient compute must still be able to run the game against existing data. Generation may be used where available, and generated data may be prepared ahead of time and then consumed as ordinary game data.

The current direction is intentionally broader than blueprints and operational data. Other structured game data may be candidates when generation provides value, but no blanket requirement exists to generate every data category.

## Design intent

- **Hand-author the foundation.** Early technology, foundational equipment, and initial reference data provide the starting point from which later designs can develop.
- **Build on established game assets.** Generated technology and improvements must derive from existing designs, equipment, materials, processes, and capabilities. Generation must not invent disconnected technology without a relationship to the established game.
- **Keep generation optional.** The core game, simulation, and normal test suite must not require a live LLM or a locally installed model.
- **Use generated data as data.** Once generated and accepted, records should be usable through the same ordinary data-loading and runtime paths as other game data. Live generation is not required during gameplay.
- **Do not assume every data type is generatable.** Identify candidate domains from concrete needs and the actual structure and dependencies of their data.
- **Keep the generation mechanism replaceable.** An LLM is one possible provider, not the definition of the whole capability. Deterministic scripts, transformations, and other providers may be appropriate for different tasks.
- **Do not treat model output as authoritative by default.** Generated output needs to be checked against the applicable data structure, references, and established game context before it is accepted for use.

These principles do not prescribe a fixed generation schedule, technology tier system, approval workflow, or set of eligible data domains. Those details remain to be established through focused work when needed.

## Existing experiment and source observations

Generators::GameDataGenerator is an experimental implementation with mixed results. It should not be treated as a completed or generally reliable service.

The implementation currently:

- Constructs an Ollama client during initialization, using a local default host and a default model.
- Loads a JSON template, builds a prompt from the template and supplied parameters, and requests JSON output.
- Includes response-extraction logic, retry handling, batch generation, and file persistence.
- Does not itself retrieve the existing related game data needed to ensure that a proposed new design grows from the current technology and equipment foundation.
- Does not establish a comprehensive validation contract for domain-specific relationships or gameplay compatibility.

A concrete implementation concern is the JSON type passed between generation and persistence: extract_json can return a parsed Ruby object, while save_content calls JSON.parse on its input as though it were still a JSON string. The existing generator spec stubs the generation method with a JSON string, so that spec does not verify the real response-extraction-to-persistence path. This should be verified and addressed as part of any future generator work, not mistaken for evidence that the whole experimental path is sound.

The current source also contains related experiments and callers with different purposes:

- BlueprintDependencyGenerator examines dependencies named by a blueprint and has an experimental path for generating missing records. It uses hardcoded path conventions and a separate direct Ollama client for descriptions.
- ComponentTransformer mixes deterministic component conversion with template-based generation/enrichment. Its substitutions and defaults are part of a migration/transform path, not proof of a general technology-generation workflow.
- MaterialGeneratorService currently loads and merges existing material data with a template; despite its name and comments, the inspected implementation does not call GameDataGenerator to create missing materials.
- AIManager::LlmPlannerService passes settlement context to the generator for a proposed initial construction plan, but its application method is still placeholder logging rather than a completed construction-queue integration.
- AIManager::Manager constructs GameDataGenerator unconditionally in its initializer. This couples that manager initialization path to Ollama availability even though the generator is not needed for the manager's ordinary coordination and strategy setup.

These are source observations, not a claim that every caller is active in production or that each experimental workflow has been fully exercised. Call-site ownership, runtime reachability, and actual test coverage need to be checked before changing or retiring them.

## Separation from core game operation

The intended boundary is:

1. Core game services load and use existing authoritative data without needing a generation provider.
2. Optional generation is invoked explicitly by a development/data-preparation workflow or another clearly optional capability.
3. If no suitable provider is available, generation is unavailable; the game itself remains usable.
4. Tests of core behavior use existing fixtures, deterministic data, or provider doubles. They do not contact a live model by default.
5. Any separately designated integration test that requires an LLM must be explicitly opt-in and must report the provider/model prerequisites.
6. A generated record is not accepted merely because the model returned parseable JSON. Its structure, references, compatibility, and relationship to existing game data need appropriate checks.

This separation also means a runtime service should not instantiate an LLM-backed generator just because generation code exists. If a future gameplay feature ever uses generated content, the safer default is to prepare and validate that content beforehand. Any live runtime use would need to be independently justified and must remain optional.

## Future work to define

The existing experiment is a starting point, not an architecture to preserve unchanged. Future work should first establish:

- Which current generator call sites are reachable, maintained, experimental, obsolete, or placeholders.
- Which data domains have a real use case for optional generation beyond blueprints and operational data.
- How existing game data and technology context are supplied so new output builds on established designs rather than only matching a generic template.
- A stable input/output contract that distinguishes raw model text from parsed structured data.
- How structural validation, cross-record/reference checks, compatibility checks, and persistence are separated.
- How provider availability is detected or supplied without making game boot, simulation, or ordinary tests depend on Ollama.
- Which deterministic transformations should remain ordinary code rather than being delegated to an LLM.

Do not create new data, introduce an LLM dependency into the core game, or expand the experimental generator merely to satisfy this design note. Implementation work should follow a concrete owner-selected need and be divided into independently verifiable tasks.

## Related intent

See [Unit & Manufacturing Blueprints](../engineering/unit_and_manufacturing_blueprints.md#124-data-generation-and-technology-progression) for the owner intent on hand-authored foundations, technology progression, and optional later generation.
