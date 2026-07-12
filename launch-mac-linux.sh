#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if ! command -v claude >/dev/null 2>&1; then
  echo "Claude Code is not installed or not on PATH."
  echo "Install Claude Code, then reopen this folder and run: claude"
  exit 1
fi

claude "Read CLAUDE.md and complete the entire Gumroad preview, fix, publish, URL, and checkout verification workflow."
