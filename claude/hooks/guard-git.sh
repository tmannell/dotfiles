#!/usr/bin/env bash
# Claude Code PreToolUse hook for Bash. Blocks:
# - any git push (the user pushes)
# - git commit unless the branch is a work branch: feature/, bug/,
#   maintenance/, docs/ or poc/ (so never on main, master, a release
#   branch or any other base branch)
# Exit 2 blocks the command; the message on stderr is shown to Claude.

input=$(cat)
cmd=$(jq -r '.tool_input.command // empty' <<<"$input")
cwd=$(jq -r '.cwd // empty' <<<"$input")
[ -n "$cmd" ] || exit 0

block() {
  echo "Blocked by guard-git: $1" >&2
  exit 2
}

git_re='(^|[[:space:]])git(([[:space:]]+-C[[:space:]]+([^[:space:]]+))|([[:space:]]+-c[[:space:]]+[^[:space:]]+))*[[:space:]]+(commit|push)([[:space:]]|$)'

# Check each command in a chain (&&, ||, ;, |, newlines) on its own.
while IFS= read -r part; do
  [[ $part =~ $git_re ]] || continue
  sub=${BASH_REMATCH[6]}
  dir=${BASH_REMATCH[4]:-$cwd}

  [ "$sub" = push ] && block "git push. The user pushes; ask them to."

  branch=$(git -C "${dir:-.}" symbolic-ref --short -q HEAD 2>/dev/null)
  case $branch in
    feature/*|bug/*|maintenance/*|docs/*|poc/*) ;;
    *) block "git commit on '${branch:-detached HEAD}'. Commit only on a feature/, bug/, maintenance/, docs/ or poc/ branch." ;;
  esac
done < <(sed -E 's/&&|\|\||;|\|/\n/g' <<<"$cmd")

exit 0
