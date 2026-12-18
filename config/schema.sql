CREATE DATABASE IF NOT EXISTS eshop CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE eshop;

DROP TABLE IF EXISTS ligne_commande;
DROP TABLE IF EXISTS commande;
DROP TABLE IF EXISTS produit;
DROP TABLE IF EXISTS categorie;
DROP TABLE IF EXISTS utilisateur;

CREATE TABLE utilisateur (
                             id            INT AUTO_INCREMENT PRIMARY KEY,
                             nom           VARCHAR(100) NOT NULL,
                             prenom        VARCHAR(100) NOT NULL,
                             email         VARCHAR(255) NOT NULL UNIQUE,      -- e-mail unique
                             mot_de_passe  VARCHAR(255) NOT NULL,             -- haché avec password_hash()
                             role          ENUM('client', 'admin') NOT NULL DEFAULT 'client',
                             cree_le       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE categorie (
                           id   INT AUTO_INCREMENT PRIMARY KEY,
                           nom  VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE produit (
                         id            INT AUTO_INCREMENT PRIMARY KEY,
                         categorie_id  INT NOT NULL,
                         nom           VARCHAR(150) NOT NULL,
                         description   TEXT,
                         prix          DECIMAL(10, 2) NOT NULL CHECK (prix >= 0),
                         stock         INT NOT NULL DEFAULT 0 CHECK (stock >= 0),
                         image         VARCHAR(255),                      -- nom du fichier dans public/assets/images
    -- RESTRICT : impossible de supprimer une catégorie qui contient encore des produits
                         FOREIGN KEY (categorie_id) REFERENCES categorie(id) ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE commande (
                          id              INT AUTO_INCREMENT PRIMARY KEY,
                          utilisateur_id  INT NOT NULL,
                          date_commande   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
                          total           DECIMAL(10, 2) NOT NULL,         -- calculé côté serveur à la validation
                          FOREIGN KEY (utilisateur_id) REFERENCES utilisateur(id) ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Table d'association entre commandes et produits
CREATE TABLE ligne_commande (
                                commande_id    INT NOT NULL,
                                produit_id     INT NOT NULL,
                                quantite       INT NOT NULL CHECK (quantite >= 1),
                                prix_unitaire  DECIMAL(10, 2) NOT NULL,          -- prix au moment de l'achat
                                PRIMARY KEY (commande_id, produit_id),           -- un produit n'apparaît qu'une fois par commande
                                FOREIGN KEY (commande_id) REFERENCES commande(id) ON DELETE CASCADE,
    -- RESTRICT : impossible de supprimer un produit présent dans une commande
                                FOREIGN KEY (produit_id)  REFERENCES produit(id)  ON DELETE RESTRICT
) ENGINE=InnoDB;