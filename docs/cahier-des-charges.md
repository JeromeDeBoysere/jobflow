# Cahier des charges — JobFlow

<span style="color:#388bfd">🎯 Une application pour suivre ses candidatures et analyser les offres d'emploi avec l'IA.</span>

## Fonctionnalités (MVP)

| # | Fonctionnalité | Priorité |
|---|---|---|
| 1 | Inscription, connexion, déconnexion | Haute |
| 2 | Ajouter, modifier, supprimer une candidature | Haute |
| 3 | Kanban par statut : à envoyer, envoyée, entretien, offre, refus | Haute |
| 4 | Relances : date de relance, liste « à relancer » | Moyenne |
| 5 | Notes par candidature (texte, Markdown) | Moyenne |
| 6 | Filtres : statut, entreprise, date | Moyenne |
| 7 | IA : coller une offre → extraction structurée (titre, entreprise, compétences, lieu) | Haute (semaine 7) |
| 8 | IA : comparaison des compétences de l'offre avec mon profil, validée par l'utilisateur | Moyenne |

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
