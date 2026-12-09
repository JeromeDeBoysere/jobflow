# Suivi des compétences — JobFlow

Une case = une compétence **pratiquée et que je sais expliquer**. C'est Claude qui coche, quand le travail correspondant est fusionné, avec la date : `- [x] Compétence — 12/12/2026`. Le résumé pour les recruteurs est dans le README (« Compétences acquises »).

Détail des exercices : [`plan-apprentissage.md`](plan-apprentissage.md).

## Semaine 1 — 7 au 13 déc. — Conception et squelette qui tourne

**Organisation**
- [x] GitHub Issues : 8 à 10 user stories avec critères d'acceptation — 09/12/2026
- [x] GitHub Projects : tableau kanban — 09/12/2026

**SQL**
- [x] Modèle de données (tables, relations, clés) — 08/12/2026
- [x] CREATE TABLE écrits à la main — 08/12/2026

**Docker**
- [x] docker-compose.yml avec PostgreSQL — 09/12/2026
- [x] Me connecter à la base dans le conteneur — 09/12/2026

**Node / TypeScript**
- [x] Monorepo pnpm (workspaces) — 08/12/2026
- [x] Express + TypeScript : route GET /health — 09/12/2026

**Tests**
- [x] Vitest + Supertest : 1er test (/health renvoie 200) — 09/12/2026

**CI/CD**
- [x] GitHub Actions : install, lint, tests à chaque PR — 09/12/2026
- [x] Render : API en ligne — 09/12/2026

**IA**
- [x] Vérifier que le hook bloque l'IA sur un fichier de test — 09/12/2026

## Semaine 2 — 14 au 20 déc. — Base de données, CRUD, OpenAPI

**SQL**
- [x] 10 requêtes : JOIN, GROUP BY, HAVING, INSERT, UPDATE — 09/12/2026

**Prisma**
- [ ] schema.prisma
- [ ] Migration (prisma migrate)
- [ ] Données de test (seed)

**API REST**
- [ ] CRUD des candidatures (GET, POST, PATCH, DELETE)
- [ ] Codes HTTP 200, 201, 400, 404, 500
- [ ] Middleware d'erreurs

**Zod**
- [ ] Validation des données reçues

**OpenAPI**
- [ ] Spec générée depuis Zod (zod-to-openapi)
- [ ] Swagger UI sur /docs
- [ ] CI : échoue si openapi.json n'est pas à jour

**Tests**
- [ ] Tests Supertest écrits avant le code (acceptance-first)

**IA**
- [ ] 2 sessions Claude Code en parallèle (git worktree), une PR chacune
- [ ] relecteur-tests : cas limites relus et ajoutés par moi

## Semaine 3 — 21 au 27 déc. (fêtes, allégée) — Authentification et début du front

**Auth**
- [ ] Better Auth : inscription, connexion, session cookie
- [ ] Middleware d'autorisation (mes candidatures seulement)
- [ ] Savoir expliquer : cookie HttpOnly, SameSite, CORS, hachage

**Tests**
- [ ] Tests 401, 403/404

**Next.js**
- [ ] Créer apps/web (App Router)
- [ ] Page de connexion
- [ ] Proxy rewrites /api → Express

**CI/CD**
- [ ] Front en ligne sur Render, connexion testée en production

## Semaine 4 — 28 déc. au 3 janv. — Kanban, E2E, finitions

**Playwright**
- [ ] Parcours écrit d'abord : connexion → ajout → visible dans le kanban
- [ ] Playwright dans la CI

**React / Next**
- [ ] Page kanban par statut
- [ ] Formulaires ajout / modification
- [ ] Chargement et erreurs

**UI**
- [ ] Tailwind + shadcn/ui

**Tests front**
- [ ] 2 ou 3 tests Vitest

**Contrat (si le temps)**
- [ ] Types générés depuis OpenAPI (openapi-typescript)
- [ ] MSW : API simulée dans les tests du front

**IA**
- [ ] Revue Claude automatique des PR (/install-github-app)
- [ ] README : section « Comment j'utilise l'IA » avec un exemple réel

**Docs**
- [ ] Réécrire les ADR avec mes mots
- [ ] README : captures, architecture, installation

**Entretien**
- [ ] Expliquer chaque partie à voix haute, sans IA
- [ ] Recoder une route CRUD de mémoire en 30 min

**CV (1er janvier)**
- [ ] Ajouter seulement ce qui est coché ici

## Bonus — 4 au 10 janv. — Fonctionnalité IA

**LLM**
- [ ] Jeu d'évaluation : 5 à 10 vraies offres + résultat attendu
- [ ] Prompt + schéma JSON
- [ ] POST /job-offers/extract (sortie structurée)
- [ ] Validation Zod de la réponse
- [ ] Écran de validation humaine
- [ ] Tests avec LLM simulé (mock)
