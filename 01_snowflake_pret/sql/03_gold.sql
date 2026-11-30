USE ROLE ACCOUNTADMIN;
USE WAREHOUSE COMPUTE_WH;
USE DATABASE IPRET;
CREATE SCHEMA IF NOT EXISTS GOLD;
USE SCHEMA IPRET.GOLD;





----------------------------------------------------------------------------
----------------------- Table N°1 : gold.dim_client  --------------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS gold.dim_client ;
CREATE TABLE gold.dim_client    
(

    ID_CLIENT    		VARCHAR(50) NOT NULL,
	NOM_CLIENT    		VARCHAR(100) NOT NULL,
	PRENOM_CLIENT    	VARCHAR(50) NOT NULL,
	TELEPHONE_CLIENT    VARCHAR(100) NOT NULL,
	EMAIL_CLIENT    	VARCHAR(50) NOT NULL,
    ACTIF    			VARCHAR(10) NOT NULL,
    CD_TYPE_CLIENT      VARCHAR(10) NOT NULL,
	LB_TYPE_CLIENT    	VARCHAR(100) NOT NULL, 
    
	CD_POSTAL           VARCHAR(10) NOT NULL,
    CD_DEPT             VARCHAR(10) NOT NULL,
	LB_NOM_DEPT         VARCHAR(100) NOT NULL,
    CD_REGION           VARCHAR(10) NOT NULL,
	LB_NOM_REGION       VARCHAR(100) NOT NULL,
    CD_PAYS             VARCHAR(10) NOT NULL,
	LB_NOM_PAYS         VARCHAR(100) NOT NULL,
			
    CONSTRAINT pk_dim_client PRIMARY KEY (ID_CLIENT)
	 
);

-- Suppression des données
truncate table gold.dim_client;

-- Sélection des données
insert into gold.dim_client
WITH select_zone_geographique AS
(
    SELECT ID_DIM_POSTAL, CD_POSTAL, CD_DEPT, LB_NOM_DEPT, CD_REGION, LB_NOM_REGION, CD_PAYS, LB_NOM_PAYS
    FROM silver.dim_code_postal cp
        inner join silver.dim_departement d on cp.ID_DIM_DEPT_FK =d.ID_DIM_DEPT
        inner join silver.dim_region r on d.ID_DIM_REGION_FK =r.ID_DIM_REGION
        inner join silver.dim_pays p on r.ID_DIM_PAYS_FK = p.ID_DIM_PAYS
)    
select ID_CLIENT, NOM_CLIENT, PRENOM_CLIENT, TELEPHONE_CLIENT, EMAIL_CLIENT, ACTIF, 
       CD_TYPE_CLIENT, LB_TYPE_CLIENT, 
       CD_POSTAL, CD_DEPT, LB_NOM_DEPT, CD_REGION, LB_NOM_REGION, CD_PAYS, LB_NOM_PAYS
from silver.dim_client c
    inner join silver.dim_type_client tc on c.ID_DIM_TYPE_CLIENT = tc.ID_DIM_TYPE_CLIENT 
    inner join select_zone_geographique zg on c.ID_DIM_POSTAL = zg.ID_DIM_POSTAL;

select * from gold.dim_client; -- ID_DIM_POSTAL



----------------------------------------------------------------------------
---------------------- Table N°2 : gold.dim_type_pret  ---------------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS gold.dim_type_pret  ;
CREATE TABLE gold.dim_type_pret    
(
	CD_TYPE_PRET             VARCHAR(10) NOT NULL  ,
	LB_TYPE_PRET             VARCHAR(100) NOT NULL,
    CONSTRAINT pk_dim_type_pret PRIMARY KEY (CD_TYPE_PRET)
);

-- Supprimer les données existantes
truncate table gold.dim_type_pret;

-- Insertion des données
insert into gold.dim_type_pret
select CD_TYPE_PRET, LB_TYPE_PRET
from silver.dim_type_pret;

-- Sélection des données
select *
from gold.dim_type_pret;



