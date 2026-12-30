# Phase 12: #12 UAT27 D: add green.sh (needs a human look) - Context

**Gathered:** 2026-12-30
**Status:** Ready for planning

<domain>
## Phase Boundary

An executable POSIX sh script `green.sh` at the repository root that prints the word `OK` in green using ANSI escape codes.

</domain>

<decisions>
## Implementation Decisions

### Script form
- **D-01:** `#!/bin/sh`, no bash-only features, executable bit recorded in git (mode 100755).
- **D-02:** Use `printf`, not `echo`, because `echo` escape handling differs between shells.

### Output
- **D-03:** Standard green foreground `\033[32m`, then `OK`, then reset `\033[0m`, then a newline.
- **D-04:** Always emit the colour codes. No TTY detection, `NO_COLOR` handling or options, since the request does not ask for them.

### Verification
- **D-05:** Automated checks may cover the executable bit, POSIX syntax and the exact output bytes. They do not show that `OK` appears green.
- **D-06:** A human must run `./green.sh` in a real terminal and confirm that `OK` appears green. Do not mark the phase verified without that confirmation.
- **D-07:** `--auto` mode must not auto-approve this human check. This run is unattended: if no operator confirmation exists, write the question to `BLOCKED.md` at the repository root, leave it uncommitted, and stop.

### Claude's Discretion
None.

</decisions>

<canonical_refs>
## Canonical References

- `/var/lib/claude-runner/items/12/issue.md` — the request and its acceptance criterion (snapshot of issue #12)
- `.planning/workstreams/runner/ROADMAP.md` — Phase 12 entry

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- None. Apart from planning files, the repository tracks only `README.md`.

### Established Patterns
- None.

### Integration Points
- New file `green.sh` at the repository root.

</code_context>

<specifics>
## Specific Ideas

No specific requirements beyond the request.

</specifics>

<deferred>
## Deferred Ideas

None — discussion stayed within phase scope

</deferred>

---

*Phase: 12-green-sh*
*Context gathered: 2026-12-30*
