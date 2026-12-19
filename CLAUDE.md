# JobFlow — projet d'apprentissage full stack

## Contexte
- Jérôme, développeur front-end (10+ ans), apprend le **full stack JavaScript/TypeScript** (V1 = MVP en janvier 2027 avant l'entretien de formation, objectif le 10 ; V2 fin février).
- JobFlow : suivi de candidatures (kanban, relances, notes) avec extraction IA d'offres d'emploi.
- **But premier : APPRENDRE.** Le code doit pouvoir être expliqué et réécrit par Jérôme en entretien.
- **Acquis à réutiliser** : front-end ; SQL (requêtes, jointures) ; notions de Python et de POO. **À consolider** : création de tables, `GROUP BY`, modélisation, Git, API, tests.
- **Pédagogie** : expliquer avec un exemple avant de questionner ; une action à la fois ; pas de mini-tests.

## Règles non négociables (mode apprentissage)
1. **Ne jamais écrire à la place de Jérôme** ce qui est marqué « ✋ Je code moi-même » dans `docs/plan-apprentissage.md`. Pour ces parties : expliquer, poser des questions, donner un indice, relire. Pas de solution complète, sauf s'il la demande explicitement après avoir essayé.
2. **Expliquer avant de générer** : pour tout code proposé, dire en 2-3 lignes ce qu'il fait et pourquoi.
3. **Tests** : acceptance-first. Jérôme écrit les critères d'acceptation puis les premiers tests, avant le code. L'IA peut proposer des cas limites **dans la conversation**, qu'il relit et ajoute lui-même. Un hook bloque toute modification des fichiers de test par l'IA : ne jamais contourner ce hook ni modifier un test pour le faire passer.
4. **Pas de nouvelle techno** hors stack (ci-dessous) sans l'inscrire au journal des décisions.
5. Les données passent par l'**API Express**, jamais par les routes API de Next.js. Seule exception : le proxy `rewrites` de Next (`/api/*` → API Express), sans aucune logique, pour garder le front et l'API sur la même origine (cookies).
6. Secrets dans `.env` (jamais commité) ; migrations et sécurité validées par Jérôme.
7. Français simple, réponses courtes et visuelles (tableaux).

## Stack (décidée le 2026-12-03, révisée le 2026-12-05 et le 2026-12-19)
Next.js (App Router) + TypeScript + TanStack Query (si le temps en V1) · Express + TypeScript + Zod · OpenAPI (zod-to-openapi + Swagger UI, V2) · PostgreSQL + Prisma · Better Auth · Vitest + Testing Library + Supertest, MSW (si le temps) · Playwright · Docker Compose · GitHub Actions · Render · GitHub Issues + Projects · API Claude (extraction d'offres en V2, agent en V3) · pgvector (V3). Options : Dependabot, CodeQL, Husky, AWS.

## Organisation
- Monorepo pnpm : `apps/api` (Express, semaine 1) et `apps/web` (Next.js, V1 en janvier), créés par Jérôme.
- Workflow : issue GitHub (user story + critères d'acceptation) → branche → test d'acceptance (rouge) → code (vert) → commits (Conventional Commits) → pull request → revue IA → validation par Jérôme.
- Sessions en parallèle : une session Claude Code par `git worktree`, une branche et une PR par session.

## Garde-fous (`.claude/settings.json`)
- `protect-tests` : bloque l'écriture par l'IA dans `*.test.*`, `*.spec.*`, `__tests__/` et `e2e/`.
- `run-tests` : à la fin d'une tâche, lance `pnpm test` ; si un test échoue, la tâche n'est pas terminée.
- Lecture de `.env` interdite.

## Pièges connus
- `onrender.com` est sur la Public Suffix List : deux services Render (web et api) sont des sites différents pour le navigateur. Les cookies de session passent donc par le proxy `rewrites` de Next (même origine), ou par un domaine personnel.
- Offre gratuite Render : mise en veille, premier appel lent (le signaler dans le README).

## Suivi des compétences (tenu par Claude)
- Quand une PR est **fusionnée**, Claude coche les compétences qu'elle met en œuvre dans `docs/suivi-competences.md`, avec la date : `- [x] Compétence — 12/12/2026`. Pas de numéro ni de lien de PR.
- Claude met aussi à jour le tableau « Compétences acquises » du README : ⏳ quand une ligne est commencée, « ✅ déc. 2026 » (mois seulement) quand tout son contenu est coché. Ce tableau est lu par des recruteurs : pas de jargon de suivi.
- Condition : Jérôme a écrit lui-même les parties ✋ concernées et sait les expliquer. En cas de doute, Claude lui pose une question de vérification avant de cocher.
- On ne coche jamais une compétence sans PR fusionnée, et on n'antidate rien.

## Agents
- `tuteur` : explique, pose des questions, corrige sans donner la solution.
- `relecteur-tests` : juge la qualité des tests (utilité, cas limites, faux positifs).

## Documents de référence
- `docs/plan-apprentissage.md` : le programme V1 / V2 / V3 (exercices détaillés).
- `docs/suivi-competences.md` : checklist des compétences, cochée par Claude. Mettre aussi à jour le tableau « Compétences acquises » du README.
- `docs/cahier-des-charges.md` : fonctionnalités et modèle de données.
- `docs/workflow-ia.md` : qui fait quoi entre Jérôme et l'IA.
- `docs/journal-decisions.md` : décisions datées (ne pas les rediscuter sans demande).
- `docs/adr/` : décisions d'architecture détaillées (ADR).
