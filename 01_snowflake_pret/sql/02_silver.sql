USE ROLE      ACCOUNTADMIN;
USE WAREHOUSE COMPUTE_WH;
USE DATABASE  IPRET;


-- Création du schéma de la zone Silver
CREATE SCHEMA SILVER;

-- Utilisation du schéma 
USE SCHEMA    IPRET.SILVER;


----------------------------------------------------------------------------
-------------------- Table N°1 : silver.dim_type_client  -------------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS silver.dim_type_client ;
CREATE TABLE silver.dim_type_client    
(
    ID_DIM_TYPE_CLIENT          INTEGER  NOT NULL,
	CD_TYPE_CLIENT              VARCHAR(10) NOT NULL,
	LB_TYPE_CLIENT    	        VARCHAR(100) NOT NULL,  
    CONSTRAINT pk_dim_type_client PRIMARY KEY (ID_DIM_TYPE_CLIENT),
	CONSTRAINT uk_dim_type_client UNIQUE (CD_TYPE_CLIENT)
);

-- Supprimer les données existantes
TRUNCATE TABLE silver.dim_type_client;

-- Insertion des données
insert into silver.dim_type_client (ID_DIM_TYPE_CLIENT, CD_TYPE_CLIENT, LB_TYPE_CLIENT)
select 
    ROW_NUMBER() OVER (ORDER BY CD_TYPE_CLIENT) AS ID_DIM_TYPE_CLIENT, CD_TYPE_CLIENT, LB_TYPE_CLIENT
from bronze.type_client;

-- Sélection des données
select  *
from silver.dim_type_client;


----------------------------------------------------------------------------
--------------------- Table N°2 : bronze.dim_type_pret  --------------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS silver.dim_type_pret  ;
CREATE TABLE silver.dim_type_pret    
(
    ID_DIM_TYPE_PRET         INTEGER NOT NULL,
	CD_TYPE_PRET             VARCHAR(10) NOT NULL  ,
	LB_TYPE_PRET             VARCHAR(100) NOT NULL,
    CONSTRAINT pk_dim_type_pret PRIMARY KEY (ID_DIM_TYPE_PRET),
	CONSTRAINT uk_dim_type_pret UNIQUE (CD_TYPE_PRET)
);

-- Supprimer les données existantes
truncate silver.dim_type_pret;

-- Insertion des données
insert into silver.dim_type_pret (ID_DIM_TYPE_PRET, CD_TYPE_PRET, LB_TYPE_PRET)
select ROW_NUMBER() OVER (ORDER BY CD_TYPE_PRET) AS ID_DIM_TYPE_PRET,*
from bronze.type_pret;

-- Sélection des données
select *
from silver.dim_type_pret;



----------------------------------------------------------------------------
------------------ Table N°3 : silver.dim_statut_echeance  -----------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS silver.dim_statut_echeance ;
CREATE TABLE silver.dim_statut_echeance    
(
    ID_DIM_STATUT_ECHEANCE         INTEGER NOT NULL,
	CD_STATUT_ECHEANCE             VARCHAR(10) NOT NULL  ,
	LB_STATUT_ECHEANCE             VARCHAR(100) NOT NULL ,
    CONSTRAINT pk_dim_statut_echeance PRIMARY KEY (ID_DIM_STATUT_ECHEANCE),
	CONSTRAINT uk_dim_statut_echeance UNIQUE (CD_STATUT_ECHEANCE)
);

-- Supprimer les données existantes
truncate silver.dim_statut_echeance;

-- Insertion des données
insert into silver.dim_statut_echeance (ID_DIM_STATUT_ECHEANCE, CD_STATUT_ECHEANCE, LB_STATUT_ECHEANCE)
select ROW_NUMBER() OVER (ORDER BY CD_STATUT_ECHEANCE) AS ID_DIM_STATUT_ECHEANCE,*
from bronze.statut_echeance;

-- Sélection des données
select *
from silver.dim_statut_echeance;



----------------------------------------------------------------------------
------------------ Table N°4 : silver.dim_periodicite_remb  ----------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS silver.dim_periodicite_remb ;
CREATE TABLE silver.dim_periodicite_remb    
(
    ID_DIM_PERIODICITE_REMB        INTEGER NOT NULL,
	CD_PERIODICITE_REMB            VARCHAR(10) NOT NULL,
	LB_PERIODICITE_REMB            VARCHAR(100) NOT NULL,
    CONSTRAINT pk_dim_periodicite_remb PRIMARY KEY (ID_DIM_PERIODICITE_REMB),
	CONSTRAINT uk_dim_periodicite_remb UNIQUE (CD_PERIODICITE_REMB)
);

