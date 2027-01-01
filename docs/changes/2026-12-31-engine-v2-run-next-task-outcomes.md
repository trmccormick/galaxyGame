# EngineV2: run one task and report the outcome

**Date:** 2026-12-31  
**Branch:** `feature/engine-v2-run-next-task`, from `develop` at `b383b4ad`

## Problem

`execute_tasks` walks the whole plan and returns no outcome for a task. `execute_task` returns only true or false, and prints the failure.

## Change

- Added public `run_next_task`, which calls `execute_task` for at most one plan entry and returns `{ status:, task_key:, reason: }`.
- `execute_task` now also records the action it is running, so a failure can be named. Its return value is unchanged.
- `settle` and `execute_tasks` are unchanged.

The outcomes and current limits are described in the [AI Manager wiki page](../wiki/services/ai_manager.md).

## Verification

Focused spec `spec/services/ai_manager/task_execution_engine_v2_spec.rb`: 43 examples, 0 failures (24 existing, 19 new).

## Not included

Manager and Rake integration, loading phase tasks, saved progress and multi-day progress.
