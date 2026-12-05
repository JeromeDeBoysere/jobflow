// Hook Stop : avant que Claude ne termine, lance les tests.
// S'ils échouent, Claude doit continuer et corriger le code (jamais les tests).
import { readFileSync, existsSync } from "node:fs";
import { spawnSync } from "node:child_process";
import { join } from "node:path";

const input = JSON.parse(readFileSync(0, "utf8"));
if (input.stop_hook_active) process.exit(0); // évite une boucle infinie

const root = process.env.CLAUDE_PROJECT_DIR ?? process.cwd();
const pkgPath = join(root, "package.json");
if (!existsSync(pkgPath)) process.exit(0); // pas encore de code
const pkg = JSON.parse(readFileSync(pkgPath, "utf8"));
if (!pkg.scripts?.test) process.exit(0);

const run = spawnSync("pnpm", ["test"], { cwd: root, encoding: "utf8", shell: true });
if (run.status !== 0) {
  const log = `${run.stdout ?? ""}${run.stderr ?? ""}`.slice(-3000);
  console.error(`Les tests échouent. Corrige le code, sans modifier les tests.\n\n${log}`);
  process.exit(2); // 2 = Claude ne peut pas s'arrêter tant que ce n'est pas vert
}
