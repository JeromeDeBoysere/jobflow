-- 1. Toutes les candidatures avec le nom de leur entreprise (JOIN)
SELECT a.position, a.status, c.name
FROM applications a
JOIN companies c
ON c.id = a.company_id;

-- 2. Candidatures « envoyee » depuis plus de 7 jours (WHERE + date)
SELECT a.status, a.position
FROM applications a
WHERE a.sent_at < CURRENT_DATE - interval '7 days' AND a.status = 'envoyee';

-- 3. Nombre de candidatures par statut (GROUP BY)
SELECT count(status) as nombre, status
FROM applications
GROUP BY status;

-- 4. Nombre de candidatures par entreprise (JOIN + GROUP BY)
SELECT c.name, count(a.id)
FROM companies c
JOIN applications a
ON a.company_id = c.id
GROUP BY c.name;

-- 5. Entreprises avec au moins 2 candidatures (HAVING)
SELECT c.name, count(a.id)
FROM companies c
JOIN applications a
ON a.company_id = c.id
GROUP BY c.name
HAVING count(a.id) >= 2;

-- 6. Candidatures sans aucune note (LEFT JOIN + IS NULL)
SELECT a.position, a.status
FROM applications a
LEFT JOIN notes n
ON n.application_id = a.id
WHERE n.application_id is NULL;

-- 7. Nombre de notes par candidature, y compris 0 (LEFT JOIN + GROUP BY)
SELECT a.position, count(n.id)
FROM applications a
LEFT JOIN notes n
ON n.application_id = a.id
GROUP BY a.id, a.position;

-- 8. Ajouter une candidature (INSERT)
INSERT INTO applications (user_id, company_id, position) VALUES ('00000000-0000-0000-0000-000000000001', '00000000-0000-0000-0000-0000000000c1', 'Dev Truc');

-- 9. Passer une candidature au statut « entretien » (UPDATE)
UPDATE applications SET status='entretien' WHERE id='00000000-0000-0000-0000-0000000000a1';

-- 10. Candidatures à relancer : relance aujourd'hui ou en retard (WHERE + IN)
SELECT *
FROM applications
WHERE follow_up_at <= CURRENT_DATE AND status NOT IN ('offre', 'refus');
