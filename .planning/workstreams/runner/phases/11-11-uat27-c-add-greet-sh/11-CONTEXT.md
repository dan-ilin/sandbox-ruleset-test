# Phase 11: #11 UAT27 C: add greet.sh - Context

**Gathered:** 2026-12-30
**Status:** Ready for planning

<domain>
## Phase Boundary

Add an executable POSIX sh script `greet.sh` at the repo root. `./greet.sh NAME` prints exactly `hello, NAME`. With no argument it prints a usage line to stderr and exits 2.

</domain>

<decisions>
## Implementation Decisions

### Script form
- **D-01:** `#!/bin/sh` shebang, POSIX constructs only, committed with the executable bit (git mode 100755).
- **D-02:** Print with `printf 'hello, %s\n' "$1"`, not `echo`, so names containing backslashes or starting with `-` come out unchanged.

### Usage error
- **D-03:** With no argument, write `usage: greet.sh NAME` to stderr, write nothing to stdout, exit 2.

### Argument handling
- **D-04:** "No argument" means `$# -eq 0`. An explicit empty string is an argument and prints `hello, `.
- **D-05:** Arguments after the first are ignored. A name with spaces must be quoted.

### Claude's Discretion
None.

</decisions>

<canonical_refs>
## Canonical References

No external specs. The requirement is in `/var/lib/claude-runner/items/11/issue.md` (snapshot of issue #11) and is restated above.

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- None: the repo holds only `README.md` and planning files.

### Established Patterns
- None.

### Integration Points
- New file `greet.sh` at the repo root.

</code_context>

<specifics>
## Specific Ideas

No specific requirements beyond the issue text.

</specifics>

<deferred>
## Deferred Ideas

None.

</deferred>

---

*Phase: 11-add-greet-sh*
*Context gathered: 2026-12-30*
