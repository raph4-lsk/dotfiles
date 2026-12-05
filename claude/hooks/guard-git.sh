#!/bin/bash
# PreToolUse(Bash): blocks broad git add, Claude files, and gh PR calls on the wrong account.

cmd=$(jq -r '.tool_input.command // ""')

if grep -qE 'git add[^&;|]*( -A| --all| \.( |$|&|;))' <<<"$cmd"; then
  echo "Blocked: stage named files, not git add -A or git add ." >&2
  exit 2
fi

if grep -qE 'git add[^&;|]*(CLAUDE\.md|\.claude/|perso\.yml|\.env)' <<<"$cmd"; then
  echo "Blocked: CLAUDE.md, .claude/, perso.yml and .env stay out of git" >&2
  exit 2
fi

grep -qE 'gh pr (create|edit|comment|review)' <<<"$cmd" || exit 0

owner=$(git remote get-url origin 2>/dev/null | sed -E 's#.*[:/]([^/]+)/[^/]+$#\1#')
case "$owner" in
  iBF-Data | ibanfirst* | iBanFirst*) want=arn_ibf ;;
  raph4-lsk) want=raph4-lsk ;;
  *) exit 0 ;;
esac

grep -qE "gh auth switch (-u|--user) $want" <<<"$cmd" && exit 0

active=$(gh auth status --active 2>&1 | sed -nE 's/.*account ([^ ]+).*/\1/p' | head -1)
if [ "$active" != "$want" ]; then
  echo "Blocked: $owner needs gh account $want, active is $active. Run gh auth switch -u $want first" >&2
  exit 2
fi
