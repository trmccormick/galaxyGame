> **Wiki section:** UI & Experience · **Status:** design intent — established direction; detailed schemas, generation tooling, and presentation remain OPEN  
> **Last Updated:** 2026-12-11

# Catalog, Blueprint & Visual Asset Architecture

This page records the Player-facing Catalog and Blueprint experience and the intended blueprint-driven visual asset system. It complements the three primary Player views (Planetary, Surface, Settlement) and the separate Space context; it does not add another world-view level. The repeatable image-generation workflow, current owner-confirmed presentation rules, and short reusable owner prompt are maintained in the [GalaxyGame Visual Bible & Image Production](../technical/visual_asset_generation_and_image_bible.md) page.

## Purpose and relationship

**ESTABLISHED DIRECTION — 2026-11-21**

Catalog and Blueprint are related, distinct Player interfaces:

- **Catalog:** helps players discover, browse, compare, and inspect game objects—units, vehicles, craft, structures, equipment, components, and other buildable or usable objects. It answers: *What is this object, what does it do, and what options exist?*
- **Blueprint:** presents the technical and manufacturing definition of an object. Depending on the object and available data, this can include dimensions, specifications, materials and quantities, component/assembly breakdown, production facilities and processes, research or technology dependencies, and construction requirements. It answers: *How is this object defined and built?*

Players should be able to investigate an object without first understanding the entire technology or manufacturing tree. Discovery/knowledge, research eligibility, manufacturing capability, and current availability are related but distinct; exact unlock and access rules remain OPEN.

Catalog and Blueprint are not subordinate to Planetary, Surface, or Settlement. They are cross-cutting Player tools that can be opened while planning, researching, managing industry, or inspecting an object in the world. A contextual link from a deployed unit should preserve the connection to that particular instance while allowing the player to inspect its general Catalog entry and Blueprint.

## Repository responsibility boundary

The main GalaxyGame application owns authoritative object identity and data, backend/API behavior, asset-generation workflows, generated visual assets, and source-side asset storage/delivery contracts. The separate `galaxy-game-ui` application owns frontend Catalog and Blueprint views, renderer integration, presentation, navigation, and interactions as existing UI work is progressively ported. The UI consumes approved data and generated assets; it does not become a second source of game truth or a second asset-generation pipeline. This transition is in progress, so current code and existing ported components must be inspected before assigning work. The main/UI API boundary is not yet fully separated; development lookup services and JSON mounts must not be described as a completed production API.

## Primary visual reference: complete RH-400 asset concept sheet

**ESTABLISHED VISUAL TARGET — 2026-11-21**

The RH-400 complete concept sheet below is the primary visual reference for the breadth and coordinated nature of the visual assets GalaxyGame aims to produce for a blueprint-defined object.

![RH-400 comprehensive visual asset reference — coordinated concept sheet](../images/rh400_comprehensive_visual_asset_reference.png)

*Target example: one object identity represented through a coordinated package of catalog and encyclopedia imagery, engineering views, exploded component/assembly illustrations, inventory icon, surface sprite and animations, damage states, and construction/deployment stages. The sheet demonstrates the intended range of visual deliverables; it is not an authoritative engineering specification or proof that every representation is already generated or implemented.*

The RH-400 sheet is not merely a catalog render or an isolated illustration. It expresses the major categories of visual representation sought for GalaxyGame objects. It should be used as the principal example when developing and evaluating the Visual Bible, visual definitions, generation prompts, and asset-generation workflow.

## Catalog sheet presentation standard — five coordinated views

**OWNER-CONFIRMED PRESENTATION RULE — 2026-12-11**

The current catalog image target is one clean, white-background sheet containing five views of the same object:

- **Upper row:** two large complementary three-quarter product views, normally front and rear.
- **Lower row:** three smaller supporting orthographic views, normally top, front, and rear.
- Every panel must depict the same design, proportions, components, materials, colors, and markings.
- Use consistent neutral studio lighting and restrained contact shadows across all five views.
- Keep the entire object visible in each panel.
- Use a clean white background and no UI frame, border, presentation title, specifications, feature panels, filenames, or decorative captions. Do not invent corporate branding.
- Preserve physical object identifiers/designations and approved corporate/manufacturer markings when they are part of the designed object and supported by blueprint/data or approved references. Use the correct approved logo version for the object's era; legacy logos may remain appropriate on older craft. Do not add view labels (TOP VIEW, FRONT VIEW, REAR VIEW) by default; those are presentation/UI content.

