# JobFlow

Application full stack de suivi de candidatures : kanban, relances, notes, et extraction par IA des compétences demandées dans une offre d'emploi.

> 🚧 Projet d'apprentissage en cours (décembre 2026 – février 2027). Objectif : une première version (V1) en ligne, testée et documentée en janvier 2027.

## Stack

| Couche | Technologies | Version |
|---|---|---|
| Front-end | Next.js (App Router), React, TypeScript, Tailwind CSS, shadcn/ui ; TanStack Query | V1 |
| Back-end | Node.js, Express, TypeScript, Zod ; OpenAPI (zod-to-openapi + Swagger UI) | V1 ; OpenAPI en V2 |
| Données | PostgreSQL, Prisma ; pgvector (recherche d'offres similaires) | V1 ; pgvector en V3 |
| Authentification | Better Auth (session par cookie) | V2 |
| Tests | Vitest (API compatible Jest), Testing Library, Supertest, écrits avant le code (acceptance-first) ; Playwright (E2E) | V1 ; Playwright en V2 |
| DevOps et sécurité | Docker Compose, GitHub Actions, Render ; OWASP top 10 | V1 ; OWASP en V2 |
| Organisation | GitHub Issues + GitHub Projects (kanban), décisions en [ADR](docs/adr/README.md) | V1 |
| IA | Claude Code avec garde-fous (hooks qui protègent les tests) ; API Claude à sorties structurées (extraction d'offres) ; agent avec outils, RAG | V1 ; API Claude en V2 ; agent et RAG en V3 |

**Feuille de route** : V1 (MVP, un seul utilisateur) en janvier 2027 · V2 (connexion, extraction IA, API documentée) fin février · V3 ensuite (agent, RAG).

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
| Données | Prisma (schéma, migrations) | ✅ déc. 2026 |
| Tests | Vitest, Supertest (tests d'API), tests écrits avant le code | ⏳ |
| Tests | Playwright (tests de bout en bout) | ⬜ |
| DevOps | Docker, Docker Compose | ✅ déc. 2026 |
| DevOps | CI GitHub Actions, déploiement sur Render | ⏳ |
| Sécurité | OWASP top 10, IA responsable | ⬜ |
| IA | Développement avec Claude Code et garde-fous (tests protégés, sessions en parallèle, revue de code) | ⏳ |
| IA | Intégration d'un LLM (sorties structurées, validation humaine) | ⬜ |
| IA | Agent avec outils, RAG et recherche sémantique (pgvector) | ⬜ |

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
| [Suivi des compétences](docs/suivi-competences.md) | Ce qui est appris, étape par étape, avec la date |
| [Plan d'apprentissage](docs/plan-apprentissage.md) | Le programme V1 / V2 / V3 et ses exercices |
| [Cahier des charges](docs/cahier-des-charges.md) | Fonctionnalités, critères d'acceptation, modèle de données |
| [Workflow IA](docs/workflow-ia.md) | Qui fait quoi entre moi et l'IA, garde-fous, sessions en parallèle |
| [Décisions d'architecture (ADR)](docs/adr/README.md) | Les choix techniques importants et leurs raisons |
| [Journal des décisions](docs/journal-decisions.md) | Toutes les décisions, datées |
| Documentation de l'API (Swagger) | _En ligne avec la V2_ |

## Démarrage

_À compléter au fil du projet._

## Déploiement

⚠️ L'offre gratuite de Render met les services en veille : la première requête peut prendre environ une minute.
