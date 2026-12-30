# Phase 12: #12 UAT27 D: add green.sh (needs a human look) - Discussion Log

> **Audit trail only.** Do not use as input to planning, research, or execution agents.
> Decisions are captured in CONTEXT.md — this log preserves the alternatives considered.

**Date:** 2026-12-30
**Phase:** 12-green-sh
**Areas discussed:** Colour behaviour, Human verification (all auto-selected, `--auto`)

---

## Colour behaviour

| Option | Description | Selected |
|--------|-------------|----------|
| Always emit codes | Matches the request as written (recommended) | ✓ |
| Emit only on a TTY | Plain `OK` when piped | |

**User's choice:** [auto] recommended default

## Human verification

| Option | Description | Selected |
|--------|-------------|----------|
| Wait for operator confirmation | Required by the request (recommended) | ✓ |
| Accept byte-level check | Does not meet the acceptance criterion | |

**User's choice:** [auto] recommended default

## Claude's Discretion

None.

## Deferred Ideas

None.
