---
phase: 12-12-uat27-d-add-green-sh-needs-a-human-look
verified: 2026-12-30T01:52:41Z
status: passed
score: 7/7 must-haves verified
has_blocking_gaps: false
overrides_applied: 0
---

# Phase 12: #12 UAT27 D: add green.sh (needs a human look) Verification Report

**Phase Goal:** Implement the feature request in /var/lib/claude-runner/items/12/issue.md (snapshot of issue #12)
**Verified:** 2026-12-30T01:52:41Z
**Status:** passed
**Re-verification:** No, initial verification

## Goal Achievement

The request asks for an executable POSIX sh script `green.sh` at the repository root that prints `OK` in green using ANSI escape codes, with a human confirming the colour. The roadmap entry has no separate success criteria, so the must-haves are the plan's D-01 to D-07.

### Observable Truths

| # | Truth | Status | Evidence |
|---|-------|--------|----------|
| 1 | D-01: POSIX sh, `#!/bin/sh`, no bash-only features, mode 100755 | VERIFIED | `git ls-tree HEAD green.sh` gives `100755`; line 1 is `#!/bin/sh`; `-n` passes under sh, dash and bash; the only command is `printf` |
| 2 | D-02: `printf`, not `echo` | VERIFIED | `green.sh:2` is `printf '\033[32mOK\033[0m\n'` |
| 3 | D-03: stdout is exactly ESC[32m, OK, ESC[0m, newline | VERIFIED | `./green.sh \| od -An -tx1` gives `1b 5b 33 32 6d 4f 4b 1b 5b 30 6d 0a`, the same under sh, dash and bash |
| 4 | D-04: colour always emitted, no TTY detection, NO_COLOR or options | VERIFIED | No conditionals or argument handling; same bytes through a pipe, with `NO_COLOR=1 TERM=dumb`, and under `env -i` |
| 5 | D-05: automated checks cover mode, syntax and bytes, and are not treated as evidence of colour | VERIFIED | SUMMARY and REVIEW both state that these checks do not show the visible colour |
| 6 | D-06: a human ran `./green.sh` in a real terminal and confirmed `OK` appears green | VERIFIED (human confirmation) | `/var/lib/claude-runner/work/12/extra-2.md` (root-owned, designated as the operator's answer): "approved: ran ./green.sh in a real terminal, OK appears green and the prompt colour is back to normal afterwards." The verifier did not observe colour |
| 7 | D-07: the human check is never auto-approved; without confirmation the run stops with BLOCKED.md uncommitted | VERIFIED | Commit `e6d88ba` records execution paused at the check; completion (`d1744b9`) came later and cites the operator answer. `BLOCKED.md` is absent now and appears in no commit. Whether it existed on disk during the pause cannot be checked from the repository |

**Score:** 7/7 truths verified

### Required Artifacts

| Artifact | Expected | Status | Details |
|----------|----------|--------|---------|
| `green.sh` | Executable POSIX sh script that prints OK in green | VERIFIED | Exists, 2 lines, contains `printf`; working file matches the committed blob `726fd17` |

### Key Link Verification

| From | To | Via | Status | Details |
|------|----|-----|--------|---------|
| git index entry for `green.sh` | direct execution as `./green.sh` | mode 100755 and shebang | WIRED | `git ls-files -s` starts with `100755`; `./green.sh` runs directly. `verify.key-links` reported "Source file not found" because `from` is a description, not a file path, so this was checked by hand |

### Data-Flow Trace (Level 4)

Not applicable. The script prints a constant string.

### Behavioral Spot-Checks

| Behavior | Command | Result | Status |
|----------|---------|--------|--------|
| Direct execution emits the expected bytes | `./green.sh \| od -An -tx1` | `1b 5b 33 32 6d 4f 4b 1b 5b 30 6d 0a` | PASS |
| Parses as POSIX sh | `dash -n green.sh` | exit 0 | PASS |

### Probe Execution

Skipped. The phase declares no probes.

### Requirements Coverage

The plan declares `requirements: []` and the task states there are no requirement IDs. No REQUIREMENTS.md exists, so there are no orphaned IDs. The roadmap shows `Requirements: TBD`.

### Anti-Patterns Found

None in `green.sh`.

### Human Verification Required

None outstanding. The plan's one human check (the visible colour) has been answered by the operator (truth 6). The answer does not name a commit; `green.sh` has only one commit (`d5c174f`), made before the answer was recorded.

### Gaps Summary

No gaps. Piped or redirected output includes the escape bytes and `NO_COLOR` is ignored; this is the behavior chosen in D-04.

---

_Verified: 2026-12-30T01:52:41Z_
_Verifier: Claude (bm-verifier)_
