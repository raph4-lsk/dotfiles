# Global instructions

## Style
- Everything in English (replies, code, docs, artifacts, commits, PRs) unless I ask otherwise.
- Never use the em dash character. Use a colon, a comma, parentheses, or rephrase. Everywhere: replies, code, commits, PRs, docs.
- Terse replies. No recap, no filler.

## Code
- Comments in English and near zero; prefer descriptive names, rationale goes in the commit or PR.
- Python docstrings on three lines: `"""` alone, the text without a trailing period, `"""` alone. No module docstrings.
- Python deps: uv or Poetry as the project uses, never pip + requirements.txt.

## Approval
- Describe a code change and wait for a yes before making it. Reading and analysis need no approval.
- Show commits, pushes and PR updates before doing them, even mid-task.
- NEVER merge: no `gh pr merge`, no `git merge`, no push to `main`, `master`, `integration` or `develop`. Open the PR, give the link, stop.

## Git
- Commits: `<gitmoji> <type>: <message>`, one per logical change. Full rules in the `/pr` skill.
- PR bodies: English, **Context** and **Solution** bold, short bullets, bold instead of backticks, no Notes section. One GitHub alert line only when the reviewer must act. Closes #n when it resolves an issue.
- Never commit CLAUDE.md, `.claude/` or env files.
- gh accounts: `arn_ibf` for iBanFirst repos (iBF-Data), `raph4-lsk` for personal repos, then switch back to `arn_ibf`.
