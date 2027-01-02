# Release and Branching Workflow

> **DIRECTION — proposed workflow; not yet finalized**

This page records the current proposal for how GalaxyGame should integrate development, approve functional releases, preserve released versions, and maintain older releases. It is a working design document to refine as the project and its release needs mature.

## Goals

- Allow independent workstreams to proceed without destabilizing the shared integration branch.
- Make pull requests and review the normal route for integrating work.
- Test planned work together before declaring a release.
- Keep `main` aligned with the latest approved stable release.
- Preserve each published release on its own branch so it can receive maintenance without disrupting ongoing development.
- Keep the workflow understandable without adding permanent staging or production branches unless they become necessary.

## Proposed branch roles

| Branch | Purpose |
|---|---|
| `develop` | Active integration branch for the next version. New feature and workstream branches are based on it; completed work returns through PRs. |
| `main` | Latest approved stable release. It is not the ordinary destination for day-to-day feature work. |
| `feature/*`, `fix/*`, or named workstream branches | Focused implementation and testing, branched from the current `develop` state and merged back through PRs. |
| `release/x.y.z` | Preserved branch for a specific published version, created from the exact commit promoted to `main`. It is maintained independently when patches are needed. |

## Proposed development-to-release flow

1. **Start work from `develop`.** Create a focused feature, fix, or workstream branch from the current `develop` branch.
2. **Review through a PR.** Open a PR targeting `develop`. Review the complete change, run the relevant tests, and address findings before merging.
3. **Integrate planned work.** Merge the planned workstreams into `develop`. Keep unrelated or unfinished work out of the release scope.
4. **Validate the combined state.** Test the planned changes together on `develop`, including relevant automated tests, integration scenarios, migrations, and operational behavior. Individual branch tests are not a substitute for combined validation.
5. **Approve the release.** Once the planned scope is complete, the combined result has been tested, and the owner approves it as a functional release, promote that state from `develop` to `main` through the agreed PR/review process.
6. **Preserve the released version.** From the exact final commit on `main`, create `release/x.y.z` and an immutable version tag such as `v0.1.0`. The branch and tag must identify the same release baseline.
7. **Continue development.** New work continues from `develop`; it does not start from the release branch or from `main` unless a specific maintenance task requires that baseline.

## Release-branch maintenance

A release branch preserves the code for its version. It is frozen against new features, not frozen against all change.

- Only approved maintenance work should enter a published release branch: for example, a release-blocking defect, security fix, or narrowly scoped compatibility correction.
- A patch release should be tested and tagged separately (for example, `v0.1.1`).
- A maintenance fix must also be evaluated for inclusion in `main` and `develop`, so a correction to an older version is not lost from future releases.
- Older release branches may remain available for support or be archived when support ends; the retention policy is still open.

## Boundaries and non-goals

- A merge into `develop` is an integration event, not a release.
- A merge into `main` is the approval/promotion of a stable release baseline.
- Creating a release branch does not itself make a release; the version tag and release record identify the published version.
- Permanent `staging` and `production` branches are not part of this proposal. They can be reconsidered if GalaxyGame later needs separate deployment environments.
- This page describes the proposed Git workflow; it does not establish a release cadence, support window, or deployment process.

## Decisions still to refine

- Whether release promotion should always use a PR from `develop` to `main`, and which merge strategy should be used.
- Whether a release candidate needs a separate temporary branch before approval, or whether combined testing on `develop` is sufficient for the project's needs.
- Versioning policy and the point at which the project moves from pre-1.0 versions to 1.0.
- How long older release branches are supported and when they are archived.
- The exact policy for back-porting maintenance fixes and recording patch releases.
- Required release evidence, including the minimum automated test suite and demonstrator scenarios.

## Current working understanding

The intended sequence is:

`feature/workstream branch → PR → develop → combined validation and release approval → main → release/x.y.z + version tag`

This is a proposal for discussion and refinement, not yet a finalized project policy.
