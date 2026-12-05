---
name: debug
description: Find the cause of a bug from logs (pasted or a file path), in the current repo or a repo URL. Proposes a fix, edits nothing without a yes.
argument-hint: <logs or path> [repo url]
disable-model-invocation: true
---

Input: $ARGUMENTS.

## Source

- In the repo folder: use it
- Repo URL given: clone into `${TMPDIR}/claude-debug` (`--depth=1`, the branch or tag the logs point to if known), delete it at the end, even on failure
- Neither and the logs name no repo: ask for the URL

## Steps

1. Read the logs. Mask any secret, token or client data before quoting a line
2. Timeline: first real error, not the last symptom. Note timestamps, ids, versions
3. Trace it to the code: stack frames, log messages, `grep` the error text, then the callers
4. Rank hypotheses, check each against code, config, recent commits (`git log -S`)
5. Reproduce if it is cheap and safe (a test, a script). Never touch prod or shared data

## Output

English, in chat:

**Cause**: one line
**Evidence**: the log line, then `file:line` and why it fails
**Fix**: the change, as a short diff or a precise description

Then "Apply it?". Not sure: say so, give the top two hypotheses and the check that separates them.
