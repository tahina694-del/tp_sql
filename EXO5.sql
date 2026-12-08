-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : localhost
-- Généré le : mar. 08 déc. 2026 à 14:30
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
-- Base de données : `EXO5`
--

-- --------------------------------------------------------

--
-- Structure de la table `etudiant`
--

CREATE TABLE `etudiant` (
  `nom_etud` varchar(50) NOT NULL,
  `age_etud` int(11) DEFAULT NULL,
  `ville` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `etudiant`
--

INSERT INTO `etudiant` (`nom_etud`, `age_etud`, `ville`) VALUES
('Rakoto', 20, 'Antananarivo'),
('Rabe', 22, 'Toamasina'),
('Rasoa', 21, 'Antsirabe'),
('Andria', 23, 'Fianarantsoa'),
('Ravel', 20, 'Mahajanga'),
('Razafy', 24, 'Toliara'),
('Rakotondra', 22, 'Antsiranana'),
('Randria', 21, 'Morondava'),
('Rasolo', 20, 'Ambositra'),
('Andriamamy', 23, 'Manakara'),
('Rabemanana', 22, 'Sambava'),
('Rakotobe', 20, 'Nosy Be'),
('Razafy2', 21, 'Ambatondrazaka'),
('Andrianina', 22, 'Moramanga'),
('Ravelonarivo', 23, 'Brickaville'),
('Rakotonirina', 24, 'Farafangana'),
('Rasolofonirina', 20, 'Tsiroanomandidy'),
('Randriamalala', 21, 'Maintirano'),
('Razafindrazaka', 22, 'Antalaha'),
('Rakotoarisoa', 23, 'Vangaindrano'),
('Andriantsara', 20, 'Vohemar'),
('Raveloson', 21, 'Betioky'),
('Rakotondrabe', 22, 'Miandrivazo'),
('Rasamoelina', 23, 'Fenoarivo'),
('Randrianasolo', 24, 'Sakaraha');

-- --------------------------------------------------------

--
-- Structure de la table `faculte`
--

CREATE TABLE `faculte` (
  `nom_fac` varchar(50) NOT NULL,
  `localite` varchar(50) DEFAULT NULL,
  `recteur` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `faculte`
--

INSERT INTO `faculte` (`nom_fac`, `localite`, `recteur`) VALUES
('Sciences', 'Antananarivo', 'Pr. Rakoto'),
('Medecine', 'Antananarivo', 'Pr. Rabe'),
('Droit', 'Antananarivo', 'Pr. Rasoa'),
('Economie', 'Antananarivo', 'Pr. Andria'),
('Lettres', 'Antananarivo', 'Pr. Ravel'),
('Informatique', 'Antananarivo', 'Pr. Razafy'),
('Agronomie', 'Antsirabe', 'Pr. Rakotondra'),
('Polytechnique', 'Antsirabe', 'Pr. Randria'),
('ENS', 'Antananarivo', 'Pr. Rasolo'),
('IHSM', 'Antananarivo', 'Pr. Andriamamy'),
('Pharmacie', 'Antananarivo', 'Pr. Rabemanana'),
('Chimie', 'Antananarivo', 'Pr. Rakotobe'),
('Physique', 'Antananarivo', 'Pr. Andrianina'),
('Biologie', 'Antananarivo', 'Pr. Ravelonarivo'),
('Mathématiques', 'Antananarivo', 'Pr. Rakotonirina'),
('Géologie', 'Antananarivo', 'Pr. Rasolofonirina'),
('Sociologie', 'Antananarivo', 'Pr. Randriamalala'),
('Histoire', 'Antananarivo', 'Pr. Razafindrazaka'),
('Géographie', 'Antananarivo', 'Pr. Rakotoarisoa'),
('Philosophie', 'Antananarivo', 'Pr. Andriantsara'),
('Langues', 'Antananarivo', 'Pr. Raveloson'),
('Communication', 'Antananarivo', 'Pr. Rakotondrabe'),
('Gestion', 'Antananarivo', 'Pr. Rasamoelina'),
('Comptabilité', 'Antananarivo', 'Pr. Randrianasolo'),
('Arts', 'Antananarivo', 'Pr. Andriamanjato');

-- --------------------------------------------------------

--
-- Structure de la table `enseignant`
--

CREATE TABLE `enseignant` (
  `nom_ens` varchar(50) NOT NULL,
  `age_ens` int(11) DEFAULT NULL,
  `nom_fac` varchar(50) DEFAULT NULL,
  `grade` varchar(50) DEFAULT NULL,
  `salaire` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `enseignant`
--

INSERT INTO `enseignant` (`nom_ens`, `age_ens`, `nom_fac`, `grade`, `salaire`) VALUES
('Rakotomalala', 45, 'Sciences', 'Professeur', 5000.00),
('Andrianarivo', 50, 'Medecine', 'Professeur', 5500.00),
('Rasoanaivo', 40, 'Droit', 'Maitre de conf', 4000.00),
('Randriamampionona', 38, 'Economie', 'Assistant', 3000.00),
('Raveloson', 42, 'Lettres', 'Maitre de conf', 4200.00),
('Razafimahatratra', 48, 'Informatique', 'Professeur', 5200.00),
('Andriantsitohaina', 35, 'Agronomie', 'Assistant', 3100.00),
('Rabemananjara', 44, 'Polytechnique', 'Maitre de conf', 4300.00),
('Ratsimandresy', 39, 'ENS', 'Assistant', 3200.00),
('Rakotoarisoa', 55, 'IHSM', 'Professeur', 5800.00),
('Ranaivoson', 41, 'Pharmacie', 'Maitre de conf', 4100.00),
('Razafindrakoto', 37, 'Chimie', 'Assistant', 3300.00),
('Andriamihaja', 46, 'Physique', 'Professeur', 5100.00),
('Rakotondrabe', 43, 'Biologie', 'Maitre de conf', 4400.00),
('Rasolofoniaina', 49, 'Mathématiques', 'Professeur', 5300.00),
('Randrianasolo', 36, 'Géologie', 'Assistant', 3400.00),
('Ravelomanantsoa', 47, 'Sociologie', 'Professeur', 5400.00),
('Andrianjafy', 40, 'Histoire', 'Maitre de conf', 4500.00),
('Rakotobe', 38, 'Géographie', 'Assistant', 3500.00),
('Razafintsalama', 52, 'Philosophie', 'Professeur', 5600.00),
('Ranaivo', 41, 'Langues', 'Maitre de conf', 4600.00),
('Andriamanjato', 39, 'Communication', 'Assistant', 3600.00),
('Rakotonirina', 45, 'Gestion', 'Professeur', 5150.00),
('Razafiarison', 42, 'Comptabilité', 'Maitre de conf', 4250.00),
('Randrianarisoa', 50, 'Arts', 'Professeur', 5700.00);

-- --------------------------------------------------------

--
-- Structure de la table `affectation`
--

CREATE TABLE `affectation` (
  `nom_et` varchar(50) NOT NULL,
  `groupe` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `affectation`
--

INSERT INTO `affectation` (`nom_et`, `groupe`) VALUES
('Rakoto', 'G1'),
('Rabe', 'G1'),
('Rasoa', 'G1'),
('Andria', 'G2'),
('Ravel', 'G2'),
('Razafy', 'G2'),
('Rakotondra', 'G3'),
('Randria', 'G3'),
('Rasolo', 'G3'),
('Andriamamy', 'G4'),
('Rabemanana', 'G4'),
('Rakotobe', 'G4'),
('Razafy2', 'G1'),
('Andrianina', 'G2'),
('Ravelonarivo', 'G3'),
('Rakotonirina', 'G4'),
('Rasolofonirina', 'G1'),
('Randriamalala', 'G2'),
('Razafindrazaka', 'G3'),
('Rakotoarisoa', 'G4'),
('Andriantsara', 'G1'),
('Raveloson', 'G2'),
('Rakotondrabe', 'G3'),
('Rasamoelina', 'G4'),
('Randrianasolo', 'G1');

-- --------------------------------------------------------

--
-- Structure de la table `emploi_temps`
--

CREATE TABLE `emploi_temps` (
  `nom_ens` varchar(50) NOT NULL,
  `groupe` varchar(20) NOT NULL,
  `matiere` varchar(50) NOT NULL,
  `salle` varchar(20) DEFAULT NULL,
  `jour` varchar(20) DEFAULT NULL,
  `heure` time DEFAULT NULL,
  `activite_pedag` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `emploi_temps`
--

INSERT INTO `emploi_temps` (`nom_ens`, `groupe`, `matiere`, `salle`, `jour`, `heure`, `activite_pedag`) VALUES
('Rakotomalala', 'G1', 'Mathématiques', 'S101', 'Lundi', '08:00:00', 'Cours'),
('Andrianarivo', 'G1', 'Anatomie', 'S102', 'Lundi', '10:00:00', 'Cours'),
('Rasoanaivo', 'G1', 'Droit Civil', 'S103', 'Mardi', '08:00:00', 'TD'),
('Randriamampionona', 'G2', 'Microéconomie', 'S104', 'Mardi', '10:00:00', 'Cours'),
('Raveloson', 'G2', 'Littérature', 'S105', 'Mercredi', '08:00:00', 'Cours'),
('Razafimahatratra', 'G2', 'Algorithmique', 'S106', 'Mercredi', '10:00:00', 'TP'),
('Andriantsitohaina', 'G3', 'Agronomie', 'S107', 'Jeudi', '08:00:00', 'Cours'),
('Rabemananjara', 'G3', 'Génie Civil', 'S108', 'Jeudi', '10:00:00', 'TD'),
('Ratsimandresy', 'G3', 'Pédagogie', 'S109', 'Vendredi', '08:00:00', 'Cours'),
('Rakotoarisoa', 'G4', 'Santé Publique', 'S110', 'Vendredi', '10:00:00', 'Cours'),
('Ranaivoson', 'G4', 'Pharmacologie', 'S111', 'Lundi', '13:00:00', 'Cours'),
('Razafindrakoto', 'G1', 'Chimie Organique', 'S112', 'Mardi', '13:00:00', 'TP'),
('Andriamihaja', 'G1', 'Physique Quantique', 'S113', 'Mercredi', '13:00:00', 'Cours'),
('Rakotondrabe', 'G2', 'Biologie Cellulaire', 'S114', 'Jeudi', '13:00:00', 'TD'),
('Rasolofoniaina', 'G2', 'Analyse', 'S115', 'Vendredi', '13:00:00', 'Cours'),
('Randrianasolo', 'G3', 'Géologie', 'S116', 'Lundi', '15:00:00', 'Cours'),
('Ravelomanantsoa', 'G3', 'Sociologie', 'S117', 'Mardi', '15:00:00', 'Cours'),
('Andrianjafy', 'G4', 'Histoire', 'S118', 'Mercredi', '15:00:00', 'TD'),
('Rakotobe', 'G4', 'Géographie', 'S119', 'Jeudi', '15:00:00', 'Cours'),
('Razafintsalama', 'G1', 'Philosophie', 'S120', 'Vendredi', '15:00:00', 'Cours'),
('Ranaivo', 'G2', 'Anglais', 'S121', 'Lundi', '16:00:00', 'TD'),
('Andriamanjato', 'G3', 'Communication', 'S122', 'Mardi', '16:00:00', 'Cours'),
('Rakotonirina', 'G4', 'Management', 'S123', 'Mercredi', '16:00:00', 'Cours'),
('Razafiarison', 'G1', 'Comptabilité', 'S124', 'Jeudi', '16:00:00', 'TD'),
('Randrianarisoa', 'G2', 'Arts Plastiques', 'S125', 'Vendredi', '16:00:00', 'Cours');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `etudiant`
--
ALTER TABLE `etudiant`
  ADD PRIMARY KEY (`nom_etud`);

--
-- Index pour la table `faculte`
--
ALTER TABLE `faculte`
  ADD PRIMARY KEY (`nom_fac`);

--
-- Index pour la table `enseignant`
--
ALTER TABLE `enseignant`
  ADD PRIMARY KEY (`nom_ens`),
  ADD KEY `nom_fac` (`nom_fac`);

--
-- Index pour la table `affectation`
--
ALTER TABLE `affectation`
  ADD PRIMARY KEY (`nom_et`);

--
-- Index pour la table `emploi_temps`
--
ALTER TABLE `emploi_temps`
  ADD PRIMARY KEY (`nom_ens`,`groupe`,`matiere`);

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `enseignant`
--
ALTER TABLE `enseignant`
  ADD CONSTRAINT `enseignant_ibfk_1` FOREIGN KEY (`nom_fac`) REFERENCES `faculte` (`nom_fac`);

--
-- Contraintes pour la table `affectation`
--
ALTER TABLE `affectation`
  ADD CONSTRAINT `affectation_ibfk_1` FOREIGN KEY (`nom_et`) REFERENCES `etudiant` (`nom_etud`);

--
-- Contraintes pour la table `emploi_temps`
--
ALTER TABLE `emploi_temps`
  ADD CONSTRAINT `emploi_temps_ibfk_1` FOREIGN KEY (`nom_ens`) REFERENCES `enseignant` (`nom_ens`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;