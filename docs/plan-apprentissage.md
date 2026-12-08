# Plan d'apprentissage — décembre 2026 (MVP au 3 janvier 2027)

**Légende** : <span style="color:#388bfd">🎯 idée</span> · <span style="color:#a371f7">👉 je veux…</span> · <span style="color:#2ea043">✅ correct</span> · <span style="color:#f85149">❌ faux</span> · <span style="color:#e3893b">⚠️ piège</span> · <span style="color:#d29922">💡 pourquoi</span> · 🧠 mini-test · ✋ je code moi-même · 🤖 l'IA peut aider

<span style="color:#388bfd">🎯 **Le but** : au 3 janvier, une application full stack **en ligne, testée et documentée**, que je sais **expliquer**. CV mis à jour au 1er janvier avec ce qui est réellement fait.</span>

<span style="color:#d29922">💡 **La règle des 70/20/10** : 70 % du temps à coder et déboguer soi-même, 20 % avec l'IA, 10 % de documentation.</span>

<span style="color:#d29922">💡 **Acceptance-first** : pour chaque fonctionnalité, j'écris les critères d'acceptation, puis le test (rouge), puis le code (vert).</span>

| Semaine | Dates | Thème |
|---|---|---|
| 0 | 4 – 6 déc. | Installation des outils |
| 1 | 7 – 13 déc. | Conception + squelette qui tourne : Docker, API `/health`, CI, déploiement |
| 2 | 14 – 20 déc. | Base de données, CRUD, Zod, OpenAPI, tests d'API |
| 3 | 21 – 27 déc. | Authentification, autorisations, début du front (fêtes : semaine allégée) |
| 4 | 28 déc. – 3 janv. | Kanban, Playwright, README, CV |
| Bonus | 4 – 10 janv. | Fonctionnalité IA (extraction d'offres) |

<span style="color:#e3893b">⚠️ Fêtes de fin d'année : mieux vaut couper une fonctionnalité que bâcler. Ordre de sacrifice : relances → formulaire de modification → Vitest front.</span>

---

## Semaine 0 — Installation (4 – 6 déc.)

- [x] Docker Desktop (testé avec `hello-world`)
- [x] VS Code + extensions : ESLint, Prettier, Prisma, Claude Code
- [x] Compte GitHub : créer le dépôt `jobflow` (public, pour le portfolio)
- [x] Jira et Confluence Free (abandonnés le 5 déc. au profit de GitHub Issues, voir le journal)
- [x] Node.js 24 ✅ et pnpm ✅ déjà installés

---

## Semaine 1 — Conception et squelette qui tourne (7 – 13 déc.)

<span style="color:#388bfd">🎯 Une API minuscule mais complète de bout en bout : en local avec Docker, testée par la CI, en ligne.</span>

| Bloc (≤ 15 min à 1 h) | Contenu |
|---|---|
| - [ ] ✋ GitHub Issues | 8 à 10 user stories (« En tant que…, je veux…, afin de… ») avec **critères d'acceptation** ; un GitHub Project en kanban |
| - [ ] ✋ Conception | Modèle de données sur papier (tables, relations) |
| - [ ] ✋ SQL | `CREATE TABLE` de chaque table à la main → `docs/modele-donnees.sql` (1 journée max) |
| - [ ] ✋ Docker | `docker-compose.yml` avec PostgreSQL ; s'y connecter et lancer le SQL |
| - [ ] ✋ Monorepo | `pnpm` workspaces ; créer `apps/api` (Express + TypeScript), route `GET /health` |
| - [ ] ✋ Test | 1er test Vitest + Supertest : `GET /health` renvoie 200 |
| - [ ] ✋ GitHub Actions | Pipeline : install → lint → tests à chaque pull request |
| - [ ] Render | Mettre l'API en ligne (squelette) |
| - [ ] 🤖 Garde-fous | Vérifier que les hooks de `.claude/settings.json` bloquent bien l'IA sur un fichier de test |

**Livrable** : issues rédigées, `docs/modele-donnees.sql`, `/health` en ligne, CI verte.

🧠 **Mini-test** : pourquoi déployer dès la semaine 1, alors qu'il n'y a presque rien ?
<details><summary>Réponse</summary>Les problèmes de déploiement (variables d'environnement, ports, base distante) sont plus faciles à régler sur une petite application. Ensuite, chaque fonctionnalité part en ligne sans surprise.</details>

---

## Semaine 2 — Base de données, CRUD et OpenAPI (14 – 20 déc.)

<span style="color:#388bfd">🎯 L'API gère vraiment les candidatures, avec un contrat documenté et des tests.</span>

| Bloc | Contenu |
|---|---|
| - [ ] ✋ SQL | 10 requêtes à la main (JOIN, GROUP BY, HAVING, INSERT/UPDATE) → `docs/requetes.sql` (½ journée) |
| - [ ] ✋ Prisma | `schema.prisma` (traduction du modèle), migration, script de données de test (seed) |
| - [ ] ✋ Tests d'abord | Tests Supertest du CRUD à partir des critères d'acceptation (201, 400, 404) |
| - [ ] ✋ REST | CRUD des candidatures : GET, POST, PATCH, DELETE |
| - [ ] ✋ Zod | Valider les données reçues (400 si invalide) |
| - [ ] ✋ Erreurs | Middleware d'erreurs (400, 404, 500) |
| - [ ] OpenAPI | Générer la spécification depuis les schémas Zod (`zod-to-openapi`) + page Swagger UI sur `/docs` |
| - [ ] ✋ Contrat en CI | La CI régénère `openapi.json` et échoue s'il diffère de la version commitée |
| - [ ] ✋ Husky | Hook pre-commit avec Husky + lint-staged : lint et formatage des fichiers modifiés avant chaque commit |
| - [ ] 🤖 Parallèle | Exercice : deux fonctionnalités en même temps (ex. OpenAPI et seed), une session Claude Code par `git worktree`, une PR chacune |
| - [ ] 🤖 IA | `relecteur-tests` propose des cas limites ; je garde ceux qui ont du sens et je les écris |

**Livrable** : API CRUD testée, documentation Swagger en ligne.

🧠 **Mini-test** : quel code HTTP renvoyer quand on crée une candidature avec succès ?
<details><summary>Réponse</summary>201 Created.</details>

---

## Semaine 3 — Authentification et début du front (21 – 27 déc., allégée)

<span style="color:#388bfd">🎯 Chaque utilisateur ne voit que ses propres candidatures.</span>

| Bloc | Contenu |
|---|---|
| - [ ] Better Auth | Inscription, connexion, session par cookie (côté API Express) |
| - [ ] ✋ Autorisation | Middleware : refuser l'accès aux candidatures d'un autre utilisateur |
| - [ ] ✋ Supertest | Tests : 401 sans connexion, 403/404 sur la candidature d'un autre |
| - [ ] ✋ Next.js | Créer `apps/web` (App Router), page de connexion |
| - [ ] ✋ Proxy | `rewrites` Next : `/api/*` → API Express (même origine pour les cookies) |
| - [ ] Render | Mettre le front en ligne ; tester la connexion en production |
| - [ ] 💡 Comprendre | Session, cookie HttpOnly, SameSite, CORS, hachage du mot de passe : savoir l'expliquer |

<span style="color:#e3893b">⚠️ `onrender.com` est sur la Public Suffix List : `web.onrender.com` et `api.onrender.com` sont deux sites différents pour le navigateur. Sans proxy (ou domaine perso), le cookie de session ne suit pas.</span>

<span style="color:#e3893b">⚠️ Ne jamais écrire son propre système de chiffrement des mots de passe.</span>

🧠 **Mini-test** : différence entre 401 et 403 ?
<details><summary>Réponse</summary>401 : pas connecté. 403 : connecté, mais pas autorisé à accéder à cette ressource.</details>

---

## Semaine 4 — Kanban, E2E et finitions (28 déc. – 3 janv.)

<span style="color:#388bfd">🎯 Une démo complète en ligne, et un CV à jour au 1er janvier.</span>

| Bloc | Contenu |
|---|---|
| - [ ] ✋ Playwright | D'abord le parcours : connexion → ajout d'une candidature → visible dans le kanban (rouge) |
| - [ ] ✋ Kanban | Page kanban par statut ; changer le statut d'une candidature |
| - [ ] ✋ Formulaires | Ajouter / modifier une candidature, gestion du chargement et des erreurs |
| - [ ] 🤖 IA | Composants d'interface répétitifs (shadcn/ui), relus par moi |
| - [ ] ✋ Vitest | 2 ou 3 tests de composants ou de fonctions utilitaires |
| - [ ] Contrat (si le temps) | Types du front générés depuis `openapi.json` (`openapi-typescript`) + API simulée avec MSW dans les tests du front |
| - [ ] ✋ CI | Ajouter Playwright au pipeline GitHub Actions |
| - [ ] 🤖 Revue | Revue Claude automatique des PR (`/install-github-app`) |
| - [ ] README | Captures, architecture, installation, choix techniques, section « Comment j'utilise l'IA » avec un vrai exemple |
| - [ ] ✋ ADR | Relire et réécrire avec mes mots les ADR de `docs/adr/` ; en ajouter un si une décision change |
| - [ ] ✋ Entraînement | Expliquer chaque partie à voix haute, sans IA ; recoder une route CRUD de mémoire en 30 minutes |
| - [ ] CV | 1er janvier : ajouter les compétences réellement pratiquées (voir ci-dessous) |

🧠 **Mini-test** : Server Component ou Client Component pour un bouton avec `onClick` ?
<details><summary>Réponse</summary>Client Component (`"use client"`) : l'interactivité s'exécute dans le navigateur.</details>

---

## Bonus — Fonctionnalité IA (4 – 10 janv.)

<span style="color:#388bfd">🎯 Coller une offre d'emploi → l'IA extrait titre, entreprise, lieu et compétences ; je valide avant d'enregistrer.</span>

| Bloc | Contenu |
|---|---|
| - [ ] ✋ Jeu d'évaluation | 5 à 10 vraies offres + le résultat attendu pour chacune (`fixtures/`) |
| - [ ] ✋ Prompt | Prompt et **schéma JSON** attendu |
| - [ ] Route API | `POST /job-offers/extract` : appel au LLM, sortie structurée |
| - [ ] ✋ Validation | Vérifier la réponse avec Zod ; gérer les erreurs du LLM |
| - [ ] ✋ Interface | Écran de **validation humaine** avant enregistrement |
| - [ ] ✋ Tests | LLM simulé (mock) dans les tests ; le jeu d'évaluation se lance à part |

<span style="color:#e3893b">⚠️ La clé de l'API LLM va dans `.env`, jamais dans le code ni sur GitHub.</span>

Reporté après le MVP : notes en Markdown, filtres, relances avancées, comparaison des compétences avec mon profil.

---

## Antisèche — CV au 1er janvier (seulement ce qui est fait)

> *TypeScript, Next.js, Node.js/Express, REST/OpenAPI, PostgreSQL/Prisma, Vitest, Supertest, Playwright (basics), Docker (basics), GitHub Actions (basics), AI-assisted development (Claude Code, test guardrails)*

<span style="color:#e3893b">⚠️ « LLM API integration » seulement une fois le bonus IA fait.</span>

<span style="color:#d29922">💡 Jira et Confluence : à mettre dans l'expérience professionnelle si je les ai utilisés en entreprise, pas dans ce projet.</span>

<span style="color:#f85149">❌ Pas avant pratique réelle : NestJS, Angular, Kubernetes, microservices, MongoDB, FastAPI, React Native, RAG, AWS/Azure.</span>
