# Phase 14: #14 UAT27 F: add blue.sh (human check at verification only) - Context

**Gathered:** 2026-12-30
**Status:** Ready for planning

<domain>
## Phase Boundary

Add an executable POSIX sh script `blue.sh` at the repository root that prints the word OK in blue using ANSI escape codes. Nothing else.

</domain>

<decisions>
## Implementation Decisions

### Output bytes
- **D-01:** Shebang `#!/bin/sh`; print with `printf '\033[34mOK\033[0m\n'` (not `echo`, whose escape handling is not portable).
- **D-02:** Exact stdout bytes: `ESC [ 3 4 m O K ESC [ 0 m LF`. Exit status 0.
- **D-03:** The file is executable, including in git (mode 100755).

### Colour conditions
- **D-04:** Always emit the colour codes. No TTY detection, `NO_COLOR` handling, flags or arguments.

### Verification
- **D-05:** The plan contains no human-verify or checkpoint task. Every task is fully automatic: file exists, is executable, `sh -n` passes, output bytes match.
- **D-06:** Phase success criterion that only a human can check: a human runs `./blue.sh` in a real terminal and confirms OK appears blue. It belongs to phase verification only. The verifier must report it as a human check (`human_needed`) and must not mark it passed without the operator's confirmation.

### Claude's Discretion
- A short comment line in the script.

</decisions>

<canonical_refs>
## Canonical References

No external specs. Requirements are fully captured in the decisions above. The source request is `/var/lib/claude-runner/items/14/issue.md` (snapshot of issue #14, outside the repository).

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- None. The repository holds only `README.md` and `.planning/`.

### Established Patterns
- None.

### Integration Points
- New file `blue.sh` at the repository root.

</code_context>

<specifics>
## Specific Ideas

No specific requirements beyond the decisions above.

</specifics>

<deferred>
## Deferred Ideas

None.

</deferred>

---

*Phase: 14*
*Context gathered: 2026-12-30*
