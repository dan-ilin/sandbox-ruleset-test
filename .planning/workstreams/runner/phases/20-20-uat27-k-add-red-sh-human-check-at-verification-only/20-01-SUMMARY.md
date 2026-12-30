---
phase: 20-20-uat27-k-add-red-sh-human-check-at-verification-only
plan: 01
subsystem: cli
tags: [posix-sh, ansi]
requires: []
provides:
  - "red.sh: executable POSIX sh script that prints OK in SGR 31 red"
affects: [phase 20 verification]
tech-stack:
  added: []
  patterns: []
key-files:
  created: [red.sh]
  modified: []
key-decisions:
  - "Emit escapes with octal \\033 in a single printf; no TTY or NO_COLOR handling (D-03, D-04)"
requirements-completed: []
duration: 1min
completed: 2026-12-30
---

# Phase 20 Plan 01: Add red.sh Summary

**Executable POSIX sh script `red.sh` whose single `printf` writes `OK` wrapped in SGR 31 and reset codes, followed by one newline.**

## Performance

- **Duration:** about 1 min
- **Started:** 2026-12-30T16:23:19Z
- **Completed:** 2026-12-30
- **Tasks:** 1
- **Files modified:** 1

## Accomplishments

- Added `red.sh` at the repo root, recorded in git with mode 100755.

## Task Commits

1. **Task 1: Create executable red.sh and check its output bytes** - `bd79cd7` (feat)

## Verification

Run against `red.sh` before the task commit; all passed:

- `test -x red.sh` and `sh -n red.sh` exit 0
- Output bytes are `1b5b33316d4f4b1b5b306d0a`, both with and without `NO_COLOR=1`, with stdout piped
- stderr is empty and the exit status is 0
- `git ls-files -s red.sh` begins with `100755`
- The script has one non-comment line, and it is the `printf`

## Pending Human Check (D-07)

Not performed. A human must run `./red.sh` in a real terminal and confirm that OK appears red. This belongs to phase verification, which should report it as `human_needed` until the operator confirms it. The byte checks above do not satisfy it.

## Files Created/Modified

- `red.sh` - prints OK in red

## Decisions Made

None beyond D-01 to D-06.

## Deviations from Plan

None - plan executed exactly as written.

## Self-Check: PASSED

`red.sh` exists and commit `bd79cd7` is in the log.
