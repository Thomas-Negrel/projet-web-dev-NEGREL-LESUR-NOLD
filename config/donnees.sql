USE eshop;

INSERT INTO categorie (nom) VALUES
                                ('Freinage'),      -- 1
                                ('Filtres'),       -- 2
                                ('Batteries'),     -- 3
                                ('Suspension'),    -- 4
                                ('Moteur'),        -- 5
                                ('Essuyage');      -- 6

INSERT INTO produit (categorie_id, nom, description, prix, stock, image) VALUES
-- Freinage
(1, 'Plaquettes de frein avant', 'Jeu de 4 plaquettes pour essieu avant, compatibles la plupart des citadines.', 34.90, 25, 'plaquettes-frein.jpg'),
(1, 'Disques de frein avant', 'Paire de disques ventilés, diamètre 280 mm.', 79.90, 12, 'disques-frein.jpg'),
(1, 'Liquide de frein DOT 4', 'Bidon de 1 L, point d''ébullition élevé.', 12.50, 40, 'liquide-frein.jpg'),

-- Filtres
(2, 'Filtre à huile', 'Filtre à visser, à changer à chaque vidange.', 9.90, 50, 'filtre-huile.jpg'),
(2, 'Filtre à air', 'Filtre panneau, améliore la respiration du moteur.', 14.90, 45, 'filtre-air.jpg'),
(2, 'Filtre d''habitacle', 'Filtre à charbon actif, retient pollens et odeurs.', 17.90, 40, 'filtre-habitacle.jpg'),

-- Batteries
(3, 'Batterie 12 V 60 Ah', 'Batterie sans entretien pour citadines et compactes, 540 A au démarrage.', 89.90, 10, 'batterie-60ah.jpg'),
(3, 'Batterie 12 V 74 Ah', 'Batterie renforcée pour berlines et diesels, 680 A au démarrage.', 119.00, 6, 'batterie-74ah.jpg'),
(3, 'Chargeur de batterie', 'Chargeur automatique 6/12 V avec mode maintien de charge.', 49.90, 0, 'chargeur-batterie.jpg'),

-- Suspension
(4, 'Amortisseurs avant (x2)', 'Paire d''amortisseurs à gaz, confort et tenue de route.', 119.00, 10, 'amortisseurs.jpg'),
(4, 'Biellette de barre stabilisatrice', 'Biellette avant, côté gauche ou droit.', 19.90, 20, 'biellette.jpg'),

-- Moteur
(5, 'Kit de distribution', 'Courroie, galets et pompe à eau. À remplacer selon les préconisations du constructeur.', 149.00, 8, 'kit-distribution.jpg'),
(5, 'Bougies d''allumage (x4)', 'Lot de 4 bougies iridium, longue durée.', 39.90, 30, 'bougies.jpg'),
(5, 'Huile moteur 5W30', 'Bidon de 5 L, huile synthétique pour moteurs essence et diesel.', 42.00, 35, 'huile-moteur.jpg'),

-- Essuyage
(6, 'Balais d''essuie-glace avant (x2)', 'Paire de balais plats 600 / 450 mm, silencieux et sans traces.', 24.90, 30, 'balais-essuie-glace.jpg'),
(6, 'Balai d''essuie-glace arrière', 'Balai 350 mm avec adaptateur universel.', 11.90, 25, 'balai-arriere.jpg'),
(6, 'Lave-glace hiver', 'Bidon de 5 L, efficace jusqu''à -20 °C.', 8.90, 3, 'lave-glace.jpg');