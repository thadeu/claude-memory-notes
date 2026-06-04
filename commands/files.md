---
description: notes:files — list the daily note files with how many notes each holds
---

List the daily note files under `~/code/claude-memory-notes/notes/`.

## Steps

1. List files (newest first) and count notes per file (a note = a `## ` heading):

```bash
NOTES_DIR="${CLAUDE_NOTES_DIR:-$HOME/code/claude-memory-notes/notes}"
if [ -d "$NOTES_DIR" ] && ls "$NOTES_DIR"/*.md >/dev/null 2>&1; then
  for f in $(ls -1 "$NOTES_DIR"/*.md | sort -r); do
    printf '%s\t%s notes\n' "$(basename "$f" .md)" "$(grep -c '^## ' "$f")"
  done
else
  echo "NO_NOTES"
fi
```

2. Render as a list: date — N notes. Include the total number of files and total notes at the end.

3. If there are no files, say so and mention `/notes:create`.
