---
phase: quick-261230-vjz
plan: 01
type: execute
wave: 1
depends_on: []
files_modified: [kappa.sh]
autonomous: true
requirements: [QUICK-261230-vjz]

must_haves:
  truths:
    - "Running ./kappa.sh from the repo root prints exactly the word kappa followed by a newline and exits 0"
  artifacts:
    - path: "kappa.sh"
      provides: "Executable POSIX sh script printing kappa"
      contains: "#!/bin/sh"
  key_links: []
---

<objective>
Add an executable POSIX sh script `kappa.sh` at the repo root that prints the word kappa.

Purpose: Fulfil the quick task request.
Output: `kappa.sh` (mode 755)
</objective>

<context>
The repo has no existing shell scripts, build system or test framework. No other file needs to change.
</context>

<tasks>

<task type="auto">
  <name>Task 1: Create executable kappa.sh</name>
  <files>kappa.sh</files>
  <action>Create kappa.sh at the repo root with a `#!/bin/sh` shebang on line 1 and a single command that prints the lowercase word kappa followed by a newline, using echo or printf. Use no bash-only syntax. End the file with a newline. Set the executable bit with chmod 755 so git records mode 100755. Do not modify other files, push, change git remotes, or edit .planning/config.json.</action>
  <verify>
    <automated>cd "$(git rev-parse --show-toplevel)" && test -x kappa.sh && test "$(head -n 1 kappa.sh)" = '#!/bin/sh' && sh -n kappa.sh && ./kappa.sh | od -An -c | tr -d ' ' | grep -Fx 'kappa\n'</automated>
  </verify>
  <done>kappa.sh is executable, has a /bin/sh shebang, and ./kappa.sh outputs exactly "kappa" plus a newline with exit status 0.</done>
</task>

</tasks>

<threat_model>
## Trust Boundaries

None. The script takes no input, reads no files or environment, and makes no network calls.

## STRIDE Threat Register

| Threat ID | Category | Component | Disposition | Mitigation Plan |
|-----------|----------|-----------|-------------|-----------------|
| T-vjz-01 | Tampering | kappa.sh | accept | Constant output with no input; no meaningful attack surface |
</threat_model>

<verification>
Run the Task 1 automated check. After the file is committed, `git ls-files -s kappa.sh` shows mode 100755.
</verification>

<success_criteria>
- `./kappa.sh` prints `kappa` and exits 0
- Only kappa.sh is added outside .planning
</success_criteria>

<output>
Create `.planning/quick/261230-vjz-add-kappa-sh-that-prints-kappa/261230-vjz-SUMMARY.md` when done
</output>
