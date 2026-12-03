# Plan d'apprentissage — décembre 2026 à janvier 2027

**Légende** : <span style="color:#388bfd">🎯 idée</span> · <span style="color:#a371f7">👉 je veux…</span> · <span style="color:#2ea043">✅ correct</span> · <span style="color:#f85149">❌ faux</span> · <span style="color:#e3893b">⚠️ piège</span> · <span style="color:#d29922">💡 pourquoi</span> · 🧠 mini-test · ✋ je code moi-même · 🤖 l'IA peut aider

<span style="color:#388bfd">🎯 **Le but** : fin janvier, savoir construire, tester, déployer **et expliquer** une application full stack, avec l'IA comme assistante.</span>

<span style="color:#d29922">💡 **La règle des 70/20/10** : 70 % du temps à coder et déboguer soi-même, 20 % avec l'IA, 10 % de documentation.</span>

| Semaine | Dates | Thème |
|---|---|---|
| 0 | 4 – 6 déc. | Installation des outils |
| 1 | 7 – 13 déc. | Jira, Confluence, cahier des charges, modèle de données |
| 2 | 14 – 20 déc. | SQL, PostgreSQL, Prisma |
| 3 | 21 – 27 déc. | API Express + TypeScript, premiers tests Jest |
| 4 | 28 déc. – 3 janv. | Authentification, autorisations, tests d'API |
| 5 | 4 – 10 janv. | Front-end Next.js, tests Vitest |
| 6 | 11 – 17 janv. | Docker, GitHub Actions, déploiement, Playwright |
| 7 | 18 – 24 janv. | Fonctionnalité IA (extraction d'offres) |
| 8 | 25 – 31 janv. | Finitions, démo, entretien, CV |

<span style="color:#e3893b">⚠️ Fêtes de fin d'année : les semaines 3 et 4 peuvent être allégées. Mieux vaut décaler d'une semaine que bâcler.</span>

---

## Semaine 0 — Installation (4 – 6 déc.)

<span style="color:#388bfd">🎯 Avoir tous les outils prêts avant de coder.</span>

- [ ] Docker Desktop (pas encore installé sur le PC)
- [ ] VS Code + extensions : ESLint, Prettier, Prisma, Claude Code
- [ ] Compte GitHub : créer le dépôt `jobflow` (public, pour le portfolio)
- [ ] Jira et Confluence Free (atlassian.com, gratuit jusqu'à 10 utilisateurs)
- [ ] Node.js 24 ✅ et pnpm ✅ déjà installés

---

## Semaine 1 — Organisation et conception (7 – 13 déc.)

<span style="color:#388bfd">🎯 Penser l'application avant de la coder, comme en entreprise.</span>

| Bloc (≤ 15 min à 1 h) | Contenu |
|---|---|
| - [ ] Atlassian University | Parcours gratuits « Jira Fundamentals » et « Confluence Fundamentals » |
| - [ ] ✋ Jira | Projet « JobFlow » en Scrum : epics, user stories, tableau kanban |
| - [ ] ✋ Jira | Écrire 10 user stories (« En tant que…, je veux…, afin de… ») |
| - [ ] ✋ Jira | 3 requêtes JQL (ex. tickets « En cours » de priorité haute) |
| - [ ] ✋ Confluence | Page « Architecture » + page « Décisions » |
| - [ ] ✋ Conception | Dessiner le modèle de données (tables, relations) sur papier |
| - [ ] ✋ SQL | Écrire le `CREATE TABLE` de chaque table à la main |

**Livrable** : tableau Jira rempli, pages Confluence, `docs/modele-donnees.sql`.

🧠 **Mini-test** : quelle différence entre une *epic* et une *user story* ?
<details><summary>Réponse</summary>Une epic est un grand objectif (ex. « Gérer mes candidatures »). Une user story est une petite fonctionnalité livrable qui en fait partie (ex. « Ajouter une candidature »).</details>

---

## Semaine 2 — SQL, PostgreSQL, Prisma (14 – 20 déc.)

<span style="color:#388bfd">🎯 Comprendre la base de données avant de laisser un ORM la cacher.</span>

| Bloc | Contenu |
|---|---|
| - [ ] Docker | Lancer PostgreSQL dans un conteneur (`docker run`) |
| - [ ] ✋ SQL | 10 requêtes à la main : SELECT, WHERE, JOIN, GROUP BY, ORDER BY |
| - [ ] ✋ Prisma | Écrire `schema.prisma` (traduction du modèle de la semaine 1) |
| - [ ] Prisma | Migrations (`prisma migrate dev`) et script de données de test (seed) |
| - [ ] 🤖 IA | Relire le schéma : index manquants, contraintes, noms |

**Livrable** : base créée par migration, données de test, fichier `docs/requetes.sql`.

🧠 **Mini-test** : pourquoi un `JOIN` entre `applications` et `companies` ?
<details><summary>Réponse</summary>Pour récupérer en une seule requête chaque candidature avec le nom de son entreprise, stocké dans une autre table.</details>

---

## Semaine 3 — API Express + premiers tests (21 – 27 déc.)

<span style="color:#388bfd">🎯 Construire le serveur qui reçoit les demandes et parle à la base.</span>

| Bloc | Contenu |
|---|---|
| - [ ] ✋ Express | Créer `apps/api` : serveur, première route `GET /health` |
| - [ ] ✋ REST | CRUD des candidatures : GET, POST, PATCH, DELETE |
| - [ ] ✋ Zod | Valider les données reçues (400 si invalide) |
| - [ ] ✋ Erreurs | Middleware d'erreurs (codes 400, 404, 500) |
| - [ ] ✋ Jest | 5 tests unitaires écrits à la main (ex. calcul « à relancer ») |
| - [ ] 🤖 IA | Proposer des cas limites ; je relis et je garde ceux qui ont du sens |

**Livrable** : API CRUD testée, accessible avec Postman.

🧠 **Mini-test** : quel code HTTP renvoyer quand on crée une candidature avec succès ?
<details><summary>Réponse</summary>201 Created.</details>

---

## Semaine 4 — Authentification et tests d'API (28 déc. – 3 janv.)

<span style="color:#388bfd">🎯 Chaque utilisateur ne voit que ses propres candidatures.</span>

| Bloc | Contenu |
|---|---|
| - [ ] Better Auth | Inscription, connexion, session par cookie |
| - [ ] ✋ Autorisation | Middleware : refuser l'accès aux candidatures d'un autre utilisateur |
| - [ ] ✋ Supertest | 5 tests d'API (ex. 401 sans connexion, 404 si inconnu) |
| - [ ] 💡 Comprendre | Session, cookie HttpOnly, hachage du mot de passe : savoir l'expliquer |

<span style="color:#e3893b">⚠️ Ne jamais écrire son propre système de chiffrement des mots de passe.</span>

🧠 **Mini-test** : différence entre 401 et 403 ?
<details><summary>Réponse</summary>401 : pas connecté. 403 : connecté, mais pas autorisé à accéder à cette ressource.</details>

---

## Semaine 5 — Front-end Next.js (4 – 10 janv.)

<span style="color:#388bfd">🎯 L'interface qui consomme votre API Express.</span>

| Bloc | Contenu |
|---|---|
| - [ ] ✋ Next.js | Créer `apps/web` (App Router) ; pages : connexion, kanban, détail |
| - [ ] ✋ Données | Appeler l'API Express (`fetch`), gérer chargement et erreurs |
| - [ ] ✋ Formulaires | Ajouter / modifier une candidature, validation côté client |
| - [ ] 🤖 IA | Composants d'interface répétitifs (shadcn/ui) |
| - [ ] ✋ Vitest | 3 tests de composants ou de fonctions utilitaires |

<span style="color:#e3893b">⚠️ Les données passent par l'API Express, pas par les routes API de Next.js.</span>

🧠 **Mini-test** : Server Component ou Client Component pour un bouton avec `onClick` ?
<details><summary>Réponse</summary>Client Component (`"use client"`) : l'interactivité s'exécute dans le navigateur.</details>

---

## Semaine 6 — Docker, CI/CD, déploiement, E2E (11 – 17 janv.)

<span style="color:#388bfd">🎯 L'application tourne partout, se teste seule et est en ligne.</span>

| Bloc | Contenu |
|---|---|
| - [ ] ✋ Docker | `Dockerfile` de l'API + `docker-compose.yml` (API + PostgreSQL) |
| - [ ] ✋ GitHub Actions | Pipeline : lint + tests à chaque pull request |
| - [ ] Render | Mise en ligne de l'API, de la base et du front |
| - [ ] ✋ Playwright | 1 parcours : connexion → ajout d'une candidature → visible dans le kanban |

🧠 **Mini-test** : à quoi sert `docker-compose` ?
<details><summary>Réponse</summary>À lancer ensemble plusieurs conteneurs (ex. API + base de données) avec une seule commande.</details>

---

## Semaine 7 — Fonctionnalité IA (18 – 24 janv.)

<span style="color:#388bfd">🎯 Coller une offre d'emploi → l'IA extrait les compétences et les compare à mon profil.</span>

| Bloc | Contenu |
|---|---|
| - [ ] ✋ Prompt | Écrire le prompt et le **schéma JSON** attendu (titre, entreprise, compétences…) |
| - [ ] Route API | `POST /job-offers/extract` : appel au LLM, réponse structurée |
| - [ ] ✋ Validation | Vérifier la réponse avec Zod ; gérer les erreurs du LLM |
| - [ ] ✋ Interface | Écran de **validation humaine** avant enregistrement |
| - [ ] ✋ Tests | Tester avec un LLM simulé (mock) : pas d'appel réel dans les tests |

<span style="color:#e3893b">⚠️ La clé de l'API LLM va dans `.env`, jamais dans le code ni sur GitHub.</span>

---

## Semaine 8 — Finitions et préparation (25 – 31 janv.)

| Bloc | Contenu |
|---|---|
| - [ ] README | Captures d'écran, architecture, installation, choix techniques |
| - [ ] ✋ Entraînement | Expliquer chaque partie à voix haute, sans IA |
| - [ ] ✋ Défi | Recoder une route CRUD complète de mémoire, en 30 minutes |
| - [ ] CV | Ajouter les compétences réellement pratiquées (voir ci-dessous) |

---

## Antisèche — CV fin janvier (seulement si le projet est fait)

> *TypeScript, React, Next.js, Node.js, Express, REST APIs, PostgreSQL, Prisma, Jest, Vitest (basics), Playwright (basics), Docker (basics), GitHub Actions (basics), Jira, Confluence, LLM API integration*

<span style="color:#f85149">❌ Pas avant pratique réelle : NestJS, Angular, Kubernetes, microservices, RAG.</span>