This is one catalog-image deliverable, not the complete RH-400 asset package. The RH-400 comprehensive sheet remains the reference for the breadth of asset types; the five-view layout above is the current owner-confirmed catalog presentation. The detailed repeatable production workflow is maintained in the [GalaxyGame Visual Bible & Image Production](../technical/visual_asset_generation_and_image_bible.md) page.

## Blueprint-driven visual generation

**ESTABLISHED DIRECTION — 2026-11-21**

The intended workflow uses the authoritative object blueprint as the object-specific source data for image-generation prompts, together with the Visual Bible and relevant visual-definition/profile and render-template rules.

The responsibilities are distinct:

- **Blueprint JSON:** authoritative object identity and engineering/gameplay definition—such as dimensions, materials, components, interfaces, and technical specifications where defined.
- **Operational-data JSON:** initial operational configuration and defaults associated with the object. It is not a substitute for the blueprint's engineering definition.
- **Visual Bible and generation standards:** define visual style, consistency, recognition, rendering conventions, view requirements, and prompt construction.
- **Visual definition/profile and prompt inputs:** translate the particular object's characteristics and the requested representation into generation instructions.
- **Generated visual assets:** provide the resulting images and visual representations for use throughout the game. They do not replace the authoritative blueprint, and generated technical illustrations must be checked against it.

The goal is a repeatable, prompt-driven process—not an independent improvisation for every image. Representations of the same object should preserve its defining geometry, proportions, materials, colors, markings, and recognizable features across views and scales, subject to the needs of each representation.

## Data-driven catalog and blueprint values

**OWNER-CONFIRMED DATA OWNERSHIP RULE — 2026-12-29**

Generated images provide the visual representation; authoritative JSON provides the displayed facts. Do not bake changeable dimensions, measurements, capacities, rates, costs, units, labels, or specification text into catalog or engineering-blueprint image pixels.

- The object blueprint JSON supplies physical and engineering values where defined.
- Operational-data JSON supplies operating configuration and operational values where defined; it does not replace the blueprint's physical definition.
- Each displayed value must be bound to its authoritative JSON field/path. Do not copy values from the RH-400 reference image or infer missing values from the artwork.
- Catalog images remain clean visual assets. Values shown in the Catalog UI are composed from JSON in the separate presentation layer.
- Engineering blueprint images provide clean technical linework and orthographic views. Dimension lines, arrows, extension lines, leaders, labels, units, and specification/title-block values are composed separately from the current JSON data, using presentation/layout rules for placement.
- A change to a JSON value must update the corresponding displayed value without requiring regeneration of the source image. Missing or conflicting source data must be surfaced or omitted according to the UI convention, never fabricated.

The RH-400 blueprint is the target for visual quality and drawing composition, not an authority for embedded numerical values. Its reference-sheet values must not be transcribed into generated images or treated as current specifications.

The RH-400 reference demonstrates a broad target package. It does not establish that every object must receive every asset type, that all assets can be generated in one pass, or that generated images are fabrication-ready CAD, meshes, or engineering documents. Asset scope and validation requirements may vary by object and intended use.

## One object identity, multiple coordinated representations

**ESTABLISHED DIRECTION — 2026-11-21**

A blueprint-defined object should have one identity associated with its coordinated visual representations. The same object may be presented differently according to the interface and task:

| Representation | Intended use |
|---|---|
| Catalog renderings / alternate views | Object discovery, comparison, and presentation |
| Engineering views and specifications | Technical inspection alongside the Blueprint |
| Exploded views and component illustrations | Understanding assemblies and component relationships |
| Inventory icon | Compact identification in inventories and lists |
| Surface sprite and animations | Representation of a unit moving or working on a planetary surface |
| Settlement-scale sprite or representation | Representation of the same unit within a settlement scene |
| Damage / condition states | Visual communication of an object's operational condition where suitable |
| Encyclopedia / operating-context imagery | Explanatory presentation of the object in use |
| Construction / deployment sequence | Illustration of assembly and deployment stages |

These are coordinated representations of the same object, not separate game objects or unrelated art assets. A representation may be shared by multiple interfaces where appropriate; Surface and Settlement may consume the same sprite or related scale-appropriate assets. Their exact rendering rules and asset variants remain OPEN.

Complex objects should be navigable through their component and assembly relationships where those relationships exist in the blueprint data. A player inspecting a spacecraft, for example, should be able to follow links to its modules, subassemblies, components, and their own Catalog/Blueprint information. The visual breakdown should reflect the defined assembly rather than inventing components.

