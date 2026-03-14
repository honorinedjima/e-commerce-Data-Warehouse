--	Activer l’extension dans ecommerce_dwh
	-- Étape 1 : Création de l’extension dans ecommerce_dwh 
CREATE EXTENSION IF NOT EXISTS postgres_fdw;

	-- Étape 2 : Créer un serveur distant vers ecommerce
CREATE SERVER ecommerce_v2_server
FOREIGN DATA WRAPPER postgres_fdw
OPTIONS (host 'localhost', dbname 'ecommerce_v2', port '5432');

	-- Étape 3 : Créer un user mapping
CREATE USER MAPPING FOR postgres
SERVER ecommerce_v2_server
OPTIONS (
    user 'user_ecommerce_v2',
    password '1234'
);


	--Étape 4 : Importer des vues dans ecommerce_dwh_v2
		--Étape 4-1 : Importer la vue v_commande dans ecommerce_dwh_v2
IMPORT FOREIGN SCHEMA public
LIMIT TO (v_commande)
FROM SERVER ecommerce_v2_server
INTO public;


		--Étape 4-2 : Importer la vue v_client dans ecommerce_dwh_v2
IMPORT FOREIGN SCHEMA public
LIMIT TO (v_client)
FROM SERVER ecommerce_v2_server
INTO public;


		--Étape 4-3 : Importer la vue v_produit dans ecommerce_dwh_v2
IMPORT FOREIGN SCHEMA public
LIMIT TO (v_produit)
FROM SERVER ecommerce_v2_server
INTO public;


		--Étape 4-4 : Importer la vue v_categorie  dans ecommerce_dwh_v2
IMPORT FOREIGN SCHEMA public
LIMIT TO (v_categorie)
FROM SERVER ecommerce_v2_server
INTO public;


		--Étape 4-5 : Importer la vue v_employe dans ecommerce_dwh_v2
IMPORT FOREIGN SCHEMA public
LIMIT TO (v_employe)
FROM SERVER ecommerce_v2_server
INTO public;


		--Étape 4-6 : Importer la vue v_transporteur dans ecommerce_dwh_v2
IMPORT FOREIGN SCHEMA public
LIMIT TO (v_transporteur)
FROM SERVER ecommerce_v2_server
INTO public;



		--Étape 4-7 : Importer la vue v_detailcommande dans ecommerce_dwh_v2
IMPORT FOREIGN SCHEMA public
LIMIT TO (v_detailcommande)
FROM SERVER ecommerce_v2_server
INTO public;


		--Étape 4-8 : Importer la vue v_fournisseur dans ecommerce_dwh_v2
IMPORT FOREIGN SCHEMA public
LIMIT TO (v_fournisseur)
FROM SERVER ecommerce_v2_server
INTO public;



-- Donner les droits de lecture depuis la base initiale
	--	Étape 1 — Droit sur le schéma
GRANT USAGE ON SCHEMA public TO user_ecommerce_v2;

	--	Étape 2 — Droit SELECT sur les vues utilisées
GRANT SELECT ON ALL TABLES IN SCHEMA public TO user_ecommerce_v2;