-- Supprimer les données existantes
truncate silver.dim_periodicite_remb;

-- Insertion des données
insert into silver.dim_periodicite_remb (ID_DIM_PERIODICITE_REMB, CD_PERIODICITE_REMB, LB_PERIODICITE_REMB)
select ROW_NUMBER() OVER (ORDER BY CD_PERIODICITE_REMB) AS ID_DIM_PERIODICITE_REMB, * 
from bronze.periodicite_remb;

-- Sélection des données
select *
from silver.dim_periodicite_remb;



----------------------------------------------------------------------------
-------------------- Table N°5 : silver.dim_mode_paiement  ------------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS silver.dim_mode_paiement ;
CREATE TABLE silver.dim_mode_paiement    
(
    ID_DIM_MODE_PAIEMENT    INTEGER NOT NULL,
	CD_MODE_PAIEMENT        VARCHAR(10) NOT NULL,
	LB_MODE_PAIEMENT        VARCHAR(100) NOT NULL,
    CONSTRAINT pk_dim_mode_paiement PRIMARY KEY (ID_DIM_MODE_PAIEMENT),
	CONSTRAINT uk_dim_mode_paiement UNIQUE (CD_MODE_PAIEMENT)  
);

-- Supprimer les données existantes
truncate silver.dim_mode_paiement;

-- Insertion des données
insert into silver.dim_mode_paiement (ID_DIM_MODE_PAIEMENT, CD_MODE_PAIEMENT, LB_MODE_PAIEMENT)
select ROW_NUMBER() OVER (ORDER BY CD_MODE_PAIEMENT) AS ID_DIM_MODE_PAIEMENT,  * 
from bronze.mode_paiement;

-- Sélection des données
select *
from silver.dim_mode_paiement;



----------------------------------------------------------------------------
------------------------ Table N°6 : silver.dim_pays  ----------------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS silver.dim_pays ;
CREATE TABLE silver.dim_pays    
(
    ID_DIM_PAYS        INTEGER NOT NULL,
	CD_PAYS            VARCHAR(10) NOT NULL,
	LB_NOM_PAYS        VARCHAR(100) NOT NULL,
    CONSTRAINT pk_dim_pays PRIMARY KEY (ID_DIM_PAYS),
	CONSTRAINT uk_dim_pays UNIQUE (CD_PAYS)  
);

-- Supprimer les données existantes
truncate silver.dim_pays;

-- Insertion des données. Un seul pays
insert into silver.dim_pays (ID_DIM_PAYS, CD_PAYS, LB_NOM_PAYS)
values (1, 'FR', 'France');

-- Liste des pays
select * from silver.dim_pays;



----------------------------------------------------------------------------
----------------------- Table N°7 : silver.dim_region  ---------------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS silver.dim_region ;
CREATE TABLE silver.dim_region    
(
    ID_DIM_REGION        INTEGER NOT NULL,
	CD_REGION            VARCHAR(10) NOT NULL,
	LB_NOM_REGION        VARCHAR(100) NOT NULL,
    ID_DIM_PAYS_FK       INTEGER NOT NULL,
    CONSTRAINT pk_dim_region PRIMARY KEY (ID_DIM_REGION),
	CONSTRAINT uk_dim_region UNIQUE (CD_REGION)  
);

-- Supprimer les données existantes
truncate silver.dim_region;

-- Insertion des données. Un seul pays
insert into silver.dim_region (ID_DIM_REGION, CD_REGION, LB_NOM_REGION, ID_DIM_PAYS_FK)
WITH select_distinct_region as
(
    select distinct code_region, nom_region
    from bronze.file_zone_geographique
    order by code_region
)
select ROW_NUMBER() OVER (ORDER BY code_region) AS ID_DIM_REGION, code_region, nom_region, 1 as ID_DIM_PAYS_FK
from select_distinct_region
order by code_region;

-- Liste des pays
select * from silver.dim_region;