## Deployed-unit inspection and operational condition

**ESTABLISHED DIRECTION — 2026-11-21**

The player should be able to inspect the actual condition and operating state of an individual deployed unit, not just its generic design. For example, selecting a deployed HRV-400 should provide access to its identity and appropriate visual representation, its Blueprint and technical definition, and its own current operational information.

The model's `operational_data` JSONB field holds flexible per-instance information. An instance is initialized from its corresponding operational-data JSON defaults and can evolve independently during operation. Depending on the unit and data available, it may include configuration, current operating state, runtime, damage/condition, component status, and maintenance tracking. This describes the intended information role; it does not claim that all these fields or maintenance/degradation behaviors are currently implemented.

The Player UI should expose relevant operational information through an individual-unit inspection/detail experience. Potential information includes:

- current status and operating mode;
- actual installed configuration and equipment;
- condition, damage, degraded systems, and component failures;
- accumulated runtime and usage;
- maintenance intervals, service due, and outstanding repairs;
- current workload, power use, storage, and other unit-specific readings where available.

The world views should also communicate appropriate high-level status. For example, Surface can show the unit's sprite as it moves or works across the terrain, and Settlement can show the same unit in the settlement environment. Selecting that representation should provide a path to inspect the particular deployed instance.

Keep these information sources distinct:

- **Catalog:** the general object and its capabilities.
- **Blueprint:** the designed definition and manufacturing requirements.
- **Operational-data defaults:** initial operational configuration for an instance.
- **Individual instance operational data:** that instance's actual configuration and evolving runtime condition.
- **World representation:** the appropriate visual form and status cue for the current view.

The UI should present the authoritative instance state rather than maintain a separate competing copy. The exact inspection layout, field schema, update/communications behavior, and history storage remain OPEN.

## Open details

- Catalog taxonomy, search/filtering, variants, comparison, and access/discovery rules.
- Exact relationship and navigation between Catalog entries, Blueprint definitions, components, and deployed instances.
- Consolidation and owner approval of the owner-developed Image Bible / Visual Bible working material and historical visual-language proposals; the current production entry point and source-status distinctions are recorded in the [Visual Bible & Image Production](../technical/visual_asset_generation_and_image_bible.md) page.
- Visual-definition schema, prompt assembly, generation orchestration, asset naming/storage, and association with object identities.
- Which representations are required or useful for each object class and how generated assets are validated.
- Sprite scale, animation states, damage-state mapping, and reuse between Surface and Settlement.
- Which operational-data values are currently implemented, which are future candidates, and how the Player UI should handle stale or unavailable information.

Do not treat the illustrative RH-400 sheet as proof of implementation, freeze unresolved schemas, or infer technical values from the concept image. Where historical documentation conflicts with current implementation, inspect the relevant code and tests first; then distinguish verified behavior, historical proposals, established intent, and unresolved design questions.


## Current asset-generation tooling status — 2026-12-11

A source review confirms that the development-time pipeline exists in `tools/asset_generation/`: `profile_resolution_engine.rb`, `composition_refinery.rb`, and `prompt_compiler.rb`, with one spec file for each class and a directory README. The README documents the five-layer input chain and a Ruby API example that calls `AssetGeneration::PromptCompiler.compile`; it also documents `bundle exec rspec spec/` from the tooling directory.

This is evidence of implemented source and documented API usage, **not evidence that the specs execute or that a real prompt has been generated from current production data**. The tooling directory itself contains no Gemfile or dedicated prompt-generation launcher. The separate `tools/diag_rh400*.rb` scripts are diagnostic scripts for the AssetRegistry/CatalogService path; they are not demonstrated PromptCompiler entry points. No test or prompt-generation command was run as part of this documentation review.

Keep the end-to-end validation open: establish the actual host-side Ruby/RSpec dependency path, run the three targeted specs, and demonstrate prompt generation using the current canonical RH-400 blueprint, operational-data, visual-definition, and render-template inputs. Reconfirm those file paths and identifiers at execution time; do not assume the September task's historical paths still identify the current inputs. This is future asset-pipeline validation, not a blocker for the current StarSim/JSON/HLT deployment sequence.


## Asset Registry and visual-generation boundary — source review 2026-12-11

The earlier B1 architecture defines Asset Registry/orchestration as development-time infrastructure outside Rails runtime, with no repository search by asset_id and no runtime Rails dependency on docs/. The completed C1 implementation is present in the repository, but the current source layout exposes a boundary discrepancy that remains unverified:

