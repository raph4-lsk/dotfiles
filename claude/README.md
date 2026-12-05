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
| `/issue`    | issue from one line, type picked for you            |
| `/debug`    | cause and fix from logs, here or in a repo URL      |
| `/fix-issue`| issue to a PR that closes it                        |
| `/setup`    | write a CLAUDE.md and lock credential files         |

| Hook           | Blocks                                                        |
| -------------- | ------------------------------------------------------------- |
| `guard-git.sh` | `git add -A` / `.`, Claude and env files, em dash in commits, PRs and issues, backticks in PR and issue bodies, wrong gh account |
| `no-em-dash.sh`| em dash in written files                                      |
