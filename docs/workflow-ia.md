# Workflow IA — qui fait quoi

<span style="color:#388bfd">🎯 L'IA accélère le travail ; elle ne remplace pas la compréhension. Les tests et le contrat OpenAPI sont les juges, pas l'IA.</span>

## Le cycle d'une fonctionnalité (acceptance-first)

| Étape | Qui |
|---|---|
| 1. Issue GitHub : user story + critères d'acceptation | ✋ Moi |
| 2. Branche Git `feat/...` (ou `git worktree` si travail en parallèle) | ✋ Moi |
| 3. Plan de la fonctionnalité | 🤖 Claude Code (mode plan), validé par moi |
| 4. Tests d'acceptance (rouges) à partir des critères | ✋ Moi |
| 5. Code des parties ✋ du plan d'apprentissage | ✋ Moi |
| 6. Code répétitif (composants, configuration) | 🤖 Claude Code, relu par moi |
| 7. Cas limites supplémentaires | 🤖 proposés par `relecteur-tests`, écrits par moi |
| 8. Pull request : CI verte + revue IA automatique | 🤖 GitHub Actions + Claude |
| 9. Corrections et fusion (merge) | ✋ Moi |
| 10. Décision importante → une ligne dans `docs/journal-decisions.md` | ✋ Moi |

## Apprendre une notion ✋

| Étape | Quoi |
|---|---|
| 1. Comprendre | L'IA explique avec un exemple, avant toute question |
| 2. Essayer seul | Un premier essai, sans corrigé |
| 3. Se débloquer | Indices de plus en plus précis ; le code seulement sur demande explicite |
| 4. Refaire | Un autre jour, de mémoire |
| ✅ Acquis | Deux réussites à deux jours différents |

<span style="color:#f85149">❌ Lire un corrigé puis le recopier aussitôt ne compte pas.</span>

## Garde-fous (`.claude/settings.json`)

| Garde-fou | Effet |
|---|---|
| Hook `protect-tests` | L'IA ne peut ni créer ni modifier un fichier de test (`*.test.*`, `*.spec.*`, `__tests__/`, `e2e/`). Elle ne peut donc pas affaiblir un test pour le faire passer. |
| Hook `run-tests` | À la fin d'une tâche, `pnpm test` est lancé ; si un test échoue, Claude doit corriger le **code**, pas le test. |
| Permissions | Lecture de `.env` interdite. |
| CI | Lint + tests + Playwright à chaque PR ; on ne fusionne jamais une PR rouge. |

<span style="color:#e3893b">⚠️ Pour modifier un test moi-même avec l'aide de l'IA, je copie sa proposition à la main : c'est voulu.</span>

## Sessions en parallèle (worktrees)

| Étape | Commande |
|---|---|
| Créer un espace par tâche | `git worktree add ../jobflow-openapi -b feat/openapi` |
| Une session Claude Code par dossier | `cd ../jobflow-openapi && claude` |
| Tâches bien découpées | Deux zones de code différentes (ex. OpenAPI et seed), jamais le même fichier |
| Vérifier chaque résultat | Tests + contrat OpenAPI + revue ciblée de la PR |
| Nettoyer | `git worktree remove ../jobflow-openapi` |

## CI rouge

Quand la CI échoue, je demande à Claude d'**enquêter** (« lis le log de la CI, explique la cause, propose une correction sans toucher aux tests »), puis je décide.

## Bonnes pratiques 2026-2027

- **CLAUDE.md** à jour : règles du projet, stack, commandes.
- **Mode plan** avant tout changement important.
- **Petites pull requests** : une fonctionnalité à la fois.
- **Ne jamais accepter un code sans pouvoir l'expliquer.**
- **MCP** (GitHub, base de données) : plus tard, avec des permissions minimales.
- Garder une trace : la section « Comment j'utilise l'IA » du README, avec au moins un exemple de proposition refusée.

<span style="color:#e3893b">⚠️ Jamais à l'IA sans contrôle : secrets, migrations de base de données, sécurité.</span>

## Phrases utiles pour Claude Code

| Je veux… | Je demande |
|---|---|
| Comprendre | « Explique-moi ce code ligne par ligne, sans le modifier. » |
| Un indice | « Je bloque sur X. Donne-moi un indice, pas la solution. » |
| Une relecture | « Relis mon code : bugs, sécurité, lisibilité. Ne corrige pas, liste. » |
| Des cas de test | « Quels cas limites mes tests oublient-ils ? » |
| Une enquête CI | « Lis le log de la CI et explique la cause de l'échec, sans modifier les tests. » |
