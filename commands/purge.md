---
description: notes:purge — delete ALL saved notes, after explicit confirmation
---

Delete **all** notes under `~/code/claude-memory-notes/notes/`. This is irreversible.

## Steps

1. Show what would be deleted (count of files and total notes):

```bash
NOTES_DIR="${CLAUDE_NOTES_DIR:-$HOME/code/claude-memory-notes/notes}"
files=$(ls -1 "$NOTES_DIR"/*.md 2>/dev/null | wc -l | tr -d ' ')
notes=$(grep -rhc '^## ' "$NOTES_DIR"/*.md 2>/dev/null | paste -sd+ - | bc 2>/dev/null)
echo "files=${files:-0} notes=${notes:-0}"
```

2. If there is nothing to delete, say so and stop.

3. Otherwise, ask the user to confirm explicitly (state the file/note counts). Do NOT proceed without a clear "yes". Skip the prompt only if `$ARGUMENTS` contains `--force` or `yes`.

4. On confirmation, delete the markdown files (keep the `notes/` directory itself):

```bash
rm -f ~/code/claude-memory-notes/notes/*.md
```

5. Confirm that all notes were purged.