----------------------------------------------------------------------------
------------------- Table N°3 : gold.dim_periodicite_remb  -----------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS gold.dim_periodicite_remb ;
CREATE TABLE gold.dim_periodicite_remb    
(
	CD_PERIODICITE_REMB            VARCHAR(10) NOT NULL,
	LB_PERIODICITE_REMB            VARCHAR(100) NOT NULL,
    CONSTRAINT pk_dim_periodicite_remb PRIMARY KEY (CD_PERIODICITE_REMB)
);

-- Supprimer les données existantes
truncate table gold.dim_periodicite_remb;

-- Insertion des données
insert into gold.dim_periodicite_remb 
select CD_PERIODICITE_REMB, LB_PERIODICITE_REMB
from silver.dim_periodicite_remb;

-- Sélection des données
select *
from gold.dim_periodicite_remb;


----------------------------------------------------------------------------
------------------- Table N°4 : gold.dim_statut_echeance  ------------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS gold.dim_statut_echeance ;
CREATE TABLE gold.dim_statut_echeance    
(
	CD_STATUT_ECHEANCE             VARCHAR(10) NOT NULL  ,
	LB_STATUT_ECHEANCE             VARCHAR(100) NOT NULL ,
    CONSTRAINT pk_dim_statut_echeance PRIMARY KEY (CD_STATUT_ECHEANCE)
);

-- Supprimer les données existantes
truncate table gold.dim_statut_echeance;

-- Insertion des données
insert into gold.dim_statut_echeance 
select CD_STATUT_ECHEANCE, LB_STATUT_ECHEANCE
from silver.dim_statut_echeance;

-- Sélection des données
select *
from gold.dim_statut_echeance;



----------------------------------------------------------------------------
--------------------- Table N°5 : gold.dim_mode_paiement  ------------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS gold.dim_mode_paiement ;
CREATE TABLE gold.dim_mode_paiement    
(
	CD_MODE_PAIEMENT        VARCHAR(10) NOT NULL,
	LB_MODE_PAIEMENT        VARCHAR(100) NOT NULL,
    CONSTRAINT pk_dim_mode_paiement PRIMARY KEY (CD_MODE_PAIEMENT)
);

-- Supprimer les données existantes
truncate table gold.dim_mode_paiement;

-- Insertion des données
insert into gold.dim_mode_paiement
select CD_MODE_PAIEMENT, LB_MODE_PAIEMENT
from silver.dim_mode_paiement;

-- Sélection des données
select *
from gold.dim_mode_paiement;



----------------------------------------------------------------------------
------------------------- Table N°6 : gold.dim_temps  ----------------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS gold.dim_temps ;
CREATE TABLE gold.dim_temps    
(
	DT_TEMPS           DATE NOT NULL,
    NB_JOUR            INTEGER NOT NULL,
    LB_JOUR            VARCHAR(50) NOT NULL,
    NB_MOIS            INTEGER NOT NULL,
    LB_MOIS            VARCHAR(50) NOT NULL,
    LB_MOIS_COURT      VARCHAR(10) NOT NULL,
    NB_TRIMESTRE       INTEGER NOT NULL,
    LB_TRIMESTRE       VARCHAR(50) NOT NULL,
    NB_SEMESTRE        INTEGER NOT NULL,
    LB_SEMESTRE        VARCHAR(50) NOT NULL,
    NB_ANNEE           INTEGER NOT NULL,
    
    CONSTRAINT pk_dim_temps PRIMARY KEY (DT_TEMPS)
);

-- Supprimer des données existantes
truncate table gold.dim_temps;

--Insertion des données
insert into gold.dim_temps
WITH select_min_max_date AS (
    select
        LEAST(
            (select MIN(ID_DIM_TEMPS) from silver.fait_pret),
            (select MIN(ID_DIM_TEMPS) from silver.fait_echeancier),
            (select MIN(ID_DIM_TEMPS) from silver.fait_remboursement)
        ) AS MIN_DT,
        GREATEST(
            (select MAX(ID_DIM_TEMPS) from silver.fait_pret),
            (select MAX(ID_DIM_TEMPS) from silver.fait_echeancier),
            (select MAX(ID_DIM_TEMPS) from silver.fait_remboursement)
        ) AS MAX_DT
)
select DT_TEMPS, NB_JOUR, LB_JOUR, NB_MOIS, LB_MOIS, LB_MOIS_COURT, NB_TRIMESTRE, LB_TRIMESTRE, NB_SEMESTRE, LB_SEMESTRE,NB_ANNEE
from silver.dim_temps dt
inner join  select_min_max_date mmd
  on dt.ID_DIM_TEMPS between mmd.MIN_DT and mmd.MAX_DT
