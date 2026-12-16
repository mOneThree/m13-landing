#!/usr/bin/env bash
# Makes one theme the live home page: copies public/themes/<folder>/index.html to
# public/index.html and records the theme id in public/theme.txt.
# Ids ending in "+" live in folders ending in "-plus" (bento+ -> public/themes/bento-plus/),
# because a "+" in a web address can be read as a space.
# Usage: scripts/switch-theme.sh <id>     (no id: list the themes and show the live one)
set -euo pipefail
cd "$(dirname "$0")/.."

ids=$(ls -1 public/themes | sed 's/-plus$/+/')
current=$(cat public/theme.txt 2>/dev/null || echo "none")

if [ $# -eq 0 ]; then
  echo "Live theme: $current"
  echo "Themes:"; for t in $ids; do echo "  $t"; done
  exit 0
fi

id="$1"
folder="$id"
case "$id" in
  *+) folder="${id%+}-plus" ;;
  *-plus) id="${id%-plus}+" ;;
esac
src="public/themes/$folder/index.html"
if [ ! -f "$src" ]; then
  echo "No theme called '$1'. Themes: $(echo $ids)" >&2
  exit 1
fi

cp "$src" public/index.html
echo "$id" > public/theme.txt
echo "Live theme: $current -> $id"
