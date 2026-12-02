# Pipeline de données Snowflake + dbt

Projets réalisés pour me former au data engineering, selon l'architecture Medallion (Bronze → Silver → Gold).

## 01 – Gestion des prêts (Snowflake, SQL) ✅

Pipeline Medallion entièrement en SQL Snowflake :
- **Bronze** : 10 fichiers CSV chargés via stage interne + `COPY INTO` (format pipe, en-tête ignoré)
- **Silver** : modèle en flocon, 11 dimensions avec clés de substitution, 3 tables de faits typées
- **Gold** : schéma en étoile prêt pour la BI (identifiants métier uniquement)

### Contrôle des volumes entre couches

| Table | Bronze | Silver | Gold |
|---|---|---|---|
| Clients | 10 000 | 10 000 | 10 000 |
| Prêts | 250 000 | 250 000 | 250 000 |
| Échéances | 1 000 000 | 1 000 000 | 1 000 000 |
| Remboursements | 1 000 000 | 1 000 000 | 1 000 000 |

**Contrôles et corrections apportés :**
- vérification des volumes à chaque couche (aucune ligne perdue dans les jointures)
- contrôle des fins de ligne Windows (`\r`) sur la dernière colonne des fichiers
- correction de la jointure région → pays dans `gold.dim_client`

### Exemple d'analyse sur la couche Gold

Montant prêté et taux moyen par région et type de prêt :

![Exemple de requête sur la couche Gold](01_snowflake_pret/docs/gold_requete_metier.png)

*Données de formation générées aléatoirement : distributions très homogènes, sans tendance métier réelle.*

*Analyse : l'avance de l'Occitanie s'explique par un nombre de clients deux fois plus élevé (1 334 vs ~667). Les données synthétiques sont réparties mécaniquement entre 12 régions. Avant d'interpréter un classement, il faut vérifier la taille des groupes.*

### Rejouer le pipeline

Scripts dans `01_snowflake_pret/sql/`, à exécuter dans l'ordre :
1. `00_bronze_creation.sql` : base, schéma, tables, format de fichier, stage
2. `01_bronze_chargement.sql` : chargement des CSV et contrôles
3. `02_silver.sql` : dimensions et faits (modèle en flocon)
4. `03_gold.sql` : schéma en étoile

## 02 – Gestion des ventes (dbt + Snowflake) 🚧 en cours

Sources, seeds, nettoyage, gestion des rejets, tests, documentation et orchestration avec dbt.

## Stack

Snowflake · SQL · dbt Core · Python · Git

## Crédits

Projets basés sur la formation de Martinien Adda (chaîne YouTube iData Formation). Les données sont celles fournies dans le cours et ne sont pas incluses dans ce dépôt.

### Indicateurs bancaires et audit de qualité des données
Requêtes : `04_indicateurs_bancaires.sql` (portefeuille, statuts, recouvrement, impayés, encours, production annuelle).

Constats sur le jeu de données (synthétique) :
- **Échéancier incomplet** : 4 échéances par prêt alors que la durée moyenne est de 89 mois → l'encours reste à 91 % même pour les prêts de 2015.
- **Statuts incohérents avec les paiements** : 25 % d'échéances sans remboursement, mais un taux de recouvrement ≈ 100 % (> 100 % pour certains types) → paiements multiples sur une même échéance.
- **Statut « En attente » sur des échéances échues**, statuts « Annulée » et « Partiellement réglée » jamais utilisés.
- **Année 2023 partielle** (6 576 prêts contre ~30 000/an) à exclure des comparaisons annuelles.

En contexte réel, ces écarts feraient l'objet de règles de contrôle qualité et d'un retour à l'équipe source avant toute restitution.