----------------------------------------------------------------------------
-------------------- Table N°8 : silver.dim_departement  -------------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS silver.dim_departement ;
CREATE TABLE silver.dim_departement    
(
    ID_DIM_DEPT        INTEGER NOT NULL,
	CD_DEPT            VARCHAR(10) NOT NULL,
	LB_NOM_DEPT        VARCHAR(100) NOT NULL,
    ID_DIM_REGION_FK   INTEGER NOT NULL,
    CONSTRAINT pk_dim_departement PRIMARY KEY (ID_DIM_DEPT),
	CONSTRAINT uk_dim_departement UNIQUE (CD_DEPT)  
);

-- Supprimer les données existantes
truncate silver.dim_departement;

-- Insertion des données. Un seul pays
insert into silver.dim_departement (ID_DIM_DEPT, CD_DEPT, LB_NOM_DEPT, ID_DIM_REGION_FK)
WITH select_distinct_departement as
(
    select  distinct 
            CASE WHEN length(code_departement) = 1 THEN LPAD(code_departement,2, '0') ELSE code_departement END AS code_departement, 
            nom_departement, code_region
    from bronze.file_zone_geographique
    order by code_departement
)
select ROW_NUMBER() OVER (ORDER BY code_departement) AS ID_DIM_DEPT, code_departement, nom_departement, 
       r.ID_DIM_REGION as ID_DIM_REGION_FK
from select_distinct_departement d
    left outer join silver.dim_region r on d.code_region = r.cd_region
order by code_departement;

-- Liste des pays
select * from silver.dim_departement;


----------------------------------------------------------------------------
-------------------- Table N°9 : silver.dim_code_postal  -------------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS silver.dim_code_postal ;
CREATE TABLE silver.dim_code_postal    
(
    ID_DIM_POSTAL       INTEGER NOT NULL,
	CD_POSTAL           VARCHAR(10) NOT NULL,
    ID_DIM_DEPT_FK      INTEGER NOT NULL,
    CONSTRAINT pk_dim_code_postal PRIMARY KEY (ID_DIM_POSTAL),
	CONSTRAINT uk_dim_code_postal UNIQUE (CD_POSTAL)  
);

-- Supprimer les données existantes
truncate silver.dim_code_postal;

-- Insertion des données. Un seul pays
insert into silver.dim_code_postal (ID_DIM_POSTAL, CD_POSTAL, ID_DIM_DEPT_FK)
WITH select_all_code_postal as
(
    select distinct LPAD(code_postal,5,'0') as code_postal, CASE WHEN length(code_departement) = 1 THEN LPAD(code_departement,2, '0') ELSE code_departement END AS code_departement
    from bronze.file_zone_geographique
    order by code_postal
),
select_distinct_code_postal as 
(
    select code_postal, code_departement, row_number() over (partition by code_postal  order by code_departement) as num_row
    from select_all_code_postal 
)
select ROW_NUMBER() OVER (ORDER BY code_departement) AS ID_DIM_POSTAL, code_postal,  
       d.ID_DIM_DEPT as ID_DIM_DEPT_FK
from select_distinct_code_postal cp
    left outer join silver.dim_departement d on cp.code_departement = d.cd_dept
where num_row = 1
order by code_departement;

-- Liste des codes postaux
select * from silver.dim_code_postal;




----------------------------------------------------------------------------
----------------------- Table N°10 : silver.dim_client  --------------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS silver.dim_client ;
CREATE TABLE silver.dim_client    
(
    ID_DIM_CLIENT       INTEGER NOT NULL,

    ID_CLIENT    		VARCHAR(50) NOT NULL,
	NOM_CLIENT    		VARCHAR(100) NOT NULL,
	PRENOM_CLIENT    	VARCHAR(50) NOT NULL,
	TELEPHONE_CLIENT    VARCHAR(100) NOT NULL,
	EMAIL_CLIENT    	VARCHAR(50) NOT NULL,
    ACTIF    			VARCHAR(10)  ,
    
	ID_DIM_POSTAL       INTEGER NOT NULL,      -- CD_POSTAL_CLIENT
	ID_DIM_TYPE_CLIENT  INTEGER  NOT NULL,     -- CD_TYPE_CLIENT		

    CONSTRAINT pk_dim_client PRIMARY KEY (ID_DIM_CLIENT),
	CONSTRAINT uk_dim_client UNIQUE (ID_CLIENT)  
);

-- Supprimer les données existantes
truncate silver.dim_client;

