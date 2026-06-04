---
description: notes:list — list saved notes (newest first), optionally filtered by a tag or text
---

List the notes saved under `~/code/claude-memory-notes/notes/`.

`$ARGUMENTS` (optional): a filter. If it starts with `#` (or matches a known tag), filter to notes carrying that tag. Otherwise treat it as case-insensitive text to match against titles and tags.

## Steps

1. Gather the note headings and their tags:

```bash
NOTES_DIR="${CLAUDE_NOTES_DIR:-$HOME/code/claude-memory-notes/notes}"
[ -d "$NOTES_DIR" ] && ls -1 "$NOTES_DIR"/*.md 2>/dev/null || echo "NO_NOTES"
```

2. For each daily file (process newest date first), read it and extract every note: the `## [HH:MM] Title` line and the `#tags` line directly under it.

3. If `$ARGUMENTS` is given, keep only matching notes (by tag or by text in title/tags).

4. Render a compact list grouped by day, newest day first, e.g.:

```
2026-06-04
  14:32  FreeSwitch dialplan tech debt        #freeswitch #tech-debt
  09:10  pnpm workspace hoisting gotcha        #pnpm #gotcha

2026-06-02
  18:40  Idea: cache clowk tokens in Redis     #clowk #idea
```

5. End with a one-line summary: total notes (and the active filter, if any). If there are no notes, say so plainly and mention `/notes:create`.
