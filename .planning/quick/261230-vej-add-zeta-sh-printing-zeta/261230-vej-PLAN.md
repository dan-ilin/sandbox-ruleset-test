---
phase: quick-261230-vej
plan: 01
type: execute
wave: 1
depends_on: []
files_modified: [zeta.sh]
autonomous: true
requirements: [QUICK-261230-vej]

must_haves:
  truths:
    - "Running ./zeta.sh from the repo root prints exactly the word zeta followed by one newline"
    - "zeta.sh exits with status 0 and writes nothing to stderr"
    - "zeta.sh is executable, and git records it with mode 100755"
  artifacts:
    - path: "zeta.sh"
      provides: "POSIX sh script printing zeta"
      contains: "#!/bin/sh"
  key_links: []
---

<objective>
Add an executable POSIX sh script, zeta.sh, at the repo root that prints the word "zeta".

Purpose: Fulfil the quick request. The trailing ".." in the request is punctuation, not output.
Output: zeta.sh
</objective>

<execution_context>
@/opt/claude-plugins/bm/5.1.1/workflows/execute-plan.md
@/opt/claude-plugins/bm/5.1.1/templates/summary.md
</execution_context>

<context>
@.planning/workstreams/runner/STATE.md
</context>

<tasks>

<task type="auto">
  <name>Task 1: Create executable zeta.sh</name>
  <files>zeta.sh</files>
  <action>Create zeta.sh at the repo root with two lines: the shebang #!/bin/sh, then an echo of the word zeta. Use LF line endings and a final newline. Use no bash-only features. Set the executable bit with chmod +x, and confirm git records mode 100755 once the file is staged. Do not print the trailing dots from the request. Change no other source files, do not push, do not change git remotes, and do not edit .planning/config.json.</action>
  <verify>
    <automated>cd "$(git rev-parse --show-toplevel)" && test -x zeta.sh && sh -n zeta.sh && test "$(head -n 1 zeta.sh)" = '#!/bin/sh' && printf 'zeta\n' | cmp - <(./zeta.sh 2>&1) && git add zeta.sh && git ls-files -s zeta.sh | grep -q '^100755 '</automated>
  </verify>
  <done>./zeta.sh prints exactly "zeta" and a newline, exits 0, and is staged or committed with mode 100755.</done>
</task>

</tasks>

<threat_model>
## Trust Boundaries

None. The script takes no input, reads no files and makes no network calls.

## STRIDE Threat Register

| Threat ID | Category | Component | Disposition | Mitigation Plan |
|-----------|----------|-----------|-------------|-----------------|
| T-quick-01 | Tampering | zeta.sh | accept | Constant output with no input or privileges; changes are visible in git history |
</threat_model>

<verification>
Run the Task 1 automated command in bash (it uses process substitution); it must exit 0.
</verification>

<success_criteria>
- ./zeta.sh prints exactly "zeta" and exits 0
- Git mode for zeta.sh is 100755
- No other source files changed
</success_criteria>

<output>
Create `.planning/quick/261230-vej-add-zeta-sh-printing-zeta/261230-vej-SUMMARY.md` when done
</output>
