# claude-memory-notes

A tiny, global note-taking system for [Claude Code](https://claude.com/claude-code).
While you talk to Claude — in the CLI, the desktop app, or anywhere on your Mac —
you can capture a learning, a tech debt you can't fix right now, a tip, a
decision, or any memory worth keeping. Notes are plain markdown, organized by
day, so you can import the `notes/` folder into the macOS **Notes** app and
review them later.

## Commands

| Command | What it does |
|---|---|
| `/notes:create [hint]` | Reads what you were discussing and saves a dated, tagged note. |
| `/notes:list [tag\|text]` | Lists saved notes, newest first; optionally filtered. |
| `/notes:tags` | Lists every tag in use with counts. |
| `/notes:files` | Lists the daily note files with note counts. |
| `/notes:remove <tag\|text>` | Removes matching notes (asks first). |
| `/notes:purge` | Deletes all notes (asks first). |

## Install

There are two ways in, depending on how you like to trigger it.

### Option A — slash commands (`/notes:create`, typed)

Clone the repo, then run the installer:

```bash
git clone https://github.com/thadeu/claude-memory-notes.git ~/code/claude-memory-notes
cd ~/code/claude-memory-notes
./install.sh
```

The installer symlinks `commands/` into `~/.claude/commands/notes`, which is what
gives you the global `/notes:*` namespace in every project. Edit the files in
`commands/` and the changes take effect everywhere — no reinstall needed.

> Cloning somewhere other than `~/code/claude-memory-notes`? The installer will
> tell you to set `CLAUDE_NOTES_DIR` so the commands know where your notes live.

### Option B — skill (model-invoked, via `npx skills`)

No clone needed. Installs the root `SKILL.md` globally so Claude captures notes
when you ask in plain language ("save this as a note", "anota esse débito"):

```bash
npx skills add thadeu/claude-memory-notes -g
```

Both options write to the same place, so you can use either or both. The slash
commands give you the typed `/notes:*` namespace; the skill is triggered by
natural language.

## Where notes are stored

- Default: `~/code/claude-memory-notes/notes/`, one file per day (`YYYY-MM-DD.md`).
- Override with the `CLAUDE_NOTES_DIR` environment variable.

**Your notes are never committed.** `.gitignore` excludes `notes/*.md`, so the
repo carries only the commands — your memories stay on your machine. That means
each machine keeps its own notes; the repo just syncs the tooling.

## Note format

```markdown
# 2026-06-04

## [14:32] FreeSwitch dialplan tech debt
#freeswitch #tech-debt

The XML dialplan duplicates extension logic across contexts. Can't refactor
now — mid-migration to the new routing module; revisit after that ships.

---
```

- A note = a `## [HH:MM] Title` heading, a `#tag` line, a body, and a `---`.
- Tags are kebab-case hashtags. Topic tags (project/tech) plus optional kind
  tags: `#tech-debt #tip #learning #decision #gotcha #todo #idea #bug`.

## Import into macOS Notes

In the Notes app: **File → Import to Notes…** and select the `notes/` folder (or
individual `.md` files). The markdown structure is preserved, and the tags make
each entry easy to find later.

## License

MIT
