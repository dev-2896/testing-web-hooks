# testing-web-hooks

A collection of Claude Code hooks for safer and smoother agent workflows.

## Hooks

| Hook | Event | What it does |
|------|-------|-------------|
| `protect-files.sh` | PreToolUse (Edit/Write) | Blocks edits to `.env`, lock files, and `.git/` |
| `format-on-edit.sh` | PostToolUse (Edit/Write) | Auto-formats files with prettier/shfmt after edits |
| `notify.sh` | Notification | macOS notification when Claude needs attention |
| Session context | SessionStart (compact) | Re-injects project context after compaction |

## Setup

Clone the repo and the hooks are ready to use — Claude Code reads `.claude/settings.json` automatically.

To customize protected file patterns, edit `.claude/hooks/protect-files.sh`.
