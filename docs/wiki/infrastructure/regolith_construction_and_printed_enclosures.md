---
title: Regolith Construction and Printed Enclosures
category: Infrastructure
status: LIVE (owner-confirmed direction; implementation partially verified)
last_updated: 2026-12-11
---

# Regolith Construction and Printed Enclosures

## Purpose and scope

GalaxyGame already has an early regolith shell-printing capability whose initial practical purpose was to print protective shells around deployed inflatable storage tanks. That limited first use was intentional. The original system was built to meet an early settlement need, with the expectation that the construction capability could expand later.

Do not interpret the tank-focused implementation as the final limit of the construction concept. Equally, do not assume that the current tank workflow already supports general-purpose building shells, arbitrary geometry, variable section thickness, or quantified radiation shielding. Those capabilities require review and, where necessary, further development.

This page records the durable design direction. Detailed code contracts, task history, and implementation findings belong in the linked technical references and review tasks.

## Established design direction

- **Construction is physical work.** Printed shells and enclosures are constructed from available feedstock, using suitable printers, power, equipment, and time. They are not instant inventory outputs or abstract protection toggles.
- **Construction jobs remain distinct from manufacturing jobs.** The established architecture keeps `ConstructionJob` as the permanent, progress-tracked model for surface construction such as shell/seal printing. The ordinary `Job` model handles smaller manufacturing/processing work. Do not merge shell printing into the ordinary manufacturing job path merely because both consume time and materials.
- **The first implemented use is tank protection.** A regolith shell is printed around a deployed inflatable tank to provide a protective outer structure. The tank remains the pressure vessel; its printed shell is a protective enclosure, not a replacement pressure boundary.
- **The capability is intended to expand.** The same broad construction capability may eventually support protective shells around habitats and facilities, printed enclosure sections, and other locally constructed protective structures where the printer and construction process are suitable.
- **Thickness is a construction choice.** The intended geometry-driven model uses target thickness as a construction parameter. Greater thickness should affect material demand, resulting mass, and construction effort/time. A blueprint may supply a default; the construction request may select an allowed value appropriate to the application and local conditions.
- **Construction conditions are evaluated at build time.** Environmental conditions relevant to a build inform the chosen design. The resulting physical thickness and construction properties belong to the completed structure and should not silently change when the environment later changes.
- **Local materials matter.** Regolith feedstock and any required additives or reinforcement must be available, qualified for the process, and accounted for. The system should not assume all regolith compositions or printer generations can produce every material or geometry.
- **Physical capability constrains the result.** Printer generation, feedstock, geometry, structural requirements, installation access, and the host structure's limits determine what can actually be printed.

## Construction configuration and resulting structure

Keep these concerns distinct:

| Concern | Responsibility |
|---|---|
| Physical blueprint or host design | Defines the object being enclosed or built, its geometry, dimensions, physical limits, and any default construction parameters. |
| Construction request/configuration | Selects the target geometry and permitted thickness or other construction options for this particular job. |
| Printer and feedstock capability | Determines supported materials, geometry, dimensions, precision, throughput, and process limits. |
| Construction job | Tracks required materials, work, progress, and the selected construction parameters. |
| Completed physical result | Retains the actual built dimensions, thickness, materials, mass, and supported protection/structural properties. |
| Operational data and installed units | Describe how the resulting facility or equipment is operated; they do not replace the physical construction record. |

Do not put a construction choice into operational data merely because it is selected when a job is submitted. If a value determines the physical result, it must be captured in the construction definition/job and retained on the resulting asset as appropriate.

## Thickness, shielding, and structural performance

A thicker regolith shell can provide more material between the protected asset and the external environment, but thickness alone is not a complete radiation-protection model. Radiation performance depends on the radiation environment, material composition, geometry, and secondary-particle effects. Structural strength, impact protection, thermal behavior, sealing, and radiation shielding are related but distinct performance questions.

The current tank-shell implementation includes a construction-time thickness calculation using coarse atmospheric-pressure bands, a binary magnetosphere adjustment, and a minimum thickness floor. This is existing game logic, not a validated engineering model or a general shielding-performance calculation. Do not treat its numerical values as established engineering specifications for habitats, facilities, or other worlds.

The broader design may support:
- A default thickness with an allowed construction-time override.
- Different thicknesses in different sections, if the geometry and printer model support it.
- Local reinforcement or additional protective layers.
- Regolith shells printed around an existing facility or habitat, where access, foundations, utilities, and construction staging permit.
- Additional materials or layers where regolith alone does not provide the required performance.

Variable thickness by section, composition-dependent protection ratings, and the construction of complete building shells are **design questions to investigate**, not verified current capabilities.

## Relationship to other construction systems

Keep these three printer roles distinct; do not collapse them into one assumed universal printer:

- **General fabricator — `3d_printed_fabricator_mk1`:** the early single general-purpose printer for mixed structural work, including panels, I-beams, and supports. Its P1-versus-P2 placement remains open with the solar-farm power audit.
- **Large-format construction printer — currently `regolith_shell_printer_mk*`:** a separate boom-style printer for large structures. Its first P1 job is protective shells around the tank-farm tanks, after the tanks have been deployed and partially filled/inflated by the PVE/TEU process chain. Tank shells are the first use, not the printer's only intended use. “Shell Printer” is a working name; the rename is **PENDING**. Keep the current identifier until a rename task defines the final name/ID.
- **`planetary_i_beam_printing_unit`:** a later dedicated industrial I-beam production line for sustained/high-volume demand. It is not bootstrap equipment and is not part of Demo, P1, or P2.

