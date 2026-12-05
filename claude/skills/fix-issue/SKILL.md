---
name: fix-issue
description: Take a GitHub issue to a pull request that closes it. Reads the issue, branches, proposes the fix, then runs the /pr flow with Closes #n.
argument-hint: <issue number or url>
disable-model-invocation: true
---

Input: $ARGUMENTS.

1. `gh issue view <n> --comments`. gh account as in /pr
2. Branch from an up-to-date `main`: `<type>/<n>-<slug>`, type from the issue (bug → fix)
3. Find the cause like /debug. Show the planned change, wait for a yes, then make it
4. Run the checks the repo has (tests, lint) on what changed
5. Follow /pr. The last Solution bullet is `- Closes #<n>`
