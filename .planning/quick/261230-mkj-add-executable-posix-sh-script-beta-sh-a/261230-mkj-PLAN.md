---
phase: quick-261230-mkj
plan: 01
type: execute
wave: 1
depends_on: []
files_modified: [beta.sh]
autonomous: true
requirements: [QUICK-261230-mkj]

must_haves:
  truths:
    - "Running ./beta.sh from the repository root prints exactly the line beta and exits 0"
    - "beta.sh is committed with the executable bit set (git mode 100755)"
  artifacts:
    - path: "beta.sh"
      provides: "Executable POSIX sh script that prints beta"
      contains: "#!/bin/sh"
  key_links: []
---

<objective>
Add an executable POSIX sh script, beta.sh, at the repository root that prints the word beta.

Purpose: Fulfil the quick task request.
Output: beta.sh (mode 100755)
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
  <name>Task 1: Create executable beta.sh</name>
  <files>beta.sh</files>
  <action>
Create beta.sh at the repository root with two lines: the shebang #!/bin/sh, then an echo of the word beta. Use LF line endings and a trailing newline, and no bash-specific syntax. Set the executable bit with chmod +x, then stage beta.sh and commit it on the current branch. Do not push, change git remotes, or edit .planning/config.json.
  </action>
  <verify>
    <automated>cd "$(git rev-parse --show-toplevel)" && sh -n beta.sh && test "$(head -n 1 beta.sh)" = '#!/bin/sh' && test "$(./beta.sh)" = beta && git ls-files -s beta.sh | grep -q '^100755 '</automated>
  </verify>
  <done>./beta.sh prints beta and exits 0; git records beta.sh with mode 100755.</done>
</task>

</tasks>

<threat_model>
## Trust Boundaries

None: the script takes no input, uses no network, and installs no packages.

## STRIDE Threat Register

| Threat ID | Category | Component | Disposition | Mitigation Plan |
|-----------|----------|-----------|-------------|-----------------|
| T-quick-01 | Tampering | beta.sh | accept | Constant output, no input or privileges; changes are visible in git history |
</threat_model>

<verification>
The Task 1 automated command exits 0.
</verification>

<success_criteria>
- ./beta.sh prints beta and exits 0
- beta.sh is tracked with mode 100755
- No other source files changed
</success_criteria>

<output>
Create `.planning/quick/261230-mkj-add-executable-posix-sh-script-beta-sh-a/261230-mkj-SUMMARY.md` when done
</output>
