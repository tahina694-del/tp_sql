-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : localhost
-- Généré le : mar. 08 déc. 2026 à 13:46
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
-- Base de données : `EXO3`
--

-- --------------------------------------------------------

--
-- Structure de la table `boisson`
--

CREATE TABLE `boisson` (
  `n_bois` int(11) NOT NULL,
  `origine` varchar(100) DEFAULT NULL,
  `date_fab` date DEFAULT NULL,
  `concentration` decimal(5,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `boisson`
--

INSERT INTO `boisson` (`n_bois`, `origine`, `date_fab`, `concentration`) VALUES
(1, 'France', '2023-01-01', 5.00),
(2, 'Italie', '2023-01-02', 12.50),
(3, 'Espagne', '2023-01-03', 8.00),
(4, 'Allemagne', '2023-01-04', 4.50),
(5, 'Belgique', '2023-01-05', 9.00),
(6, 'France', '2023-01-06', 6.50),
(7, 'Italie', '2023-01-07', 14.00),
(8, 'Espagne', '2023-01-08', 7.00),
(9, 'Allemagne', '2023-01-09', 3.50),
(10, 'Belgique', '2023-01-10', 11.00),
(11, 'France', '2023-01-11', 5.50),
(12, 'Italie', '2023-01-12', 13.00),
(13, 'Espagne', '2023-01-13', 9.50),
(14, 'Allemagne', '2023-01-14', 4.00),
(15, 'Belgique', '2023-01-15', 10.00),
(16, 'France', '2023-01-16', 6.00),
(17, 'Italie', '2023-01-17', 15.00),
(18, 'Espagne', '2023-01-18', 8.50),
(19, 'Allemagne', '2023-01-19', 5.00),
(20, 'Belgique', '2023-01-20', 12.00),
(21, 'France', '2023-01-21', 7.50),
(22, 'Italie', '2023-01-22', 11.50),
(23, 'Espagne', '2023-01-23', 6.50),
(24, 'Allemagne', '2023-01-24', 3.00),
(25, 'Belgique', '2023-01-25', 9.50);

-- --------------------------------------------------------

--
-- Structure de la table `buveur`
--

CREATE TABLE `buveur` (
  `n_buv` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL,
  `adresse` varchar(255) DEFAULT NULL,
  `telephone` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `buveur`
--

INSERT INTO `buveur` (`n_buv`, `nom`, `adresse`, `telephone`) VALUES
(1, 'Rakoto', 'Antananarivo', NULL),
(2, 'Rabe', 'Toamasina', NULL),
(3, 'Rasoa', 'Antsirabe', NULL),
(4, 'Andria', 'Fianarantsoa', NULL),
(5, 'Ravel', 'Mahajanga', NULL),
(6, 'Razafy', 'Toliara', NULL),
(7, 'Rakotondra', 'Antsiranana', NULL),
(8, 'Randria', 'Morondava', NULL),
(9, 'Rasolo', 'Ambositra', NULL),
(10, 'Andriamamy', 'Manakara', NULL),
(11, 'Rabemanana', 'Sambava', NULL),
(12, 'Rakotobe', 'Nosy Be', NULL),
(13, 'Razafy', 'Ambatondrazaka', NULL),
(14, 'Andrianina', 'Moramanga', NULL),
(15, 'Ravelonarivo', 'Brickaville', NULL),
(16, 'Rakotonirina', 'Farafangana', NULL),
(17, 'Rasolofonirina', 'Tsiroanomandidy', NULL),
(18, 'Randriamalala', 'Maintirano', NULL),
(19, 'Razafindrazaka', 'Antalaha', NULL),
(20, 'Rakotoarisoa', 'Vangaindrano', NULL),
(21, 'Andriantsara', 'Vohemar', NULL),
(22, 'Raveloson', 'Betioky', NULL),
(23, 'Rakotondrabe', 'Miandrivazo', NULL),
(24, 'Rasamoelina', 'Fenoarivo', NULL),
(25, 'Randrianasolo', 'Sakaraha', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `bus`
--

CREATE TABLE `bus` (
  `n_buv` int(11) NOT NULL,
  `n_bois` int(11) NOT NULL,
  `quantite` int(11) DEFAULT NULL,
  `date_consommation` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `bus`
--

INSERT INTO `bus` (`n_buv`, `n_bois`, `quantite`, `date_consommation`) VALUES
(1, 1, 2, NULL),
(1, 2, 1, NULL),
(2, 3, 5, NULL),
(2, 4, 1, NULL),
(3, 5, 3, NULL),
(3, 6, 1, NULL),
(4, 7, 10, NULL),
(4, 8, 2, NULL),
(5, 9, 4, NULL),
(5, 10, 2, NULL),
(6, 11, 1, NULL),
(6, 12, 1, NULL),
(7, 13, 2, NULL),
(7, 14, 3, NULL),
(8, 15, 1, NULL),
(8, 16, 6, NULL),
(9, 17, 2, NULL),
(9, 18, 1, NULL),
(10, 19, 5, NULL),
(10, 20, 2, NULL),
(11, 21, 1, NULL),
(11, 22, 4, NULL),
(12, 23, 1, NULL),
(12, 24, 8, NULL),
(13, 25, 2, NULL),
(13, 1, 1, NULL),
(14, 2, 3, NULL),
(14, 3, 2, NULL),
(15, 4, 1, NULL),
(15, 5, 5, NULL),
(16, 6, 1, NULL),
(16, 7, 10, NULL),
(17, 8, 2, NULL),
(17, 9, 3, NULL),
(18, 10, 4, NULL),
(18, 11, 1, NULL),
(19, 12, 1, NULL),
(19, 13, 2, NULL),
(20, 14, 3, NULL),
(20, 15, 1, NULL),
(21, 16, 6, NULL),
(21, 17, 2, NULL),
(22, 18, 1, NULL),
(22, 19, 5, NULL),
(23, 20, 2, NULL),
(23, 21, 1, NULL),
(24, 22, 4, NULL),
(24, 23, 1, NULL),
(25, 24, 8, NULL),
(25, 25, 2, NULL);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `boisson`
--
ALTER TABLE `boisson`
  ADD PRIMARY KEY (`n_bois`);

--
-- Index pour la table `buveur`
--
ALTER TABLE `buveur`
  ADD PRIMARY KEY (`n_buv`);

--
-- Index pour la table `bus`
--
ALTER TABLE `bus`
  ADD PRIMARY KEY (`n_buv`,`n_bois`),
  ADD KEY `n_bois` (`n_bois`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `boisson`
--
ALTER TABLE `boisson`
  MODIFY `n_bois` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT pour la table `buveur`
--
ALTER TABLE `buveur`
  MODIFY `n_buv` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `bus`
--
ALTER TABLE `bus`
  ADD CONSTRAINT `bus_ibfk_1` FOREIGN KEY (`n_buv`) REFERENCES `buveur` (`n_buv`),
  ADD CONSTRAINT `bus_ibfk_2` FOREIGN KEY (`n_bois`) REFERENCES `boisson` (`n_bois`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;