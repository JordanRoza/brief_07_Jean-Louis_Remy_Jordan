-- Règle métier : La liste des collèges hors éduactions prioritaires dont l'IPS est inférieur ou égal au seuil de l'IPS MAX des collèges en REP ou REP+ Seuil calculé à 95.6
-- Pourquoi une vue : (la vue évite de créer un table intermédiaire dans la base de données et évite de recalculer le seuil à chaque requête )
DROP VIEW IF EXISTS liste_colleges;
CREATE VIEW liste_colleges AS 
    SELECT e.nom_etablissement, e.nom_commune, i.ips
    FROM ips_colleges AS i
    JOIN etablissements AS e
        ON i.uai = e.uai
    WHERE appartenance_education_prioritaire = 'hors éducation prioritaire'
    AND ips <= 95.6
    ORDER BY ips