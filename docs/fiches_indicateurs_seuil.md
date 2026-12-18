# Fiche indicateur: Le seuil 
## Objectif
```
Definir la valeur seuil corrspondante au niveau d'IPS des colleges du Rhône issue de l'éducation prioritaire
```
## Définition
```
Rhône = Département 69 - Rhône
IPS = Indicateur de positionnement social
L'éducation prioritaire regroupe les collèges REP et REP+
```
## Formule	
* **Indicateur :** Nombre de collèges hors éducation prioritaire dont l'indice de position sociale (IPS) est inférieur ou égal au seuil maximal des collèges en réseau d'éducation prioritaire (REP et REP+).
* **Règle de calcul :** Identification de l'IPS le plus élevé parmi les collèges classés REP ou REP+, auquel on ajoute une marge de **+3 points**. Cette tolérance correspondant à une marge de tolérance statistique en dessous de laquelle un écart d'IPS entre deux collèges n'est pas considéré comme réellement significatif.

> **Formule appliquée :**  
> $$\text{IPS}_{\max} \text{ (REP / REP+)} + 3 = 92,6 + 3 = \mathbf{95,6}$$

## Données	
Les jeux de données utilisés proviennent de la plateforme officielle [data.education.gouv.fr](https://education.gouv.fr) :

* **`data/annuaire-rhone.csv`** : établissements scolaires ouverts dans le département du Rhône (1 553 lignes).
* **`data/ips-colleges-rhone.csv`** : Indice de Position Sociale (IPS) des 173 collèges du Rhône (rentrée 2024-2025).
* **`data/ips-lycees-rhone.csv`** : Indice de Position Sociale (IPS) des 115 lycées du Rhône (rentrée 2024-2025).

* **Format** : Fichiers CSV
* **Accès** : Libre
* **Licence** : Licence Ouverte / Open Licence 2.0 (Etalab)
## Données manquantes	
```
59 collèges
```
* **33 SEGPA** (32 publiques et 1 privée) : sections d'enseignement général et professionnel adapté sans IPS autonome.
* **23 établissements privés hors SEGPA** : majoritairement des structures hors contrat ou à pédagogie spécifique (19 ouvertes avant 2024, 4 ouvertes entre 2024 et 2026).
* **3 nouveaux collèges publics** (*Jacques Chirac*, *Katia Krafft* et *Jean d'Ormesson*), ouverts le **11 octobre 2024**, dont l'IPS devra être suivi dès la prochaine mise à jour annuelle de la DEPP.

## Données personnelles 
```
Une ligne décrit un établissement, sans adresse, ni téléphone, ni mail.
```