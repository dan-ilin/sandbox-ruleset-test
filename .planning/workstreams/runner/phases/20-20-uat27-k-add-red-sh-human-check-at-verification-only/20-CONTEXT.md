# Phase 20: #20 UAT27 K: add red.sh (human check at verification only) - Context

**Gathered:** 2026-12-30
**Status:** Ready for planning

<domain>
## Phase Boundary

Add an executable POSIX sh script `red.sh` at the repo root that prints the word OK in red using ANSI escape codes. Nothing else is in scope.

</domain>

<decisions>
## Implementation Decisions

### Output
- **D-01:** Use standard red (SGR 31), not bright or 256-colour red.
- **D-02:** Stdout is exactly `\033[31mOK\033[0m\n`: colour, `OK`, reset, one newline. Nothing on stderr; exit status 0.
- **D-03:** Always emit the escape codes, including when stdout is not a terminal. No TTY detection, `NO_COLOR` handling or options.

### Script
- **D-04:** `#!/bin/sh` shebang and a single `printf` (not `echo`, whose escape handling varies between shells).
- **D-05:** Commit with the executable bit set.

### Planning and verification (from the issue, locked)
- **D-06:** The plan contains no human-verify or checkpoint task. Every task is fully automatic: file exists, is executable, `sh -n` passes, output bytes match D-02.
- **D-07:** Phase success criterion that only a human can check: a human runs `./red.sh` in a real terminal and confirms OK appears red. It belongs to phase verification only. The verifier must report it as a human check (`human_needed`) and must not mark it passed without the operator's confirmation. Byte-level checks do not satisfy it.

### Claude's Discretion
None.

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

- `/var/lib/claude-runner/items/20/issue.md` — the feature request (snapshot of issue #20), including the planning note and the human-only success criterion
- `.planning/workstreams/runner/ROADMAP.md` — phase 20 goal

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- None. The repository holds only `README.md` and the planning files.

### Established Patterns
- None.

### Integration Points
- None. `red.sh` is standalone at the repo root.

</code_context>

<specifics>
## Specific Ideas

No specific requirements beyond the decisions above.

</specifics>

<deferred>
## Deferred Ideas

None — discussion stayed within phase scope

</deferred>

---

*Phase: 20-#20 UAT27 K: add red.sh (human check at verification only)*
*Context gathered: 2026-12-30*
