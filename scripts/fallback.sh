#!/usr/bin/env bash
# The fallback for Claude without the plugin (PRD 036 §8.6, §8.9 item 5): the skill file to upload
# and the project block to paste. Both are built from the plugin's one skill, so the three never
# disagree, and the skill's first line names the plugin's version.
#
#   scripts/fallback.sh build   writes fallback/zodiacos-skill.zip and fallback/project-block.md
#   scripts/fallback.sh check   fails if either is out of date, or the version line is wrong (CI)
set -euo pipefail
cd "$(dirname "$0")/.."

SKILL=plugins/zodiacos/skills/zodiacos/SKILL.md
MANIFEST=plugins/zodiacos/.claude-plugin/plugin.json
ZIP=fallback/zodiacos-skill.zip
BLOCK=fallback/project-block.md
STAMP=202601010000 # a fixed file time, so the same skill always zips to the same bytes

version=$(node -p "require('./$MANIFEST').version")
first=$(awk 'BEGIN{n=0} /^---$/{n++; next} n>=2 && NF {print; exit}' "$SKILL")
if [ "$first" != "zodiacOS plugin $version." ]; then
  echo "The skill's first line is \"$first\"; it must be \"zodiacOS plugin $version.\"" >&2
  exit 1
fi

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

# The project block: the skill's body, without its front matter, under one heading.
{
  echo "# zodiacOS project block"
  echo
  echo "Paste everything below the line into a Claude project's instructions."
  echo
  echo "---"
  echo
  awk 'BEGIN{n=0} /^---$/ && n<2 {n++; next} n>=2' "$SKILL" | sed '1{/^$/d}'
} >"$work/project-block.md"

# The skill file: one folder, zodiacos/, holding SKILL.md, zipped with fixed times and no extra fields.
mkdir -p "$work/zip/zodiacos"
cp "$SKILL" "$work/zip/zodiacos/SKILL.md"
chmod 755 "$work/zip/zodiacos"; chmod 644 "$work/zip/zodiacos/SKILL.md"
TZ=UTC touch -t "$STAMP" "$work/zip/zodiacos" "$work/zip/zodiacos/SKILL.md"
(cd "$work/zip" && TZ=UTC zip -X -q -r "$work/zodiacos-skill.zip" zodiacos)

case "${1:-check}" in
  build)
    mkdir -p fallback
    cp "$work/project-block.md" "$BLOCK"
    cp "$work/zodiacos-skill.zip" "$ZIP"
    echo "Built $BLOCK and $ZIP from $SKILL."
    ;;
  check)
    cmp -s "$work/project-block.md" "$BLOCK" || { echo "$BLOCK is out of date: run scripts/fallback.sh build" >&2; exit 1; }
    cmp -s "$work/zodiacos-skill.zip" "$ZIP" || { echo "$ZIP is out of date: run scripts/fallback.sh build" >&2; exit 1; }
    echo "The fallback matches the skill (plugin $version)."
    ;;
  *)
    echo "usage: scripts/fallback.sh build|check" >&2
    exit 2
    ;;
esac
