-- pour compter les collèges publics hors éducation prioritaire avec un IPS inférieur ou égal à 90, utilise cette requête :

SELECT COUNT(*) AS nb_colleges
FROM ips_colleges AS i
JOIN etablissements AS e
    ON i.uai = e.uai
WHERE LOWER(e.statut_public_prive) = 'public'
  AND e.appartenance_education_prioritaire = 'hors éducation prioritaire'
  AND i.ips <= 110;
