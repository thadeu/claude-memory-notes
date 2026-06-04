#!/usr/bin/env bash
#
# Installs the /notes:* commands globally by symlinking this repo's commands/
# directory into ~/.claude/commands/notes. Safe to re-run (idempotent).
#
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="$HOME/.claude/commands/notes"
DEFAULT_HOME="$HOME/code/claude-memory-notes"

mkdir -p "$HOME/.claude/commands"
mkdir -p "$REPO_DIR/notes"

if [ -L "$DEST" ]; then
  rm "$DEST"
elif [ -e "$DEST" ]; then
  echo "✗ $DEST already exists and is not a symlink — move it aside and re-run." >&2
  exit 1
fi

ln -s "$REPO_DIR/commands" "$DEST"

echo "✓ Installed: ~/.claude/commands/notes → $REPO_DIR/commands"
echo "  Commands: /notes:create  /notes:list  /notes:tags  /notes:files  /notes:remove  /notes:purge"
echo
echo "  Notes are stored in: $REPO_DIR/notes  (gitignored — stays on this machine)"

if [ "$REPO_DIR" != "$DEFAULT_HOME" ]; then
  echo
  echo "⚠  This repo is not at the default path ($DEFAULT_HOME)."
  echo "   Add this to your shell profile so the commands find your notes:"
  echo
  echo "     export CLAUDE_NOTES_DIR=\"$REPO_DIR/notes\""
fi
