-- PÉRIMÉ (29/12/2026) : la structure de la base vient maintenant des migrations Prisma.
-- Source de vérité : apps/api/prisma/schema.prisma et apps/api/prisma/migrations/.
-- Différence : les statuts sont un enum en anglais (to_apply, applied…), plus un CHECK en français.
CREATE TABLE users (
  id         UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  email      TEXT NOT NULL UNIQUE,
  name       TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE companies (
  id         UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id    UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  name       TEXT NOT NULL,
  website    TEXT,
  city       TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE applications (
  id           UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id      UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  company_id   UUID NOT NULL REFERENCES companies(id) ON DELETE CASCADE,
  position     TEXT NOT NULL,
  status       TEXT NOT NULL DEFAULT 'envoyee'
               CHECK (status IN ('a_envoyer', 'envoyee', 'entretien', 'offre', 'refus')),
  job_url      TEXT,
  sent_at      DATE,
  follow_up_at DATE,
  created_at   TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE notes (
  id             UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  application_id UUID NOT NULL REFERENCES applications(id) ON DELETE CASCADE,
  content        TEXT NOT NULL,
  created_at     TIMESTAMPTZ NOT NULL DEFAULT now()
);
