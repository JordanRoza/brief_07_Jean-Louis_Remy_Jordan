import pandas as pd

FICHIERS = {
    "ips_colleges": "data/ips-colleges-rhone.csv",
    "ips_lycees": "data/ips-lycees-rhone.csv",
}


def remplir(tableau, nom, con):
    # Garder les colonnes écrites dans schema.sql
    colonnes = [ligne[1] for ligne in con.execute(f"PRAGMA table_info({nom})")]
    nb = tableau[colonnes].to_sql(nom, con, index=False, if_exists="append")
    print(nom, nb)


def importer(con):
    # Les codes restent du texte
    annuaire = pd.read_csv(
        "data/annuaire-rhone.csv", dtype={"code_postal": str, "code_commune": str}
    )
    annuaire = annuaire.rename(columns={"identifiant_de_l_etablissement": "uai"})
    # Une ligne par UAI : on garde la première ligne de chaque établissement
    etablissements = annuaire.drop_duplicates("uai")
    # Remplace les valeurs vide de la colonne appartenance_education_prioritaire par hors éducation prioritaire
    etablissements["appartenance_education_prioritaire"] = etablissements[
        "appartenance_education_prioritaire"
    ].fillna("hors éducation prioritaire")
    # crer colonne statut issue de statut_public_prive
    # !!! COLONNE STATUT CREEE DANS SCHEMAS.SQL !!!
    etablissements["statut"] = etablissements["statut_public_prive"].fillna(
        "non renseigné"
    )
    # la colonne type_etablissement, avec "École" au lieu de "Ecole" et sans valeur vide
    etablissements["type_etablissement"] = (
        etablissements["type_etablissement"]
        .replace("Ecole", "École")
        .fillna("non renseigné")
    )
    # la colonne nom_commune, avec "Écully" au lieu de "Ecully" et un seul espace entre les mots
    etablissements["nom_commune"] = (
        etablissements["nom_commune"]
        .replace("Ecully", "Écully")
        .str.replace(r"\s+", " ", regex=True)
        .str.strip()
    )
    remplir(etablissements, "etablissements", con)
    etablissements_prioritaires = etablissements[
        (etablissements["appartenance_education_prioritaire"] == "REP")
        | (etablissements["appartenance_education_prioritaire"] == "REP+")
    ].rename(columns={"appartenance_education_prioritaire": "label"})
    remplir(etablissements_prioritaires, "etablissements_prioritaires", con)

    for nom, fichier in FICHIERS.items():
        table = pd.read_csv(fichier, dtype={"code_insee_de_la_commune": str})
        remplir(table, nom, con)
