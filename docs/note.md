# Note d'aide à la décision : collèges à IPS faible hors éducation prioritaire

## Contexte
Cette note vise à éclairer la décision du commanditaire en identifiant, dans le département du Rhône et pour la rentrée scolaire 2024-2025, les collèges situés hors éducation prioritaire présentant un indice de position sociale (IPS) faible et susceptibles de mériter un examen complémentaire.


## Méthode

* **Indicateur :** Nombre de collèges hors éducation prioritaire dont l'indice de position sociale (IPS) est inférieur ou égal au seuil maximal des collèges en réseau d'éducation prioritaire (REP et REP+).
* **Règle de calcul :** Identification de l'IPS le plus élevé parmi les collèges classés REP ou REP+, auquel on ajoute une marge de **+3 points**. Cette tolérance correspondant à une marge de tolérance statistique en dessous de laquelle un écart d'IPS entre deux collèges n'est pas considéré comme réellement significatif.

> **Formule appliquée :**  
> $$\text{IPS}_{\max} \text{ (REP / REP+)} + 3 = 92,6 + 3 = \mathbf{95,6}$$

* **Restitution :** Extraction et affichage du **nom**, de la **commune** et de l'**IPS** pour l'ensemble des collèges hors éducation prioritaire situés sous ce seuil de **95,6**.

