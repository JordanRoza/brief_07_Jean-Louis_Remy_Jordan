SELECT etablissements.nom_etablissement, etablissements.statut, etablissements.date_ouverture
FROM etablissements
LEFT JOIN ips_colleges ON etablissements.uai = ips_colleges.uai
WHERE ips IS NULL AND etablissements.type_etablissement = 'Collège'
