---
description: notes:remove — remove notes matching a tag or a title/text, after confirmation
---

Remove one or more notes from `~/code/claude-memory-notes/notes/`.

`$ARGUMENTS`: required. Either a tag (e.g. `#tech-debt` or `tech-debt`) or text matching a note title. If empty, ask the user what to remove and stop.

## Steps

1. Find matching notes. A note is the block from a `## [HH:MM] Title` line through the next `---` separator (inclusive). Match when:
   - the argument is a tag → the note's tag line contains it, OR
   - the argument is text → the title (or tag line) contains it, case-insensitive.

   Search across all daily files:

```bash
NOTES_DIR="${CLAUDE_NOTES_DIR:-$HOME/code/claude-memory-notes/notes}"
grep -rniE '^(## |#).*'"$ARGUMENTS" "$NOTES_DIR" 2>/dev/null || echo "NO_MATCH"
```

2. Read each file that has matches to see the full note blocks.

3. Show the user exactly which notes will be removed (date, time, title, tags) and ask for confirmation. Do not delete anything yet.

4. After the user confirms, remove each matched block (the `## ...` line through its trailing `---`, plus surrounding blank lines) using Edit on the relevant file(s). If removing a note leaves a daily file with only its `# YYYY-MM-DD` header and no notes, delete that file.

5. Report what was removed and how many notes remain.

This is destructive — never skip the confirmation step unless the user passed `--force` (or `yes`) as part of `$ARGUMENTS`.