Most processes can use raw regolith as a bootstrap fallback. For printed construction, prefer feedstock after large particles and volatiles have been removed, producing a finer, more consistent, less-sharp material. Heating during processing helps condition/reshape it. Depleted or processed feed is preferred for print quality, but shells do not hard-require depleted feed.

These systems may share feedstock qualification, material calculations, construction-job tracking, and common physical-property conventions. Their supported outputs and limits must still be verified individually.

## Construction-job model decision

Shell and seal printing were moved onto `ConstructionJob` during the April 2026 Phase 8 work:

- `ConstructionJob` received shell/seal job types and geometry-specific fields, including `inflatable_id`, `structure_port_id`, `target_thickness_mm`, and `regolith_source_settlement_id`.
- The shell/seal services and game-loop queries were migrated away from the standalone `ShellPrintingJob` and `SealPrintingJob` models.
- The standalone shell/seal job models and tables were retired.

A May 2026 proposal to merge all construction work into the ordinary `Job` model was explicitly cancelled after architectural review. The settled distinction is:

- `ConstructionJob`: progress-tracked surface construction, including shell printing, seal printing, habitat/facility construction and other physical construction work.
- `Job`: smaller timer-based manufacturing and processing work.
- `OrbitalConstructionProject`: orbital and large-craft construction.

Do not revive the cancelled unification proposal or treat shell printing as ordinary manufacturing. The May 27–28 legacy-job migration reaffirmed that `ConstructionJob` remains a permanent separate model.

## Recovered history of the first implementation

The earlier work deliberately split the first tank-protection need into two small concerns. These records are now consolidated here; the old task/synthesis files are not the ongoing source of truth.

- **Tank status tracking (June 2026):** the mission deployment-stage handler was extended to record a simple `operational_data['shell']` status and thickness marker alongside deployment progress. The chosen first-use representation was `status: intact` and `thickness_cm: 2.0`. The task explicitly called for a loose, additive status/capacity-style flag—not continuous stress, damage, or degradation simulation. Damage was to be introduced only by a separate explicit event if needed. This marker records the mission-stage outcome; it must not be confused with proof that a physical construction job completed.
- **Construction-time thickness (August 2026):** the shell-printing service was refined to derive a build-time thickness from atmospheric-pressure bands and a binary magnetosphere adjustment, with a minimum thickness floor. The resulting value was stored in `ConstructionJob.target_thickness_mm`. The design rule was that the physical shell's thickness is fixed at construction time rather than recalculated as the environment changes.
- **Service tests and material metadata (August 2026):** previously skipped tests were enabled for job-to-target association and preservation of material composition in job metadata. The historical synthesis traced composition through material calculation, availability checks, consumption, and job creation. These were narrow correctness fixes, not a general geometry/material model.
- **Earlier construction-job architecture (April 2026):** shell/seal printing was intended to be represented as geometry-driven `ConstructionJob` work, not as an inventory item manufactured by the ordinary component-production chain. The job schema added target-specific fields including inflatable/structure references, target thickness, and regolith-source information.

These milestones explain why both a simple mission-stage shell marker and a separate construction-job workflow exist in the history. The current code review must establish whether they are still coordinated and which one is authoritative. The June value of 2.0 cm and the later service's millimetre thickness calculation must not be silently treated as equivalent or mutually synchronized.

## Scope of the initial implementation

The first implementation was intentionally narrower than the long-term direction: it addressed printing a protective shell around an inflatable tank. The current service, job fields, and tests should be understood in that context.

A later review must establish which parts are reusable foundations and which are tank-specific assumptions. In particular, verify the full path from construction request through printer validation, material calculation and consumption, job progression, completion, and persistent properties on the resulting asset.

## Open questions for the construction-system review

1. Which geometry and dimensions are actually available to the current tank-shell workflow?
2. Does the selected thickness affect calculated feedstock quantity, resulting mass, and construction duration consistently?
3. Which construction-job fields and lifecycle methods are active in the current runtime?
4. How do printer Mk1–Mk3 differ in supported feedstock, geometry, dimensions, precision, and throughput?
5. Can the existing model represent a printed shell around a facility or habitat, or does it assume an inflatable tank?
6. What is the correct boundary between a printed outer shell, a facility's own structural walls, and a separate protective enclosure?
7. Can thickness vary by section, or is one thickness applied to the entire target?
8. What material properties and radiation/structural performance calculations are defensible and appropriate for the simulation?
9. Which older architecture notes remain valid, which are historical, and which should be reduced to pointers to this wiki page?

Until this review is complete, do not create new printer types, general-purpose shell blueprints, or radiation-shielding upgrades solely to fill an assumed gap. First determine what the existing construction and printer systems already support.

## Related references

- [Settlement Infrastructure](./settlement_infrastructure.md) — reusable facility shells, physical blueprints, operational configurations, and installed units.
- [Worldhouse Engineering](./worldhouse_engineering.md) — geological enclosures, printed structural components, panels, covering, and incremental construction.
- [Infrastructure index](./README.md).

Implementation references currently under review include:
- `docs/architecture/systems/job_system_mechanics_spec.md`
- `docs/architecture/isru/README.md`
- `docs/architecture/isru/3d_printing.md`
- `docs/architecture/simulation/construction_system.md`
- `galaxy_game/app/services/manufacturing/shell_printing_service.rb`
- `galaxy_game/app/models/construction_job.rb`

These references describe different historical and implementation layers. Their current runtime alignment must be established by the review task; this wiki page does not certify them as a single coherent implementation contract.
