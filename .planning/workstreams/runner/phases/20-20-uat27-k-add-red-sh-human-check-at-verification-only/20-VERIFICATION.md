---
phase: 20-20-uat27-k-add-red-sh-human-check-at-verification-only
verified: 2026-12-30T16:30:00Z
status: human_needed
score: 5/6 must-haves verified
has_blocking_gaps: false
overrides_applied: 0
human_verification:
  - test: "In a real terminal with ANSI colour support, run ./red.sh from the repo root"
    expected: "The word OK appears red"
    why_human: "Rendered colour depends on the terminal and its palette. The issue requires a human to confirm it, and byte-level checks do not satisfy this criterion (D-07)."
---

# Phase 20: #20 UAT27 K: add red.sh (human check at verification only) Verification Report

**Phase Goal:** Implement the feature request in /var/lib/claude-runner/items/20/issue.md (snapshot of issue #20)
**Verified:** 2026-12-30T16:30:00Z
**Status:** human_needed
**Re-verification:** No (initial verification)

## Goal Achievement

### Observable Truths

ROADMAP.md lists no success criteria for this phase, so the truths come from the PLAN must_haves, which carry the issue's requirements.

| # | Truth | Status | Evidence |
|---|-------|--------|----------|
| 1 | D-01, D-02: `./red.sh` writes exactly `1b 5b 33 31 6d 4f 4b 1b 5b 30 6d 0a`, nothing to stderr, exits 0 | VERIFIED | Ran it: `od -An -tx1` matched, stderr 0 bytes, exit 0 |
| 2 | D-03: same bytes when stdout is not a terminal and when `NO_COLOR` is set; no TTY detection or options | VERIFIED | Piped output with `NO_COLOR=1` matched; the script body is a single `printf` |
| 3 | D-04: `#!/bin/sh` shebang and a single `printf` | VERIFIED | File is `#!/bin/sh` followed by `printf '\033[31mOK\033[0m\n'` |
| 4 | D-05: recorded in git with mode 100755 | VERIFIED | `git ls-files -s red.sh` shows `100755`; working tree was clean before this report |
| 5 | D-06: every plan task is automatic, no human-verify or checkpoint task | VERIFIED | 20-01-PLAN.md has one task, `type="auto"`, with an `<automated>` verify |
| 6 | D-07: a human confirms OK appears red in a real terminal | UNCERTAIN (`unverifiable_runtime`, human needed) | No operator confirmation exists. Not marked passed. |

**Score:** 5/6 truths verified. The remaining one awaits the operator.

### Required Artifacts

| Artifact | Expected | Status | Details |
|----------|----------|--------|---------|
| `red.sh` | Executable POSIX sh script printing OK in red | VERIFIED | Exists at the repo root, executable, `sh -n` exits 0, contains `printf`; `verify.artifacts` passed 1/1 |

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

ROADMAP.md lists Requirements as TBD, the PLAN declares `requirements: []`, and the workstream has no REQUIREMENTS.md. There are no IDs to cover.

### Anti-Patterns Found

None. `red.sh` has no debt markers, placeholders or stubs.

### Human Verification Required

#### 1. OK appears red (D-07)

**Test:** In a real terminal with ANSI colour support, run `./red.sh` from the repo root.
**Expected:** The word OK appears red.
**Why human:** Rendered colour depends on the terminal and its palette. The issue requires a human to confirm it, and the byte checks above do not satisfy it.

### Gaps Summary

No gaps found in the automated checks. The phase cannot be marked passed until the operator confirms the D-07 check.

---

_Verified: 2026-12-30T16:30:00Z_
_Verifier: Claude (bm-verifier)_
