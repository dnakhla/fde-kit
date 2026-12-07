#!/bin/sh
# Self-check for install.sh. Runs it against throwaway home folders and never touches the real one.
set -eu
src=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
fail() { echo "FAIL: $1" >&2; exit 1; }
n=$(ls -d "$src"/skills/*/ | wc -l | tr -d ' ')

# 1. Empty home: skills land in ~/.agents/skills, and nothing else is created.
h="$tmp/empty"; mkdir -p "$h"
HOME="$h" sh "$src/install.sh" >/dev/null
[ "$(ls -d "$h"/.agents/skills/*/ | wc -l | tr -d ' ')" = "$n" ] || fail "empty home: expected $n skills"
[ ! -e "$h/.claude" ] || fail "empty home: created ~/.claude"
[ ! -e "$h/.codex" ] || fail "empty home: created ~/.codex without --rules"

# 2. Home with Claude Code and a skill of its own under one of our names: linked, the user's folder kept.
h="$tmp/claude"; mkdir -p "$h/.claude/skills/estimate"; echo mine > "$h/.claude/skills/estimate/SKILL.md"
HOME="$h" sh "$src/install.sh" >/dev/null
[ -L "$h/.claude/skills/discovery" ] || fail "claude home: discovery not linked"
[ "$(cat "$h/.claude/skills/estimate/SKILL.md")" = mine ] || fail "claude home: overwrote the user's own skill"
HOME="$h" sh "$src/install.sh" >/dev/null || fail "claude home: second run failed"

# 3. A skill in ~/.agents/skills that is not ours: stop, change nothing.
h="$tmp/clash"; mkdir -p "$h/.agents/skills/readout"; echo mine > "$h/.agents/skills/readout/SKILL.md"
if HOME="$h" sh "$src/install.sh" >/dev/null 2>&1; then fail "clash: installer did not stop"; fi
[ "$(ls "$h/.agents/skills")" = readout ] || fail "clash: copied skills before stopping"
[ "$(cat "$h/.agents/skills/readout/SKILL.md")" = mine ] || fail "clash: overwrote the user's skill"

# 4. --rules: the block is added below existing rules once, a rerun changes nothing, and a symlink survives.
h="$tmp/rules"; mkdir -p "$h/.agents" "$h/.codex"; echo "# my rules" > "$h/.agents/AGENTS.md"
ln -s "$h/.agents/AGENTS.md" "$h/.codex/AGENTS.md"
HOME="$h" sh "$src/install.sh" --rules >/dev/null
HOME="$h" sh "$src/install.sh" --rules >/dev/null
[ "$(head -1 "$h/.agents/AGENTS.md")" = "# my rules" ] || fail "rules: lost the user's own rules"
[ "$(grep -c '^<!-- fde-kit:start' "$h/.agents/AGENTS.md")" = 1 ] || fail "rules: block is not there exactly once"
[ -L "$h/.codex/AGENTS.md" ] || fail "rules: replaced the symlink"
[ "$(ls "$h"/.agents/AGENTS.md.bak-* | wc -l | tr -d ' ')" = 1 ] || fail "rules: expected one backup"

# 5. --rules with no rules file yet: Codex's file is created.
h="$tmp/fresh"; mkdir -p "$h"
HOME="$h" sh "$src/install.sh" --rules >/dev/null
grep -q '^<!-- fde-kit:end -->$' "$h/.codex/AGENTS.md" || fail "fresh: rules file not written"

# 6. Every skill has a name that matches its folder and a one-line description.
for d in "$src"/skills/*/; do
  s="$d/SKILL.md"; b=$(basename "$d")
  [ "$(sed -n 1p "$s")" = "---" ] || fail "$b: no frontmatter"
  [ "$(sed -n 2p "$s")" = "name: $b" ] || fail "$b: name does not match folder"
  sed -n 3p "$s" | grep -q '^description: [^:]*$' || fail "$b: description missing or has a colon in it"
  [ "$(sed -n 4p "$s")" = "---" ] || fail "$b: frontmatter is not three lines"
done
# 7. The ChatGPT block fits the free plans' 1,500-character limit.
[ "$(wc -m < "$src/custom-instructions.txt")" -lt 1500 ] || fail "custom-instructions.txt is 1,500 characters or more"
echo "ok: $n skills, 7 checks"