-- Insertion des données
insert into silver.dim_client (ID_DIM_CLIENT, ID_CLIENT, NOM_CLIENT, PRENOM_CLIENT, TELEPHONE_CLIENT, EMAIL_CLIENT, ACTIF, ID_DIM_POSTAL, ID_DIM_TYPE_CLIENT)
select ROW_NUMBER() OVER (ORDER BY ID_CLIENT::INTEGER) AS ID_DIM_CLIENT, ID_CLIENT, NOM_CLIENT, PRENOM_CLIENT, TELEPHONE_CLIENT, EMAIL_CLIENT, ACTIF, 
       cp.ID_DIM_POSTAL as ID_DIM_POSTAL_FK,
       tc.ID_DIM_TYPE_CLIENT as ID_DIM_TYPE_CLIENT_FK
from bronze.client c
    left outer join silver.dim_code_postal cp on c.CD_POSTAL_CLIENT = cp.CD_POSTAL
    left outer join silver.dim_type_client tc on c.CD_TYPE_CLIENT = tc.CD_TYPE_CLIENT
order by ID_CLIENT::INTEGER;


-- Insertion des données
select * from silver.dim_client;



----------------------------------------------------------------------------
----------------------- Table N°11 : silver.dim_temps  --------------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS silver.dim_temps ;
CREATE TABLE silver.dim_temps    
(
    ID_DIM_TEMPS       INTEGER NOT NULL,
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
    
    CONSTRAINT pk_dim_temps PRIMARY KEY (ID_DIM_TEMPS),
	CONSTRAINT uk_dim_temps UNIQUE (DT_TEMPS)  
);

-- Supprimer des données existantes
truncate table silver.dim_temps;

-- Insertion des données 
INSERT INTO silver.dim_temps
WITH generate_date as
(
    SELECT 
        DATEADD(day, seq4(), '2015-01-01') AS DT_TEMPS
    FROM TABLE(GENERATOR(ROWCOUNT => 4383))
)

select 
    TO_NUMBER(TO_CHAR(DT_TEMPS, 'YYYYMMDD')) AS ID_DIM_TEMPS,
    DT_TEMPS, 
    DAY(DT_TEMPS) AS NB_JOUR, 
    DECODE(DAYOFWEEK(DT_TEMPS),
    0, 'Dimanche',
    1, 'Lundi',
    2, 'Mardi',
    3, 'Mercredi',
    4, 'Jeudi',
    5, 'Vendredi',
    6, 'Samedi'
    ) AS LB_JOUR, 
    MONTH(DT_TEMPS) AS NB_MOIS, 

    DECODE(MONTH(DT_TEMPS),
            1, 'Janvier',
            2, 'Février',
            3, 'Mars',
            4, 'Avril',
            5, 'Mai',
            6, 'Juin',
            7, 'Juillet',
            8, 'Août',
            9, 'Septembre',
            10, 'Octobre',
            11, 'Novembre',
            12, 'Décembre'
    ) AS  LB_MOIS, 

    DECODE(MONTH(DT_TEMPS),
    1, 'Janv',
    2, 'Fév',
    3, 'Mars',
    4, 'Avril',
    5, 'Mai',
    6, 'Juin',
    7, 'Juil',
    8, 'Août',
    9, 'Sept',
    10, 'Oct',
    11, 'Nov',
    12, 'Déc'
        ) AS  LB_MOIS_COURT,                                                                                                                                                                                                                                                                                                                                                                                           
    QUARTER(DT_TEMPS) AS NB_TRIMESTRE,
    'T' ||  QUARTER(DT_TEMPS) AS LB_TRIMESTRE,
    
    CASE WHEN QUARTER(DT_TEMPS) IN (1,2) THEN 1 ELSE 2 END AS NB_SEMESTRE,
    'S' ||  CASE WHEN QUARTER(DT_TEMPS) IN (1,2) THEN 1 ELSE 2 END AS LB_SEMESTRE, 
    YEAR(DT_TEMPS) AS NB_ANNEE
from generate_date;                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
-- Sélection des données
select * from silver.dim_temps;


