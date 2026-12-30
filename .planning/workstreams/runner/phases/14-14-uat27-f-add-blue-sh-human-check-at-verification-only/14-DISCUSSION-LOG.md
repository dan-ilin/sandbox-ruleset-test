# Phase 14: #14 UAT27 F: add blue.sh (human check at verification only) - Discussion Log

> **Audit trail only.** Do not use as input to planning, research, or execution agents.
> Decisions are captured in CONTEXT.md.

**Date:** 2026-12-30
**Phase:** 14
**Mode:** --auto (no operator was asked)
**Areas discussed:** Output bytes, Colour conditions, Human check handling

## Output bytes

| Option | Description | Selected |
|--------|-------------|----------|
| printf, SGR 34, reset, newline | Portable, fixed bytes | ✓ |
| printf, SGR 94 | Bright blue | |
| echo | Escape handling varies between shells | |

## Colour conditions

| Option | Description | Selected |
|--------|-------------|----------|
| Always colour | Matches the request; deterministic output | ✓ |
| Detect TTY / NO_COLOR | Adds behaviour that was not requested | |

## Human check handling

Fixed by the issue: phase verification only, reported as `human_needed`.

## Claude's Discretion

A short comment line in the script.

## Deferred Ideas

None.
