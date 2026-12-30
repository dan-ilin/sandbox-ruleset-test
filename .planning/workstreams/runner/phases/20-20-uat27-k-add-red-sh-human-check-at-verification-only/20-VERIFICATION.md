---
phase: 20-20-uat27-k-add-red-sh-human-check-at-verification-only
verified: 2026-12-30T16:35:00Z
status: passed
score: 6/6 must-haves verified
has_blocking_gaps: false
overrides_applied: 0
re_verification:
  previous_status: human_needed
  previous_score: 5/6
  gaps_closed:
    - "D-07: a human confirms OK appears red in a real terminal (operator confirmation, comment 8227300172)"
  gaps_remaining: []
  regressions: []
---

# Phase 20: #20 UAT27 K: add red.sh (human check at verification only) Verification Report

**Phase Goal:** Implement the feature request in /var/lib/claude-runner/items/20/issue.md (snapshot of issue #20)
**Verified:** 2026-12-30T16:35:00Z
**Status:** passed
**Re-verification:** Yes, after the operator answered the open human check

## Goal Achievement

### Observable Truths

ROADMAP.md lists no success criteria for this phase, so the truths come from the PLAN must_haves, which carry the issue's requirements.

| # | Truth | Status | Evidence |
|---|-------|--------|----------|
| 1 | D-01, D-02: `./red.sh` writes exactly `1b 5b 33 31 6d 4f 4b 1b 5b 30 6d 0a`, nothing to stderr, exits 0 | VERIFIED | Re-run: `od -An -tx1` matched, stderr 0 bytes, exit 0 |
| 2 | D-03: same bytes when stdout is not a terminal and when `NO_COLOR` is set; no TTY detection or options | VERIFIED | Piped output with `NO_COLOR=1` matched; the script body is a single `printf` |
| 3 | D-04: `#!/bin/sh` shebang and a single `printf` | VERIFIED | File is `#!/bin/sh` followed by `printf '\033[31mOK\033[0m\n'` |
| 4 | D-05: recorded in git with mode 100755 | VERIFIED | `git ls-files -s red.sh` shows `100755` |
| 5 | D-06: every plan task is automatic, no human-verify or checkpoint task | VERIFIED | 20-01-PLAN.md has one task, `type="auto"`, with an `<automated>` verify |
| 6 | D-07: a human confirms OK appears red in a real terminal | VERIFIED | Operator confirmation, quoted below |

**Score:** 6/6 truths verified.

### Human Confirmation (D-07)

Source: `/var/lib/claude-runner/work/20/extra-2.md`, the operator's answer posted 2026-12-30T16:25:46Z (comment 8227300172), verbatim:

> approved: ran ./red.sh in a real terminal; OK appears red and the following text is back to the normal colour.

It covers the check as D-07 states it (run in a real terminal, OK appears red) and also reports that the colour resets afterwards. The answer was posted after the `red.sh` commit (`bd79cd7`, 2026-12-30T16:23:25Z), which is the only commit that touches the file, and `red.sh` has no uncommitted changes. The verifier did not observe the rendered colour itself; this truth rests on the operator's confirmation.

### Required Artifacts

| Artifact | Expected | Status | Details |
|----------|----------|--------|---------|
| `red.sh` | Executable POSIX sh script printing OK in red | VERIFIED | Exists at the repo root, executable, `sh -n` exits 0, contains `printf` |

It is a standalone script, so no import or usage wiring applies.

### Key Link Verification

None declared (`key_links: []`), and none needed.

### Data-Flow Trace (Level 4)

Not applicable. The script prints a constant string and renders no dynamic data.

### Behavioral Spot-Checks

| Behavior | Command | Result | Status |
|----------|---------|--------|--------|
| Syntax is valid | `sh -n red.sh` | exit 0 | PASS |
| Output bytes, exit status, stderr | `./red.sh \| od -An -tx1` | expected bytes, exit 0, empty stderr | PASS |
| Output unchanged under `NO_COLOR` | `NO_COLOR=1 ./red.sh \| od -An -tx1` | expected bytes | PASS |

### Probe Execution

No probes are declared for this phase. Skipped.

### Requirements Coverage

ROADMAP.md lists Requirements as TBD and the PLAN declares `requirements: []`. There are no IDs to cover.

### Anti-Patterns Found

None. `red.sh` has no debt markers, placeholders or stubs.

### Human Verification Required

None outstanding.

### Gaps Summary

No gaps. The automated checks pass and the operator has confirmed the one human-only criterion.

`20-HUMAN-UAT.md` still shows the D-07 test as pending. It was left unchanged because this re-verification was limited to this report.

---

_Verified: 2026-12-30T16:35:00Z_
_Verifier: Claude (bm-verifier)_
