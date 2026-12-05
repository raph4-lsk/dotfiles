---
name: review
description: Review a PR or the current branch against correctness and the user's conventions, or explain it with --explain. Read only, never commits. Takes a PR URL or number, or nothing for the current branch.
argument-hint: [--explain] [pr-url|number]
disable-model-invocation: true
---

Target: $ARGUMENTS. Empty means `git diff $(git merge-base HEAD origin/main)...HEAD`.

## Gather

- `gh pr view <n> --json title,body,baseRefName,files` and `gh pr diff <n>`. On an auth error, switch to the other gh account (`arn_ibf` for iBanFirst, `raph4-lsk` for personal), retry, switch back
- Not in a clone of the repo: clone the PR head into `${TMPDIR}/claude-review` (`git fetch origin pull/<n>/head`), delete it at the end
- Read the code around each hunk, grep the callers of changed symbols, check test coverage
- Diff over ~800 lines: hand files to the `reviewer` agent in parallel, merge its findings

## Check

1. Correctness: bugs, unhandled errors, unchanged callers, races, data loss
2. Secrets: tokens, passwords, certificates, client data. Never print a value
3. User rules: comments in English and near zero, Python docstrings on three lines, no em dash, no CLAUDE.md or `.claude/` committed, PR body Context / Solution bullets

## Output

English, in chat, nothing posted, nothing committed. One block per finding, most severe first:

**<n>. 🔴|🟠|🟡 <claim, one line>**
`file:line`, why it matters in one line.
→ fix, only if not obvious

🔴 breaks, 🟠 changes behavior for others, 🟡 worth a look. "Nothing notable" when clean. No summary, no praise.

## --explain

Instead of findings: **Summary** (1 to 3 lines, intent), **How** (main path end to end, 2 to 5 lines or a numbered list), then the findings above as **Review points**.
