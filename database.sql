CREATE DATABASE IF NOT EXISTS gestion_resto CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE gestion_resto;

-- Table Utilisateur (Section 2.7, 4.2)
CREATE TABLE utilisateur (
    id INT AUTO_INCREMENT PRIMARY KEY,
    login VARCHAR(50) NOT NULL UNIQUE,
    mot_de_passe VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

-- Table Categorie (Section 2.1, 4.2)
CREATE TABLE categorie (
    id INT AUTO_INCREMENT PRIMARY KEY,
    libelle VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- Table Produit (Section 2.1, 4.2)
CREATE TABLE produit (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    categorie_id INT NOT NULL,
    prix_vente DECIMAL(10,2) NOT NULL,
    stock_actuel INT NOT NULL DEFAULT 0,
    seuil_alerte INT NOT NULL DEFAULT 5,
    FOREIGN KEY (categorie_id) REFERENCES categorie(id) ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Table Commande (Section 2.3, 4.2)
CREATE TABLE commande (
    id INT AUTO_INCREMENT PRIMARY KEY,
    date_commande DATETIME DEFAULT CURRENT_TIMESTAMP,
    etat ENUM('EN_COURS', 'VALIDÉE', 'ANNULÉE') NOT NULL DEFAULT 'EN_COURS',
    total DECIMAL(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB;

-- Table LigneCommande (Section 2.3, 4.2)
CREATE TABLE ligne_commande (
    id INT AUTO_INCREMENT PRIMARY KEY,
    commande_id INT NOT NULL,
    produit_id INT NOT NULL,
    quantite INT NOT NULL,
    prix_unitaire DECIMAL(10,2) NOT NULL,
    montant_ligne DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (commande_id) REFERENCES commande(id) ON DELETE CASCADE,
    FOREIGN KEY (produit_id) REFERENCES produit(id) ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Insertion d'un utilisateur par défaut pour le test (Mot de passe haché : "admin123")
INSERT INTO utilisateur (login, mot_de_passe) 
VALUES ('admin', '$2y$10$t3XyGZ4pG0rX7V9Q6/gK1O2W7kZp2Uj2yJgMhC8D3E4F5G6H7I8J.');