- `galaxy_game/app/services/asset_registry.rb` is located under the Rails application services tree. Its default Visual Definition and Render Template paths are built from `Rails.root.join('docs', ...)`, and `resolve` attempts `discover_from_filesystem` after checking the registry cache.
- `galaxy_game/app/services/catalog_service.rb#catalog_data` creates an `AssetRegistry` by default and calls `resolve(asset_id)`. The C2 catalog-data path therefore invokes this service from the application service layer.
- `galaxy_game/spec/services/asset_registry_spec.rb` exists, but the specs were not executed during this review. The source review does not establish which production routes invoke catalog_data or whether this code is operationally constrained to development.

This is a **static source/documentation contract discrepancy**, not yet a confirmed runtime failure. Do not silently treat the original B1 development-time boundary as satisfied, and do not redesign or repair it during documentation review. Before further Catalog/Surface asset integration is prioritized, perform a focused verification of the actual call path and environment boundary against B1, then record any required architectural correction as a separate owner-approved task.


## Catalog UI implementation snapshot — 2026-12-11

The B2 catalog contract and C2 data assembly exist, and the RH-400 C3 controller/view slice has a completion report (17 focused controller examples, 0 failures at the time of that report). C2's summary records Component data assembly as Blueprint + Visual only, without Operational Data. These implementation records do not establish that the I-beam is wired through the actual Catalog detail controller/view.

A static source check found the following gap:

- `galaxy_game/app/controllers/admin/catalog_controller.rb#resolve_asset_id_for_blueprint` asks the registry for `find_asset_by_blueprint_id` only when that method exists; otherwise it has a hardcoded fallback for RH-400 alone.
- The current `galaxy_game/app/services/asset_registry.rb` does not define `find_asset_by_blueprint_id`. Its public lookup is `resolve(asset_id)`, so the controller has no generic blueprint_id-to-asset_id path for an I-beam Component.
- `show.html.erb` renders the B2 contract section only when `@catalog_contract` exists. Its Operational Data conditional correctly omits the section when the key is absent, but that does not establish that an I-beam contract reaches the view.
- The controller spec currently shows RH-400 contract examples; no I-beam controller/view example was present in the inspected spec. The C4 component-catalog task is marked completed but its completion report is still a placeholder. A separate C4 synthesis file documents Visual Profile resolution, so the C4 identifier was reused for two different work items.

**Current conclusion:** the catalog data contract supports the Component distinction, but I-beam detail-view integration is not verified and appears incomplete at the controller lookup boundary. This is a static finding; no browser session or focused spec was run here. Reconcile the duplicate C4 history and define the canonical blueprint-to-asset identity mapping before creating any new implementation task.


## Surface asset integration status — 2026-12-11

The B3 surface-asset representation contract is a completed design artifact, but the corresponding C5 RH-400 surface-asset integration has not been implemented and no C5 completion evidence was found. D3 depends on C5, so its requested verification cannot be performed until an actual integration exists. The original C5 and D3 task records are retained under `tasks/review/deferred-cleanup/`; their work is consolidated, in the same order, in the deferred draft `projects/galaxyGame/tasks/backlog/drafts/visual-asset-generation-and-presentation/2026-12-30-MEDIUM-FEATURE-SURFACE-MANIFEST-ASSET-INTEGRATION-AND-VERIFICATION.md`. Creating that draft is a tracking reconciliation, not implementation or dispatch authorization. The current visual-asset intent remains that transparent surface sprites are separate from catalog renders and that the surface renderer owns terrain/background composition. Do not treat the existence of the RH-400 concept sheet or sprite test as proof of surface-renderer integration.


## Surface renderer implementation snapshot — 2026-12-11

The current `galaxy_game/app/assets/javascripts/surface_view.js` still uses the legacy unit-sprite path: `loadUnitSprites` loads a fixed set of 16 `/assets/unit_sprites/sprite_NN.png` files, while `KNOWN_ASSETS` remains an empty Set and `showUnits` defaults to false. `drawUnits` uses the legacy `sprite_index` from the unit grid. This is not the B3 manifest-based flow, which expects a pre-computed `surface_manifest` keyed by unit identity and resolved sprite paths. The B3-to-C5 RH-400 integration has therefore not been implemented in the current source snapshot. The old sprite sheet is explicitly gated as placeholder-quality; do not enable or re-crop it as a substitute. C5 remains deferred, and D3 verification remains blocked until a real integration exists.


