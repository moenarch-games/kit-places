# Building and publishing a kit

`<name>.ts` builds a kit, with the Blender recipes in `recipes/`. `<name>.md` is its guide. A game needs none of this: it downloads the kit's release.

## Changing a kit

[asset-tooling](https://github.com/moritzbrantner/asset-tooling) is the tool: a checkout beside this repository, with `bun install` done, Blender (`mise run setup:blender` there) and KTX-Software's `ktx`.

```sh
ASSET_TOOLING_BLENDER=<blender> bun kits/siege-castle.ts
```

That builds in `target/kits/<name>`, checks what the kit may cost, and writes the files of the release to `assets/kits/<name>`. Git ignores both folders.

`ASSET_TOOLING_BLENDER=<blender> bun test kits/test/<name>.test.ts` builds a kit and checks it. CI does not run it.

## Publishing it

1. Look at the change in a game that uses the kit, and merge the recipe.
2. On an up-to-date `main`, run `../asset-tooling/scripts/publish-kit.sh <name>`. It makes the release `<name>-v<N>`, which never changes, and puts the same files into `<name>`, the newest build.
3. Games pin `<name>-v<N>`. Renovate opens a pull request there that moves the pin; the table in [`README.md`](../README.md) says who uses the kit.
