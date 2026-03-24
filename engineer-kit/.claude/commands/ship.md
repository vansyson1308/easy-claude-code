Pre-deployment readiness check.

Before shipping, run this checklist for: $ARGUMENTS

1. Delegate to `tester` — all tests pass, coverage adequate
2. Delegate to `code-reviewer` — no critical issues
3. Delegate to `security-auditor` — no vulnerabilities
4. Verify: no console.log/debug statements, no hardcoded secrets, no TODO in new code
5. Produce Ship Report with pass/fail for each gate