## Catalog image endpoint and path containment — 2026-12-11

The detail view currently uses the explicit `admin_catalog_image_path` helper and the `admin/catalog/image/*path` route, which is served by `Admin::CatalogController#catalog_image`; the older C3b assumption that the detail image should use `/api/assets/*path` is not the current implementation. However, the custom action still joins the request path under `JSON_DATA/images/catalog` and validates it with a raw string-prefix check before `send_file`. That is not canonical real-path containment and is vulnerable to traversal/sibling-prefix cases described in the retained containment work. The shared `ApplicationController` inspected here has no authentication callback, but route exposure/authentication still needs a controlled HTTP check before any probing. The original C3b image-URL task is superseded by the current route and the more focused containment task split; do not dispatch its stale combined scope.


## Catalog index image resolution — blocked by identity/representation contracts — 2026-12-11

The current catalog index view still renders `image_tag "/images/#{entry[:thumbnail_path]}"` when `entry[:has_image]` is true. `CatalogService#build_entry` derives `thumbnail_path` by replacing `.json` with `.png` in the blueprint-relative path, and `image_exists?` checks below `JSON_DATA/images` using that same derived path. This does not resolve the B2 `catalog_render` representation from the AssetRegistry or a catalog manifest. When the derived file is absent, the view shows a placeholder; when it exists, the code still has not established that it is the canonical catalog render.

The 2026-10-13 Phase 1 report explicitly stopped before implementation because deterministic blueprint-to-asset identity, runtime metadata availability, primary catalog-render selection, and image-serving safety were unresolved. Those blockers remain relevant: current controller source still lacks `find_asset_by_blueprint_id`, the registry has no approved generic runtime metadata bridge, multiple RH-400 render candidates exist, and the catalog image route's containment remains open. Do not implement index resolution by using `files.first`, filename inference, or RH-400-specific mapping. The old task is deferred until those contracts are resolved.


## Canonical blueprint-to-asset identity — unresolved contract — 2026-12-11

B2 intentionally distinguishes the catalog's game-data `blueprint_id` from the canonical visual `asset_id`; they are related identifiers, not interchangeable strings. Current catalog code reads `blueprint_data['id']` or `['blueprint_id']`, then attempts `AssetRegistry#find_asset_by_blueprint_id`. That method is referenced by the controller but is not present in the current AssetRegistry source. The only controller fallback is an RH-400-specific constant mapping. AssetRegistry's `resolve(asset_id)` is an asset_id lookup, not a generic blueprint_id lookup.

No approved general mapping contract is currently established. Do not infer asset_id from filenames, normalize names, fuzzy-match, choose the first candidate, or add an RH-400 exception to general catalog resolution. A future contract must specify authoritative input identity, mapping ownership/storage, uniqueness/cardinality, and missing/ambiguous behavior while preserving the B2 and development-time/runtime boundaries. This is a design decision, not a code-cleanup opportunity, and is deferred until catalog/asset UI work is prioritized.


## Prototype-led Catalog/Blueprint design and asset sequencing — 2026-12-11

The RH-400 prototype sample should lead and drive the design of GalaxyGame's Catalog and Blueprint views. Do not wait for a complete visual asset library before defining and reviewing those interfaces; use the prototype sample and clearly identified placeholders where needed. This supersedes the June 17 legacy asset task's older gate that UI integration should wait until the asset library reaches a minimum coverage threshold.

Object-specific visual generation still follows the authoritative data chain: complete object blueprint first, relevant operational-data defaults and StarSim-derived properties where applicable, then Visual Bible/visual-definition/prompt translation, then coordinated generated representations. The RH-400 comprehensive concept sheet remains the primary reference for the breadth of the visual package, not an engineering authority. Visual generation must not invent missing blueprint properties or substitute for completing blueprint/operational data.

The June 17 reference contains proposed manufacturing-origin styles (Earth-manufactured, field-built/ISRU, hybrid), a detailed cycler component list and ratios, asset inventories/statuses, logo naming/statuses, terrain tile styles, storage paths, and example prompts. Later owner discussions did not confirm these specifics as current canonical rules. Keep them as historical proposals for future review; do not promote the cycler ratios, 1320 m scale, exact asset statuses, logo inventory, or prompt templates into established design without checking current blueprints and owner decisions. Corporate branding assets are also distinct from blueprint-driven object representations; their inventory and final visual standard remain open.


