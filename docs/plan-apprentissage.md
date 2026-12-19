# Plan d'apprentissage — V1 (MVP) le 10 janvier 2027, V2 mi-février

**Légende** : <span style="color:#388bfd">🎯 idée</span> · <span style="color:#a371f7">👉 je veux…</span> · <span style="color:#2ea043">✅ correct</span> · <span style="color:#f85149">❌ faux</span> · <span style="color:#e3893b">⚠️ piège</span> · <span style="color:#d29922">💡 pourquoi</span> · 🧠 mini-test · ✋ je code moi-même · 🤖 l'IA peut aider

<span style="color:#388bfd">🎯 **Le but** : le 10 janvier, une V1 (MVP) **en ligne, testée et documentée**, que je sais **expliquer**. Puis une V2 avec connexion et IA vers mi-février. Le CV est mis à jour au fur et à mesure, seulement avec ce qui est réellement fait.</span>

<span style="color:#d29922">💡 **La règle des 70/20/10** : 70 % du temps à coder et déboguer soi-même, 20 % avec l'IA, 10 % de documentation.</span>

<span style="color:#d29922">💡 **Acceptance-first** : pour chaque fonctionnalité, j'écris les critères d'acceptation, puis le test (rouge), puis le code (vert).</span>

<span style="color:#d29922">💡 **Règle anti-tutoriel** : j'écris moi-même les routes, les services et le code Prisma ; l'IA relit. Chaque semaine, 5 lignes dans un journal « ce que j'ai compris » (prépare aussi les entretiens).</span>

