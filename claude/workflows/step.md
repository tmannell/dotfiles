# Step workflow

## Step settings
None yet.

## Steps
Sessions start in plan mode (`settings.json`).
1. The user describes the task.
2. In plan mode, Claude clarifies: asks questions if needed, then proposes
   what it will do and why, for the user's approval. In a git repo, each
   task gets its own branch: the proposal names it (`<type>/<short-name>`)
   and its base branch.
3. The user approves and picks how to run it (usually auto mode).
   Approval covers only what was proposed; anything more needs its own
   approval.
4. In a git repo, Claude creates the branch from the proposal. If there are
   uncommitted changes, it stops and asks first. Then it does the task and
   reports the result.
5. The user reviews the result; any changes they ask for go on the same
   branch. When the work looks finished, Claude asks "Are we done with
   this? Commit and move on?" On an explicit yes, it commits to the branch
   with only the files the task changed. Merging is up to the user. Claude
   then returns to plan mode, or asks the user to (Shift+Tab or `/plan`) if
   it can't, and raises the next item, which gets a new branch.
