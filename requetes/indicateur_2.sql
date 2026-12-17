WITH seuil AS (
    SELECT MAX(i.ips) AS max_rep
    FROM ips_colleges AS i
    JOIN etablissements AS e ON i.uai = e.uai
    WHERE e.appartenance_education_prioritaire IN ('REP', 'REP+')
)
SELECT 
    e.appartenance_education_prioritaire,
    COUNT(*) AS nb_colleges,
    ROUND(AVG(i.ips), 1) AS ips_moyen,
    MIN(i.ips) AS ips_mini,
    MAX(i.ips) AS ips_max,
    COUNT(*) FILTER (WHERE i.ips < seuil.max_rep) AS nb_etab_sous_seuil
FROM ips_colleges AS i
JOIN etablissements AS e ON i.uai = e.uai
CROSS JOIN seuil
GROUP BY e.appartenance_education_prioritaire
ORDER BY nb_colleges ASC