<span style="color:#d29922">💡 **Les candidatures passent avant le projet** : 4 à 5 candidatures ciblées par semaine (front-end React medior d'abord).</span>

| Étape | Dates | Thème |
|---|---|---|
| Semaine 0 | 4 – 6 déc. | Installation des outils ✅ |
| Semaine 1 | 7 – 13 déc. | Conception + squelette qui tourne : Docker, API `/health`, CI, déploiement ✅ |
| Pause | 14 – 27 déc. | Vacances (requêtes SQL faites avant) |
| V1 – A | 28 – 30 déc. | Base de données (Prisma) et CRUD de l'API, avec tests |
| — | 31 déc. – 1er janv. | Off |
| V1 – B | 2 – 4 janv. | Zod, erreurs, début du front |
| V1 – C | 5 – 10 janv. | Front React + TanStack Query, mise en ligne → **V1 (MVP) le 10 janv.** |
| V2 | 11 janv. – mi-févr. (au plus tard fin févr.) | Connexion, extraction IA des offres, Playwright, sécurité |
| V3 | ensuite, en postulant | RAG (pgvector), connexion GitHub, résumé profil/offre, chat, agent |

<span style="color:#e3893b">⚠️ Si je prends du retard, ordre de sacrifice pour la V1 : OpenAPI → finitions visuelles shadcn/ui → changement de statut (un simple select suffit). On ne coupe jamais les tests ni la mise en ligne.</span>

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
| - [x] ✋ GitHub Issues | 8 à 10 user stories (« En tant que…, je veux…, afin de… ») avec **critères d'acceptation** ; un GitHub Project en kanban |
| - [x] ✋ Conception | Modèle de données sur papier (tables, relations) |
| - [x] ✋ SQL | `CREATE TABLE` de chaque table à la main → `docs/modele-donnees.sql` (1 journée max) |
| - [x] ✋ Docker | `docker-compose.yml` avec PostgreSQL ; s'y connecter et lancer le SQL |
| - [x] ✋ Monorepo | `pnpm` workspaces ; créer `apps/api` (Express + TypeScript), route `GET /health` |
| - [x] ✋ Test | 1er test Vitest + Supertest : `GET /health` renvoie 200 |
| - [x] ✋ GitHub Actions | Pipeline : install → lint → tests à chaque pull request |
| - [x] Render | Mettre l'API en ligne (squelette) |
| - [x] 🤖 Garde-fous | Vérifier que les hooks de `.claude/settings.json` bloquent bien l'IA sur un fichier de test |

**Livrable** : issues rédigées, `docs/modele-donnees.sql`, `/health` en ligne, CI verte.

🧠 **Mini-test** : pourquoi déployer dès la semaine 1, alors qu'il n'y a presque rien ?
<details><summary>Réponse</summary>Les problèmes de déploiement (variables d'environnement, ports, base distante) sont plus faciles à régler sur une petite application. Ensuite, chaque fonctionnalité part en ligne sans surprise.</details>

---

---

## V1 – A — Base de données et CRUD de l'API (28 – 30 déc.)

<span style="color:#388bfd">🎯 L'API gère vraiment les candidatures, avec des tests.</span>

| Bloc | Contenu |
|---|---|
| - [x] ✋ SQL | 10 requêtes à la main (JOIN, GROUP BY, HAVING, INSERT/UPDATE) → `docs/requetes.sql` (½ journée) |
| - [ ] ✋ Hébergement de la base | Choisir où vit la base en ligne (Neon, qui gère aussi pgvector, ou Render) et l'inscrire au journal |
| - [ ] ✋ Prisma | `prisma db pull` (Prisma lit la base existante), puis Prisma devient la seule source de vérité : migrations, script de données de démo (seed) |
| - [ ] ✋ Tests d'abord | Tests Supertest du CRUD à partir des critères d'acceptation (201, 400, 404) |
| - [ ] ✋ REST | CRUD des candidatures : GET, POST, PATCH, DELETE |
| - [ ] ✋ Architecture | Séparer routes / services / accès aux données |
| - [ ] ✋ Tests unitaires | Vitest sur les services (règles métier, sans base ni HTTP) |
| - [ ] Sécurité (30 min) | Dependabot et CodeQL activés sur le dépôt |

<span style="color:#e3893b">⚠️ Une seule source de vérité pour le schéma : après `prisma db pull`, on ne modifie plus `docs/modele-donnees.sql` à la main, on passe par les migrations Prisma.</span>

🧠 **Mini-test** : quel code HTTP renvoyer quand on crée une candidature avec succès ?
<details><summary>Réponse</summary>201 Created.</details>

---

## V1 – B — Validation et erreurs, début du front (2 – 4 janv.)

| Bloc | Contenu |
|---|---|
| - [ ] ✋ Zod | Valider les données reçues (400 si invalide) |
| - [ ] ✋ Erreurs | Middleware d'erreurs (400, 404, 500) |
| - [ ] ✋ Next.js | Créer `apps/web` (App Router) |
| - [ ] ✋ Proxy | `rewrites` Next : `/api/*` → API Express (même origine) |
| - [ ] 🤖 IA | `relecteur-tests` propose des cas limites ; je garde ceux qui ont du sens et je les écris |

---

## V1 – C — Front React et mise en ligne (5 – 10 janv.)

<span style="color:#388bfd">🎯 Une démo complète en ligne : V1 (MVP), un seul utilisateur, sans connexion.</span>

| Bloc | Contenu |
|---|---|
| - [ ] ✋ Liste | Page liste des candidatures : d'abord avec `fetch` + `useState`, puis avec **TanStack Query** (`useQuery`) |
| - [ ] ✋ Formulaire | Ajouter une candidature (`useMutation`), gestion du chargement et des erreurs |
| - [ ] ✋ Statut | Changer le statut d'une candidature (un select suffit) |
| - [ ] 🤖 IA | Composants d'interface répétitifs (shadcn/ui), relus par moi |
| - [ ] ✋ Tests front | 2 ou 3 tests de composants (Vitest + Testing Library) |
| - [ ] Render | Mettre le front en ligne |
| - [ ] README | Lien en ligne, GIF ou captures, architecture, installation, choix techniques, « Comment j'utilise l'IA » |
| - [ ] Si le temps | 1 test Playwright (ajouter une candidature → visible dans la liste) ; page OpenAPI minimale (`zod-to-openapi` + Swagger UI sur `/docs`) |
| - [ ] ✋ Entraînement | Expliquer chaque partie à voix haute, sans IA ; recoder une route CRUD de mémoire en 30 minutes |
| - [ ] CV | Ajouter les compétences réellement pratiquées (voir l'antisèche) |

🧠 **Mini-test** : Server Component ou Client Component pour un bouton avec `onClick` ?
<details><summary>Réponse</summary>Client Component (`"use client"`) : l'interactivité s'exécute dans le navigateur.</details>

**Pour un entretien (formation ou emploi)** : démo en ligne de 3 minutes, schéma de la base, une requête SQL expliquée, une route avec son test, CI au vert, une petite modification en direct sans IA.

---

## V2 — Connexion, IA et tests E2E (11 janv. – mi-févr., au plus tard fin févr.)

### Connexion et sécurité

<span style="color:#388bfd">🎯 Chaque utilisateur ne voit que ses propres candidatures.</span>

| Bloc | Contenu |
|---|---|
| - [ ] Better Auth | Inscription, connexion (email + mot de passe), session par cookie (côté API Express) |
| - [ ] ✋ Tables | Concilier les tables de Better Auth avec ma table `users` (décision au journal) |
| - [ ] ✋ Autorisation | Middleware : refuser l'accès aux candidatures d'un autre utilisateur |
| - [ ] ✋ Supertest | Tests : 401 sans connexion, 403/404 sur la candidature d'un autre |
| - [ ] Render | Tester la connexion en production (`baseURL`, `trustedOrigins`) |
| - [ ] 💡 Comprendre | Session, cookie HttpOnly, SameSite, CORS, JWT vs cookie, hachage du mot de passe : savoir l'expliquer |
| - [ ] ✋ Sécurité | `docs/securite.md` : l'OWASP top 10 appliqué à JobFlow ; `pnpm audit` dans la CI |

<span style="color:#e3893b">⚠️ `onrender.com` est sur la Public Suffix List : `web.onrender.com` et `api.onrender.com` sont deux sites différents pour le navigateur. Sans proxy (ou domaine perso), le cookie de session ne suit pas.</span>

<span style="color:#e3893b">⚠️ Ne jamais écrire son propre système de chiffrement des mots de passe.</span>

🧠 **Mini-test** : différence entre 401 et 403 ?
<details><summary>Réponse</summary>401 : pas connecté. 403 : connecté, mais pas autorisé à accéder à cette ressource.</details>

### Fonctionnalité IA : extraction d'offres

<span style="color:#388bfd">🎯 Coller une offre d'emploi → l'IA extrait titre, entreprise, lieu et compétences ; je valide avant d'enregistrer.</span>

| Bloc | Contenu |
|---|---|
| - [ ] ✋ Jeu d'évaluation | 5 à 10 vraies offres + le résultat attendu pour chacune (`fixtures/`) |
| - [ ] ✋ Prompt | Prompt et **schéma JSON** attendu (sortie structurée via l'API Claude) |
| - [ ] Route API | `POST /job-offers/extract` : appel au LLM, sortie structurée, réservée aux utilisateurs connectés |
| - [ ] ✋ Validation | Vérifier la réponse avec Zod ; gérer les erreurs du LLM |
| - [ ] ✋ Interface | Écran de **validation humaine** avant enregistrement |
| - [ ] ✋ Tests | LLM simulé (mock) dans les tests ; le jeu d'évaluation se lance à part |
| - [ ] ✋ IA responsable | `docs/ia-responsable.md` : données personnelles retirées avant l'envoi, validation humaine, plafond de budget, injection de prompt |

<span style="color:#e3893b">⚠️ La clé de l'API LLM va dans `.env`, jamais dans le code ni sur GitHub. Un plafond de dépenses est réglé sur le compte.</span>

<span style="color:#e3893b">⚠️ Le texte d'une offre peut contenir des instructions cachées (injection de prompt) : on ne fait confiance qu'à la sortie validée par Zod.</span>

### Tests E2E et finitions

| Bloc | Contenu |
|---|---|
| - [ ] ✋ Playwright | Parcours : connexion → ajout d'une candidature → visible dans la liste |
| - [ ] ✋ CI | Ajouter Playwright au pipeline GitHub Actions |
| - [ ] Husky | Hook pre-commit avec Husky + lint-staged |
| - [ ] 🤖 Revue | Revue Claude automatique des PR (`/install-github-app`) |
| - [ ] ✋ ADR | Relire et réécrire avec mes mots les ADR de `docs/adr/` ; en ajouter un si une décision change |

---

## V3 — Ensuite, en postulant en parallèle

| Bloc | Contenu |
|---|---|
| - [ ] ✋ RAG | pgvector + embeddings : « offres similaires » (utile aussi pour la formation « AI Integration ») |
| - [ ] Connexion GitHub | OAuth2 / OpenID Connect via Better Auth |
| - [ ] ✋ Résumé | Résumé « mon profil face à cette offre » |
| - [ ] Kanban | Vue kanban par statut |
| - [ ] Chat | Poser des questions sur mes candidatures (s'appuie sur le RAG) |
| - [ ] Agent simple | Claude avec des outils (ex. relancer les candidatures sans réponse) |
| - [ ] ✋ Optimisation | Index SQL et `EXPLAIN ANALYZE` ; performance du front (Lighthouse) |
| - [ ] 🤖 Parallèle | Deux fonctionnalités en même temps, une session Claude Code par `git worktree` |
| - [ ] Contrat (si utile) | Types du front générés depuis `openapi.json` (`openapi-typescript`), MSW |

Reporté sans date : notes en Markdown, filtres, relances avancées.

---

## Antisèche — CV (seulement ce qui est fait)

> *TypeScript, React, Next.js, TanStack Query, Node.js/Express, REST, PostgreSQL/Prisma, Vitest, Supertest, Docker (basics), GitHub Actions (basics), AI-assisted development (Claude Code, test guardrails)*

<span style="color:#e3893b">⚠️ « LLM API integration » seulement une fois l'extraction IA faite ; « OpenAPI » et « Playwright » seulement s'ils sont faits ; « RAG » seulement après la V3.</span>

<span style="color:#d29922">💡 Jira et Confluence : à mettre dans l'expérience professionnelle si je les ai utilisés en entreprise, pas dans ce projet.</span>

<span style="color:#f85149">❌ Écartés (décision du 19/12, voir le journal) : Angular, Vue, Redux, NestJS, back-end Python/Java/.NET, MongoDB, GraphQL, gRPC, Kubernetes, microservices, Redis, AWS/Azure/GCP, LangChain/CrewAI, React Native.</span>
