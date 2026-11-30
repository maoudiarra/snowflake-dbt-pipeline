----------------------------------------------------------------------------
--------- EP1 : Manipulation des bases de données avec Snowflake  ----------
----------------------------------------------------------------------------

-- Création de la base de données
DROP DATABASE IF EXISTS ipret;
CREATE DATABASE ipret;

-- Utilisation de la base de données
USE DATABASE ipret;

-- Création du schéma bronze
CREATE SCHEMA bronze;


-- Utilisation du schéma
USE SCHEMA bronze;

-- Utilisation du rôle ACCOUNTADMIN
USE ROLE      ACCOUNTADMIN;

--Utilsiation du warehouse COMPUTE_WH
USE WAREHOUSE COMPUTE_WH;



----------------------------------------------------------------------------
---------------------- Table N°1 : bronze.type_client  ---------------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS bronze.type_client ;
CREATE TABLE bronze.type_client    
(
	CD_TYPE_CLIENT      VARCHAR(10)   ,
	LB_TYPE_CLIENT    	VARCHAR(100)  
);


----------------------------------------------------------------------------
----------------------- Table N°2 : bronze.type_pret  ----------------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS bronze.type_pret ;
CREATE TABLE bronze.type_pret    
(
	CD_TYPE_PRET      VARCHAR(10)   ,
	LB_TYPE_PRET	  VARCHAR(100)  
);



----------------------------------------------------------------------------
-------------------- Table N°3 : bronze.statut_echeance  -------------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS bronze.statut_echeance ;
CREATE TABLE bronze.statut_echeance    
(
	CD_STATUT_ECHEANCE    VARCHAR(10)   ,
	LB_STATUT_ECHEANCE    VARCHAR(100)  
);



----------------------------------------------------------------------------
-------------------- Table N°4 : bronze.periodicite_remb  ------------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS bronze.periodicite_remb ;
CREATE TABLE bronze.periodicite_remb    
(
	CD_PERIODICITE_REMB    VARCHAR(10),
	LB_PERIODICITE_REMB    VARCHAR(100)  
);



----------------------------------------------------------------------------
-------------------- Table N°5 : bronze.mode_paiement  ------------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS bronze.mode_paiement ;
CREATE TABLE bronze.mode_paiement    
(
	CD_MODE_PAIEMENT    VARCHAR(10)   ,
	LB_MODE_PAIEMENT    VARCHAR(100)  
);



----------------------------------------------------------------------------
------------------------- Table N°6 : bronze.client  -----------------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS bronze.client ;
CREATE TABLE bronze.client    
(
	ID_CLIENT    		VARCHAR(50)   ,
	NOM_CLIENT    		VARCHAR(100)  ,

	PRENOM_CLIENT    	VARCHAR(50)   ,
	TELEPHONE_CLIENT    VARCHAR(100)  ,

	EMAIL_CLIENT    	VARCHAR(50)   ,
	CD_POSTAL_CLIENT    VARCHAR(100)  ,

	LB_PAYS_CLIENT    	VARCHAR(50)   ,
	ACTIF    			VARCHAR(10)  ,
	CD_TYPE_CLIENT 		VARCHAR(10)
);



----------------------------------------------------------------------------
------------------------- Table N°6 : bronze.client  -----------------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS bronze.client ;
CREATE TABLE bronze.client    
(
	ID_CLIENT    		VARCHAR(50)   ,
	NOM_CLIENT    		VARCHAR(100)  ,

	PRENOM_CLIENT    	VARCHAR(50)   ,
	TELEPHONE_CLIENT    VARCHAR(100)  ,

	EMAIL_CLIENT    	VARCHAR(50)   ,
	CD_POSTAL_CLIENT    VARCHAR(100)  ,

	LB_PAYS_CLIENT    	VARCHAR(50)   ,
	ACTIF    			VARCHAR(10)  ,
	CD_TYPE_CLIENT 		VARCHAR(10)
);