order by DT_TEMPS;


-- Sélection des données
select * from gold.dim_temps;



----------------------------------------------------------------------------
------------------------- Table N°7 : gold.fait_pret  ----------------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS gold.fait_pret ;
CREATE TABLE gold.fait_pret    
(
    DT_TEMPS              DATE NOT NULL,
	ID_CLIENT    		  VARCHAR(50) NOT NULL,
	CD_TYPE_PRET          VARCHAR(10) NOT NULL  ,
	CD_PERIODICITE_REMB   VARCHAR(10) NOT NULL,

    ID_PRET                INTEGER NOT NULL,
    
	MONTANT_PRET    		NUMERIC(18,2) NOT NULL,
	TAUX_INTERET    		NUMERIC(18,2) NOT NULL,
	DUREE_MOIS    			INTEGER NOT NULL,
	NOMBRE_ECHEANCE    		INTEGER NOT NULL,		

    CONSTRAINT pk_fait_pret PRIMARY KEY (ID_PRET)
);

-- Supprimer des données existantes
truncate table gold.fait_pret;


insert into gold.fait_pret
select t.DT_TEMPS, ID_CLIENT, CD_TYPE_PRET, CD_PERIODICITE_REMB, ID_PRET, MONTANT_PRET, TAUX_INTERET, DUREE_MOIS, NOMBRE_ECHEANCE
from silver.fait_pret p
    inner join silver.dim_temps t on p.ID_DIM_TEMPS = t.ID_DIM_TEMPS
    inner join silver.dim_type_pret tp on p.ID_DIM_TYPE_PRET = tp.ID_DIM_TYPE_PRET
    inner join silver.dim_periodicite_remb pr on p.ID_DIM_PERIODICITE_REMB = pr.ID_DIM_PERIODICITE_REMB
    inner join silver.dim_client c on p.ID_DIM_CLIENT = c.ID_DIM_CLIENT
order by ID_PRET;

-- Sélection des données
select * from gold.fait_pret;



----------------------------------------------------------------------------
----------------------- Table N°8 : gold.fait_echeancier  ------------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS gold.fait_echeancier ;
CREATE TABLE gold.fait_echeancier    
(
    DT_TEMPS              DATE NOT NULL,
	ID_CLIENT    		  VARCHAR(50) NOT NULL,
	CD_TYPE_PRET          VARCHAR(10) NOT NULL,
	CD_PERIODICITE_REMB   VARCHAR(10) NOT NULL,
    CD_STATUT_ECHEANCE   VARCHAR(10) NOT NULL,

    ID_PRET               INTEGER NOT NULL,
    ID_ECHEANCE           INTEGER NOT NULL,
    NUM_ECHEANCE          INTEGER NOT NULL,
    
	MONTANT_PREVU    	  NUMERIC(18,2) NOT NULL,
	INTERET_PREVU    	  NUMERIC(18,2) NOT NULL,			

    CONSTRAINT pk_fait_echeancier PRIMARY KEY (ID_ECHEANCE)
);

-- Supprimer des données existantes
truncate table gold.fait_echeancier;


insert into gold.fait_echeancier
select DT_TEMPS, ID_CLIENT, CD_TYPE_PRET, CD_PERIODICITE_REMB, CD_STATUT_ECHEANCE, 
       ID_PRET, ID_ECHEANCE, NUM_ECHEANCE, MONTANT_PREVU, INTERET_PREVU
from silver.fait_echeancier p
    inner join silver.dim_temps t on p.ID_DIM_TEMPS = t.ID_DIM_TEMPS
    inner join silver.dim_type_pret tp on p.ID_DIM_TYPE_PRET = tp.ID_DIM_TYPE_PRET
    inner join silver.dim_periodicite_remb pr on p.ID_DIM_PERIODICITE_REMB = pr.ID_DIM_PERIODICITE_REMB
    inner join silver.dim_client c on p.ID_DIM_CLIENT = c.ID_DIM_CLIENT
    inner join silver.dim_statut_echeance se on p.ID_DIM_STATUT_ECHEANCE = se.ID_DIM_STATUT_ECHEANCE
