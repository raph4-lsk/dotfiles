---
name: jira
description: Create a ticket in the DATA Jira project from a one-line description. Drafts description, epic, story points and sprint, asks for the assignee, creates it through Claude in Chrome after a yes.
argument-hint: <what>
disable-model-invocation: true
---

Input: $ARGUMENTS. Project: https://ibanfirst.atlassian.net/jira/software/projects/DATA

## Steps

1. Load the Chrome tools in one ToolSearch, open a new tab on the project, go to its backlog. Not logged in: stop and ask
2. Read the open epics and the active and future sprints
3. Draft:
   - Type: Story, Bug or Task, picked from the description
   - Title: short, imperative
   - Description: **Context**, **Goal**, **Acceptance criteria** (short bullets)
   - Epic: the closest open epic, or none, with one line why
   - Story points: 1, 2, 3, 5, 8 or 13, with one line why
   - Sprint: the active one by default, the next one if the active one ends within 2 days
4. Ask the assignee with AskUserQuestion: me or unassigned
5. Show the full draft. Wait for a yes, apply edits if asked
6. Create it from the project's Create form, fill every field, submit
7. Open the new ticket to check every field, close the tab, reply with the key and link only

## Rules

- Everything in English: title, description, draft, replies
- Terse and precise: no filler, no restating the title, each bullet a concrete fact or a checkable criterion
- No em dash
- Never put client data or secrets (names, IBANs, amounts, credentials) in a ticket
- A field the form lacks or rejects: stop and say which, never guess
