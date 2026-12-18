# Analyse de l'IPS et de l'éducation prioritaire dans le Rhône

## Question

Quels collèges du Rhône ont un indice de position sociale (IPS) aussi faible que ceux de l'éducation prioritaire, sans appartenir aux dispositifs REP ou REP+ ?

L'analyse porte sur la rentrée scolaire 2024-2025. Le seuil retenu est de 95,6 points d'IPS (maximum observé en REP/REP+ de 92,6, augmenté d'une marge de 3 points).

## Données

Les données proviennent de la plateforme [data.education.gouv.fr](https://data.education.gouv.fr/) du ministère de l'Éducation nationale. Elles sont diffusées en CSV, en accès libre, sous Licence Ouverte / Open Licence 2.0 (Etalab).

- `data/annuaire-rhone.csv` : annuaire des établissements scolaires du Rhône, 1 553 lignes avant dédoublonnage.
- `data/ips-colleges-rhone.csv` : IPS de 173 collèges du Rhône, rentrée 2024-2025.
- `data/ips-lycees-rhone.csv` : IPS de 115 lycées du Rhône, rentrée 2024-2025.

### Traitement des UAI en double

L'UAI sert d'identifiant unique des établissements. Le choix retenu est de conserver la première occurrence de chaque UAI (`drop_duplicates("uai")`) : 11 lignes en double sont supprimées, soit 1 542 établissements conservés.

## Installation et lancement

Depuis le dossier du projet, avec Python et `uv` installés :

```powershell
uv pip install -r requirements.txt
uv run python main.py
```

Le projet utilise `pandas`, `matplotlib` et `seaborn`. Le script principal recrée les tables SQLite, importe les CSV, crée la vue, affiche la liste des collèges ciblés et génère le graphique `figures/distributionips95.6.png` (le dossier `figures` doit exister).

## Sortie de `main.py`

### Chargement

| Objet | Lignes |
|---|---:|
| `etablissements` | 1 542 |
| `etablissements_prioritaires` | 238 |
| `ips_colleges` | 173 |
| `ips_lycees` | 115 |
| Vues | 1 |

### Collèges ciblés

| Établissement | Commune | IPS |
|---|---|---:|
| Collège Paul Vallon | Givors | 79,6 |
| Collège Frédéric Mistral | Feyzin | 89,0 |
| Collège Boris Vian | Saint-Priest | 89,2 |
| Collège Gérard Philipe | Saint-Priest | 90,3 |
| Collège La Platière | Thizy-les-Bourgs | 90,5 |
| Collège Simone Veil | Saint-Priest | 92,1 |
| Collège les Battières | Lyon | 93,3 |
| Collège Jean Macé | Villeurbanne | 93,3 |
| Collège Laurent Mourguet | Écully | 93,3 |
| Collège Sainte-Marie | Cours | 94,3 |
| Collège Louis Jouvet | Villeurbanne | 94,5 |
| Collège Maurice Utrillo | Limas | 94,7 |

### Synthèse par catégorie

| Catégorie | Collèges | IPS moyen | IPS min. | IPS max. | `nb_etab_sous_seuil` |
|---|---:|---:|---:|---:|---:|
| REP+ | 16 | 76,3 | 69,1 | 85,2 | 16 |
| REP | 17 | 83,9 | 77,8 | 92,6 | 16 |
| Hors éducation prioritaire | 140 | 118,0 | 79,6 | 154,1 | 12 |

### Seuil et effectifs

| Indicateur | Valeur |
|---|---:|
| Seuil IPS | 95,6 |
| Collèges ciblés | 12 |
| Ensemble des collèges | 173 |

### Statistiques descriptives des IPS

| Statistique | Collèges ciblés | Ensemble des collèges |
|---|---:|---:|
| Effectif | 12 | 173 |
| Moyenne | 91,17500 | 110,832948 |
| Écart-type | 4,17223 | 21,558889 |
| Minimum | 79,60000 | 69,100000 |
| 1er quartile (25 %) | 90,02500 | 94,500000 |
| Médiane (50 %) | 92,70000 | 110,500000 |
| 3e quartile (75 %) | 93,55000 | 127,000000 |
| Maximum | 94,70000 | 154,100000 |

Variable : `ips` (`float64`).

### Contrôle des doublons

| Contrôle | Résultat |
|---|---:|
| UAI en doublon dans la population totale des collèges | 0 |

### Graphique

![Distribution des IPS des collèges en boite a moustache](figures/distributionips95.6.png)
![Distribution des IPS des collèges en violon](figures/violon.png)

---

## Les tables

La base SQLite `etablissements.db` comprend quatre tables, reliées par l'UAI :

| Table | Contenu | Clé |
| --- | --- | --- |
| `etablissements` | Un établissement scolaire du Rhône ; contient notamment l'appartenance à l'éducation prioritaire et la colonne `statut` issue du statut public/privé. | `uai` (primaire) |
| `etablissements_prioritaires` | Établissements classés REP ou REP+, avec leur `label`. | `uai` (primaire, étrangère) |
| `ips_colleges` | Indicateurs IPS des collèges. | `uai` (primaire, étrangère) |
| `ips_lycees` | Indicateurs IPS des lycées. | `uai` (primaire, étrangère) |

La vue `liste_colleges` présente les collèges hors éducation prioritaire dont l'IPS est inférieur ou égal à 95,6.

## Suivi du projet

[Tableur de suivi du groupe (Google Sheets)](https://docs.google.com/spreadsheets/d/10NUTt31VZYR50OzzzauuEmHzRibWJwsAO1nNbo981qA/edit?gid=1784706522#gid=1784706522)
