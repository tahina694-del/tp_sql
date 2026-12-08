-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : localhost
-- Généré le : mar. 08 déc. 2026 à 14:10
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
-- Base de données : `EXO4`
--

-- --------------------------------------------------------

--
-- Structure de la table `wagon`
--

CREATE TABLE `wagon` (
  `n_wagon` int(11) NOT NULL,
  `type_wagon` varchar(50) DEFAULT NULL,
  `poids_vide` decimal(10,2) DEFAULT NULL,
  `capacite` decimal(10,2) DEFAULT NULL,
  `etat` varchar(50) DEFAULT NULL,
  `gare` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `wagon`
--

INSERT INTO `wagon` (`n_wagon`, `type_wagon`, `poids_vide`, `capacite`, `etat`, `gare`) VALUES
(1, 'Citerne', 15.00, 50.00, 'Bon', 'Antananarivo'),
(2, 'Plateau', 20.00, 60.00, 'Bon', 'Toamasina'),
(3, 'Fermé', 18.00, 55.00, 'Maintenance', 'Antsirabe'),
(4, 'Citerne', 15.00, 50.00, 'Bon', 'Fianarantsoa'),
(5, 'Plateau', 20.00, 60.00, 'Bon', 'Mahajanga'),
(6, 'Fermé', 18.00, 55.00, 'Bon', 'Toliara'),
(7, 'Citerne', 15.00, 50.00, 'Hors service', 'Antsiranana'),
(8, 'Plateau', 20.00, 60.00, 'Bon', 'Morondava'),
(9, 'Fermé', 18.00, 55.00, 'Bon', 'Ambositra'),
(10, 'Citerne', 15.00, 50.00, 'Maintenance', 'Manakara'),
(11, 'Plateau', 20.00, 60.00, 'Bon', 'Sambava'),
(12, 'Fermé', 18.00, 55.00, 'Bon', 'Nosy Be'),
(13, 'Citerne', 15.00, 50.00, 'Bon', 'Ambatondrazaka'),
(14, 'Plateau', 20.00, 60.00, 'Bon', 'Moramanga'),
(15, 'Fermé', 18.00, 55.00, 'Hors service', 'Brickaville'),
(16, 'Citerne', 15.00, 50.00, 'Bon', 'Farafangana'),
(17, 'Plateau', 20.00, 60.00, 'Maintenance', 'Tsiroanomandidy'),
(18, 'Fermé', 18.00, 55.00, 'Bon', 'Maintirano'),
(19, 'Citerne', 15.00, 50.00, 'Bon', 'Antalaha'),
(20, 'Plateau', 20.00, 60.00, 'Bon', 'Vangaindrano'),
(21, 'Fermé', 18.00, 55.00, 'Bon', 'Vohemar'),
(22, 'Citerne', 15.00, 50.00, 'Hors service', 'Betioky'),
(23, 'Plateau', 20.00, 60.00, 'Bon', 'Miandrivazo'),
(24, 'Fermé', 18.00, 55.00, 'Bon', 'Fenoarivo'),
(25, 'Citerne', 15.00, 50.00, 'Maintenance', 'Sakaraha');

-- --------------------------------------------------------

--
-- Structure de la table `ligne`
--

CREATE TABLE `ligne` (
  `n_ligne` int(11) NOT NULL,
  `rang` int(11) NOT NULL,
  `gare` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `ligne`
--

INSERT INTO `ligne` (`n_ligne`, `rang`, `gare`) VALUES
(1, 1, 'Antananarivo'),
(1, 2, 'Moramanga'),
(1, 3, 'Toamasina'),
(2, 1, 'Antananarivo'),
(2, 2, 'Antsirabe'),
(2, 3, 'Fianarantsoa'),
(3, 1, 'Fianarantsoa'),
(3, 2, 'Manakara'),
(4, 1, 'Antananarivo'),
(4, 2, 'Mahajanga'),
(5, 1, 'Toamasina'),
(5, 2, 'Sambava'),
(6, 1, 'Antsiranana'),
(6, 2, 'Vohemar'),
(7, 1, 'Toliara'),
(7, 2, 'Morondava'),
(8, 1, 'Antananarivo'),
(8, 2, 'Tsiroanomandidy'),
(8, 3, 'Maintirano'),
(9, 1, 'Ambositra'),
(9, 2, 'Fenoarivo'),
(10, 1, 'Antalaha'),
(10, 2, 'Sambava'),
(11, 1, 'Farafangana'),
(11, 2, 'Vangaindrano');

-- --------------------------------------------------------

--
-- Structure de la table `train`
--

CREATE TABLE `train` (
  `n_train` int(11) NOT NULL,
  `n_wagon` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `train`
--

INSERT INTO `train` (`n_train`, `n_wagon`) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15),
(16, 16),
(17, 17),
(18, 18),
(19, 19),
(20, 20),
(21, 21),
(22, 22),
(23, 23),
(24, 24),
(25, 25);

-- --------------------------------------------------------

--
-- Structure de la table `réseau`
--

CREATE TABLE `réseau` (
  `gare_origine` varchar(50) NOT NULL,
  `gare_destination` varchar(50) NOT NULL,
  `gare_suivante` varchar(50) DEFAULT NULL,
  `n_ligne` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `réseau`
--

INSERT INTO `réseau` (`gare_origine`, `gare_destination`, `gare_suivante`, `n_ligne`) VALUES
('Antananarivo', 'Toamasina', 'Moramanga', 1),
('Antananarivo', 'Fianarantsoa', 'Antsirabe', 2),
('Fianarantsoa', 'Manakara', NULL, 3),
('Antananarivo', 'Mahajanga', NULL, 4),
('Toamasina', 'Sambava', NULL, 5),
('Antsiranana', 'Vohemar', NULL, 6),
('Toliara', 'Morondava', NULL, 7),
('Antananarivo', 'Maintirano', 'Tsiroanomandidy', 8),
('Ambositra', 'Fenoarivo', NULL, 9),
('Antalaha', 'Sambava', NULL, 10),
('Farafangana', 'Vangaindrano', NULL, 11),
('Antananarivo', 'Antsirabe', NULL, 2),
('Antsirabe', 'Fianarantsoa', NULL, 2),
('Moramanga', 'Toamasina', NULL, 1),
('Tsiroanomandidy', 'Maintirano', NULL, 8),
('Toamasina', 'Antananarivo', 'Moramanga', 1),
('Fianarantsoa', 'Antananarivo', 'Antsirabe', 2),
('Manakara', 'Fianarantsoa', NULL, 3),
('Mahajanga', 'Antananarivo', NULL, 4),
('Sambava', 'Toamasina', NULL, 5),
('Vohemar', 'Antsiranana', NULL, 6),
('Morondava', 'Toliara', NULL, 7),
('Maintirano', 'Antananarivo', 'Tsiroanomandidy', 8),
('Fenoarivo', 'Ambositra', NULL, 9),
('Sambava', 'Antalaha', NULL, 10);

-- --------------------------------------------------------

--
-- Structure de la table `trafic`
--

CREATE TABLE `trafic` (
  `n_train` int(11) NOT NULL,
  `n_ligne` int(11) NOT NULL,
  `jour` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `trafic`
--

INSERT INTO `trafic` (`n_train`, `n_ligne`, `jour`) VALUES
(1, 1, 'Lundi'),
(2, 2, 'Mardi'),
(3, 3, 'Mercredi'),
(4, 4, 'Jeudi'),
(5, 5, 'Vendredi'),
(6, 6, 'Samedi'),
(7, 7, 'Dimanche'),
(8, 8, 'Lundi'),
(9, 9, 'Mardi'),
(10, 10, 'Mercredi'),
(11, 11, 'Jeudi'),
(12, 1, 'Vendredi'),
(13, 2, 'Samedi'),
(14, 3, 'Dimanche'),
(15, 4, 'Lundi'),
(16, 5, 'Mardi'),
(17, 6, 'Mercredi'),
(18, 7, 'Jeudi'),
(19, 8, 'Vendredi'),
(20, 9, 'Samedi'),
(21, 10, 'Dimanche'),
(22, 11, 'Lundi'),
(23, 1, 'Mardi'),
(24, 2, 'Mercredi'),
(25, 3, 'Jeudi');

-- --------------------------------------------------------

--
-- Structure de la table `transport`
--

CREATE TABLE `transport` (
  `client` varchar(50) NOT NULL,
  `gare_origine` varchar(50) NOT NULL,
  `gare_destination` varchar(50) NOT NULL,
  `n_wagon` int(11) NOT NULL,
  `type_marchandise` varchar(50) DEFAULT NULL,
  `poids_marchandise` decimal(10,2) DEFAULT NULL,
  `date_chargement` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `transport`
--

INSERT INTO `transport` (`client`, `gare_origine`, `gare_destination`, `n_wagon`, `type_marchandise`, `poids_marchandise`, `date_chargement`) VALUES
('Rakoto', 'Antananarivo', 'Toamasina', 1, 'Riz', 40.00, '2023-11-01'),
('Rabe', 'Toamasina', 'Antananarivo', 2, 'Café', 50.00, '2023-11-02'),
('Rasoa', 'Antsirabe', 'Fianarantsoa', 3, 'Vanille', 30.00, '2023-11-03'),
('Andria', 'Fianarantsoa', 'Manakara', 4, 'Sucre', 45.00, '2023-11-04'),
('Ravel', 'Mahajanga', 'Antananarivo', 5, 'Ciment', 55.00, '2023-11-05'),
('Razafy', 'Toliara', 'Morondava', 6, 'Sel', 35.00, '2023-11-06'),
('Rakotondra', 'Antsiranana', 'Vohemar', 7, 'Poisson', 25.00, '2023-11-07'),
('Randria', 'Morondava', 'Toliara', 8, 'Bois', 60.00, '2023-11-08'),
('Rasolo', 'Ambositra', 'Fenoarivo', 9, 'Artisanat', 20.00, '2023-11-09'),
('Andriamamy', 'Manakara', 'Fianarantsoa', 10, 'Banane', 40.00, '2023-11-10'),
('Rabemanana', 'Sambava', 'Toamasina', 11, 'Vanille', 30.00, '2023-11-11'),
('Rakotobe', 'Nosy Be', 'Toamasina', 12, 'Ylang-Ylang', 15.00, '2023-11-12'),
('Razafy', 'Ambatondrazaka', 'Toamasina', 13, 'Riz', 45.00, '2023-11-13'),
('Andrianina', 'Moramanga', 'Antananarivo', 14, 'Charbon', 50.00, '2023-11-14'),
('Ravelonarivo', 'Brickaville', 'Toamasina', 15, 'Canne à sucre', 55.00, '2023-11-15'),
('Rakotonirina', 'Farafangana', 'Vangaindrano', 16, 'Café', 40.00, '2023-11-16'),
('Rasolofonirina', 'Tsiroanomandidy', 'Maintirano', 17, 'Bétail', 60.00, '2023-11-17'),
('Randriamalala', 'Maintirano', 'Antananarivo', 18, 'Sel', 35.00, '2023-11-18'),
('Razafindrazaka', 'Antalaha', 'Sambava', 19, 'Vanille', 25.00, '2023-11-19'),
('Rakotoarisoa', 'Vangaindrano', 'Farafangana', 20, 'Riz', 45.00, '2023-11-20'),
('Andriantsara', 'Vohemar', 'Antsiranana', 21, 'Poisson', 30.00, '2023-11-21'),
('Raveloson', 'Betioky', 'Toliara', 22, 'Maïs', 50.00, '2023-11-22'),
('Rakotondrabe', 'Miandrivazo', 'Antananarivo', 23, 'Tabac', 20.00, '2023-11-23'),
('Rasamoelina', 'Fenoarivo', 'Ambositra', 24, 'Pomme de terre', 40.00, '2023-11-24'),
('Randrianasolo', 'Sakaraha', 'Toliara', 25, 'Haricot', 35.00, '2023-11-25');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `wagon`
--
ALTER TABLE `wagon`
  ADD PRIMARY KEY (`n_wagon`);

--
-- Index pour la table `ligne`
--
ALTER TABLE `ligne`
  ADD PRIMARY KEY (`n_ligne`,`rang`);

--
-- Index pour la table `train`
--
ALTER TABLE `train`
  ADD PRIMARY KEY (`n_train`),
  ADD KEY `n_wagon` (`n_wagon`);

--
-- Index pour la table `réseau`
--
ALTER TABLE `réseau`
  ADD PRIMARY KEY (`gare_origine`,`gare_destination`),
  ADD KEY `n_ligne` (`n_ligne`);

--
-- Index pour la table `trafic`
--
ALTER TABLE `trafic`
  ADD PRIMARY KEY (`n_train`,`n_ligne`,`jour`),
  ADD KEY `n_ligne` (`n_ligne`);

--
-- Index pour la table `transport`
--
ALTER TABLE `transport`
  ADD PRIMARY KEY (`client`,`gare_origine`,`gare_destination`,`n_wagon`),
  ADD KEY `n_wagon` (`n_wagon`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `wagon`
--
ALTER TABLE `wagon`
  MODIFY `n_wagon` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT pour la table `train`
--
ALTER TABLE `train`
  MODIFY `n_train` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `train`
--
ALTER TABLE `train`
  ADD CONSTRAINT `train_ibfk_1` FOREIGN KEY (`n_wagon`) REFERENCES `wagon` (`n_wagon`);

--
-- Contraintes pour la table `réseau`
--
ALTER TABLE `réseau`
  ADD CONSTRAINT `réseau_ibfk_1` FOREIGN KEY (`n_ligne`) REFERENCES `ligne` (`n_ligne`);

--
-- Contraintes pour la table `trafic`
--
ALTER TABLE `trafic`
  ADD CONSTRAINT `trafic_ibfk_1` FOREIGN KEY (`n_train`) REFERENCES `train` (`n_train`),
  ADD CONSTRAINT `trafic_ibfk_2` FOREIGN KEY (`n_ligne`) REFERENCES `ligne` (`n_ligne`);

--
-- Contraintes pour la table `transport`
--
ALTER TABLE `transport`
  ADD CONSTRAINT `transport_ibfk_1` FOREIGN KEY (`n_wagon`) REFERENCES `wagon` (`n_wagon`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;