----------------------------------------------------------------------------
-------------------------- Table N°7 : bronze.pret  ------------------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS bronze.pret ;
CREATE TABLE bronze.pret    
(
	ID_PRET    				VARCHAR(10),
	DATE_PRET    			VARCHAR(20),

	ID_CLIENT    			VARCHAR(50),
	CD_TYPE_PRET      		VARCHAR(10),
	CD_PERIODICITE_REMB     VARCHAR(10),

	MONTANT_PRET    		VARCHAR(10),
	TAUX_INTERET    		VARCHAR(10),
	DUREE_MOIS    			VARCHAR(10),
	NOMBRE_ECHEANCE    		VARCHAR(10) 
);



----------------------------------------------------------------------------
----------------------- Table N°8 : bronze.echeancier  ---------------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS bronze.echeancier ;
CREATE TABLE bronze.echeancier    
(
	ID_ECHEANCE				VARCHAR(50),
	DATE_ECHEANCE  			VARCHAR(20),

	NUM_ECHEANCE   			VARCHAR(50),
	ID_PRET		      		VARCHAR(10),
	CD_STATUT_ECHEANCE	    VARCHAR(10),

	MONTANT_PREVU    		VARCHAR(10),
	INTERET_PREVU    		VARCHAR(10)
);



----------------------------------------------------------------------------
--------------------- Table N°9 : bronze.remboursement  --------------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS bronze.remboursement ;
CREATE TABLE bronze.remboursement    
(
	ID_REMB				VARCHAR(50),
	DATE_REMB  			VARCHAR(20),

	ID_ECHEANCE   		VARCHAR(50),
	CD_MODE_PAIEMENT	VARCHAR(10),
	

	MONTANT_PAYE    	VARCHAR(10),
	CAPITAL_PAYE    	VARCHAR(10),
	INTERET_PAYE    	VARCHAR(10)
);



----------------------------------------------------------------------------
---------------- Table N°10 : bronze.file_zone_geographique  ---------------
----------------------------------------------------------------------------
DROP TABLE IF EXISTS bronze.file_zone_geographique ;
CREATE TABLE bronze.file_zone_geographique    
(
	code_commune_postal	VARCHAR(10),
	nom_commune_postal  VARCHAR(100),
	code_postal   		VARCHAR(10),
	nom_commune_complet	VARCHAR(100),
	code_departement    VARCHAR(10),
	nom_departement    	VARCHAR(100),
	code_region    		VARCHAR(10),
	nom_region    		VARCHAR(100)
);



----------------------------------------------------------------------------
--------------------- Création d'un format de fichier  ---------------------
----------------------------------------------------------------------------
CREATE FILE FORMAT PIPE_CSV_ONEHEADER
    TYPE                           = 'CSV'
    FIELD_DELIMITER                = '|'
    RECORD_DELIMITER               = '\n'
    SKIP_HEADER                    = 1;



----------------------------------------------------------------------------
----- Création d'un stage interne pour stocker les différents fichiers -----
----------------------------------------------------------------------------
CREATE STAGE COPY_TEMP_DATA
    FILE_FORMAT = (FORMAT_NAME=PIPE_CSV_ONEHEADER);


----------------------------------------------------------------------------
--------- Ajout des fichiers dans le stage (à lancer dans snowsql) ---------
----------------------------------------------------------------------------

