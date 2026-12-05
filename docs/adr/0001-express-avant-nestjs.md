# 0001 — Express plutôt que NestJS pour l'API

- Date : 2026-12-03
- Statut : acceptée

## Contexte
Je débute en back-end. Les offres belges citent souvent NestJS, mais aussi Express. La formation de février couvre Node/Express.

## Décision
API en Express + TypeScript, avec Zod pour la validation et une organisation en couches (routes → services → accès aux données via Prisma).

## Alternatives écartées
- **NestJS** : cache les mécanismes de base (middlewares, routage, gestion d'erreurs) derrière des décorateurs ; à apprendre ensuite.
- **Routes API de Next.js** : mélangerait front et back ; je veux une vraie API séparée.

## Conséquences
- Je comprends et j'écris moi-même chaque middleware.
- Plus de code d'organisation à écrire qu'avec NestJS.
