// Hook PreToolUse : empêche l'IA de créer ou modifier un fichier de test.
// Les tests sont écrits par Jérôme (acceptance-first) ; l'IA ne peut pas les affaiblir.
import { readFileSync } from "node:fs";

const input = JSON.parse(readFileSync(0, "utf8"));
const path = String(input.tool_input?.file_path ?? input.tool_input?.notebook_path ?? "").replaceAll("\\", "/");

const isTest =
  /\.(test|spec)\.[cm]?[jt]sx?$/.test(path) ||
  /(^|\/)(__tests__|e2e)\//.test(path);

if (isTest) {
  console.error(
    `Fichier de test protégé : ${path}\n` +
      "Les tests sont écrits par Jérôme. Ne modifie pas ce test : corrige le code, " +
      "ou propose le changement de test dans la conversation pour qu'il l'écrive lui-même."
  );
  process.exit(2); // 2 = action bloquée, le message est renvoyé à Claude
}
