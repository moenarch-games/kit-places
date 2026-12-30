// The checkout of asset-tooling that builds and checks these kits: ASSET_TOOLING, or the one beside this repository.
import { existsSync } from "node:fs";
import { join, resolve } from "node:path";

export const tool = resolve(process.env.ASSET_TOOLING ?? join(import.meta.dir, "../asset-tooling"));
if (!existsSync(join(tool, "scripts/stock-walk.ts"))) {
  throw new Error("Set ASSET_TOOLING to a checkout of https://github.com/moritzbrantner/asset-tooling");
}
