-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : jeu. 11 juil. 2024 à 20:52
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
-- Base de données : `offres`
--

-- --------------------------------------------------------

--
-- Structure de la table `all_domains`
--

CREATE TABLE `all_domains` (
  `domaine_type` varchar(255) DEFAULT NULL,
  `secteur` varchar(255) DEFAULT NULL,
  `nombre` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `all_domains`
--

INSERT INTO `all_domains` (`domaine_type`, `secteur`, `nombre`) VALUES
('travaux', 'Travaux de voiries, chemins et pistes', 218),
('travaux', 'Travaux hydrauliques, maritimes et fluviaux', 48),
('travaux', 'Travaux d’assainissement, d’eau potable et de réseaux divers', 212),
('travaux', 'Construction d\'ouvrages d\'art', 56),
('travaux', 'Travaux d’électricité', 155),
('travaux', 'Aménagement de jardins, d\'espaces verts', 60),
('travaux', 'Travaux de construction et d’aménagement', 373),
('travaux', 'Travaux d’installation', 57),
('travaux', 'Terrassements', 85),
('travaux', 'Fondations, injections, parois moulées, sondages et forages', 56),
('travaux', 'Travaux d’étanchéité, isolation, plomberie et menuiserie', 52),
('travaux', 'Travaux de revêtement, platerie et  peinture', 48),
('travaux', 'Travaux forestiers', 40),
('fournitures', 'Effets d’habillement et accessoires', 16),
('fournitures', 'Matériel et fournitures électriques, électronique, électromécanique et pièces de rechange', 93),
('fournitures', 'Matériel technique, de lutte contre l’incendie et pièces de rechange', 80),
('fournitures', 'Matériel de transport, pièces de rechange et pneumatiques', 64),
('fournitures', 'Matériel, mobilier et fournitures de bureau', 127),
('fournitures', 'Matériel informatique, logiciels et pièces de rechanges', 140),
('fournitures', 'Engins de chantier, matériel de manutention et de levage', 18),
('fournitures', 'Documentation,  manuels, fournitures scolaires et d’enseignement', 9),
('fournitures', 'Equipements et produits médicaux, pharmaceutiques et de laboratoire', 122),
('fournitures', 'Produits alimentaires, d’élevage, de la pêche, d’agriculture, d’horticulture et pépinière', 40),
('fournitures', 'Matériaux de construction, plomberie, quincaillerie et outillages', 33),
('fournitures', 'Imprimés, produits d’impression, de reproduction, et de photographie', 40),
('fournitures', 'Produits chimiques, de nettoyage, insecticides', 18),
('fournitures', 'Matériel et articles de literie, de couchage, de cuisine et de buanderie', 16),
('fournitures', 'Produits pétroliers, carburants, lubrifiants et produits de chauffage', 15),
('fournitures', 'Matériel et articles de sport, médailles, effigies et drapeaux', 13),
('fournitures', 'Matières premières et produits de textile, cuir, caoutchouc et plastique', 9),
('fournitures', 'Location avec option d’achat de biens, d’équipements de matériel et d’outillage', 8),
('fournitures', 'Objets d’art, articles artistiques, de divertissement et de médiathèque', 1),
('services', 'Services de location sans option d’achat', 82),
('services', 'Services d’assurance', 1),
('services', 'Services architecturales et topographiques', 132),
('services', 'Services courants', 49),
('services', 'Conseil, audit et assistance à maitrise d’ouvrage (à l’exception du domaine des nouvelles technologies)', 116),
('services', 'Nettoyage, gardiennage, entretien et maintenance', 300),
('services', 'Etudes d’ingénierie', 248),
('services', 'Prestations d’essais, de contrôle et de laboratoire', 109),
('services', 'Services d’hôtellerie, hébergement, restauration, événementiel et marketing', 110),
('services', 'Transport, collecte et services connexes', 27),
('services', 'Services de technologies de l\'information et télécommunications', 28),
('services', 'Services de santé, vétérinaire', 13),
('services', 'Services agricoles, d’élevage, de pêche', 12);

-- --------------------------------------------------------

--
-- Structure de la table `offerdetails`
--

CREATE TABLE `offerdetails` (
  `proc_name` varchar(255) DEFAULT NULL,
  `availability` varchar(255) DEFAULT NULL,
  `category` varchar(255) DEFAULT NULL,
  `publication_date` date DEFAULT NULL,
  `reference` varchar(255) DEFAULT NULL,
  `object_text` text DEFAULT NULL,
  `public_buyer_text` text DEFAULT NULL,
  `Deadline` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `offerdetails`
--

INSERT INTO `offerdetails` (`proc_name`, `availability`, `category`, `publication_date`, `reference`, `object_text`, `public_buyer_text`, `Deadline`) VALUES
('AOO\n                                        \n                                            ...', 'Appel d\'offres ouvert', 'Fournitures', '0000-00-00', '16/2024', 'Objet : Acquisition De Deux Firewalls Pour Le Renforcement De La Sécurité Des Systèmes D’information De La Chambre Des Représentants (Lot Unique). ... Acquisition De Deux Firewalls Pour Le Renforcement De La Sécurité Des Systèmes D’information De La Chambre Des Représentants (Lot Unique).', 'Acheteur public : CHAMBRE DES REPRESENTANTS', '0000-00-00'),
('AOO\n                                        \n                                            ...', 'Appel d\'offres ouvert', 'Fournitures', '0000-00-00', '18/2024', 'Objet : Acquisition, Installation Et Maintenance du système D’archivage Vidéo Pour Le Compte De La Chambre Des Représentants. ... Acquisition, Installation Et Maintenance du système D’archivage Vidéo Pour Le Compte De La Chambre Des Représentants.', 'Acheteur public : CHAMBRE DES REPRESENTANTS', '0000-00-00'),
('AOO\n                                        \n                                            ...', 'Appel d\'offres ouvert', 'Fournitures', '0000-00-00', '107/2024', 'Objet : Achat de consommables informatiques au magasin de la prison locale de Salé 1  en deux lots. ... Achat de consommables informatiques au magasin de la prison locale de Salé 1  en deux lots.', 'Acheteur public : DELEGATION GENERALE A L\'ADMINISTRATION PENITENTIAIRE ET A LA REINSERTION', '0000-00-00'),
('AOO\n                                        \n                                            ...', 'Appel d\'offres ouvert', 'Services', '0000-00-00', '01GD/24/CC', 'Objet : la gestion déléguée du centre d’enfouissement et de valorisation des déchets ménagers et assimilés de Casablanca ... la gestion déléguée du centre d’enfouissement et de valorisation des déchets ménagers et assimilés de Casablanca', 'Acheteur public : Commune urbaine de CASABLANCA', '0000-00-00'),
('AOO\n                                        \n                                            ...', 'Appel d\'offres ouvert', 'Travaux', '0000-00-00', '178/2024/APDN', 'Objet : Travaux de construction de 10 unités scolaires aux communes de Zinat, Bni Leith, Oulad Ali Mansour dans la province de Tétouan ... Travaux de construction de 10 unités scolaires aux communes de Zinat, Bni Leith, Oulad Ali Mansour dans la province de Tétouan', 'Acheteur public : AGENCE POUR LA PROMOTION ET LE DEVELOPPEMENT ECONOMIQUE ET SOCIAL DES PREFECTURES ET PROVINCES DU NORD DU ROYAUME', '0000-00-00');

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `user_name` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Déchargement des données de la table `users`
--

INSERT INTO `users` (`id`, `user_name`, `password`, `name`) VALUES
(1, 'elias', '123', 'Elias'),
(2, 'john', 'abc', 'John'),
(3, 'saad', '123', 'Saad Barhrouj');

-- --------------------------------------------------------

--
-- Structure de la table `utilisateurs`
--

CREATE TABLE `utilisateurs` (
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `utilisateurs`
--

INSERT INTO `utilisateurs` (`email`, `password`) VALUES
('amine@gmail.com', 'amine123'),
('saad@gmail.com', '144');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
