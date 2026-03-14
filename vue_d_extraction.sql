-- 1.	Création des vues d’extraction 
	-- Vue : v_produit 
CREATE OR REPLACE VIEW v_produit AS
SELECT
    refprod,
    nomprod,
    nofourn,
    codecateg,
    qteparunit,
    prixunit,
    unitstock,
    unitescom,
    niveaureap,
    indisponible
FROM _produit;


	-- Vue : v_categorie
CREATE OR REPLACE VIEW v_categorie AS
SELECT
    codecateg,
    nomcateg,
    description
FROM _categorie;


	-- Vue : v_client
CREATE OR REPLACE VIEW v_client AS
SELECT
    codecli,
    societe,
    contact,
    fonction,
    adresse,
    ville,
    region,
    codepostal,
    pays,
    tel,
    fax
FROM _client;


	-- Vue : v_fournisseur
CREATE OR REPLACE VIEW v_fournisseur AS
SELECT
    nofourn,
    societe,
    contact,
    fonction,
    adresse,
    ville,
    region,
    codepostal,
    pays,
    tel,
    fax,
    pageaccueil
FROM _fournisseur;


	--	Vue : v_employe
CREATE OR REPLACE VIEW v_employe AS
SELECT
    noemp,
    nom,
    prenom,
    fonction,
    titrecourtoisie,
    datenaissance,
    dateembauche,
    adresse,
    ville,
    region,
    codepostal,
    pays,
    teldom,
    extension,
    rendcomptea
FROM _employe;



	--	Vue : v_transporteur
CREATE OR REPLACE VIEW v_transporteur AS
SELECT
    notran,
    nomtran,
    tel
FROM _transporteur;


	--	Vue : v_commande
CREATE OR REPLACE VIEW v_commande AS
SELECT
    nocom,
    codecli,
    noemp,
    TO_DATE(datecom, 'DD/MM/YYYY')     AS datecom,
    TO_DATE(dateobjliv, 'DD/MM/YYYY')  AS dateobjliv,
    TO_DATE(dateenv, 'DD/MM/YYYY')     AS dateenv,
    notran,
    port,
    destinataire,
    adrliv,
    villeliv,
    regionliv,
    codepostalliv,
    paysliv
FROM _commande;


	--	Vue : v_detailcommande
CREATE OR REPLACE VIEW v_detailcommande AS
SELECT
    nocom,
    refprod,
    prixunit,
    qte,
    remise
FROM _detailcommande;



