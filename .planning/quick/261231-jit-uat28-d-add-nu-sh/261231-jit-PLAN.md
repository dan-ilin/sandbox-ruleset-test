---
phase: quick-261231-jit
plan: 01
type: execute
wave: 1
depends_on: []
files_modified: [nu.sh]
autonomous: true
requirements: [QUICK-261231-jit]
must_haves:
  truths:
    - "Running ./nu.sh from the repository root prints nu and exits 0"
  artifacts:
    - path: "nu.sh"
      provides: "Executable POSIX sh script that prints nu"
      contains: "#!/bin/sh"
  key_links: []
---

<objective>
Add an executable POSIX sh script `nu.sh` at the repository root that prints `nu`.

Purpose: Sibling to the existing `mu.sh`.
Output: `nu.sh` (mode 100755)
</objective>

<context>
@mu.sh
</context>

<tasks>

<task type="auto">
  <name>Task 1: Add executable nu.sh</name>
  <files>nu.sh</files>
  <action>Create nu.sh at the repository root, mirroring mu.sh: a `#!/bin/sh` shebang line, then a single printf statement that outputs nu followed by a newline. End the file with a newline. Set the executable bit with chmod 755 so git records mode 100755. Change no other source files.</action>
  <verify>
    <automated>test -x nu.sh && sh -n nu.sh && test "$(head -n 1 nu.sh)" = '#!/bin/sh' && test "$(./nu.sh)" = nu</automated>
  </verify>
  <done>./nu.sh prints exactly nu plus a newline, exits 0, and the file is executable.</done>
</task>

</tasks>

<threat_model>
No trust boundaries: the script takes no input, uses no network, and installs no packages.

| Threat ID | Category | Component | Disposition | Mitigation Plan |
|-----------|----------|-----------|-------------|-----------------|
| T-jit-01 | Tampering | nu.sh | accept | Static output only, no untrusted input |
</threat_model>

<verification>
The Task 1 automated check passes from the repository root.
</verification>

<success_criteria>
nu.sh exists at the repository root, is executable, and prints nu.
</success_criteria>

<output>
Create `.planning/quick/261231-jit-uat28-d-add-nu-sh/261231-jit-SUMMARY.md` when done
</output>
