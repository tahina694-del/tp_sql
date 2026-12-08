-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : localhost
-- Généré le : mar. 08 déc. 2026 à 14:45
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
-- Base de données : `EXO6`
--

-- --------------------------------------------------------

--
-- Structure de la table `client`
--

CREATE TABLE `client` (
  `id_cl` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL,
  `adresse` varchar(255) DEFAULT NULL,
  `code_post` varchar(10) DEFAULT NULL,
  `ville` varchar(50) DEFAULT NULL,
  `tel` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `client`
--

INSERT INTO `client` (`id_cl`, `nom`, `adresse`, `code_post`, `ville`, `tel`) VALUES
(1, 'Rakoto', 'Lot II A 1', '101', 'Antananarivo', '0340102030'),
(2, 'Rabe', 'Lot III B 2', '501', 'Toamasina', '0330405060'),
(3, 'Rasoa', 'Lot IV C 3', '110', 'Antsirabe', '0320708090'),
(4, 'Andria', 'Lot V D 4', '301', 'Fianarantsoa', '0340101010'),
(5, 'Ravel', 'Lot VI E 5', '401', 'Mahajanga', '0330202020'),
(6, 'Razafy', 'Lot VII F 6', '601', 'Toliara', '0320303030'),
(7, 'Rakotondra', 'Lot VIII G 7', '201', 'Antsiranana', '0340404040'),
(8, 'Randria', 'Lot IX H 8', '619', 'Morondava', '0330505050'),
(9, 'Rasolo', 'Lot X I 9', '306', 'Ambositra', '0320606060'),
(10, 'Andriamamy', 'Lot XI J 10', '316', 'Manakara', '0340707070'),
(11, 'Rabemanana', 'Lot XII K 11', '204', 'Sambava', '0330808080'),
(12, 'Rakotobe', 'Lot XIII L 12', '207', 'Nosy Be', '0320909090'),
(13, 'Razafy', 'Lot XIV M 13', '501', 'Ambatondrazaka', '0340101011'),
(14, 'Andrianina', 'Lot XV N 14', '514', 'Moramanga', '0330202021'),
(15, 'Ravelonarivo', 'Lot XVI O 15', '501', 'Brickaville', '0320303031'),
(16, 'Rakotonirina', 'Lot XVII P 16', '309', 'Farafangana', '0340404041'),
(17, 'Rasolofonirina', 'Lot XVIII Q 17', '117', 'Tsiroanomandidy', '0330505051'),
(18, 'Randriamalala', 'Lot XIX R 18', '413', 'Maintirano', '0320606061'),
(19, 'Razafindrazaka', 'Lot XX S 19', '206', 'Antalaha', '0340707071'),
(20, 'Rakotoarisoa', 'Lot XXI T 20', '321', 'Vangaindrano', '0330808081'),
(21, 'Andriantsara', 'Lot XXII U 21', '209', 'Vohemar', '0320909091'),
(22, 'Raveloson', 'Lot XXIII V 22', '616', 'Betioky', '0340101012'),
(23, 'Rakotondrabe', 'Lot XXIV W 23', '401', 'Miandrivazo', '0330202022'),
(24, 'Rasamoelina', 'Lot XXV X 24', '506', 'Fenoarivo', '0320303032'),
(25, 'Randrianasolo', 'Lot XXVI Y 25', '602', 'Sakaraha', '0340404042');

-- --------------------------------------------------------

--
-- Structure de la table `article`
--

CREATE TABLE `article` (
  `id_art` int(11) NOT NULL,
  `designation` varchar(100) NOT NULL,
  `prix_unit` decimal(10,2) DEFAULT NULL,
  `qte_stock` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `article`
--

INSERT INTO `article` (`id_art`, `designation`, `prix_unit`, `qte_stock`) VALUES
(1, 'Article 1', 10.00, 100),
(2, 'Article 2', 20.00, 50),
(3, 'Article 3', 5.00, 200),
(4, 'Article 4', 50.00, 20),
(5, 'Article 5', 15.00, 80),
(6, 'Article 6', 100.00, 10),
(7, 'Article 7', 2.00, 500),
(8, 'Article 8', 30.00, 40),
(9, 'Article 9', 12.00, 60),
(10, 'Article 10', 8.00, 150),
(11, 'Article 11', 25.00, 30),
(12, 'Article 12', 60.00, 15),
(13, 'Article 13', 18.00, 45),
(14, 'Article 14', 22.00, 35),
(15, 'Article 15', 45.00, 25),
(16, 'Article 16', 7.00, 120),
(17, 'Article 17', 35.00, 20),
(18, 'Article 18', 90.00, 5),
(19, 'Article 19', 11.00, 70),
(20, 'Article 20', 28.00, 25),
(21, 'Article 21', 55.00, 10),
(22, 'Article 22', 14.00, 55),
(23, 'Article 23', 80.00, 8),
(24, 'Article 24', 3.00, 300),
(25, 'Article 25', 40.00, 18);

-- --------------------------------------------------------

--
-- Structure de la table `vendeur`
--

CREATE TABLE `vendeur` (
  `id_vend` int(11) NOT NULL,
  `nom_vend` varchar(50) NOT NULL,
  `quantite` int(11) DEFAULT NULL,
  `salaire` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `vendeur`
--

INSERT INTO `vendeur` (`id_vend`, `nom_vend`, `quantite`, `salaire`) VALUES
(1, 'Rakotomalala', 10, 2000.00),
(2, 'Andrianarivo', 15, 2500.00),
(3, 'Rasoanaivo', 8, 1800.00),
(4, 'Randriamampionona', 12, 2200.00),
(5, 'Raveloson', 20, 3000.00),
(6, 'Razafimahatratra', 5, 1500.00),
(7, 'Andriantsitohaina', 18, 2800.00),
(8, 'Rabemananjara', 22, 3200.00),
(9, 'Ratsimandresy', 9, 1900.00),
(10, 'Rakotoarisoa', 25, 3500.00),
(11, 'Ranaivoson', 14, 2400.00),
(12, 'Razafindrakoto', 7, 1700.00),
(13, 'Andriamihaja', 16, 2600.00),
(14, 'Rakotondrabe', 11, 2100.00),
(15, 'Rasolofoniaina', 19, 2900.00),
(16, 'Randrianasolo', 13, 2300.00),
(17, 'Ravelomanantsoa', 21, 3100.00),
(18, 'Andrianjafy', 6, 1600.00),
(19, 'Rakotobe', 17, 2700.00),
(20, 'Razafintsalama', 24, 3400.00),
(21, 'Ranaivo', 10, 2000.00),
(22, 'Andriamanjato', 15, 2500.00),
(23, 'Rakotonirina', 8, 1800.00),
(24, 'Razafiarison', 12, 2200.00),
(25, 'Randrianarisoa', 20, 3000.00);

-- --------------------------------------------------------

--
-- Structure de la table `commande`
--

CREATE TABLE `commande` (
  `n_cde` int(11) NOT NULL,
  `id_cl` int(11) DEFAULT NULL,
  `id_vend` int(11) DEFAULT NULL,
  `date_cde` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `commande`
--

INSERT INTO `commande` (`n_cde`, `id_cl`, `id_vend`, `date_cde`) VALUES
(1, 1, 1, '2023-11-01'),
(2, 2, 2, '2023-11-02'),
(3, 3, 3, '2023-11-03'),
(4, 4, 4, '2023-11-04'),
(5, 5, 5, '2023-11-05'),
(6, 6, 6, '2023-11-06'),
(7, 7, 7, '2023-11-07'),
(8, 8, 8, '2023-11-08'),
(9, 9, 9, '2023-11-09'),
(10, 10, 10, '2023-11-10'),
(11, 11, 11, '2023-11-11'),
(12, 12, 12, '2023-11-12'),
(13, 13, 13, '2023-11-13'),
(14, 14, 14, '2023-11-14'),
(15, 15, 15, '2023-11-15'),
(16, 16, 16, '2023-11-16'),
(17, 17, 17, '2023-11-17'),
(18, 18, 18, '2023-11-18'),
(19, 19, 19, '2023-11-19'),
(20, 20, 20, '2023-11-20'),
(21, 21, 21, '2023-11-21'),
(22, 22, 22, '2023-11-22'),
(23, 23, 23, '2023-11-23'),
(24, 24, 24, '2023-11-24'),
(25, 25, 25, '2023-11-25');

-- --------------------------------------------------------

--
-- Structure de la table `ligne_cde`
--

CREATE TABLE `ligne_cde` (
  `n_cde` int(11) NOT NULL,
  `n_ligne` int(11) NOT NULL,
  `id_art` int(11) DEFAULT NULL,
  `qte_cde` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `ligne_cde`
--

INSERT INTO `ligne_cde` (`n_cde`, `n_ligne`, `id_art`, `qte_cde`) VALUES
(1, 1, 1, 2),
(1, 2, 2, 1),
(2, 1, 3, 5),
(2, 2, 4, 1),
(3, 1, 5, 3),
(3, 2, 6, 1),
(4, 1, 7, 10),
(4, 2, 8, 2),
(5, 1, 9, 4),
(5, 2, 10, 2),
(6, 1, 11, 1),
(6, 2, 12, 1),
(7, 1, 13, 2),
(7, 2, 14, 3),
(8, 1, 15, 1),
(8, 2, 16, 6),
(9, 1, 17, 2),
(9, 2, 18, 1),
(10, 1, 19, 5),
(10, 2, 20, 2),
(11, 1, 21, 1),
(11, 2, 22, 4),
(12, 1, 23, 1),
(12, 2, 24, 8),
(13, 1, 25, 2),
(13, 2, 1, 1),
(14, 1, 2, 3),
(14, 2, 3, 2),
(15, 1, 4, 1),
(15, 2, 5, 5),
(16, 1, 6, 1),
(16, 2, 7, 10),
(17, 1, 8, 2),
(17, 2, 9, 3),
(18, 1, 10, 4),
(18, 2, 11, 1),
(19, 1, 12, 1),
(19, 2, 13, 2),
(20, 1, 14, 3),
(20, 2, 15, 1),
(21, 1, 16, 6),
(21, 2, 17, 2),
(22, 1, 18, 1),
(22, 2, 19, 5),
(23, 1, 20, 2),
(23, 2, 21, 1),
(24, 1, 22, 4),
(24, 2, 23, 1),
(25, 1, 24, 8),
(25, 2, 25, 2);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `client`
--
ALTER TABLE `client`
  ADD PRIMARY KEY (`id_cl`);

--
-- Index pour la table `article`
--
ALTER TABLE `article`
  ADD PRIMARY KEY (`id_art`);

--
-- Index pour la table `vendeur`
--
ALTER TABLE `vendeur`
  ADD PRIMARY KEY (`id_vend`);

--
-- Index pour la table `commande`
--
ALTER TABLE `commande`
  ADD PRIMARY KEY (`n_cde`),
  ADD KEY `id_cl` (`id_cl`),
  ADD KEY `id_vend` (`id_vend`);

--
-- Index pour la table `ligne_cde`
--
ALTER TABLE `ligne_cde`
  ADD PRIMARY KEY (`n_cde`,`n_ligne`),
  ADD KEY `id_art` (`id_art`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `client`
--
ALTER TABLE `client`
  MODIFY `id_cl` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT pour la table `article`
--
ALTER TABLE `article`
  MODIFY `id_art` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT pour la table `vendeur`
--
ALTER TABLE `vendeur`
  MODIFY `id_vend` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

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
  ADD CONSTRAINT `commande_ibfk_1` FOREIGN KEY (`id_cl`) REFERENCES `client` (`id_cl`),
  ADD CONSTRAINT `commande_ibfk_2` FOREIGN KEY (`id_vend`) REFERENCES `vendeur` (`id_vend`);

--
-- Contraintes pour la table `ligne_cde`
--
ALTER TABLE `ligne_cde`
  ADD CONSTRAINT `ligne_cde_ibfk_1` FOREIGN KEY (`n_cde`) REFERENCES `commande` (`n_cde`),
  ADD CONSTRAINT `ligne_cde_ibfk_2` FOREIGN KEY (`id_art`) REFERENCES `article` (`id_art`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;