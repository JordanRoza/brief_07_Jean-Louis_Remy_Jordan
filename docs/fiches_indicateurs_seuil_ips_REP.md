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
```
Seuil_bas: Borne haute IPS REP, REP+ (Q3 + 1.5*EIQ) 
OU
Seuil_bas: MAX IPS REP, REP+
```
## Données	
| Fichier | Une ligne | Lignes | Colonnes utiles |
| :--- | :--- | :--- | :--- |
| `annuaire-rhone.csv` | un établissement ouvert du Rhône, ou un de ses sites | 1 553 | `identifiant_de_l_etablissement`, `nom_etablissement`, `type_etablissement`, `statut_public_prive`, `code_commune`, `nom_commune`, `appartenance_education_prioritaire` |
| `ips-colleges-rhone.csv` | un collège du Rhône à la rentrée 2024-2025 | 173 | `uai`, `secteur`, `ips`, `ecart_type_de_l_ips`, `ips_national` |
| `ips-lycees-rhone.csv` | un lycée du Rhône à la rentrée 2024-2025 | 115 | `uai`, `secteur`, `type_de_lycee`, `ips_etab`, `ips_national_legt`, `ips_national_lpo`, `ips_national_lp` |
## Source 
```
Annuaire de l'éducation (ministère de l'Éducation nationale) et indice de position sociale des collèges et des lycées (DEPP).
data.education.gouv.fr, Licence Ouverte 2.0, établissements du Rhône.
```
## Données manquantes	
```
59 collèges et 40 lycées de l'annuaire n'ont pas d'IPS. 
```
## Données personnelles 
```
Une ligne décrit un établissement, sans adresse, ni téléphone, ni mail.
```