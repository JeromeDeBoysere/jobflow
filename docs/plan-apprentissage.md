# Plan d'apprentissage — décembre 2026 à janvier 2027

**Légende** : <span style="color:#388bfd">🎯 idée</span> · <span style="color:#a371f7">👉 je veux…</span> · <span style="color:#2ea043">✅ correct</span> · <span style="color:#f85149">❌ faux</span> · <span style="color:#e3893b">⚠️ piège</span> · <span style="color:#d29922">💡 pourquoi</span> · ✋ je code moi-même · 🤖 l'IA peut aider · 📚 rattrapage

<span style="color:#388bfd">🎯 **Deux échéances** : au **31 décembre**, une version qui fonctionne et qui se montre ; au **31 janvier**, une application complète, en ligne.</span>

<span style="color:#d29922">💡 **La règle des 70/20/10** : 70 % du temps à coder et déboguer soi-même, 20 % avec l'IA, 10 % de documentation.</span>

| Semaine | Dates | Thème | Échéance |
|---|---|---|---|
| 0 | 3 – 4 déc. | Installation des outils ✅ | |
| 1 | 4 – 13 déc. | Conception, SQL, bases de TypeScript | |
| 2 | 14 – 20 déc. | PostgreSQL, Prisma, API Express | |
| 3 | 21 – 27 déc. | API testée, première page Next.js | |
| 4 | 28 – 31 déc. | Docker, CI, README, CV | 🏁 **version 0.1** |
| 5 | 4 – 10 janv. | Authentification et autorisations | |
| 6 | 11 – 17 janv. | Interface complète, Vitest | |
| 7 | 18 – 24 janv. | Déploiement, Playwright | |
| 8 | 25 – 31 janv. | Fonctionnalité IA, entraînement | 🏁 **version 1.0** |

<span style="color:#e3893b">⚠️ Rythme supposé : environ 30 à 35 h par semaine, moins pendant les fêtes. À ajuster dès la fin de la semaine 1.</span>

<span style="color:#e3893b">⚠️ **En cas de retard, retirer dans cet ordre** : GitHub Actions, puis Docker Compose, puis le style de la page. Jamais la compréhension de l'API.</span>

---

## Semaine 0 — Installation ✅

- [x] Docker Desktop (testé avec `hello-world`)
- [x] VS Code + extensions : ESLint, Prettier, Prisma, Claude Code
- [x] Compte GitHub : dépôt `jobflow` (public, pour le portfolio)
- [x] Jira et Confluence Free
- [x] Node.js 24 et pnpm

---

## Semaine 1 — Conception, SQL, TypeScript (4 – 13 déc.)

<span style="color:#388bfd">🎯 Penser l'application et remettre à niveau les bases.</span>

| Bloc | Contenu |
|---|---|
| - [x] ✋ Jira | Projet Scrum : epics, user stories, tableau |
| - [x] ✋ Jira | 3 requêtes JQL |
| - [ ] ✋ Jira | 10 user stories avec « En tant que…, je veux…, afin de… » |
| - [ ] ✋ Confluence | Page « Architecture » + page « Décisions » |
| - [ ] ✋ Conception | Modèle de données : tables, relations, cardinalités |
| - [ ] ✋ SQL | `CREATE TABLE` de chaque table (clés, `NOT NULL`, `UNIQUE`, `ON DELETE`) |
| - [ ] 📚 SQL | `GROUP BY` / `HAVING`, sous-requêtes : 10 requêtes dans `docs/requetes.sql` |
| - [ ] 📚 TypeScript | Types, interfaces, unions, génériques simples, `async` / `await` |
| - [ ] 📚 Git | Branche, pull request, résolution d'un conflit |
| - [ ] 📚 HTTP | Méthodes, codes de réponse, JSON, REST |

**Livrable** : Jira et Confluence à jour, `docs/modele-donnees.sql`, `docs/requetes.sql`.

<span style="color:#d29922">💡 Les parcours Atlassian University deviennent facultatifs.</span>

---

## Semaine 2 — PostgreSQL, Prisma, API (14 – 20 déc.)

<span style="color:#388bfd">🎯 Une API qui lit et écrit dans la base.</span>

| Bloc | Contenu |
|---|---|
| - [ ] Docker | Lancer PostgreSQL dans un conteneur (`docker run`) |
| - [ ] ✋ Prisma | `schema.prisma`, migrations, données de test (seed) |
| - [ ] ✋ Express | `apps/api` : serveur et route `GET /health` |
| - [ ] ✋ REST | CRUD des candidatures et des entreprises |
| - [ ] ✋ Zod | Valider les données reçues (400 si invalide) |
| - [ ] 🤖 IA | Relire le schéma : index, contraintes, noms |

