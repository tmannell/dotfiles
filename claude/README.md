# claude

My [Claude Code](https://claude.com/claude-code) workflow: global rules, a
reviewer agent, an issue template and stack profiles. Install:
`install.sh --claude`.

## The workflow

The rules in `CLAUDE.md` keep Claude careful and in step with me.

**Two modes**

- **Step mode** (default): Claude proposes one change or command at a time,
  explains it, and waits for a yes. Read-only commands can run without asking.
- **Task mode**: for projects that opt in with `Workflow: issue`. Claude works
  through a GitHub issue in phases (below).

**Always off limits:** committing to `main`, merging, force-pushing,
rewriting history, deploying, touching production.

**Project setup.** In a project without settings, Claude first asks which
workflow to use, detects the stack (e.g. Drupal), and offers to import the
matching profile. Settings go in the project's `CLAUDE.md`:

```
Workflow: issue | none
Plan approval: always | when-needed
Review: local | pr
Full tests: run | skip
Walkthrough: always | ask | skip
```

**Task mode phases**

0. **Issue**: brainstorm, then draft the issue from `templates/issue.md`.
1. **Clarify and approve**: walk the scope item by item, write a short plan,
   wait for approval and a clear go.
2. **Build** on an `issue/<number>-<name>` branch, within scope; anything else
   becomes a follow-up.
3. **Tests**: follow the profile's approach; never weaken a test to pass.
4. **Check**: lint changed files, run tests, at most 3 fix rounds.
5. **Review**: the `reviewer` agent reports must fix / should fix / nit;
   at most 2 rounds.
6. **Handoff**: a one-screen summary, then a code walkthrough of the changed
   files, then review feedback.
7. **Completion**: only after I confirm. With `Review: local` Claude makes one
   commit (`Closes #<number>`) and I merge and push; with `pr` I merge the PR.

## Files

| File | Linked to | What it is |
|---|---|---|
| `CLAUDE.md` | `~/.claude/CLAUDE.md` | Global rules: step mode, task mode, the issue workflow phases |
| `agents/reviewer.md` | `~/.claude/agents/` | Reviewer subagent; reports findings, never edits |
| `templates/issue.md` | `~/.claude/templates/` | GitHub issue template |
| `profiles/*.md` | `~/.claude/profiles/` | Per-stack profiles (e.g. Drupal) |

Each file is linked on its own, so other files in `~/.claude/` (your own
agents, settings) are left alone. If the install backs up an existing
`CLAUDE.md` or agent, merge anything you want to keep into the copy here, so
the rules live in one place.

To use a profile in a project, add `@~/.claude/profiles/<stack>.md` to that
project's `CLAUDE.md`.
