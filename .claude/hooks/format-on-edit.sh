#!/bin/bash
# Auto-formats files after Claude edits them
# Supports: prettier (JS/TS/JSON/CSS/MD), shfmt (shell scripts)

INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // empty')

if [ -z "$FILE_PATH" ] || [ ! -f "$FILE_PATH" ]; then
  exit 0
fi

case "$FILE_PATH" in
  *.js|*.ts|*.jsx|*.tsx|*.json|*.css|*.md|*.html|*.yaml|*.yml)
    if command -v npx &>/dev/null; then
      npx --yes prettier --write "$FILE_PATH" 2>/dev/null
    fi
    ;;
  *.sh)
    if command -v shfmt &>/dev/null; then
      shfmt -w "$FILE_PATH" 2>/dev/null
    fi
    ;;
esac

exit 0
