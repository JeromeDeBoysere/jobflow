# Journal des décisions

| Date | Décision | Raison |
|---|---|---|
| 2026-12-03 | Voie full stack JS/TS d'abord ; intégration IA ensuite | Ajout immédiat au CV ; formation Full Stack JS en février 2027 |
| 2026-12-03 | Next.js (App Router) pour le front | Très demandé dans les offres ; déjà touché dans un projet perso |
| 2026-12-03 | Express (et non NestJS) pour l'API | Comprendre les bases (middlewares, routes) ; NestJS vu en formation |
| 2026-12-03 | Données uniquement via l'API Express | Apprendre vraiment le back-end |
| 2026-12-03 | PostgreSQL + Prisma, SQL écrit d'abord à la main | Comprendre la base avant l'ORM |
| 2026-12-03 | Better Auth plutôt qu'un système maison | Sécurité ; apprendre sessions et cookies sans réinventer |
| 2026-12-03 | Jest + Supertest (back), Vitest (front), Playwright (E2E) | Couvrir les mots-clés des offres en pratique réelle |
| 2026-12-03 | Projet « JobFlow » (suivi de candidatures) | Usage réel au quotidien ; compris en 5 secondes par un recruteur |
| 2026-12-05 | Plan ramené à 4 semaines (MVP au 3 janvier), IA produit en bonus (4 – 10 janv.) | CV à jour au 1er janvier ; 8 semaines irréalistes pour un premier back-end |
| 2026-12-05 | GitHub Issues + Projects à la place de Jira et Confluence | Visible par les recruteurs dans le dépôt public ; Jira s'apprend en un jour en entreprise |
| 2026-12-05 | Vitest + Supertest partout (plus de Jest) | Un seul outil ; API compatible Jest ; plus rapide avec TypeScript |
| 2026-12-05 | OpenAPI généré depuis Zod (`zod-to-openapi`) + Swagger UI, vérifié en CI | Demandé par les offres ; contrat API explicite |
| 2026-12-05 | Docker Compose, CI et déploiement dès la semaine 1 | Régler l'infrastructure sur une petite application |
| 2026-12-05 | Acceptance-first + hooks Claude Code qui protègent les tests | Les offres « agentic » demandent d'empêcher les agents d'affaiblir les tests |
| 2026-12-05 | Front et API sur la même origine via le proxy `rewrites` de Next | `onrender.com` est sur la Public Suffix List : sinon les cookies de session ne passent pas |
| 2026-12-05 | Décisions d'architecture importantes en ADR (`docs/adr/`) | Les offres demandent des « recorded decisions » ; ce journal reste le résumé |
| 2026-12-05 | Écartés pour ce projet : Kubernetes, FastAPI, NoSQL, React Native, NestJS, AWS/Azure | Avis croisé Claude / ChatGPT / Gemini : diluerait le MVP ; NestJS et MongoDB en formation (février) |
| 2026-12-08 | Husky + lint-staged (hook pre-commit) en semaine 2, pas avant | Rien à vérifier tant qu'il n'y a pas de code ; la CI couvre déjà l'essentiel. En semaine 2, il attrape les erreurs avant même le commit |

Débat ChatGPT / Gemini / Claude du 3 décembre 2026 à l'origine de ces choix.
Révision du 5 décembre 2026 : nouvel avis croisé ChatGPT / Gemini / Claude, avec recherche d'offres belges récentes.
