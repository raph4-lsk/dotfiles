#!/bin/sh
# Notification hook: name the waiting session, the WezTerm workspace is the
# project folder name.
cwd=$(jq -r '.cwd // empty')
project=${cwd:+$(basename "$cwd")}
osascript -e "display notification \"${project:-Claude} is waiting for you\" with title \"Claude Code\""
