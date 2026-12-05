---
name: artifact
description: Make or update a claude.ai artifact page in the user's terse style (cheat sheets, layouts, proposals, mockups). Use when the user asks for an artifact or a page to view or share.
argument-hint: [subject]
---

## Style

- English, every word on the page, unless the user asks otherwise. Title, then panels. No intro, no paragraph, no conclusion
- One line = a label and its value or keys. Cut every word that does not change an action
- Space Grotesk for titles and keycaps, Inter for text. Dark panels (#202227 → #15171a), radius 18px
- Accents: blue #26467a for layer holds, coral #ff5a4e ring for new or important items
- Data as a JS array rendered by a small map, so edits stay one line
- Readable on phone: grid with `repeat(auto-fit, minmax(min(100%, 300px), 1fr))`

## Steps

1. `guide` (pages topic) once per session before the first publish
2. Write `index.html` in the scratchpad, publish with `publish_files`, private
3. Update an existing one with `edit_version`, never a new artifact for the same subject
4. Reply with the link and at most three bullets. If the user says it is verbose, halve it
