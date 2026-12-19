# Plan d'apprentissage — V1 (MVP) avant l'entretien de formation (objectif 10 janvier 2027), V2 fin février

**Légende** : <span style="color:#388bfd">🎯 idée</span> · <span style="color:#a371f7">👉 je veux…</span> · <span style="color:#2ea043">✅ correct</span> · <span style="color:#f85149">❌ faux</span> · <span style="color:#e3893b">⚠️ piège</span> · <span style="color:#d29922">💡 pourquoi</span> · 🧠 mini-test · ✋ je code moi-même · 🤖 l'IA peut aider

<span style="color:#388bfd">🎯 **Le but** : une V1 (MVP) **en ligne, testée et documentée**, que je sais **expliquer**, avant mon entretien de formation (objectif : 10 janvier). Puis une V2 avec connexion et IA fin février. Le CV est mis à jour au fur et à mesure, seulement avec ce qui est réellement fait.</span>

<span style="color:#d29922">💡 **Les candidatures passent avant le projet** : 4 à 5 candidatures ciblées par semaine, dès maintenant (front-end React medior d'abord). Mes 12 ans de front sont déjà mon meilleur argument ; le projet vient en plus.</span>

<span style="color:#d29922">💡 **La règle des 70/20/10** : 70 % du temps à coder et déboguer soi-même, 20 % avec l'IA, 10 % de documentation.</span>

<span style="color:#d29922">💡 **Acceptance-first** : pour chaque fonctionnalité, j'écris les critères d'acceptation, puis le test (rouge), puis le code (vert).</span>

<span style="color:#d29922">💡 **Règle anti-tutoriel** : j'écris moi-même les routes, les services et le code Prisma ; l'IA relit. Chaque semaine, 5 lignes dans un journal « ce que j'ai compris » (prépare aussi les entretiens).</span>

<span style="color:#d29922">💡 **Peu de technos, bien maîtrisées** : une fonctionnalité IA solide vaut mieux que trois fragiles. Avis croisé du 19/12 (3 avis experts sur 53 offres belges lues, ChatGPT, Gemini).</span>

| Étape | Dates | Thème |
|---|---|---|
| Semaine 0 | 4 – 6 déc. | Installation des outils ✅ |
| Semaine 1 | 7 – 13 déc. | Conception + squelette qui tourne : Docker, API `/health`, CI, déploiement ✅ |
| Pause | 14 – 27 déc. | Vacances (requêtes SQL faites avant) |
| V1 – A | 28 – 30 déc. | Base de données (Prisma) et CRUD de l'API, avec tests |
| — | 31 déc. – 1er janv. | Off |
| V1 – B | 2 – 4 janv. | Zod, erreurs, puis début du front |
| V1 – C | 5 – 10 janv. | Front React, mise en ligne → **V1 (MVP)**. Plus de nouvelle fonctionnalité après le 8 janv. : les 9 et 10 servent à la mise en ligne et au README |
| V2 | 11 janv. – fin févr. | Connexion, extraction IA des offres, OpenAPI, 1 test E2E, sécurité |
| V3 | après la V2, sans date | Agent simple, puis RAG ; options |

<span style="color:#e3893b">⚠️ **Plancher de la V1** (non négociable) : CRUD de l'API avec Zod et tests, liste + formulaire en React, en ligne, README. Si je prends du retard, on coupe dans cet ordre : TanStack Query (rester sur `fetch`) → finitions visuelles shadcn/ui → tests de composants (1 seul). On ne coupe jamais les tests de l'API ni la mise en ligne.</span>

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
| - [ ] ✋ Hébergement de la base | Choisir où vit la base en ligne (Neon ou Render : vérifier les limites de l'offre gratuite) et l'inscrire au journal |
| - [ ] ✋ Prisma | `prisma db pull` (Prisma lit la base existante), puis Prisma devient la seule source de vérité : migrations, script de données de démo (seed) |
| - [ ] ✋ Tests d'abord | Tests Supertest du CRUD à partir des critères d'acceptation (201, 400, 404) |
| - [ ] ✋ REST | CRUD des candidatures : GET, POST, PATCH, DELETE |
| - [ ] ✋ Architecture | Séparer routes / services / accès aux données |
| - [ ] ✋ Tests unitaires | Vitest sur les services (règles métier, sans base ni HTTP) |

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
| - [ ] ✋ Liste | Page liste des candidatures avec `fetch` + `useState` |
| - [ ] 🤖 IA | `relecteur-tests` propose des cas limites ; je garde ceux qui ont du sens et je les écris |

---

## V1 – C — Front React et mise en ligne (5 – 10 janv.)

<span style="color:#388bfd">🎯 Une démo complète en ligne : V1 (MVP), un seul utilisateur, sans connexion.</span>

| Bloc | Contenu |
|---|---|
| - [ ] ✋ Formulaire | Ajouter et modifier une candidature |
| - [ ] ✋ Suppression et statut | Supprimer une candidature ; changer son statut (un select suffit) |
| - [ ] ✋ États | Chargement, erreurs et liste vide gérés proprement |
| - [ ] ✋ Tests front | 1 à 3 tests de composants (Vitest + Testing Library) |
| - [ ] ✋ TanStack Query (si le temps) | Remplacer `fetch` + `useState` par `useQuery` / `useMutation` : savoir expliquer ce que ça apporte |
| - [ ] 🤖 IA | Composants d'interface répétitifs (shadcn/ui), relus par moi |
| - [ ] Render | Mettre le front en ligne (le 9 janv. au plus tard) |
| - [ ] README | Lien en ligne, GIF ou captures, architecture, installation, choix techniques, « Vitest (API compatible Jest) », et **« Comment j'utilise l'IA »** : Claude Code, hooks qui protègent les tests, revue |
| - [ ] ✋ Entraînement | Expliquer chaque partie à voix haute, sans IA ; recoder une route CRUD de mémoire en 30 minutes |
| - [ ] CV | Ajouter les compétences réellement pratiquées (voir l'antisèche) |

🧠 **Mini-test** : Server Component ou Client Component pour un bouton avec `onClick` ?
<details><summary>Réponse</summary>Client Component (`"use client"`) : l'interactivité s'exécute dans le navigateur.</details>

**Pour l'entretien (formation ou emploi)** : démo en ligne de 3 minutes, schéma de la base, une requête SQL expliquée, une route avec son test, CI au vert, une petite modification en direct sans IA. Nommer honnêtement ce qui me manque encore (back-end) et ce que la formation m'apportera.

---

## V2 — Connexion, IA et API documentée (11 janv. – fin févr.)

<span style="color:#e3893b">⚠️ La formation peut démarrer début février : si c'est le cas, la V2 avance à son rythme, sans pression de date.</span>

### Connexion et sécurité

<span style="color:#388bfd">🎯 Chaque utilisateur ne voit que ses propres candidatures.</span>

| Bloc | Contenu |
|---|---|
| - [ ] Better Auth | Inscription, connexion (email + mot de passe), session par cookie (côté API Express) |
| - [ ] ✋ Tables | Concilier les tables de Better Auth avec ma table `users` (décision au journal) |
| - [ ] ✋ Autorisation | Middleware : refuser l'accès aux candidatures d'un autre utilisateur |
| - [ ] ✋ Supertest | Tests : 401 sans connexion, 403/404 sur la candidature d'un autre |
| - [ ] Render | Tester la connexion en production (`baseURL`, `trustedOrigins`) |
| - [ ] 💡 Comprendre | Session, cookie HttpOnly, SameSite, CORS, JWT vs cookie, OAuth2 (principe), hachage du mot de passe : savoir l'expliquer |
| - [ ] ✋ Sécurité | `docs/securite.md` : l'OWASP top 10 appliqué à JobFlow |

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

### API documentée et test de bout en bout

| Bloc | Contenu |
|---|---|
| - [ ] OpenAPI | Spécification générée depuis les schémas Zod (`zod-to-openapi`) + Swagger UI sur `/docs` |
| - [ ] ✋ Contrat en CI | La CI régénère `openapi.json` et échoue s'il diffère de la version commitée |
| - [ ] ✋ Playwright | 1 parcours : connexion → ajout d'une candidature → visible dans la liste, lancé en CI |
| - [ ] ✋ ADR | Relire et réécrire avec mes mots les ADR de `docs/adr/` ; en ajouter un si une décision change |

---

## V3 — Après la V2, sans date (la recherche d'emploi passe avant)

Tout reste dans JobFlow : un seul projet, bien fini et cohérent.

| Ordre | Bloc | Contenu |
|---|---|---|
| 1 | - [ ] ✋ Agent simple | Claude avec des outils (tool use) : « relance les candidatures sans réponse depuis 10 jours », « prépare un mail de relance » |
| 2 | - [ ] ✋ RAG | pgvector + embeddings : « offres similaires », « compétences qui reviennent le plus dans mes offres » |
| 3 | - [ ] Options | Résumé profil/offre, vue kanban, connexion GitHub (OAuth2), Dockerfile de l'API construit en CI, Dependabot + CodeQL, Husky, petit déploiement AWS, optimisation (index, `EXPLAIN ANALYZE`, Lighthouse), sessions parallèles (`git worktree`), revue IA automatique des PR |

**Notions seulement, hors projet** (quelques heures chacune, pour savoir en parler en entretien) :
- **Redux** : à quoi il sert, pourquoi TanStack Query l'a remplacé pour les données du serveur.
- **Kubernetes** : pod, déploiement, service ; pourquoi Docker + CI suffisent pour JobFlow.
- **NestJS** : ce qu'il ajoute à Express (modules, injection de dépendances) ; vu en formation.

Reporté sans date : notes en Markdown, filtres, relances avancées.

---

## Antisèche — CV (seulement ce qui est fait)

> *TypeScript, React, Next.js, Node.js/Express, REST, PostgreSQL/Prisma, Vitest (Jest-compatible), Testing Library, Supertest, Docker (basics), GitHub Actions (basics), AI-assisted development (Claude Code, test guardrails)*

<span style="color:#e3893b">⚠️ « TanStack Query », « OpenAPI », « Playwright » et « LLM API integration » seulement une fois faits ; « RAG » et « AI agents » seulement après la V3.</span>

<span style="color:#d29922">💡 Jira et Confluence : à mettre dans l'expérience professionnelle si je les ai utilisés en entreprise, pas dans ce projet.</span>

<span style="color:#f85149">❌ Écartés du projet (décision du 19/12, voir le journal) : Angular, Vue, Redux, NestJS (après Express), back-end Python/Java/.NET, MongoDB, GraphQL, gRPC, Kubernetes, microservices, Redis, LangChain/CrewAI, React Native. AWS seulement en option.</span>
