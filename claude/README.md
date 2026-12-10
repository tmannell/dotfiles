# claude

My [Claude Code](https://claude.com/claude-code) workflow: global rules, a
reviewer agent, templates and stack profiles. Install:
`install.sh --claude`.

## The workflow

The rules in `CLAUDE.md` keep Claude careful and in step with me.

**Two workflows**, chosen per project:

- **Step**: I say what I want; Claude clarifies, proposes, waits for my yes,
  does it and reports. Read-only commands can run without asking.
- **Task**: Claude works through a GitHub issue in phases (below).

**Always off limits:** committing to `main`, merging, force-pushing,
rewriting history, deploying, touching production.

**Project setup.** In a project without settings, Claude first detects the
stack (e.g. Drupal), offers to import the matching profile, asks which
workflow to use, and checks the profile's tools are installed. Settings go in the project's `CLAUDE.md` (all but
`Workflow` apply to task only):

```
Workflow: step | task
Write tests: tdd | skip
Merge: local | pr
Run tests: all | changed | skip
Plan walkthrough: always | ask | skip
Code walkthrough: always | ask | skip
```

**Task workflow phases**

0. **Issue**: brainstorm, then draft the issue from `templates/issue.md`.
1. **Plan**: a short plan (branch, files, a test per acceptance criterion
   or manual steps), an optional walkthrough, then approval through the
   plan prompt.
2. **Build** on a `<type>/<number>-<short-name>` branch (from the base branch
   agreed in the plan), test-first: one test at a time, seen failing, then
   the simplest code that passes. Within scope; anything else becomes a
   follow-up. Never edit a test to make it pass.
3. **Check**: lint changed files, run tests, coverage on changed code
   (`Write tests: tdd`), at most 3 fix rounds, then commit.
4. **Review and fix**: the `reviewer` agent reports must fix / should fix /
   nit; Claude evaluates each finding and fixes where necessary, at most 3
   rounds.
5. **Handoff**: a one-screen summary, an optional code walkthrough, then
   changes from my review on the same branch.
6. **Completion**: only after I confirm. With `Merge: local`, Claude posts
   the summary on the issue and I merge the branch; with `pr`, Claude opens
   a PR with the summary, links it from the issue, and I merge it.

## Files

| File | Linked to | What it is |
|---|---|---|
| `CLAUDE.md` | `~/.claude/CLAUDE.md` | Global rules: settings, step and task workflows |
| `settings.json` | `~/.claude/settings.json` | Claude Code settings: starts in plan mode, read-only command allow-list |
| `agents/reviewer.md` | `~/.claude/agents/` | Reviewer subagent for tests and code; reports findings, never edits |
| `templates/*.md` | `~/.claude/templates/` | Templates: GitHub issue, handoff summary, reviewer summary, stack profile |
| `profiles/*.md` | `~/.claude/profiles/` | Per-stack profiles (e.g. Drupal) |

Each file is linked on its own, so other files in `~/.claude/` (your own
agents, local settings) are left alone. If the install backs up an existing
`CLAUDE.md`, `settings.json` or agent, merge anything you want to keep into
the copy here, so the rules live in one place.

Claude Code writes its own changes (`/config`, "always allow") through the
link into `settings.json`, so they show up in `git diff`.

To use a profile in a project, add `@~/.claude/profiles/<stack>.md` to that
project's `CLAUDE.md`.
