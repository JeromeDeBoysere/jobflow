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

## Compétences acquises avec ce projet

| Domaine | Technos et compétences | Statut |
|---|---|---|
| Front-end | React, Next.js (App Router), TypeScript | ⬜ |
| Front-end | Tailwind CSS, shadcn/ui | ⬜ |
| Back-end | Node.js, Express, TypeScript | ⬜ |
| Back-end | API REST, validation avec Zod | ⬜ |
| Back-end | Contrat OpenAPI, documentation Swagger | ⬜ |
| Back-end | Authentification (sessions, cookies), autorisations | ⬜ |
| Données | PostgreSQL, SQL | ⬜ |
| Données | Prisma (schéma, migrations) | ⬜ |
| Tests | Vitest, Supertest (tests d'API), tests écrits avant le code | ⬜ |
| Tests | Playwright (tests de bout en bout) | ⬜ |
| DevOps | Docker, Docker Compose | ⬜ |
| DevOps | CI GitHub Actions, déploiement sur Render | ⬜ |
| IA | Développement avec Claude Code et garde-fous (tests protégés, sessions en parallèle, revue de code) | ⏳ |
| IA | Intégration d'un LLM (sorties structurées, validation humaine) | ⬜ |

✅ acquis (avec le mois) · ⏳ en cours · ⬜ prévu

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
