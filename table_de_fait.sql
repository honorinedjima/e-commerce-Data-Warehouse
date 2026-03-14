-- 3.	Creation des tables de faits 
	--	Vente : fait_vente
CREATE TABLE fait_vente (
    id_vente SERIAL PRIMARY KEY,
    id_client INT REFERENCES dim_client(id_client),
    id_produit INT REFERENCES dim_produit(id_produit),
    id_date INT REFERENCES dim_date(id_date),
    id_transporteur INT REFERENCES dim_transporteur(id_transporteur),
   id_employe INT REFERENCES dim_employe(id_employe),
    qte INT,
    prixunit NUMERIC,
    remise NUMERIC,
    montant NUMERIC,
    frais_port NUMERIC
);

	-- NB : montant = qte × prixunit × (1 - remise)


	--	Livraison : fait_livraison
CREATE TABLE fait_livraison (
    id_livraison SERIAL PRIMARY KEY,
    id_commande INT REFERENCES dim_commande(id_commande),
    id_date INT REFERENCES dim_date(id_date),
    id_transporteur INT REFERENCES dim_transporteur(id_transporteur),
    id_client INT REFERENCES dim_client(id_client),
    id_produit INT REFERENCES dim_produit(id_produit),
    regionliv VARCHAR,
    villeliv VARCHAR,
    ecartdelai INT,
    quantitelivree INT
);
