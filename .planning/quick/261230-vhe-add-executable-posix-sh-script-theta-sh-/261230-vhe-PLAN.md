---
phase: quick-261230-vhe
plan: 01
type: execute
wave: 1
depends_on: []
files_modified: [theta.sh]
autonomous: true
requirements: [QUICK-261230-vhe]

must_haves:
  truths:
    - "Running ./theta.sh from the repo root prints exactly the word theta followed by a newline and exits 0"
    - "theta.sh is executable, and git records it with mode 100755"
  artifacts:
    - path: "theta.sh"
      provides: "Executable POSIX sh script that prints theta"
      contains: "#!/bin/sh"
  key_links: []
---

<objective>
Add an executable POSIX sh script `theta.sh` at the repo root that prints the word `theta`.

Purpose: Deliver the requested script.
Output: `theta.sh`
</objective>

<context>
@.planning/STATE.md
</context>

<tasks>

<task type="auto">
  <name>Task 1: Create executable theta.sh</name>
  <files>theta.sh</files>
  <action>Create theta.sh at the repo root with two lines: the shebang `#!/bin/sh`, then `echo theta`. End the file with a newline and use LF line endings. Use no bash-specific syntax. Set the executable bit with chmod 755 so git records mode 100755 when the file is staged. Change no other source files. Never push, change git remotes, or edit .planning/config.json.</action>
  <verify>
    <automated>cd "$(git rev-parse --show-toplevel)" && test -x theta.sh && test "$(head -n 1 theta.sh)" = '#!/bin/sh' && sh -n theta.sh && ./theta.sh | od -An -c | tr -d ' ' | grep -Fxq 'theta\n' && git add theta.sh && git ls-files -s theta.sh | grep -q '^100755 '</automated>
  </verify>
  <done>./theta.sh prints exactly "theta" plus a newline, exits 0, and is staged with mode 100755.</done>
</task>

</tasks>

<threat_model>
## Trust Boundaries

None. The script takes no input, uses no network, and installs no packages.

## STRIDE Threat Register

| Threat ID | Category | Component | Disposition | Mitigation Plan |
|-----------|----------|-----------|-------------|-----------------|
| T-quick-01 | Tampering | theta.sh | accept | Constant output with no input or privileges; changes are visible in git review |
</threat_model>

<verification>
Run the Task 1 automated command; it must exit 0.
</verification>

<success_criteria>
- theta.sh exists at the repo root, is executable, and uses the `#!/bin/sh` shebang
- Its output is exactly `theta` followed by a newline, with exit status 0
</success_criteria>

<output>
Create `.planning/quick/261230-vhe-add-executable-posix-sh-script-theta-sh-/261230-vhe-SUMMARY.md` when done
</output>
