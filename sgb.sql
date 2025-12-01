-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : lun. 01 déc. 2025 à 13:01
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `sgb`
--

-- --------------------------------------------------------

--
-- Structure de la table `emprunts`
--

CREATE TABLE `emprunts` (
  `id` int(11) NOT NULL,
  `liv_id` int(11) DEFAULT NULL,
  `Per_id` int(11) DEFAULT NULL,
  `date_emprunt` date DEFAULT NULL,
  `date_retour` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `emprunts`
--

INSERT INTO `emprunts` (`id`, `liv_id`, `Per_id`, `date_emprunt`, `date_retour`) VALUES
(1, 1, 1, '2025-01-10', '2025-12-31'),
(2, 2, 2, '2025-01-15', '2025-01-25');

-- --------------------------------------------------------

--
-- Structure de la table `livre`
--

CREATE TABLE `livre` (
  `id` int(11) NOT NULL,
  `Per_id` int(11) DEFAULT NULL,
  `ISBN` varchar(50) DEFAULT NULL,
  `titre` varchar(255) NOT NULL,
  `annee_publication` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `livre`
--

INSERT INTO `livre` (`id`, `Per_id`, `ISBN`, `titre`, `annee_publication`) VALUES
(1, 3, '978-9954-30-123-1', 'Introduction à SQL', '2020-01-01'),
(2, 3, '978-9954-40-555-2', 'Développement Web Moderne', '2022-06-15'),
(3, 3, '978-9954-30-123-1', 'SQLITE ', '2020-01-01'),
(4, 3, '978-9954-40-555-2', 'Développement Web', '2022-06-15');

-- --------------------------------------------------------

--
-- Structure de la table `livre_ecrivain`
--

CREATE TABLE `livre_ecrivain` (
  `id` int(11) NOT NULL,
  `Per_id` int(11) DEFAULT NULL,
  `liv_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `livre_ecrivain`
--

INSERT INTO `livre_ecrivain` (`id`, `Per_id`, `liv_id`) VALUES
(1, 4, 1),
(2, 5, 2);

-- --------------------------------------------------------

--
-- Structure de la table `personne`
--

CREATE TABLE `personne` (
  `id` int(11) NOT NULL,
  `rol_id` int(11) DEFAULT NULL,
  `nom` varchar(100) NOT NULL,
  `prenom` varchar(100) NOT NULL,
  `adresse` text DEFAULT NULL,
  `date_naissance` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `personne`
--

INSERT INTO `personne` (`id`, `rol_id`, `nom`, `prenom`, `adresse`, `date_naissance`) VALUES
(1, 1, 'Ali', 'Youssef', 'Casablanca', '2001-05-12'),
(2, 1, 'Sara', 'Karim', 'Rabat', '1999-03-21'),
(3, 2, 'Publishing', 'House1', 'Casablanca', '1980-01-01'),
(4, 3, 'Benali', 'Mohamed', 'Fès', '1975-07-22'),
(5, 3, 'Hassan', 'Imane', 'Marrakech', '1982-10-10');

-- --------------------------------------------------------

--
-- Structure de la table `role`
--

CREATE TABLE `role` (
  `id` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `role`
--

INSERT INTO `role` (`id`, `nom`) VALUES
(1, 'Lecteur'),
(2, 'Editeur'),
(3, 'Auteur');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `emprunts`
--
ALTER TABLE `emprunts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `liv_id` (`liv_id`),
  ADD KEY `Per_id` (`Per_id`);

--
-- Index pour la table `livre`
--
ALTER TABLE `livre`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Per_id` (`Per_id`);

--
-- Index pour la table `livre_ecrivain`
--
ALTER TABLE `livre_ecrivain`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Per_id` (`Per_id`),
  ADD KEY `liv_id` (`liv_id`);

--
-- Index pour la table `personne`
--
ALTER TABLE `personne`
  ADD PRIMARY KEY (`id`),
  ADD KEY `rol_id` (`rol_id`);

--
-- Index pour la table `role`
--
ALTER TABLE `role`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `emprunts`
--
ALTER TABLE `emprunts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `livre`
--
ALTER TABLE `livre`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `livre_ecrivain`
--
ALTER TABLE `livre_ecrivain`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `personne`
--
ALTER TABLE `personne`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT pour la table `role`
--
ALTER TABLE `role`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `emprunts`
--
ALTER TABLE `emprunts`
  ADD CONSTRAINT `emprunts_ibfk_1` FOREIGN KEY (`liv_id`) REFERENCES `livre` (`id`),
  ADD CONSTRAINT `emprunts_ibfk_2` FOREIGN KEY (`Per_id`) REFERENCES `personne` (`id`);

--
-- Contraintes pour la table `livre`
--
ALTER TABLE `livre`
  ADD CONSTRAINT `livre_ibfk_1` FOREIGN KEY (`Per_id`) REFERENCES `personne` (`id`);

--
-- Contraintes pour la table `livre_ecrivain`
--
ALTER TABLE `livre_ecrivain`
  ADD CONSTRAINT `livre_ecrivain_ibfk_1` FOREIGN KEY (`Per_id`) REFERENCES `personne` (`id`),
  ADD CONSTRAINT `livre_ecrivain_ibfk_2` FOREIGN KEY (`liv_id`) REFERENCES `livre` (`id`);

--
-- Contraintes pour la table `personne`
--
ALTER TABLE `personne`
  ADD CONSTRAINT `personne_ibfk_1` FOREIGN KEY (`rol_id`) REFERENCES `role` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
