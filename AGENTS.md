# kit-places

Kits that several games share. A model that only one game uses goes into that game's repository instead.

- **A new kit** is committed here with the recipe that builds it, under `kits/<name>/`: a `README.md` as its guide, the recipe and its sources. [asset-tooling](https://github.com/moritzbrantner/asset-tooling) is the tool that runs Blender and writes the bundle; follow its [kit standard](https://github.com/moritzbrantner/asset-tooling/blob/main/docs/kit-standard.md).
- **A kit from asset-tooling** (the tables in `README.md`) still has its recipe there. Fix it there, not here.
- Each kit has one release, named after the kit and replaced in place. The built bundle goes into the release, not into Git.
- Everything here is public under CC BY-SA 4.0, and that cannot be taken back. Before adding a kit, check that every source allows it, and name other people's parts and their licences in its guide. No raw Mixamo files, nothing paid.
- No GitHub Pages: asset-tooling's [gallery](https://moritzbrantner.github.io/asset-tooling/) shows the kits.
- `kits.json` names the kits whose releases are copied from asset-tooling. `scripts/mirror.sh` copies them, and `.github/workflows/mirror.yml` runs it every hour, on a push that changes it, and by hand.
