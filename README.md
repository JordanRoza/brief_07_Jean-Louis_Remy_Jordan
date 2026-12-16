# Analyse de l'IPS et de l'éducation prioritaire dans le Rhône

## Question
> Quels collèges du Rhône ont un IPS aussi bas que ceux de l'éducation prioritaire, sans en faire partie ?

---

## Données
Les jeux de données utilisés proviennent de la plateforme officielle [data.education.gouv.fr](https://education.gouv.fr) :

* **`data/annuaire-rhone.csv`** : établissements scolaires ouverts dans le département du Rhône (1 553 lignes).
* **`data/ips-colleges-rhone.csv`** : Indice de Position Sociale (IPS) des 173 collèges du Rhône (rentrée 2024-2025).
* **`data/ips-lycees-rhone.csv`** : Indice de Position Sociale (IPS) des 115 lycées du Rhône (rentrée 2024-2025).

* **Format** : Fichiers CSV
* **Accès** : Libre
* **Licence** : Licence Ouverte / Open Licence 2.0 (Etalab)

---

## Installation
Ce projet utilise **Python** et le gestionnaire de paquets **`uv`** (avec la bibliothèque `pandas`).

1. Cloner le dépôt :
   ```bash
   git clone <url-du-depot>
   cd <nom-du-dossier>
   ```

2. Installer les dépendances :
   ```bash
   uv sync
   ```
   *(Ou, si aucun fichier `pyproject.toml` n'est utilisé : `uv add pandas`)*

---

## Lancement
Pour créer la base de données SQLite à partir de `schema.sql` et importer les fichiers CSV :

```bash
uv run python main.py
```

---

## Les tables

* **`etablissements`** :
  * **Ce que représente une ligne** : Un établissement scolaire du Rhône (école, collège, lycée, etc.).
  * **Clé primaire** : `uai` (Unité Administrative Immatriculée).
  * **Relation** : Table de référence principale (aucune clé étrangère).

* **`etablissements_prioritaires`** :
  * **Ce que représente une ligne** : Un établissement scolaire relevant de l'éducation prioritaire (REP ou REP+).
  * **Clé primaire** : `uai`.
  * **Relation** : Reliée à `etablissements` via `uai`.

* **`ips_colleges`** :
  * **Ce que représente une ligne** : Les indicateurs d'Indice de Position Sociale (IPS) d'un collège.
  * **Clé primaire** : `uai`.
  * **Relation** : Reliée à `etablissements` via `uai`.

* **`ips_lycees`** :
  * **Ce que représente une ligne** : Les indicateurs d'Indice de Position Sociale (IPS) d'un lycée.
  * **Clé primaire** : `uai`.
  * **Relation** : Reliée à `etablissements` via `uai`.

---

## Suivi du projet
* [Tableau de suivi du projet (Google Sheets)](https://docs.google.com/spreadsheets/d/10NUTt31VZYR50OzzzauuEmHzRibWJwsAO1nNbo981qA/edit?gid=1784706522#gid=1784706522)
