USE eshop;

INSERT INTO categorie (nom) VALUES
                                ('Freinage'),
                                ('Moteur'),
                                ('Filtration'),
                                ('Éclairage'),
                                ('Suspension');

INSERT INTO produit (categorie_id, nom, description, prix, stock, image) VALUES
-- Freinage
(1, 'Plaquettes de frein avant', 'Jeu de 4 plaquettes pour essieu avant, compatibles la plupart des citadines.', 34.90, 25, 'plaquettes-frein.jpg'),
(1, 'Disques de frein avant', 'Paire de disques ventilés, diamètre 280 mm.', 79.90, 12, 'disques-frein.jpg'),
(1, 'Liquide de frein DOT 4', 'Bidon de 1 L, point d''ébullition élevé.', 12.50, 40, 'liquide-frein.jpg'),

-- Moteur
(2, 'Kit de distribution', 'Courroie, galets et pompe à eau. À remplacer selon les préconisations du constructeur.', 149.00, 8, 'kit-distribution.jpg'),
(2, 'Bougies d''allumage (x4)', 'Lot de 4 bougies iridium, longue durée.', 39.90, 30, 'bougies.jpg'),
(2, 'Huile moteur 5W30', 'Bidon de 5 L, huile synthétique pour moteurs essence et diesel.', 42.00, 35, 'huile-moteur.jpg'),

-- Filtration
(3, 'Filtre à huile', 'Filtre à visser, à changer à chaque vidange.', 9.90, 50, 'filtre-huile.jpg'),
(3, 'Filtre à air', 'Filtre panneau, améliore la respiration du moteur.', 14.90, 45, 'filtre-air.jpg'),
(3, 'Filtre d''habitacle', 'Filtre à charbon actif, retient pollens et odeurs.', 17.90, 40, 'filtre-habitacle.jpg'),

-- Éclairage
(4, 'Ampoules H7 (x2)', 'Paire d''ampoules halogènes 12 V 55 W.', 15.90, 60, 'ampoules-h7.jpg'),
(4, 'Phare avant gauche', 'Bloc optique complet avec réglage électrique.', 189.00, 4, 'phare-avant.jpg'),

-- Suspension
(5, 'Amortisseurs avant (x2)', 'Paire d''amortisseurs à gaz, confort et tenue de route.', 119.00, 10, 'amortisseurs.jpg'),
(5, 'Biellette de barre stabilisatrice', 'Biellette avant, côté gauche ou droit.', 19.90, 20, 'biellette.jpg');