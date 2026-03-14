-- III.	Création des vues analytiques pour les rapports du service Finance et du service Livraison
	-- 1.	Rapports service Finance (F1 à F8)
		--	F1 : Liste décroissante des produits avec les plus grosses remises avec le client concerné et l’information sur le nom de l’employé de la commande
CREATE OR REPLACE VIEW F1_produits_remises AS
SELECT
p.nomprod AS produit,
c.societe AS client,
e.nom AS nomEmploye,
e.prenom AS prenomEmploye,
f.remise,
d.annee,
d.trimestre,
d.mois
FROM fait_vente f
JOIN dim_produit p ON f.id_produit = p.id_produit
JOIN dim_client c ON f.id_client = c.id_client
JOIN dim_employe e ON f.id_employe = e.id_employe
JOIN dim_date d ON f.id_date = d.id_date
ORDER BY f.remise DESC;


		--	F2 : Liste du chiffre d’affaires par produit avec sous-totaux par catégorie de produit
CREATE OR REPLACE VIEW f2_ca_produit_categorie AS
SELECT
p.categorie,
p.nomprod AS produit,
SUM(f.montant) AS chiffre_affaires,
d.annee,
d.trimestre,
d.mois
FROM fait_vente f
JOIN dim_produit p ON f.id_produit = p.id_produit
JOIN dim_date d ON f.id_date = d.id_date
GROUP BY 
p.categorie,
p.nomprod,
d.annee,
d.trimestre,
d.mois
UNION ALL
-- Sous-total par catégorie uniquement
SELECT
p.categorie,
'TOTAL CATEGORIE' AS produit,
SUM(f.montant) AS chiffre_affaires,
d.annee,
d.trimestre,
d.mois
FROM fait_vente f
JOIN dim_produit p ON f.id_produit = p.id_produit
JOIN dim_date d ON f.id_date = d.id_date
GROUP BY 
p.categorie,
d.annee,
d.trimestre,
d.mois
ORDER BY
categorie,
produit,
annee,
trimestre,
mois;


		--	F3 : Liste du chiffre d’affaires par pays avec le total des frais de port
CREATE OR REPLACE VIEW f3_ca_pays_fraisport AS
SELECT
c.pays,
SUM(f.montant) AS chiffre_affaires,
SUM(f.frais_port) AS total_frais_port,
d.annee,
d.trimestre,
d.mois
FROM fait_vente f
JOIN dim_client c ON f.id_client = c.id_client
JOIN dim_date d ON f.id_date = d.id_date
GROUP BY c.pays, d.annee, d.trimestre, d.mois;


		--	F4 : Liste du chiffre d’affaires transporté par transporteur
CREATE OR REPLACE VIEW f4_ca_transporteur AS
SELECT
t.nomtran,
SUM(f.montant) AS chiffre_affaires,
d.annee,
d.trimestre,
d.mois
FROM fait_vente f
JOIN dim_transporteur t ON f.id_transporteur = t.id_transporteur
JOIN dim_date d ON f.id_date = d.id_date
GROUP BY t.nomtran, d.annee, d.trimestre, d.mois
ORDER BY chiffre_affaires DESC;


		--	F5 : Liste des commandes par employé avec son nom et les remises moyennes qu’il accorde par client
CREATE OR REPLACE VIEW f5_commandes_employe_remise AS
SELECT
    e.nom AS employe,
    c.societe AS client,
    COUNT(f.id_vente) AS nb_commandes,
    AVG(f.remise) AS remise_moyenne,
    d.annee,
    d.trimestre,
    d.mois
FROM fait_vente f
JOIN dim_employe e ON f.id_employe = e.id_employe
JOIN dim_client c ON f.id_client = c.id_client
JOIN dim_date d ON f.id_date = d.id_date
GROUP BY e.nom, c.societe, d.annee, d.trimestre, d.mois;


		--	F6 : Liste des chiffres d’affaires et quantités réalisés avec les produits, par fournisseur
