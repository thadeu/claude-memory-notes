---
name: notes
description: >-
  Capture and manage personal memory notes — insights, tech debt, tips,
  decisions, gotchas, TODOs — from the current conversation into dated,
  tagged markdown files for later review (e.g. imported into macOS Notes).
  Use when the user wants to save/jot/remember something for later, capture
  a tech debt that can't be fixed now, note a learning or decision, or list,
  filter, tag, or remove past notes. Triggers on phrasing like "save this as
  a note", "anota isso", "remember this for later", "note this tech debt",
  "list my notes", "what notes do I have", "show my tags". Equivalent to the
  /notes:create, /notes:list, /notes:tags, /notes:files, /notes:remove and
  /notes:purge slash commands.
---

# notes — personal memory capture

A tiny note-taking system. Capture a learning, a tech debt you can't fix right
now, a tip, a decision, or any memory worth keeping, as plain markdown organized
by day. The files are meant to be imported into the macOS **Notes** app and
reviewed later.

## Where notes live

Resolve the notes directory in every shell snippet below as:

```bash
NOTES_DIR="${CLAUDE_NOTES_DIR:-$HOME/code/claude-memory-notes/notes}"
```

- One file per day: `YYYY-MM-DD.md`.
- A note is a `## [HH:MM] Title` heading, a `#tags` line, a body, then a `---`.

Example daily file:

```markdown
# 2026-06-04

## [14:32] FreeSwitch dialplan tech debt
#freeswitch #tech-debt

The XML dialplan duplicates extension logic across contexts. Can't refactor
now — mid-migration to the new routing module; revisit after that ships.

---
```

Tags are kebab-case hashtags: at least one topic tag (project/tech), plus an
optional kind tag from `#tech-debt #tip #learning #decision #gotcha #todo #idea #bug`.

## Capture a note (default action)

When the user wants to save something:

1. Get the date and time: `date "+%F %H:%M"`. Use those exact values.
2. Compose from the conversation (and any hint the user gave):
   - **Title**: ≤ 8 words, specific.
   - **Tags**: 1–5 kebab-case hashtags.
   - **Body**: 1–4 short paragraphs/bullets — WHAT it is, WHY it matters, and
     for debt/TODOs WHY it can't be done now / what unblocks it. Include file
     paths or commands when relevant. Concise — it's a memory jog, not a doc.
3. Append it, substituting your concrete title/tags/body into the quoted heredoc
   (write final text — no shell variables inside it):

```bash
NOTES_DIR="${CLAUDE_NOTES_DIR:-$HOME/code/claude-memory-notes/notes}"
mkdir -p "$NOTES_DIR"
FILE="$NOTES_DIR/$(date +%F).md"
[ -f "$FILE" ] || printf '# %s\n\n' "$(date +%F)" > "$FILE"
cat >> "$FILE" <<'NOTE'
## [HH:MM] Your Title Here
#tag-one #tag-two

Body line one.

---
NOTE
```

4. Confirm in one or two lines: the file, the title, the tags. Don't paste the
   whole note back.

## List notes

```bash
NOTES_DIR="${CLAUDE_NOTES_DIR:-$HOME/code/claude-memory-notes/notes}"
[ -d "$NOTES_DIR" ] && ls -1 "$NOTES_DIR"/*.md 2>/dev/null || echo "NO_NOTES"
```

Read each file (newest day first), extract each `## [HH:MM] Title` and its tag
line, and render a compact list grouped by day. If the user gave a filter, keep
only notes matching it by tag or by text in the title/tags. End with the total.

## List tags

```bash
NOTES_DIR="${CLAUDE_NOTES_DIR:-$HOME/code/claude-memory-notes/notes}"
grep -rhoE '#[a-z0-9][a-z0-9-]*' "$NOTES_DIR" 2>/dev/null | sort | uniq -c | sort -rn || echo "NO_NOTES"
```

Render as a table sorted by count (desc), then alphabetically. End with the
number of distinct tags.

## List files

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

## Remove notes (by tag or text)

A note is the block from a `## [HH:MM] Title` line through the next `---`. Find
matches, show the user exactly which notes will be removed, and **ask for
confirmation** before editing. Then remove each matched block; if a daily file
is left with only its `# YYYY-MM-DD` header, delete the file.

```bash
NOTES_DIR="${CLAUDE_NOTES_DIR:-$HOME/code/claude-memory-notes/notes}"
grep -rniE '^(## |#).*<query>' "$NOTES_DIR" 2>/dev/null || echo "NO_MATCH"
```

## Purge all notes

Destructive and irreversible. Show the file/note counts, **ask for explicit
confirmation**, then:

```bash
NOTES_DIR="${CLAUDE_NOTES_DIR:-$HOME/code/claude-memory-notes/notes}"
rm -f "$NOTES_DIR"/*.md
```

## Import into macOS Notes

Notes app → **File → Import to Notes…** → select the notes directory. The
markdown structure is preserved and the tags make entries easy to find.
