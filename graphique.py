import sqlite3

import matplotlib.pyplot as plt
import pandas as pd
import seaborn as sns


def generer_graphique(seuil):

    con = sqlite3.connect("etablissements.db")

    with open("requetes/indicateur_1.sql", encoding="utf-8") as f:
        resultat = pd.read_sql(f.read(), con)
    print(resultat)

    with open("requetes/liste_colleges.sql", encoding="utf-8") as f:
        resultat_college_mauvais = pd.read_sql(f.read(), con, params={"seuil": seuil})

    requete_total = """
    SELECT
        e.uai,
        i.ips
    FROM etablissements AS e
    INNER JOIN ips_colleges AS i
        ON e.uai = i.uai
    WHERE i.ips IS NOT NULL
    """

    resultat_college_total = pd.read_sql(requete_total, con)

    con.close()

    resultat_college_mauvais["source"] = "Collèges hors EP sous le seuil"
    resultat_college_total["source"] = "Ensemble des collèges"

    resultat_combine = pd.concat(
        [resultat_college_mauvais, resultat_college_total], ignore_index=True
    )

    print("Seuil IPS :", seuil)
    print("Collèges ciblés :", len(resultat_college_mauvais))
    print("Ensemble des collèges :", len(resultat_college_total))

    print("\nStatistiques des collèges ciblés :")
    print(resultat_college_mauvais["ips"].describe())

    print("\nStatistiques de l'ensemble des collèges :")
    print(resultat_college_total["ips"].describe())

    print("\nUAI en doublon dans la population totale :")
    print(resultat_college_total["uai"].duplicated().sum())

    plt.figure(figsize=(12, 6))

    sns.boxplot(
        data=resultat_combine,
        x="source",
        y="ips",
        hue="source",
        palette=["coral", "steelblue"],
        legend=False,
    )
    plt.axhline(
        y=seuil, color="red", linestyle="--", linewidth=2, label=f"Seuil IPS : {seuil}"
    )
    plt.legend()

    plt.title("Distribution des IPS des collèges")
    plt.xlabel("")
    plt.ylabel("Indice de position sociale (IPS)")

    plt.tight_layout()
    plt.savefig(f"figures/distributionips{seuil}.png", dpi=300, bbox_inches="tight")
    plt.show()
