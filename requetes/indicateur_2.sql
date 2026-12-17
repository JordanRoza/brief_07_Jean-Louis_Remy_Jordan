-- Responsable : jl
--objectif : part des collèges publics hors éducation prioritaire sous l'IPS national
----- communes (code_commune) d'au moins 3 collèges publics hors éducation prioritaire où la part sous l'IPS national est la plus forte
-- Tables : etablissement prioritaire (une ligne par collège), etablissements (une ligne par UAI)
-- Colonnes : uai, statut (créée à l'étape 6)

SELECT
    COUNT(*) AS total_colleges,
    SUM(CASE
        WHEN i.ips < i.ips_national THEN 1
        ELSE 0
    END) AS colleges_sous_ips_national,
    ROUND(
        100.0 * SUM(CASE
            WHEN i.ips < i.ips_national THEN 1
            ELSE 0
        END) / COUNT(*), 1
    ) AS pourcentage
FROM ips_colleges AS i
JOIN etablissements AS e
    ON i.uai = e.uai
WHERE LOWER(e.statut_public_prive) = 'public'
  AND e.appartenance_education_prioritaire = 'hors éducation prioritaire';

