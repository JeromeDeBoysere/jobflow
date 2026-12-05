# Décisions d'architecture (ADR)

Un ADR = une décision importante, courte (une page max), datée, jamais réécrite : si on change d'avis, on écrit un nouvel ADR qui remplace l'ancien.

| N° | Décision | Statut |
|---|---|---|
| [0001](0001-express-avant-nestjs.md) | Express plutôt que NestJS pour l'API | Acceptée |
| [0002](0002-meme-origine-via-proxy-next.md) | Front et API sur la même origine via le proxy Next | Acceptée |
| [0003](0003-tests-proteges-contre-les-agents.md) | Tests écrits d'abord et protégés contre les agents IA | Acceptée |

## Modèle

```markdown
# NNNN — Titre

- Date : AAAA-MM-JJ
- Statut : proposée | acceptée | remplacée par NNNN

## Contexte
Quel problème ? Quelles contraintes ?

## Décision
Ce qu'on fait.

## Alternatives écartées
Ce qu'on ne fait pas, et pourquoi.

## Conséquences
Ce que ça implique (positif et négatif).
```
