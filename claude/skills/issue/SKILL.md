---
name: issue
description: Create a GitHub issue from a one-line description. Picks the type (bug, feat, chore), drafts it, creates it after a yes. Use when the user asks to open or file an issue.
argument-hint: <what> [repo url]
disable-model-invocation: true
---

Input: $ARGUMENTS. The repo is the current one, or the URL if given.

## Type

Pick it from the description, never ask:

| Type  | When                         | Title          | Label         | Body                                   |
| ----- | ---------------------------- | -------------- | ------------- | -------------------------------------- |
| bug   | something broken or wrong    | `🐛 bug: …`    | `bug`         | **Problem**, **Repro**, **Expected**   |
| feat  | new capability or change     | `✨ feat: …`   | `enhancement` | **Need**, **Proposal**                 |
| chore | maintenance, cleanup, deps   | `🚀 chore: …`  | `chore`       | **Task**                               |

## Steps

1. Read enough code or logs to make Repro and Proposal concrete (`file:line` in bold, no backticks)
2. Show type, title, label, body. Wait for a yes
3. gh account from the remote owner: `arn_ibf` for iBanFirst, `raph4-lsk` for personal, switch back to `arn_ibf` after
4. `gh issue create --title … --body … --label …`. Drop the label if the repo lacks it
5. Reply with the link only

## Body

English, short bullets, bold for identifiers, no backticks, no em dash. One `> [!NOTE]` line only when it helps (workaround, related issue).
