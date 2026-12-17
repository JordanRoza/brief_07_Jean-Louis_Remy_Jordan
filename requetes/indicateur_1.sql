-- Responsable : jl
--collèges hors éducation prioritaire sous le seuil de l'entretien et IPS moyen des collèges publics selon l'éducation prioritaire
-- Tables : etablissement prioritaire (une ligne par collège), etablissements (une ligne par UAI)
-- Colonne : education_prioritaire (créée à l'étape 6)




SELECT
    e.appartenance_education_prioritaire,
    COUNT(*) AS nb_colleges,
    ROUND(AVG(i.ips), 1) AS ips_moyen,
    MIN(i.ips) AS ips_mini,
    MAX(i.ips) AS ips_max,
    COUNT(*) FILTER (
        WHERE i.ips < (
            SELECT MAX(ips_colleges.ips)
            FROM ips_colleges
            JOIN etablissements ON ips_colleges.uai = etablissements.uai
            WHERE etablissements.appartenance_education_prioritaire IN ('REP', 'REP+')
        )
    ) AS nb_etab_sous_seuil
FROM ips_colleges AS i
JOIN etablissements AS e ON i.uai = e.uai
GROUP BY e.appartenance_education_prioritaire
ORDER BY nb_colleges ASC;