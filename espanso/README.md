# espanso

Text expansion, copied to espanso's config folder by `sync.sh`.
`$|$` marks where the cursor lands.

## Pro (`pro.yml`)

| Trigger    | Expands to                         |
| ---------- | ---------------------------------- |
| `;mail`    | `arn@ibanfirst.com`                |
| `;ooo`     | out-of-office reply, form for date and contact |
| `;rev`     | share a PR for review              |
| `;wip`     | "I'm on it"                        |
| `;done`    | "it's done"                        |
| `;dispo`   | ask for 2 minutes                  |
| `;ack`     | acknowledge receipt                |
| `;thx`     | thanks                             |
| `;hi`      | message opener                     |
| `;relance` | follow-up reminder                 |
| `;call`    | suggest a quick call               |
| `;clar`    | ask for clarification              |
| `;nope`    | politely decline a slot            |
| `;blok`    | flag a blocker                     |
| `;recap`   | meeting recap                      |
| `;cu`      | closing line                       |

## Perso (`perso.yml`)

Not in git (the repo is public): the file lives only on this machine and `sync.sh` still copies it.

| Trigger | Expands to             |
| ------- | ---------------------- |
| `;ange` | main personal Gmail    |
| `;raph` | second personal Gmail  |
| `;date` | today, `05/12/2026`    |

## SQL Snowflake (`sql.yml`)

| Trigger    | Expands to              |
| ---------- | ----------------------- |
| `;qsel`    | `SELECT * FROM`         |
| `;qcnt`    | `SELECT COUNT(*) FROM`  |
| `;qd2d`    | `::DATE`                |
| `;qtodate` | `TO_DATE()`             |
| `;qtrunc`  | `DATE_TRUNC('month', )` |
| `;qdadd`   | `DATEADD('day', 1, )`   |
| `;qddiff`  | `DATEDIFF('day', , )`   |
| `;qcdate`  | `CURRENT_DATE`          |
| `;qcts`    | `CURRENT_TIMESTAMP()`   |
| `;qlimit`  | `LIMIT 100`             |

## Python (`python.yml`)

| Trigger  | Expands to                   |
| -------- | ---------------------------- |
| `;pmain` | `if __name__ == "__main__":` |
| `;pdef`  | function definition          |
| `;pcls`  | class with `__init__`        |
| `;plog`  | module logger setup          |
| `;ptry`  | try / except block           |
| `;pf`    | f-string `f""`               |
| `;pbp`   | `breakpoint()`               |
| `;plc`   | list comprehension           |

## Emojis (`emoji.yml`)

### Dev (`;;`)

| `;;rocket` 🚀 | `;;sparkle` ✨  | `;;bug` 🐛   | `;;fire` 🔥 | `;;check` ✅ |
| ------------ | -------------- | ----------- | ---------- | ----------- |
| `;;wrench` 🔧 | `;;recycle` ♻️ | `;;warn` ⚠️ | `;;memo` 📝 | `;;boom` 💥  |
| `;;lipstick` 💄 | `;;lock` 🔒 |  |  |  |

### Teams (`@@`)

| `@@up` 👍    | `@@down` 👎 | `@@ok` 👌   | `@@eyes` 👀 | `@@party` 🎉  |
| ----------- | ---------- | ---------- | ---------- | ------------ |
| `@@think` 🤔 | `@@pray` 🙏 | `@@clap` 👏 | `@@100` 💯  | `@@muscle` 💪 |
| `@@wave` 👋 | `@@sweat` 😅 | `@@facepalm` 🤦 |  |  |

### Normal (`::`)

| `::smile` 😄 | `::laugh` 😂 | `::wink` 😉 | `::cool` 😎   | `::love` 😍 |
| ----------- | ----------- | ---------- | ------------ | ---------- |
| `::wow` 😮   | `::sad` 😞   | `::cry` 😢  | `::heart` ❤️ | `::smirk` 😏 |
| `::sleep` 😴 |  |  |  |  |
