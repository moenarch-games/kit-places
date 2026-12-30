#!/usr/bin/env bash
# Copies the releases of the kits in kits.json from asset-tooling to this repository, replacing only files that differ.
# Usage: scripts/mirror.sh [kit...]   Needs gh and jq; GITHUB_REPOSITORY names the target.
set -euo pipefail
cd "$(dirname "$0")/.."

target="${GITHUB_REPOSITORY:-moenarch-games/kit-places}"
source="$(jq -r .source kits.json)"
if (($#)); then kits=("$@"); else mapfile -t kits < <(jq -r '.kits[]' kits.json); fi
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

# "<name> <digest>" of every file of a release.
files() { gh api "repos/$1/releases/tags/$2" --jq '.assets[] | "\(.name) \(.digest)"' | sort; }

for kit in "${kits[@]}"; do
  files "$source" "$kit" > "$work/theirs"
  if ! gh release view "$kit" --repo "$target" >/dev/null 2>&1; then
    gh release create "$kit" --repo "$target" --title "$kit" \
      --notes "The \`$kit\` kit, built by [asset-tooling](https://github.com/$source) and replaced in place. Guide: [kits/$kit](https://github.com/$target/blob/main/kits/$kit/README.md). Licence: [CC BY-SA 4.0, with an extra permission for games](https://github.com/$target#licence)."
  fi
  files "$target" "$kit" > "$work/ours"
  mapfile -t changed < <(comm -23 "$work/theirs" "$work/ours" | cut -d' ' -f1)
  mapfile -t gone < <(comm -13 <(cut -d' ' -f1 "$work/theirs") <(cut -d' ' -f1 "$work/ours"))
  if ((${#changed[@]} + ${#gone[@]} == 0)); then
    echo "$kit is current"
    continue
  fi

  dir="$work/$kit"
  mkdir "$dir"
  gh release download "$kit" --repo "$source" --dir "$dir"
  # A publish that is under way leaves a tar beside an older checksum: stop, and copy it on the next run.
  (cd "$dir" && for sum in *.sha256; do sha256sum --check --quiet "$sum"; done)

  # export.ref.json goes last, so a reader keyed on it never sees a new ref beside an old tar.
  last=()
  for name in "${changed[@]}"; do
    if [[ "$name" == export.ref.json ]]; then last=("$dir/$name"); continue; fi
    gh release upload "$kit" --repo "$target" --clobber "$dir/$name"
  done
  if ((${#last[@]})); then gh release upload "$kit" --repo "$target" --clobber "${last[@]}"; fi
  for name in "${gone[@]}"; do gh release delete-asset "$kit" "$name" --repo "$target" --yes; done
  echo "$kit: ${#changed[@]} files copied, ${#gone[@]} removed"
done