**Livrable** : API CRUD utilisable depuis un client HTTP.

---

## Semaine 3 — Tests et première page (21 – 27 déc.)

<span style="color:#388bfd">🎯 Prouver que l'API marche, puis la rendre visible.</span>

| Bloc | Contenu |
|---|---|
| - [ ] ✋ Erreurs | Middleware d'erreurs (400, 404, 500) |
| - [ ] ✋ Jest + Supertest | 5 tests écrits à la main |
| - [ ] ✋ Next.js | `apps/web` : liste des candidatures par statut |
| - [ ] ✋ Formulaire | Ajouter une candidature, afficher les erreurs |
| - [ ] 🤖 IA | Style et composants répétitifs ; cas limites des tests, relus par moi |

**Livrable** : ajouter une candidature à l'écran et la voir enregistrée.

---

## Semaine 4 — Version 0.1 (28 – 31 déc.)

<span style="color:#388bfd">🎯 Emballer, montrer, mettre le CV à jour.</span>

| Bloc | Contenu |
|---|---|
| - [ ] ✋ Docker | `docker-compose.yml` : API + PostgreSQL |
| - [ ] ✋ GitHub Actions | Tests lancés à chaque pull request |
| - [ ] README | Captures d'écran, architecture, installation, choix techniques |
| - [ ] ✋ Oral | Expliquer le trajet d'une candidature, sans IA |
| - [ ] CV | Mettre à jour (voir l'antisèche) |

---

## Semaine 5 — Authentification (4 – 10 janv.)

| Bloc | Contenu |
|---|---|
| - [ ] Better Auth | Inscription, connexion, session par cookie |
| - [ ] ✋ Autorisation | Refuser l'accès aux candidatures d'un autre utilisateur |
| - [ ] ✋ Supertest | Tests 401, 403, 404 |
| - [ ] 💡 Comprendre | Session, cookie HttpOnly, hachage du mot de passe |

<span style="color:#e3893b">⚠️ Ne jamais écrire son propre système de chiffrement des mots de passe.</span>

---

## Semaine 6 — Interface complète (11 – 17 janv.)

| Bloc | Contenu |
|---|---|
| - [ ] ✋ Next.js | Pages connexion, kanban, détail |
| - [ ] ✋ Données | Chargement, erreurs, modification et suppression |
| - [ ] ✋ Relances et notes | Liste « à relancer », notes, filtres |
| - [ ] ✋ Vitest | 3 tests de composants ou de fonctions |
| - [ ] 🤖 IA | Composants répétitifs (shadcn/ui) |

<span style="color:#e3893b">⚠️ Les données passent par l'API Express, pas par les routes API de Next.js.</span>

---

## Semaine 7 — Mise en ligne (18 – 24 janv.)

| Bloc | Contenu |
|---|---|
| - [ ] ✋ Docker | `Dockerfile` de l'API |
| - [ ] Render | API, base et front en ligne |
| - [ ] ✋ Playwright | 1 parcours : connexion → ajout → visible dans le kanban |

---

## Semaine 8 — IA et entraînement (25 – 31 janv.)

| Bloc | Contenu |
|---|---|
| - [ ] ✋ Prompt | Prompt et schéma JSON attendu |
| - [ ] Route API | `POST /job-offers/extract` |
| - [ ] ✋ Validation | Vérifier la réponse avec Zod ; validation humaine à l'écran |
| - [ ] ✋ Tests | LLM simulé : aucun appel réel dans les tests |
| - [ ] ✋ Défi | Recoder une route CRUD de mémoire en 30 minutes |

<span style="color:#e3893b">⚠️ La clé de l'API LLM va dans `.env`, jamais dans le code ni sur GitHub.</span>

---

## Antisèche — CV (seulement ce qui peut s'expliquer)

| Quand | À ajouter |
|---|---|
| Maintenant | Front-end (10 ans et plus, à mettre en tête) · préformation développeur Python (25 jours) · Python (bases) · SQL / PostgreSQL (requêtes, jointures) · programmation orientée objet et modélisation de données (notions) |
| 31 décembre | TypeScript · Node.js · Express · API REST · Prisma · Zod · Next.js (bases) · Jest · Docker (bases) · GitHub Actions (bases) · Jira / Confluence |
| 31 janvier | Authentification · Vitest · Playwright · déploiement · intégration d'une API LLM |

<span style="color:#f85149">❌ Pas avant pratique réelle : NestJS, Angular, Kubernetes, microservices, RAG.</span>
