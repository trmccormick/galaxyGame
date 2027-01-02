# Changes Documentation

This directory contains dated documentation for significant engineering changes, fixes, and architectural decisions in the GalaxyGame codebase.

## Index

| Date | File | Summary |
|------|------|---------|
| 2026-12-29 | [2026-12-29-demonstrator-execution-failure-reporting.md](./2026-12-29-demonstrator-execution-failure-reporting.md) | Fix: missions_v2:demonstrator Rake task now properly reports execution failures (exception handling, zero-task detection, success banner gating) |
| 2026-12-31 | [2026-12-31-engine-v2-run-next-task-outcomes.md](./2026-12-31-engine-v2-run-next-task-outcomes.md) | Feature: EngineV2 `run_next_task` runs one task plan entry and reports done, failed with a reason, or nothing left |

## Purpose

Each entry documents:
- **What changed**: Specific files and lines modified or created
- **Why it changed**: Problem statement and design rationale  
- **How to verify**: Testing procedure and expected results
- **Implementation notes**: Design decisions and future context

This creates an audit trail of significant changes and makes it easier for future contributors to understand the engineering history behind key systems.

## Adding Entries

When creating a new change entry:
1. Create a dated markdown file: `YYYY-MM-DD-change-description.md`
2. Include sections: Overview, Problem, Solution, Verification, Implementation Notes, Files Modified/Created
3. Update this README with an index entry
4. Commit both files with message: "docs: Add change documentation for YYYY-MM-DD"
