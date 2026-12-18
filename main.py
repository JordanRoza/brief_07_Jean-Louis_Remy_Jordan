import sqlite3

import pandas as pd
from graphique import generer_graphique
from importer import importer

BASE = "etablissements.db"


def main():
    seuil = 95.6
    con = sqlite3.connect(BASE)
    con.execute("PRAGMA foreign_keys = ON")
    with open("schema.sql", encoding="utf-8") as f:
        con.executescript(f.read())
    importer(con)
    with open("vues.sql", encoding="utf-8") as f:
        con.executescript(f.read())
    nb = con.execute(
        "SELECT COUNT(*) FROM sqlite_master WHERE type = 'view'"
    ).fetchone()[0]
    print("vues", nb)
    with open("requetes/liste_colleges.sql", encoding="utf-8") as f:
        requete = f.read()
        liste = pd.read_sql(requete, con, params={"seuil": seuil})
        print(liste)

    con.close()

    generer_graphique(seuil)


if __name__ == "__main__":
    main()
