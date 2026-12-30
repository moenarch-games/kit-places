# kit-places

- Finished kits only. Sources and build code stay in [asset-tooling](https://github.com/moritzbrantner/asset-tooling); fix a kit there, never here.
- Each kit has one release, named after the kit and replaced in place.
- The table in `README.md` lists every kit of this group and whether it has moved here.
- No GitHub Pages: asset-tooling's [gallery](https://moritzbrantner.github.io/asset-tooling/) shows the kits.
- `kits.json` names the kits that have moved. `scripts/mirror.sh` copies their releases from asset-tooling and
  `.github/workflows/mirror.yml` runs it every hour, on a push that changes it, and by hand.
