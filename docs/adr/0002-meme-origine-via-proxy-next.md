# 0002 — Front et API sur la même origine via le proxy Next

- Date : 2026-12-05
- Statut : acceptée

## Contexte
Le front (Next.js) et l'API (Express) sont deux services Render. `onrender.com` est sur la Public Suffix List : pour le navigateur, `xxx-web.onrender.com` et `xxx-api.onrender.com` sont deux **sites** différents. Le cookie de session Better Auth posé par l'API serait traité comme un cookie tiers et souvent bloqué.

## Décision
Le navigateur ne parle qu'au front. Next.js redirige `/api/*` vers l'API Express avec `rewrites` (proxy sans logique). Le cookie est donc posé sur la même origine.

## Alternatives écartées
- **Cookies `SameSite=None` + CORS avec credentials** : fragile, bloqué par plusieurs navigateurs.
- **Domaine personnel** (`app.` et `api.` sur le même domaine) : fonctionne, mais coûte un domaine ; possible plus tard.

## Conséquences
- Pas de CORS à configurer en production.
- Une requête passe par deux services : légère latence en plus.
