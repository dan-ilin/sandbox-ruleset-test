---
phase: quick-261230-vcy
plan: 01
type: execute
wave: 1
depends_on: []
files_modified: [epsilon.sh]
autonomous: true
requirements: [QUICK-261230-vcy]

must_haves:
  truths:
    - "Running ./epsilon.sh from the repo root prints exactly the word epsilon and exits 0"
  artifacts:
    - path: "epsilon.sh"
      provides: "Executable POSIX sh script printing epsilon"
      contains: "#!/bin/sh"
  key_links: []
---

<objective>
Add an executable POSIX sh script `epsilon.sh` at the repo root that prints the word epsilon.

Purpose: Fulfil the quick task request.
Output: `epsilon.sh` (mode 755)
</objective>

<context>
No existing scripts or CLAUDE.md in the repo; there are no conventions to match.
</context>

<tasks>

<task type="auto">
  <name>Task 1: Create executable epsilon.sh</name>
  <files>epsilon.sh</files>
  <action>Create epsilon.sh at the repo root with two lines: the shebang #!/bin/sh, then an echo of the word epsilon. End the file with a newline and use no bash-specific syntax. Set the executable bit with chmod 755 so that git records mode 100755. Do not modify any other source file, push, change git remotes, or edit .planning/config.json.</action>
  <verify>
    <automated>cd "$(git rev-parse --show-toplevel)" && test -x epsilon.sh && sh -n epsilon.sh && test "$(head -n 1 epsilon.sh)" = '#!/bin/sh' && out="$(./epsilon.sh)" && test "$out" = epsilon</automated>
  </verify>
  <done>epsilon.sh is executable, has a #!/bin/sh shebang, prints exactly epsilon, and exits 0.</done>
</task>

</tasks>

<threat_model>
## Trust Boundaries

None: the script takes no input, uses no network, and needs no privileges.

## STRIDE Threat Register

| Threat ID | Category | Component | Disposition | Mitigation Plan |
|-----------|----------|-----------|-------------|-----------------|
| T-quick-01 | Tampering | epsilon.sh | accept | Constant output with no input; protected by normal repo review |
</threat_model>

<verification>
The Task 1 automated command exits 0.
</verification>

<success_criteria>
`./epsilon.sh` prints `epsilon` and exits 0.
</success_criteria>

<output>
Create `.planning/quick/261230-vcy-add-executable-posix-sh-script-epsilon-s/261230-vcy-SUMMARY.md` when done
</output>
