---
phase: quick-261230-moj
plan: 01
type: execute
wave: 1
depends_on: []
files_modified: [delta.sh]
autonomous: true
requirements: [QUICK-261230-moj]

must_haves:
  truths:
    - "Running ./delta.sh from the repository root prints exactly one line, delta, and exits 0"
    - "delta.sh is committed with the executable bit set (git mode 100755)"
  artifacts:
    - path: "delta.sh"
      provides: "Executable POSIX sh script that prints delta"
      contains: "#!/bin/sh"
  key_links: []
---

<objective>
Add an executable POSIX sh script, delta.sh, at the repository root that prints the word "delta".

Purpose: Fulfil the quick task request.
Output: delta.sh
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
  <name>Task 1: Create executable delta.sh</name>
  <files>delta.sh</files>
  <action>Create delta.sh at the repository root with two lines: the shebang #!/bin/sh, then an echo of the word delta. End the file with a newline and use no bash-specific syntax. Set the executable bit with chmod +x before staging so git records mode 100755. Stage only delta.sh and commit it. Do not push, change git remotes, or edit .planning/config.json.</action>
  <verify>
    <automated>cd "$(git rev-parse --show-toplevel)" && sh -n delta.sh && test "$(head -n 1 delta.sh)" = '#!/bin/sh' && test "$(./delta.sh)" = delta && git ls-files -s delta.sh | grep -q '^100755 '</automated>
  </verify>
  <done>./delta.sh prints delta and exits 0; git tracks delta.sh with mode 100755.</done>
</task>

</tasks>

<threat_model>
## Trust Boundaries

None: the script takes no input, uses no network, and writes no files.

## STRIDE Threat Register

| Threat ID | Category | Component | Disposition | Mitigation Plan |
|-----------|----------|-----------|-------------|-----------------|
| T-quick-01 | Tampering | delta.sh | accept | Constant output, no input or privileges; changes are visible in git history |
</threat_model>

<verification>
The Task 1 automated command exits 0.
</verification>

<success_criteria>
- ./delta.sh prints exactly "delta" and exits 0
- delta.sh is tracked in git as 100755
- No files outside delta.sh and this quick task's planning artifacts are changed by the task
</success_criteria>

<output>
Create `.planning/quick/261230-moj-add-delta-sh/261230-moj-SUMMARY.md` when done
</output>
