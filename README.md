# JobFlow

Application full stack de suivi de candidatures : kanban, relances, notes, et extraction par IA des compétences demandées dans une offre d'emploi.

> 🚧 Projet d'apprentissage en cours (décembre 2026). Objectif : une première version en ligne, testée et documentée au 3 janvier 2027.

## Stack

| Couche | Technologies |
|---|---|
| Front-end | Next.js (App Router), TypeScript, Tailwind CSS, shadcn/ui |
| Back-end | Node.js, Express, TypeScript, Zod, OpenAPI (zod-to-openapi + Swagger UI) |
| Données | PostgreSQL, Prisma |
| Authentification | Better Auth (session par cookie) |
| Tests | Vitest + Supertest (API et front), Playwright (E2E), écrits avant le code (acceptance-first) |
| DevOps | Docker Compose, GitHub Actions, Render |
| Organisation | GitHub Issues + GitHub Projects (kanban), décisions en ADR (`docs/adr/`) |
| IA | Claude Code avec garde-fous (hooks, worktrees, revue de PR) ; API LLM à sorties structurées (bonus janvier) |

## Roadmap

| | Étape | Technos clés | Statut |
|---|---|---|---|
| 1 | Squelette en ligne (7 – 13 déc.) | Docker Compose, PostgreSQL, Express + TS, Vitest, GitHub Actions, Render | ⏳ |
| 2 | API et base de données (14 – 20 déc.) | Prisma, REST, Zod, OpenAPI/Swagger, Supertest | ⬜ |
| 3 | Authentification et front (21 – 27 déc.) | Better Auth, Next.js App Router | ⬜ |
| 4 | Kanban, E2E, finitions (28 déc. – 3 janv.) | React, Tailwind, shadcn/ui, Playwright | ⬜ |
| + | Extraction IA des offres (4 – 10 janv.) | API LLM, sorties structurées, évaluation | ⬜ |

✅ fait (mois) · ⏳ en cours · ⬜ à venir — détail daté compétence par compétence : [`docs/suivi-competences.md`](docs/suivi-competences.md)

## Comment j'utilise l'IA

_À compléter au fil du projet, avec des exemples réels (liens vers des PR)._

- J'écris moi-même les parties clés et les premiers tests ; l'IA explique, relit et propose des cas limites.
- Des **hooks Claude Code** (`.claude/settings.json`) empêchent l'IA de modifier les tests et relancent les tests à la fin de chaque tâche.
- Je travaille parfois sur **deux fonctionnalités en parallèle** (une session Claude Code par `git worktree`, une PR chacune).
- Chaque PR reçoit une **revue IA** ; c'est moi qui corrige et fusionne.
- Exemple d'une proposition de l'IA que j'ai refusée, et pourquoi : _à venir_.

## Démarrage

_À compléter au fil du projet._

## Déploiement

⚠️ L'offre gratuite de Render met les services en veille : la première requête peut prendre environ une minute.
