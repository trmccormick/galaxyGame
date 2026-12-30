# Fix: missions_v2:demonstrator Execution Failure Reporting

**Date**: 2026-12-29  
**Status**: Complete  
**Branch**: `fix/demonstrator-execution-failure-reporting`

## Overview

The `missions_v2:demonstrator` Rake task did not report execution failures correctly. When the TaskExecutionEngineV2 raised an exception during task execution or when zero tasks were executed, the task would print a success banner and exit with status 0, masking the actual failures.

## Problem

The original implementation in [lib/tasks/missions_v2_demonstrator.rake](../../galaxy_game/lib/tasks/missions_v2_demonstrator.rake) (lines 160-175, prior version) had three issues:

1. **Silent Exception Swallowing**: Exceptions during `engine.send(:execute_next_task)` were caught with a rescue block that printed an informational message to stdout and continued execution, eventually printing a success banner and exiting with status 0.

2. **Zero-Task Ambiguity**: When zero tasks were executed (the loop never ran), the success banner printed anyway, making it impossible to distinguish between "no tasks executed" and "tasks executed successfully."

3. **Missing Error Diagnostics**: There was no stderr output with exception details, making it impossible for callers to diagnose what went wrong.

## Solution

Three behaviors were implemented in [lib/tasks/missions_v2_demonstrator.rake](../../galaxy_game/lib/tasks/missions_v2_demonstrator.rake) (lines 212-234, modified version):

### 1. Exception Handling (Lines 217-220)

```ruby
rescue => e
  $stderr.puts "#{e.class}: #{e.message}"
  $stderr.puts e.backtrace.take(10)
  exit 1
```

When TaskExecutionEngineV2 raises an exception during task execution:
- Exception class and message are printed to `$stderr`
- First 10 backtrace lines are printed to `$stderr`
- Process exits with status 1
- Success banner is **never** printed on this path

### 2. Zero-Task Detection (Lines 229-232)

```ruby
if task_count.zero?
  $stderr.puts "No tasks executed."
  exit 1
end
```

After the execution loop completes without exception:
- If `task_count == 0` (the loop did not run), print "No tasks executed." to `$stderr` and exit 1
- This distinguishes "no tasks available" (failure) from "successfully executed N tasks" (success)

### 3. Success Path (Line 234)

```ruby
puts "  ✓ Executed #{task_count} tasks"
```

The success message and final status report (lines 236-253) now only execute when:
- No exception was raised during task execution, **AND**
- At least one task was executed (`task_count > 0`)

## Verification

The fix was tested via RSpec with four focused test cases defined in [spec/lib/tasks/missions_v2_demonstrator_rake_spec.rb](../../galaxy_game/spec/lib/tasks/missions_v2_demonstrator_rake_spec.rb):

1. **Exception Handling**: Engine raises StandardError on first call → Task exits 1, stderr contains exception class/message/backtrace, no success banner
2. **Exception After One Task**: Engine succeeds once then raises → Task exits 1, stderr contains exception class and message, no success banner
3. **Zero-Task Detection**: Engine returns false on first call → Task exits 1, stderr contains "No tasks executed.", no task-count summary
4. **Success Path**: Engine executes two tasks (true, true, false sequence) → Task exits 0 (no SystemExit), stdout contains "Demonstrator Mission Complete" banner and task count

Each test:
- Doubles TaskExecutionEngineV2 to simulate the specific scenario
- Stubs file system paths (MISSIONS_V2_MANIFESTS_PATH, MISSIONS_V2_PROFILES_PATH) to use temporary fixtures
- Doubles all database collaborators (CelestialBody, Settlement, etc.) to prevent persisted writes
- Uses transaction rollback with model count assertions to ensure test isolation

## Implementation Notes

- The fix does **not** make the `missions_v2:demonstrator` Rake task executable end-to-end. The TaskExecutionEngineV2 itself lacks the `execute_next_task` method (private send-based call), and the demonstrator mission data files are not yet integrated. This is by design—the fix ensures proper failure diagnostics when the task eventually runs.

- The backtrace is limited to the first 10 lines to avoid flooding stderr with deep stack traces from Rails/ActiveRecord.

- All three behaviors are mutually exclusive: exception exits early, zero-task exit prevents success, and success path only runs when both conditions pass.

## Files Modified

- [lib/tasks/missions_v2_demonstrator.rake](../../galaxy_game/lib/tasks/missions_v2_demonstrator.rake) (Lines 212-234: task execution loop with exception/zero-task handling)

## Files Created

- [spec/lib/tasks/missions_v2_demonstrator_rake_spec.rb](../../galaxy_game/spec/lib/tasks/missions_v2_demonstrator_rake_spec.rb) (Focused RSpec with four test cases)
- [docs/changes/2026-12-29-demonstrator-execution-failure-reporting.md](./2026-12-29-demonstrator-execution-failure-reporting.md) (This file)

## Testing Command

```bash
docker exec web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec rspec spec/lib/tasks/missions_v2_demonstrator_rake_spec.rb'
```

Expected result: **4 examples, 0 failures**

---

**Next Steps**: An EngineV2 execution path is separate, later work. This fix does not add `execute_next_task`.
