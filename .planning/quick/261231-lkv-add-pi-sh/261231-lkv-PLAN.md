---
phase: quick-261231-lkv
plan: 01
type: execute
wave: 1
depends_on: []
files_modified: [pi.sh]
autonomous: true
requirements: [QUICK-261231-lkv]

must_haves:
  truths:
    - "Running ./pi.sh from the repo root prints exactly `pi` and exits 0"
    - "pi.sh is committed with executable mode 100755"
  artifacts:
    - path: "pi.sh"
      provides: "POSIX sh script printing pi"
      contains: "#!/bin/sh"
  key_links: []
---

<objective>
Add an executable POSIX sh script `pi.sh` at the repository root that prints `pi`.

Purpose: Fulfil the quick task request.
Output: `pi.sh`
</objective>

<context>
@.planning/workstreams/runner/STATE.md
@omicron.sh
</context>

<tasks>

<task type="auto">
  <name>Task 1: Create executable pi.sh</name>
  <files>pi.sh</files>
  <action>Create pi.sh at the repository root, matching the form of omicron.sh: the shebang `#!/bin/sh`, then a printf command that outputs the literal word pi (not the number) followed by a newline. Use no bash-specific syntax. Set the executable bit with chmod +x, then stage only pi.sh and commit it. Do not push, change git remotes, or edit .planning/config.json.</action>
  <verify>
    <automated>cd "$(git rev-parse --show-toplevel)" && sh -n pi.sh && test "$(./pi.sh)" = pi && git ls-files -s pi.sh | grep -q '^100755 ' && git diff --quiet HEAD -- pi.sh</automated>
  </verify>
  <done>./pi.sh prints `pi` and exits 0; the file is committed with mode 100755.</done>
</task>

</tasks>

<threat_model>
No trust boundaries: the script takes no input, uses no network or secrets, and installs no packages.

| Threat ID | Category | Component | Disposition | Mitigation Plan |
|-----------|----------|-----------|-------------|-----------------|
| T-lkv-01 | Tampering | pi.sh | accept | Constant output, no input or privileges |
</threat_model>

<verification>
The Task 1 automated command exits 0.
</verification>

<success_criteria>
- pi.sh exists at the repo root, is executable, and prints `pi`
- No other source files changed
</success_criteria>

<output>
Create `.planning/quick/261231-lkv-add-pi-sh/261231-lkv-SUMMARY.md` when done
</output>
