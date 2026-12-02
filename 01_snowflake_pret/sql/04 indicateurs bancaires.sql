-- =====================================================================
-- Projet  : Gestion des prêts - Indicateurs bancaires sur la couche Gold
-- Objet   : KPI de suivi d'un portefeuille de crédits
-- =====================================================================

USE ROLE ACCOUNTADMIN;
USE WAREHOUSE COMPUTE_WH;
USE DATABASE IPRET;
USE SCHEMA GOLD;

-- 0. Référentiel des statuts d'échéance (à lire avant d'interpréter la suite)
SELECT * FROM gold.dim_statut_echeance ORDER BY CD_STATUT_ECHEANCE;


-- 1. Vue d'ensemble du portefeuille par type de prêt
SELECT p.CD_TYPE_PRET,
       t.LB_TYPE_PRET,
       COUNT(*)                         AS nb_prets,
       SUM(p.MONTANT_PRET)              AS montant_octroye,
       ROUND(AVG(p.MONTANT_PRET), 0)    AS montant_moyen,
       ROUND(AVG(p.TAUX_INTERET), 2)    AS taux_moyen,
       ROUND(AVG(p.DUREE_MOIS), 1)      AS duree_moyenne_mois
FROM gold.fait_pret p
JOIN gold.dim_type_pret t ON p.CD_TYPE_PRET = t.CD_TYPE_PRET
GROUP BY p.CD_TYPE_PRET, t.LB_TYPE_PRET
ORDER BY montant_octroye DESC;


-- 2. Répartition des échéances par statut (en nombre et en montant)
SELECT e.CD_STATUT_ECHEANCE,
       s.LB_STATUT_ECHEANCE,
       COUNT(*)                                                    AS nb_echeances,
       ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (), 2)            AS pct_echeances,
       SUM(e.MONTANT_PREVU)                                        AS montant_prevu,
       ROUND(100 * SUM(e.MONTANT_PREVU) / SUM(SUM(e.MONTANT_PREVU)) OVER (), 2) AS pct_montant
FROM gold.fait_echeancier e
JOIN gold.dim_statut_echeance s ON e.CD_STATUT_ECHEANCE = s.CD_STATUT_ECHEANCE
GROUP BY e.CD_STATUT_ECHEANCE, s.LB_STATUT_ECHEANCE
ORDER BY nb_echeances DESC;


-- 3. Taux de recouvrement par type de prêt : montant payé / montant prévu
--    (on agrège chaque table de faits séparément pour éviter de multiplier les lignes)
WITH prevu AS (
    SELECT CD_TYPE_PRET, SUM(MONTANT_PREVU) AS montant_prevu
    FROM gold.fait_echeancier
    WHERE DT_TEMPS <= CURRENT_DATE            -- seulement les échéances déjà échues
    GROUP BY CD_TYPE_PRET
),
paye AS (
    SELECT r.CD_TYPE_PRET, SUM(r.MONTANT_PAYE) AS montant_paye
    FROM gold.fait_remboursement r
    JOIN gold.fait_echeancier e ON r.ID_ECHEANCE = e.ID_ECHEANCE
    WHERE e.DT_TEMPS <= CURRENT_DATE
    GROUP BY r.CD_TYPE_PRET
)
SELECT pr.CD_TYPE_PRET,
       pr.montant_prevu,
       COALESCE(pa.montant_paye, 0)                                        AS montant_paye,
       ROUND(100 * COALESCE(pa.montant_paye, 0) / pr.montant_prevu, 2)     AS taux_recouvrement_pct
FROM prevu pr
LEFT JOIN paye pa ON pr.CD_TYPE_PRET = pa.CD_TYPE_PRET
ORDER BY taux_recouvrement_pct;


-- 4. Échéances impayées : échues et sans aucun remboursement enregistré
--    (définition indépendante des codes de statut)
SELECT e.CD_TYPE_PRET,
       COUNT(*)                               AS nb_echeances_echues,
       COUNT_IF(r.ID_ECHEANCE IS NULL)        AS nb_impayees,
       ROUND(100 * COUNT_IF(r.ID_ECHEANCE IS NULL) / COUNT(*), 2) AS taux_impayes_pct,
       SUM(IFF(r.ID_ECHEANCE IS NULL, e.MONTANT_PREVU, 0))         AS montant_impaye
FROM gold.fait_echeancier e
LEFT JOIN (SELECT DISTINCT ID_ECHEANCE FROM gold.fait_remboursement) r
       ON e.ID_ECHEANCE = r.ID_ECHEANCE
WHERE e.DT_TEMPS <= CURRENT_DATE
GROUP BY e.CD_TYPE_PRET
ORDER BY taux_impayes_pct DESC;


-- 5. Encours : capital restant dû par type de prêt
WITH capital_rembourse AS (
    SELECT ID_PRET, SUM(CAPITAL_PAYE) AS capital_paye
    FROM gold.fait_remboursement
    GROUP BY ID_PRET
)
SELECT p.CD_TYPE_PRET,
       SUM(p.MONTANT_PRET)                                         AS capital_octroye,
       SUM(COALESCE(c.capital_paye, 0))                            AS capital_rembourse,
       SUM(p.MONTANT_PRET - COALESCE(c.capital_paye, 0))           AS encours,
       ROUND(100 * SUM(p.MONTANT_PRET - COALESCE(c.capital_paye, 0)) / SUM(p.MONTANT_PRET), 2) AS pct_restant_du
FROM gold.fait_pret p
LEFT JOIN capital_rembourse c ON p.ID_PRET = c.ID_PRET
GROUP BY p.CD_TYPE_PRET
ORDER BY encours DESC;


-- 6. Évolution annuelle de la production de crédits
SELECT YEAR(p.DT_TEMPS)            AS annee,
       COUNT(*)                    AS nb_prets,
       SUM(p.MONTANT_PRET)         AS montant_octroye
FROM gold.fait_pret p
GROUP BY annee
ORDER BY annee;