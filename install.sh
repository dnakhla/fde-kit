#!/bin/sh
# Installs the fde-kit skills for Codex and Claude Code.
# It adds to what is there. The only things it replaces are skill folders it installed before
# and, with --rules, its own marked block in your rules file.
# Usage: sh install.sh [--rules]
set -eu
src=$(cd "$(dirname "$0")" && pwd)
rules=no
for a in "$@"; do
  case $a in
    --rules) rules=yes ;;
    *) echo "install.sh: unknown option '$a'. Usage: sh install.sh [--rules]" >&2; exit 2 ;;
  esac
done

# Codex reads personal skills from ~/.agents/skills (developers.openai.com/codex/skills, read 2026-12-07).
skills="$HOME/.agents/skills"
mkdir -p "$skills"
# Check every name before copying anything, so a clash leaves the machine untouched.
for d in "$src"/skills/*/; do
  n=$(basename "$d")
  if [ -e "$skills/$n" ] && [ ! -e "$skills/$n/.fde-kit" ]; then
    echo "install.sh: $skills/$n is already there and fde-kit did not install it." >&2
    echo "Rename or remove that folder, then run this again. Nothing was changed." >&2
    exit 1
  fi
done
count=0
for d in "$src"/skills/*/; do
  n=$(basename "$d")
  rm -rf "${skills:?}/${n:?}"
  cp -R "$d" "$skills/$n"
  : > "$skills/$n/.fde-kit"   # marks the folder as ours, so a later run may replace it
  count=$((count + 1))
  # Claude Code reads personal skills from ~/.claude/skills. Link ours in; leave a folder of its own alone.
  if [ -d "$HOME/.claude" ]; then
    mkdir -p "$HOME/.claude/skills"
    l="$HOME/.claude/skills/$n"
    if [ "$l" -ef "$skills/$n" ]; then :
    elif [ -L "$l" ] || [ ! -e "$l" ]; then rm -f "$l"; ln -s "$skills/$n" "$l"
    else echo "left $l alone: Claude Code already has its own skill by that name"
    fi
  fi
done
echo "installed $count skills in $skills"
[ -d "$HOME/.claude" ] && echo "linked them into $HOME/.claude/skills"

if [ $rules = yes ]; then
  # One shared rules file in ~/.agents wins when the machine has it; otherwise Codex's own.
  if [ -e "$HOME/.agents/AGENTS.md" ]; then target="$HOME/.agents/AGENTS.md"
  else target="${CODEX_HOME:-$HOME/.codex}/AGENTS.md"; mkdir -p "$(dirname "$target")"
  fi
  new=$(mktemp)
  if [ -e "$target" ]; then
    awk '/^<!-- fde-kit:start/{skip=1} !skip{print} /^<!-- fde-kit:end -->$/{skip=0}' "$target" > "$new"
  fi
  cat "$src/rules/fde-rules.md" >> "$new"
  if [ -e "$target" ] && cmp -s "$new" "$target"; then
    echo "$target already has the rules block"
  else
    if [ -e "$target" ]; then
      bak="$target.bak-$(date +%Y%m%d-%H%M%S)"
      cp -p "$target" "$bak"; echo "kept the file as it was: $bak"
    fi
    cat "$new" > "$target"   # cat keeps a symlink or a watched file in place
    echo "added the rules block to $target"
  fi
  rm -f "$new"
  echo "Claude Code: to load the same rules, add this line to $HOME/.claude/CLAUDE.md: @$target"
fi
