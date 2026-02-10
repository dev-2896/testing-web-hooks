#!/bin/bash
# Sends a macOS notification when Claude needs attention

osascript -e 'display notification "Claude Code needs your attention" with title "Claude Code" sound name "Ping"' 2>/dev/null

exit 0
