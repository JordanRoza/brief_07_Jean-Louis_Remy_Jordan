-- Responsable : jl
--collèges hors éducation prioritaire sous le seuil de l'entretien et IPS moyen des collèges publics selon l'éducation prioritaire
-- Tables : etablissement prioritaire (une ligne par collège), etablissements (une ligne par UAI)
-- Colonne : education_prioritaire (créée à l'étape 6)


SELECT
    e.appartenance_education_prioritaire,
    COUNT(*) AS nb_colleges,
    ROUND(AVG(i.ips), 1) AS ips_moyen
FROM ips_colleges AS i
JOIN etablissements AS e
    ON i.uai = e.uai
WHERE LOWER(e.statut_public_prive) = 'public'
GROUP BY e.appartenance_education_prioritaire;