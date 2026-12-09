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
| Organisation | GitHub Issues + GitHub Projects (kanban), décisions en [ADR](docs/adr/README.md) |
| IA | Claude Code avec garde-fous (hooks, worktrees, revue de PR) ; API LLM à sorties structurées (bonus janvier) |

## Compétences acquises avec ce projet

| Domaine | Technos et compétences | Statut |
|---|---|---|
| Front-end | React, Next.js (App Router), TypeScript | ⬜ |
| Front-end | Tailwind CSS, shadcn/ui | ⬜ |
| Back-end | Node.js, Express, TypeScript | ⏳ |
| Back-end | API REST, validation avec Zod | ⬜ |
| Back-end | Contrat OpenAPI, documentation Swagger | ⬜ |
| Back-end | Authentification (sessions, cookies), autorisations | ⬜ |
| Données | PostgreSQL, SQL | ✅ déc. 2026 |
| Données | Prisma (schéma, migrations) | ⬜ |
| Tests | Vitest, Supertest (tests d'API), tests écrits avant le code | ⏳ |
| Tests | Playwright (tests de bout en bout) | ⬜ |
| DevOps | Docker, Docker Compose | ✅ déc. 2026 |
| DevOps | CI GitHub Actions, déploiement sur Render | ⏳ |
| IA | Développement avec Claude Code et garde-fous (tests protégés, sessions en parallèle, revue de code) | ⏳ |
| IA | Intégration d'un LLM (sorties structurées, validation humaine) | ⬜ |

✅ acquis (avec le mois) · ⏳ en cours · ⬜ prévu — détail daté : [suivi des compétences](docs/suivi-competences.md)

## Comment j'utilise l'IA

_À compléter au fil du projet, avec des exemples réels (liens vers des PR)._

- J'écris moi-même les parties clés et les premiers tests ; l'IA explique, relit et propose des cas limites.
- Des **hooks Claude Code** (`.claude/settings.json`) empêchent l'IA de modifier les tests et relancent les tests à la fin de chaque tâche.
- Je travaille parfois sur **deux fonctionnalités en parallèle** (une session Claude Code par `git worktree`, une PR chacune).
- Chaque PR reçoit une **revue IA** ; c'est moi qui corrige et fusionne.
- Exemple d'une proposition de l'IA que j'ai refusée, et pourquoi : _à venir_.

## Documentation

| Document | Contenu |
|---|---|
| [Suivi des compétences](docs/suivi-competences.md) | Ce qui est appris, semaine par semaine, avec la date |
| [Plan d'apprentissage](docs/plan-apprentissage.md) | Le programme et les exercices de chaque semaine |
| [Cahier des charges](docs/cahier-des-charges.md) | Fonctionnalités, critères d'acceptation, modèle de données |
| [Workflow IA](docs/workflow-ia.md) | Qui fait quoi entre moi et l'IA, garde-fous, sessions en parallèle |
| [Décisions d'architecture (ADR)](docs/adr/README.md) | Les choix techniques importants et leurs raisons |
| [Journal des décisions](docs/journal-decisions.md) | Toutes les décisions, datées |
| Documentation de l'API (Swagger) | _En ligne à partir de la semaine 2_ |

## Démarrage

_À compléter au fil du projet._

## Déploiement

⚠️ L'offre gratuite de Render met les services en veille : la première requête peut prendre environ une minute.