CREATE OR REPLACE VIEW f6_ca_quantite_fournisseur AS
SELECT
fo.societe AS fournisseur,
p.nomprod AS produit,
SUM(f.montant) AS chiffre_affaires,
SUM(f.qte) AS quantite_vendue,
d.annee,
d.trimestre,
d.mois
FROM fait_vente f
JOIN dim_produit p ON f.id_produit = p.id_produit
JOIN dim_fournisseur fo ON p.id_fournisseur = fo.id_fournisseur
JOIN dim_date d ON f.id_date = d.id_date
GROUP BY fo.societe, p.nomprod, d.annee, d.trimestre, d.mois;


		--	F7 : Cumul des frais de port par transporteur avec le nombre d’expéditions
CREATE OR REPLACE VIEW f7_fraisport_transporteur AS
SELECT
t.nomtran,
SUM(f.frais_port) AS total_frais_port,
COUNT(f.id_vente) AS nb_expeditions,
d.annee,
d.trimestre,
d.mois
FROM fait_vente f
JOIN dim_transporteur t ON f.id_transporteur = t.id_transporteur
JOIN dim_date d ON f.id_date = d.id_date
GROUP BY t.nomtran, d.annee, d.trimestre, d.mois
ORDER BY total_frais_port DESC;


		--	F8 : CA et marge brute par produit
CREATE OR REPLACE VIEW f8_ca_marge_produit AS
SELECT
p.nomprod AS produit,
SUM(f.montant) AS chiffre_affaires,
SUM(f.montant - (f.qte * p.prixunit)) AS marge_brute,
d.annee,
d.trimestre,
d.mois
FROM fait_vente f
JOIN dim_produit p ON f.id_produit = p.id_produit
JOIN dim_date d ON f.id_date = d.id_date
GROUP BY p.nomprod, d.annee, d.trimestre, d.mois;


	-- 2.	Rapports service Livraison (L1 à L5)
		--	L1 : Liste des plus grands écarts entre la date d’objectif de livraison et la date d’envoi de la commande
CREATE OR REPLACE VIEW l1_ecarts_livraison AS
SELECT
f.id_livraison,
f.id_commande,
f.ecartdelai AS ecart_jours,
d.semaine,
d.mois,
d.trimestre
FROM fait_livraison f
JOIN dim_date d ON f.id_date = d.id_date
ORDER BY f.ecartdelai DESC;


		--	L2 : Liste des produits dont le niveau de réappro est déclenché (unité en stock moins unité en commande est inférieur au niveau de réappro)
CREATE OR REPLACE VIEW l2_produits_reappro AS
SELECT
p.nomprod,
p.unitstock,
p.unitescom,
p.niveaureap
FROM dim_produit p
WHERE (p.unitstock - p.unitescom) < p.niveaureap;



		--	L3 : Quantités de produit livrées par région et par ville de livraison
CREATE OR REPLACE VIEW l3_quantites_region_ville AS
SELECT
c.region,
c.ville,
SUM(f.quantitelivree) AS quantite_livree,
d.semaine,
d.mois,
d.trimestre
FROM fait_livraison f
JOIN dim_client c ON f.id_client = c.id_client
JOIN dim_date d ON f.id_date = d.id_date
GROUP BY c.region, c.ville, d.semaine, d.mois, d.trimestre;


		--	L4 : Liste des commandes à livrer ayant un fournisseur dans la même région
CREATE OR REPLACE VIEW l4_commandes_fournisseur_region AS
SELECT
    f.id_livraison,
    c.region AS region_client,
    fo.region AS region_fournisseur,
    p.nomprod AS produit,
    d.semaine,
    d.mois,
    d.trimestre
FROM fait_livraison f
JOIN dim_client c ON f.id_client = c.id_client
JOIN dim_produit p ON f.id_produit = p.id_produit
JOIN dim_fournisseur fo ON p.id_fournisseur = fo.id_fournisseur
JOIN dim_date d ON f.id_date = d.id_date
WHERE c.region = fo.region;


		--	L5:  Délai moyen de livraison par transporteur
CREATE OR REPLACE VIEW l5_delai_moyen_transporteur AS
SELECT
t.nomtran,
AVG(c.dateenv - c.dateobjliv) AS delai_moyen,
d.semaine,
d.mois,
d.trimestre
FROM fait_livraison f
JOIN dim_transporteur t ON f.id_transporteur = t.id_transporteur
JOIN dim_commande c ON f.id_commande = c.id_commande
JOIN dim_date d ON f.id_date = d.id_date
GROUP BY t.nomtran, d.semaine, d.mois, d.trimestre
ORDER BY delai_moyen DESC;

