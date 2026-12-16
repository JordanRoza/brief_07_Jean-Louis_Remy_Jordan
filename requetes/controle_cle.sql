SELECT
    COUNT(*) AS nb_lignes,
    COUNT(DISTINCT uai) AS nb_uai_differents
FROM etablissements_prioritaires;