----------------------------------------------------------------------------
----------------------- Table N°12 : silver.fait_pret  --------------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS silver.fait_pret ;
CREATE TABLE silver.fait_pret    
(
    ID_FAIT_PRET               INTEGER NOT NULL,

    ID_DIM_TEMPS    	       INTEGER NOT NULL,
	ID_DIM_CLIENT    	       INTEGER NOT NULL,
	ID_DIM_TYPE_PRET           INTEGER NOT NULL,
	ID_DIM_PERIODICITE_REMB    INTEGER NOT NULL,

    ID_PRET                    INTEGER NOT NULL,
    
	MONTANT_PRET    		   NUMERIC(18,2) NOT NULL,
	TAUX_INTERET    		   NUMERIC(18,2) NOT NULL,
	DUREE_MOIS    			   INTEGER NOT NULL,
	NOMBRE_ECHEANCE    		   INTEGER NOT NULL,		

    CONSTRAINT pk_fait_pret PRIMARY KEY (ID_FAIT_PRET),
	CONSTRAINT uk_fait_pret UNIQUE (ID_PRET), 
    CONSTRAINT fk_dim_temps FOREIGN KEY (ID_DIM_TEMPS) REFERENCES silver.dim_temps(ID_DIM_TEMPS), 
    CONSTRAINT fk_dim_client FOREIGN KEY (ID_DIM_CLIENT) REFERENCES silver.dim_client(ID_DIM_CLIENT),
    CONSTRAINT fk_dim_type_pret FOREIGN KEY (ID_DIM_TYPE_PRET) REFERENCES silver.dim_type_pret(ID_DIM_TYPE_PRET),
    CONSTRAINT fk_dim_periodicite_remb FOREIGN KEY (ID_DIM_PERIODICITE_REMB) REFERENCES silver.dim_periodicite_remb (ID_DIM_PERIODICITE_REMB)
);

-- Supprimer les données existantes
truncate silver.fait_pret;

-- Insertion des données
insert into silver.fait_pret
select 
    ROW_NUMBER() OVER (ORDER BY ID_PRET::INTEGER) AS ID_FAIT_PRET,
    ID_DIM_TEMPS,    -- DATE_PRET
    ID_DIM_CLIENT,   -- ID_CLIENT
    ID_DIM_TYPE_PRET, -- CD_TYPE_PRET
    ID_DIM_PERIODICITE_REMB, -- CD_PERIODICITE_REMB
    ID_PRET :: INTEGER AS ID_PRET, 
    MONTANT_PRET :: NUMERIC(18,2) AS MONTANT_PRET, 
    TAUX_INTERET :: NUMERIC(18,2) AS TAUX_INTERET, 
    DUREE_MOIS :: INTEGER AS DUREE_MOIS, 
    NOMBRE_ECHEANCE :: INTEGER AS NOMBRE_ECHEANCE
from bronze.pret p
    left outer join silver.dim_temps t on p.DATE_PRET = t.DT_TEMPS
    left outer join silver.dim_client c on p.ID_CLIENT = c.ID_CLIENT
    left outer join silver.dim_type_pret tp on p.CD_TYPE_PRET = tp.CD_TYPE_PRET
    left outer join silver.dim_periodicite_remb pr on p.CD_PERIODICITE_REMB = pr.CD_PERIODICITE_REMB
    ;

-- Sélection des données
SELECT *
from silver.fait_pret;


----------------------------------------------------------------------------
--------------------- Table N°13 : silver.fait_echeancier  -----------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS silver.fait_echeancier ;
CREATE TABLE silver.fait_echeancier    
(
    ID_FAIT_ECHEANCIER         INTEGER NOT NULL,

    ID_DIM_TEMPS    	       INTEGER NOT NULL,
	ID_DIM_CLIENT    	       INTEGER NOT NULL,
	ID_DIM_TYPE_PRET           INTEGER NOT NULL,
	ID_DIM_PERIODICITE_REMB    INTEGER NOT NULL,
    ID_DIM_STATUT_ECHEANCE     INTEGER NOT NULL,

    ID_PRET                    INTEGER NOT NULL,
    ID_ECHEANCE                INTEGER NOT NULL,
    NUM_ECHEANCE               INTEGER NOT NULL,
    
	MONTANT_PREVU    		   NUMERIC(18,2) NOT NULL,
	INTERET_PREVU    		   NUMERIC(18,2) NOT NULL,			

    CONSTRAINT pk_fait_echeancier PRIMARY KEY (ID_FAIT_ECHEANCIER),
	CONSTRAINT uk_fait_echeancier UNIQUE (ID_ECHEANCE), 
    
    CONSTRAINT fk_dim_temps FOREIGN KEY (ID_DIM_TEMPS) REFERENCES silver.dim_temps(ID_DIM_TEMPS), 
    CONSTRAINT fk_dim_client FOREIGN KEY (ID_DIM_CLIENT) REFERENCES silver.dim_client(ID_DIM_CLIENT),
    CONSTRAINT fk_dim_type_pret FOREIGN KEY (ID_DIM_TYPE_PRET) REFERENCES silver.dim_type_pret(ID_DIM_TYPE_PRET),
    CONSTRAINT fk_dim_periodicite_remb FOREIGN KEY (ID_DIM_PERIODICITE_REMB) REFERENCES silver.dim_periodicite_remb (ID_DIM_PERIODICITE_REMB), 
    CONSTRAINT fk_dim_ststut_echeance FOREIGN KEY (ID_DIM_STATUT_ECHEANCE) REFERENCES silver.dim_statut_echeance (ID_DIM_STATUT_ECHEANCE)
);