## Données
Les jeux de données utilisés proviennent de la plateforme officielle [data.education.gouv.fr](https://education.gouv.fr) :

* **`data/annuaire-rhone.csv`** : établissements scolaires ouverts dans le département du Rhône (1 553 lignes).
* **`data/ips-colleges-rhone.csv`** : Indice de Position Sociale (IPS) des 173 collèges du Rhône (rentrée 2024-2025).
* **`data/ips-lycees-rhone.csv`** : Indice de Position Sociale (IPS) des 115 lycées du Rhône (rentrée 2024-2025).

* **Format** : Fichiers CSV
* **Accès** : Libre
* **Licence** : Licence Ouverte / Open Licence 2.0 (Etalab)

## Qualité des données

Les contrôles permettent de vérifier la fiabilité des données avant l'analyse des IPS. Les requêtes SQL correspondantes sont disponibles dans le dossier `requetes/`.

- **Collèges sans IPS :** 59 établissements ne disposent pas de données IPS (`colleges_sans_ips.sql`).
- **Collèges avec IPS :** 173 établissements de type collège disposent d'un IPS (`controle_collèges.sql`).
- **Contrôle des doublons :** aucun doublon d'UAI n'a été détecté parmi les 238 établissements prioritaires (`controle_cle.sql`).

#### Qualification des 59 établissements sans IPS

L'examen des 59 établissements absents du jeu de données IPS confirme qu'aucun collège public ou privé sous contrat « classique » en fonctionnement normal ne manque à l'appel :

* **33 SEGPA** (32 publiques et 1 privée) : sections d'enseignement général et professionnel adapté sans IPS autonome.
* **23 établissements privés hors SEGPA** : majoritairement des structures hors contrat ou à pédagogie spécifique (19 ouvertes avant 2024, 4 ouvertes entre 2024 et 2026).
* **3 nouveaux collèges publics** (*Jacques Chirac*, *Katia Krafft* et *Jean d'Ormesson*), ouverts le **11 octobre 2024**, dont l'IPS devra être suivi dès la prochaine mise à jour annuelle de la DEPP.

| Indicateur | Nombre |
|:-----------|-------:|
| Établissements prioritaires | 238 |
| UAI distincts | 238 |
| Doublons détectés | 0 |

- **Contrôle des orphelins :** les 238 établissements prioritaires possèdent un identifiant UAI présent dans l'annuaire (`controle_orphelines.sql`).
- **Jointures :** les tables sont reliées grâce à l'identifiant unique UAI.

Ces contrôles permettent de limiter les risques de doublons et d'identifier les collèges absents de l'analyse IPS.

## Constats
### Écart d'IPS : Éducation prioritaire vs Hors EP

| Catégorie | Collèges | IPS Moyen | Min – Max |
| :--- | :---: | :---: | :---: |
| **REP+** | 16 | 76,3 | 69,1 – 85,2 |
| **REP** | 17 | 83,9 | 77,8 – **`92,6`** |
| **Hors EP** | 140 | **118,0** | 79,6 – 154,1 |

> **Le chiffre qui frappe :** Le collège hors EP le moins favorisé (**79,6**) est nettement sous la moyenne des **REP** (**83,9**) — et 13 points sous le plafond de l'éducation prioritaire fixé à **`92,6`**.

## Résultat de l'indicateur

### Comparaison des IPS selon l'appartenance à l'éducation prioritaire

L'IPS moyen présente des différences marquées selon l'appartenance des collèges aux dispositifs d'éducation prioritaire :

- 76,3 pour les collèges REP+ ;
- 83,9 pour les collèges REP ;
- 118,0 pour les collèges hors éducation prioritaire.

Sur cette base, 12 collèges parmi les 140 établissements situés hors éducation prioritaire présentent un IPS inférieur au seuil retenu.

### Analyse de la distribution des IPS

![Distribution des IPS des collèges](figures/distributionips95.6.png)

Le graphique compare la distribution des IPS des 12 collèges identifiés à celle de l'ensemble des 173 collèges étudiés dans le département du Rhône.

Les collèges identifiés présentent les caractéristiques suivantes :

- Un IPS moyen de 91,2, contre 110,8 pour l'ensemble des collèges.
- Un IPS médian de 92,7, contre 110,5 pour l'ensemble.
- Des IPS compris entre 79,6 et 94,7.

La distribution des IPS des collèges ciblés apparaît nettement plus resserrée que celle de l'ensemble des établissements et met en évidence l'existence de collèges situés hors éducation prioritaire dont le profil social moyen est sensiblement moins favorisé que celui de l'ensemble des collèges du département. Certains présentent même un IPS inférieur à celui d'établissements classés REP ou REP+.

### Enseignement principal

L'analyse met en évidence 12 collèges hors éducation prioritaire présentant un IPS faible au regard du seuil retenu, alors même que leur profil social se rapproche de celui d'établissements relevant des dispositifs REP ou REP+.

Ces établissements constituent ainsi une première liste de collèges susceptibles de faire l'objet d'un examen complémentaire.

## Conclusion

L'analyse des données de la rentrée 2024-2025 dans le département du Rhône met en évidence un recouvrement réel entre les profils sociaux de certains collèges hors éducation prioritaire et ceux des établissements classés REP ou REP+.

En appliquant le seuil méthodologique de **95,6** ($\text{IPS}_{\max}$ REP/REP+ de **92,6** majoré de la marge de tolérance de **+3 points**), **12 collèges hors éducation prioritaire** (soit **8,6 %** des 140 établissements hors EP) se situent dans la zone de fragilité sociale comparable à celle de l'éducation prioritaire. Leur IPS moyen s'établit à **91,2** — soit près de **20 points en dessous** de la moyenne départementale (**110,8**) — et le collège le plus défavorisé de cette liste (**79,6**) affiche un indice nettement inférieur à la moyenne des collèges REP (**83,9**).

La fiabilité de ce périmètre est par ailleurs confirmée par l'examen des **59 établissements sans IPS** : il s'agit exclusivement de **33 SEGPA** (rattachées à des collèges existants), de **23 établissements privés hors SEGPA** (principalement hors contrat ou à pédagogie spécifique, dont 4 ouverts entre 2024 et 2026) et de **3 nouveaux collèges publics** (*Jacques Chirac*, *Katia Krafft* et *Jean d'Ormesson*) ouverts le 11 octobre 2024. Aucun collège public ou privé sous contrat « classique » en fonctionnement normal ne manque donc à l'analyse.

## Recommandation

### Ce que le commanditaire peut décider dès maintenant
* **Ouvrir une instruction ciblée sur les 12 collèges identifiés :** Prioriser l'examen des établissements situés sous le plafond strict des REP (**92,6**), puis élargir à ceux compris entre **92,6** et **95,6**.
* **Programmer un point de suivi annuel :** Intégrer les **3 nouveaux collèges publics** (*Jacques Chirac*, *Katia Krafft* et *Jean d'Ormesson*, ouverts le 11 octobre 2024) dès la prochaine publication des IPS par la DEPP.
* **Demander un croisement de données réglementaires :** Exiger des services académiques l'ajout des critères officiels d'éducation prioritaire (taux de boursiers, part d'élèves en QPV, catégories socio-professionnelles défavorisées, taux de retard à l'entrée en 6e) pour ces 12 établissements.

### Ce que l'indicateur ne dit pas
* **Il ne mesure pas la réussite ni le climat scolaire :** Un IPS faible traduit un profil social moyen moins favorisé, mais n'indique ni le niveau réel des élèves, ni la valeur ajoutée de l'équipe pédagogique (taux de réussite au DNB, absentéisme, persévérance scolaire).
* **Il ne reflète pas la dispersion interne :** L'IPS est une moyenne. Il ne permet pas de distinguer un collège homogène d'un collège présentant une forte polarisation sociale entre ses classes.
* **Il ne montre pas la dynamique temporelle :** L'étude porte uniquement sur la rentrée 2024-2025 et ne dit pas si la fragilité sociale de ces 12 collèges est structurelle ou liée à un simple effet de cohorte passager.
