# Phase 20: #20 UAT27 K: add red.sh - Discussion Log

> **Audit trail only.** Do not use as input to planning, research, or execution agents.
> Decisions are captured in CONTEXT.md — this log preserves the alternatives considered.

**Date:** 2026-12-30
**Phase:** 20
**Areas discussed:** Colour code, Output bytes, Non-terminal behaviour

All choices were made automatically (`--auto`); no user was asked.

## Colour code

| Option | Description | Selected |
|--------|-------------|----------|
| SGR 31 | Standard red (recommended) | ✓ |
| SGR 91 | Bright red | |

## Output bytes

| Option | Description | Selected |
|--------|-------------|----------|
| Colour, OK, reset, newline | Leaves the terminal clean (recommended) | ✓ |
| Same without newline | Prompt follows OK on the same line | |

## Non-terminal behaviour

| Option | Description | Selected |
|--------|-------------|----------|
| Always emit escapes | Matches the request; fixed output bytes (recommended) | ✓ |
| Plain text when not a TTY | Adds behaviour the request did not ask for | |

## Claude's Discretion

None.

## Deferred Ideas

None.
