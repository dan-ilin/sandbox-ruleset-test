---
phase: quick-270101-jsq
plan: 01
type: execute
wave: 1
depends_on: []
files_modified: [tau.sh]
autonomous: true
requirements: [QUICK-270101-jsq]

must_haves:
  truths:
    - "Running ./tau.sh from the repo root prints exactly `tau` and exits 0"
    - "tau.sh is committed with executable mode 100755"
  artifacts:
    - path: "tau.sh"
      provides: "POSIX sh script printing tau"
      contains: "#!/bin/sh"
  key_links: []
---

<objective>
Add an executable POSIX sh script `tau.sh` at the repository root that prints `tau`.

Purpose: Extend the existing set of sibling scripts (omicron.sh, pi.sh, rho.sh).
Output: `tau.sh`
</objective>

<context>
@.planning/workstreams/runner/STATE.md
@rho.sh
</context>

<tasks>

<task type="auto">
  <name>Task 1: Create executable tau.sh</name>
  <files>tau.sh</files>
  <action>Create tau.sh at the repository root, matching the two-line form of rho.sh: the shebang `#!/bin/sh`, then a printf command that outputs the word tau followed by a newline. Use no bash-specific syntax. Set the executable bit with chmod +x, then stage only tau.sh and commit it. Do not push, change git remotes, or edit .planning/config.json.</action>
  <verify>
    <automated>cd "$(git rev-parse --show-toplevel)" && sh -n tau.sh && test "$(./tau.sh)" = tau && git ls-files -s tau.sh | grep -q '^100755 ' && git diff --quiet HEAD -- tau.sh</automated>
  </verify>
  <done>./tau.sh prints `tau` and exits 0; the file is committed with mode 100755.</done>
</task>

</tasks>

<threat_model>
No trust boundaries: the script takes no input, uses no network or secrets, and installs no packages.

| Threat ID | Category | Component | Disposition | Mitigation Plan |
|-----------|----------|-----------|-------------|-----------------|
| T-jsq-01 | Tampering | tau.sh | accept | Constant output, no input or privileges |
</threat_model>

<verification>
The Task 1 automated command exits 0.
</verification>

<success_criteria>
- tau.sh exists at the repo root, is executable, and prints `tau`
- No other source files changed
</success_criteria>

<output>
Create `.planning/quick/270101-jsq-add-tau-sh/270101-jsq-SUMMARY.md` when done
</output>
