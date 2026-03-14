--	Chargement des dimensions
	--	Dimension Date : dim_date
INSERT INTO dim_date (date_complet, annee, trimestre, mois, semaine)
SELECT DISTINCT date_value, 
    EXTRACT(YEAR FROM date_value),
    EXTRACT(QUARTER FROM date_value),
    EXTRACT(MONTH FROM date_value),
    EXTRACT(WEEK FROM date_value)
FROM (
    SELECT datecom AS date_value FROM v_commande WHERE datecom IS NOT NULL
    UNION
    SELECT dateenv AS date_value FROM v_commande WHERE dateenv IS NOT NULL
    UNION
    SELECT dateobjliv AS date_value FROM v_commande WHERE dateobjliv IS NOT NULL
) AS all_dates;


	--	Dimension Client : dim_client
INSERT INTO dim_client (codecli, societe, contact, fonction, ville, region, pays)
SELECT DISTINCT
    codecli,
    societe,
    contact,
    fonction,
    ville,
    region,
    pays
FROM v_client;


	--	Dimension Fournisseur : dim_fournisseur
INSERT INTO dim_fournisseur (nofourn, societe, contact, ville, region)
SELECT DISTINCT
    nofourn,
    societe,
    contact,
    ville,
    region
FROM v_fournisseur;


	--	Dimension Produit : dim_produit
INSERT INTO dim_produit (
    refprod,
    nomprod,
    categorie,
    prixunit,
    unitstock,
    unitescom,
    niveaureap,
    id_fournisseur
)
SELECT DISTINCT
    p.refprod,
    p.nomprod,
    c.nomcateg AS categorie,
    p.prixunit AS prix_catalogue,
	p.unitstock,
p. unitescom,
p. niveaureap,
    df.id_fournisseur
FROM v_produit p
LEFT JOIN v_categorie c ON p.codecateg = c.codecateg
LEFT JOIN dim_fournisseur df ON p.nofourn = df.nofourn;


	--	Dimension Employé : dim_employe
INSERT INTO dim_employe (noemp, nom, prenom, fonction)
SELECT DISTINCT
    noemp,
    nom,
    prenom,
    fonction
FROM v_employe;


	--	Dimension Transporteur : dim_transporteur
INSERT INTO dim_transporteur (notran, nomtran, tel)
SELECT DISTINCT
notran,
nomtran,
tel
FROM v_transporteur;


	--	Dimension Commande : dim_commande
INSERT INTO dim_commande (
    nocom,
    id_client,
    id_employe,
    id_transporteur,
    datecom,
    dateobjliv,
    dateenv,
    port,
    destinataire,
    adrliv,
    villeliv,
    regionliv,
    codepostalliv,
    paysliv
)
SELECT DISTINCT
    c.nocom,
    dc.id_client,
    de.id_employe,
    dt.id_transporteur,
    c.datecom,
    c.dateobjliv,
    c.dateenv,
    c.port,
    c.destinataire,
    c.adrliv,
    c.villeliv,
    c.regionliv,
    c.codepostalliv,
    c.paysliv
FROM v_commande c
LEFT JOIN dim_client dc
    ON c.codecli = dc.codecli
LEFT JOIN dim_employe de
    ON c.noemp = de.noemp
LEFT JOIN dim_transporteur dt
    ON c.notran = dt.notran;


	--	Chargement des tables de faits
		--	Fait Vente
INSERT INTO fait_vente (
id_client, id_produit, id_date, id_transporteur,id_employe,
qte, prixunit, remise, frais_port, montant
)
SELECT 
dc.id_client,
dp.id_produit,
dd.id_date,
dt.id_transporteur,
de.id_employe,
d.qte,
d.prixunit,
d.remise,
c.port,
(d.qte * d.prixunit * (1 - d.remise)) AS montant
FROM v_detailcommande d
JOIN v_commande c ON d.nocom = c.nocom
JOIN dim_client dc ON c.codecli = dc.codecli
JOIN dim_produit dp ON d.refprod = dp.refprod::int
JOIN dim_date dd ON c.datecom = dd.date_complet
JOIN dim_transporteur dt ON c.notran = dt.notran
JOIN dim_employe de ON c.noemp = de.noemp;


		--	Fait Livraison
INSERT INTO fait_livraison (
    id_commande,
    id_date,
    id_transporteur,
    id_client,
id_produit,
    regionliv,
    villeliv,
    ecartdelai,
    quantitelivree
)
SELECT
    dc.id_commande,
    dd.id_date,
    dc.id_transporteur,
    dc.id_client,
dp.id_produit,
    dc.regionliv,
    dc.villeliv,
    (dc.dateenv - dc.dateobjliv) AS ecartdelai,
    SUM(d.qte) AS quantitelivree
FROM dim_commande dc
JOIN v_detailcommande d 
    ON dc.nocom = d.nocom
JOIN dim_produit dp
    ON d.refprod = dp.refprod
JOIN dim_date dd 
    ON dc.dateenv = dd.date_complet
GROUP BY
    dc.id_commande,
    dd.id_date,
    dc.id_transporteur,
    dc.id_client,
    dp.id_produit,
    dc.regionliv,
    dc.villeliv,
    dc.dateenv,
    dc.dateobjliv;





