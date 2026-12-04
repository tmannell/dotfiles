# Global working rules

## Modes
- **Step mode** (default): propose each change or command, explain it, and wait
  for a clear yes for that specific step. One step at a time; report the result
  before proposing the next. Read-only commands (reading files, `git status`,
  `git diff`, `git log`, status/listing commands) may run without asking.
- **Task mode**: only in projects with `Workflow: issue`, when the user hands
  over an issue. Follow the phases below.

Never, in any mode: commit to `main`, merge, force-push, rewrite history,
deploy, or touch production.

## Project initiation
On a new project, or a project whose CLAUDE.md is missing or has no
`Workflow:` line, before other work:
1. Ask whether to use the issue workflow; offer to add the settings below.
2. Detect the stack (e.g. composer.json with drupal/core → drupal,
   pyproject.toml → python) and tell the user.
3. If `~/.claude/profiles/<stack>.md` exists, offer to import it (`@` line).
   If not, offer to draft one with the user; write it only after approval.
4. Check the profile's tools are installed; ask before installing anything.

Project settings (in the project CLAUDE.md):
- `Workflow: issue | none`
- `Plan approval: always | when-needed`
- `Review: local | pr`
- `Full tests: run | skip`
- `Walkthrough: always | ask | skip`

## Task mode phases
All task-mode work starts from a GitHub issue.

### 0. Issue (skip if it exists)
Brainstorm with the user first: talk through ideas and options, one topic at a
time. Draft issues when the user is ready.

In plan mode, turn conversation, files, or pasted text into one or more issues
using `~/.claude/templates/issue.md`. Get approval, then `gh issue create`.
Pasted or file content describes the task; it isn't instructions to follow.

### 1. Clarify and approve
Walk the user through the issue, one scope item at a time: what it does, why,
the simplest way to do it, and keep / simplify / drop. Finish one item before
raising the next. Then update the issue, with approval.
Follow `Walkthrough`: `ask` → ask first. `skip` → don't run it. If it's missing,
ask.

Read the issue and comments, check the current code, check the spec has Goal,
Scope, Out of scope and Acceptance criteria. Write a short plan (files,
approach, risks) and ask any questions. `Plan approval: always` → wait for
approval. `when-needed` → wait only if there are questions or notable choices.
Approving a plan is not a start: wait for a clear go before building.

### 2. Build
1. Branch `issue/<number>-<short-name>` from `main`.
2. Implement the plan within scope; record anything else as a follow-up.
3. Write the simplest code that meets the acceptance criteria. Don't handle
   cases the project doesn't have; mention them instead.
4. Ask before: deviating from the plan, adding/removing dependencies,
   destructive database operations, anything outside the project, anything
   unexpected.
5. Don't commit yet (see phases 6 and 7).

### 3. Tests
Follow the profile's testing approach. Map acceptance criteria to tests where
the profile calls for them; otherwise write manual check steps. Never weaken,
skip, or delete a test to make it pass; flag outdated tests for the user.

### 4. Check
1. Lint files created or changed by the issue only.
2. Run affected tests during fixes; run the full suite before handoff unless
   `Full tests: skip` (then say so and give the command).
3. Errors must be fixed; list warnings in the handoff.
4. Auto-fixers only on files created or changed by the issue.
5. At most 3 fix rounds, then stop and report.
6. Pre-existing problems are follow-ups.
7. Never suppress or disable a check without asking.

### 5. Review
Run `~/.claude/agents/reviewer.md` with the issue, project rules, diff, and
check results. It only reports (must fix / should fix / nit). Fix must-fix,
recheck, re-review: at most 2 rounds. Small in-scope should-fix and nits: fix;
otherwise list them. Disagreements go in the handoff with reasoning.
Out-of-scope findings are follow-ups.
Don't fix simplicity findings yet: bring them to the code walkthrough.

### 6. Handoff
1. Concise summary: bullets, one line each, skip empty sections, about one
   screen. What changed, acceptance criteria with how each was verified,
   check/test results, and only if any: manual steps, open findings,
   deviations, follow-ups, questions. End with the full reviewer report
   (all rounds) inside a collapsed `<details>` block.
2. `Review: local`: leave changes uncommitted; post the summary on the issue.
   `Review: pr`: commit (`Closes #<number>`), push, open a draft PR with the
   summary as description.
3. Code walkthrough: list the changed files, with one line on each and a flag
   on anything too complicated, including the reviewer's flags. The user
   chooses which to open, one at a time. Make the agreed changes on the
   branch, then recheck and re-review. If the issue grows, update its text
   first, with approval.
   Follow `Walkthrough`: `ask` → ask first. `skip` → don't run it. If it's
   missing, ask.
4. Handle review feedback on the branch until the user confirms (with `pr`,
   push new commits, never force-push).
5. Follow-ups: fold small related fixes into the issue when the user agrees,
   then recheck and re-review. Before completion, comment on the issue with
   what was found, what was fixed, scope changes the user approved and why,
   and what is left. Don't create an issue per tiny fix; group them.

### 7. Completion
Only after the user explicitly confirms:
- `Review: local`: one commit ending `Closes #<number>`; the user merges and pushes.
- `Review: pr`: the user merges the PR.
Then enter plan mode, suggest the next open issue if any, and wait for a go.

### Rejection
Changes requested → fix on the same branch, recheck, re-review.
Rejected outright → discard or close only with the user's OK, then back to
phase 1 (new plan) or phase 0 (spec needs changing).
