# kit-places

Kits that several games share. A model that only one game uses goes into that game's repository instead.

- **A new kit** is `kits/<name>.ts` with its recipes in `kits/recipes/`, a guide `kits/<name>.md` and a test: `kits/README.md` says how one is built and published. [asset-tooling](https://github.com/moritzbrantner/asset-tooling) is the tool that runs Blender and writes the bundle; follow its [kit standard](https://github.com/moritzbrantner/asset-tooling/blob/main/docs/kit-standard.md).
- **A kit under "Moving here"** in `README.md` still has its recipe in asset-tooling. Fix it there until it has moved.
- Each kit has one release named after it, the newest build, and `<name>-v<N>` for each build that stays. asset-tooling's `scripts/publish-kit.sh` makes both. The built bundle is not in Git.
- Everything here is public under CC BY-SA 4.0, and that cannot be taken back. Before adding a kit, check that every source allows it, and name other people's parts and their licences in its guide. No raw Mixamo files, nothing paid.
- No GitHub Pages. A guide may show one picture of the kit, `kits/<name>.jpg`; other pictures are not committed.
