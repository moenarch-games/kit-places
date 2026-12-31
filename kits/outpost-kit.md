# Outpost houses

![A house of the kit](outpost-kit.jpg)

Modular houses of a frontier village: a stone plinth, lime plaster in a dark timber frame, plank doors with iron straps, small glazed windows with shutters, and roofs of wooden shingles or slate. Walls, corners, gables, roofs, chimneys and footings for sloping ground fit together, and the descriptor lists them as whole houses.

The kit has levels of detail and a flat picture of each house for the distance. Its wear is a mask of its own, so a game can age a building.

Other kits of asset-tooling take their walls, wood and textures from the same recipe, so what defines this one is there: the full guide with every module, its measures and materials is [`outpost-kit.md`](https://github.com/moritzbrantner/asset-tooling/blob/main/docs/outpost-kit.md), beside the build script, the recipe and the hand-made Blender file.

- **Build:** `ASSET_TOOLING_BLENDER=<blender> bun kits/outpost-kit.ts`. In asset-tooling, first run `git lfs pull --include="assets/authored/**"`.
- **Release:** `outpost-kit` in this repository, and a numbered copy of each build.
- **Sources:** our own, with no third-party assets.
