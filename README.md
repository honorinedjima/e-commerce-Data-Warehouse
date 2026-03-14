e-commerce-Data-Warehouse est un projet de conception et de mise en œuvre d’un entrepôt de données (Data Warehouse) pour une entreprise de vente en ligne.

Il vise à transformer des données transactionnelles issues d’un système OLTP en informations décisionnelles structurées, afin de répondre aux besoins d’analyse des services Finances et Logistique.

Le projet couvre l’ensemble du processus ETL (Extract, Transform, Load) :

⦁ extraction des données depuis la base source,

⦁ transformation (nettoyage, conversion des types, notamment des dates),

⦁ chargement dans un Data Warehouse modélisé en schéma en étoile.

Il inclut la création des tables de dimensions, des tables de faits, ainsi que des vues analytiques permettant la génération de rapports décisionnels (chiffre d’affaires, remises, délais de livraison, performances logistiques, etc.).

Les scripts SQL nécessaires à la création, au chargement et à l’exploitation du Data Warehouse se trouvent dans les fichiers dans ce projets gitHub.

Le dépôt inclut également la documentation suivante :

⦁ fiche_utilisateur_DecisioMarket.pdf : guide utilisateur de l’application DecisioMarket, permettant d’exploiter les vues analytiques du Data Warehouse

⦁ fiche-Technique-d-exploitation_DecisioMarket.pdf : fiche technique d’exploitation décrivant l’installation et l’architecture technique de l’application
