#!/usr/bin/env bash
# Symlink these dotfiles into $HOME.
# Existing files are backed up to <name>.bak.<timestamp>, then replaced by a
# symlink. Links that already point here are left alone, so re-running is safe.
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: install.sh [--bash] [--screen] [--vim] [--claude]

With no flags, installs everything.
  --bash    ~/.bashrc, and make sure ~/.profile sources it
  --screen  ~/.screenrc
  --vim     ~/.vim
  --claude  Claude Code workflow into ~/.claude
EOF
}

src="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
stamp="$(date +%Y%m%d-%H%M%S)"

link() {
  local from="$1" to="$2"
  if [ -L "$to" ] && [ "$(readlink -f "$to")" = "$(readlink -f "$from")" ]; then
    echo "ok      $to"
    return
  fi
  mkdir -p "$(dirname "$to")"
  if [ -e "$to" ] || [ -L "$to" ]; then
    mv "$to" "$to.bak.$stamp"
    echo "backup  $to -> $to.bak.$stamp"
  fi
  ln -s "$from" "$to"
  echo "linked  $to"
}

install_bash() {
  link "$src/bash/bashrc" "$HOME/.bashrc"
  local line='if [ -f "$HOME/.bashrc" ]; then . "$HOME/.bashrc"; fi'
  if grep -qF '. "$HOME/.bashrc"' "$HOME/.profile" 2>/dev/null; then
    echo "ok      $HOME/.profile"
  else
    echo "$line" >> "$HOME/.profile"
    echo "added   $HOME/.profile sources ~/.bashrc"
  fi
}

install_screen() { link "$src/screen/screenrc" "$HOME/.screenrc"; }

install_vim() { link "$src/vim" "$HOME/.vim"; }

install_claude() {
  local dest="${CLAUDE_CONFIG_DIR:-$HOME/.claude}" f
  link "$src/claude/CLAUDE.md" "$dest/CLAUDE.md"
  link "$src/claude/settings.json" "$dest/settings.json"
  for f in "$src"/claude/{agents,templates,profiles,rules,workflows}/*.md; do
    [ -e "$f" ] || continue
    link "$f" "$dest/$(basename "$(dirname "$f")")/$(basename "$f")"
  done
  for f in "$src"/claude/skills/*/; do
    [ -e "$f" ] || continue
    f="${f%/}"
    link "$f" "$dest/skills/$(basename "$f")"
  done
  for f in "$src"/claude/hooks/*.sh; do
    [ -e "$f" ] || continue
    link "$f" "$dest/hooks/$(basename "$f")"
  done
}

parts=()
for arg in "$@"; do
  case "$arg" in
    --bash|--screen|--vim|--claude) parts+=("${arg#--}") ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $arg" >&2; usage >&2; exit 1 ;;
  esac
done
[ ${#parts[@]} -eq 0 ] && parts=(bash screen vim claude)

for part in "${parts[@]}"; do
  "install_$part"
done
