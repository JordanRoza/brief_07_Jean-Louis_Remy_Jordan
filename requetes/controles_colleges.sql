-- Responsable : Rémi
-- Objectif : vérifier l'unicité de l'UAI, compter le nombre de lignes avant/après fusion
-- Tables : ips_colleges (une ligne par collège), etablissements (une ligne par UAI)
-- Colonnes : uai, ips, ips_national, education_prioritaire (créée à l'étape 6)

SELECT ips_colleges.uai, etablissements.uai, ips_colleges.ips
FROM etablissements
JOIN ips_colleges ON ips_colleges.uai = etablissements.uai


SELECT COUNT(*), COUNT(DISTINCT uai)
FROM ips_colleges

SELECT COUNT(*), COUNT(DISTINCT uai)
FROM etablissements