#!/usr/bin/env bash
# Makes one theme the live home page: copies public/themes/<id>/index.html to
# public/index.html and records the id in public/theme.txt.
# Usage: scripts/switch-theme.sh <id>     (no id: list the themes and show the live one)
set -euo pipefail
cd "$(dirname "$0")/.."

themes=$(ls -1 public/themes)
current=$(cat public/theme.txt 2>/dev/null || echo "none")

if [ $# -eq 0 ]; then
  echo "Live theme: $current"
  echo "Themes:"; for t in $themes; do echo "  $t"; done
  exit 0
fi

id="$1"
src="public/themes/$id/index.html"
if [ ! -f "$src" ]; then
  echo "No theme called '$id'. Themes: $(echo $themes)" >&2
  exit 1
fi

cp "$src" public/index.html
echo "$id" > public/theme.txt
echo "Live theme: $current -> $id"
