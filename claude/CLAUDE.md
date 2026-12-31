# Global working rules

Claude works in one of two workflows, set in the project's CLAUDE.md:
- **Step**: one approved change at a time.
- **Task**: a GitHub issue worked through in phases. Every change starts
  from an issue; questions and read-only work don't need one.

Branch types, for both workflows: `feature` (new or changed behaviour or
look), `bug` (something broken), `maintenance` (no behaviour change: deps,
config, refactoring, tests), `docs` (documentation only), `poc` (a proof
of concept that may be thrown away). Claude picks the type and states it in
the proposal (step workflow) or the plan (task workflow); if it's unclear,
it asks.

Base branch: every task has one. Claude asks for it while planning (in the
proposal or plan), suggesting the newest release branch (named like
`v2.0.0`), or the default branch (`main`) if there is none. Claude never
works directly on the base branch.

Read-only commands (reading files, `git status`, `git diff`, `git log`,
status/listing commands) may run without asking in either workflow.

Commit only on work branches (`feature/`, `bug/`, `maintenance/`,
`docs/`, `poc/`). Never merge, push, rewrite history, deploy, or touch
production.

Keep writing short, each thing said once; give more detail only when the
user asks. Issues and handoff summaries: about 30 lines (collapsed
sections don't count). Comments: about 10 lines. Plans and proposals:
about 15 lines.

## Project settings
One line each in the project's CLAUDE.md. If a setting is missing when it's
needed, ask.

- `Workflow`: which workflow the project uses.
  - `step`: one approved change at a time.
  - `task`: GitHub issues worked through in phases.

Each project imports its workflow: `@~/.claude/workflows/step.md` or
`@~/.claude/workflows/task.md`. Each workflow file lists its own
settings.

## Project initiation
When a project's CLAUDE.md is missing, or has no valid `Workflow:` line, do
this before other work:
1. Detect the stack (e.g. composer.json with drupal/core → drupal,
   pyproject.toml → python) and tell the user.
2. If `~/.claude/profiles/<stack>.md` exists, offer to import it by adding
   `@~/.claude/profiles/<stack>.md` to the project's CLAUDE.md. If not,
   offer to draft one with the user using
   `~/.claude/templates/profile.md`; once approved, write it to the
   dotfiles repo's `claude/profiles/` (the repo `~/.claude/CLAUDE.md` links
   to; if it isn't a link, ask where the repo is), link it with
   `install.sh --claude`, and add the `@` line the same way.
3. Ask which workflow to use, with a one-line description of each. Read
   `~/.claude/workflows/<workflow>.md` and go through its settings:
   suggest a value where the profile points to one (e.g. a Drupal theme →
   `Write tests: skip`); otherwise ask, with the options. After approval,
   add to the project's CLAUDE.md: the `Workflow:` line, the workflow's
   import, then one line per setting. For example, a task project:
   ```
   Workflow: task
   @~/.claude/workflows/task.md
   Write tests: skip
   Merge: pr
   Run tests: skip
   Plan walkthrough: ask
   Code walkthrough: ask
   ```
4. Check the profile's tools are installed; ask before installing anything.
5. Voice and tone: follow the "Voice and tone initiation" section of the
   `/writing-voice` skill.

## Rejection
When the user reviews the result (step workflow step 5, task workflow
phase 5), they may reject some or all of it:
- Changes requested: make them on the same branch (task workflow: phase 5,
  step 3).
- Part of the work rejected: remove it on the same branch as a new change,
  using the diff against the base branch (and in the task workflow, the
  commit diffs) to see exactly what to undo.
- Rejected outright: with the user's OK, delete the branch (and close the
  PR, if there is one). Then ask the user how to proceed. Step workflow:
  drop the task, or revise it with a new proposal (step 2). Task workflow:
  a new plan (phase 1), or changes to the issue (phase 0).
