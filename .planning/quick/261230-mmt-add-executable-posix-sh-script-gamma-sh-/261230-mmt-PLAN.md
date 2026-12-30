---
phase: quick-261230-mmt
plan: 01
type: execute
wave: 1
depends_on: []
files_modified: [gamma.sh]
autonomous: true
requirements: [QUICK-261230-mmt]

must_haves:
  truths:
    - "Running ./gamma.sh from the repo root prints exactly gamma and exits 0"
    - "gamma.sh is committed with the executable bit (git mode 100755)"
  artifacts:
    - path: "gamma.sh"
      provides: "Executable POSIX sh script that prints gamma"
      contains: "#!/bin/sh"
  key_links: []
---

<objective>
Add an executable POSIX sh script, gamma.sh, at the repo root that prints the word gamma.

Purpose: Fulfil the quick task request.
Output: gamma.sh
</objective>

<context>
Repo root: /home/claude/runner/sandbox-ruleset-test. No existing scripts or conventions to follow.
</context>

<tasks>

<task type="auto">
  <name>Task 1: Create executable gamma.sh</name>
  <files>gamma.sh</files>
  <action>Create gamma.sh at the repo root with a #!/bin/sh shebang on line 1 and a single echo command that prints gamma followed by a newline. Use no bash-specific syntax. Set the executable bit with chmod +x, then stage only gamma.sh and commit it on the current branch. Do not push, change git remotes, or edit .planning/config.json.</action>
  <verify>
    <automated>cd /home/claude/runner/sandbox-ruleset-test && sh -n gamma.sh && test "$(head -n 1 gamma.sh)" = '#!/bin/sh' && test "$(./gamma.sh)" = gamma && git ls-tree HEAD gamma.sh | grep -q '^100755 '</automated>
  </verify>
  <done>./gamma.sh prints gamma and exits 0; the file is committed with mode 100755.</done>
</task>

</tasks>

<threat_model>
## Trust Boundaries

None: the script takes no input, reads no environment data, and makes no network or file access.

## STRIDE Threat Register

| Threat ID | Category | Component | Disposition | Mitigation Plan |
|-----------|----------|-----------|-------------|-----------------|
| T-quick-01 | Tampering | gamma.sh | accept | Constant output, no input or privileges; changes are tracked in git |
</threat_model>

<verification>
Run the Task 1 automated command; it must exit 0.
</verification>

<success_criteria>
- gamma.sh exists at the repo root, is executable, and prints exactly gamma
- No other source files changed
</success_criteria>

<output>
Create `.planning/quick/261230-mmt-add-executable-posix-sh-script-gamma-sh-/261230-mmt-SUMMARY.md` when done
</output>
