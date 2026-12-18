---
name: clip
description: Copy the code blocks or a named part of Claude's previous answer to the macOS clipboard, each block as its own Maccy entry.
argument-hint: [what to copy, e.g. "the sql", "2nd block"; empty = every code block]
disable-model-invocation: true
---

Input: $ARGUMENTS.

1. Targets from the previous answer:
   - No argument: every code block, in order, prose excluded
   - Argument: only the part(s) it names. Ask if ambiguous
2. Each target exactly as written: no fences, no markdown, indentation kept, no trailing newline
3. One `pbcopy` per target, in reverse order with `sleep 1` between, so the first block ends up on top of Maccy and in the clipboard. Quoted heredoc (`pbcopy <<'EOF'`) so quotes and `$` survive
4. Reply with one line per target: `n. <first 50 chars>…`. Never repeat the content
