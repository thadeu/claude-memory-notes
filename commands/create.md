---
description: notes:create — capture an insight, tech debt, tip or memory from the current conversation into a dated markdown note
---

You are capturing a **note** from the conversation we are having right now, so the user can review it later (they import `~/code/claude-memory-notes/notes/` into the macOS Notes app).

`$ARGUMENTS` (optional): a hint about what to capture / which angle to focus on. If empty, infer the most note-worthy thing from the recent conversation: a technical debt that can't be fixed now, a learning, a gotcha, a decision, a tip, a TODO for the future.

## Storage layout
- Notes dir: `~/code/claude-memory-notes/notes/`
- One file per day: `YYYY-MM-DD.md`
- Each note is a `## [HH:MM] Title` block, a hashtag line, a body, then a `---` separator.

## Steps

1. Run `date "+%F %H:%M"` to get today's date and the current time. Use these exact values.

2. Compose the note from the conversation (and `$ARGUMENTS` if given):
   - **Title**: ≤ 8 words, specific (e.g. `FreeSwitch dialplan tech debt`).
   - **Tags**: 1–5 short kebab-case hashtags that will help find it later. Always include at least one topic tag (project/tech) and, when it fits, a kind tag from: `#tech-debt #tip #learning #decision #gotcha #todo #idea #bug`.
   - **Body**: 1–4 short paragraphs or bullets. Capture WHAT it is, WHY it matters, and (for debt/todo) WHY it can't be done now / what unblocks it. Include file paths or commands if relevant. Be concise — this is a memory jog, not a doc.

3. Append the note to today's file. Run this, substituting your concrete title/tags/body directly into the heredoc (the heredoc is quoted, so write final text — no shell variables inside it):

```bash
NOTES_DIR="${CLAUDE_NOTES_DIR:-$HOME/code/claude-memory-notes/notes}"
mkdir -p "$NOTES_DIR"
FILE="$NOTES_DIR/$(date +%F).md"
[ -f "$FILE" ] || printf '# %s\n\n' "$(date +%F)" > "$FILE"
cat >> "$FILE" <<'NOTE'
## [HH:MM] Your Title Here
#tag-one #tag-two

Body line one.

Body line two if needed.

---
NOTE
```

4. Confirm to the user in one or two lines: the file it went into, the title, and the tags. Do not paste the whole note back.

Keep it fast and non-interactive — only ask the user something if `$ARGUMENTS` is empty AND the conversation has no clear note-worthy content.
