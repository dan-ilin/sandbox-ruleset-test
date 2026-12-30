# Phase 11: #11 UAT27 C: add greet.sh - Discussion Log

> **Audit trail only.** Do not use as input to planning, research, or execution agents.
> Decisions are captured in CONTEXT.md — this log preserves the alternatives considered.

**Date:** 2026-12-30
**Phase:** 11-add greet.sh
**Areas discussed:** Usage line, Argument handling (all auto-selected, `--auto`; no user was asked)

---

## Usage line

| Option | Description | Selected |
|--------|-------------|----------|
| `usage: greet.sh NAME` | Fixed text | ✓ |
| `usage: $0 NAME` | Varies with how the script is invoked | |

## Argument handling

| Option | Description | Selected |
|--------|-------------|----------|
| Ignore extra arguments | Adds no behavior the issue did not ask for | ✓ |
| Usage error on extra arguments | Stricter | |
| Join all arguments | Unquoted multi-word names work | |

| Option | Description | Selected |
|--------|-------------|----------|
| Empty string counts as an argument | Test `$# -eq 0` | ✓ |
| Empty string is a usage error | Test `-z "$1"` | |

## Claude's Discretion

None.

## Deferred Ideas

None.
