    SELECT e.nom_etablissement, e.nom_commune, i.ips
    FROM ips_colleges AS i
    JOIN etablissements AS e
        ON i.uai = e.uai
    WHERE appartenance_education_prioritaire = 'hors éducation prioritaire'
    AND ips <= :seuil
    ORDER BY ips