# Workflow IA — qui fait quoi

<span style="color:#388bfd">🎯 L'IA accélère le travail ; elle ne remplace pas la compréhension.</span>

## Le cycle d'une fonctionnalité

| Étape | Qui |
|---|---|
| 1. Ticket Jira (user story + critères d'acceptation) | ✋ Moi |
| 2. Branche Git `feat/...` | ✋ Moi |
| 3. Plan de la fonctionnalité | 🤖 Claude Code (mode plan), validé par moi |
| 4. Code des parties ✋ du plan d'apprentissage | ✋ Moi |
| 5. Code répétitif (composants, configuration) | 🤖 Claude Code, relu par moi |
| 6. Premiers tests | ✋ Moi |
| 7. Cas limites supplémentaires | 🤖 Claude Code, relus par moi |
| 8. Pull request + revue de code | 🤖 Claude Code (`/code-review`) |
| 9. Corrections et fusion (merge) | ✋ Moi |

## Apprendre une notion ✋

| Étape | Quoi |
|---|---|
| 1. Comprendre | L'IA explique avec un exemple, avant toute question |
| 2. Essayer seul | Un premier essai, sans corrigé |
| 3. Se débloquer | Indices de plus en plus précis ; le code seulement sur demande explicite |
| 4. Refaire | Un autre jour, de mémoire |
| ✅ Acquis | Deux réussites à deux jours différents |

<span style="color:#f85149">❌ Lire un corrigé puis le recopier aussitôt ne compte pas.</span>

## Bonnes pratiques 2026-2027

- **CLAUDE.md** à jour : règles du projet, stack, commandes.
- **Mode plan** avant tout changement important.
- **Petites pull requests** : une fonctionnalité à la fois.
- **Ne jamais accepter un code sans pouvoir l'expliquer.**
- **MCP** (GitHub, base de données) : plus tard, avec des permissions minimales.

<span style="color:#e3893b">⚠️ Jamais à l'IA sans contrôle : secrets, migrations de base de données, sécurité.</span>

## Phrases utiles pour Claude Code

| Je veux… | Je demande |
|---|---|
| Comprendre | « Explique-moi ce code ligne par ligne, sans le modifier. » |
| Un indice | « Je bloque sur X. Donne-moi un indice, pas la solution. » |
| Une relecture | « Relis mon code : bugs, sécurité, lisibilité. Ne corrige pas, liste. » |
| Des cas de test | « Quels cas limites mes tests oublient-ils ? » |
