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

## V1 (MVP) — 28 déc. au 10 janv. — Base de données, CRUD, front React

**SQL**
- [x] 10 requêtes : JOIN, GROUP BY, HAVING, INSERT, UPDATE — 09/12/2026

**Prisma**
- [ ] prisma db pull puis schema.prisma comme source de vérité
- [ ] Migration (prisma migrate)
- [ ] Données de démo (seed)

**API REST**
- [ ] CRUD des candidatures (GET, POST, PATCH, DELETE)
- [ ] Codes HTTP 200, 201, 400, 404, 500
- [ ] Architecture routes / services / accès aux données
- [ ] Middleware d'erreurs

**Zod**
- [ ] Validation des données reçues

**Tests**
- [ ] Tests Supertest écrits avant le code (acceptance-first)
- [ ] Tests unitaires Vitest des services
- [ ] 2 ou 3 tests de composants (Vitest + Testing Library)
- [ ] relecteur-tests : cas limites relus et ajoutés par moi

**Sécurité**
- [ ] Dependabot et CodeQL activés

**React / Next**
- [ ] Créer apps/web (App Router)
- [ ] Proxy rewrites /api → Express
- [ ] Liste des candidatures (fetch + useState, puis TanStack Query)
- [ ] Formulaire d'ajout (useMutation), chargement et erreurs
- [ ] Changement de statut

**UI**
- [ ] Tailwind + shadcn/ui

**CI/CD**
- [ ] Front en ligne sur Render

**Docs**
- [ ] README : lien en ligne, GIF ou captures, architecture, installation, « Comment j'utilise l'IA »

**Si le temps**
- [ ] 1 test Playwright
- [ ] OpenAPI : spec générée depuis Zod + Swagger UI sur /docs

**Entretien**
- [ ] Expliquer chaque partie à voix haute, sans IA
- [ ] Recoder une route CRUD de mémoire en 30 min
- [ ] Journal « ce que j'ai compris » tenu chaque semaine

**CV**
- [ ] Ajouter seulement ce qui est coché ici

## V2 — 11 janv. à mi-févr. — Connexion, IA, tests E2E

**Auth**
- [ ] Better Auth : inscription, connexion, session cookie
- [ ] Tables Better Auth conciliées avec users
- [ ] Middleware d'autorisation (mes candidatures seulement)
- [ ] Savoir expliquer : cookie HttpOnly, SameSite, CORS, JWT vs cookie, hachage
- [ ] Connexion testée en production

**Tests**
- [ ] Tests 401, 403/404
- [ ] Playwright : connexion → ajout → visible dans la liste
- [ ] Playwright dans la CI

**Sécurité**
- [ ] docs/securite.md (OWASP top 10)
- [ ] pnpm audit dans la CI

**LLM**
- [ ] Jeu d'évaluation : 5 à 10 vraies offres + résultat attendu
- [ ] Prompt + schéma JSON
- [ ] POST /job-offers/extract (sortie structurée)
- [ ] Validation Zod de la réponse
- [ ] Écran de validation humaine
- [ ] Tests avec LLM simulé (mock)
- [ ] docs/ia-responsable.md (données personnelles, budget, injection de prompt)

**Outils**
- [ ] Husky + lint-staged
- [ ] Revue Claude automatique des PR (/install-github-app)
- [ ] Réécrire les ADR avec mes mots

## V3 — ensuite

- [ ] RAG : pgvector + embeddings, offres similaires
- [ ] Connexion GitHub (OAuth2 / OpenID Connect)
- [ ] Résumé profil / offre
- [ ] Vue kanban
- [ ] Chat sur mes candidatures
- [ ] Agent simple avec outils
- [ ] Optimisation : index, EXPLAIN ANALYZE, Lighthouse
- [ ] 2 sessions Claude Code en parallèle (git worktree)
- [ ] Types générés depuis OpenAPI, MSW
