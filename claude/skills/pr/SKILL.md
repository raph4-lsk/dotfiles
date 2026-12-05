---
name: pr
description: Commit, push and open or update a pull request with the user's gitmoji and PR conventions and the right gh account. Use when the user asks to commit, push, or make a PR.
disable-model-invocation: true
---

## Conventions

- Commit: `<emoji> <type>: <message>`, English, imperative, lowercase, 60 chars max, no period
  - 🐛 fix, ✨ feat, 📝 docs, 💄 style, ♻️ refactor, ✅ test, 🚀 chore, 🔧 config
  - one commit per logical change, never a catch-all
- Branch: `<type>/<2-5-word-slug>`. On `main`, `master`, `develop` or `integration`, branch first
- gh account, from the remote owner:
  - `iBF-Data` or any iBanFirst org → `arn_ibf`
  - `raph4-lsk` or any personal repo → `raph4-lsk`, then `gh auth switch -u arn_ibf` at the end

## Steps

1. `git status`, `git diff`, `git log --oneline -5`
2. Show the user in a few lines: branch, commit message(s), files, PR title and body. Wait for a yes
3. Stage named files only, never `git add -A` or `.`, never CLAUDE.md, `.claude/` or env files
4. Commit, push (`-u origin <branch>` if no upstream)
5. `gh pr create --base main` or `gh pr edit` if one exists
6. Reply with the PR link only. Never merge

## PR body

Title = the commit message. Body, English, nothing else:

**Context**
- the problem, one line per bullet

**Solution**
- the fix, one line per bullet

- `Closes #<n>` as the last Solution bullet when the PR resolves an issue: named by the user, in the branch name (`fix/42-slug`), or in a commit

Rules: 2 to 6 bullets total, bold for identifiers, no backticks, no code blocks, no headings, no Notes or test section, no file list, no footer, no em dash. Caveats go in the chat reply.

Alert: only when the reviewer must act (breaking change, migration, new env var, manual step), one line after Solution, otherwise none:

> [!WARNING]
> Run **sync.sh** after merge, the settings format changed
