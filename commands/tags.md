---
description: notes:tags — list every tag used across notes with how many notes carry it
---

Show all tags used across the notes in `~/code/claude-memory-notes/notes/`, with counts.

## Steps

1. Extract and count tags. Tags are hashtag tokens (`#kebab-case`) that appear on the tag line under each note title:

```bash
NOTES_DIR="${CLAUDE_NOTES_DIR:-$HOME/code/claude-memory-notes/notes}"
grep -rhoE '#[a-z0-9][a-z0-9-]*' "$NOTES_DIR" 2>/dev/null | sort | uniq -c | sort -rn || echo "NO_NOTES"
```

2. Render the result as a clean table sorted by count (desc), then alphabetically for ties:

```
#freeswitch   4
#tech-debt    3
#clowk        2
#tip          2
```

3. End with: total number of distinct tags. If there are none, say so and mention `/notes:create`.
