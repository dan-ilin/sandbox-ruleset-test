---
phase: quick-261231-msj
plan: 01
type: execute
wave: 1
depends_on: []
files_modified: [rho.sh]
autonomous: true
requirements: [QUICK-261231-msj]

must_haves:
  truths:
    - "Running ./rho.sh from the repo root prints exactly `rho` and exits 0"
    - "rho.sh is committed with executable mode 100755"
  artifacts:
    - path: "rho.sh"
      provides: "POSIX sh script printing rho"
      contains: "#!/bin/sh"
  key_links: []
---

<objective>
Add an executable POSIX sh script `rho.sh` at the repository root that prints `rho`.

Purpose: Fulfil issue #42.
Output: `rho.sh`
</objective>

<context>
@.planning/workstreams/runner/STATE.md
@omicron.sh
@pi.sh
</context>

<tasks>

<task type="auto">
  <name>Task 1: Create executable rho.sh</name>
  <files>rho.sh</files>
  <action>Create rho.sh at the repository root, matching the two-line form of omicron.sh and pi.sh: the shebang `#!/bin/sh`, then a printf command that outputs the word rho followed by a newline. Use no bash-specific syntax. Set the executable bit with chmod +x, then stage only rho.sh and commit it. Do not push, change git remotes, or edit .planning/config.json.</action>
  <verify>
    <automated>cd "$(git rev-parse --show-toplevel)" && sh -n rho.sh && test "$(./rho.sh)" = rho && git ls-files -s rho.sh | grep -q '^100755 ' && git diff --quiet HEAD -- rho.sh</automated>
  </verify>
  <done>./rho.sh prints `rho` and exits 0; the file is committed with mode 100755.</done>
</task>

</tasks>

<threat_model>
No trust boundaries: the script takes no input, uses no network or secrets, and installs no packages.

| Threat ID | Category | Component | Disposition | Mitigation Plan |
|-----------|----------|-----------|-------------|-----------------|
| T-msj-01 | Tampering | rho.sh | accept | Constant output, no input or privileges |
</threat_model>

<verification>
The Task 1 automated command exits 0.
</verification>

<success_criteria>
- rho.sh exists at the repo root, is executable, and prints `rho`
- No other source files changed
</success_criteria>

<output>
Create `.planning/quick/261231-msj-add-rho-sh-posix-sh-script-printing-rho-/261231-msj-SUMMARY.md` when done
</output>
