#!/bin/sh
set -eu

# -P: when run as ~/.nstack/install.sh, the real path, or ~/.nstack would be linked to itself.
repo=$(cd "$(dirname "$0")" && pwd -P)
home=$HOME/.nstack
pointer="Read and follow ~/.nstack/skills/nstack/SKILL.md before starting any task."

link() {
  if [ -e "$2" ] && [ ! -L "$2" ]; then
    echo "skipped $2: exists and is not a symlink" >&2
    return
  fi
  ln -sfn "$1" "$2"
}

always_on() {
  mkdir -p "$(dirname "$1")"
  grep -qxF "$2" "$1" 2>/dev/null || printf '%s\n' "$2" >> "$1"
}

link "$repo" "$home"

# ~/.agents/skills is read by Cursor and Codex, ~/.claude/skills by Claude Code.
for dir in "$HOME/.agents/skills" "$HOME/.claude/skills"; do
  mkdir -p "$dir"
  for skill in "$repo"/skills/*/; do
    name=$(basename "$skill")
    link "$home/skills/$name" "$dir/$name"
  done
done

always_on "$HOME/.claude/CLAUDE.md" "@~/.nstack/skills/nstack/SKILL.md"
always_on "$HOME/.codex/AGENTS.md" "$pointer"

# Cursor does not inline a file that a rule points to, so the rule holds the text itself.
rule=$HOME/.cursor/rules/nstack.mdc
mkdir -p "$(dirname "$rule")"
{
  printf -- '---\ndescription: nstack default working mode\nalwaysApply: true\n---\n'
  awk 'f >= 2; /^---$/ { f++ }' "$repo/skills/nstack/SKILL.md"
} > "$rule"

echo "nstack installed from $repo"