/*
-- 
PUT 'file://Chemin d'accès du fichier/TB_TYPE_CLIENT.csv' @COPY_TEMP_DATA AUTO_COMPRESS =FALSE;
PUT 'file://Chemin d'accès du fichier/TB_TYPE_PRET.csv' @COPY_TEMP_DATA AUTO_COMPRESS =FALSE;
PUT 'file://Chemin d'accès du fichier/TB_STATUT_ECHEANCE.csv' @COPY_TEMP_DATA AUTO_COMPRESS =FALSE;
PUT 'file://Chemin d'accès du fichier/TB_MODE_PAIEMENT.csv' @COPY_TEMP_DATA AUTO_COMPRESS =FALSE;
PUT 'file://Chemin d'accès du fichier/TB_PERIODICITE_REMB.csv' @COPY_TEMP_DATA AUTO_COMPRESS =FALSE;
PUT 'file://Chemin d'accès du fichier/TB_CLIENT.csv' @COPY_TEMP_DATA AUTO_COMPRESS =FALSE;
PUT 'file://Chemin d'accès du fichier/TB_PRET.csv' @COPY_TEMP_DATA AUTO_COMPRESS =FALSE;
PUT 'file://Chemin d'accès du fichier/TB_ECHEANCIER.csv' @COPY_TEMP_DATA AUTO_COMPRESS =FALSE;
PUT 'file://Chemin d'accès du fichier/TB_REMBOURSEMENT.csv' @COPY_TEMP_DATA AUTO_COMPRESS =FALSE;
PUT 'file://Chemin d'accès du fichier/FILE_ZONE_GEOGRAPHIQUE.csv' @COPY_TEMP_DATA AUTO_COMPRESS =FALSE;
*/


----------------------------------------------------------------------------
--------- Insertion des données dans les tables de la zone bronze ---------
----------------------------------------------------------------------------
-- TYPE_CLIENT
COPY INTO BRONZE.TYPE_CLIENT
FROM @COPY_TEMP_DATA
files = ('TB_TYPE_CLIENT.csv')
FORCE =TRUE;

SELECT *
FROM BRONZE.TYPE_CLIENT;




-- TYPE_PRET
COPY INTO BRONZE.TYPE_PRET
FROM @COPY_TEMP_DATA
files = ('TB_TYPE_PRET.csv')
FORCE =TRUE;

SELECT *
FROM BRONZE.TYPE_PRET;




-- STATUT_ECHEANCE
COPY INTO BRONZE.STATUT_ECHEANCE
FROM @COPY_TEMP_DATA
files = ('TB_STATUT_ECHEANCE.csv')
FORCE =TRUE;

SELECT *
FROM BRONZE.STATUT_ECHEANCE;




-- MODE_PAIEMENT
COPY INTO BRONZE.MODE_PAIEMENT
FROM @COPY_TEMP_DATA
files = ('TB_MODE_PAIEMENT.csv')
FORCE =TRUE;

SELECT *
FROM BRONZE.MODE_PAIEMENT;


-- PERIODICITE_REMB
COPY INTO BRONZE.PERIODICITE_REMB
FROM @COPY_TEMP_DATA
files = ('TB_PERIODICITE_REMB.csv')
FORCE =TRUE;

SELECT *
FROM BRONZE.PERIODICITE_REMB;




-- CLIENT
COPY INTO BRONZE.CLIENT
FROM @COPY_TEMP_DATA
files = ('TB_CLIENT.csv')
FORCE =TRUE;

SELECT *
FROM BRONZE.CLIENT;


-- PRET
COPY INTO BRONZE.PRET
FROM @COPY_TEMP_DATA
files = ('TB_PRET.csv')
FORCE =TRUE;

SELECT *
FROM  BRONZE.PRET;



-- ECHEANCIER
COPY INTO BRONZE.ECHEANCIER
FROM @COPY_TEMP_DATA
files = ('TB_ECHEANCIER.csv')
FORCE =TRUE;

SELECT *
FROM BRONZE.ECHEANCIER;


-- REMBOURSEMENT
COPY INTO BRONZE.REMBOURSEMENT
FROM @COPY_TEMP_DATA
files = ('TB_REMBOURSEMENT.csv')
FORCE =TRUE;

SELECT *
FROM BRONZE.REMBOURSEMENT;



-- ZONE GEOGRAPHIQUE
COPY INTO BRONZE.FILE_ZONE_GEOGRAPHIQUE
FROM @COPY_TEMP_DATA
files = ('FILE_ZONE_GEOGRAPHIQUE.csv')
FORCE =TRUE;

SELECT *
FROM BRONZE.FILE_ZONE_GEOGRAPHIQUE;