-- Supprimer les données existantes
truncate silver.fait_echeancier;

-- Insertion des données
insert into silver.fait_echeancier
select 
    ROW_NUMBER() OVER (ORDER BY ID_ECHEANCE::INTEGER) AS ID_FAIT_ECHEANCIER,
    
    ID_DIM_TEMPS,    -- DATE_ECHEANCE
    ID_DIM_CLIENT,   -- ID_CLIENT
    ID_DIM_TYPE_PRET, -- CD_TYPE_PRET
    ID_DIM_PERIODICITE_REMB, -- CD_PERIODICITE_REMB
    ID_DIM_STATUT_ECHEANCE, 
    
    e.ID_PRET :: INTEGER AS ID_PRET, 
    ID_ECHEANCE :: INTEGER AS ID_ECHEANCE, 
    NUM_ECHEANCE :: INTEGER AS NUM_ECHEANCE, 
    
    MONTANT_PREVU :: NUMERIC(18,2) AS MONTANT_PREVU, 
    INTERET_PREVU :: NUMERIC(18,2) AS INTERET_PREVU
    
from bronze.echeancier e
    inner join bronze.pret p on e.ID_PRET = p.ID_PRET
    left outer join silver.dim_temps t on e.DATE_ECHEANCE = t.DT_TEMPS
    left outer join silver.dim_client c on p.ID_CLIENT = c.ID_CLIENT
    left outer join silver.dim_type_pret tp on p.CD_TYPE_PRET = tp.CD_TYPE_PRET
    left outer join silver.dim_periodicite_remb pr on p.CD_PERIODICITE_REMB = pr.CD_PERIODICITE_REMB
    left outer join silver.dim_statut_echeance se on e.CD_STATUT_ECHEANCE = se.CD_STATUT_ECHEANCE
    ;

-- Sélection des données
SELECT *
from silver.fait_echeancier;





----------------------------------------------------------------------------
--------------------- Table N°14 : silver.fait_remboursement  -----------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS silver.fait_remboursement ;
CREATE TABLE silver.fait_remboursement    
(
    ID_FAIT_REMBOURSEMENT      INTEGER NOT NULL,

    ID_DIM_TEMPS    	       INTEGER NOT NULL,
	ID_DIM_CLIENT    	       INTEGER NOT NULL,
	ID_DIM_TYPE_PRET           INTEGER NOT NULL,
	ID_DIM_PERIODICITE_REMB    INTEGER NOT NULL,
    ID_DIM_STATUT_ECHEANCE     INTEGER NOT NULL,
    ID_DIM_MODE_PAIEMENT       INTEGER NOT NULL,
    
    ID_PRET                    INTEGER NOT NULL,
    ID_ECHEANCE                INTEGER NOT NULL,
    NUM_ECHEANCE               INTEGER NOT NULL,
    ID_REMB                    INTEGER NOT NULL,
    
	MONTANT_PAYE      		   NUMERIC(18,2) NOT NULL,
	CAPITAL_PAYE    		   NUMERIC(18,2) NOT NULL,			
    INTERET_PAYE    		   NUMERIC(18,2) NOT NULL,
    
    CONSTRAINT pk_fait_remboursement PRIMARY KEY (ID_FAIT_REMBOURSEMENT),
	CONSTRAINT uk_fait_remboursement UNIQUE (ID_REMB), 
    
    CONSTRAINT fk_dim_temps FOREIGN KEY (ID_DIM_TEMPS) REFERENCES silver.dim_temps(ID_DIM_TEMPS), 
    CONSTRAINT fk_dim_client FOREIGN KEY (ID_DIM_CLIENT) REFERENCES silver.dim_client(ID_DIM_CLIENT),
    CONSTRAINT fk_dim_type_pret FOREIGN KEY (ID_DIM_TYPE_PRET) REFERENCES silver.dim_type_pret(ID_DIM_TYPE_PRET),
    CONSTRAINT fk_dim_periodicite_remb FOREIGN KEY (ID_DIM_PERIODICITE_REMB) REFERENCES silver.dim_periodicite_remb (ID_DIM_PERIODICITE_REMB), 
    CONSTRAINT fk_dim_ststut_echeance FOREIGN KEY (ID_DIM_STATUT_ECHEANCE) REFERENCES silver.dim_statut_echeance (ID_DIM_STATUT_ECHEANCE),
    CONSTRAINT fk_dim_mode_paiement FOREIGN KEY (ID_DIM_MODE_PAIEMENT) REFERENCES silver.dim_mode_paiement (ID_DIM_MODE_PAIEMENT)
);


