
CREATE DATABASE IF NOT EXISTS eshop CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE eshop;

DROP TABLE IF EXISTS ligne_commande;
DROP TABLE IF EXISTS commande;
DROP TABLE IF EXISTS produit;
DROP TABLE IF EXISTS utilisateur;

CREATE TABLE utilisateur (
                             id            INT AUTO_INCREMENT PRIMARY KEY,
                             nom           VARCHAR(100) NOT NULL,
                             email         VARCHAR(255) NOT NULL UNIQUE,
                             mot_de_passe  VARCHAR(255) NOT NULL,           -- haché avec password_hash()
                             role          ENUM('client', 'admin') NOT NULL DEFAULT 'client',
                             cree_le       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE produit (
                         id           INT AUTO_INCREMENT PRIMARY KEY,
                         nom          VARCHAR(150) NOT NULL,
                         description  TEXT,
                         prix         DECIMAL(10, 2) NOT NULL,
                         stock        INT NOT NULL DEFAULT 0,
                         image        VARCHAR(255),                     -- nom du fichier dans public/images
                         cree_le      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE commande (
                          id              INT AUTO_INCREMENT PRIMARY KEY,
                          utilisateur_id  INT NOT NULL,
                          total           DECIMAL(10, 2) NOT NULL,
                          statut          VARCHAR(20) NOT NULL DEFAULT 'en_attente',
                          cree_le         DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
                          FOREIGN KEY (utilisateur_id) REFERENCES utilisateur(id)
) ENGINE=InnoDB;

CREATE TABLE ligne_commande (
                                id             INT AUTO_INCREMENT PRIMARY KEY,
                                commande_id    INT NOT NULL,
                                produit_id     INT NOT NULL,
                                quantite       INT NOT NULL,
                                prix_unitaire  DECIMAL(10, 2) NOT NULL,        -- prix au moment de l'achat
                                FOREIGN KEY (commande_id) REFERENCES commande(id) ON DELETE CASCADE,
                                FOREIGN KEY (produit_id)  REFERENCES produit(id)
) ENGINE=InnoDB;