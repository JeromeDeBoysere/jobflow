# Cahier des charges — JobFlow

<span style="color:#388bfd">🎯 Une application pour suivre ses candidatures et analyser les offres d'emploi avec l'IA.</span>

## Fonctionnalités

| # | Fonctionnalité | Priorité |
|---|---|---|
| 1 | Inscription, connexion, déconnexion | V2 |
| 2 | Ajouter, modifier, supprimer une candidature, changer son statut | V1 (MVP, janvier) |
| 3 | Kanban par statut : à envoyer, envoyée, entretien, offre, refus | V3 (en V1 : liste + statut) |
| 4 | Relances : date de relance, liste « à relancer » | Après la V2 |
| 5 | IA : coller une offre → extraction structurée (titre, entreprise, compétences, lieu), validée par l'utilisateur | V2 |
| 6 | Notes par candidature (texte, Markdown) | Après le MVP |
| 7 | Filtres : statut, entreprise, date | Après le MVP |
| 8 | IA : agent qui propose les relances (tool use) | V3 |
| 9 | IA : recherche d'offres similaires (RAG, pgvector) | V3 |
| 10 | IA : résumé « mon profil face à cette offre » | V3 (option) |

## Exigences techniques

- API REST documentée par un contrat **OpenAPI** (V2) (généré depuis Zod), consultable sur `/docs`.
- Chaque fonctionnalité a des **critères d'acceptation** dans son issue GitHub, traduits en tests avant le code.
- CI verte obligatoire avant toute fusion.
- Application en ligne (Render) dès la semaine 1.
- V1 (MVP) : un seul utilisateur, sans connexion ; la connexion arrive en V2.

## Exemple de critères d'acceptation

> **Issue** : « En tant que candidat, je veux ajouter une candidature afin de la suivre. »
> - Étant connecté, quand j'envoie un poste et une entreprise valides, alors je reçois 201 et la candidature a le statut « à envoyer ».
> - Quand le poste est vide, alors je reçois 400 avec un message clair.
> - Sans être connecté, alors je reçois 401.

## Règles métier (ajout d'une candidature)

- Entreprise, poste et statut sont obligatoires ; l'adresse de l'offre est facultative.
- Même entreprise et même poste qu'une candidature de moins d'1 mois : avertissement, puis choix d'enregistrer ou d'annuler.
- Au passage au statut « envoyée » : date d'envoi proposée = aujourd'hui ; relance = date d'envoi + 1 mois ; les deux sont modifiables.

## Hors périmètre (pour l'instant)

Envoi d'e-mails, application mobile, multi-langue, import LinkedIn.

## Modèle de données (première ébauche, à affiner en semaine 1)

| Table | Champs principaux |
|---|---|
| `users` | id, email, nom (gérée en partie par Better Auth) |
| `companies` | id, user_id, nom, site, ville |
| `applications` | id, user_id, company_id, poste, statut, date_envoi, date_relance, url_offre |
| `notes` | id, application_id, contenu, créée_le |
| `job_offers` | id, user_id, texte_brut, données_extraites (JSON), validée |

✋ **À faire en semaine 1** : vérifier ce modèle, ajouter les contraintes (clés étrangères, NOT NULL) et écrire le SQL à la main.