-- Supprimer les données existantes
truncate silver.fait_remboursement;

-- Insertion des données
insert into silver.fait_remboursement
select 
    ROW_NUMBER() OVER (ORDER BY ID_REMB::INTEGER) AS ID_FAIT_REMBOURSEMENT,
    
    ID_DIM_TEMPS,    -- DATE_ECHEANCE
    ID_DIM_CLIENT,   -- ID_CLIENT
    ID_DIM_TYPE_PRET, -- CD_TYPE_PRET
    ID_DIM_PERIODICITE_REMB, -- CD_PERIODICITE_REMB
    ID_DIM_STATUT_ECHEANCE, 
    ID_DIM_MODE_PAIEMENT, 
    
    p.ID_PRET :: INTEGER AS ID_PRET, 
    e.ID_ECHEANCE :: INTEGER AS ID_ECHEANCE, 
    NUM_ECHEANCE :: INTEGER AS NUM_ECHEANCE, 
    ID_REMB  :: INTEGER AS ID_REMB, 
    
    MONTANT_PAYE :: NUMERIC(18,2) AS MONTANT_PAYE, 
    CAPITAL_PAYE :: NUMERIC(18,2) AS CAPITAL_PAYE,
    INTERET_PAYE :: NUMERIC(18,2) AS INTERET_PAYE,
    
from bronze.remboursement r 
    inner join bronze.echeancier e on e.ID_ECHEANCE = r.ID_ECHEANCE
    inner join bronze.pret p on e.ID_PRET = p.ID_PRET
    left outer join silver.dim_temps t on e.DATE_ECHEANCE = t.DT_TEMPS
    left outer join silver.dim_client c on p.ID_CLIENT = c.ID_CLIENT
    left outer join silver.dim_type_pret tp on p.CD_TYPE_PRET = tp.CD_TYPE_PRET
    left outer join silver.dim_periodicite_remb pr on p.CD_PERIODICITE_REMB = pr.CD_PERIODICITE_REMB
    left outer join silver.dim_statut_echeance se on e.CD_STATUT_ECHEANCE = se.CD_STATUT_ECHEANCE
    left outer join silver.dim_mode_paiement mp on r.CD_MODE_PAIEMENT = mp.CD_MODE_PAIEMENT
    ;

-- Sélection des données
SELECT *
from silver.fait_remboursement;



SELECT 'PRET' AS t,          (SELECT COUNT(*) FROM bronze.pret)          AS bronze, (SELECT COUNT(*) FROM silver.fait_pret)          AS silver
UNION ALL SELECT 'ECHEANCIER',    (SELECT COUNT(*) FROM bronze.echeancier),    (SELECT COUNT(*) FROM silver.fait_echeancier)
UNION ALL SELECT 'REMBOURSEMENT', (SELECT COUNT(*) FROM bronze.remboursement), (SELECT COUNT(*) FROM silver.fait_remboursement)
UNION ALL SELECT 'CLIENT',        (SELECT COUNT(*) FROM bronze.client),        (SELECT COUNT(*) FROM silver.dim_client);
                                                                                                                                                                                                                                                                                                                                                                                           