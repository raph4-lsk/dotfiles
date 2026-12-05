# claude

Claude Code config, copied into `~/.claude/` by `sync.sh`.

| Path                      | Goes to                  | Does                                                  |
| ------------------------- | ------------------------ | ----------------------------------------------------- |
| `skills/`                 | `skills/`                | personal skills, `synced/` left alone                 |
| `agents/`                 | `agents/`                | subagents                                             |
| `hooks/`                  | `hooks/`                 | hook scripts wired in `settings.json`                 |
| `settings.json`           | merged into `settings.json` | repo keys win, local-only keys (autoMode, env) kept |
| `global-instructions.md`  | `CLAUDE.md`              | global instructions                                   |
| `statusline.sh`           | `statusline.sh`          | status line                                           |
| `themes/`                 | `themes/`                | color themes                                          |

| Skill       | Does                                                |
| ----------- | --------------------------------------------------- |
| `/pr`       | commit, push, open the PR on the right gh account   |
| `/review`   | review a PR or branch, `--explain` to walk through it |
| `/artifact` | terse claude.ai artifact page                       |
| `/setup`    | write a CLAUDE.md and lock credential files         |

| Hook           | Blocks                                                        |
| -------------- | ------------------------------------------------------------- |
| `guard-git.sh` | `git add -A` / `.`, Claude and env files, PR on wrong account |
| `no-em-dash.sh`| em dash in written files                                      |