## Asset Registry authority boundary — 2026-12-11

The July 19 Asset Registry proposal described a global single source of truth for resources, manufactured items, units, structures, vehicles, technologies, organizations, recipes, location availability, and simulation effects. That proposal is superseded. The current design separates authorities:

- Blueprint JSON is authoritative for object identity and engineering/gameplay definition.
- Operational-data JSON supplies initial operating configuration/defaults where applicable.
- Visual definitions/profiles and render templates translate those authoritative inputs into visual representations.
- The Asset Registry is a narrow visual lookup/mapping concern for asset identity and visual-definition/render-template resolution; it is not a replacement database for game content, recipes, market values, resource availability, or simulation effects.

Do not adopt the July proposal's RES_/ITEM_/UNIT_/STRUCT_ ID formats, global registry JSON record, or embedded simulation/manufacturing/location fields as current schemas. Preserve the distinction between blueprint_id and asset_id; any mapping between them requires its own explicit contract. The July proposal is retained only as historical design material.


## Image Bible, prompt development, and Gemini consistency work — intentionally paused — 2026-12-11

The Image Bible / Visual Bible and asset-prompt work are an active, owner-directed design and experimentation workstream. The owner and ChatGPT developed the prompts and Bible together and used Gemini generation tests to evaluate how well the standards produce consistent visual assets. This work was deliberately paused while higher-priority StarSim, deployment, and blueprint/operational-data work proceeded. It was not abandoned, rejected, or superseded.

**Resume condition:** once the relevant object blueprints and applicable operational-data / StarSim inputs are updated and ready, resume the prompt and Bible work, continue controlled Gemini consistency tests, and refine the standards based on observed results. Then validate the repeatable prompt-generation path against authoritative object data, beginning with the RH-400 reference/prototype as appropriate.

The existing Bible, prompts, experiments, and historical notes are working material to preserve and continue—not rules to discard. Individual proposed details (for example exact color/shape families, lighting, material treatments, Mk1–Mk5 visual progression, manufacturing-origin finishes, animation/damage treatments, complexity levels, and prompt structure) should retain their actual experimental/approval status: do not silently promote an untested proposal into a universal locked rule, but do not label the whole Bible or prompt effort obsolete. The companion July global Asset Registry proposal remains superseded; that does not supersede the separate visual-language and prompt-development work.

The RH-400 comprehensive visual reference remains the primary example of the breadth and coordination sought across an object's representations. The resulting visual standards must be checked against current blueprint categories, the established asset hierarchy, and actual prototype-generation results.


## Legacy unit-sprite generation proposal — superseded sequencing — 2026-12-11

The July 19 unit-sprite task proposed generating 16 fixed 256px images and directly replacing sprite_00–sprite_15. That is not the current integration contract. The current surface direction is a precomputed B3 surface manifest keyed by unit identity with resolved transparent sprite paths; the renderer must consume that manifest rather than rely on a fixed sprite index as the asset identity. The existing 16 legacy sprites remain placeholder-quality and are not production assets. Do not re-crop or directly replace them, and do not enable unit rendering based on this old task. Generate unit-specific visual assets only after the relevant blueprints, operational data, and StarSim-derived inputs are complete and the surface manifest integration is ready.

## Component-detail and corporate-identity fidelity — 2026-12-12

The approved catalog representation anchors the visible identity of the complete object and its components. Feature images and close-ups must magnify or show alternate angles of the actual assemblies on that parent object; they must not substitute a merely similar design. Preserve geometry, quantities, link/wheel patterns, mounting points, interfaces, materials, finishes, and approved markings. Use the blueprint for engineering facts and approved component references for details the catalog cannot resolve. Do not invent hidden construction. A feature image that contradicts the parent catalog or blueprint fails review.

The absence of presentation text does not mean stripping legitimate physical identity from an object. Object identifiers, designations, safety markings, and approved corporate/manufacturer logos may appear when they belong to the design. Logos must come from approved project assets or approved object-specific references; image generation must not invent or approximate them. Corporate logos are versioned visual identity: use the version appropriate to the craft's or facility's design/manufacturing era, retaining approved legacy marks on older objects where appropriate. The current logo does not automatically replace every historical mark.

See the [Visual Bible & Blueprint-Driven Image Production](../technical/visual_asset_generation_and_image_bible.md) for the complete production hierarchy, component-fidelity rules, default asset scope, filenames, and the 2026-12-12 RH-400 review findings.

