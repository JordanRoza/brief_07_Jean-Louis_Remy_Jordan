SELECT nom_commune, COUNT(*) AS nb
FROM etablissements
GROUP BY nom_commune
ORDER BY nb DESC;