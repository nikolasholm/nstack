#!/bin/sh
set -eu

repo=$(cd "$(dirname "$0")" && pwd)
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

echo "nstack installed from $repo"
echo "Cursor has no global rules file. Add this under Settings > Rules > User Rules:"
echo "  $pointer"
