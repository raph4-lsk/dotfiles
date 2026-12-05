#!/bin/bash
# PreToolUse(Write|Edit): blocks text containing an em dash.

text=$(jq -r '.tool_input | [.content, .new_string, (.edits // [] | .[].new_string)] | map(select(. != null)) | join("\n")')

if grep -q '—' <<<"$text"; then
  echo "Blocked: em dash found. Use a colon, a comma or parentheses" >&2
  exit 2
fi
