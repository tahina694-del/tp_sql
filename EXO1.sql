-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : localhost
-- Généré le : mar. 08 déc. 2026 à 13:43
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
-- Base de données : `EXO1`
--

-- --------------------------------------------------------

--
-- Structure de la table `chirurg`
--

CREATE TABLE `chirurg` (
  `code_ch` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL,
  `specialite` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `chirurg`
--

INSERT INTO `chirurg` (`code_ch`, `nom`, `specialite`, `email`) VALUES
(1, 'Dr. Rakotomalala', 'Diagnostic', NULL),
(2, 'Dr. Andrianarivo', 'Neuro', NULL),
(3, 'Dr. Rasoanaivo', 'Generaliste', NULL),
(4, 'Dr. Randriamampionona', 'Generaliste', NULL),
(5, 'Dr. Raveloson', 'Cardiaque', NULL),
(6, 'Dr. Razafimahatratra', 'Chirurgie', NULL),
(7, 'Dr. Andriantsitohaina', 'Neuro', NULL),
(8, 'Dr. Rabemananjara', 'Cardiaque', NULL),
(9, 'Dr. Ratsimandresy', 'Generale', NULL),
(10, 'Dr. Rakotoarisoa', 'Pediatrie', NULL),
(11, 'Dr. Ranaivoson', 'Generale', NULL),
(12, 'Dr. Razafindrakoto', 'Cardiaque', NULL),
(13, 'Dr. Andriamihaja', 'Plastique', NULL),
(14, 'Dr. Rakotondrabe', 'Cardiaque', NULL),
(15, 'Dr. Rasolofoniaina', 'Plastique', NULL),
(16, 'Dr. Randrianasolo', 'Orthopedie', NULL),
(17, 'Dr. Ravelomanantsoa', 'Pediatrie', NULL),
(18, 'Dr. Andrianjafy', 'Trauma', NULL),
(19, 'Dr. Rakotobe', 'Trauma', NULL),
(20, 'Dr. Razafintsalama', 'Generale', NULL),
(21, 'Dr. Ranaivo', 'Oncologie', NULL),
(22, 'Dr. Andriamanjato', 'Diagnostic', NULL),
(23, 'Dr. Rakotonirina', 'Immunologie', NULL),
(24, 'Dr. Razafiarison', 'Neuro', NULL),
(25, 'Dr. Randrianarisoa', 'Plastique', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `malade`
--

CREATE TABLE `malade` (
  `code_mal` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL,
  `prenom` varchar(50) NOT NULL,
  `adresse` varchar(500) DEFAULT NULL,
  `tel` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `malade`
--

INSERT INTO `malade` (`code_mal`, `nom`, `prenom`, `adresse`, `tel`) VALUES
(1, 'Rakoto', 'Jean', 'Antananarivo', '0340102030'),
(2, 'Rabe', 'Marie', 'Toamasina', '0330405060'),
(3, 'Rasoa', 'Luc', 'Antsirabe', '0320708090'),
(4, 'Andria', 'Sophie', 'Fianarantsoa', '0340101010'),
(5, 'Ravel', 'Pierre', 'Mahajanga', '0330202020'),
(6, 'Razafy', 'Julie', 'Toliara', '0320303030'),
(7, 'Rakotondra', 'Paul', 'Antsiranana', '0340404040'),
(8, 'Randria', 'Emma', 'Morondava', '0330505050'),
(9, 'Rasolo', 'Hugo', 'Ambositra', '0320606060'),
(10, 'Andriamamy', 'Chloe', 'Manakara', '0340707070'),
(11, 'Rabemanana', 'Lucas', 'Sambava', '0330808080'),
(12, 'Rakotobe', 'Lea', 'Nosy Be', '0320909090'),
(13, 'Razafy', 'Nathan', 'Ambatondrazaka', '0340101011'),
(14, 'Andrianina', 'Manon', 'Moramanga', '0330202021'),
(15, 'Ravelonarivo', 'Enzo', 'Brickaville', '0320303031'),
(16, 'Rakotonirina', 'Camille', 'Farafangana', '0340404041'),
(17, 'Rasolofonirina', 'Louis', 'Tsiroanomandidy', '0330505051'),
(18, 'Randriamalala', 'Sarah', 'Maintirano', '0320606061'),
(19, 'Razafindrazaka', 'Jules', 'Antalaha', '0340707071'),
(20, 'Rakotoarisoa', 'Louna', 'Vangaindrano', '0330808081'),
(21, 'Andriantsara', 'Adam', 'Vohemar', '0320909091'),
(22, 'Raveloson', 'Mila', 'Betioky', '0340101012'),
(23, 'Rakotondrabe', 'Raphael', 'Miandrivazo', '0330202022'),
(24, 'Rasamoelina', 'Zoe', 'Fenoarivo', '0320303032'),
(25, 'Randrianasolo', 'Arthur', 'Sakaraha', '0340404042');

-- --------------------------------------------------------

--
-- Structure de la table `occupe`
--

CREATE TABLE `occupe` (
  `code_mal` int(11) NOT NULL,
  `date_deb` date NOT NULL,
  `date_fin` date DEFAULT NULL,
  `num_lit` int(11) DEFAULT NULL,
  `service` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `occupe`
--

INSERT INTO `occupe` (`code_mal`, `date_deb`, `date_fin`, `num_lit`, `service`) VALUES
(1, '2023-10-01', '2023-10-05', 101, NULL),
(2, '2023-10-02', '2023-10-10', 102, NULL),
(3, '2023-10-03', '2023-10-04', 201, NULL),
(4, '2023-10-05', '2023-10-12', 202, NULL),
(5, '2023-10-06', '2023-10-15', 305, NULL),
(6, '2023-10-07', '2023-10-14', 306, NULL),
(7, '2023-10-08', '2023-10-18', 401, NULL),
(8, '2023-10-09', '2023-10-11', 402, NULL),
(9, '2023-10-10', '2023-10-20', 105, NULL),
(10, '2023-10-11', '2023-10-15', 106, NULL),
(11, '2023-10-12', '2023-10-22', 203, NULL),
(12, '2023-10-13', '2023-10-19', 204, NULL),
(13, '2023-10-14', '2023-10-24', 307, NULL),
(14, '2023-10-15', '2023-10-25', 308, NULL),
(15, '2023-10-16', '2023-10-26', 403, NULL),
(16, '2023-10-17', '2023-10-27', 404, NULL),
(17, '2023-10-18', '2023-10-28', 107, NULL),
(18, '2023-10-19', '2023-10-29', 108, NULL),
(19, '2023-10-20', '2023-10-30', 205, NULL),
(20, '2023-10-21', '2023-10-31', 206, NULL),
(21, '2023-10-22', '2023-11-01', 309, NULL),
(22, '2023-10-23', '2023-11-02', 310, NULL),
(23, '2023-10-24', '2023-11-03', 405, NULL),
(24, '2023-10-25', '2023-11-04', 406, NULL),
(25, '2023-10-26', '2023-11-05', 109, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `opere`
--

CREATE TABLE `opere` (
  `code_ch` int(11) NOT NULL,
  `code_mal` int(11) NOT NULL,
  `date_op` date NOT NULL,
  `nature` varchar(100) DEFAULT NULL,
  `heure` time DEFAULT NULL,
  `statut` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `opere`
--

INSERT INTO `opere` (`code_ch`, `code_mal`, `date_op`, `nature`, `heure`, `statut`) VALUES
(1, 1, '2023-10-02', 'Appendicectomie', '08:30:00', NULL),
(2, 2, '2023-10-03', 'Neurochirurgie', '10:00:00', NULL),
(3, 3, '2023-10-04', 'Suture', '14:15:00', NULL),
(4, 4, '2023-10-06', 'Ablation', '09:00:00', NULL),
(5, 5, '2023-10-07', 'Pontage', '11:30:00', NULL),
(6, 6, '2023-10-08', 'Chirurgie', '08:00:00', NULL),
(7, 7, '2023-10-09', 'Neurochirurgie', '13:00:00', NULL),
(8, 8, '2023-10-10', 'Cardiaque', '15:00:00', NULL),
(9, 9, '2023-10-11', 'Generale', '10:30:00', NULL),
(10, 10, '2023-10-12', 'Pediatrie', '09:15:00', NULL),
(11, 11, '2023-10-13', 'Generale', '11:00:00', NULL),
(12, 12, '2023-10-14', 'Cardiaque', '14:45:00', NULL),
(13, 13, '2023-10-15', 'Plastique', '08:30:00', NULL),
(14, 14, '2023-10-16', 'Cardiaque', '10:15:00', NULL),
(15, 15, '2023-10-17', 'Plastique', '13:30:00', NULL),
(16, 16, '2023-10-18', 'Orthopedie', '09:45:00', NULL),
(17, 17, '2023-10-19', 'Pediatrie', '11:15:00', NULL),
(18, 18, '2023-10-20', 'Trauma', '14:00:00', NULL),
(19, 19, '2023-10-21', 'Trauma', '08:45:00', NULL),
(20, 20, '2023-10-22', 'Generale', '10:30:00', NULL),
(21, 21, '2023-10-23', 'Oncologie', '13:15:00', NULL),
(22, 22, '2023-10-24', 'Diagnostic', '09:30:00', NULL),
(23, 23, '2023-10-25', 'Immunologie', '11:45:00', NULL),
(24, 24, '2023-10-26', 'Neurochirurgie', '14:30:00', NULL),
(25, 25, '2023-10-27', 'Plastique', '08:15:00', NULL);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `chirurg`
--
ALTER TABLE `chirurg`
  ADD PRIMARY KEY (`code_ch`);

--
-- Index pour la table `malade`
--
ALTER TABLE `malade`
  ADD PRIMARY KEY (`code_mal`);

--
-- Index pour la table `occupe`
--
ALTER TABLE `occupe`
  ADD PRIMARY KEY (`code_mal`,`date_deb`);

--
-- Index pour la table `opere`
--
ALTER TABLE `opere`
  ADD PRIMARY KEY (`code_ch`,`code_mal`,`date_op`),
  ADD KEY `code_mal` (`code_mal`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `chirurg`
--
ALTER TABLE `chirurg`
  MODIFY `code_ch` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT pour la table `malade`
--
ALTER TABLE `malade`
  MODIFY `code_mal` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `occupe`
--
ALTER TABLE `occupe`
  ADD CONSTRAINT `occupe_ibfk_1` FOREIGN KEY (`code_mal`) REFERENCES `malade` (`code_mal`);

--
-- Contraintes pour la table `opere`
--
ALTER TABLE `opere`
  ADD CONSTRAINT `opere_ibfk_1` FOREIGN KEY (`code_ch`) REFERENCES `chirurg` (`code_ch`),
  ADD CONSTRAINT `opere_ibfk_2` FOREIGN KEY (`code_mal`) REFERENCES `malade` (`code_mal`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;