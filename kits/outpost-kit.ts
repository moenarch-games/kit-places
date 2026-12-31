// Build and release the timber-framed houses (kits/outpost-kit.md):
//   ASSET_TOOLING_BLENDER=<blender> bun kits/outpost-kit.ts [--textures full|half]
// Other kits of asset-tooling take their walls, wood and textures from the same recipe, so what defines this one is there:
// scripts/build-outpost-kit.ts, adapters/blender/outpost.py and assets/authored/outpost-kit.blend.
import path from "node:path";
import { writeFile } from "node:fs/promises";
import { runGameKit } from "asset-tooling/game-kit.ts";
import { buildOutpostKit, OUTPOST_RELEASE, OUTPOST_TAR_NAME } from "asset-tooling/scripts/build-outpost-kit.ts";

/** What the kit may cost. */
export const BUDGET = { materials: 18, textureMemoryMB: 10, downloadMB: 4 };

if (import.meta.main) await runGameKit({
  repository: path.join(import.meta.dirname, ".."), name: OUTPOST_RELEASE, budget: BUDGET,
  files: [OUTPOST_TAR_NAME, `${OUTPOST_TAR_NAME}.sha256`, "export.ref.json", "descriptor.json"],
  build: async (options) => {
    const built = await buildOutpostKit(options);
    await writeFile(path.join(path.dirname(built.bundleDir), "descriptor.json"), `${JSON.stringify(built.descriptor, null, 2)}\n`);
    return built;
  },
});
