-- 2.	Création des tables de dimension
	--	Dimension Temps : dim_date
CREATE TABLE dim_date (
    id_date SERIAL PRIMARY KEY,
    date_complet DATE,
    annee INT,
    trimestre INT,
    mois INT,
    semaine INT
);


	--	Dimension Client : dim_client
CREATE TABLE dim_client (
    id_client SERIAL PRIMARY KEY,
    codecli VARCHAR,
    societe VARCHAR,
    contact VARCHAR,
    fonction VARCHAR,
    ville VARCHAR,
    region VARCHAR,
    pays VARCHAR
);

	--	Dimension Fournisseur : dim_fournisseur
CREATE TABLE dim_fournisseur (
    id_fournisseur SERIAL PRIMARY KEY,
    nofourn INT ,
    societe VARCHAR,
    contact VARCHAR,
    ville VARCHAR,
    region VARCHAR
);

	--	Dimension Produit : dim_produit
CREATE TABLE dim_produit (
    id_produit SERIAL PRIMARY KEY,
    refprod INT,
    nomprod VARCHAR,
    categorie VARCHAR,
    prixunit NUMERIC,
    unitstock NUMERIC, 
    unitescom NUMERIC,
    niveaureap NUMERIC,
    id_fournisseur INT REFERENCES dim_fournisseur(id_fournisseur)
);


	--	Dimension Employé : dim_employe
CREATE TABLE dim_employe (
    id_employe SERIAL PRIMARY KEY,
    noemp INT,
    nom VARCHAR,
    prenom VARCHAR,
    fonction VARCHAR
);


	--	Dimension Transporteur : dim_transporteur
CREATE TABLE dim_transporteur (
    id_transporteur SERIAL PRIMARY KEY,
    notran INT,
    nomtran VARCHAR,
    tel VARCHAR
);


	--	Dimension COMMANDE : dim_commande
CREATE TABLE dim_commande (
    id_commande SERIAL PRIMARY KEY,
    nocom INT,
    id_client INT REFERENCES dim_client(id_client), 
    id_employe INT REFERENCES dim_employe(id_employe), 
    id_transporteur INT REFERENCES dim_transporteur(id_transporteur),
    datecom Date, 
    dateobjliv Date, 
    dateenv Date, 
    port INT,
    destinataire VARCHAR, 
    adrliv VARCHAR, 
    villeliv VARCHAR, 
    regionliv VARCHAR, 
    codepostalliv VARCHAR, 
    paysliv VARCHAR
);






