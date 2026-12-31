---
phase: quick-261231-jbx
plan: 01
type: execute
wave: 1
depends_on: []
files_modified: [mu.sh]
autonomous: true
requirements: [QUICK-261231-jbx]

must_haves:
  truths:
    - "Running ./mu.sh from the repository root prints exactly `mu` and a newline, and exits 0"
    - "mu.sh is executable on disk and recorded in git as mode 100755"
  artifacts:
    - path: "mu.sh"
      provides: "POSIX sh script that prints mu"
      contains: "#!/bin/sh"
  key_links: []
---

<objective>
Add an executable POSIX sh script, `mu.sh`, at the repository root that prints `mu`.

Purpose: Fulfil the quick task request.
Output: `mu.sh`
</objective>

<context>
@.planning/workstreams/runner/STATE.md
@lambda.sh
</context>

<tasks>

<task type="auto">
  <name>Task 1: Create executable mu.sh</name>
  <files>mu.sh</files>
  <action>Create mu.sh at the repository root, following the style of lambda.sh, with two lines: the shebang `#!/bin/sh`, then a printf command that outputs the word mu followed by a newline. Use no bash-specific syntax. End the file with a newline. Set the executable bit with chmod +x, then stage and commit only mu.sh for this task, so git records mode 100755. Do not push, change git remotes, or edit .planning/config.json.</action>
  <verify>
    <automated>cd "$(git rev-parse --show-toplevel)" && sh -n mu.sh && test -x mu.sh && test "$(head -n 1 mu.sh)" = '#!/bin/sh' && out="$(./mu.sh && printf x)" && test "$out" = "$(printf 'mu\nx')" && git ls-files -s mu.sh | grep -q '^100755 '</automated>
  </verify>
  <done>./mu.sh prints exactly `mu` plus a newline and exits 0; git tracks the file as mode 100755.</done>
</task>

</tasks>

<threat_model>
## Trust Boundaries

None: the script takes no input, uses no network, and needs no elevated privileges.

## STRIDE Threat Register

| Threat ID | Category | Component | Disposition | Mitigation Plan |
|-----------|----------|-----------|-------------|-----------------|
| T-quick-01 | Tampering | mu.sh | accept | Constant output with no input or dependencies; changes are visible in git |
</threat_model>

<verification>
Run the Task 1 automated command; it must exit 0.
</verification>

<success_criteria>
- mu.sh exists at the repository root, is executable, and prints `mu`
- No other source files are changed
</success_criteria>

<output>
Create `.planning/quick/261231-jbx-add-mu-sh/261231-jbx-SUMMARY.md` when done
</output>
