---
phase: quick-261230-vih
plan: 01
type: execute
wave: 1
depends_on: []
files_modified: [iota.sh]
autonomous: true
requirements: [QUICK-261230-vih]

must_haves:
  truths:
    - "Running ./iota.sh from the repository root prints exactly the word iota followed by a newline and exits 0"
    - "iota.sh is tracked by git with mode 100755"
  artifacts:
    - path: "iota.sh"
      provides: "Executable POSIX sh script that prints iota"
      contains: "#!/bin/sh"
  key_links: []
---

<objective>
Add an executable POSIX sh script, iota.sh, at the repository root that prints the word iota.

Purpose: Deliver the requested quick task as one atomic change.
Output: iota.sh
</objective>

<context>
Repository root: /home/claude/runner/sandbox-ruleset-test
No existing scripts or CLAUDE.md conventions apply.
</context>

<tasks>

<task type="auto">
  <name>Task 1: Create executable iota.sh</name>
  <files>iota.sh</files>
  <action>Create iota.sh at the repository root with two lines: the shebang #!/bin/sh, then an echo of the word iota. Use LF line endings and a trailing newline, and no bash-specific syntax. Set the executable bit with chmod 755. Stage only iota.sh and commit it, so the mode is recorded as 100755. Do not modify other files, push, change git remotes, or edit .planning/config.json.</action>
  <verify>
    <automated>cd /home/claude/runner/sandbox-ruleset-test && sh -n iota.sh && test "$(head -n 1 iota.sh)" = '#!/bin/sh' && ./iota.sh | od -An -c | tr -d ' ' | grep -Fqx 'iota\n' && ./iota.sh >/dev/null && git ls-files -s iota.sh | grep -q '^100755 '</automated>
  </verify>
  <done>./iota.sh prints exactly "iota" plus a newline, exits 0, and git records the file as mode 100755.</done>
</task>

</tasks>

<threat_model>
## Trust Boundaries

None: the script takes no input, uses no network, and needs no privileges.

## STRIDE Threat Register

| Threat ID | Category | Component | Disposition | Mitigation Plan |
|-----------|----------|-----------|-------------|-----------------|
| T-quick-01 | Tampering | iota.sh | accept | Constant output with no input; changes are visible in git history |
</threat_model>

<verification>
Run the Task 1 automated command after staging or committing; it must exit 0.
</verification>

<success_criteria>
- ./iota.sh outputs iota and exits 0
- iota.sh is tracked with mode 100755
- No other source files changed
</success_criteria>

<output>
Create `.planning/quick/261230-vih-uat27-r5-d-add-iota-sh-executable-posix-/261230-vih-SUMMARY.md` when done
</output>
