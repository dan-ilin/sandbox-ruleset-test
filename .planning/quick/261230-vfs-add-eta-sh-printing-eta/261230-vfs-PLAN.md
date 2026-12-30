---
phase: quick-261230-vfs
plan: 01
type: execute
wave: 1
depends_on: []
files_modified: [eta.sh]
autonomous: true
requirements: [QUICK-261230-vfs]

must_haves:
  truths:
    - "Running ./eta.sh from the repo root prints exactly eta followed by a newline and exits 0"
    - "eta.sh is committed with the executable bit (git mode 100755)"
  artifacts:
    - path: "eta.sh"
      provides: "Executable POSIX sh script printing eta"
      contains: "#!/bin/sh"
  key_links: []
---

<objective>
Add an executable POSIX sh script `eta.sh` at the repo root that prints the word `eta`.

Purpose: Deliver the requested script.
Output: `eta.sh`
</objective>

<execution_context>
@/opt/claude-plugins/bm/5.1.1/workflows/execute-plan.md
@/opt/claude-plugins/bm/5.1.1/templates/summary.md
</execution_context>

<context>
@.planning/workstreams/runner/STATE.md
</context>

<tasks>

<task type="auto">
  <name>Task 1: Create executable eta.sh</name>
  <files>eta.sh</files>
  <action>Create eta.sh at the repo root with two lines: the shebang #!/bin/sh, then an echo of the word eta. End the file with a newline and use LF line endings. Set the executable bit with chmod +x, then stage only eta.sh and commit it. Use no bash-specific syntax. Do not push, change git remotes, or edit .planning/config.json.</action>
  <verify>
    <automated>cd "$(git rev-parse --show-toplevel)" && sh -n eta.sh && test "$(head -n 1 eta.sh)" = '#!/bin/sh' && ./eta.sh | od -An -c | tr -d ' ' | grep -Fqx 'eta\n' && git ls-files -s eta.sh | grep -q '^100755 '</automated>
  </verify>
  <done>./eta.sh prints exactly "eta" plus a newline and exits 0; git records eta.sh as mode 100755.</done>
</task>

</tasks>

<threat_model>
## Trust Boundaries

None: the script takes no input, reads no files, and makes no network calls.

## STRIDE Threat Register

| Threat ID | Category | Component | Disposition | Mitigation Plan |
|-----------|----------|-----------|-------------|-----------------|
| T-261230-vfs-01 | Tampering | eta.sh | accept | Constant output with no input; no meaningful attack surface |
</threat_model>

<verification>
Run the Task 1 automated command; it must exit 0.
</verification>

<success_criteria>
- `./eta.sh` prints `eta` and exits 0
- `eta.sh` is tracked with mode 100755
- No source files other than `eta.sh` are changed
</success_criteria>

<output>
Create `.planning/quick/261230-vfs-add-eta-sh-printing-eta/261230-vfs-SUMMARY.md` when done
</output>
