-- PÉRIMÉ (29/12/2026) : la structure de la base vient maintenant des migrations Prisma.
-- Source de vérité : apps/api/prisma/schema.prisma et apps/api/prisma/migrations/.
-- Différence : les statuts sont un enum en anglais (to_apply, applied…), plus un CHECK en français.

-- Données de test pour s'entraîner en SQL (semaine 2).
-- À charger après docs/modele-donnees.sql. Les id sont fixés à la main pour rester lisibles.

INSERT INTO users (id, email, name) VALUES
  ('00000000-0000-0000-0000-000000000001', 'jerome@example.com', 'Jérôme');

INSERT INTO companies (id, user_id, name, website, city) VALUES
  ('00000000-0000-0000-0000-0000000000c1', '00000000-0000-0000-0000-000000000001', 'Acme',    'https://acme.example',    'Paris'),
  ('00000000-0000-0000-0000-0000000000c2', '00000000-0000-0000-0000-000000000001', 'Globex',  'https://globex.example',  'Lyon'),
  ('00000000-0000-0000-0000-0000000000c3', '00000000-0000-0000-0000-000000000001', 'Initech', 'https://initech.example', 'Nantes');

INSERT INTO applications (id, user_id, company_id, position, status, sent_at, follow_up_at) VALUES
  ('00000000-0000-0000-0000-0000000000a1', '00000000-0000-0000-0000-000000000001', '00000000-0000-0000-0000-0000000000c1', 'Développeur front-end',   'envoyee',   CURRENT_DATE - 10, CURRENT_DATE - 3),
  ('00000000-0000-0000-0000-0000000000a2', '00000000-0000-0000-0000-000000000001', '00000000-0000-0000-0000-0000000000c1', 'Développeur full stack',  'entretien', CURRENT_DATE - 20, NULL),
  ('00000000-0000-0000-0000-0000000000a3', '00000000-0000-0000-0000-000000000001', '00000000-0000-0000-0000-0000000000c2', 'Développeur React',       'envoyee',   CURRENT_DATE - 2,  CURRENT_DATE + 5),
  ('00000000-0000-0000-0000-0000000000a4', '00000000-0000-0000-0000-000000000001', '00000000-0000-0000-0000-0000000000c2', 'Développeur TypeScript',  'refus',     CURRENT_DATE - 30, CURRENT_DATE - 10),
  ('00000000-0000-0000-0000-0000000000a5', '00000000-0000-0000-0000-000000000001', '00000000-0000-0000-0000-0000000000c3', 'Développeur Node.js',     'a_envoyer', NULL,              CURRENT_DATE),
  ('00000000-0000-0000-0000-0000000000a6', '00000000-0000-0000-0000-000000000001', '00000000-0000-0000-0000-0000000000c1', 'Lead front-end',         'offre',     CURRENT_DATE - 15, NULL);

INSERT INTO notes (application_id, content) VALUES
  ('00000000-0000-0000-0000-0000000000a1', 'Candidature envoyée via le site de l''entreprise'),
  ('00000000-0000-0000-0000-0000000000a1', 'Contact RH : prénom à retrouver'),
  ('00000000-0000-0000-0000-0000000000a2', 'Entretien technique prévu la semaine prochaine'),
  ('00000000-0000-0000-0000-0000000000a4', 'Refus reçu par mail');