order by ID_ECHEANCE;

-- Sélection des données
select * from gold.fait_echeancier order by ID_ECHEANCE;



----------------------------------------------------------------------------
---------------------- Table N°9 : gold.fait_remboursement  ----------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS gold.fait_remboursement ;
CREATE TABLE gold.fait_remboursement    
(
    DT_TEMPS              DATE NOT NULL,
	ID_CLIENT    		  VARCHAR(50) NOT NULL,
	CD_TYPE_PRET          VARCHAR(10) NOT NULL,
	CD_PERIODICITE_REMB   VARCHAR(10) NOT NULL,
    CD_STATUT_ECHEANCE    VARCHAR(10) NOT NULL,
    CD_MODE_PAIEMENT      VARCHAR(10) NOT NULL,

    ID_PRET                    INTEGER NOT NULL,
    ID_ECHEANCE                INTEGER NOT NULL,
    NUM_ECHEANCE               INTEGER NOT NULL,
    ID_REMB                    INTEGER NOT NULL,
    
	MONTANT_PAYE      		   NUMERIC(18,2) NOT NULL,
	CAPITAL_PAYE    		   NUMERIC(18,2) NOT NULL,			
    INTERET_PAYE    		   NUMERIC(18,2) NOT NULL,			

    CONSTRAINT pk_fait_remboursement PRIMARY KEY (ID_REMB)
);

-- Supprimer des données existantes
truncate table gold.fait_remboursement;


insert into gold.fait_remboursement
select DT_TEMPS, ID_CLIENT, CD_TYPE_PRET, CD_PERIODICITE_REMB, CD_STATUT_ECHEANCE, CD_MODE_PAIEMENT,
       ID_PRET, ID_ECHEANCE, NUM_ECHEANCE, ID_REMB, MONTANT_PAYE, CAPITAL_PAYE, INTERET_PAYE
from silver.fait_remboursement r
    inner join silver.dim_temps t on r.ID_DIM_TEMPS = t.ID_DIM_TEMPS
    inner join silver.dim_type_pret tp on r.ID_DIM_TYPE_PRET = tp.ID_DIM_TYPE_PRET
    inner join silver.dim_periodicite_remb pr on r.ID_DIM_PERIODICITE_REMB = pr.ID_DIM_PERIODICITE_REMB
    inner join silver.dim_client c on r.ID_DIM_CLIENT = c.ID_DIM_CLIENT
    inner join silver.dim_statut_echeance se on r.ID_DIM_STATUT_ECHEANCE = se.ID_DIM_STATUT_ECHEANCE
    inner join silver.dim_mode_paiement mp on r.ID_DIM_MODE_PAIEMENT = mp.ID_DIM_MODE_PAIEMENT
order by ID_REMB;

-- Sélection des données
select * from gold.fait_remboursement order by ID_REMB;




SELECT 'dim_client' AS t, COUNT(*) FROM gold.dim_client
UNION ALL SELECT 'dim_temps', COUNT(*) FROM gold.dim_temps
UNION ALL SELECT 'fait_pret', COUNT(*) FROM gold.fait_pret
UNION ALL SELECT 'fait_echeancier', COUNT(*) FROM gold.fait_echeancier
UNION ALL SELECT 'fait_remboursement', COUNT(*) FROM gold.fait_remboursement;




SELECT c.LB_NOM_REGION,
       p.CD_TYPE_PRET,
       COUNT(*)                 AS nb_prets,
       SUM(p.MONTANT_PRET)      AS montant_total,
       ROUND(AVG(p.TAUX_INTERET), 2) AS taux_moyen
FROM gold.fait_pret p
JOIN gold.dim_client c ON p.ID_CLIENT = c.ID_CLIENT
GROUP BY c.LB_NOM_REGION, p.CD_TYPE_PRET
ORDER BY montant_total DESC
LIMIT 10;