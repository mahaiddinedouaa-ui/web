-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : sam. 26 déc. 2026 à 10:56
-- Version du serveur : 10.11.20-MariaDB
-- Version de PHP : 8.6.1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `ecommerce`
--

-- --------------------------------------------------------

--
-- Structure de la table `categorie`
--

CREATE TABLE `categorie` (
  `id` int(11) NOT NULL,
  `nom` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `categorie`
--

INSERT INTO `categorie` (`id`, `nom`) VALUES
(3, 'Accessoires'),
(12, 'Composants'),
(16, 'Gaming et Consoles'),
(15, 'Imprimantes'),
(2, 'Ordinateurs'),
(11, 'Peripheriques'),
(14, 'Reseaux'),
(13, 'Stockage'),
(1, 'Téléphones');

-- --------------------------------------------------------

--
-- Structure de la table `commande`
--

CREATE TABLE `commande` (
  `id` int(11) NOT NULL,
  `utilisateur_id` int(11) NOT NULL,
  `date_commande` datetime NOT NULL DEFAULT current_timestamp(),
  `total` decimal(10,2) NOT NULL,
  `adresse_livraison` varchar(255) NOT NULL,
  `etat` enum('en attente','confirmée','expédiée','livrée') NOT NULL DEFAULT 'en attente'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `ligne_commande`
--

CREATE TABLE `ligne_commande` (
  `id` int(11) NOT NULL,
  `commande_id` int(11) NOT NULL,
  `produit_id` int(11) NOT NULL,
  `quantite` int(10) UNSIGNED NOT NULL,
  `prix_unitaire` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `produit`
--

CREATE TABLE `produit` (
  `id` int(11) NOT NULL,
  `categorie_id` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `prix` decimal(10,2) NOT NULL,
  `stock` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `image` varchar(255) DEFAULT NULL,
  `date_ajout` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `produit`
--

INSERT INTO `produit` (`id`, `categorie_id`, `nom`, `description`, `prix`, `stock`, `image`, `date_ajout`) VALUES
(1, 1, 'Smartphone A', 'Ecran 6.5 pouces', 35000.00, 10, NULL, '2026-12-25 16:17:00'),
(2, 2, 'PC Portable B', '8 Go RAM, SSD 256 Go', 85000.00, 5, NULL, '2026-12-25 16:17:00'),
(3, 3, 'Souris sans fil', 'USB', 1500.00, 30, NULL, '2026-12-25 16:17:00'),
(4, 3, 'Casque audio', 'Bluetooth', 4500.00, 0, NULL, '2026-12-25 16:17:00'),
(5, 2, 'HP Laptop 15', 'Intel Core i5, 8GB RAM, SSD 512GB', 125000.00, 10, NULL, '2026-12-25 17:23:04'),
(6, 2, 'Lenovo IdeaPad 3', 'Intel Core i5, 8GB RAM, SSD 256GB', 110000.00, 7, NULL, '2026-12-25 17:23:04'),
(7, 2, 'Dell Latitude 5420', 'Intel Core i7, 16GB RAM, SSD 512GB', 165000.00, 5, NULL, '2026-12-25 17:23:04'),
(8, 11, 'Clavier Gaming RGB', 'Clavier mecanique avec eclairage RGB', 6500.00, 20, NULL, '2026-12-25 17:23:04'),
(9, 11, 'Souris Logitech G102', 'Souris gaming filaire', 4500.00, 25, NULL, '2026-12-25 17:23:04'),
(10, 12, 'RAM Kingston 8GB', 'Memoire RAM DDR4 8GB', 7500.00, 15, NULL, '2026-12-25 17:23:04'),
(11, 13, 'SSD Samsung 1TB', 'Disque SSD interne 1TB', 18000.00, 12, NULL, '2026-12-25 17:23:04'),
(12, 14, 'Routeur TP-Link', 'Routeur WiFi double bande', 8500.00, 10, NULL, '2026-12-25 17:23:04'),
(13, 15, 'Imprimante HP DeskJet', 'Imprimante multifonction', 32000.00, 6, NULL, '2026-12-25 17:23:04'),
(14, 3, 'Casque Gaming Logitech', 'Casque audio avec microphone', 9500.00, 15, NULL, '2026-12-25 17:23:04'),
(15, 2, 'ASUS VivoBook 15', 'Intel Core i5, 8GB RAM, SSD 512GB', 135000.00, 8, NULL, '2026-12-25 17:24:37'),
(16, 2, 'HP Pavilion 14', 'Intel Core i7, 16GB RAM, SSD 512GB', 185000.00, 5, NULL, '2026-12-25 17:24:37'),
(17, 2, 'Acer Aspire 5', 'Intel Core i5, 8GB RAM, SSD 256GB', 118000.00, 9, NULL, '2026-12-25 17:24:37'),
(18, 2, 'Lenovo ThinkPad E14', 'Intel Core i5, 16GB RAM, SSD 512GB', 175000.00, 4, NULL, '2026-12-25 17:24:37'),
(19, 1, 'Samsung Galaxy A55', 'Samsung Galaxy A55 5G - 256GB', 80000.00, 15, 'samsung-a55.jpg', '2026-12-25 17:24:37'),
(20, 1, 'Xiaomi Redmi Note 13', '128GB, 6GB RAM, Ecran AMOLED', 42000.00, 15, NULL, '2026-12-25 17:24:37'),
(21, 1, 'iPhone 13', '128GB, Ecran Super Retina', 145000.00, 5, NULL, '2026-12-25 17:24:37'),
(22, 11, 'Logitech K120', 'Clavier USB confortable', 2800.00, 20, NULL, '2026-12-25 17:24:37'),
(23, 11, 'Logitech M185', 'Souris sans fil avec recepteur USB', 3200.00, 25, NULL, '2026-12-25 17:24:37'),
(24, 11, 'Razer DeathAdder Essential', 'Souris gaming optique', 6500.00, 10, NULL, '2026-12-25 17:24:37'),
(25, 11, 'Ecran Samsung 24 pouces', 'Moniteur Full HD 75Hz', 38000.00, 7, NULL, '2026-12-25 17:24:37'),
(26, 11, 'Webcam Logitech C270', 'Webcam HD 720p avec microphone', 8500.00, 8, NULL, '2026-12-25 17:24:37'),
(27, 12, 'Intel Core i5 12400F', 'Processeur Intel 6 coeurs', 32000.00, 6, NULL, '2026-12-25 17:24:37'),
(28, 12, 'Carte graphique GTX 1660', 'Carte graphique NVIDIA 6GB', 65000.00, 3, NULL, '2026-12-25 17:24:37'),
(29, 12, 'RAM Corsair 16GB', 'Memoire DDR4 16GB', 12500.00, 12, NULL, '2026-12-25 17:24:37'),
(30, 12, 'Carte mere ASUS B550', 'Carte mere AMD AM4', 28000.00, 5, NULL, '2026-12-25 17:24:37'),
(31, 13, 'Kingston SSD 480GB', 'Disque SSD SATA 2.5 pouces', 8500.00, 15, NULL, '2026-12-25 17:24:37'),
(32, 13, 'Disque dur Seagate 2TB', 'Disque dur externe USB', 14500.00, 10, NULL, '2026-12-25 17:24:37'),
(33, 14, 'TP-Link Archer C6', 'Routeur WiFi Dual Band', 12000.00, 8, NULL, '2026-12-25 17:24:37'),
(34, 3, 'Support PC Portable', 'Support ergonomique reglable', 3500.00, 18, NULL, '2026-12-25 17:24:37'),
(35, 1, 'Samsung Galaxy A55', 'Smartphone Samsung 5G', 75000.00, 10, 'samsung-a55.jpg', '2026-12-25 18:50:08');

-- --------------------------------------------------------

--
-- Structure de la table `utilisateur`
--

CREATE TABLE `utilisateur` (
  `id` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL,
  `prenom` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `mot_de_passe` varchar(255) NOT NULL,
  `adresse` varchar(255) NOT NULL,
  `telephone` varchar(20) NOT NULL,
  `role` enum('client','admin') NOT NULL DEFAULT 'client'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `utilisateur`
--

INSERT INTO `utilisateur` (`id`, `nom`, `prenom`, `email`, `mot_de_passe`, `adresse`, `telephone`, `role`) VALUES
(1, 'Admin', 'TechStore', 'admin@gmail.com', '$2y$12$C8qss/0tN/U5sLCYyDlF5.5YVypLKt3MPLhLGuJT91BJVZplFsaNm', '', '', 'admin');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `categorie`
--
ALTER TABLE `categorie`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nom` (`nom`);

--
-- Index pour la table `commande`
--
ALTER TABLE `commande`
  ADD PRIMARY KEY (`id`),
  ADD KEY `utilisateur_id` (`utilisateur_id`);

--
-- Index pour la table `ligne_commande`
--
ALTER TABLE `ligne_commande`
  ADD PRIMARY KEY (`id`),
  ADD KEY `commande_id` (`commande_id`),
  ADD KEY `produit_id` (`produit_id`);

--
-- Index pour la table `produit`
--
ALTER TABLE `produit`
  ADD PRIMARY KEY (`id`),
  ADD KEY `categorie_id` (`categorie_id`);

--
-- Index pour la table `utilisateur`
--
ALTER TABLE `utilisateur`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `categorie`
--
ALTER TABLE `categorie`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT pour la table `commande`
--
ALTER TABLE `commande`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `ligne_commande`
--
ALTER TABLE `ligne_commande`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `produit`
--
ALTER TABLE `produit`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT pour la table `utilisateur`
--
ALTER TABLE `utilisateur`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `commande`
--
ALTER TABLE `commande`
  ADD CONSTRAINT `commande_ibfk_1` FOREIGN KEY (`utilisateur_id`) REFERENCES `utilisateur` (`id`);

--
-- Contraintes pour la table `ligne_commande`
--
ALTER TABLE `ligne_commande`
  ADD CONSTRAINT `ligne_commande_ibfk_1` FOREIGN KEY (`commande_id`) REFERENCES `commande` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `ligne_commande_ibfk_2` FOREIGN KEY (`produit_id`) REFERENCES `produit` (`id`);

--
-- Contraintes pour la table `produit`
--
ALTER TABLE `produit`
  ADD CONSTRAINT `produit_ibfk_1` FOREIGN KEY (`categorie_id`) REFERENCES `categorie` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
