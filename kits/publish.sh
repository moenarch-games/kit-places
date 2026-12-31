#!/usr/bin/env bash
# Puts a kit's built files, assets/kits/<name>, into its release: one per kit, named after it and replaced in place.
#
#   kits/publish.sh <name>
#
# Games that pin the archive stay on what they have until their pin moves, but cannot download it anew: move their pins
# in the same sitting ("Used by" in README.md).
set -euo pipefail
cd "$(dirname "$0")/.."
name="${1:?usage: kits/publish.sh <name>}"
files=(assets/kits/"$name"/*)
[[ -f "kits/$name.ts" && -f "assets/kits/$name/lineage.json" ]] || { echo "$name is not built: bun kits/$name.ts" >&2; exit 1; }
[[ -z "$(git status --porcelain -- kits)" && "$(git rev-parse HEAD)" == "$(git rev-parse origin/main)" ]] || { echo "publish what is merged: main, with nothing changed in kits/" >&2; exit 1; }
repository="$(git remote get-url origin | sed -E 's#^(https://github.com/|git@github.com:)##; s#\.git$##')"
if gh release view "$name" --repo "$repository" --json tagName >/dev/null 2>&1; then
  gh release upload "$name" "${files[@]}" --clobber --repo "$repository"
else
  gh release create "$name" "${files[@]}" --repo "$repository" --title "$name" --notes "The current files of \`$name\`, replaced in place. Guide: https://github.com/$repository/blob/main/kits/$name.md"
fi
