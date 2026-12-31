# claude

[Claude Code](https://claude.com/claude-code) workflow:
- Global rules
- Coding style
- Reviewer agent
- Templates
- Stack profiles
- Voice and tone skill

Install: `./install.sh --claude` from the repo root.

## The workflow

The rules in `CLAUDE.md` keep Claude careful and in step with you.

**Two workflows**, chosen per project:

- **Step**: one approved change at a time (below).
- **Task**: Claude works through a GitHub issue in phases (below).

**Read-only commands** (reading files, `git status`, `git diff`, `git log`)
run without asking, in both workflows. **GitHub writes** (creating,
editing or closing issues and PRs, comments, reviews, `gh api`) always
ask first.

**Commits** only on work branches (`feature/`, `bug/`, `maintenance/`,
`docs/`, `poc/`). **Always off limits:** merging, pushing, rewriting
history, deploying, touching production.

**Project setup.** In a project without a `Workflow:` setting, Claude:
1. Detects the stack (e.g. Drupal).
2. Offers to import the matching profile, or to draft one from
   `templates/profile.md`.
3. Asks which workflow to use and goes through its settings, then adds
   the workflow, its import and the settings to the project's
   `CLAUDE.md`.
4. Checks the profile's tools are installed.
5. Asks whether to turn on your voice and tone for this project, if
   you've created one with `/writing-voice`.

Settings go in the project's `CLAUDE.md`, one per line. Every project
needs `Workflow` and its workflow's import:

```
Workflow: step | task
@~/.claude/workflows/<step|task>.md
```

With `Workflow: task`, also set:

```
Write tests: tdd | skip
Merge: local | pr
Run tests: all | changed | skip
Plan walkthrough: always | ask | skip
Code walkthrough: always | ask | skip
```

**Step workflow** (full rules in `workflows/step.md`)

1. You describe the task.
2. Claude asks questions if needed, then proposes what it will do for
   your approval.
3. Claude does it on a new branch and reports.
4. You review; once you say it's done, Claude commits.

**Task workflow phases** (full rules in `workflows/task.md`)

0. **Issue**: if there's no issue yet, you talk through the idea, then
   Claude drafts one from the template.
1. **Plan**: Claude writes a short plan from the issue (branch, files,
   how each acceptance criterion will be checked) for your approval.
2. **Build**: Claude makes the changes on a new branch. With
   `Write tests: tdd`, it uses test-driven development: each test is
   written first and seen to fail before writing the code that makes it
   pass.
3. **Check**: Claude runs the profile's checks and the tests, fixes what
   fails, then commits.
4. **Review**: the `reviewer` agent reports problems; Claude fixes the
   ones that need fixing.
5. **Handoff**: Claude shows a summary, offers a code walkthrough, and
   makes any changes you ask for, then reruns the checks and review.
6. **Completion**: once you say it's done, Claude posts the summary on
   the issue, or opens a PR once you've pushed. You merge.

## Files

| File | Linked to | What it is |
|---|---|---|
| `CLAUDE.md` | `~/.claude/CLAUDE.md` | Global rules: branches, settings, project setup, rejection |
| `settings.json` | `~/.claude/settings.json` | Claude Code settings: starts in plan mode, read-only command allow-list, git guard hook |
| `agents/reviewer.md` | `~/.claude/agents/` | Reviewer subagent for tests and code; reports findings, never edits |
| `templates/*.md` | `~/.claude/templates/` | Templates: GitHub issue, handoff summary, reviewer summary, stack profile, voice and tone |
| `profiles/*.md` | `~/.claude/profiles/` | Per-stack profiles (e.g. Drupal) |
| `workflows/*.md` | `~/.claude/workflows/` | Step and task workflows; each project imports the one it uses |
| `rules/*.md` | `~/.claude/rules/` | Rules Claude Code loads in every project: coding style (DRY helpers, method order, docblocks) |
| `hooks/*.sh` | `~/.claude/hooks/` | Hooks: `guard-git.sh` blocks every `git push`, a branch switch and commit in one command, and commits outside `feature/`, `bug/`, `maintenance/`, `docs/` and `poc/` branches |
| `skills/*/` | `~/.claude/skills/` | Skills: `/writing-voice` (or `/wv` for short) creates or updates your voice and tone in `~/.claude/voice/` (personal, not in this repo); `/writing-voice on` / `/writing-voice off` per project |

Each file (and each skill folder) is linked on its own, so other files in
`~/.claude/` (your own agents, skills, local settings) are left alone. If
the install backs up an existing file, merge anything you want to keep
into the copy here, so the rules live in one place.

Claude Code writes its own changes (`/config`, "always allow") through the
link into `settings.json`, so they show up in `git diff`.

Project setup adds the profile import. In an existing project, add
`@~/.claude/profiles/<stack>.md` to its `CLAUDE.md` yourself.
