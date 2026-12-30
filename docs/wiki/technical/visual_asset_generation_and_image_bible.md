---
status: active
last_updated: 2026-12-29
authority: owner-directed visual production workflow
---

# GalaxyGame Visual Bible & Blueprint-Driven Image Production

This page is the practical entry point for producing consistent GalaxyGame image assets from an object blueprint. It connects the existing visual philosophy, approved visual profiles, visual definitions, render guidance, owner-approved presentation decisions, and the RH-400 reference package into one repeatable workflow.

The intended user workflow is deliberately simple:

1. The owner supplies a blueprint JSON.
2. The image-generation assistant reads this page and the applicable referenced standards.
3. The blueprint determines what the object is; the Visual Bible determines how GalaxyGame objects are represented.
4. The assistant generates the applicable images as separate, individually saveable outputs.
5. The same approved object design is carried through every representation.

This is a production workflow and documentation entry point. It does not claim that the repository's development-time PromptCompiler currently performs every step automatically.

## Authority and source hierarchy

Use the following sources in this order. Do not make the owner restate standards that are already documented here.

1. **Object blueprint JSON — engineering authority.** Use it for object identity, geometry, dimensions, construction, components, materials, interfaces, and other properties it actually defines. Do not infer engineering facts from a concept image.
2. **Operational-data JSON — operating-state context where relevant.** Use it only for visible operating configuration or state that the requested representation needs. It does not replace the blueprint's physical definition.
3. **GalaxyGame Visual Philosophy** ([reference](../../reference/asset-generation/VISUAL_PHILOSOPHY.md)) — the foundational principles: grounded, functional, progressive, modular, industrial, human, simulation-first, location-agnostic, and consistent.
4. **Applicable canonical Visual Profile** — use the profile referenced/resolved for the object, when one exists and applies to its asset family. A profile's locked materials, finish, markings, and manufacturing character must not be casually reinterpreted. For example, `precision_industrial_v1` is explicitly scoped to components, equipment, units, and vehicles; do not automatically apply it to every structure or facility.
5. **Object Visual Definition** ([template](../../reference/asset-generation/VISUAL_DEFINITION_TEMPLATE.md)) — use its recognition features, visual priorities, silhouette, materials, and other object-specific appearance facts when an instantiated definition exists. Do not invent a missing Visual Definition and pretend it is canonical.
6. **Render-type guidance** — apply the appropriate camera, background, framing, and output rules for the particular image being generated. Existing production templates may be scoped to the in-game top-down sprite pipeline; do not incorrectly apply those rules to a catalog sheet, engineering drawing, or exploded view.
7. **Approved object-specific image references** — once a catalog design is approved, use it as the visual identity reference for every later representation of that same object. It anchors the generated design; it does not override blueprint facts.
8. **RH-400 comprehensive visual package** ([Catalog/Blueprint wiki reference](../ui/06_catalog_blueprint_and_visual_assets.md#primary-visual-reference-complete-rh-400-asset-concept-sheet)) — use it to understand the breadth and coordinated presentation of an asset package, not as the engineering design or universal color/material profile for every object.

If sources conflict, preserve the authority order above. Identify the conflict instead of silently blending incompatible instructions. If a required engineering fact is absent, do not fabricate it; ask one focused question when the omission prevents a faithful image, or clearly mark a non-authoritative visual assumption for owner review.

## What the Visual Bible governs

The visual system is shared across GalaxyGame objects, while each object retains its own engineering identity. The generation process must preserve:

- one recognizable object identity across every view and image;
- the applicable GalaxyGame visual language and approved profile;
- the blueprint's actual silhouette, proportions, major assemblies, materials, and functional features;
- consistent materials, colors, markings, lighting, and construction character between images of the same object;
- functional details rather than decorative additions;
- location-agnostic object design unless the blueprint itself defines a location-specific variant;
- visual complexity appropriate to the asset's in-game purpose.

Do not copy RH-400 tracks, hull geometry, hazard markings, or other object-specific features onto unrelated objects. RH-400 is a coordinated presentation and package reference; its particular design language is inherited only where an applicable approved Visual Profile says so.


## Manufacturing appearance is capability-driven, not location-driven

**OWNER-CONFIRMED VISUAL DIRECTION**

Do not give an object an “Earth,” “Luna,” “Mars,” or other location-specific manufacturing style merely because it is built at that location. The same blueprint design can be manufactured anywhere that has the required facilities, materials, processes, and technical knowledge/training. Its visible manufacturing character should reflect the actual process/capability and selected materials—not the planet or settlement name.

Keep **blueprint generation** (the design revision, such as Mk1 or Mk2) separate from **industrial technology level/manufacturing capability** (the processes, precision, tooling, and quality a facility can achieve). A higher-capability facility can produce an older blueprint generation to a more refined manufacturing standard without changing that blueprint into a newer design. Material choice and grade may also affect visible texture and finish where the blueprint permits alternatives.

Use verified blueprint, operational, manufacturing-capability, and material data to determine those visual differences. Do not invent technology-level tiers, manufacturing methods, or material substitutions from a location name. If the required production information is absent, preserve the approved object design and applicable Visual Profile, and flag the missing visual input rather than assuming a geographic style. See [Unit & Manufacturing Blueprints](../engineering/unit_and_manufacturing_blueprints.md) for the underlying manufacturing-capability and design-generation distinction.

## Owner-confirmed catalog presentation

**ESTABLISHED PRESENTATION RULE — 2026-12-11**

The standard object catalog image is one white-background catalog sheet containing five coordinated views of the same object:

- **Upper row:** two large three-quarter product views, normally complementary front and rear angles.
- **Lower row:** three smaller orthographic/supporting views of the same object. Use top, front, and rear views where those are the useful views for the object.
- All five panels depict the same exact design, proportions, components, materials, colors, and markings.
- Use a clean white background throughout, consistent neutral studio lighting, and restrained contact shadows.
- The object is fully visible in every panel; do not crop important components.
- No black or colored background, environmental scene, UI frame, presentation title, specifications, captions, filenames, or decorative text.
- Preserve object-identity markings that are part of the approved design, including its identifier/designation and approved corporate or manufacturer logos. Do not invent, substitute, redraw, or alter these marks; use the approved logo assets and design data. View labels (TOP VIEW, FRONT VIEW, REAR VIEW) are presentation text and are not included by default.

This five-view catalog sheet is one deliverable. It is not permission to combine the rest of the asset package into a single contact sheet.

## Individual image deliverables

Generate each applicable representation as its own image. Do not create a complete RH-400-style asset contact sheet unless the owner explicitly asks for one.

| Image type | Standard presentation | Applicability |
|---|---|---|
| **Five-view catalog sheet** | The five-view layout above; white background; same object in all five panels | **Core asset — generate for every blueprint-driven object** |
| **Engineering blueprint** | Technical line drawing, white background, crisp monochrome linework; orthographic views appropriate to the object | **Core asset — generate for every blueprint-driven object**; show only views supported by the design |
| **Catalog / inventory icon** | One isolated, compact representation; 64×64 target; plain white background; no frame, border, badge, or UI treatment | **Core asset — generate for every blueprint-driven object** |
| **Game sprite** | One isolated game-scale representation on a plain white background, composed for its intended world view | **Core asset — generate for every blueprint-driven object**; the appropriate form may be a Surface, Settlement, or Space representation |
| **Exploded view** | One standalone isometric exploded illustration; major assemblies separated clearly while preserving their actual relationships; white background | Optional; when the blueprint defines meaningful assemblies and the view adds value |
| **Animation / operating-state images** | Separate individual images for idle, moving, and working states, if eventually required; preserve camera, scale, silhouette, and object identity within a state family | **Future work**; do not generate by default until the relevant Surface, Settlement, or Space view requirements and state usage are defined |
| **Damage / condition images** | Separate damaged and destroyed representations based on defined or owner-approved damage states | **Future work**; do not invent damage mechanics or generate by default |
| **Encyclopedia / context render** | Standalone explanatory scene using an appropriate environment only when context is part of the requested image | Optional |
| **Construction / deployment sequence** | Individual stages showing only blueprint-supported assemblies and deployment steps | Optional; when the blueprint or deployment data defines the sequence |
| **Recognition-point details** | Individual close-up images of important visual recognition features and assemblies | Optional; each close-up is its own image, not a combined strip |

### Engineering blueprint is not an exploded view

These are separate deliverables:

- The **engineering blueprint** is a technical line drawing. Use clear, crisp monochrome linework and the useful orthographic projections (such as side, top, front, and rear) shown by the RH-400 reference. It is not a shaded 3D product render. The generated drawing layer must not contain changeable dimensions, numerical values, units, dimension arrows/extension lines, callout text, labels, part-number lists, specification tables, or other variable annotations. Leave the appropriate visual space for the separate annotation layer described below. If an approved physical identifier or corporate logo is genuinely part of the depicted object's physical design, preserve it using approved design data/logo assets; do not confuse such physical markings with drawing annotations.
- The **exploded view** is a 3D-style assembly illustration. Separate the actual major components/subassemblies enough to show how the object fits together. Do not invent parts, duplicate components, or bake changeable labels, quantities, or specifications into the image.

## Data-driven values and blueprint annotations

**OWNER-CONFIRMED DATA OWNERSHIP RULE — 2026-12-29**

The generated image and the displayed technical/catalog information are separate layers. **Blueprint and operational JSON files are the source of truth for displayed values; generated pixels are not.** This applies to catalog presentations and engineering blueprint views.

- **Generated visual layer:** supplies the object's appearance, geometry as visually represented, materials, assemblies, orthographic linework, camera/view composition, and other non-text visual content. It must not bake in dimensions, measurements, capacities, rates, costs, technical values, labels, or specification text that may change.
- **Data-driven presentation layer:** supplies the visible dimensions, dimension arrows and extension lines, callouts, labels, units, title-block fields, specification panels/tables, and other changeable annotations. It reads the current authoritative JSON values and composes them at presentation time, separately from the generated source image. The overlay may be rendered over the drawing or alongside it in the Catalog/Blueprint UI; it must remain independently data-bound rather than becoming a permanently baked image.
- **Blueprint JSON:** supplies physical and engineering facts only where those fields are defined, including object identity, dimensions, mass, volume, materials, components, interfaces, and other physical properties.
- **Operational-data JSON:** supplies operating configuration, capacities, rates, power/fuel values, and other operational facts only where those fields are defined. It does not replace the blueprint's engineering definition.
- **Field ownership:** for every displayed value, identify the authoritative JSON file and field/path. Use the units and meaning defined by that source. Do not copy a value from a reference image, infer a missing value from proportions, or silently substitute a similarly named field from another data source.
- **Missing or conflicting data:** omit an unsupported annotation or mark it unavailable according to the UI's established convention; report conflicting source fields for review. Never invent a number to make a drawing look complete.

For engineering blueprint views, the generated image provides the clean drawing and view layout. Dimension lines, arrows, extension lines, leaders, numerical dimensions, units, and specification/title-block values are composed by the separate data-driven layer. Their placement and visual treatment may follow an approved drawing/render template, but the displayed value itself must always be bound to its authoritative JSON field. Updating a JSON value must update the displayed annotation without requiring regeneration of the underlying image.

For catalog views, keep the five-view catalog image free of specification text and changeable numerical values. Catalog facts shown in adjacent panels, tables, or other UI presentation must be bound to their authoritative JSON fields. Do not render a catalog sheet containing a hard-coded specification panel as a substitute for the data-driven UI.

### RH-400 blueprint quality and first-pass target

The RH-400 engineering blueprint in the comprehensive reference package is the visual-quality and coordinated-layout benchmark for future blueprint outputs. Reproduce the qualities that make that panel useful: a balanced multi-view drafting sheet; side and top views arranged on the left with front and rear views on the right; crisp, fine monochrome technical linework; consistent orthographic proportions; a restrained drafting grid; clear spacing between projections; and dedicated space for dimension annotations and a compact specification block. The reference's dimensions and specification panel demonstrate the intended annotation categories and layout, but their embedded numbers and text are examples only: they are not data sources and must not be copied into generated images. The view captions and annotation graphics belong to the separate presentation/template layer, while every changeable displayed value is bound to its authoritative JSON field.

The production goal is a faithful first-pass result: supply the image model with the correct blueprint-derived object facts, applicable Visual Profile/Definition, approved RH-400 quality reference, and representation-specific instructions before generation. Review the generated geometry and views against the source blueprint. First-pass fidelity is a quality target, not a guarantee of deterministic image generation; record any drift or correction rather than accepting a plausible but inaccurate result.

## Background, text, and presentation rules

**Default background for every asset is plain white.** This applies to catalog sheets, engineering blueprints, inventory icons, game sprites, exploded views, and other standalone asset images. Do not use transparent backgrounds by default. We can revisit background treatment—including transparency—after the catalog UI is further along and its actual display requirements are clearer.

No image frames, borders, badges, panels, or UI containers. Present the object directly on the white background. Environmental scenes are not a default; use one only when the owner explicitly requests a context render.

Never switch an asset background to black, charcoal, colored, transparent, or scenic unless the owner explicitly approves that treatment for the particular asset. The default is artwork without presentation/UI text: no filenames, view labels, titles, specification panels, feature captions, watermarks, decorative borders, or UI framing. **Object markings are different:** preserve identifiers, designations, safety markings, and corporate/manufacturer logos when they are part of the approved physical design and supported by the blueprint/JSON or approved visual references. Logos must come from the project's approved logo assets (including the established logo library under `galaxy_game/data/images/logos/`); never let image generation invent a corporate logo or substitute an unapproved one. The established GalaxyGame brand reference is `Luminous Blue Spiral Galaxy Icon.png`; do not replace it with a newly invented wordmark. Keep descriptive names, specifications, and other UI content in JSON/UI data. Add presentation text only when explicitly requested.

## Core asset package and optional extensions

Every blueprint-driven object receives the same four core deliverables:

1. **Five-view catalog sheet** — the approved white-background layout: two large perspective views above three supporting views.
2. **Engineering blueprint** — a standalone technical line drawing with useful orthographic views; omit presentation text while preserving approved physical identifiers/logos where they are part of the depicted design.
3. **Catalog / inventory icon** — an isolated 64×64-target image on a plain white background, without a frame or UI treatment.
4. **Game sprite** — an isolated, plain-white-background representation composed for the object's intended game view. The view context determines whether this is a Surface, Settlement, or Space representation; do not assume every object uses the same camera or scale.

These four assets are the default generation scope for a new blueprint. Each is a separate image file, except that the catalog sheet itself intentionally contains its five coordinated views.

Additional images are extensions, not part of the default generation batch. Generate them only when requested or when a clearly established game requirement makes them useful: exploded views, encyclopedia/context renders, construction/deployment stages, and recognition-point close-ups.

**Animation frames and damage states are deferred future work.** Their use has not yet been defined well enough to make them standard outputs. They may ultimately belong to Surface, Settlement, or Space presentations, depending on how those views represent deployed objects and operational condition. Do not generate idle/moving/working frames or damaged/destroyed variants by default, and do not infer game mechanics from the RH-400 concept sheet.

The RH-400 reference demonstrates a comprehensive possible package, not the minimum required package for every object.

## Component and feature-level visual fidelity

A feature image, component close-up, or assembly detail must depict the actual component belonging to the approved parent object. It is not a new design exercise and must not become a merely similar substitute.

Use this evidence hierarchy for component details:

1. **Blueprint JSON** defines the component's engineering identity, quantities, interfaces, geometry, materials, and relationships to other assemblies wherever those facts are specified.
2. **Approved five-view catalog image** anchors the visible appearance and placement of the component on the complete object.
3. **Approved component/feature references** provide additional detail for areas that the catalog views do not resolve. Once approved, these become the visual reference for later views of that component.
4. **Operational data** may inform a requested operating configuration, but must not change the underlying component design.

For every component or feature image:

- Preserve the component's actual shape, proportions, quantity, arrangement, link/wheel/fastener patterns, mounting points, joints, interfaces, materials, colors, finishes, wear, and approved physical markings where visible or defined.
- A close-up should be a magnified or alternate-angle representation of the component shown on the approved parent object—not an independently redesigned interpretation.
- Do not add, remove, duplicate, simplify, or substitute mechanical elements to make the close-up more visually appealing.
- Do not infer hidden construction from an attractive guess. If the blueprint and approved references do not establish a hidden detail, omit it, keep it visually indeterminate, or ask for another reference when the detail is necessary.
- Preserve approved object and corporate identity markings when they belong on the component. Use the correct approved logo version for the object's design/manufacturing era; do not invent or modernize branding.
- If a component cannot be matched confidently to the parent object, treat the output as unapproved and request clarification or a better reference rather than accepting a similar-looking part.

**Parent-child fidelity rule:** the complete object establishes the identity of its components; component detail images must remain faithful to that parent design. A component close-up that contradicts the catalog or blueprint fails review.

## Asset folder and filename convention

Store each object's generated assets together under its own object-ID folder beneath the catalog asset root. The folder supplies the object identity, so filenames inside it should describe the asset role and **must not repeat the object ID**.

Example for the RH-400:

```text
catalog/
└── rh400/
    ├── inventory_icon_64.png
    ├── catalog_render_5view.png
    ├── surface_sprite_48.png
    ├── surface_idle_48.png
    ├── surface_moving_48.png
    ├── surface_harvesting_48.png
    ├── damage_damaged_48.png
    ├── damage_destroyed_48.png
    ├── engineering_blueprint.png
    ├── exploded_view.png
    ├── encyclopedia_render.png
    ├── deploy_01_chassis.png
    ├── deploy_02_superstructure.png
    ├── deploy_03_front_assembly.png
    ├── deploy_04_systems_online.png
    └── features/
        ├── scoop_blade.png
        ├── tracks.png
        ├── conveyor.png
        ├── sensor_array.png
        └── rear_assembly.png
```

Apply the same pattern to every object: `catalog/<object_id>/inventory_icon_64.png`, not `catalog/<object_id>/<object_id>_inventory_icon_64.png`. Use concise, stable, descriptive filenames; include dimensions or state where they distinguish variants. Use subfolders only where they help group related deliverables. Each file remains an independent image asset.

### Filename is delivery metadata, never image content

A filename identifies the saved asset in the project; it is not part of the artwork. **Never render a filename, file extension, object-ID filename, or download label into the pixels.** This applies even when the generation prompt includes the intended filename. The image should contain the object and its approved physical identity markings, but no filenames or presentation/UI labels unless explicitly requested.

For every generated image, the assistant must maintain an explicit asset-to-filename mapping:

| Deliverable | Canonical filename |
|---|---|
| Five-view catalog sheet | `catalog_render_5view.png` |
| Engineering blueprint | `engineering_blueprint.png` |
| Catalog / inventory icon | `inventory_icon_64.png` |
| Game sprite | Use the view-specific name, such as `surface_sprite_48.png` or `space_sprite_48.png` |
| Exploded view | `exploded_view.png` |
| Encyclopedia / context render | `encyclopedia_render.png` |

These names are relative to the object's folder (for example, `catalog/rh400/catalog_render_5view.png`). Use the appropriate role name for optional assets; do not label a single-view render as the five-view catalog sheet.

The generation service may assign its own download filename (for example, `RH-400 Regolith Harvester Render-3.webp`). That automatic name is not the project's canonical asset name. After generation, rename or copy the output to the canonical filename before presenting it for download whenever the file-handling workflow supports this. If direct renaming is not available, provide an explicit mapping from the downloaded filename to its required project path. Never leave the owner to infer which output belongs in which slot.

**Example of a defect to reject:** an image has the text `rh400_catalog.png` printed along its bottom edge but downloads as `RH-400 Regolith Harvester Render-3.webp`. Both are wrong as identifiers inside the artwork. Regenerate without the baked-in filename; then deliver the clean image under the correct role-based filename (or provide the exact rename mapping).

## Identity continuity and generation sequence

For a new blueprint-driven asset package:

1. Read the supplied blueprint completely enough to identify the object, dimensions, materials, assemblies, and required recognition features. Check operational data only when relevant to the requested visible state.
2. Resolve and read the applicable Visual Profile, Visual Definition, and render-type guidance. If an applicable source is missing, do not pretend it exists or substitute an unrelated profile.
3. Generate the five-view catalog sheet first. This establishes the object-specific visual anchor.
4. Use the approved catalog sheet (or an already-approved image supplied by the owner) as a visual reference for every subsequent image of that object. Preserve its geometry, proportions, component placement, materials, colors, approved markings/logos, and construction character. For component close-ups, also apply the Component and feature-level visual fidelity rules; use a more detailed approved component reference when available.
5. Generate the remaining applicable deliverables one at a time, each as a separate image. A catalog sheet may contain its five coordinated views; other deliverables must not be merged into a multi-asset sheet.
6. Review each image against the blueprint and the approved catalog anchor before proceeding. Correct drift rather than accepting a different-looking version of the object.
7. If a view cannot faithfully show a component because it is hidden or not defined, do not invent an alternative design to make the panel look interesting.

The owner should be able to invoke this process with a short instruction and a blueprint attachment. The assistant is responsible for reading the standards and assembling the detailed per-image generation instructions.

## Reusable owner prompt

Use this short prompt with a supplied blueprint JSON:

> **Use the GalaxyGame Visual Bible and the attached blueprint JSON. Read the Visual Bible and its referenced production standards, then generate the four core visual assets for this object: the five-view white-background catalog sheet (two large views above three smaller views), a standalone engineering blueprint, a catalog/inventory icon on a plain white background, and a game sprite on a plain white background suited to the object's intended Surface, Settlement, or Space view. Generate each as its own individually saveable image, with the five catalog views together only in the catalog sheet. Generate the catalog first and use its approved design as the visual reference for the other core assets. For every generated image, keep changeable dimensions, numerical values, units, labels, dimension arrows, leaders, callouts, and specification text out of the image pixels. For the engineering blueprint, generate clean technical linework and orthographic views; separately prepare the annotation content by binding each displayed value to its authoritative field in the supplied blueprint or operational JSON, with the correct units. Catalog facts likewise belong in separate JSON-driven UI content, not in the catalog image. Never copy values from a reference image or invent missing values. If a separate data-driven presentation layer cannot be produced in the current workflow, provide the field-to-value mapping and identify the integration gap rather than baking values into the artwork. Do not generate animation frames or damage states; those are future work. Generate optional extras such as exploded views or close-ups only if I ask for them. Follow the blueprint and documented standards; do not invent engineering details or combine separate assets into a contact sheet.**

If the owner asks for a particular image only (for example, “exploded view”), generate only that image using the same source hierarchy and identity rules.

## Consistency and validation

Image generation is probabilistic; a text prompt alone cannot guarantee pixel-identical or perfectly repeatable output. Consistency comes from using the same source documents, the same applicable profile/template, the same approved catalog reference, fixed per-asset presentation rules, and review against the blueprint.

Before accepting an image, check:

- Is it recognizably the same object as the approved catalog design?
- Are the silhouette, proportions, components, materials, colors, and markings supported by the blueprint and applicable visual sources?
- Is the correct background, camera/view type, lighting, and composition used for this deliverable?
- Is the image a single standalone deliverable (except for the five views within the catalog sheet)?
- Do component and feature images faithfully depict the corresponding assemblies on the approved parent catalog object, with no altered geometry, quantities, wheel/link patterns, mounting details, materials, or finishes?
- Are all visible object markings and corporate logos supported by approved design data or exact approved logo assets, using the correct approved identity version for the object's era, with no invented or substituted branding?
- Has any unwanted filename, presentation label, title, UI framing, decorative content, or invented hardware been introduced?
- Are all view panels internally consistent with one another?

A generated image is a visual asset candidate, not a replacement for the blueprint, a CAD model, or a fabrication-ready engineering drawing.

## Prompt experiments and what they established

The RH-400 and I-beam ChatGPT/Gemini comparisons are preserved experiments, not obsolete prompt drafts. The controlled runs tested prompt structure, profile composition, feature-priority handling, color anchoring, and safeguards. The validation report records which findings were treated as validated architecture or practice and which remained experimental. Frozen run prompts and test specifications must remain unchanged so their results remain interpretable.

- [Asset Generation Pipeline Validation](../../reference/asset-generation/ASSET_GENERATION_PIPELINE_VALIDATION.md) — experiment summary and evidence classification.
- [Profile Composition Assessment](../../reference/asset-generation/PROFILE_COMPOSITION_ASSESSMENT.md) — why hierarchical profile composition was introduced and what remained unimplemented.
- [RH-400 Run 04 architecture experiment](../../reference/asset-generation/rh400_run04_architecture_experiment.md) — frozen controlled test.
- [RH-400 Run 05 prompt](../../reference/asset-generation/rh400_run05_profile_composed_prompt.txt) and [Run 06 prompt](../../reference/asset-generation/rh400_run06_profile_composed_prompt.txt) — frozen follow-on comparisons.

These experiments inform how the production prompt is assembled; they do not mean the owner must manually provide or approve a long generated prompt for each image package. The reusable owner prompt above is intentionally short and points back to this documentation. The development-time PromptCompiler/standalone execution question is a separate tooling task and must not be confused with this manual assistant workflow.

## Existing source documents and status

These sources remain relevant and should be read according to their actual scope and approval status:

- [GalaxyGame Visual Philosophy](../../reference/asset-generation/VISUAL_PHILOSOPHY.md) — active foundation.
- [Visual Profile: precision_industrial_v1](../../reference/asset-generation/VISUAL_PROFILE_precision_industrial_v1.md) — canonical but limited to its stated asset families; not a universal style for every structure or facility.
- [Visual Definition Template](../../reference/asset-generation/VISUAL_DEFINITION_TEMPLATE.md) — appearance-data schema and field guidance; individual instances must be verified.
- [Production Asset Render Template v1.0](../../reference/asset-generation/PRODUCTION_ASSET_RENDER_TEMPLATE_V1.0.md) — production sprite rendering contract; do not apply its top-down/transparent rules indiscriminately to presentation images.
- [Design Research Index](../../reference/asset-generation/DESIGN_RESEARCH_INDEX.md) — maps historical research to asset-specific specifications.
- [Asset Generation Architecture](../../reference/asset-generation/ASSET_GENERATION_ARCHITECTURE.md) — development-time pipeline design.
- [Asset Prompt Compiler Contract](../../reference/asset-generation/ASSET_PROMPT_COMPILER_CONTRACT.md) — compiler input/output boundary.
- [Asset Generation Pipeline Validation](../../reference/asset-generation/ASSET_GENERATION_PIPELINE_VALIDATION.md) — distinguishes validated architecture/practice from experimental findings.
- [Catalog, Blueprint & Visual Asset Architecture](../ui/06_catalog_blueprint_and_visual_assets.md) — Player-facing Catalog/Blueprint intent and RH-400 reference package.

**Important historical distinction:** the file named `2026-07-19-HIGH-DESIGN-GALAXYGAME_ICON_BIBLE.md` is not present as an approved canonical document in the current repository. Its legacy proposal was moved to the the separate work-tracking system reference archive and explicitly marked unapproved on 2026-12-11. Do not silently treat its proposed color/shape semantics, lighting, material library, tech-level appearances, manufacturing-origin treatments, animation/damage rules, complexity levels, or prompt templates as owner-approved canon. The owner-directed Image Bible / Visual Bible and Gemini consistency work remains active working material and should be continued and reconciled deliberately; it was not abandoned or superseded.

This page records the current production entry point and the owner-confirmed presentation rules above. It does not silently promote every historical proposal or experimental result into a universal standard.

## Owner review findings and pause point — 2026-12-12

Today's RH-400 asset-generation review clarified and tested the production rules below. This records observed results; it does not claim that the workflow is automated or that every asset has passed final approval.

### Confirmed asset presentation

- The standard catalog deliverable remains one coordinated five-view sheet: two large three-quarter views above three supporting views, all on white.
- The four default deliverables remain separate files: five-view catalog sheet, engineering blueprint, inventory icon, and game sprite.
- The engineering blueprint is a technical line drawing, not a shaded render.
- Inventory icons and game sprites are standalone images: no frame, border, badge, or UI container. White is the default background; do not switch to transparency or another background without an explicit decision.
- Do not bake filenames, download names, presentation captions, view labels, titles, or specification panels into standalone asset images. The saved filename is delivery metadata and must map to the canonical project filename.
- Exploded views and feature close-ups are optional extensions, not required in every object's default generation batch. Animation frames and damage/condition states remain future work until their game-view usage and requirements are defined.

### Object identity, physical markings, and corporate identity

The no-presentation-text rule is not a blanket prohibition on text or logos that physically belong to the designed object.

- Preserve blueprint/data-supported object identifiers and designations (for example, RH-400 / REGOLITH HARVESTER) in their intended physical locations.
- Preserve approved physical safety markings and other design-defined markings.
- Corporate and manufacturer logos are permitted only when sourced from approved project logo assets or approved object-specific references. Never invent, approximate, redraw, or substitute a logo during image generation.
- Corporate identity is versioned. Select the approved logo version appropriate to the craft, facility, manufacturer, and design/manufacturing era. A newer corporate logo does not automatically replace a legacy logo on older equipment. Retain approved legacy versions for historically appropriate use.
- A complete branded presentation may use approved logos and data-driven presentation content, but that is a separate presentation asset—not the default standalone game asset.

### Component-level fidelity: observed RH-400 failure

A generated RH-400 track feature image did not faithfully match the track assembly shown on the approved five-view catalog image. The close-up changed the track-link/block geometry, wheel arrangement and scale, end-wheel/hub treatment, and side protection. It looked plausible as a tracked-vehicle component, but it was not the RH-400's actual component design.

This confirms why feature images must be treated as component magnifications or alternate views of the approved parent object, not independent redesigns. The blueprint defines supported engineering facts; the approved catalog anchors visible identity and placement; approved component references resolve details not visible in the catalog. Do not guess hidden construction. Reject a close-up when its geometry, quantities, pattern, mounting, materials, or finish contradict the parent object or blueprint.

### Current pause point

The RH-400 generation exercises were sufficient to expose and document the remaining consistency problem. Further image generation is intentionally paused. When this work resumes, use the RH-400 as the validation object and check the component-detail process against its approved catalog and blueprint before expanding to other objects. Preserve the existing Gemini prompt experiments and historical visual references; do not replace them with a competing prompt system or silently promote untested experimental ideas into universal rules.

