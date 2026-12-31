---
name: writing-voice
description: Build or update the user's voice and tone in ~/.claude/voice/voice.md, for GitHub writing, code comments and docs, and commit messages. Use only when the user runs /writing-voice (or /wv), or at project initiation.
---

# Voice and tone
The voice and tone file sets how Claude writes on GitHub (issues,
comments, PR descriptions, handoff summaries), code comments and docs,
and commit messages. Not chat replies. Style only: where it conflicts
with the workflow rules, templates or project rules, those win.

Personal files:
- `~/.claude/voice/voice.md`: the rules and examples. Projects import it
  with `@~/.claude/voice/voice.md`.
- `~/.claude/voice/examples/`: the passages the user picked. Only this
  skill uses them.

## Voice and tone initiation
If `voice.md` exists, ask whether to turn on voice and tone for this
project; if yes, `/writing-voice on`. If it doesn't exist, tell the user: "No
voice and tone set up yet; run `/writing-voice` to create one."

## On and off
- `/writing-voice on`: add `@~/.claude/voice/voice.md` to the current project's
  CLAUDE.md.
- `/writing-voice off`: remove it. The rules in `voice.md` stay.

## Create or update
If `voice.md` doesn't exist, create it; otherwise update it. Keep it
short: it loads in every session of a project that imports it.

### Create
1. Collect samples the user wrote, one area at a time: ask them to paste
   writing or name files. From named files, show 2–3 short candidates;
   the user picks which to keep.
2. Save the picked passages to `examples/<area>.md`, each with where it
   came from.
3. Draft `voice.md` from `~/.claude/templates/voice.md`: up to 5 plain
   rules and one short example per area. Rules the user gives directly
   (e.g. "sound like a pirate") go under All areas. Show the draft;
   write it only once the user approves.
4. Tell the user `/writing-voice on` and `/writing-voice off` turn it on
   and off for a project.

### Update
1. Read `voice.md` and `examples/`. Show the current rules and ask what
   to add, change or drop (rules like "sound like a pirate" go under
   All areas).
2. If new samples are needed, collect and save them as in Create, steps
   1–2.
3. Show the changed `voice.md`, keeping to 5 rules and one example per
   area; write it only once the user approves.
