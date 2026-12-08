-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : localhost
-- Généré le : mar. 08 déc. 2026 à 13:45
-- Version du serveur : 10.11.19-MariaDB
-- Version de PHP : 8.4.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `EXO2`
--

-- --------------------------------------------------------

--
-- Structure de la table `client`
--

CREATE TABLE `client` (
  `n_cl` int(11) NOT NULL,
  `nom_cl` varchar(50) NOT NULL,
  `adresse_cl` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `client`
--

INSERT INTO `client` (`n_cl`, `nom_cl`, `adresse_cl`) VALUES
(1, 'Rakoto', 'Antananarivo'),
(2, 'Rabe', 'Toamasina'),
(3, 'Rasoa', 'Antsirabe'),
(4, 'Andria', 'Fianarantsoa'),
(5, 'Ravel', 'Mahajanga'),
(6, 'Razafy', 'Toliara'),
(7, 'Rakotondra', 'Antsiranana'),
(8, 'Randria', 'Morondava'),
(9, 'Rasolo', 'Ambositra'),
(10, 'Andriamamy', 'Manakara'),
(11, 'Rabemanana', 'Sambava'),
(12, 'Rakotobe', 'Nosy Be'),
(13, 'Razafy', 'Ambatondrazaka'),
(14, 'Andrianina', 'Moramanga'),
(15, 'Ravelonarivo', 'Brickaville'),
(16, 'Rakotonirina', 'Farafangana'),
(17, 'Rasolofonirina', 'Tsiroanomandidy'),
(18, 'Randriamalala', 'Maintirano'),
(19, 'Razafindrazaka', 'Antalaha'),
(20, 'Rakotoarisoa', 'Vangaindrano'),
(21, 'Andriantsara', 'Vohemar'),
(22, 'Raveloson', 'Betioky'),
(23, 'Rakotondrabe', 'Miandrivazo'),
(24, 'Rasamoelina', 'Fenoarivo'),
(25, 'Randrianasolo', 'Sakaraha');

-- --------------------------------------------------------

--
-- Structure de la table `article`
--

CREATE TABLE `article` (
  `n_art` int(11) NOT NULL,
  `nom_art` varchar(50) NOT NULL,
  `prix_achat_art` decimal(10,2) DEFAULT NULL,
  `prix_vente_art` decimal(10,2) DEFAULT NULL,
  `poids_art` decimal(10,2) DEFAULT NULL,
  `coul_art` varchar(30) DEFAULT NULL,
  `stock_art` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `article`
--

INSERT INTO `article` (`n_art`, `nom_art`, `prix_achat_art`, `prix_vente_art`, `poids_art`, `coul_art`, `stock_art`) VALUES
(1, 'Article 1', 10.00, 15.00, 0.50, 'Rouge', NULL),
(2, 'Article 2', 20.00, 30.00, 1.00, 'Bleu', NULL),
(3, 'Article 3', 5.00, 8.00, 0.20, 'Vert', NULL),
(4, 'Article 4', 50.00, 75.00, 2.50, 'Noir', NULL),
(5, 'Article 5', 15.00, 22.00, 0.80, 'Blanc', NULL),
(6, 'Article 6', 100.00, 150.00, 5.00, 'Gris', NULL),
(7, 'Article 7', 2.00, 4.00, 0.10, 'Jaune', NULL),
(8, 'Article 8', 30.00, 45.00, 1.50, 'Orange', NULL),
(9, 'Article 9', 12.00, 18.00, 0.60, 'Violet', NULL),
(10, 'Article 10', 8.00, 12.00, 0.40, 'Rose', NULL),
(11, 'Article 11', 25.00, 40.00, 1.20, 'Marron', NULL),
(12, 'Article 12', 60.00, 90.00, 3.00, 'Bleu', NULL),
(13, 'Article 13', 18.00, 28.00, 0.90, 'Vert', NULL),
(14, 'Article 14', 22.00, 35.00, 1.10, 'Rouge', NULL),
(15, 'Article 15', 45.00, 68.00, 2.00, 'Noir', NULL),
(16, 'Article 16', 7.00, 10.00, 0.30, 'Blanc', NULL),
(17, 'Article 17', 35.00, 55.00, 1.80, 'Gris', NULL),
(18, 'Article 18', 90.00, 135.00, 4.50, 'Jaune', NULL),
(19, 'Article 19', 11.00, 16.00, 0.50, 'Orange', NULL),
(20, 'Article 20', 28.00, 42.00, 1.40, 'Violet', NULL),
(21, 'Article 21', 55.00, 82.00, 2.80, 'Rose', NULL),
(22, 'Article 22', 14.00, 21.00, 0.70, 'Marron', NULL),
(23, 'Article 23', 80.00, 120.00, 4.00, 'Bleu', NULL),
(24, 'Article 24', 3.00, 5.00, 0.10, 'Vert', NULL),
(25, 'Article 25', 40.00, 60.00, 2.20, 'Rouge', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `fournisseur`
--

CREATE TABLE `fournisseur` (
  `n_four` int(11) NOT NULL,
  `nom_four` varchar(50) NOT NULL,
  `adresse_four` varchar(255) DEFAULT NULL,
  `telephone_four` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `fournisseur`
--

INSERT INTO `fournisseur` (`n_four`, `nom_four`, `adresse_four`, `telephone_four`) VALUES
(1, 'Rakoto Company', 'Zone Industrielle 1', NULL),
(2, 'Rabe Import', 'Zone Industrielle 2', NULL),
(3, 'Rasoa Distribution', 'Zone Industrielle 3', NULL),
(4, 'Andria Trading', 'Zone Industrielle 4', NULL),
(5, 'Ravel Export', 'Zone Industrielle 5', NULL),
(6, 'Razafy Group', 'Zone Industrielle 6', NULL),
(7, 'Rakotondra SAS', 'Zone Industrielle 7', NULL),
(8, 'Randria Corp', 'Zone Industrielle 8', NULL),
(9, 'Rasolo Ltd', 'Zone Industrielle 9', NULL),
(10, 'Andriamamy Inc', 'Zone Industrielle 10', NULL),
(11, 'Rabemanana SARL', 'Zone Industrielle 11', NULL),
(12, 'Rakotobe Ent', 'Zone Industrielle 12', NULL),
(13, 'Razafy & Fils', 'Zone Industrielle 13', NULL),
(14, 'Andrianina Co', 'Zone Industrielle 14', NULL),
(15, 'Ravelonarivo SA', 'Zone Industrielle 15', NULL),
(16, 'Rakotonirina Freres', 'Zone Industrielle 16', NULL),
(17, 'Rasolofonirina', 'Zone Industrielle 17', NULL),
(18, 'Randriamalala', 'Zone Industrielle 18', NULL),
(19, 'Razafindrazaka', 'Zone Industrielle 19', NULL),
(20, 'Rakotoarisoa', 'Zone Industrielle 20', NULL),
(21, 'Andriantsara', 'Zone Industrielle 21', NULL),
(22, 'Raveloson', 'Zone Industrielle 22', NULL),
(23, 'Rakotondrabe', 'Zone Industrielle 23', NULL),
(24, 'Rasamoelina', 'Zone Industrielle 24', NULL),
(25, 'Randrianasolo', 'Zone Industrielle 25', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `commande`
--

CREATE TABLE `commande` (
  `n_cde` int(11) NOT NULL,
  `n_cl` int(11) DEFAULT NULL,
  `date_cde` date DEFAULT NULL,
  `n_four` int(11) DEFAULT NULL,
  `mode_paiement` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `commande`
--

INSERT INTO `commande` (`n_cde`, `n_cl`, `date_cde`, `n_four`, `mode_paiement`) VALUES
(1, 1, '2023-10-01', 1, NULL),
(2, 2, '2023-10-02', 2, NULL),
(3, 3, '2023-10-03', 3, NULL),
(4, 4, '2023-10-04', 4, NULL),
(5, 5, '2023-10-05', 5, NULL),
(6, 6, '2023-10-06', 6, NULL),
(7, 7, '2023-10-07', 7, NULL),
(8, 8, '2023-10-08', 8, NULL),
(9, 9, '2023-10-09', 9, NULL),
(10, 10, '2023-10-10', 10, NULL),
(11, 11, '2023-10-11', 11, NULL),
(12, 12, '2023-10-12', 12, NULL),
(13, 13, '2023-10-13', 13, NULL),
(14, 14, '2023-10-14', 14, NULL),
(15, 15, '2023-10-15', 15, NULL),
(16, 16, '2023-10-16', 16, NULL),
(17, 17, '2023-10-17', 17, NULL),
(18, 18, '2023-10-18', 18, NULL),
(19, 19, '2023-10-19', 19, NULL),
(20, 20, '2023-10-20', 20, NULL),
(21, 21, '2023-10-21', 21, NULL),
(22, 22, '2023-10-22', 22, NULL),
(23, 23, '2023-10-23', 23, NULL),
(24, 24, '2023-10-24', 24, NULL),
(25, 25, '2023-10-25', 25, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `ligne_cde`
--

CREATE TABLE `ligne_cde` (
  `n_cde` int(11) NOT NULL,
  `n_ligne` int(11) NOT NULL,
  `n_art` int(11) DEFAULT NULL,
  `qte_cde` int(11) DEFAULT NULL,
  `remise_ligne` decimal(5,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `ligne_cde`
--

INSERT INTO `ligne_cde` (`n_cde`, `n_ligne`, `n_art`, `qte_cde`, `remise_ligne`) VALUES
(1, 1, 1, 2, NULL),
(1, 2, 2, 1, NULL),
(2, 1, 3, 5, NULL),
(2, 2, 4, 1, NULL),
(3, 1, 5, 3, NULL),
(3, 2, 6, 1, NULL),
(4, 1, 7, 10, NULL),
(4, 2, 8, 2, NULL),
(5, 1, 9, 4, NULL),
(5, 2, 10, 2, NULL),
(6, 1, 11, 1, NULL),
(6, 2, 12, 1, NULL),
(7, 1, 13, 2, NULL),
(7, 2, 14, 3, NULL),
(8, 1, 15, 1, NULL),
(8, 2, 16, 6, NULL),
(9, 1, 17, 2, NULL),
(9, 2, 18, 1, NULL),
(10, 1, 19, 5, NULL),
(10, 2, 20, 2, NULL),
(11, 1, 21, 1, NULL),
(11, 2, 22, 4, NULL),
(12, 1, 23, 1, NULL),
(12, 2, 24, 8, NULL),
(13, 1, 25, 2, NULL),
(13, 2, 1, 1, NULL),
(14, 1, 2, 3, NULL),
(14, 2, 3, 2, NULL),
(15, 1, 4, 1, NULL),
(15, 2, 5, 5, NULL),
(16, 1, 6, 1, NULL),
(16, 2, 7, 10, NULL),
(17, 1, 8, 2, NULL),
(17, 2, 9, 3, NULL),
(18, 1, 10, 4, NULL),
(18, 2, 11, 1, NULL),
(19, 1, 12, 1, NULL),
(19, 2, 13, 2, NULL),
(20, 1, 14, 3, NULL),
(20, 2, 15, 1, NULL),
(21, 1, 16, 6, NULL),
(21, 2, 17, 2, NULL),
(22, 1, 18, 1, NULL),
(22, 2, 19, 5, NULL),
(23, 1, 20, 2, NULL),
(23, 2, 21, 1, NULL),
(24, 1, 22, 4, NULL),
(24, 2, 23, 1, NULL),
(25, 1, 24, 8, NULL),
(25, 2, 25, 2, NULL);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `client`
--
ALTER TABLE `client`
  ADD PRIMARY KEY (`n_cl`);

--
-- Index pour la table `article`
--
ALTER TABLE `article`
  ADD PRIMARY KEY (`n_art`);

--
-- Index pour la table `fournisseur`
--
ALTER TABLE `fournisseur`
  ADD PRIMARY KEY (`n_four`);

--
-- Index pour la table `commande`
--
ALTER TABLE `commande`
  ADD PRIMARY KEY (`n_cde`),
  ADD KEY `n_cl` (`n_cl`),
  ADD KEY `n_four` (`n_four`);

--
-- Index pour la table `ligne_cde`
--
ALTER TABLE `ligne_cde`
  ADD PRIMARY KEY (`n_cde`,`n_ligne`),
  ADD KEY `n_art` (`n_art`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `client`
--
ALTER TABLE `client`
  MODIFY `n_cl` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT pour la table `article`
--
ALTER TABLE `article`
  MODIFY `n_art` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT pour la table `fournisseur`
--
ALTER TABLE `fournisseur`
  MODIFY `n_four` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT pour la table `commande`
--
ALTER TABLE `commande`
  MODIFY `n_cde` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `commande`
--
ALTER TABLE `commande`
  ADD CONSTRAINT `commande_ibfk_1` FOREIGN KEY (`n_cl`) REFERENCES `client` (`n_cl`),
  ADD CONSTRAINT `commande_ibfk_2` FOREIGN KEY (`n_four`) REFERENCES `fournisseur` (`n_four`);

--
-- Contraintes pour la table `ligne_cde`
--
ALTER TABLE `ligne_cde`
  ADD CONSTRAINT `ligne_cde_ibfk_1` FOREIGN KEY (`n_cde`) REFERENCES `commande` (`n_cde`),
  ADD CONSTRAINT `ligne_cde_ibfk_2` FOREIGN KEY (`n_art`) REFERENCES `article` (`n_art`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;