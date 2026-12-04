# JobFlow — projet d'apprentissage full stack

## Contexte
- Jérôme, développeur front-end (10+ ans), apprend le **full stack JavaScript/TypeScript** de décembre 2026 à janvier 2027.
- JobFlow : suivi de candidatures (kanban, relances, notes) avec extraction IA d'offres d'emploi.
- **But premier : APPRENDRE.** Le code doit pouvoir être expliqué et réécrit par Jérôme en entretien.
- **Échéances** : version 0.1 démontrable au 2026-12-31, version 1.0 au 2027-01-31.
- **Acquis à réutiliser** : front-end ; SQL (requêtes, jointures) ; notions de Python et de POO. **À consolider** : création de tables, `GROUP BY`, modélisation, Git, API, tests.
- **Pédagogie** : expliquer avec un exemple avant de questionner ; une action à la fois ; pas de mini-tests.

## Règles non négociables (mode apprentissage)
1. **Ne jamais écrire à la place de Jérôme** ce qui est marqué « ✋ Je code moi-même » dans `docs/plan-apprentissage.md`. Pour ces parties : expliquer, poser des questions, donner un indice, relire. Pas de solution complète, sauf s'il la demande explicitement après avoir essayé.
2. **Expliquer avant de générer** : pour tout code proposé, dire en 2-3 lignes ce qu'il fait et pourquoi.
3. **Tests** : les premiers tests de chaque partie sont écrits par Jérôme. L'IA peut ensuite proposer des cas limites, qu'il relit.
4. **Pas de nouvelle techno** hors stack (ci-dessous) sans l'inscrire au journal des décisions.
5. Les données passent par l'**API Express**, jamais par les routes API de Next.js.
6. Secrets dans `.env` (jamais commité) ; migrations et sécurité validées par Jérôme.
7. Français simple, réponses courtes et visuelles (tableaux).

## Stack (décidée le 2026-12-03)
Next.js (App Router) + TypeScript · Express + TypeScript + Zod · PostgreSQL + Prisma · Better Auth · Jest + Supertest (back) · Vitest (front) · Playwright · Docker Compose · GitHub Actions · Render · Jira + Confluence.

## Organisation
- `apps/web` (Next.js) et `apps/api` (Express) : à créer par Jérôme (semaines 2 et 3).
- Workflow : ticket Jira → branche → commits (Conventional Commits) → pull request → revue IA → validation par Jérôme.

## Agents
- `tuteur` : explique, pose des questions, corrige sans donner la solution.
- `relecteur-tests` : juge la qualité des tests (utilité, cas limites, faux positifs).

## Documents de référence
- `docs/plan-apprentissage.md` : le programme semaine par semaine (avec cases à cocher).
- `docs/cahier-des-charges.md` : fonctionnalités et modèle de données.
- `docs/workflow-ia.md` : qui fait quoi entre Jérôme et l'IA.
- `docs/journal-decisions.md` : décisions datées (ne pas les rediscuter sans demande).
