-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Oct 18, 2025 at 03:19 PM
-- Server version: 11.8.3-MariaDB-log
-- PHP Version: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `u612774747_maison`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`) VALUES
(1, 'admin-m-a-mod', '$2y$10$c8L3Kj9j.vPLhlpjnb2WEuTJMIZUtwZfEgo/qCuBDGBGf48.xdsKO');

-- --------------------------------------------------------

--
-- Table structure for table `affiliates`
--

CREATE TABLE `affiliates` (
  `affiliate_id` int(11) NOT NULL,
  `first_name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `registration_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `affiliates`
--

INSERT INTO `affiliates` (`affiliate_id`, `first_name`, `last_name`, `username`, `registration_date`, `email`, `password`) VALUES
(1, 'Amadou', 'Sylla', 'Username', '2023-11-16 14:51:12', 'amadousylla@maisonenafrique.com', '$2y$10$x4OVbx.Vjp5J7MqU8bSvsu1Q7vbYUp3hWRN2Vucbn94VSj4O1Ntv2'),
(2, 'amadou', 'sy', 'usertest', '2024-01-18 20:20:38', 'test@maisonenafrique.com', '$2y$10$D6whjiw3fx3DQpoVwD0R0OfjiWe2EIV1Q8VndZYWX.hTxEQM77wZq'),
(3, 'franck', 'devis', 'franckdevis', '2024-01-19 10:28:15', 'franckdevis@gmail.com', '$2y$10$qhgXROZ.HrAYXUANa4SgOuXTJ3WW8vgBD3NpOGox/3B.1IoFxn8i.'),
(4, 'alexandre', 'mahone', 'alexandremahonetest', '2024-01-19 10:37:32', 'alexandremahonetest1@email.com', '$2y$10$dzuVXcitRS3.kHfDFQ./K.vWVCphSfrR0hXWgIxB1Z0mELYt95pEq'),
(5, 'scofield', 'beroz', 'scofieldberoztestma', '2024-01-19 11:02:03', 'scofieldberoztest@email.com', '$2y$10$XZPQlGxVJ4CqU0PLyE5fwOvtS9MehsPTV0VoETjQ2RqtxqUkHLF8S'),
(6, 'devon', 'world', 'devonworldtestma', '2024-01-19 11:14:51', 'devonworldtestma@email.com', '$2y$10$gFFuVMQMaAT0hePgf9So7OJbTcrqrf2l6CNiXgHidN5R/GjN8On4q'),
(11, 'John', 'Doe', 'test_affiliate', '2024-01-19 21:56:47', 'john.doe@example.com', 'hashed_password'),
(12, 'Referred_1_Affiliate_10', 'Lastname', 'referred_user_1_affiliate_10', '2024-01-19 22:22:05', 'referred1@affiliate10.com', 'password'),
(13, 'Referred_2_Affiliate_1', 'Lastname', 'referred_user_2_affiliate_1', '2024-01-19 22:22:05', 'referred2@affiliate1.com', 'password'),
(14, 'Amadou', 'Sylla', 'ktsvon', '2024-01-21 00:33:43', 'sylladah0@gmail.com', '$2y$10$DeJX7QkrZYe4JiffoPGi8OYrDTKMtYAqzMFaiOR.xjLFndxaeNc4O'),
(15, 'amadou', 'sylla', 'Testn0001', '2024-01-30 17:32:50', 'testaffiliate@gmail.com', '$2y$10$x4OVbx.Vjp5J7MqU8bSvsu1Q7vbYUp3hWRN2Vucbn94VSj4O1Ntv2'),
(16, 'amadou', 'sylla', 'emystere00001', '2024-02-03 23:44:30', 'emystere00001@gmail.com', '$2y$10$M66Nh35cclwpyQk0hGorru0TCDPsXLJjpEZqw2Ol7bz3o0U5m/IMK'),
(17, 'amadou', 'sylla', 'emystere00002', '2024-02-04 00:00:56', 'emystere00002@gmail.com', '$2y$10$lhXbUW2WLS67SrOrSuoyTeDKWO31MSSAKfm8gwIyq7euyGqNXGoMu'),
(18, 'Issouf', 'Zan', 'Issouf3', '2024-02-08 11:39:49', 'filsbon9@gmail.com', '$2y$10$RiUuLWDf2/WPOCeAXBpOQemEhDk2r3usmhyoKHou1qQnYmGVIWfBS'),
(19, 'elvis', 'Levis', 'Levistest2015', '2024-02-20 00:54:58', 'virtualmarketing03@gmail.com', '$2y$10$4FqTgSGKQDHBQUIlQYYeKu0.mgE0C2goUx60MayOk8we9JadGYFZe'),
(20, 'Abdoul', 'Boukari', 'Abdoul05', '2024-05-19 23:49:24', 'boukariabdoulkarim92@gmail.com', '$2y$10$QzHZHP6LQfjbJtLB95uKKexbowYWy.CjRsCIjWzEo7Nge6tNF1806'),
(21, 'Joseph', 'Paka', 'heiszeph', '2024-05-22 01:58:11', 'djospaka00@gmail.com', '$2y$10$hJb3lNUxn2uO6XLh.lE9AObAPm1b9ouSCbsPFMo4Jnnmrx53CKs/K'),
(22, 'Amadou', 'sylla', 'Mysterecode', '2024-10-25 21:16:26', 'dahsylla01@gmail.com', '$2y$10$YtzaMtpyKu.BUtsj9nAF.uPFP31ZdgyBUHhias.53cLKuHfqtI4L2');

-- --------------------------------------------------------

--
-- Table structure for table `affiliate_traffic_earnings`
--

CREATE TABLE `affiliate_traffic_earnings` (
  `earning_id` int(11) NOT NULL,
  `affiliate_id` int(11) DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `payment_method` varchar(255) DEFAULT NULL,
  `payment_info` varchar(255) DEFAULT NULL,
  `today` decimal(10,2) DEFAULT 0.00,
  `week` decimal(10,2) DEFAULT 0.00,
  `month` decimal(10,2) DEFAULT 0.00,
  `solde` decimal(10,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `affiliate_traffic_earnings`
--

INSERT INTO `affiliate_traffic_earnings` (`earning_id`, `affiliate_id`, `username`, `payment_method`, `payment_info`, `today`, `week`, `month`, `solde`) VALUES
(1, 1, 'Username', 'orange money', '225 781234567', 0.22, 0.20, 0.22, 0.24),
(2, 2, 'usertest', 'orange money', '', 0.40, 0.40, 0.40, 0.40),
(3, 3, 'franckdevis', 'paypal', 'franckdevistest@gmail.com', 0.00, 0.00, 0.00, 0.00),
(4, 4, 'alexandremahonetest', 'paypal', 'alexandremahonetest@email.com', 0.00, 0.00, 0.00, 0.00),
(5, 5, 'scofieldberoztestma', 'paypal', 'scofieldberoztest@email.com', 0.00, 0.00, 0.00, 60000.00),
(6, 6, 'devonworldtestma', 'western union', '', 0.20, 0.20, 0.20, 5000.20),
(12, 14, 'ktsvon', 'orange money', 'Indicatif: 221, Numéro: 781610147', 0.00, 0.00, 0.00, 0.00),
(13, 15, 'Testn0001', 'paypal', 'testn100@gmail.com', 1.60, 1.60, 1.60, 1.60),
(14, 16, 'emystere00001', 'orange money', 'Indicatif: 221, Numéro: 781234567', 0.76, 0.72, 0.76, 0.76),
(15, 17, 'emystere00002', 'paypal', 'emystere00002@gmail.com', 1.60, 1.60, 1.60, 1.60),
(16, 18, 'Issouf3', 'orange money', 'Indicatif: 226, Numéro: 75827249', 0.00, 0.00, 0.00, 5000.00),
(17, 19, 'Levistest2015', 'paypal', 'test@maisonenafrique.com', 0.00, 0.00, 0.00, 5000.00),
(18, 20, 'Abdoul05', 'wave', 'Indicatif: 225, Numéro: 0505408716', 0.00, 0.00, 0.00, 0.00),
(19, 21, 'heiszeph', 'orange money', 'Indicatif: 243, Numéro: 858139902', 0.40, 0.40, 0.40, 0.40),
(20, 22, 'Mysterecode', 'paypal', 'dahsylla01@gmail.com', 0.00, 0.00, 0.00, 0.00);

-- --------------------------------------------------------

--
-- Table structure for table `blog_posts`
--

CREATE TABLE `blog_posts` (
  `id` int(11) NOT NULL,
  `seo_title` varchar(255) DEFAULT NULL,
  `meta_description` text DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `publish_date` date DEFAULT current_timestamp(),
  `summary` text DEFAULT NULL,
  `content` text DEFAULT NULL,
  `cta_link` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blog_posts`
--

INSERT INTO `blog_posts` (`id`, `seo_title`, `meta_description`, `title`, `image_url`, `publish_date`, `summary`, `content`, `cta_link`) VALUES
(1, 'Évolution du marché immobilier 2024', 'Analysez les tendances du marché immobilier 2024 pour faire les meilleurs choix.', 'Comprendre l’évolution du marché immobilier en 2024', '/blog-img/marche-immobilier-2024.jpeg', '2024-10-28', 'Analyse des tendances du marché pour vous aider à prendre les bonnes décisions.', '<article>\n<section>\n<h3>Introduction</h3>\n<p>Le marché immobilier connaît une évolution rapide, influencée par des facteurs économiques, démographiques, et environnementaux. En 2024, ces tendances deviennent encore plus marquées, et il est essentiel pour les acheteurs, investisseurs et vendeurs de comprendre les dynamiques en jeu afin de prendre des décisions éclairées.</p>\n</section>\n<section>\n<h3>1. Croissance des prix et hausse de la demande</h3>\n<p>En raison de l’urbanisation croissante et de la demande élevée pour des logements, les prix de l’immobilier continuent d\'augmenter dans les grandes villes et les régions dynamiques. Les acheteurs potentiels doivent s’adapter à cette réalité et explorer des options de financement ou envisager des zones en développement pour trouver des opportunités d’investissement intéressantes.</p>\n</section>\n<section>\n<h3>2. Importance de la durabilité et des constructions écologiques</h3>\n<p>En 2024, la durabilité joue un rôle central dans les décisions d’achat. Les acheteurs cherchent des bâtiments respectueux de l’environnement avec des caractéristiques telles que des matériaux durables, une meilleure isolation thermique et des équipements économes en énergie. Cette tendance est particulièrement visible chez les jeunes acheteurs et les investisseurs soucieux de l\'impact écologique.</p>\n</section>\n<section>\n<h3>3. Technologies et digitalisation du marché immobilier</h3>\n<p>Avec la montée en puissance des nouvelles technologies, le secteur immobilier évolue vers une digitalisation accrue. Des plateformes en ligne permettent aux acheteurs et vendeurs d’avoir accès à plus d’informations et de prendre des décisions éclairées. De plus, les visites virtuelles et l’IA facilitent la recherche de biens adaptés aux besoins spécifiques des utilisateurs.</p>\n</section>\n<section>\n<h3>4. Tendances régionales et perspectives économiques</h3>\n<p>Les tendances du marché immobilier varient d’une région à l’autre. En Afrique, par exemple, certains marchés émergents voient une forte croissance en raison de l\'augmentation des investissements étrangers et de la demande pour des logements modernes. Ces marchés offrent de grandes opportunités, mais il est important de prendre en compte les risques économiques spécifiques à chaque région.</p>\n</section>\n<section>\n<h3>Conclusion</h3>\n<p>Comprendre l’évolution du marché immobilier en 2024 est essentiel pour quiconque souhaite investir ou acheter une propriété. En tenant compte des tendances de durabilité, de technologie et de variations régionales, vous pouvez prendre des décisions plus informées et maximiser vos chances de succès dans le secteur immobilier. Restez informé et adaptez votre stratégie en fonction des changements du marché pour atteindre vos objectifs.</p>\n</section>\n</article>', 'marche-immobilier-2024'),
(2, 'Conseils d\'investissement immobilier', 'Optimisez votre investissement immobilier avec ces conseils d\'experts.', 'Les meilleurs conseils pour investir dans l’immobilier', '/blog-img/investir-immobilier.jpeg', '2024-10-28', 'Apprenez comment rentabiliser votre investissement immobilier grâce à ces conseils d\'experts.', '<article>\n<section>\n<h3>Introduction</h3>\n<p>L’investissement immobilier est l’un des moyens les plus fiables pour développer son patrimoine et assurer sa sécurité financière à long terme. En 2024, les tendances économiques, technologiques et écologiques influencent fortement le secteur, nécessitant une approche bien informée et stratégique pour maximiser ses gains et minimiser les risques.</p>\n</section>\n<section>\n<h3>1. Diversifiez vos investissements</h3>\n<p>Une des règles d’or de l’investissement est de ne pas mettre tous ses œufs dans le même panier. Dans l’immobilier, cela signifie envisager différents types de biens : résidentiel, commercial, industriel, et même des investissements dans des zones géographiques variées. La diversification permet de réduire l’exposition aux risques spécifiques de chaque marché ou type de bien.</p>\n</section>\n<section>\n<h3>2. Priorisez les emplacements stratégiques</h3>\n<p>Le choix de l’emplacement reste essentiel pour assurer la rentabilité de votre investissement immobilier. Optez pour des zones à fort potentiel de développement, proches des commodités, des transports, et des bassins d’emplois. En 2024, les zones en périphérie des grandes villes, dotées de bonnes connexions de transport, sont particulièrement attractives pour les jeunes actifs et les familles.</p>\n</section>\n<section>\n<h3>3. Privilégiez la durabilité</h3>\n<p>Avec la prise de conscience écologique croissante, les acheteurs et locataires recherchent des biens respectueux de l’environnement. Investir dans des constructions écologiques, avec une bonne isolation et des équipements économes en énergie, vous permettra non seulement de répondre à cette demande, mais aussi de profiter de primes ou d’allègements fiscaux dans certaines régions.</p>\n</section>\n<section>\n<h3>4. Profitez des opportunités de financement</h3>\n<p>Les conditions de financement jouent un rôle clé dans la rentabilité de l’investissement immobilier. Informez-vous sur les taux d’intérêt actuels et envisagez des options de financement avantageuses comme les prêts à taux fixe pour sécuriser vos paiements. Certains gouvernements offrent des incitations pour encourager les investisseurs, en particulier dans les zones de développement prioritaire.</p>\n</section>\n<section>\n<h3>5. Restez à jour avec les nouvelles technologies</h3>\n<p>Les outils technologiques, notamment les plateformes en ligne et les visites virtuelles, facilitent la recherche de biens et permettent une gestion plus efficace de votre portefeuille immobilier. Utilisez des logiciels de gestion de biens immobiliers pour optimiser vos processus, gérer vos locataires et suivre la rentabilité de vos biens.</p>\n</section>\n<section>\n<h3>Conclusion</h3>\n<p>Investir dans l’immobilier en 2024 offre de nombreuses opportunités pour les investisseurs informés. En appliquant des stratégies de diversification, en choisissant des emplacements prometteurs, en privilégiant la durabilité et en tirant parti des outils technologiques, vous pouvez augmenter vos chances de succès dans le secteur. Soyez attentif aux évolutions du marché et adaptez vos investissements pour garantir une rentabilité à long terme.</p>\n</section>\n</article>\n', 'investir-immobilier'),
(3, 'Guide pour acheter une maison', 'Découvrez comment acheter votre maison avec notre guide étape par étape.', 'Guide complet pour acheter une maison', '/blog-img/guide-achat.jpeg', '2024-10-28', 'Découvrez toutes les étapes clés pour réussir l\'achat de votre futur logement.', '<article> \n    <section>\n        <h3>Introduction</h3>\n        <p>Acquérir une maison est une étape importante, pleine de décisions et de préparations. Que vous soyez un acheteur pour la première fois ou un investisseur expérimenté, un guide peut vous aider à naviguer dans les différentes étapes de l\'achat et à maximiser vos chances de succès.</p>\n    </section>\n    \n    <section>\n        <h3>1. Établissez un budget et une stratégie financière</h3>\n        <p>Avant de commencer votre recherche, il est essentiel de définir un budget clair et réaliste. Tenez compte de votre épargne actuelle, de vos revenus, et des coûts supplémentaires tels que les frais d\'agence et d\'enregistrement. Ce budget vous permettra de cibler les propriétés adaptées et d\'orienter vos choix vers des biens abordables pour vous.</p>\n    </section>\n    \n    <section>\n        <h3>2. Choisissez l\'emplacement idéal</h3>\n        <p>La localisation est l\'un des critères les plus importants dans l\'achat d\'une maison. Réfléchissez aux éléments essentiels de votre quotidien : proximité des écoles, transports, commerces et espaces verts. Établir vos priorités vous aidera à sélectionner un quartier qui répond à vos besoins à long terme.</p>\n    </section>\n    \n    <section>\n        <h3>3. Recherchez et sélectionnez des biens</h3>\n        <p>Utilisez les plateformes en ligne pour explorer les offres et obtenir un aperçu du marché. L’inspection de plusieurs maisons vous aidera à mieux comprendre le type de biens disponibles dans votre budget et dans votre zone cible. N\'hésitez pas à visiter les maisons plusieurs fois avant de prendre une décision.</p>\n    </section>\n    \n    <section>\n        <h3>4. Engagez-vous avec des experts</h3>\n        <p>Des experts tels qu\'un agent immobilier et un notaire peuvent vous apporter des conseils précieux et vous guider dans les aspects juridiques et contractuels de l\'achat. Leur expertise vous aidera à sécuriser votre investissement et à éviter les pièges courants lors de l\'achat d\'une propriété.</p>\n    </section>\n    \n    <section>\n        <h3>5. Vérifiez les documents de propriété</h3>\n        <p>Assurez-vous que la propriété est en règle en vérifiant des documents tels que le titre de propriété, les permis de construire, et les relevés de charges. Une vérification approfondie permet de garantir que la maison est libre de toute charge ou litige, vous offrant ainsi une acquisition sereine.</p>\n    </section>\n    \n    <section>\n        <h3>Conclusion</h3>\n        <p>L\'achat d\'une maison est une aventure excitante qui nécessite préparation et réflexion. En suivant ces étapes, vous pouvez être certain de faire un choix éclairé et de trouver la maison qui correspond à vos aspirations. Patience, diligence, et accompagnement sont les clés pour réussir votre projet immobilier.</p>\n    </section>\n</article>\n', 'guide-achat');

-- --------------------------------------------------------

--
-- Table structure for table `contact_form_submissions`
--

CREATE TABLE `contact_form_submissions` (
  `id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `whatsapp` varchar(20) DEFAULT NULL,
  `property_type` enum('appartement','maison','villa','chambre','studio','penthouse','terrain','bureau','commerce','entrepot') NOT NULL,
  `price_range` varchar(50) NOT NULL,
  `description` text NOT NULL,
  `consent` tinyint(1) NOT NULL DEFAULT 0,
  `service` enum('vente','location','evaluation','conseils') NOT NULL,
  `submission_date` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contact_form_submissions`
--

INSERT INTO `contact_form_submissions` (`id`, `email`, `phone`, `whatsapp`, `property_type`, `price_range`, `description`, `consent`, `service`, `submission_date`) VALUES
(1, 'dahsylla00@gmail.com', '+221765580633', '+22136777889', 'appartement', '0', '', 1, '', '2024-11-04 21:24:58'),
(2, 'dahsylla01@gmail.com', '+221781610147', '+221781610147', 'appartement', '0', '', 1, '', '2024-11-28 10:57:30'),
(3, 'dahsylla001@gmail.com', '+221782640278', '+22136777889', 'maison', '0', '', 1, '', '2024-11-28 12:09:01'),
(4, 'dahsylla00@gmail.com', '+221765580633', '+22136777889', 'appartement', '0', '', 1, '', '2024-11-28 16:08:46'),
(5, 'dahsylla00@gmail.com', '+221765580633', '+22136777889', 'appartement', '5789988', 'hello world', 1, 'location', '2024-11-28 16:09:52'),
(6, 'dahsylla001@gmail.com', '76 558 06 33', '783467867', 'maison', '500000', 'Beverly hill', 1, 'location', '2024-11-28 16:25:09'),
(7, 'dahsylla00@gmail.com', '26289387', '26289387', 'villa', '500000', 'Test du formulaire', 1, 'location', '2024-11-29 14:52:56');

-- --------------------------------------------------------

--
-- Table structure for table `equipments`
--

CREATE TABLE `equipments` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `icon` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `equipments`
--

INSERT INTO `equipments` (`id`, `name`, `icon`) VALUES
(1, 'WiFi', 'fas fa-wifi'),
(2, 'Piscine', 'fas fa-swimming-pool'),
(3, 'Télévision', 'fas fa-tv'),
(4, 'Cafetière', 'fas fa-coffee'),
(5, 'Cuisine équipée', 'fas fa-utensils'),
(6, 'Climatisation', 'fas fa-snowflake'),
(7, 'Entrée sécurisée', 'fas fa-shield-alt'),
(8, 'Caméras', 'fas fa-video'),
(9, 'Alarme', 'fas fa-bell'),
(10, 'Parking', 'fas fa-car'),
(11, 'Balcon', 'fas fa-door-closed'),
(12, 'Lave-vaisselle', 'fas fa-utensils'),
(13, 'Salle de sport', 'fas fa-dumbbell'),
(14, 'Dressing', 'fas fa-tshirt'),
(15, 'Baignoire', 'fas fa-bath');

-- --------------------------------------------------------

--
-- Table structure for table `favorites`
--

CREATE TABLE `favorites` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `listing_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `favorites`
--

INSERT INTO `favorites` (`id`, `user_id`, `listing_id`) VALUES
(1, 23, 34),
(3, 23, 36),
(4, 23, 37),
(5, 23, 38),
(6, 23, 39),
(12, 26, 35),
(14, 26, 90),
(15, 12, 97),
(16, 12, 22),
(21, 12, 38),
(22, 12, 155),
(27, 12, 80),
(29, 12, 102),
(30, 12, 222),
(38, 12, 209),
(39, 32, 106),
(40, 32, 28),
(41, 32, 145),
(42, 32, 286),
(43, 32, 309),
(44, 32, 307),
(45, 32, 305),
(46, 32, 304),
(47, 32, 300),
(49, 32, 296),
(50, 32, 287),
(51, 32, 150),
(52, 32, 238),
(54, 32, 209),
(55, 32, 24),
(56, 32, 151);

-- --------------------------------------------------------

--
-- Table structure for table `listings`
--

CREATE TABLE `listings` (
  `id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `adresse` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `prix` bigint(20) DEFAULT NULL,
  `chambre` int(11) NOT NULL,
  `sallebain` int(11) NOT NULL,
  `typeplan` varchar(10) NOT NULL,
  `typesejour` varchar(20) DEFAULT NULL,
  `pays` varchar(100) NOT NULL,
  `ville` varchar(100) NOT NULL,
  `whatsapp` varchar(20) DEFAULT NULL,
  `telephone` varchar(20) NOT NULL,
  `indicatif_whatsapp` varchar(10) DEFAULT NULL,
  `statut` varchar(20) DEFAULT 'offline',
  `typeBien` varchar(50) NOT NULL DEFAULT 'propriete',
  `date` date DEFAULT curdate(),
  `superficie` int(11) NOT NULL DEFAULT 0,
  `url` varchar(255) NOT NULL,
  `location_id` int(11) DEFAULT NULL,
  `is_premium` tinyint(1) DEFAULT 0,
  `ville_id` int(11) DEFAULT NULL,
  `accepts_email` tinyint(1) DEFAULT 0,
  `listing_date` date DEFAULT curdate(),
  `meuble` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `listings`
--

INSERT INTO `listings` (`id`, `email`, `adresse`, `description`, `prix`, `chambre`, `sallebain`, `typeplan`, `typesejour`, `pays`, `ville`, `whatsapp`, `telephone`, `indicatif_whatsapp`, `statut`, `typeBien`, `date`, `superficie`, `url`, `location_id`, `is_premium`, `ville_id`, `accepts_email`, `listing_date`, `meuble`) VALUES
(22, 'dahsylla00@gmail.com', 'Pk 7, Nouakchott', 'Nous proposons un appartement à louer à PK7, en face de l\'école Beeli. L\'appartement comprend une chambre, un salon, une cuisine et une salle de bain. Le loyer est de 27 000 FCFA par mois. L\'électricité et l\'eau sont gratuites.', 2700, 1, 1, 'location', 'mensuel', 'mauritanie', 'nouakchott', '49405309', '49405309', '222', 'online', 'appartement', '2023-08-18', 70, 'location/appartement-a-louer-pk-7-nouakchott-mauritanie-2-22', 32, 0, 31, 0, '2024-11-04', 0),
(23, 'dahsylla00@gmail.com', 'cité plage, Nouakchott', 'Appartement haut standing meublé 30.000 mro (3000 mru) par nuitée', 3000, 1, 1, 'location', 'journalier', 'mauritanie', 'nouakchott', '47828210', '47828210', '222', 'online', 'appartement', '2023-08-18', 120, 'location/appartement-a-louer-cite-plage-nouakchott-mauritanie-4-23', 33, 0, 31, 0, '2024-11-04', 0),
(24, 'dahsylla00@gmail.com', '6ème, Nouakchott', 'Nous proposons une maison à vendre à 6ème à 4 appartements en bas et 4 appartements en haut. La maison dispose d\'une boutique, d\'une douche et d\'une cuisine. Le prix de vente est de 25 millions ancien ouguiya. Le loyer mensuel est de 220 000 ancien ouguiya.', 2500000, 4, 1, 'vente', '', 'mauritanie', 'nouakchott', '38269663', '38269663', '222', 'online', 'maison', '2023-08-18', 150, 'vente/maison-a-vendre-6eme-nouakchott-mauritanie-2-24', 34, 0, 31, 0, '2024-11-04', 0),
(25, 'dahsylla00@gmail.com', 'cité plage, Nouakchott', 'Nous proposons un appartement meublé à louer à la Cité Plage, côté gauche, pas loin de Rim Gaz. L\'appartement est composé de :\n\n-Une chambre avec salle de bain climatisée\n-Une chambre simple\n-Un salon climatisé avec balcon\nLe loyer est de 200 00 MRU par mois.', 30000, 2, 1, 'location', 'journalier', 'mauritanie', 'nouakchott', '49517312', '49517312', '222', 'online', 'appartement', '2023-08-18', 60, 'location/appartement-a-louer-cite-plage-nouakchott-mauritanie-4-25', 33, 0, 31, 0, '2024-11-04', 0),
(26, 'dahsylla00@gmail.com', 'Tevragh zeyna, Nouakchott', 'Nous proposons une grande villa duplex à louer à TVZ, route de Nouadhibou, derrière l\'ambassade des États-Unis. La villa dispose de 9 pièces, dont 2 salons, plusieurs chambres autonomes, une grande cuisine, une cour ouverte avec deux accès directs et un parking fermé pour 2 véhicules. La villa est idéale pour des bureaux ou une résidence privée.', 50000, 6, 1, 'location', 'mensuel', 'mauritanie', 'nouakchott', '47828210', '47828210', '222', 'online', 'villa', '2023-08-18', 100, 'location/villa-a-louer-tevragh-zeyna-nouakchott-mauritanie-2-26', 35, 0, 31, 0, '2024-11-04', 0),
(27, 'dahsylla00@gmail.com', 'cité plage, Nouakchott', 'Nous proposons un studio en location à la Cité Plage, à côté du Total et non loin des pompiers. Le studio est composé de deux chambres, d\'un séjour, de deux balcons (un dans la cuisine et l\'autre dans le couloir). Le loyer est de 80 000 MRU par mois.\n\nLes conditions de location sont les suivantes :\n\nDépôt de garantie : 3 mois de loyer', 8000, 2, 1, 'location', 'mensuel', 'mauritanie', 'nouakchott', '48707382', '48707382', '222', 'online', 'studio', '2023-08-18', 80, 'location/studio-a-louer-cite-plage-nouakchott-mauritanie-2-27', 33, 0, 31, 0, '2024-11-04', 0),
(28, 'dahsylla00@gmail.com', 'route de nouadhibou, Nouakchott', 'Nous proposons un duplex luxueux à la location longue durée à NKC, à 150 mètres de la route de Nouadhibou. Le duplex est équipé de toutes les technologies modernes pour vous offrir un confort maximal. Au rez-de-chaussée, vous trouverez une cuisine américaine entièrement équipée, un espace de vie et un grand salon avec une finition marocaine. À l\'étage, vous trouverez une grande suite parentale, une deuxième chambre et un autre salon. Le duplex est un vrai bijou.\n\nLe prix de la location vide est de 55 000 MRU par mois. Le prix de la location meublée est de 70 000 MRU par mois.', 55000, 2, 1, 'location', 'mensuel', 'mauritanie', 'nouakchott', '42202268', '42202268', '222', 'online', 'appartement', '2023-08-18', 100, 'location/appartement-a-louer-route-de-nouadhibou-nouakchott-mauritanie-2-28', 36, 0, 31, 0, '2024-11-04', 0),
(29, 'dahsylla00@gmail.com', 'sokogim ksar, Nouakchott', 'Nous proposons une maison à vendre de 1000 m² située derrière la présidence. La maison dispose de 4 chambres en haut, toutes avec salles de bain, 5 salons ouverts en bas et une piscine. Le prix de vente est de 15 millions MRU. Le loyer mensuel est de 200 mille MRU Contact 46918544-36918544.', 15000000, 4, 4, 'vente', '', 'mauritanie', 'nouakchott', '46918544', '46918544', '222', 'online', 'maison', '2023-08-18', 200, 'vente/maison-a-vendre-sokogim-ksar-nouakchott-mauritanie-2-29', 37, 0, 31, 0, '2024-11-04', 0),
(30, 'dahsylla00@gmail.com', 'Gombe, Kinshasa', 'Deux beaux appartements à louer à Kinshasa-Gombe, vers INA.\n\nDescription:\n\nDeux chambres\nDeux salles de bain\nUn salon avec une cuisine américaine meublée\nUn parking\nPrix:\n\n1 200 $ par mois, payables trimestriellement.\nSpécifications:\n\nSécurité 24h/24\nÉlectricité stable, avec un groupe électrogène en cas de coupure\nEau courante permanente\nEmplacement:\n\nL\'appartement est situé dans un quartier calme de la commune de Gombe, à proximité de toutes les commodités.', 3100000, 2, 2, 'location', 'mensuel', 'congo', 'kinshasa', '825074674', '825074674', '243', 'online', 'appartement', '2023-08-18', 150, 'location/appartement-a-louer-gombe-kinshasa-congo-3-30', 47, 0, 11, 0, '2024-11-04', 0),
(31, 'dahsylla00@gmail.com', 'Huilerie, Kinshasa', 'Appartement climatisé à louer à Kinshasa/Huilerie\n\nCaractéristiques:\n\n3 chambres\n1 salon\n1 salle à manger\n1 cuisine\n2 salles de bain\n1 balcon\n1 parking\nClimatisation\nPrix: 750 $ par mois, toutes charges comprises\n\nEmplacement: L\'appartement est situé dans la commune de Kinshasa/Huilerie, à proximité de toutes les commodités, notamment des commerces, des écoles et des transports en commun.', 2000000, 3, 2, 'location', 'mensuel', 'congo', 'kinshasa', '994999919', '994999919', '243', 'online', 'appartement', '2023-08-18', 90, 'location/appartement-a-louer-huilerie-kinshasa-congo-2-31', 48, 0, 11, 0, '2024-11-04', 0),
(32, 'dahsylla00@gmail.com', 'Ngaliema, Kinshasa', 'Location d un appartement • 2 Chambres • Salon • Salle à manger • Cuisine équipée • 2 Salles de bain • Toilette Visiteur • Parking • Entièrement climatisé • L eau ok • Courant ok • Loyer : 550$ • Garantie : 3+1', 1400000, 2, 2, 'location', 'mensuel', 'congo', 'kinshasa', '974964678', '974964678', '243', 'online', 'appartement', '2023-08-18', 80, 'location/appartement-a-louer-ngaliema-kinshasa-congo-3-32', 49, 0, 11, 0, '2024-11-04', 0),
(33, 'dahsylla00@gmail.com', 'Limete, Kinshasa', 'Un appartement impeccable climatisé de 3 chambres, 2 salles de bains, avec jardin, vérandas et parking, situé au deuxième étage d\'un immeuble sécurisé et situé à Kinshasa, dans la commune de Limete, à la cité du fleuve, B.A.T. Poids Lourds, est disponible à la location pour 1 250 $ par mois.', 3000000, 3, 2, 'location', 'mensuel', 'congo', 'kinshasa', '0906334637', '0906334637', '243', 'online', 'appartement', '2023-08-18', 120, 'location/appartement-a-louer-limete-kinshasa-congo-3-33', 50, 0, 11, 0, '2024-11-04', 0),
(34, 'dahsylla00@gmail.com', 'Gombe, Kinshasa', 'TRÈS BEL APPARTEMENT MEUBLÉ EN LOCATION AU CENTRE VILLE DE KINSHASA 🔹Localisation: GOMBE 🔹Description: Vous offre un standing de bonne qualité, dans un cadre idéal qui vous correspond (Lumineux, accueillant, spacieux) 🔹2 chambres 🔹Salon cuisine équipée 🔹Salle de bain 🔹Terrasse 🔹Toutes les pièces sont climatisés. LOYER :2 chambres 120$jour 1 chambre 80$jour ', 280000, 2, 1, 'location', 'journalier', 'congo', 'kinshasa', '811479899', '811479899', '243', 'online', 'appartement', '2023-08-18', 100, 'location/appartement-a-louer-gombe-kinshasa-congo-3-34', 47, 0, 11, 0, '2024-11-04', 0),
(35, 'dahsylla00@gmail.com', 'Limete, Kinshasa', 'Un appartement vide mis en location à limete salongo No loin du blvd lumumba Réf/hôpital akram C est trois chambres salon cuisine et 2 salles de bains Parkings disponibles Garantie locative 4mois Loyer 500$', 1200000, 3, 2, 'location', 'journalier', 'congo', 'kinshasa', '0810747280', '0810747280', '243', 'online', 'appartement', '2023-08-18', 80, 'location/appartement-a-louer-limete-kinshasa-congo-3-35', 50, 0, 11, 0, '2024-11-04', 0),
(36, 'dahsylla00@gmail.com', 'Mbudi, Kinshasa', 'Kinshasa/ RDC🇨🇩 🔸Commune : *Mont-Ngafula* 🔸 Quartier : *Cpa-mushie* 🔸 Localité : *Mbudi* 🔸 Arrêt :*PHARMACIE* 🔸 Référence : *ESPACE GOLDEN PLAZA* La parcelle est non loin de Macadam Loyer : 110$ 🔸 Garantie :4+1 *Contient 🔆 STUDIO VASTE 🔆 SALLE DE BAIN 🔆 DOUCHE EXTÉRIEURE POUR VISITEUR 🔆Parking 🔆Clôturer + Portail 🔆 Courant départ unique ET L EAU STABLE Récemment construire ', 260000, 1, 1, 'location', 'mensuel', 'congo', 'kinshasa', '826787802', '826787802', '243', 'online', 'studio', '2023-08-18', 40, 'location/studio-a-louer-mbudi-kinshasa-congo-2-36', 51, 0, 11, 0, '2024-11-04', 0),
(37, 'dahsylla00@gmail.com', 'Kinshasa', 'Appartement très très propres mise en location Duplex GB 3 grand chambre Double salon Cuisine équipée 3 Salle de bains Parking disponible Climatiseur partout 2000$ x 4+1 Référence Mino Congo Nouvelle construction', 4700000, 3, 3, 'location', 'mensuel', 'congo', 'kinshasa', '0850353355', '0850353355', '243', 'online', 'appartement', '2023-08-18', 200, 'location/appartement-a-louer--kinshasa-congo-2-37', 52, 0, 11, 0, '2024-11-04', 0),
(38, 'dahsylla00@gmail.com', 'Ngaliema , Kinshasa', 'Location - Appartement dans la commune de Ngaliema - Prix : 450$- Garantie : 4 Mois + 1  = Description : • 3 Chambres • Salon • Cuisine • Salle de bain • Salle à manger = Autres détails : -  Climatisation -  Parking disponible -  L eau & L électricité Stable = Localisation : Kinshasa - Ngaliema = Référence : DGC vers l’arrêt Baleinière', 1000000, 3, 1, 'location', 'mensuel', 'congo', 'kinshasa', '974116497', '974116497', '243', 'online', 'appartement', '2023-08-18', 150, 'location/appartement-a-louer-ngaliema-kinshasa-congo-3-38', 49, 0, 11, 0, '2024-11-04', 0),
(39, 'dahsylla00@gmail.com', 'Ngaliema , Kinshasa', 'LOCATION D’UNE VILLA DUPLEX INDÉPENDANTE DOTÉE D’UN BÂTIMENT DE R+1 AVEC 3 CHAMBRES SITUÉE À NGALIEMA , DANS UN BEL EMPLACEMENT ACCESSIBLE. #LOYER : 2.000$  3 chambres avec terrasse,3 salle d’eau,1 vaste séjour, 1 coin repas, 1 cuisine spacieuse,1 magasin. Guérite Sanitaire personnel extérieur Cour pavée Garage couvert Espace parking Eau coule en permanence Électricité très stable Citerne d’eau Hydrophore DESCRIPTION Localisations : Kinshasa-Ngaliema Type de bien : villa duplex  Disponibilité : immédiate ( oui ) ', 4700000, 3, 3, 'location', 'mensuel', 'congo', 'kinshasa', '993435035', '993435035', '243', 'online', 'villa', '2023-08-18', 100, 'location/villa-a-louer-ngaliema-kinshasa-congo-2-39', 49, 0, 11, 0, '2024-11-04', 0),
(40, 'dahsylla00@gmail.com', 'Emana, Yaoundé', '2 chambres avec placard 2 douches Salon, cuisine dans le camp avec parking Prix :90mill/mois 3mois', 90000, 2, 2, 'location', 'mensuel', 'cameroun', 'yaounde', '654974500', '654974500', '237', 'online', 'maison', '2023-08-18', 60, 'location/maison-a-louer-emana-yaounde-cameroun-2-40', 62, 0, 21, 0, '2024-11-04', 0),
(41, 'dahsylla00@gmail.com', 'Bastos, Yaoundé', 'Jolie Studio meublé située à Yaoundé au Carrefour bastos accès bitumé et proche de la de moulin de france, et super marché dovv bastos Composée: ✅Salon, chambre , cuisine , douche , parking ✅Eau chaude , micro onde , vigile, canal+ prix 25 mil/ nuit .', 25000, 1, 1, 'location', 'journalier', 'cameroun', 'yaounde', '699131417', '699131417', '237', 'online', 'studio', '2023-08-18', 40, 'location/studio-a-louer-bastos-yaounde-cameroun-2-41', 63, 0, 21, 0, '2024-11-04', 0),
(42, 'dahsylla00@gmail.com', 'Damas, Yaoundé', 'Studio meublé disponible à Yaoundé Au quartier damas Chambre climatisée Salon avec Canalsat Cuisine équipée Douche avec eau chaude Wifi Prix 20.000 FCFA par jour', 20000, 1, 1, 'location', 'journalier', 'cameroun', 'yaounde', '656938969', '656938969', '237', 'online', 'studio', '2023-08-18', 50, 'location/studio-a-louer-damas-yaounde-cameroun-2-42', 64, 0, 21, 0, '2024-11-04', 0),
(43, 'dahsylla00@gmail.com', 'Bastos, Yaoundé', 'F2 meublé à #Yaoundé Cameroun Au quartier #bastos derrière Hybrid Chambre climatisée 2 douches avec eau chaude Machine à laver Salon climatisé canal plus Gardien parking Forage Salle de sport Groupe électrogène', 40000, 1, 2, 'location', 'journalier', 'cameroun', 'yaounde', '656938969', '656938969', '237', 'online', 'propriete', '2023-08-18', 100, 'location/propriete-a-louer-bastos-yaounde-cameroun-2-43', 63, 0, 21, 0, '2024-11-04', 0),
(44, 'dahsylla00@gmail.com', 'Etoameki, Yaoundé', 'APPARTEMENT HAUT STANDING A LOUÉ À ETOAMEKI Deux Appartements nouvellement construit en location près D’elig Essono  02 belles chambres 02 jolies douches  salon staffé avec lumière intégré au Rez de chaussé et au premier niveau eau chaude parking', 170000, 2, 2, 'location', 'mensuel', 'cameroun', 'yaounde', '696477700', '696477700', '237', 'online', 'appartement', '2023-08-18', 90, 'location/appartement-a-louer-etoameki-yaounde-cameroun-2-44', 65, 0, 21, 0, '2024-11-04', 0),
(45, 'dahsylla00@gmail.com', 'Fougerol, Yaoundé', 'Studio Moderne Lieu : Fougerol Prix : 50.000 x 5 + 2 01 Salon 01 Chambre 01 Douche Cuisiné Parking Forage  Proche de la route', 50000, 1, 1, 'location', 'mensuel', 'cameroun', 'yaounde', '655921588', '655921588', '237', 'online', 'studio', '2023-08-18', 40, 'location/studio-a-louer-fougerol-yaounde-cameroun-2-45', 66, 0, 21, 0, '2024-11-04', 0),
(46, 'dahsylla00@gmail.com', 'Nkoabang, Yaoundé', 'Studio Moderne Lieu : Nkoabang Prix : 50.000 x 3+2 Salon Chambre Douche Cuisine Parking', 50000, 1, 1, 'location', 'mensuel', 'cameroun', 'yaounde', '655921588', '655921588', '237', 'online', 'studio', '2023-08-18', 70, 'location/studio-a-louer-nkoabang-yaounde-cameroun-2-46', 67, 0, 21, 0, '2024-11-04', 0),
(47, 'dahsylla00@gmail.com', 'Nkoabang, Yaoundé', 'Appartement Moderne Lieu : Nkoabang Prix : 80.000 x 4 + 2 01 Salon 02 Chambres 02 Douches  01 Cuisiné Forage Parking  ', 80000, 2, 2, 'location', 'mensuel', 'cameroun', 'yaounde', '655921588', '655921588', '237', 'online', 'appartement', '2023-08-18', 60, 'location/appartement-a-louer-nkoabang-yaounde-cameroun-2-47', 67, 0, 21, 0, '2024-11-04', 0),
(48, 'dahsylla00@gmail.com', 'Makepe, Yaoundé', 'Appartement haut standing à #makepe Localisation: #makepe Description : 02 belles chambres avec des placards 01 salon lumineux et ultra raffiné 01 cuisine avec des placards 02 douches modernes 02 balcons privés Parking forage et prépayé Gardien H24 ( a quelques mètres du goudron et à un prix très doux )', 80000, 2, 2, 'location', 'mensuel', 'cameroun', 'yaounde', '681018801', '681018801', '237', 'online', 'appartement', '2023-08-18', 100, 'location/appartement-a-louer-makepe-yaounde-cameroun-2-48', 68, 0, 21, 0, '2024-11-04', 0),
(49, 'dahsylla00@gmail.com', 'Fouda, Yaoundé', 'MAGNIFIQUE PETITE VILLA À FOUDA jolie maison individuelle en location au quartier fouda 03 chambres, 02douches Avec staff, dressing et buanderie Nouvellement construit Près de la route mais dans un environnement calme et sécurisé Ideal pour habitation comme pour bureau Parking interne de 02 voitures et externe de 05 voitures', 350000, 3, 2, 'location', 'mensuel', 'cameroun', 'yaounde', '677023498', '677023498', '237', 'online', 'villa', '2023-08-18', 82, 'location/villa-a-louer-fouda-yaounde-cameroun-2-49', 69, 0, 21, 0, '2024-11-04', 0),
(50, 'dahsylla00@gmail.com', 'Niamey2000, Niamey', 'Location d une mini villa très propres Prix location 80mille par mois Niamey2000 a côte de l école primaire route fillingue 7 Composée de Trois chambres salons Deux douches internes Une cuisine interne Un salle a mange Carreaux et vitrée Pavée dans la cour Une douche visiteurs', 80000, 3, 2, 'location', 'mensuel', 'niger', 'niamey', '84842424', '84842424', '227', 'online', 'villa', '2023-08-18', 60, 'location/villa-a-louer-2000-niamey-niger-2-50', 80, 0, 61, 0, '2024-11-04', 0),
(51, 'dahsylla00@gmail.com', 'Koubia, Niamey', 'Une très belle maison à vendre!!!! Elle est située au quartier Koubia non loin de l école Sikar. * Un grand salon,03 chambres,03 douches interne,01 magasin interne,01 cuisine interne,01salle à manger,01 douche externe,01 dépendance et une grande cour en pavé. * 50 millions à discuter légèrement.', 50000000, 3, 3, 'vente', '', 'niger', 'niamey', '96356499', '96356499', '227', 'online', 'maison', '2023-08-18', 82, 'vente/maison-a-vendre-koubia-niamey-niger-2-51', 78, 0, 61, 0, '2024-11-04', 0),
(52, 'dahsylla00@gmail.com', 'Francophonie, Niamey', 'Une maison location au quartier francophonie vers indou koira une très belle villa nouvellement construite jamais habité sur 600m² avec deux grandes portails composé de : 3 grand chambre salon 3 douche interne cuisine salle à manger dépendance douche externe carreaux vitré pavé staffé peut prendre 6 voiture 300 mille', 300000, 3, 3, 'location', 'mensuel', 'niger', 'niamey', '94402839', '94402839', '227', 'online', 'maison', '2023-08-18', 80, 'location/maison-a-louer-francophonie-niamey-niger-2-52', 79, 0, 61, 0, '2024-11-04', 0),
(53, 'dahsylla00@gmail.com', 'Niamey 2000, Niamey', 'Location d une chambres salons nouvelle construction jamais habituée cours commune de 3personne avec douche interne et douche visiteurs terrasse compteur d électricité individuels a 35000fcfa/mois Niamey 2000 sur la 3éme latérite vers gandjiyo étage contacté moi ', 35000, 1, 1, 'location', 'mensuel', 'niger', 'niamey', '84842424', '84842424', '227', 'online', 'chambre', '2023-08-18', 100, 'location/chambre-a-louer-2000-niamey-niger-2-53', 77, 0, 61, 0, '2024-11-04', 0),
(54, 'dahsylla00@gmail.com', 'Niamey 2000, Niamey', 'location d une maison a étage très propres Prix location 125mille/mois Niamey2000 côte gauche juste derrière la station Oriba Composée de 4chambres salons 3douches internes Une cuisine interne Une salle a mange Carreaux et vitrée staffs Staffs terrasse Douche visiteurs', 125000, 4, 3, 'location', 'mensuel', 'niger', 'niamey', '94402839', '94402839', '227', 'online', 'maison', '2023-08-18', 80, 'location/maison-a-louer-2000-niamey-niger-5-54', 77, 0, 61, 0, '2024-11-04', 0),
(55, 'dahsylla00@gmail.com', 'Sonuci, Niamey', 'Location d une maison très propres Prix location 150mille par mois Sonuci vers l école sikar Composée de Trois chambres salons Deux douches internes Une cuisines internes Un salle a mange Carreaux et vitrée Une douche visiteurs Une annexée +pavée dans la maison', 150000, 3, 2, 'location', 'mensuel', 'niger', 'niamey', '84842424', '84842424', '227', 'online', 'maison', '2023-08-18', 83, 'location/maison-a-louer-sonuci-niamey-niger-2-55', 80, 0, 61, 0, '2024-11-04', 0),
(56, 'dahsylla00@gmail.com', 'Niamey 2000, Niamey', 'Mise en location d une maison en étage situé a Niamey 2000 a côté de barebari machine composé de:4 chambres 2 salons, 2 cuisin, 1magasin 3 douches interne,1 salle a manger 1 depandance a la porte Carrelé vitré, Staff Prix : 150.000 par mois', 150000, 4, 3, 'location', 'mensuel', 'niger', 'niamey', '96578635', '96578635', '227', 'online', 'maison', '2023-08-18', 82, 'location/maison-a-louer-2000-niamey-niger-5-56', 77, 0, 61, 0, '2024-11-04', 0),
(57, 'dahsylla00@gmail.com', 'Goudelle, Niamey', '1 chambre salon cours unique Quartier Goudelle devant plaque mamie dans le  virage de plaque koubeyni Prix 40mille /moi', 40000, 1, 1, 'location', 'mensuel', 'niger', 'niamey', '91042188', '91042188', '227', 'online', 'maison', '2023-08-18', 82, 'location/maison-a-louer-goudelle-niamey-niger-2-57', 80, 0, 61, 0, '2024-11-04', 0),
(58, 'dahsylla00@gmail.com', 'Niamey 2000, Niamey', 'Des chambres salon nouvellement construit mise en location composé d une chambre salon doushe inteur cuisine inteur avec staff quartier Niamey deux mille vers noura ponpi prix 40 mille par mois', 40000, 1, 1, 'location', 'mensuel', 'niger', 'niamey', '88722897', '88722897', '227', 'online', 'maison', '2023-08-18', 80, 'location/maison-a-louer-2000-niamey-niger-5-58', 77, 0, 61, 0, '2024-11-04', 0),
(59, 'dahsylla00@gmail.com', 'Niamey 2000, Niamey', 'Location d une maison en dalle climatisation dans chaque chambre, terrasse en haut, très propre situé a Niamey 2000 un peu devant tagabati composé de: 3chmbre salon 2douche interne 1cuisine 1magasin. 4climatiseurs 1depandance Carrelé, vitré, cour pavé, Prix : 100.000 par mois', 100000, 3, 2, 'location', 'mensuel', 'niger', 'niamey', '97173230', '97173230', '227', 'online', 'maison', '2023-08-18', 82, 'location/maison-a-louer-2000-niamey-niger-5-59', 77, 0, 61, 0, '2024-11-04', 0),
(60, 'dahsylla00@gmail.com', 'Aci 2000, Bamako', 'Nous vous proposons cet appartement magnifique meublé à louer Aci 2000 dans un endroit calme propre et sécurisé. Objet : Location appartement meublé Composition : 02 chambres, 01 salon, 02 toilettes, 01 cuisine moderne bien équipé, garage voiture , sécurisé assurée etc… NB: un endroit que vous allez apprécier Prix: 600.000f/ mois soit 30.000f/ nuitée ', 30000, 2, 2, 'location', 'journalier', 'mali', 'bamako', '70672502', '70672502', '223', 'online', 'appartement', '2023-08-18', 60, 'location/appartement-a-louer-aci-2000-bamako-mali-2-60', 84, 0, 51, 0, '2024-11-04', 0),
(61, 'dahsylla00@gmail.com', 'Tchimbamba, Bamako', 'Villa s3 mis en location mensuelle comportant :3 chambres à coucher Salon vaste Cuisine moderne équipée 2 salles d eau attenante Bach a eau suppresseur Climatisé entièrement Toilette visiteurs Prix du loyer 200.000fr hors charges Quartier tchimbamba', 200000, 3, 2, 'location', 'mensuel', 'mali', 'bamako', '065765676', '065765676', '223', 'online', 'villa', '2023-08-18', 82, 'location/villa-a-louer-tchimbamba-bamako-mali-2-61', 85, 0, 51, 0, '2024-11-04', 0),
(62, 'dahsylla00@gmail.com', 'Sebenicoro, Bamako', 'Nous vous proposons cet appartement chambre salon à louer Objet : location appartement meublé Composition : 01 chambre salon, toilette, cuisine très propre ! Prix : 20.000f/ jours soit 350.000f/ mois Lieu : sebenicoro BAMAKO ', 20000, 1, 1, 'location', 'journalier', 'mali', 'bamako', '70672502', '70672502', '223', 'online', 'appartement', '2023-08-18', 45, 'location/appartement-a-louer-sebenicoro-bamako-mali-2-62', 86, 0, 51, 0, '2024-11-04', 0),
(63, 'dahsylla00@gmail.com', 'ZERNY, Bamako', 'Location: Appartement Sépare tout neuf,il ya l eau et électricité disponible .Quartier:ZERNY(Terminus de Banankabougou). Composition:3 Chambre Salon,2 douchés interieur,dont 1 dans la chambre principale et l autre au couloir,Cuisiné moderné,Magasin,Garage. Prix:125000f/mois.', 125000, 3, 2, 'location', 'journalier', 'mali', 'bamako', '75596719', '75596719', '223', 'online', 'appartement', '2023-08-18', 55, 'location/appartement-a-louer-zerny-bamako-mali-2-63', 87, 0, 51, 0, '2024-11-04', 0),
(64, 'dahsylla00@gmail.com', 'Siracoro cité trésor, Bamako', 'Location des appartements séparés Quartier Siracoro cité trésor Composition : 2 chambres salon 2 douches , un magasin et une cuisine moderne Loyer mensuel : 100 000 Fcfa Infoline', 100000, 2, 2, 'location', 'mensuel', 'mali', 'bamako', '74356459', '74356459', '223', 'online', 'appartement', '2023-08-18', 40, 'location/appartement-a-louer-siracoro-cite-tresor-bamako-mali-2-64', 88, 0, 51, 0, '2024-11-04', 0),
(65, 'dahsylla00@gmail.com', 'Sotuba Aci, Bamako', 'Nous avons le plaisir de vous proposer cet appartement meublé très magnifique à louer dans un endroit calme propre et sécurisé.Objet : Location appartement meublé Lieu : Sotuba Aci Composition : 03 chambres, 01 salon, 02 toilettes, 01 cuisine moderne bien équipé, garage voiture, salle de gym ( sport) , haute standing ', 30000, 3, 2, 'location', 'journalier', 'mali', 'bamako', '70672502', '70672502', '223', 'online', 'appartement', '2023-08-18', 60, 'location/appartement-a-louer-sotuba-aci-bamako-mali-2-65', 89, 0, 51, 0, '2024-11-04', 0),
(66, 'dahsylla00@gmail.com', 'cité Tellem, Bamako', 'Location Villa base à la cité Tellem composé de : - 3chambres salon 2douches cuisine moderne 2 annexes garage toilette visiteurs ', 300000, 3, 2, 'location', 'mensuel', 'mali', 'bamako', '74381682', '74381682', '223', 'online', 'villa', '2023-08-18', 220, 'location/villa-a-louer-cite-tellem-bamako-mali-2-66', 90, 0, 51, 0, '2024-11-04', 0),
(67, 'dahsylla00@gmail.com', 'Sebenikoro, Bamako', 'Villa très propre à louer à sebenikoro, très accessible. Composée de 3 chambres salon cuisine cuisine, avec annexes.', 275000, 3, 1, 'location', 'mensuel', 'mali', 'bamako', '68615656', '68615656', '223', 'online', 'villa', '2023-08-18', 200, 'location/villa-a-louer-sebenikoro-bamako-mali-2-67', 91, 0, 51, 0, '2024-11-04', 0),
(68, 'dahsylla00@gmail.com', 'Magnabougou Corniche, Bamako', 'Appartement séparé disponible au Rez-de-chaussée situé à Magnabougou Corniche. Composition : 3 chambres ,Salon, 2 douche, cuisine moderne, 2 annexe, toilette visiteur.', 350000, 3, 2, 'location', 'mensuel', 'mali', 'bamako', '74381682', '74381682', '223', 'online', 'appartement', '2023-08-18', 130, 'location/appartement-a-louer-magnabougou-corniche-bamako-mali-2-68', 92, 0, 51, 0, '2024-11-04', 0),
(70, 'dahsylla00@gmail.com', 'COCODY RIVIERA, abidjan', 'VENTE Abidjan COCODY RIVIERA M BADON près de l ambassade de Chine.un DUPLEX 07 PIÈCES. -3 ch avec salle d eau à l étage avec 1 séjour. -1 ch au rez-de-chaussée avec 2 séjours. -1 annexe avec salle salle d eau. -1 WC visiteur. -une réserve -1 cuisine africaine -1 Cuisine européenne -1 Salle d eau service -1 salle à manger -1 garage 2 voitures -parcelle de 475 m2 Avec ACD.', 350000000, 3, 3, 'vente', '', 'cotedivoire', 'abidjan', '0143452380', '0143452380', '225', 'online', 'maison', '2023-08-18', 150, 'vente/maison-a-vendre-cocody-riviera-abidjan-cotedivoire-2-70', 99, 0, 41, 0, '2024-11-04', 0),
(71, 'dahsylla00@gmail.com', 'Anyama, abidjan', '[ PROMOTION IMMOBILIÈRE ]Dans le grand Abidjan...🏠🏠 Située à Anyama précisément à Ebimpé non loin du stade olympique et du carrefour grand séminaire, LA CITE LES OLYMPES vous propose des villas de : 4 PIECES à 35.000.000 FCFA  sur 200 m² Dans une zone déjà habitée et en construction et accès très facile, Possibilité de paiement échelonné en faisant un apport initial de 30% à la réservation et le reliquat sur 2 ans, 📙 ACD , AGRÉMENT PROMOTEUR,PERMIS DE DE CONSTRUIRE DISPONIBLES. 🚨 Ne ratez pas cette belle opportunité d habiter dans le grand Abidjan.', 35000000, 2, 1, 'vente', '', 'cotedivoire', 'abidjan', '0505487383', '0505487383', '225', 'online', 'maison', '2023-08-18', 120, 'vente/maison-a-vendre-anyama-abidjan-cotedivoire-2-71', 100, 0, 41, 0, '2024-11-04', 0),
(72, 'dahsylla00@gmail.com', 'cocody angré, abidjan', 'Très bel appartement de 3 pièces très bon standing et tout neuf, disponible en location à cocody angré zone nouveau chu, très facile d accès.Elle possède: * cour avant (moyenne) et arrière (plus grande) * grande cuisine + grande buanderie + chauffe-eau * Grand séjour avec spot * 2 grandes chambres autonomes + wc visiteur Loyer : 380mil Conditions : 5mois', 380000, 2, 1, 'location', 'mensuel', 'cotedivoire', 'abidjan', '0707822390', '0707822390', '225', 'online', 'appartement', '2023-08-18', 80, 'location/appartement-a-louer-cocody-angre-abidjan-cotedivoire-2-72', 101, 0, 41, 0, '2024-11-04', 0),
(73, 'dahsylla00@gmail.com', '2 PLATEAUX, abidjan', 'LOCATION_PENTHOUSE_AUX^2PLATEAUX Un Penthouse luxueux de 5 pièces est mis en location aux 2Plateaux 7em tranche 4chmabres autonomes, Toilette Visiteurs, De grande terrasses, Cuisine semi-équipée,Une vue panoramique sur Abidjan,Ascenseur, Groupe électrogène,Réserve d’eau, Parking interne et externe,Sécurisé h24/24.Loyer:1,5 millions ', 1500000, 4, 1, 'location', 'mensuel', 'cotedivoire', 'abidjan', '0749709165', '0749709165', '225', 'online', 'penthouse', '2023-08-18', 200, 'location/penthouse-a-louer-2-plateaux-abidjan-cotedivoire-2-73', 102, 0, 41, 0, '2024-11-04', 0),
(74, 'dahsylla00@gmail.com', 'Riviera 3, Bonoumin, abidjan', 'Résidences meublées de haut standing disponible Riviera 3, Bonoumin, près d’abdijan mall Appartement de 4pièces Prix: 140.000 CFA/nuit Chaque pièce dispose d un climatiseur et d une salle de bain privative. Vous aurez á votre disposition Netflix, Internet très haut débit et du cable TV. 3 Chambres - 3 lits - 4 douches - Espace de travail - Espace déjeuner avec machine Nespresso et capsules gratuites - Machine á laver - Cuisinière - Concièrgerie 24h/24 - Surveillance', 140000, 3, 4, 'location', 'journalier', 'cotedivoire', 'abidjan', '0545579173', '0545579173', '225', 'online', 'appartement', '2023-08-18', 60, 'location/appartement-a-louer-riviera-3-bonoumin-abidjan-cotedivoire-2-74', NULL, 0, 41, 0, '2024-11-04', 0),
(75, 'dahsylla00@gmail.com', 'Cité Aralia, abidjan', '02 Deux Belles Villas en vente à 3 Min de China Mall et 10 min de l aéroport FHB dans une très belle cité viabilisée et habitée, la Cité Aralia. Bâtie sur une surface de 294,10 m²/Villa. Maisons très spacieuses et aérées avec chacune : - Des chambres autonomes - Une grande Toiture terrasse de 71m² - Un espace pour piscine et Jardin de 21,92 m² - Un garage Prix 75 000 000 Fcfa l unités ', 75000000, 2, 1, 'vente', '', 'cotedivoire', 'abidjan', '0707007674', '0707007674', '225', 'online', 'villa', '2023-08-18', 250, 'vente/villa-a-vendre-cite-aralia-abidjan-cotedivoire-2-75', 104, 0, 41, 0, '2024-11-04', 0),
(76, 'dahsylla00@gmail.com', 'Riviera golf beverly hills, abidjan', 'RIVIERA GOLF BEVERLY HILLS Location d une superbe villa duplex de 4 chambres autonomes, 1 bureau, séjour,  salle à manger, cuisine spacieuse, grand jardin, belle piscine, parking 8 véhicules, guérite pour les vigiles. LOYER: 4 millions NB: Habitation exclusivement Visite sur rdv ferme ', 4000000, 4, 1, 'location', 'mensuel', 'cotedivoire', 'abidjan', '0749709165', '0749709165', '225', 'online', 'villa', '2023-08-18', 300, 'location/villa-a-louer-riviera-golf-beverly-hills-abidjan-cotedivoire-2-76', 105, 0, 41, 0, '2024-11-04', 0),
(77, 'dahsylla00@gmail.com', 'Bingerville laurier20, abidjan', 'LOCATION,D UNE JOLIE VILLA BASSE DE 4PIECES À BINGERVILLE LAURIER20 AVEC: UNE TERRASSE, COUR ARRIÈRE, BUANDERIE, TOUTES LES COMMODITÉS REQUISES. 2 CHAMBRES AUTONOMES 1 CHAMBRE COMMUNE AVEC TOILETTE VISITEURS LOYER MENSUEL 200.000FCFA CONDITIONS 5 MOIS', 200000, 3, 1, 'location', 'mensuel', 'cotedivoire', 'abidjan', '0777995569', '0777995569', '225', 'online', 'villa', '2023-08-18', 200, 'location/villa-a-louer-bingerville-laurier20-abidjan-cotedivoire-2-77', 106, 0, 41, 0, '2024-11-04', 0),
(78, 'dahsylla00@gmail.com', 'Riviera Faya, abidjan', '0789787720 / 0150868285 A Louer 2 pièces 2 douches Avec Cour Avant et Arrière Au Rez-de-chaussée Nouvelle Construction Loyer: 170.000fr Situé À Riviera Faya Après Cité Génie 2000 NB: une seule porte disponible vient avec ta caution. Conditions: 5 mois Visite: 5.000Fr', 170000, 2, 2, 'location', 'mensuel', 'cotedivoire', 'abidjan', '0789787720', '0789787720', '225', 'online', 'maison', '2023-08-18', 150, 'location/maison-a-louer-riviera-faya-abidjan-cotedivoire-2-78', 107, 0, 41, 0, '2024-11-04', 0),
(79, 'dahsylla00@gmail.com', 'Bingerville, abidjan', 'OPPORTUNITÉ À SAISIR À BINGERVILLE DERRIÈRE EMPT DANS LA CITÉ OPES 1 LOCATION D UNE VILLA BASSE DE 03 PIÈCES NOUVELLE CONSTRUCTION COMPOSÉE D UNE COUR ARRIÈRE  UNE COUR AVANT UN SALON SPACIEUX CHAMBRES AÉRÉES AVEC PLACARD STAFF UNE BUANDERIE  TOUTES LES CHAMBRES AUTONOMES  03 SALLES DE BAIN  LOYER : 200.000 F', 200000, 2, 3, 'location', 'mensuel', 'cotedivoire', 'abidjan', '0707791308', '0707791308', '225', 'online', 'villa', '2023-08-18', 200, 'location/villa-a-louer-bingerville-abidjan-cotedivoire-2-79', 108, 0, 41, 0, '2024-11-04', 0),
(80, 'dahsylla00@gmail.com', 'Sud foire, Dakar', 'Appartement F4 vide au 4ème étage📍Sud foire / Dakar, derrière la gendarmerie 🛏️ 3 chambres.🛋️ Salon confortable.🍽️ Cuisine équipée. 🌬️ Entièrement climatisé. L appartement est très propre et bien entretenu. 🔒 Une carte d accès est fournie pour assurer la sécurité et la tranquillité des résidents. 🌆Le quartier est calme et paisible, offrant une atmosphère agréable pour vivre. 💰 Loyer mensuel: 360.000 Fcfa Pour plus d’informations, nous contacter au: ☎️(221) 33 825 23 70 📞(221) 76 332 09 09 📞(221) 77 644 04 23 Par mail: 📩immotaissir@gmail.com Ou retrouvez-nous directement dans nos bureaux Point E, Avenue Birago Diop Rue 05 angle H.', 360000, 3, 1, 'location', 'mensuel', 'senegal', 'dakar', '776440423', '776440423', '221', 'online', 'appartement', '2023-08-18', 70, 'location/appartement-a-louer-sud-foire-dakar-senegal-2-80', 1, 0, 1, 0, '2024-11-04', 0),
(81, 'dahsylla00@gmail.com', 'Ouakam cite avion, Dakar', 'URGENT !!! URGENT !!! Il NE RESTE QU UN DERNIER APPARTEMENT NEUF A LOUER DANS LA MAISON POSSIBILITE COLLOCATION POUR ETUDIANT ETRANGER 3 CHAMBRES ; 3 SDB ; GRAND SALON ; 1 CUISINE ; QUARTIER : OUAKAM CITE AVION A 5MN DE LA ROUTE; 25MN du CENTRE VILLE DE DAKAR. LOCATION : 275.000/MOIS. CAUTION : 2 MOIS ; TEL : 77 176 80 93 (Mme MENDY) / 77 618 98 70 (Mme NGOM).', 275000, 3, 3, 'location', 'mensuel', 'senegal', 'dakar', '771768093', '771768093', '221', 'online', 'appartement', '2023-08-18', 80, 'location/appartement-a-louer-ouakam-cite-avion-dakar-senegal-2-81', 2, 0, 1, 0, '2024-11-04', 0),
(82, 'dahsylla00@gmail.com', 'Almadies, Dakar', '+221 78 280 09 45 Studio meublé climatisé standing aux Almadies disponibles à tous les niveaux Nuitée 30 000,  25000 Appartement meublé 2 chambres Nuitée 35000 , 40 000 +221 78 280 09 45', 30000, 2, 1, 'location', 'journalier', 'senegal', 'dakar', '782800945', '782800945', '221', 'online', 'appartement', '2023-08-18', 60, 'location/appartement-a-louer-almadies-dakar-senegal-4-82', 3, 0, 1, 0, '2024-11-04', 0),
(83, 'dahsylla00@gmail.com', 'Mamelles, Dakar', 'Chambre meublée aux Mamelles juste au terminus P7 15.000 la journée ou la nuitée Tel et whatsapp : 76.478.42.43 ☎️', 15000, 1, 1, 'location', 'journalier', 'senegal', 'dakar', '764784243', '764784243', '221', 'online', 'chambre', '2023-08-18', 12, 'location/chambre-a-louer-mamelles-dakar-senegal-3-83', 4, 0, 1, 0, '2024-11-04', 0),
(84, 'dahsylla00@gmail.com', 'Ouakam, Dakar', 'Location chambre meublée à ouakam Prix 8 000 CFA la nuitée. Contact 767402096', 8000, 1, 1, 'location', 'journalier', 'senegal', 'dakar', '767402096', '767402096', '221', 'online', 'chambre', '2023-08-18', 10, 'location/chambre-a-louer-ouakam-dakar-senegal-5-84', 5, 0, 1, 0, '2024-11-04', 0),
(85, 'dahsylla00@gmail.com', 'Almadies, Dakar', 'Superbe villa de 10 pièces réparties sur trois étages à louer dans le quartier prisé d\'Almadies 2. Le loyer s\'élève à 600 000 Fcfa. Cette propriété offre un cadre propice au confort et à l\'élégance.\n\nDotée de 07 chambres spacieuses pour des nuits sereines, la villa comprend également trois salons luxueux pour se détendre et accueillir vos invités. Les 09 toilettes modernes garantissent un confort optimal.\n\nLe garage double assure la sécurité de vos véhicules, tandis que la charmante cour avant invite à profiter de l\'espace extérieur. À l\'arrière, une cour paisible permet de se ressourcer et de se relaxer en toute tranquillité.\n\nPour obtenir de plus amples renseignements, veuillez nous contacter aux coordonnées suivantes :\n☎️(221) 33 825 23 70\n📞(221) 76 332 09 09\nPar courriel : 📩immotaissir@gmail.com\n\nVous pouvez également nous rendre visite directement à nos bureaux situés au Point E, Avenue Birago Diop, Rue 05 angle H. Votre satisfaction est notre priorité.', 600000, 7, 9, 'location', 'mensuel', 'senegal', 'dakar', '763320909', '763320909', '221', 'online', 'villa', '2023-08-18', 200, 'location/villa-a-louer-almadies-dakar-senegal-3-85', 3, 0, 1, 0, '2024-11-04', 0),
(86, 'dahsylla00@gmail.com', 'Ouakam, Dakar', 'Appartement meublé neuf à louer à Dakar, Sénégal.\nL\'appartement dispose de deux chambres, dont une chambre principale avec salle de bain climatisée et une chambre simple avec ventilateur.\nIl y a également un salon, une cuisine équipée, une toilette visiteur, un espace familial et un balcon.\nL\'appartement est situé dans un quartier calme et sécurisé, avec gardiennage 24h/24 et réservoirs d\'eau.\nLe prix de la nuitée est de 25 000 FCFA hors électricité, avec un minimum de 3 nuitées.\nLe prix mensuel est de 450 000 FCFA hors électricité.\nPour plus d\'informations ou pour réserver, veuillez contacter le propriétaire au +221781771390 (WhatsApp).', 25000, 2, 1, 'location', 'journalier', 'senegal', 'dakar', '781771390', '781771390', '221', 'online', 'appartement', '2023-08-18', 10, 'location/appartement-a-louer-ouakam-dakar-senegal-5-86', 5, 0, 1, 0, '2024-11-04', 0),
(87, 'dahsylla00@gmail.com', 'Yoff ocean, Dakar', 'Chambres meublées avec salle de bain disponibles à la location à Yoff Ocean, à quelques pas de la plage et de l\'aéroport.\nLes chambres sont propres et confortables, et elles sont équipées de tout ce dont vous avez besoin pour un séjour agréable, y compris une télévision, un réfrigérateur, et une connexion Wi-Fi.\nLe prix est de 10 000 FCFA par jour ou par nuit.\nPour plus d\'informations ou pour réserver, veuillez contacter le propriétaire au 773853810.', 10000, 2, 1, 'location', 'journalier', 'senegal', 'dakar', '773853810', '773853810', '221', 'online', 'chambre', '2023-08-18', 12, 'location/chambre-a-louer-yoff-ocean-dakar-senegal-2-87', 6, 0, 1, 0, '2024-11-04', 0),
(88, 'dahsylla00@gmail.com', 'Ouakam, Dakar', 'Duplex de 4 chambres avec cuisine américaine entièrement équipée, balcon, cours devant, sous-sol avec salon, terrasse et chambres avec salle de bain, gardiennage H24, suppresseur et réservoir d\'eau disponible à la location à Ouakam pour 1 200 000 FCFA par mois.', 1200000, 2, 1, 'location', 'mensuel', 'senegal', 'dakar', '778734232', '778734232', '221', 'online', 'appartement', '2023-08-18', 60, 'location/appartement-a-louer-ouakam-dakar-senegal-5-88', 5, 0, 1, 0, '2024-11-04', 0),
(89, 'dahsylla00@gmail.com', 'Ouakam, Dakar', 'Appartement de 3 chambres avec dressing, salon, cuisine équipée, balcon, toilette visiteur, gardiennage H24 et suppresseur disponible à la location à Ouakam pour 380 000 FCFA par mois.', 380000, 3, 2, 'location', 'mensuel', 'senegal', 'dakar', '778734232', '778734232', '221', 'online', 'appartement', '2023-08-18', 90, 'location/appartement-a-louer-ouakam-dakar-senegal-5-89', 5, 0, 1, 0, '2024-11-04', 0),
(90, 'dahsylla00@gmail.com', 'Mamelles, Dakar', 'Chambre meublée aux mamelles juste au terminus P7 15.000 la journée ou la nuitée.', 15000, 1, 1, 'location', 'journalier', 'senegal', 'dakar', '764784243', '764784243', '221', 'online', 'chambre', '2023-08-18', 10, 'location/chambre-a-louer-mamelles-dakar-senegal-3-90', 4, 0, 1, 0, '2024-11-04', 0),
(91, 'dahsylla00@gmail.com', 'Ouest Foire, Dakar', 'Venez découvrir nos Chambres meublées à louer la nuitée au niveau de ouest foire juste en face du mûr de l\'aéroport.', 10000, 1, 1, 'location', 'journalier', 'senegal', 'dakar', '772360837', '772360837', '221', 'online', 'chambre', '2023-08-18', 10, 'location/chambre-a-louer-ouest-foire-dakar-senegal-4-91', NULL, 0, 1, 0, '2024-11-04', 0),
(92, 'dahsylla00@gmail.com', 'Ouakam, Dakar', 'Nous présentons des chambres meublées climatisées luxueuses et des studios meublés américains par jour et par nuit à Ouakam, Brioche Dorée. Les prix sont de 17 500 FCFA et 20 000 FCFA respectivement.', 17500, 1, 1, 'location', 'journalier', 'senegal', 'dakar', '782800945', '782800945', '221', 'online', 'chambre', '2023-08-18', 12, 'location/chambre-a-louer-ouakam-dakar-senegal-5-92', 5, 0, 1, 0, '2024-11-04', 0),
(93, 'dahsylla00@gmail.com', 'Ouest foire, Dakar', 'Nous proposons une chambre meublée avec salle de bain à Ouest Foire, côté Keur Baboy après le marché Serigne Fallou. Le loyer est de 13 000 FCFA par mois. La chambre est équipée d\'une télévision, d\'une connexion Wi-Fi, d\'une climatisation et d\'une offre de jus.', 13000, 1, 1, 'location', 'journalier', 'senegal', 'dakar', '781698658', '781698658', '221', 'online', 'chambre', '2023-08-18', 10, 'location/chambre-a-louer-ouest-foire-dakar-senegal-4-93', NULL, 0, 1, 0, '2024-11-04', 0),
(94, 'dahsylla00@gmail.com', 'Ouakam, Dakar', 'Découvrez le confort abordable à Dakar avec notre chambre meublée située à Ouakam. Réservez dès aujourd\'hui pour 8 000 CFA la nuitée.', 8000, 1, 1, 'location', 'journalier', 'senegal', 'dakar', '767402096', '767402096', '221', 'online', 'chambre', '2023-09-05', 10, 'location/chambre-a-louer-ouakam-dakar-senegal-5-94', 5, 0, 1, 0, '2024-11-04', 0),
(95, 'dahsylla00@gmail.com', 'Ouest foire, Dakar', 'Chambres meublées à Ouest Foire, côté Fédération sénégalaise, à partir de 10.000 FCFA. Situées dans un quartier calme et sécurisé, nos chambres sont entièrement équipées et confortables. Contactez-nous pour plus d\'informations.', 10000, 1, 1, 'location', 'journalier', 'senegal', 'dakar', '773823641', '773823641', '221', 'online', 'chambre', '2023-09-16', 10, 'location/chambre-a-louer-ouest-foire-dakar-senegal-4-95', NULL, 0, 1, 0, '2024-11-04', 0),
(96, 'dahsylla00@gmail.com', 'Ouakam, Dakar', 'Chambres meublées de qualité disponibles au terminus DDK 07, comprenant un lit pour 2 à 3 personnes, climatisation ou ventilateur, télévision intelligente, accès à Internet via WiFi, et utilisation de la cuisine. Les tarifs varient en fonction du type de chambre. Pour obtenir de plus amples informations, nous vous prions de bien vouloir nous contacter.', 20000, 1, 1, 'location', 'journalier', 'senegal', 'dakar', '767470588', '767470588', '221', 'online', 'chambre', '2023-10-03', 12, 'location/chambre-a-louer-ouakam-dakar-senegal-5-96', 5, 0, 1, 0, '2024-11-04', 0),
(97, 'dahsylla00@gmail.com', 'Nord Foire, Dakar', 'Studio meublé à Nord Foire Situé en première position devant la route principale, ce studio meublé est entièrement climatisé (salon et chambre) et équipé de toutes les commodités nécessaires à un séjour confortable. Il dispose d\'un salon avec canapé, télévision et coin repas, d\'une chambre avec lit double, d\'une salle de bain avec douche et WC, et d\'une cuisine équipée. Le prix de la location est de 25 000 FCFA par jour, avec un minimum de 48 heures.', 25000, 1, 1, 'location', 'journalier', 'senegal', 'dakar', '783720498', '783720498', '221', 'online', 'studio', '2023-10-16', 100, 'location/studio-a-louer-nord-foire-dakar-senegal-2-97', 7, 0, 1, 0, '2024-11-04', 0),
(98, 'dahsylla00@gmail.com', 'Ngor Almadies, Dakar', 'Appartement meublé de standing à Ngor Almadies, proche du stade, dans un immeuble sécurisé avec ascenseur. Salon, cuisine équipée, Wi-Fi, TV d\'Orange, gardiennage 24/7. Tarif mensuel de 30 000 FCFA par nuitée, électricité en sus. Disponible à partir de 48 heures. Réservez dès maintenant pour un séjour pratique à Dakar.', 30000, 1, 1, 'location', 'journalier', 'senegal', 'dakar', '784326044', '784326044', '221', 'online', 'appartement', '2023-10-18', 90, 'location/appartement-a-louer-ngor-almadies-dakar-senegal-2-98', 3, 0, 1, 0, '2024-11-04', 0),
(99, 'dahsylla00@gmail.com', 'Cité Plage, Nouakchott', 'Studio et appartement meublés disponibles à Cité Plage. Location à 2 500 MRU par nuitée, 24h/24. Tarifs pour longs séjours négociables. Réservez dès maintenant pour une escapade agréable.', 2500, 1, 1, 'location', 'journalier', 'mauritanie', 'nouakchott', '41843331', '41843331', '222', 'online', 'appartement', '2023-10-18', 80, 'location/appartement-a-louer-cite-plage-nouakchott-mauritanie-4-99', 33, 0, 31, 0, '2024-11-04', 0),
(100, 'dahsylla00@gmail.com', 'Cambérène 2, Dakar', 'Villa d\'Angle à Cambeuréne 2 : Villa de 154 m² en R+3 avec papiers en règle, bail en cours, et proximité de la mer. Composée de 3 chambres, salon, 3 toilettes, cuisine spacieuse, espace familial, chambre de palier, appartement double, nouvelle construction, et magasin. Emplacement idéal, villa d\'angle pour plus d\'intimité, appartements spacieux, proximité de la mer. Opportunité unique à ne pas manquer !', 210000000, 3, 3, 'vente', '', 'senegal', 'dakar', '776612093', '776612093', '221', 'online', 'villa', '2023-11-08', 70, 'vente/villa-a-vendre-camberene-2-dakar-senegal-2-100', 9, 0, 1, 0, '2024-11-04', 0),
(101, 'dahsylla00@gmail.com', 'Almadies, dakar', 'À louer : Appartement de trois chambres avec salon, situé dans le quartier des Almadies, derrière Philippe Morris et avant la Zone de Recasement, à la cité Socabeg.\r\n\r\nCette propriété se trouve dans un immeuble doté d\'un ascenseur, d\'une salle d\'attente dans le hall d\'entrée, ainsi que d\'un poste de sécurité et d\'une conciergerie pour garantir un environnement sécurisé.\r\n\r\nChaque chambre bénéficie de sa propre salle de bain, en plus des toilettes visiteurs. De plus, la cuisine est équipée de placards de rangement pour une organisation optimale.\r\n\r\nIdéalement situé à seulement 5 minutes de l\'école Bilingue Américaine, ce bien est disponible à la location pour un loyer mensuel de 850 000 francs CFA.\r\n\r\nPour toute information supplémentaire ou pour planifier une visite, veuillez me contacter', 850000, 3, 4, 'location', 'mensuel', 'senegal', 'dakar', '783001717', '783001717', '221', 'online', 'appartement', '2023-11-09', 45, 'location/appartement-a-louer-almadies-dakar-senegal-4-101', 3, 0, 1, 0, '2024-11-04', 0),
(102, 'dahsylla00@gmail.com', 'Almadies, dakar', 'Bonjour,\r\n\r\nJe mets en location des appartements de type F3 et F4 au Virage, à seulement 5 minutes de la plage, du côté de la Brioche Dorée, dans un immeuble de six étages (R+6) avec ascenseur et groupe électrogène.\r\n\r\nLes caractéristiques des appartements sont les suivantes :\r\n\r\nAppartements de type F3 (deux chambres et un salon) et F4 (trois chambres et un salon).\r\nChaque chambre est équipée d\'un climatiseur et d\'une salle de bain avec chauffe-eau. De plus, il y a des toilettes pour les visiteurs.\r\nLa cuisine est très bien équipée avec un grand réfrigérateur, un micro-ondes, une cuisinière moderne avec four, et un aspirateur mural, ainsi que des accessoires.\r\nIl existe également une buanderie prévue pour l\'installation d\'une machine à laver.\r\n\r\nLe loyer mensuel pour les appartements de type F4 est de 850 000 francs, tandis que celui des appartements de type F3 est de 650 000 francs.\r\n\r\nPour de plus amples informations ou pour organiser une visite, n\'hésitez pas à me contacter.\r\n\r\nCordialement,', 650000, 3, 4, 'location', 'mensuel', 'senegal', 'dakar', '783001717', '783001717', '221', 'online', 'appartement', '2023-11-09', 60, 'location/appartement-a-louer-almadies-dakar-senegal-4-102', 3, 0, 1, 0, '2024-11-04', 0),
(103, 'dahsylla00@gmail.com', 'Almadies, dakar', 'Bonjour,\r\n\r\nNous mettons en location une villa d\'exception offrant une piscine, une vue panoramique sur l\'Océan Atlantique, ainsi qu\'un magnifique jardin. Cette propriété est idéalement située sur la Corniche Mamelles Ouakam.\r\n\r\nLes caractéristiques de cette villa sont les suivantes :\r\n\r\n4 chambres spacieuses avec salon\r\n2 cuisines, dont une de style américain et une autre de style africain\r\nUn studio indépendant prévu pour le personnel\r\nCette villa est disponible à la location au tarif de 2 000 000 francs par mois.\r\n\r\nPour toute information complémentaire ou pour organiser une visite, veuillez contacter la référence ThiaL Agence 🏩🏩🏩.\r\n\r\nProfitez de cette occasion unique de vivre dans un cadre exceptionnel avec une vue imprenable sur la mer.\r\n\r\nCordialement,', 2000000, 4, 2, 'location', 'mensuel', 'senegal', 'dakar', '783001717', '783001717', '221', 'online', 'villa', '2023-11-09', 200, 'location/villa-a-louer-almadies-dakar-senegal-3-103', 3, 0, 1, 0, '2024-11-04', 0),
(104, 'dahsylla00@gmail.com', 'Boudiouck, saint louis', 'Deux chambres simples, situées dans un tout nouvel appartement à Saint-Louis Boudiouck, à proximité de l\'Université Gaston Berger (UGB), sont actuellement disponibles à la location. Voici les détails des chambres :\r\n\r\n1. Chambre Simple avec Balcon :\r\n   - Loyer mensuel : 40 000 francs CFA\r\n   - Possibilité d\'installation d\'un climatiseur neuf, qui sera proposé en location séparée à 30 000 francs par mois (électricité non incluse).\r\n   \r\n2. Salon Transformé en Chambre Simple :\r\n   - Loyer mensuel : 50 000 francs CFA\r\n   - Le plafond de cette chambre émet des couleurs époustouflantes, et elle dispose de 3 fenêtres d\'aération.\r\n   - Possibilité d\'installation d\'un climatiseur neuf, offert en location séparée à 30 000 francs par mois (électricité non incluse).\r\n   \r\nPour les deux chambres, il est également possible de les équiper avec un lit, un climatiseur, une télévision, et une armoire. Dans ce cas, le loyer de la chambre transformée en salon est de 90 000 francs par mois, et la chambre avec balcon est de 80 000 francs par mois.\r\n\r\nLes visites sont disponibles uniquement les samedis à partir de 18h et les dimanches. Des photos sont disponibles pour une meilleure visualisation.\r\n\r\nConditions : Un dépôt de garantie équivalent à deux mois de loyer est requis, quelle que soit l\'option que vous choisissez.\r\n\r\nPour plus d\'informations ou pour planifier une visite, veuillez nous contacter. Nous serions ravis de vous montrer ces chambres.\"\r\n\r\nCordialement', 40000, 1, 1, 'location', 'mensuel', 'senegal', 'saint louis', '772188130', '772188130', '221', 'online', 'chambre', '2023-11-09', 15, 'location/chambre-a-louer-boudiouck-saint-louis-senegal-2-104', 10, 0, NULL, 0, '2024-11-04', 0);
INSERT INTO `listings` (`id`, `email`, `adresse`, `description`, `prix`, `chambre`, `sallebain`, `typeplan`, `typesejour`, `pays`, `ville`, `whatsapp`, `telephone`, `indicatif_whatsapp`, `statut`, `typeBien`, `date`, `superficie`, `url`, `location_id`, `is_premium`, `ville_id`, `accepts_email`, `listing_date`, `meuble`) VALUES
(105, 'dahsylla00@gmail.com', 'nouakchott, nouakchott', 'À louer : Une spacieuse villa de style canadien, neuve et élégante, avec 5 chambres, 4 salles de bains, 2 cuisines entièrement équipées, 2 salons (dont un salon-séjour ouvert), un walk-in closet dans la chambre principale, et une terrasse aménagée. Le loyer mensuel est de 85 000 MRU. Cette propriété offre un espace de vie luxueux et fonctionnel, avec une vue depuis le grand balcon de la chambre principale. Pour plus d\'informations et pour planifier une visite, veuillez nous contacter. Cette villa de prestige est une opportunité rare sur le marché de la location.\r\n', 85000, 5, 4, 'location', 'mensuel', 'mauritanie', 'nouakchott', '43455924', '43455924', '222', 'online', 'villa', '2023-11-09', 100, 'location/villa-a-louer--nouakchott-mauritanie-2-105', 38, 0, 31, 0, '2024-11-04', 0),
(106, 'dahsylla00@gmail.com', 'Tevragh Zeina, nouakchott', 'Auberge Café Tunisie à Tavregh Zeina, Nouakchott...\r\n\r\nChambre Individuelle à partir de 800 MRU (avec petit-déjeuner gratuit et climatisation)\r\nService de transfert de l\'aéroport jusqu\'à l\'auberge pour 1000 MRU, offert gratuitement pour un séjour de plus de 7 jours.\r\n\r\nBienvenue dans notre charmante auberge. Profitez d\'un séjour agréable dans nos chambres individuelles, toutes équipées de la climatisation, avec un petit-déjeuner gratuit inclus.Nous sommes impatients de vous accueillir.\r\n\r\n', 800, 1, 1, 'location', 'journalier', 'mauritanie', 'nouakchott', '32142205', '32142205', '222', 'online', 'chambre', '2023-11-09', 12, 'location/chambre-a-louer-tevragh-zeina-nouakchott-mauritanie-2-106', 38, 0, 31, 0, '2024-11-04', 0),
(107, 'dahsylla00@gmail.com', 'Almadies, dakar', 'Ce magnifique studio de 25 m² meublé est situé au Almadies, à proximité de toutes les commodités. Il se trouve dans un immeuble calme et sécurisé, avec un gardiennage 24h/24.\r\n\r\nLe studio est composé d\'un salon, d\'une cuisine équipée, d\'une connexion Wi-Fi et d`\'une télévision Orange.\r\n\r\nIl est disponible à la location au mois, au prix de 30 000 FCFA/nuitée, hors électricité.', 30000, 1, 1, 'location', 'journalier', 'senegal', 'dakar', '771928870', '771928870', '221', 'online', 'studio', '2023-11-13', 20, 'location/studio-a-louer-almadies-dakar-senegal-2-107', 3, 0, 1, 0, '2024-11-04', 0),
(108, 'dahsylla00@gmail.com', 'Sacré Coeur, dakar', 'Ce bel appartement meublé est situé au Sacré-Cœur, un quartier central et animé de Dakar. Il est à proximité de toutes les commodités, notamment des restaurants, des bars, des magasins et des transports en commun.', 25000, 1, 1, 'location', 'journalier', 'senegal', 'dakar', '776440033', '776440033', '221', 'online', 'appartement', '2023-11-13', 40, 'location/appartement-a-louer-sacre-coeur-dakar-senegal-2-108', 11, 0, 1, 0, '2024-11-04', 0),
(109, 'dahsylla00@gmail.com', 'Scat Urbam, dakar', 'Ce bel appartement meublé de 3 chambres est situé au Scat Urbam, un quartier résidentiel et calme de Dakar. Il est à proximité de toutes les commodités, notamment des écoles, des hôpitaux, des restaurants et des transports en commun.\r\n\r\nL\'appartement est composé de 3 chambres, d\'un salon, d\'une cuisine équipée et de 2 salles de bain. Il est entièrement meublé et équipé, avec tout le nécessaire pour un séjour confortable.\r\n\r\nL\'appartement est disponible à la location à partir de 4 jours, au prix de 30 000 FCFA/jour, hors électricité.\r\n\r\n', 30000, 3, 2, 'location', 'journalier', 'senegal', 'dakar', '772148486', '772148486', '221', 'online', 'appartement', '2023-11-13', 60, 'location/appartement-a-louer-scat-urbam-dakar-senegal-2-109', 12, 0, 1, 0, '2024-11-04', 0),
(110, 'dahsylla00@gmail.com', 'Lemba Salongo, Kinshasa', 'Ce magnifique appartement de deux chambres, un salon, une cuisine et deux salles de bain est situé au premier niveau d\'un immeuble neuf et luxueux situé sur l\'avenue Paroisse à Lemba Salongo, à proximité de l\'arrêt Paroisse.\r\n\r\nL\'appartement est entièrement meublé et équipé, et dispose de toutes les commodités nécessaires pour un confort optimal. Il est climatisé, dispose d\'une connexion Wi-Fi gratuite, d\'une télévision par satellite, d\'un lave-linge et d\'un sèche-linge.\r\n\r\nLoyer\r\n\r\nLe loyer mensuel est de 350 dollars américains 700 000 FC, et le dépôt de garantie est de 5 mois de loyer, plus un mois de loyer payable à l\'avance.\r\n\r\nDisponibilité\r\n\r\nL\'appartement est immédiatement disponible.', 700000, 2, 2, 'location', 'mensuel', 'congo', 'kinshasa', '813789294', '813789294', '243', 'online', 'appartement', '2023-11-13', 40, 'location/appartement-a-louer-lemba-salongo-kinshasa-congo-3-110', 52, 0, 11, 0, '2024-11-04', 0),
(111, 'dahsylla00@gmail.com', 'Lemba Salongo, Kinshasa', 'Ce magnifique appartement de 3 chambres, un salon avec salle à manger, une cuisine équipée, 2 salles de bain et une toilette visiteurs est situé dans un immeuble de standing à Gombe, à proximité du Pullman Hôtel.\r\n\r\nL\'appartement est entièrement meublé et équipé, et dispose de toutes les commodités nécessaires pour un confort optimal. Il est climatisé, dispose d\'une connexion Wi-Fi gratuite, d\'une télévision par satellite, d\'un lave-linge et d\'un sèche-linge.\r\n\r\nL\'appartement dispose également d\'un jardin privé avec une piscine, d\'un groupe électrogène pour assurer l\'électricité en cas de coupure, et d\'un parking sécurisé.\r\n\r\nLe loyer mensuel est de 3 000 dollars américains, et le dépôt de garantie est de 3 mois de loyer, plus un mois de loyer payable à l\'avance.', 6000000, 3, 2, 'location', 'mensuel', 'congo', 'kinshasa', '813789294', '813789294', '243', 'online', 'appartement', '2023-11-13', 60, 'location/appartement-a-louer-lemba-salongo-kinshasa-congo-3-111', 52, 0, 11, 0, '2024-11-04', 0),
(112, 'dahsylla00@gmail.com', 'Arafat, Nouakchott', 'Cette maison neuve est située à Arafat, à proximité des commodités et des transports publics. Elle est idéale pour une famille ou un groupe d\'amis.\r\nLa maison a une superficie de 180 m² et comprend : Un hall d\'entrée, Trois chambres à coucher, Un garage, Un salon, Deux cuisines, Deux salles de bain,\r\nLa maison est entièrement meublée et équipée, et dispose de toutes les commodités nécessaires pour un confort optimal.\r\nLe prix de vente est de 18 millions de FCFA.', 1400000, 3, 2, 'vente', '', 'mauritanie', 'nouakchott', '30434834', '30434834', '222', 'online', 'maison', '2023-11-15', 120, 'vente/maison-a-vendre-arafat-nouakchott-mauritanie-2-112', 38, 0, 31, 0, '2024-11-04', 0),
(124, 'dahsylla00@gmail.com', 'Ouest Foire, dakar', 'Ce studio meublé est situé à Ouest Foire, un quartier dynamique et bien desservi de Dakar. Il se trouve à proximité de toutes les commodités, notamment des commerces, des restaurants, des transports en commun et des établissements scolaires et universitaires.\r\n\r\nL\'immeuble:\r\n\r\nLe studio est situé dans un immeuble calme et sécurisé, avec gardiennage 24h/24. L\'immeuble dispose également d\'un ascenseur.\r\n\r\nLe studio:\r\n\r\nLe studio est entièrement meublé et équipé. Il comprend :\r\n\r\nUn salon confortable avec un canapé, une télévision et une table basse\r\nUne cuisine équipée avec un réfrigérateur, une plaque de cuisson, un four, une hotte, une machine à laver et un micro-ondes\r\nUne salle de bain.\r\n\r\nTarifs:\r\n\r\nLe studio est disponible à la location mensuelle ou à la nuitée.\r\n\r\nTarif nuitée : 25 000 FCFA (hors électricité)', 25000, 1, 1, 'location', 'journalier', 'senegal', 'dakar', '771928870', '771928870', '221', 'online', 'studio', '2023-11-20', 60, 'location/studio-a-louer-ouest-foire-dakar-senegal-2-124', NULL, 0, 1, 0, '2024-11-04', 0),
(129, 'dahsylla00@gmail.com', 'Ouest Foire,Dakar', 'Situé à OUEST FOIRE, ce spacieux appartement de type F3 est disponible à la location au rez-de-chaussée.\r\n\r\nComposition :\r\n\r\n2 Chambres\r\n1 Salle de bain\r\n1 Salon\r\n1 Cuisine\r\n1 Toilette\r\n1 Patio\r\nService de gardiennage', 250000, 2, 1, 'location', 'mensuel', 'senegal', 'dakar', '704954979', '704954979', '221', 'online', 'appartement', '2023-12-30', 40, 'location/appartement-a-louer-ouest-foire-dakar-senegal-2-129', NULL, 0, 1, 0, '2024-11-04', 0),
(145, 'dahsylla00@gmail.com', 'Médina, Dakar', 'CHAMBRE MEUBLÉE  À DAKAR\r\n\r\nNous mettons en location de très belles chambres meublé toutes équipée. \r\n\r\nSituée à la Médina vers venisia non loin du rond point Sahm dans un environnement calme et sécurisé. \r\n\r\nPas loin des universités et du centre ville. \r\n\r\nPrix: 15.000/jour \r\nLocation mensuelle : 360.000/mois\r\n\r\nNB: Location à partir de 3 jours', 15000, 1, 1, 'location', 'journalier', 'senegal', 'dakar', '765254823', '765254823', '221', 'online', 'chambre', '2024-01-11', 12, 'location/chambre-a-louer-medina-dakar-senegal-2-145', 13, 0, 1, 0, '2024-11-04', 0),
(146, 'dahsylla00@gmail.com', 'Liberté 6 Extension, Dakar', 'Chambre meublée bien équipée à louer par mois disponible \r\nLiberté 6extension au deuxième étage \r\nAvec toutes les commodités à 120 000 par mois \r\nContact : +221 78 280 09 45', 120000, 1, 1, 'location', 'mensuel', 'senegal', 'dakar', '782800945', '782800945', '221', 'online', 'chambre', '2024-01-11', 10, 'location/chambre-a-louer-liberte-6-extension-dakar-senegal-2-146', 14, 0, 1, 0, '2024-11-04', 0),
(147, 'dahsylla00@gmail.com', 'Ngor, Dakar', 'APPARTEMENT MEUBLÉ A LOUER AU VIRAGE \r\n\r\nAppartement meublé lumineux de 3 chambres salon disponible à N’gor virage pour vos séjours sur Dakar. Il se trouve dans un immeuble au 4e Etage sans ascenseur et est situé à 200 m de l’océan( plage du virage) et 150 m de la route principale Ngor virage - Almadies.\r\n\r\nLe prix est de 45.000f / jour\r\n\r\nPrix pour long séjour :\r\n750.000f/ mois  \r\n2 mois de caution', 45000, 3, 1, 'location', 'journalier', 'senegal', 'dakar', '775555570', '775555570', '221', 'online', 'appartement ', '2024-01-11', 70, 'location/appartement -a-louer-ngor-dakar-senegal-2-147', 15, 0, 1, 0, '2024-11-04', 0),
(148, 'dahsylla00@gmail.com', 'Ngor Almadies, Dakar', 'APPARTEMENT MEUBLÉ À DAKAR\r\n\r\nPour vos séjour à Dakar \r\nNous mettons en location un appartement meublé de 2 chambres salon tout équipé à Ngor-Almadies dans un environnement calme et sécurisé. \r\n\r\nPrix :30.000/jour \r\n\r\nPossibilité de louer par mois ', 30000, 2, 1, 'location', 'journalier', 'senegal', 'dakar', '765254823', '765254823', '221', 'online', 'appartement ', '2024-01-11', 60, 'location/appartement -a-louer-ngor-almadies-dakar-senegal-2-148', 3, 0, 1, 0, '2024-11-04', 0),
(149, 'dahsylla00@gmail.com', 'Almadies, Dakar', 'APPARTEMENT F4 A LOUER\r\nSITUÉ : 📍 AUX ALMADIES 🇸🇳 DAKAR\r\nCÔTÉ SUPÉR MARCHÉ CASINO\r\n\r\ncomposé 3 chambres salon cuisine 2 toilette, \r\n2 balcon, niveau 3e étage ,sans ascenseur, suppresseur \r\nréservoir d\'eau, gardiennage 24 24,\r\nlieu très calme sécuriser, accessible\r\n\r\nPrix location : 450.000 frs\r\n\r\nContactez nous au : +221 78 382 32 20⁩ \r\nmail : tdsb2020@gmail.com\r\n\r\n', 450000, 3, 2, 'location', 'mensuel', 'senegal', 'dakar', '783823220', '783823220', '221', 'online', 'appartement ', '2024-01-11', 35, 'location/appartement -a-louer-almadies-dakar-senegal-2-149', 3, 0, 1, 0, '2024-11-04', 0),
(150, 'dahsylla00@gmail.com', 'Tevragh zeina', 'Appartement meublé à louer dans le quartier de tavragh zeina soucouc\r\nIl se compose :\r\n\r\nd’une chambre à coucher (climatisé e) avec une salle de bain \r\nUn salon climatisé) et un hall\r\nUne salle de bain publique \r\nCuisine \r\nUn garage Mautorisé commande à distance \r\n\r\nLe prix \r\n20.000 par jour\r\n360.000 par mois', 2000, 1, 1, 'location', 'mensuel', 'mauritanie', 'nouakchott', '36142223', '36142223', '222', 'online', 'appartement ', '2024-01-11', 50, 'location/appartement -a-louer-tevragh-zeina-nouakchott-mauritanie-2-150', 39, 0, 31, 0, '2024-11-04', 0),
(151, 'dahsylla00@gmail.com', 'Sahraoui, Nouakchott ', 'Appartements\r\n •Classification : Appartements de première classe\r\n •⏏️Type : Appartements familiaux S2 pour le repos uniquement\r\n •🛋️État du meuble : neuf\r\n •📍Lieu : Nouakchott, Sahraoui\r\n\r\n 🏠 :\r\n Chambre avec salle de bain en suite + chambre pour une personne + salon européen + salon + cuisine entièrement équipée + salle de bain publique pour invités\r\n\r\n Prestations de service:\r\n Ouvrier de nettoyage✅\r\n Climatisation✅\r\n Parking ✅\r\n Internet ✅\r\n\r\n -24h : 25 000 MRO\r\n\r\n -Mois : 500 000 de MRO\r\n\r\n ', 25000, 1, 1, 'location', 'journalier', 'mauritanie ', 'nouakchott ', '36142223', '36142223', '222', 'online', 'appartement ', '2024-01-11', 40, 'location/appartement -a-louer-sahraoui-nouakchott--mauritanie--2-151', 38, 0, 31, 0, '2024-11-04', 0),
(152, 'dahsylla00@gmail.com', 'Yopougon maroc tiken jah, Abdijan', 'Résidence meublée\r\nStudio \r\nSituée à Yopougon Maroc Tiken Jah\r\nImmeuble calme et très sécurisé \r\nTrès beau cadre avec tous les équipements tels:\r\n- Réfrigérateur \r\n- Cuisinière \r\n- Micro Onde \r\n- Mixeur \r\n- Ustensiles de cuisine \r\n- Climatiseur \r\n- Canal+\r\nPrix : 15.000 francs \r\nN’hésitez pas à me contacter', 15000, 1, 1, 'location', 'journalier', 'cotedivoire', 'abdijan', '0747022761', '0747022761', '225', 'online', 'appartement ', '2024-01-11', 60, 'location/appartement -a-louer-yopougon-maroc-tiken-jah-abdijan-cotedivoire-2-152', NULL, 0, NULL, 0, '2024-11-04', 0),
(153, 'dahsylla00@gmail.com', 'Yopougon maroc pretoci, Abdijan', 'DISPONIBLE DÈS MAINTENANT STUDIO MEUBLÉE , sis a Yopougon Maroc Petroci , dans un immeuble .\r\n\r\nSécurisé\r\nClimatisation\r\nTv,canal+ \r\n\r\nCuisine super équipée\r\nGRAND  balcon aménagé \r\n\r\nPrix: 20.000 Fcfa/ jour \r\npossibilité de remise pour les longs séjours avec des cadeaux inclus … \r\n\r\n‪+2250749483345 Whatsapp \r\n0759639761 appel\r\n#maison\r\n#residence\r\n#meuble', 20000, 1, 1, 'location', 'journalier', 'cotedivoire', 'abdijan', '0749483345', '0749483345', '225', 'online', 'studio', '2024-01-11', 20, 'location/studio-a-louer-yopougon-maroc-pretoci-abdijan-cotedivoire-2-153', NULL, 0, NULL, 0, '2024-11-04', 0),
(154, 'dahsylla00@gmail.com', 'Lemba Camp Riche, Kinshasa', 'VOUS QUI AIMERIEZ VIVRE  À LEMBA CAMP-RICHE\r\n\r\nCONTACTER L\'AGENCE TIC TAC IMMO\r\nPOUR PLUS D\'INFO (+243 898281181)\r\n\r\nL\'AGENCE TIC TAC IMMO MET A VOTRE DISPOSITION UN MAGNIFIQUE APPARTEMENT  CLIMATISÉ À LEMBA CAMP-RICHE À 2 MIN À PIEDS DE LA ROUTE BY PASS  MISE EN LOCATION \r\n\r\nREF: ALLIANCE FRANCO\r\n\r\nCOMPOSITION :\r\n\r\n- 3 CHAMBRES\r\n- SALON \r\n- CUISINE ÉQUIPÉ\r\n- SALLE DE BAIN + TOILETTE VISITEUR\r\n\r\nLOYER : 650$ \r\n\r\nGARANTIE : 5+1 c.a.d 3mois de garantie + 2mois de loyer anticipative \r\n\r\nNB: LA MAISON EST VIDE.', 1750000, 3, 1, 'location', 'mensuel', 'congo', 'kinshasa', '898281181', '898281181', '243', 'online', 'appartement', '2024-01-11', 80, 'location/appartement-a-louer-lemba-camp-riche-kinshasa-congo-3-154', 52, 0, 11, 0, '2024-11-04', 0),
(155, 'dahsylla00@gmail.com', 'Lemba Camp Riche, Kinshasa', 'VOUS QUI SOUHAITEZ VIVRE DANS LE LUXE\r\n\r\nCONTACTER L\'AGENCE TIC TAC IMMO\r\nPOUR PLUS D\'INFO(+243 898281181)\r\n\r\nL\'AGENCE TIC TAC MET À VOTRE DISPOSITION UN MAGNIFIQUE APPARTEMENT MEUBLÉ  ENTIÈREMENT CLIMATISÉ  MISE EN LOCATION À LEMBA CAMP-RICHE À 3MIN DE LA ROUTE BY PASS \r\n\r\nCOMPOSITION :\r\n\r\n- UNE CHAMBRE\r\n- SALON\r\n- SALLE À MANGER\r\n- CUISINE ÉQUIPÉE \r\n- SALLE DE BAIN\r\n\r\nPARKING : DISPONIBLE\r\n\r\nLOYER : 50$ PAR JOUR\r\n\r\nNB: FRAIS D\'AGENCE 25% DU MONTANT PRÉVUS  PAR LE CLIENT', 135000, 1, 1, 'location', 'journalier', 'congo', 'kinshasa', '898281181', '898281181', '243', 'online', 'appartement', '2024-01-11', 40, 'location/appartement-a-louer-lemba-camp-riche-kinshasa-congo-3-155', 52, 0, 11, 0, '2024-11-04', 0),
(157, 'dahsylla00@gmail.com', 'Cité Batrain, Dakar', 'Appartement meublé F3 (2chambre salon 2 douches cuisine)\r\nDAKAR CITÉ BATRAIN vers Auchan mermoz \r\nWifi,\r\nIPTV, \r\nChauf eau électrique \r\ntoutes les pièces sont \r\nclimatisées \r\nUne ménagère qui passe 3 fois par semaine \r\n\r\nnuitée : 35.000fr \r\nÀ partir de 7 nuitée 30.000 \r\nLe mois 750.000 \r\nÀ partir de 2 mois 600.000\r\n\r\nPs: hors électricité\r\nMin 3 nuitée \r\nTel 00221772905579 (appel et whatsap)', 35000, 2, 2, 'location', 'journalier', 'senegal', 'dakar', '772905579', '772905579', '221', 'online', 'appartement ', '2024-01-12', 80, 'location/appartement -a-louer-cite-batrain-dakar-senegal-2-157', 16, 0, 1, 0, '2024-11-04', 0),
(158, 'dahsylla00@gmail.com', 'Cité Batrain, Dakar', '🔴Appartement meublé DAKAR ( SÉNÉGAL 🇸🇳)\r\n\r\n📍 appartement Neuf \r\n\r\n👉 Deux chambres \r\n    🛏️une chambre salle de bain et chauffe-eau climatisée \r\n    🛏️ Une chambre simple ventilateur \r\n👉 salon climatisée \r\n👉cuisine équipée\r\n👉 toilette visiteur \r\n👉Espace familiale\r\n👉 balcon\r\n\r\n✅COMMODITÉS:RÉSERVOIRS ET GARDIENNAGE 24H24. \r\n\r\n✅nuitée : 25.000fr hors électricité\r\n                  \r\n\r\n⛔minimum : 3 nuitées réduction à partir d’une semaine \r\n\r\n👉 mensuel : 500.000fr hors électricité\r\n\r\n☎️Contact : +221781771390( Whatsapp)\r\n\r\nNB :Disponible à partir du 7 janvier seulement sur réservation', 25000, 2, 2, 'location', 'journalier', 'senegal', 'dakar', '781771390', '781771390', '221', 'online', 'appartement', '2024-01-12', 60, 'location/appartement-a-louer-cite-batrain-dakar-senegal-2-158', 16, 0, 1, 0, '2024-11-04', 0),
(159, 'dahsylla00@gmail.com', 'Yopougon Maroc, Abidjan', 'Nouvelle residence meublé disponible à \r\n\r\nYOPOUGON MAROC Mosque  à proximité du \r\n\r\nsuper marché Éléphant blanc . \r\n\r\nStudio 15.000f / Jour \r\n\r\nChambre salon /20.000\r\n\r\nTel & What : 07 47 46 71 13', 15000, 1, 1, 'location', 'journalier', 'cotedivoire', 'abidjan', '0747467113', '0747467113', '225', 'online', 'studio', '2024-01-12', 20, 'location/studio-a-louer-yopougon-maroc-abidjan-cotedivoire-2-159', 109, 0, 41, 0, '2024-11-04', 0),
(187, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Villa à vendre à Saly\r\nSise à Saly Diambars\r\nElle est hors résidence\r\nSuperficie 600 mètres carrés\r\nPapier titre foncier\r\nElle est composée de deux logements : \r\n	1 logement: \r\n	Terrasse donnant sur piscine \r\n	2 chambres plus salle de bain \r\n	1 salon et une cuisine \r\n	2éme logement: \r\n	2 chambres\r\n	1 toilette\r\n	salon \r\n	1 entrée\r\n	1 cuisine \r\n	piscine, parking, arbres et autres \r\nBon pour projets immobiliers et à usage d\'habitations\r\n', 155000000, 4, 4, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'online', 'villa', '2024-02-05', 200, 'vente/villa-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-187', NULL, 0, 2, 0, '2024-11-04', 0),
(194, 'dahsylla00@gmail.com', 'Nord Foire, Dakar', ' F4 luxueusement Meublé\r\n\r\n\r\nAppartement de standing(idéal pour famille)avec toutes les commodités et entièrement équipé.\r\nMénage ,salle de sport ect...\r\nClimatisé,wifi,eau chaude, pressing ds l\'immeuble, petit commerce dans la cité.\r\nSécurisé.\r\n\r\nDétails\r\n3 Chambres Salle de Bain \r\nCuisine équipée \r\n\r\nLocation journée: 60000frs \r\n\r\n📱 Téléphone: +221 77 503-47-45 / +221 77 635-00-61', 60000, 3, 1, 'location', 'journalier', 'senegal', 'dakar', '775034745', '775034745', '221', 'online', 'appartement', '2024-02-07', 80, 'location/appartement-a-louer-nord-foire-dakar-senegal-2-194', 7, 0, 1, 0, '2024-11-04', 0),
(195, 'dahsylla00@gmail.com', 'Centre ville, Dakar', 'APPARTEMENT MEUBLÉ EN VILLE (DAKAR) \r\n\r\nNous mettons en location un appartement de 2 chambres salon situé proche de la ville à l\'avenue Malick Sy. Très propre et tout équipé. \r\n\r\nPrix: 35.000/jour\r\n\r\nMensuel :500.000/mois\r\n\r\nNB: À PARTIR DE 3 JOURS \r\n\r\nContact :+221765254823', 35000, 2, 1, 'location', 'journalier', 'senegal', 'dakar', '765254823', '765254823', '221', 'online', 'appartement ', '2024-02-07', 40, 'location/appartement -a-louer-centre-ville-dakar-senegal-2-195', 18, 0, 1, 0, '2024-11-04', 0),
(196, 'dahsylla00@gmail.com', 'ebenezer, Yamoussoukro', 'résidence meublé 2 pièce / Chambre et Salon sécurisé, spacieux, paisible\r\n\r\nTarifs : 25.000f / weekend 30.000f\r\nRéduction possible sur des Long séjours\r\n\r\n✅ commodités 👇🏽\r\n✅ Deux climatiseurs \r\n✅ Télé dans chambres / et au salon \r\n✅ Canal 300 chaîne\r\n✅ Réfrigérateur \r\n✅ Micro onde \r\n✅ Cuisinière \r\n✅ Mixeur bouilloire électrique\r\n\r\n📍 Yamoussoukro ebenezer vers hôtel des princes au carrefour bagoro 📍\r\n\r\nRéservation 👇🏽✅\r\nWhatsApp : +225 0141011631', 25000, 1, 1, 'location', 'journalier', 'cotedivoire', 'yamoussoukro', '0141011631', '0141011631', '225', 'online', 'appartement', '2024-02-07', 80, 'location/appartement-a-louer-ebenezer-yamoussoukro-cotedivoire-2-196', NULL, 0, 44, 0, '2024-11-04', 0),
(197, 'dahsylla00@gmail.com', 'Kokrenou, Yamoussoukro', 'Résidence meublé 2 pièce 1er étage\r\n\r\nYamoussoukro Dernière la Fondation a Kokrenou En face du collège moderne 2 / en bordure accès facile.\r\n\r\nTarifs : 25.000f / weekend 30.000f réduction possible à partir de 3 jours. \r\n\r\ncommodités 👇🏽✅\r\nClimatiseurs dans le salon et la chambre.\r\nCanal + et wifi haut débit.\r\nChauffe-eaux / PS3 \r\n\r\npour la réservation faite un capture\r\nvenez sur WhatsApp 👇🏽\r\n✅.. +225 0141011631 ..... ✅', 25000, 1, 1, 'location', 'journalier', 'cotedivoire', 'yamoussoukro', '0141011631', '0141011631', '225', 'online', 'appartement ', '2024-02-07', 50, 'location/appartement -a-louer-kokrenou-yamoussoukro-cotedivoire-2-197', NULL, 0, 44, 0, '2024-11-04', 0),
(198, 'dahsylla00@gmail.com', 'Makepe, Douala', 'catégorie location : Appartement haut standing à louer \r\n\r\nLocalisation : Douala // Makepe \r\n\r\nMagnifique et jolie appartement moderne bon standing non loin du goudron zone résidentielle \r\n\r\nDescription :\r\n\r\nSéjour lumineux \r\n02 chambres avec placard \r\n02 douches moderne \r\nCuisine avec coffre de rangement \r\nBuanderie \r\n\r\nParking sécurisé \r\nClimatisation \r\nForage \r\nCompteur énéo prépayé \r\nGardien 24h\r\n\r\nPrix mensuel : 180.000fcfa/ 06+02 caution minimum \r\n\r\nEau : 5000fcfa / mois\r\n\r\nService immobilier \r\n\r\nContact: 693 14 21 51 (appel et whatsapp)', 180000, 2, 2, 'location', 'mensuel', 'cameroun', 'douala', '693142151', '693142151', '237', 'online', 'appartement ', '2024-02-07', 60, 'location/appartement -a-louer-makepe-douala-cameroun-2-198', NULL, 0, 22, 0, '2024-11-04', 0),
(199, 'dahsylla00@gmail.com', 'Biyem-Assi, Yaoundé ', 'Appartement meublé Yaoundé Biyemassi carrefour acacia \r\nEn borndure de route bitumée. \r\n𝘀𝗲𝗰𝘂𝗿𝗶𝘁𝗲́\r\n𝗪𝗶𝗳𝗶 𝗴𝗿𝗮𝘁𝘂𝗶𝘁\r\n𝗲𝗮𝘂 𝗰𝗵𝗮𝘂𝗱𝗲\r\n𝗰𝘂𝗶𝘀𝗶𝗻𝗲 𝗲𝗾𝘂𝗶𝗽𝗲𝗲\r\n𝗧𝘃: 𝗰𝗮𝗻𝗮𝗹 𝘀𝗮𝘁\r\n𝗽𝗮𝗿𝗸𝗶𝗻𝗴 𝘀𝗲𝗰𝘂𝗿𝗶𝘀𝗲\r\n35000 𝐅𝐂𝐅𝐀/ 𝐣𝐨𝐮𝐫 \r\ninfoline: 📞 695364416\r\n\r\n#appartementmeublé', 35000, 2, 1, 'location', 'mensuel', 'cameroun', 'yaounde', '695364416', '695364416', '237', 'online', 'appartement ', '2024-02-07', 100, 'location/appartement -a-louer-biyem-assi-yaounde-cameroun-2-199', 70, 0, 21, 0, '2024-11-04', 0),
(201, 'dahsylla00@gmail.com', 'Elton, Saly', '𝗦𝘁𝘂𝗱𝗶𝗼 𝗮 𝗹𝗼𝘂𝗲𝗿 𝗮 𝗦𝗮𝗹𝘆 𝗻𝗼𝗻 𝗹𝗼𝗶𝗻 𝗱𝗲 𝗘𝗹𝘁𝗼𝗻 \r\n\r\nNous mettons en location un studio non meublé en cours de finition à Saly non loin de Elton.\r\n\r\nBon standing et très accessible.\r\n\r\nDisponibilité: Début Mars.\r\n\r\n𝗣𝗿𝗶𝘅: 𝟭𝟳𝟱 𝟬𝟬𝟬 𝗙𝗰𝗳𝗮 𝗽𝗮𝗿 𝗺𝗼𝗶𝘀', 175000, 1, 1, 'location', 'mensuel', 'senegal', 'saly', '781334747', '781334747', '221', 'online', 'studio', '2024-02-08', 20, 'location/studio-a-louer-elton-saly-senegal-2-201', 19, 0, NULL, 0, '2024-11-04', 0),
(202, 'dahsylla00@gmail.com', 'Cité Mbackiyou Faye Mamelles, dakar', 'A Louer Cité Mbackiyou Faye Mamelles : un appartement de grand standing avec 3 chambres avec 3 toilettes, salon, cuisine, espace familiale, balcon à 500000f', 500000, 3, 3, 'location', 'mensuel', 'senegal', 'dakar', '774690712', '774690712', '221', 'online', 'appartement', '2024-02-08', 80, 'location/appartement-a-louer-cite-mbackiyou-faye-mamelles-dakar-senegal-2-202', 4, 0, 1, 0, '2024-11-04', 0),
(208, 'dahsylla00@gmail.com', 'Riviéra Palmeraie, Abidjan ', '#Résidence_meublée 🏠\r\n\r\n#Sis: Riviera palmeraie zone de la Shish star 14\r\nNon du supermarché marché belle côte 📍\r\n\r\n🆘 🆘 tarif promotionnel Long_séjour : 18 milles \r\n\r\nUn grand #studio_meublé bon standing au Rez de chaussée accessible et sécurisé avec toutes les commodités \r\n\r\nWiffi 🛜\r\nChaud eaux \r\nCanal+\r\nAccès facile \r\n\r\n#Tarif_journalier : 25 milles\r\n\r\nWhatsapp / tel : 0101658790\r\n\r\nTel: 0768604007', 25000, 1, 1, 'location', 'journalier', 'cotedivoire', 'abidjan', '0101658790', '0101658790', '225', 'online', 'appartement', '2024-02-13', 40, 'location/appartement-a-louer-riviera-palmeraie-abidjan-cotedivoire-2-208', 110, 0, 41, 0, '2024-11-04', 0),
(209, 'dahsylla00@gmail.com', 'Cité synatresor (Abbata), Abidjan ', '#Résidence_meublée 🏠\r\n\r\n#Sis: Cite SinaTresor a la Rivierra Abatta.📍\r\n\r\nChic appart #meublé de #03pieces bon standing composer de\r\n1 Salon\r\n2 chambres tous autonomes\r\n1 sale de douche visiteur\r\n1 jardin\r\nParking\r\nWiFi \r\n\r\n#Prix_journalier : 60 milles \r\nMinimum de sejour c\'est 3 jours.\r\n\r\nPossibilite de revoir le prix si long sejour de plus de 30 jours.\r\n\r\nWhatsapp / tel : 0101658790\r\n\r\nTel : 0768604007\r\n', 60000, 2, 1, 'location', 'journalier', 'cotedivoire', 'abidjan', '0101658790', '0101658790', '225', 'online', 'appartement', '2024-02-13', 60, 'location/appartement-a-louer-cite-synatresor-(abbata)-abidjan-cotedivoire-2-209', 111, 0, 41, 0, '2024-11-04', 0),
(211, 'dahsylla00@gmail.com', 'Liberté 6 extension ', 'Location meublée :\r\n2 chambres Salons \r\nLiberté 6 extension \r\nEndroit calme et sécurité ', 35000, 2, 1, 'location', 'journalier', 'senegal', 'dakar', '773251367', '773251367', '221', 'online', 'appartement', '2024-02-14', 80, 'location/appartement-a-louer-liberte-6-extension-dakar-senegal-2-211', 14, 0, 1, 0, '2024-11-04', 0),
(212, 'dahsylla00@gmail.com', 'kounoune cité hawo dia', 'Chambre à louer à kounoune cité hawo dia à une longue durée minimum à partir d’une semaine conditions pas les couples non mariés seulement les couples mariés ou une seule personne prix 10000 Fcfa', 10000, 1, 1, 'location', 'journalier', 'senegal', 'dakar', '763232364', '763232364', '221', 'online', 'chambre', '2024-02-14', 12, 'location/chambre-a-louer-kounoune-cite-hawo-dia-dakar-senegal-2-212', 22, 0, 1, 0, '2024-11-04', 0),
(213, 'dahsylla00@gmail.com', 'Logpom Charles de Gaulle', 'Appartement meublé situé à Logpom Charles de Gaulle, en bordure de route. 35000/nuitée', 35000, 1, 1, 'location', 'journalier', 'cameroun', 'douala', '699513058', '699513058', '237', 'online', 'appartement', '2024-02-14', 60, 'location/appartement-a-louer-logpom-charles-de-gaulle-douala-cameroun-2-213', NULL, 0, 22, 0, '2024-11-04', 0),
(214, 'dahsylla00@gmail.com', 'Douala-Mobile Guiness', 'STUDIO MEUBLÉ\r\nSitué à Douala-Mobile Guiness (non loin de Ange Raphaël)\r\nEau chaude (douches)\r\nClimatisé\r\nCanalsat \r\nparking \r\ngardien 24h/24\r\nService de nettoyage', 20000, 1, 1, 'location', 'journalier', 'cameroun', 'douala', '699609864', '699609864', '237', 'online', 'studio', '2024-02-14', 80, 'location/studio-a-louer--mobile-guiness-douala-cameroun-2-214', NULL, 0, 22, 0, '2024-11-04', 0),
(215, 'dahsylla00@gmail.com', 'Lingwala', 'Appartement meublé lingwala 1Chambre salon salle de bain cuisine 70/Jour', 200000, 1, 1, 'location', 'journalier', 'congo', 'kinshasa', '820082232', '820082232', '243', 'online', 'appartement', '2024-02-14', 40, 'location/appartement-a-louer-lingwala-kinshasa-congo-2-215', NULL, 0, 11, 0, '2024-11-04', 0),
(222, 'dahsylla00@gmail.com', 'Ouakam', 'Appartement une chambre ,salon meublé avec cuisine équipée ,accès piscine,groupe électrogène  ,canal,wifi ,chauffe eau ,sécurisé gardiennage 24h/24h à louer à coté du Lycée Français .\r\nNuitée : 50 000 fcfa (2 personnes max ) \r\nMinimum 2 nuitées .\r\n', 50000, 1, 1, 'location', 'journalier', 'senegal', 'dakar', '777389858', '777389858', '221', 'online', 'appartement', '2024-02-18', 60, 'location/appartement-a-louer-ouakam-dakar-senegal-5-222', 5, 0, 1, 0, '2024-11-04', 0),
(237, 'ibou.immosenegal@gmail.com', 'Nianing', 'Villa 6 chambres à louer à Nianing\r\nLocation à l\'année\r\nAvec tout confort\r\nElle situé dans une zone calme et paisible\r\nAdéquat pour vos séjours en famille. \r\nBon pour projets d\'habitations. \r\n', 850000, 6, 6, 'location', 'mensuel', 'senegal', 'thies', '776360467', '776360467', '221', 'online', 'villa', '2024-02-23', 200, 'location/propriete-a-louer-nianing-thies-senegal-2-237', NULL, 0, 2, 0, '2024-11-04', 0),
(238, 'dahsylla00@gmail.com', 'Riviera palmeraie', 'Une très belle résidence meublée de 2 pièces \r\nPrécisément à la Riviera palmeraie en bordure de goudron disponible au 1er étage avec balcon et toutes les commodités suivantes\r\nWifi\r\nNetflix \r\n2 salles d’eaux \r\nUn service de chambre et sécurité \r\nParking interne \r\nPrix journalier 30.000/ jours ', 30000, 1, 1, 'location', 'journalier', 'cotedivoire', 'abidjan', '0556351930', '0556351930', '225', 'online', 'appartement', '2024-02-23', 40, 'location/appartement-a-louer-riviera-palmeraie-abidjan-cotedivoire-1-238', 110, 0, 41, 0, '2024-11-04', 0),
(259, 'ibou.immosenegal@gmail.com', 'Saly niakhniakhal', 'Terrain 450 mètres carrés à Saly\r\nSise à Saly Niakhniakhal \r\nCinquième position de la plage \r\nPapier délibération\r\nÀ 200 mètres de la route goudronnée Barracuda\r\nEau et électricité disponibles\r\nQuartier calme et habitable\r\nCommerces et services aux environs\r\nSaly Centre à 12 minutes en voiture\r\nMbour Centre à 15 minutes\r\nAéroport AIBD à 30 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers \r\n', 35000000, 0, 0, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'rejected', 'terrain', '2024-03-01', 450, 'vente/terrain-a-vendre-saly-niakhniakhal-thies-senegal-4-259', NULL, 0, 2, 0, '2024-11-04', 0),
(260, 'ibou.immosenegal@gmail.com', 'Saly niakhniakhal, piste des charrettes', 'Terrain 475 mètres carrés à Saly\r\nSise à Saly Niakhniakhal\r\nPapier délibération\r\n5ème position de la plage\r\nÀ 200 mètres de la route goudronnée Barracuda\r\nEau et électricité disponibles\r\nQuartier calme et résidentiel\r\nCommerces et services aux environs\r\nCentre de Saly à 12 minutes\r\nMbour Centre à 15 minutes\r\nAéroport AIBD à 30 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 35000000, 0, 0, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'rejected', 'terrain', '2024-03-01', 475, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-28-260', NULL, 0, 2, 0, '2024-11-04', 0),
(264, 'dahsylla00@gmail.com', 'Ngaparou', 'bonjour on presente  VILLA A VENDRE A NGAPAROU a dakar senegal  avec les caracteristique suivant :\nVilla R + 1 \n4 chambres avec salle d’eau dressing / rangement \n1 toilette visiteur \n1 cuisine américaine \nCuisine moderne \nPergolas\n1 chambre gardien\n1 piscine 8X4 avec son local / rangement \nPuit et SDE avec supresseur .\nSurface du terrain 553m\nSurface habitable 160m\n2 terrasse couvert de 80m\nParking pour des voitures\nJardin arboré et gazonné.\nPortail coulissante\nPrix: 145MILLIONS FCFA', 145000000, 4, 5, 'vente', 'journalier', 'senegal', 'dakar', '775555570', '775555570', '221', 'online', 'villa', '2024-03-01', 553, 'vente/villa-a-vendre-ngaparou-dakar-senegal-264', 29, 0, 1, 0, '2024-11-04', 0),
(265, 'ibou.immosenegal@gmail.com', 'Saly niakhniakhal, piste des charrettes', 'Terrain 500 mètres carrés à Saly\r\nOpportunité à saisir \r\nSise à Saly Joseph Keur Younguar\r\nPapier délibération\r\nEau et électricité disponibles \r\nQuartier calme et habitable\r\nZone prisé et adéquat\r\nNon loin des commerces et services\r\nCentre de Saly à 12 minutes en voiture\r\nSortie péage à 15 minutes\r\nAéroport AIBD à 30 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 8000000, 0, 0, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'online', 'terrain', '2024-03-08', 500, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-3-265', NULL, 0, 2, 0, '2024-11-04', 0),
(266, 'ibou.immosenegal@gmail.com', 'Nguérigne', 'Terrain 300 mètres carrés à Nguérigne\r\nSise à Nguérigne Peulh\r\nPapier délibération\r\nEau et électricité disponibles\r\nQuartier calme et résidentiel\r\nZone d\'avenir, très prisé et habitable \r\nCommerces et services aux environs\r\nNgaparou Centre à 15 minutes en voiture\r\nAéroport AIBD à 30 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers \r\n', 10000000, 0, 0, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'online', 'terrain', '2024-03-08', 300, 'vente/terrain-a-vendre-nguerigne-thies-senegal-266', NULL, 0, 2, 0, '2024-11-04', 0),
(267, 'ibou.immosenegal@gmail.com', 'Nguérigne', 'Terrains 225 mètres carrés à Nguérigne\r\nSise à Nguérigne Sérère\r\nCe sont des lots de terrains (225 M2)\r\nPapier délibération\r\nEau et électricité disponibles\r\nQuartier calme et habitable \r\nBien placé et accessible\r\nSitué dans une bonne zone\r\nCommerces et services aux environs\r\nCentre de Ngaparou à 15 minutes en voiture\r\nAéroport AIBD à 30 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 9000000, 0, 0, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'rejected', 'terrain', '2024-03-11', 225, 'vente/terrain-a-vendre-nguerigne-thies-senegal-2-267', NULL, 0, 2, 0, '2024-11-04', 0),
(268, 'ibou.immosenegal@gmail.com', 'Nguérigne', 'Terrain 450 mètres carrés à Nguérigne\r\nSise à Nguérigne Sérère\r\nPapier délibération\r\nEau et électricité disponibles\r\nQuartier calme et habitable\r\nAccessible et bien placé\r\nCommerces et services aux environs\r\nNgaparou Centre à 15 minutes en voiture\r\nAéroport AIBD à 30 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 18000000, 0, 0, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'online', 'terrain', '2024-03-12', 450, 'vente/terrain-a-vendre-nguerigne-thies-senegal-3-268', NULL, 0, 2, 0, '2024-11-04', 0),
(269, 'ibou.immosenegal@gmail.com', 'Somone', 'Terrain 300 mètres carrés à la Somone\r\nSise à la Somone, Canada \r\nPapier délibération\r\nEau, électricité et internet disponibles\r\nQuartier résidentiel et calme\r\nZone très prisé par la Diaspora et les étrangers résidents \r\nCommerces et services aux alentours\r\nLa lagune de la Somone à 15 minutes en voiture\r\nSomone Centre à 12 minutes\r\nAéroport AIBD à 30 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 20000000, 0, 0, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'rejected', 'terrain', '2024-03-20', 300, 'vente/terrain-a-vendre-somone-thies-senegal-269', NULL, 0, 2, 0, '2024-11-04', 0),
(270, 'ibou.immosenegal@gmail.com', 'Mbour', 'Terrain 300 mètres carrés à Mbour \r\nSise à Mbour, Cité enseignants \r\nPapier délibération\r\nEau, électricité et internet disponibles\r\nÀ 5 minutes de la route nationale\r\nQuartier calme et habitable\r\nBien situé et accessible \r\nPrès de tous les commerces et services\r\nMbour Centre à 12 minutes en voiture\r\nSortie péage à 15 minutes\r\nAéroport AIBD à 30 minutes\r\nDakar à 45 minutes \r\nBon pour projets immobiliers\r\n', 8500000, 0, 0, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'rejected', 'terrain', '2024-03-21', 300, 'vente/terrain-a-vendre-mbour-thies-senegal-270', NULL, 0, 2, 0, '2024-11-04', 0),
(271, 'ibou.immosenegal@gmail.com', 'Mbour', 'Terrain 250 mètres carrés à Mbour \r\nSise à Mbour \r\nQuartier: Médine Extension\r\nPapier délibération\r\nEau et électricité disponible\r\nZone calme et habitable \r\nÀ 500 mètres de la route latérite de Médine\r\nCommerces et services pas loin \r\nMbour Centre à 15 minutes en voiture \r\nCroisement Saly à 12 minutes\r\nAéroport AIBD à 30 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 7000000, 0, 0, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'rejected', 'terrain', '2024-03-22', 250, 'vente/terrain-a-vendre-mbour-thies-senegal-2-271', NULL, 0, 2, 0, '2024-11-04', 0),
(272, 'ibou.immosenegal@gmail.com', 'Saly ', 'Terrain 300 mètres carrés à Saly\r\nSise à Saly Golf\r\nPapier: Bail sapco\r\nCharges impôts payées\r\nViabilisé, eau et électricité disponibles\r\nQuartier calme et résidentiel\r\nBien situé et accessible\r\nDerrière le golf de Saly\r\nCommerces et services aux environs\r\nCentre de Saly à 15 minutes\r\nAéroport AIBD à 30 minutes\r\nDakar 45 minutes\r\nBon pour projets immobiliers et à usage d\'habitations\r\n', 25000000, 0, 0, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'rejected', 'terrain', '2024-03-27', 300, 'vente/terrain-a-vendre-saly-thies-senegal-2-272', NULL, 0, 2, 0, '2024-11-04', 0),
(273, 'ibou.immosenegal@gmail.com', 'Saly', 'Terrain 600 mètres carrés à Saly\r\nSise à Saly Golf\r\nPapier Bail Sapco\r\nEau et électricité disponibles\r\nQuartier résidentiel et calme\r\nZone très prisé\r\nBien situé, accessible et habitable\r\nDerrière le Golfe de Saly\r\nCommerces et services aux environs\r\nSaly Centre à 15 minutes\r\nAéroport AIBD à 30 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers! \r\n', 45000000, 0, 0, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'rejected', 'terrain', '2024-03-28', 600, 'vente/terrain-a-vendre-saly-thies-senegal-3-273', NULL, 0, 2, 0, '2024-11-04', 0),
(274, 'ibou.immosenegal@gmail.com', 'Ngaparou', 'Terrain 2250 mètres carrés à Ngaparou\r\nSise à Ngaparou \r\nPas loin de la Tanière, côté terre \r\nPapier délibération\r\nEau et électricité disponibles\r\nQuartier résidentiel et calme\r\nTrès bon zone et bien prisé par la Diaspora et les étrangers résidents\r\nCommerces et services aux alentours\r\nSaly Centre à 20 minutes en voiture\r\nAéroport AIBD à 35 minutes\r\nDakar à 45 minutes\r\nAdéquat pour projets immobiliers et autres\r\n', 125000000, 0, 0, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'rejected', 'terrain', '2024-03-29', 2250, 'vente/terrain-a-vendre-ngaparou-thies-senegal-274', NULL, 0, 2, 0, '2024-11-04', 0),
(275, 'ibou.immosenegal@gmail.com', 'Saly', 'Terrain 2500 mètres carrés à Saly\r\nSise à Saly Portugal \r\nPapier Titre foncier individuel\r\nPremière position\r\nEau et électricité disponibles\r\nTrès bien placé et accessible\r\nPrès de tous les commerces et servces\r\nCroisement Saly à 10 en voiture \r\nPéage Malicounda à 12 minutes\r\nMbour Centre à 15 minutes\r\nAéroport AIBD à 30 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 400000000, 0, 0, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'rejected', 'terrain', '2024-03-29', 2500, 'vente/terrain-a-vendre-saly-thies-senegal-4-275', NULL, 0, 2, 0, '2024-11-04', 0),
(276, 'ibou.immosenegal@gmail.com', 'Nianing', 'Terrain 300 mètres carrés à Nianing\r\nLots de 13 parcelles \r\nSise à Nianing Baobabs\r\nPapier délibération\r\nPas loin des villas blanches de Nianing\r\nRoute latérite Malicounda Pointe Saréne à 500 mètres  \r\nQuartier calme et habitable\r\nEau et électricité disponibles \r\nMbour Centre à 25 minutes en voiture\r\nBon pour projets immobiliers\r\n', 2500000, 0, 0, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'rejected', 'terrain', '2024-04-02', 300, 'vente/terrain-a-vendre-nianing-thies-senegal-276', NULL, 0, 2, 0, '2024-11-04', 0),
(277, 'ibou.immosenegal@gmail.com', 'Saly', 'Terrain 4.700 mètres carrés à Mbour\nSise à Mbour, Keur Balla\nPapier délibération\nEn face du péage \nÀ 400 mètres de la route nationale\nEau et électricité disponibles\nTrès bien placé et accessible\nBien situé et la zone est prisé\nMbour Centre à 20 minutes en voiture\nDakar à 45 minutes via le péage \nBon pour projets immobiliers et à usage d\'habitations\n', 35000000, 0, 0, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'rejected', 'terrain', '2024-04-05', 4700, 'vente/terrain-a-vendre-saly-thies-senegal-5-277', NULL, 0, 2, 0, '2024-11-04', 0),
(278, 'ibou.immosenegal@gmail.com', 'Saly', 'Terrain 1000 mètres carrés à Saly \r\nSise à Saly, Golf \r\nPapier Bail \r\nEau, électricité et internet disponibles \r\nQuartier calme et résidentiel \r\nDerrière le Golfe \r\nZone très prisé par les étrangers résidents et la diaspora \r\nCommerces et services aux alentours \r\nCentre de Saly à 12 minutes en voiture \r\nSortie péage à 15 minutes \r\nAéroport AIBD à 30 minutes \r\nDakar à 45 minutes \r\nBon pour projets immobiliers et à usage d\'habitations \r\n', 80000000, 0, 0, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'rejected', 'terrain', '2024-04-18', 1000, 'vente/terrain-a-vendre-saly-thies-senegal-6-278', NULL, 0, 2, 0, '2024-11-04', 0),
(279, 'ibou.immosenegal@gmail.com', 'Nguékhokh', 'Terrain 225 mètres carrés à Nguékhokh \r\nSise à Nguékhokh, Campement Ndolor\r\nEn angle de rue \r\nPapier délibération \r\nEau et électricité disponibles 	\r\nQuartier calme et habitable \r\nNon loin des commerces\r\nNguékhokh Centre à 12 minutes en voiture \r\nAéroport AIBD à 25 minutes \r\nDakar à 45 minutes \r\nBon pour projets immobiliers \r\n', 5000000, 0, 0, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'rejected', 'terrain', '2024-04-22', 225, 'vente/terrain-a-vendre-nguekhokh-thies-senegal-279', NULL, 0, 2, 0, '2024-11-04', 0),
(280, 'ibou.immosenegal@gmail.com', 'Nguékhokh', 'Terrain 225 mètres carrés à Nguékhokh \r\nSise à Nguékhokh, Campement Ndolor \r\nÀ 300 mètres de la route nationale \r\nPapier délibération \r\nEau et électricité disponibles \r\nQuartier calme \r\nBien placé et accessible \r\nNon loin des commerces et services \r\nCentre de Nguékhokh à 10 minutes en voiture \r\nAéroport AIBD à 25 minutes \r\nDakar à 45 minutes \r\nBon pour projets immobiliers et à usage d\'habitations \r\n', 10000000, 0, 0, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'rejected', 'terrain', '2024-04-22', 225, 'vente/terrain-a-vendre-nguekhokh-thies-senegal-2-280', NULL, 0, 2, 0, '2024-11-04', 0),
(281, 'ibou.immosenegal@gmail.com', 'Croisement Saly', 'Appartement 2 chambres à louer\r\nSise à Saly \r\nAu croisement Saly   \r\nElle est composée de : \r\n2 chambres \r\nSalon \r\nCuisine \r\nTrès accessible et bien placé \r\nSur la route nationale 1 \r\nPrès de tous les commerces et services \r\nBon pour habiter et autres \r\nConditions de contrat 3 mois \r\n', 130000, 2, 2, 'location', 'mensuel', 'senegal', 'thies', '776360467', '776360467', '221', 'rejected', 'appartement', '2024-04-23', 0, 'location/appartement-a-louer-croisement-saly-thies-senegal-281', NULL, 0, 2, 0, '2024-11-04', 0),
(282, 'ibou.immosenegal@gmail.com', 'Saly', 'Appartement 3 chambres à louer\r\nSise à Saly \r\nAu croisement Saly \r\nSur la route nationale 1 \r\nElle est composée de : \r\nPosition : Troisième étage \r\n3 chambres \r\nSalon \r\nCuisine \r\nAccessible et bien placé \r\nPrès de tous les commerces et services \r\nConditions du contrat, caution 3 mois \r\n', 160000, 3, 2, 'location', 'mensuel', 'senegal', 'thies', '776360467', '776360467', '221', 'rejected', 'appartement', '2024-04-24', 0, 'location/appartement-a-louer-saly-thies-senegal-282', NULL, 0, 2, 0, '2024-11-04', 0),
(283, 'ibou.immosenegal@gmail.com', 'Yène', 'Terrains 200 mètres carrés à Yéne, Sénégal\r\nSise à Yéne Niangal, Sénégal\r\nCe sont des lots de terrains \r\nPapier délibération \r\nÀ 1 kilomètre 300 de la mer \r\nViabilisé eau et électricité disponibles \r\nZone d\'avenir et très prisé \r\nSitué entre l\'axe Dakar et Thiès \r\nTraffic facile et accessible \r\nAéroport AIBD à 30 minutes \r\nBon pour projets immobiliers et à usage d\'habitations \r\n', 2500000, 0, 0, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'rejected', 'terrain', '2024-04-25', 200, 'vente/terrain-a-vendre-yene-thies-senegal-283', NULL, 0, 2, 0, '2024-11-04', 0),
(284, 'ibou.immosenegal@gmail.com', 'Vélingara', 'Terrain de 300 mètres carrés à  Saly Vélingara, Sénégal\r\nType de papier : délibération \r\nÀ la troisième position de la route vers la sortie du croisement de malicounda \r\nViabilisé eau et électricité disponibles \r\nQuartier calme\r\nA 45 minutes de Dakar\r\nAccès facile \r\nAéroport AIBD à 25 minutes \r\nBon pour projets à usage d\'habitation ou d\'investissement \r\n', 12000000, 0, 0, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'rejected', 'terrain', '2024-04-26', 300, 'vente/terrain-a-vendre-velingara-thies-senegal-284', NULL, 0, 2, 0, '2024-11-04', 0),
(285, 'dahsylla00@gmail.com', 'Liberté 6 Extension', 'Une Chambre à louer avec salle de bain privée à Liberte 6 extension derrière pharmacie camps Leclerc. Prix : 85 000. Se libère en fin Mai. \r\nPrends une seule personne et une fille de préférence , Au 3eme étage dans un immeuble de 5 étages, cameras de surveillance installées aux couloirs de l’immeuble, aucun problème d’eau , la bailleresse est au rez de chaussé, accès à la cuisine limitée. \r\nPlus de photo disponibles inbox ou sur whatsapp.', 350000, 1, 1, 'location', 'mensuel', 'senegal', 'dakar', '781050091', '781050091', '221', 'online', 'chambre', '2024-04-26', 0, 'location/chambre-a-louer-liberte-6-extension-dakar-senegal-2-285', NULL, 0, 1, 0, '2024-11-04', 0),
(286, 'dahsylla00@gmail.com', 'Almadies', 'Appartement f2, 1 chambre avec salle de bain, 1 grand salon avec balcon, 1 toilette visiteur, 1 cuisine équipée \r\n📍Almadies juste à côté de l’école américaine 🇺🇸 disponible à partir du 1er Mai \r\nDisponible : 1er étage jusqu’au 4ieme étage \r\nCommodités :\r\nSupresseur d’eau, 2 grands reservoirs d’eaux, caméra de surveillance, gardiennage jour et nuit \r\n300.000 /mois \r\nCondition 3mois', 300000, 1, 2, 'location', 'mensuel', 'senegal', 'dakar', '770978369', '770978369', '221', 'online', 'appartement', '2024-04-26', 0, 'location/appartement-a-louer-almadies-dakar-senegal-4-286', NULL, 0, 1, 0, '2024-11-04', 0),
(287, 'dahsylla00@gmail.com', 'Riviera abatta ab center', '🚨Appartement meublé 3 pièces haut standing \r\n📍Riviera abatta ab center\r\n◻️Sécurisé,\r\n◻️chambre autonome \r\n◻️TV,Canal+\r\n◻️Tv connectée \r\n◻️Grande cour  \r\n◻️Netflix \r\n◻️wifi illimité \r\n◻️Chauffe eau  \r\n◻️Cuisine moderne \r\nAvec tout à proximité \r\nPrix: 50000fcfa/ jour\r\nRéduction possible pour les longs séjours\r\nContact : 0142279660', 50000, 1, 1, 'location', 'journalier', 'cotedivoire', 'abidjan', '0142279660', '0142279660', '225', 'online', 'appartement', '2024-04-26', 0, 'location/appartement-a-louer-riviera-abatta-ab-center-abidjan-cotedivoire-287', NULL, 0, 41, 0, '2024-11-04', 0),
(288, 'dahsylla00@gmail.com', 'Angré carrefour oscar', 'RÉSIDENCE MEUBLÉ DISPONIBLE ✨🔥\r\nRésidence meublées ( studio, chambre salon, villa ) avec toutes les commodités disponible seulement à 15.000/ Jr 🎉🥳🥳 ( studio ) .\r\nLocalisation : Angre 7eme tranche carrefour les Oscars, Bluetooth, immeuble kolo et carrefour Arafat.\r\nFacile d’accès ✅ très bien situé, zone entièrement goudronnée !!!!\r\nTél:⁨ 0152395583/0777929395\r\nNb : wifi illimité et eau 💦 chaude à 20 mille / jr. \r\nQue du bonheur aves les onze résidences\r\n12h au lendemain 12h', 15000, 1, 1, 'location', 'journalier', 'cotedivoire', 'abidjan', '0152395583', '0152395583', '225', 'online', 'appartement', '2024-04-26', 0, 'location/appartement-a-louer-angre-carrefour-oscar-abidjan-cotedivoire-288', NULL, 0, 41, 0, '2024-11-04', 0),
(289, 'dahsylla00@gmail.com', 'Logbessou', 'Chambre moderne à LOGBESSOU avec cuisine a 60m de la route dans la barrière a l\'étage .\r\n     🔷 Prix : 35.000f x 08MOIS D\'AVANCE MINIMUM ( 6 mois de loyer + 2 mois après satisfaction)\r\n1️⃣Chambre \r\n1️⃣Douche \r\n1️⃣Cuisine \r\n1️⃣Forages \r\n1️⃣Prépayé \r\nVisite :5000f\r\nCommission 1 mois après satisfaction\r\nService immobilier :697545284/677627222(WhatsApp & appel)', 35000, 1, 1, 'location', 'journalier', 'cameroun', 'douala', '697545284', '697545284', '237', 'online', 'chambre', '2024-04-26', 0, 'location/chambre-a-louer-logbessou-douala-cameroun-289', NULL, 0, 22, 0, '2024-11-04', 0),
(290, 'dahsylla00@gmail.com', 'Ange Raphaël', '*Studio moderne 4 pièces bon standing en R+2 (1er étage)*\r\n- LIEU : *Ange Raphaël*\r\n1 - Salon Staffé et aéré \r\n1 - Chambre avec placard \r\n- 1 Cuisine avec coffre \r\n1 -  Douche équipée \r\n1 - Balcon personnel \r\n* EAU : *Forage*\r\n* ÉLECTRICITÉ : *Prépayé* \r\n*DISTANCE : Bordure de route*\r\n* *SÉCURITÉ : Barrière*\r\nPRIX : *45.000 × 6+1 caution (Non discutable)*\r\nNB : *Frais de visite 5000fcfa (DONT UNE AVANCE OM AVANT MON  DÉPLACEMENT) et 1 MOIS DE COMMISSION APRÈS SATISFACTION...*\r\n*10.000f JUSQU\'À SATISFACTION OU RÉSERVATION/SEMAINE.*\r\n*SI MON FONCTIONNEMENT NE VOUS PLAIT PAS, NE ME CONTACTEZ PAS JE VOUS PRIE*🙏\r\nAPPEL ET WHATSAPP : *697578061*', 45000, 1, 1, 'location', 'journalier', 'cameroun', 'douala', '697578061', '697578061', '237', 'online', 'studio', '2024-04-26', 0, 'location/studio-a-louer-ange-raphael-douala-cameroun-290', NULL, 0, 22, 0, '2024-11-04', 0);
INSERT INTO `listings` (`id`, `email`, `adresse`, `description`, `prix`, `chambre`, `sallebain`, `typeplan`, `typesejour`, `pays`, `ville`, `whatsapp`, `telephone`, `indicatif_whatsapp`, `statut`, `typeBien`, `date`, `superficie`, `url`, `location_id`, `is_premium`, `ville_id`, `accepts_email`, `listing_date`, `meuble`) VALUES
(291, 'ibou.immosenegal@gmail.com', 'Mbour', 'Terrain de 250 mètres carrés à Mbour, Sénégal \r\nType de papier: acte administratif \r\nÀ la deuxième position de la route nationale, juste après le diouti \r\nViabilisé eau et électricité disponibles \r\nQuartier calme \r\nNon loin des commerces \r\nA 40 minutes de Dakar \r\nAccès facile \r\nAéroport AIBD à 30 minutes \r\nBon pour projet à usage d\'habitation ou d\'investissement immobilier \r\n', 12000000, 0, 0, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'rejected', 'terrain', '2024-04-29', 250, 'vente/terrain-a-vendre-mbour-thies-senegal-3-291', NULL, 0, 2, 0, '2024-11-04', 0),
(292, 'ibou.immosenegal@gmail.com', 'Saly', 'Maison à vendre à Saly (derrière Saly Saint Joseph)\r\nType de papier : délibération et permis d\'occupation \r\nSituée à 1,3 kilomètre de l’école française jacques Prévert et à 2,8 kilomètres de Auchan Holiday\r\nLa Surface de la maison est de 856 mètres carrés, dont 355 mètres carrés habitable \r\nLa maison est composée de:\r\n 3 chambres salon :\r\nUn salon de 100 mètres carrés \r\nUne cuisine américaine\r\nUne chambre parentale de 75 mètres carrés avec une salle de bain de 20 mètres carrés\r\n Une buanderie de 16 mètres carrés \r\nUne chambre d\'une surface de 38 mètres carrés avec une salle de bain de 15 mètres carrés\r\nUne dernière chambre de 20 mètres carrés avec une salle de bain de 10 mètres carrés \r\nUne toilette visiteur de 4 mètres carrés Un espace familiale de 60 mètres carrés \r\n', 160000000, 3, 3, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'online', 'maison', '2024-04-30', 856, 'vente/maison-a-vendre-saly-thies-senegal-292', NULL, 0, 2, 0, '2024-11-04', 0),
(293, 'ibou.immosenegal@gmail.com', 'Saly', 'Terrain de 2100 mètres carrés à vendre à Saly Joseph, Sénégal\r\nUn lot de 7 parcelles de 300 mètres carrés \r\nType de papier : délibération \r\nViabilisé eau et électricité disponibles \r\nQuartier calme\r\nAccès facile \r\nNon loin des commerces \r\nA 40 minutes de Dakar \r\nAéroport AIBD à 30 minutes \r\nBon pour projet à usage d\'habitation ou d\'investissement immobilier \r\n', 17000000, 0, 0, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'rejected', 'terrain', '2024-05-02', 2100, 'vente/terrain-a-vendre-saly-thies-senegal-6-293', NULL, 0, 2, 0, '2024-11-04', 0),
(294, 'ibou.immosenegal@gmail.com', 'Saly', 'Terrain de 1200 mètres carrés à vendre à Saly Joseph, Sénégal \r\n2 Parcelles de 600 mètres carrés à Saly Saint Joseph \r\nType de papier : délibération \r\nAccès facile \r\nViabilisé eau et électricité \r\nCommerces et services à proximité \r\nAéroport AIBD à 30 minutes\r\nÀ 45 minutes de Dakar \r\nBon pour projet à usage d\'habitation ou d\'investissement immobilier \r\n', 28000000, 0, 0, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'rejected', 'terrain', '2024-05-02', 1200, 'vente/terrain-a-vendre-saly-thies-senegal-7-294', NULL, 0, 2, 0, '2024-11-04', 0),
(295, 'ibou.immosenegal@gmail.com', 'Grand Yoff, Dakar', 'Bâtiment à démolir à Dakar Sénégal\r\nUn bâtiment de  150 mètres carrés à démolir sur la rue MAKKA 3 GRAND YOFF COM de GRAND YOFF, DAKAR SÉNÉGAL \r\nType de parier : Titre Foncier Global\r\n', 110000000, 3, 2, 'vente', 'journalier', 'senegal', 'dakar', '776360467', '776360467', '221', 'rejected', 'maison', '2024-05-03', 150, 'vente/maison-a-vendre-grand-yoff-dakar-senegal-295', NULL, 0, 1, 0, '2024-11-04', 0),
(296, 'ibou.immosenegal@gmail.com', 'Mbour', 'Appartement de 4 chambres salon non meublé à louer à Mbour Sénégal\r\nPlus précisément au Croisement de Malicounda à 200 mètres de la route \r\nAccès facile\r\nZone calme \r\nViabilisé eau et électricité \r\nL\'appartement est composé de:\r\n3 chambres avec salle de bain \r\n1 chambre simple \r\n1 toilette extérieure \r\n1 mini salon en déco \r\n1 sublime salon\r\n2 patios avec aération \r\n1 garage fermé \r\nAlimentation d\'eau en mini forage avec filtre le branchement \r\n', 250000, 4, 3, 'location', 'mensuel', 'senegal', 'thies', '776360467', '776360467', '221', 'online', 'appartement', '2024-05-03', 0, 'location/appartement-a-louer-mbour-thies-senegal-296', NULL, 0, 2, 0, '2024-11-04', 0),
(297, 'ibou.immosenegal@gmail.com', 'Saly', 'Magnifique appartement de 3 chambres salon à louer à Saly \r\nPlus précisément dans une résidence à Safarie\r\nZone très prisée de la ville\r\nC’est un appartement meublé composé :\r\nUne piscine\r\nUn salon\r\nUne cuisine équipée\r\nPrès de la plage \r\nAccès facile\r\nCommerces et Services à Proximité\r\nViabilisé eau et électricité \r\nBon pour projets et à usage d\'habitation \r\n', 100000, 3, 3, 'location', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'online', 'appartement', '2024-05-06', 200, 'location/appartement-a-louer-saly-thies-senegal-2-297', NULL, 0, 2, 0, '2024-11-04', 0),
(298, 'ibou.immosenegal@gmail.com', 'Saly', 'Terrain de 300 mètres carrés à vendre à Saly Sénégal \r\nA l\'angle de la rue de Saly Saint Joseph \r\nType de papier : délibération \r\nAccès facile \r\nViabilisé eau et électricité \r\nCommerces et services à proximité \r\nAéroport AIBD à 30 minutes\r\nÀ 45 minutes de Dakar \r\nBon pour projet à usage d\'habitation ou d\'investissement immobilier \r\n', 16000000, 0, 0, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'online', 'terrain', '2024-05-07', 300, 'vente/terrain-a-vendre-saly-thies-senegal-8-298', NULL, 0, 2, 0, '2024-11-04', 0),
(299, 'ibou.immosenegal@gmail.com', 'Saly Joseph', 'Une villa de 282 mètres carrés à vendre à Saly Joseph Sénégal \r\nSitué à 200 mètres du lycée Jacques Prévert \r\nLa surface de la villa est de 282 mètres carrés dont 220 mètres carrés habitable\r\nType de papier : délibération \r\nAccès facile \r\nQuartier calme\r\nA proximité des commerces\r\nViabilisé eau et électricité \r\nLa villa est composée de : \r\n4 chambres dont \r\n2 chambres salle de bain avec dressing à l’étage\r\n2 chambres salle de bain au rez de chaussée \r\n	Une cuisine équipée\r\n	Un parking \r\n	Une Terrasse \r\n	Un potager / jardin \r\n	Une piscine avec pompe électrique \r\n	Un suppresseur + réservoir d\'eau de 2000 ml \r\n	Un puits avec pompe \r\n	Un filtre à eau \r\n	Une Caméra de surveillance \r\n	Une clôture électrique + alarme \r\n	Une batterie du backup \r\nNon loin des commodités : \r\n•	Lycée/ école à 200 mètres \r\n•	centre-ville à 2 kilomètres \r\n•	Aéroport à 33 kilomètres \r\nLa plage est à 2 kilomètres\r\nBon pour projets à usage d\'habitations ou d\'investissement immobilier\r\n', 97000000, 4, 4, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'online', 'maison', '2024-05-07', 282, 'vente/maison-a-vendre-saly-joseph-thies-senegal-299', NULL, 0, 2, 0, '2024-11-04', 0),
(300, 'ibou.immosenegal@gmail.com', 'Dakar', 'Terrain de 150 mètres carrés à vendre à Dakar\r\nIl s’agit d’un terrain avec un bâtiment à démolir \r\nQuartier Grand Yoff sur la rue MAKKA 3\r\nType de papier : Titre Foncier Global \r\nViabilisé eau et électricité 	\r\nServices et commerces à proximité\r\nBon pour projet à usage d\'habitation ou d\'investissement immobilier \r\n', 110000000, 0, 0, 'vente', 'journalier', 'senegal', 'dakar', '776360467', '776360467', '221', 'online', 'terrain', '2024-05-08', 150, 'vente/terrain-a-vendre--dakar-senegal-300', NULL, 0, 1, 0, '2024-11-04', 0),
(301, 'ibou.immosenegal@gmail.com', 'Sandiara Sénégal', 'Terrain agricole 2 hectares à vendre à Sandiara Sénégal \r\nType de papier : délibération \r\nSitué à l\'ouest de Mbour \r\nSur la route nationale 1 Mbour -Fatick \r\nZone calme, dégagée \r\nLoin de la pollution \r\nSol très fertile \r\nAvec un puits à 15 mètres \r\nMbour Centre à 25 minutes \r\n À 1 heures de Dakar\r\nBon pour projets agricoles et immobiliers \r\n', 20000000, 0, 0, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'rejected', 'terrain', '2024-05-14', 20000, 'vente/terrain-a-vendre-sandiara-senegal-thies-senegal-301', NULL, 0, 2, 0, '2024-11-04', 0),
(304, 'ludovicsumbukassa@gmail.com', 'Quartier Kinkolé ', 'Très Belle Villa meublée à vendre située dans la ville de Kinshasa précisément au quartier kinkole.\r\nPour plus de détails et photos, contactez l\'agence au numéro WhatsApp suivant : +243823498286', 700000, 6, 4, 'vente', 'journalier', 'congo', 'kinshasa', '823498286', '823498286', '243', 'online', 'villa', '2024-05-21', 704, 'vente/villa-a-vendre-quartier-kinkole-kinshasa-congo-2-304', NULL, 0, 11, 0, '2024-11-04', 0),
(305, 'dahsylla00@gmail.com', 'Quartier golf plateau ', 'Très Belle Villa meublée à vendre située dans la ville de Lubumbashi précisément au quartier golf plateau.\r\nPour plus de détails et photos, contactez l\'agence au numéro WhatsApp suivant : +243823498286', 650000, 5, 4, 'vente', 'journalier', 'congo', 'lubumbashi', '823498286', '823498286', '243', 'online', 'villa', '2024-05-21', 1400, 'vente/villa-a-vendre-quartier-golf-plateau-lubumbashi-congo-305', 115, 0, 12, 0, '2024-11-04', 0),
(307, 'ibou.immosenegal@gmail.com', 'Mbour', 'Studio meublé à louer à l\'entrée de Mbour \r\nÀ 100 mètres de la route nationale \r\nC\'est un studio climatisé composé :\r\nUne grande terrasse \r\nUn salon\r\nUne cuisine ouverte bien équipée \r\nUne chambre avec salle de bain \r\nCommerces et services à proximité \r\nBon pour vos vacances et vos week-ends en couple \r\nPrix: 40 000 francs CFA la nuitée soit 61 Euros \r\n130 000 CFA la semaine soit 198 Euros\r\n300 000 francs CFA le mois soit 458 Euros\r\n', 40000, 1, 1, 'location', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'online', 'studio', '2024-05-21', 100, 'location/studio-a-louer-mbour-thies-senegal-307', 31, 0, 2, 0, '2024-11-04', 0),
(309, 'ibou.immosenegal@gmail.com', 'Saly niakhniakhal', 'Villa à vendre à Saly Niakhniakhal Sénégal\r\nÀ 300 mètres de la route \r\nNon loin de la plage \r\nType de papier : délibération \r\nLa villa est composée de:\r\n2 chambres avec salle de bain \r\n1 toilette visiteur \r\n1 salon\r\nUne cuisine \r\nUne terrasse \r\nViabilisé eau et électricité \r\nInternet disponible \r\nZone calme\r\nAccès facile \r\nAéroport AIBD à 30 minutes \r\nÀ 45 minutes de Dakar \r\nBon pour projets immobiliers et à usage d\'habitation \r\n', 22000000, 2, 3, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'online', 'maison', '2024-05-22', 150, 'vente/maison-a-vendre-saly-niakhniakhal-thies-senegal-309', 25, 0, 2, 0, '2024-11-04', 0),
(311, 'ibou.immosenegal@gmail.com', 'Nguékhokh Sénégal', 'Terrain de 600 mètres carrés à vendre à Nguékhokh Sénégal\r\nEn bordure de route\r\nEt en angle de rue \r\nType de papier : délibération \r\nEau et électricité disponibles \r\nZone calme \r\nAccès facile \r\nServices et commerces à proximité \r\nAéroport AIBD à 30 minutes \r\nDakar à 45 minutes \r\nBon pour projets immobiliers et à usage d\'habitation \r\n', 65000000, 0, 0, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'rejected', 'terrain', '2024-05-28', 600, 'vente/terrain-a-vendre-nguekhokh-senegal-thies-senegal-311', NULL, 0, 2, 0, '2024-11-04', 0),
(312, 'ibou.immosenegal@gmail.com', 'Ngaparou Sénégal', 'Magnifique Villa meublée à vendre à Ngaparou zone résidentiel \r\nType de papier : délibération et bail en cours\r\nSurface : 543 mètres carrés \r\nLa villa est composée de:\r\n3 chambres dont:\r\n2 chambres avec toilettes communes \r\n1 chambre avec salle de bain et une terrasse couverte\r\nUn Salon\r\nUne cuisine équipée \r\nUne piscine \r\nUn garage \r\nBon pour projets immobiliers et à usage d\'habitation \r\n', 120000000, 3, 2, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'online', 'villa', '2024-05-28', 543, 'vente/villa-a-vendre-ngaparou-senegal-thies-senegal-312', NULL, 0, 2, 0, '2024-11-04', 0),
(313, 'ibou.immosenegal@gmail.com', 'Nguékhokh Sénégal', 'Terrain de 300 mètres carrés à vendre à Nguékhokh Diamegueune Ouest \r\nType de papier : délibération \r\nEau et électricité disponibles \r\nZone calme \r\nAccès facile \r\nServices et commerces à proximité \r\nAéroport AIBD à 25 minutes \r\nDakar à 45 minutes \r\nBon pour projets immobiliers et à usage d\'habitation \r\n', 3000000, 0, 0, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'rejected', 'terrain', '2024-05-29', 300, 'vente/terrain-a-vendre-nguekhokh-senegal-thies-senegal-2-313', NULL, 0, 2, 0, '2024-11-04', 0),
(314, 'ibou.immosenegal@gmail.com', 'Malicounda Sénégal', 'Terrain de 300 mètres carrés à vendre à Malicounda péage\r\nType de papier : délibération \r\nViabilisé eau et électricité \r\nZone calme \r\nAccès facile \r\nAIBD à 32 minutes \r\nÀ 45 minutes de Dakar \r\nBon pour projets immobiliers et à usage d\'habitation \r\n', 9000000, 0, 0, 'vente', 'journalier', 'senegal', 'thies', '776360467', '776360467', '221', 'rejected', 'terrain', '2024-05-30', 300, 'vente/terrain-a-vendre-malicounda-senegal-thies-senegal-314', NULL, 0, 2, 0, '2024-11-04', 0),
(339, 'dahsylla00@gmail.com', 'Liberte 6 extension, VDN', 'Appartements meublés à louer - VDN\r\nSitués à Nord VDN, liberté 6 extension près de l&#039;ancien immeuble Hyundai, nos appartements confortables vous offrent tout le nécessaire pour un séjour agréable. Chaque appartement comprend une chambre et une salle de bain.\r\nLoués entièrement meublés pour votre plus grand confort.\r\nTarifs attractifs à partir de 30 000 F.\r\nAvec possibilité de louer une chambre à 25 000F.\r\nContactez-nous pour plus d&#039;informations et visiter nos appartements.', 30000, 1, 1, 'location', 'journalier', 'senegal', 'dakar', '781610147', '781610147', '221', 'online', 'appartement', '2024-11-19', 0, 'location/appartement-a-louer-liberte-6-extension-vdn-dakar-senegal-339', NULL, 0, 1, 0, '2024-11-19', 1),
(340, 'dahsylla00@gmail.com', 'Keurmassar, Cité Kamil', 'Appartements Meublés à Louer à Keurmassar, Cité Kamil\r\nDécouvrez ce grand immeuble situé à Keurmassar, Cité Kamil, offrant des options de logements idéales pour tous les besoins et budgets.\r\n\r\nOptions Disponibles :\r\n\r\n1. Studio : Chambre avec douche interne et cuisine – 20 000 FCFA/mois.\r\n\r\n\r\n2. Appartement : 3 chambres spacieuses avec cuisine – 50 000 FCFA/mois.\r\n\r\n\r\n\r\n\r\nAvantages :\r\n\r\nCadre paisible et sécurisé.\r\n\r\nProche des commodités et facile d’accès.\r\n\r\nIdéal pour les étudiants, professionnels ou familles.\r\n\r\n\r\nN&#039;attendez plus ! Réservez votre appartement dès maintenant et profitez d&#039;un cadre de vie confortable à un prix imbattable.\r\n\r\nPour plus d&#039;informations, contactez-nous !', 50000, 3, 1, 'location', 'journalier', 'senegal', 'dakar', '781610147', '781610147', '221', 'online', 'appartement', '2024-11-19', 0, 'location/appartement-a-louer-keurmassar-cite-kamil-dakar-senegal-340', NULL, 0, 1, 0, '2024-11-19', 1),
(341, 'dahsylla00@gmail.com', 'Almadies Ngor', 'Immeuble Moderne à Louer à Almadies Ngor, Dériveur\r\n\r\nSitué à 200 mètres de la Grande Roue, dans le quartier prisé des Almadies Ngor, cet immeuble R+5 offre des logements confortables et modernes pour répondre à tous vos besoins.\r\n\r\nOptions Disponibles :\r\n\r\n1. Studio :\r\n\r\nConception moderne et fonctionnelle.\r\n\r\nPrix : 30 000 FCFA/mois.\r\n\r\n\r\n\r\n2. Appartement :\r\n\r\n2 chambres spacieuses avec un salon lumineux.\r\n\r\nPrix : 50 000 FCFA/mois.\r\n\r\n\r\n\r\n\r\nAvantages :\r\n\r\nLocalisation idéale, proche de La Grande Café et des commodités.\r\n\r\nEnvironnement calme et sécurisé.\r\n\r\nImmeuble bien entretenu avec des services de qualité.\r\n\r\n\r\nQue vous soyez étudiant, professionnel ou en famille, trouvez votre logement idéal dans cet immeuble exceptionnel.\r\n\r\nContactez-nous dès maintenant pour visiter ou réserver !', 50000, 2, 1, 'location', 'journalier', 'senegal', 'dakar', '781610147', '781610147', '221', 'online', 'appartement', '2024-11-19', 0, 'location/appartement-a-louer-almadies-ngor-dakar-senegal-341', NULL, 0, 1, 0, '2024-11-19', 1),
(342, 'dahsylla00@gmail.com', 'Nord Foire', 'Chambre Meublée et Ventilée avec Salle de Bain à Louer\r\n\r\nDécouvrez cette belle chambre meublée, parfaite pour une personne seule à la recherche d’un logement confortable et abordable. Située dans un immeuble calme et sécurisé, cette chambre offre tout le nécessaire pour un séjour agréable.\r\n\r\nCaractéristiques de la Chambre :\r\n\r\nChambre ventilée avec lit confortable.\r\n\r\nMeubles modernes incluant une armoire spacieuse.\r\n\r\nSalle de bain privative pour votre confort.\r\n\r\nTélévision écran plat installée.\r\n\r\nConnexion Wi-Fi incluse pour rester connecté.\r\n\r\n\r\nAvantages :\r\n\r\nLogement prêt à l’emploi, sans besoin d’équipement supplémentaire.\r\n\r\nIdéal pour les étudiants, professionnels ou voyageurs.\r\n\r\nSitué dans un cadre paisible et facilement accessible.\r\n\r\n\r\nRéservez dès maintenant ! Contactez-nous pour plus d’informations ou pour organiser une visite.', 16000, 1, 1, 'location', 'journalier', 'senegal', 'dakar', '781610147', '781610147', '221', 'online', 'chambre', '2024-11-19', 0, 'location/chambre-a-louer-nord-foire-dakar-senegal-342', NULL, 0, 1, 0, '2024-11-19', 1),
(343, 'dahsylla00@gmail.com', 'Nord Foire', 'Chambre Meublée avec Salle de Bain à Louer à Nord Foire (VDN)\r\n\r\nOffrez-vous cette belle chambre meublée, située à Nord Foire, à proximité de la VDN. Idéale pour une personne seule, cette chambre combine confort et accessibilité à un prix abordable.\r\n\r\nCaractéristiques de la Chambre :\r\n\r\nChambre équipée avec lit confortable et mobilier moderne.\r\n\r\nSalle de bain privative pour plus d’intimité.\r\n\r\nVentilateur pour une bonne aération.\r\n\r\nTélévision installée pour vos moments de détente.\r\n\r\n\r\nAvantages :\r\n\r\nLocalisation stratégique : À quelques pas de la VDN et dans un quartier calme.\r\n\r\nConnexion Wi-Fi incluse.\r\n\r\nLogement bien entretenu et prêt à l’emploi.\r\n\r\n\r\nPrix : 13 000 FCFA/jour\r\n\r\nN’hésitez pas à nous contacter pour organiser une visite ou pour réserver dès maintenant.', 13000, 1, 1, 'location', 'journalier', 'senegal', 'dakar', '781610147', '781610147', '221', 'online', 'chambre', '2024-11-19', 0, 'location/chambre-a-louer-nord-foire-dakar-senegal-2-343', NULL, 0, 1, 0, '2024-11-19', 1),
(344, 'projets.wassa@gmail.com', 'Cité plage Nouakchott', 'Villa haute standing de 800M2 près de la mer (600m) et du centre (3km). 7  chambre, 2 salons marocains, 2 salons fermés avec 5 douches, 1 cuisine. Garage deux places, espace jardin potager.', 55000, 7, 5, 'location', 'mensuel', 'mauritanie', 'nouakchott', '43436265', '43436265', '222', 'offline', 'villa', '2025-05-06', 800, 'location/villa-a-louer-cite-plage-nouakchott-mauritanie-344', NULL, 0, 31, 1, '2025-05-06', 0),
(345, 'testify@gmail.com', '40 marditi', 'Une maison', 50000000, 3, 2, 'vente', 'mensuel', 'cameroun', 'yaounde', '649542154', '649542154', '237', 'offline', 'maison', '2025-06-26', 568, 'vente/maison-a-vendre-40-marditi-yaounde-cameroun-345', NULL, 0, 21, 0, '2025-06-26', 0),
(346, 'lmp.estates03@gmail.com', 'https://lmplatinumestates.cm/apart?property=Maison&amp;offertype=A+vendre&amp;id=e7c815c9-3f58-434d-920a-d7196f1419d1', 'CARACTERISTIQUES \r\n\r\nREZ DE CHAUSSEE : \r\n–02 Salons \r\n–01 Salle à manger \r\n–01 Cuisine \r\n–03 Douches\r\n–01 Chambre \r\n–01 Chambre externe + balcon \r\n\r\nETAGE :\r\n–Dégagement escalier et rangement \r\n–Chambre principale 4+dressing \r\n–Salle de bain + baignoire chambre principale \r\n–Chambre 5 + rangement \r\n–Chambre 6 + rangement \r\n–01 Salon + bar\r\n–01 Douche + baignoire \r\n\r\nDEPENDANCE :\r\n\r\n–01 Studio composé de :\r\n–01 Salon + chambre \r\n–01 Chambre externe \r\n–01 Cuisine externe \r\n–01 Douche externe \r\n–01 WC traditionnel \r\n–01 Chambre gardien \r\n\r\nPISCINE :\r\nPiscine mesure 12m de long+5m de large avec 4m de profondeur et 2m et demi petit bassin \r\n\r\nEXTENSION PISCINE : \r\n–01 Chambre moderne + douche \r\n–Coin photo \r\n–Sauna\r\n–01 Salle de sport \r\n–01 Douche \r\n–01 Douche pour se rincer après piscine \r\n\r\nANNEXE :\r\n–Loge gardien \r\n–05 Cases pour chien \r\n–10 Climatiseurs\r\n–04 Caméras de surveillance \r\n–Parking portant 4 à 5voitures\r\n–Jardin et les arbres fruitiers \r\n–02 Châteaux \r\n–02 Compteurs Enéo \r\n–08 Plaques Soleils \r\n–Clôture avec file barbelés \r\n\r\n\r\nWHATSAPPP http://wa.me/237692850584\r\nAPPELS : \r\n692850584\r\nLM PLATINUM ESTATES \r\nSiège social : Yaoundé, Carrefour ESSOMBA    \r\n Regardez nos autres offres sur notre Site web : www.lmplatinumestates.cm', 219, 6, 5, 'vente', 'journalier', 'cameroun', 'ebolowa', '692850584', '692850584', '237', 'offline', 'maison', '2025-09-06', 1, 'vente/maison-a-vendre-https://lmplatinumestates.cm/apart?property=maison&amp;offertype=a+vendre&amp;id=e7c815c9-3f58-434d-920a-d7196f1419d1-ebolowa-cameroun-346', NULL, 0, 30, 1, '2025-09-06', 0);

-- --------------------------------------------------------

--
-- Table structure for table `listings_test`
--

CREATE TABLE `listings_test` (
  `id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `adresse` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `prix` bigint(20) DEFAULT NULL,
  `chambre` int(11) NOT NULL,
  `sallebain` int(11) NOT NULL,
  `typeplan` varchar(10) NOT NULL,
  `typesejour` varchar(20) DEFAULT NULL,
  `pays` varchar(100) NOT NULL,
  `ville` varchar(100) NOT NULL,
  `whatsapp` varchar(20) DEFAULT NULL,
  `telephone` varchar(20) NOT NULL,
  `indicatif_whatsapp` varchar(10) DEFAULT NULL,
  `statut` varchar(20) DEFAULT 'offline',
  `typeBien` varchar(50) NOT NULL DEFAULT 'propriete',
  `date` date DEFAULT curdate(),
  `superficie` int(11) NOT NULL DEFAULT 0,
  `url` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `listings_test`
--

INSERT INTO `listings_test` (`id`, `email`, `adresse`, `description`, `prix`, `chambre`, `sallebain`, `typeplan`, `typesejour`, `pays`, `ville`, `whatsapp`, `telephone`, `indicatif_whatsapp`, `statut`, `typeBien`, `date`, `superficie`, `url`) VALUES
(22, 'virtualmarketing001@gmail.com', 'Pk 7, Nouakchott', 'Nous proposons un appartement à louer à PK7, en face de l\'école Beeli. L\'appartement comprend une chambre, un salon, une cuisine et une salle de bain. Le loyer est de 27 000 FCFA par mois. L\'électricité et l\'eau sont gratuites.', 2700, 1, 1, 'louer', 'mensuel', 'mauritanie', 'nouakchott', '49405309', '49405309', '222', 'online', 'Appartement', '2023-08-18', 0, 'location/appartement-a-louer-pk-7-nouakchott-mauritanie-2-22'),
(23, 'virtualmarketing001@gmail.com', 'cité plage, Nouakchott', 'Appartement haut standing meublé 30.000 mro (3000 mru) par nuitée', 3000, 1, 1, 'louer', 'quotidienne', 'mauritanie', 'nouakchott', '47828210', '47828210', '222', 'online', 'Appartement', '2023-08-18', 0, 'location/appartement-a-louer-cite-plage-nouakchott-mauritanie-4-23'),
(24, 'virtualmarketing001@gmail.com', '6ème, Nouakchott', 'Nous proposons une maison à vendre à 6ème à 4 appartements en bas et 4 appartements en haut. La maison dispose d\'une boutique, d\'une douche et d\'une cuisine. Le prix de vente est de 25 millions ancien ouguiya. Le loyer mensuel est de 220 000 ancien ouguiya.', 2500000, 4, 1, 'achat', '', 'mauritanie', 'nouakchott', '38269663', '38269663', '222', 'online', 'Maison', '2023-08-18', 0, 'vente/maison-a-vendre-6eme-nouakchott-mauritanie-2-24'),
(25, 'virtualmarketing001@gmail.com', 'cité plage, Nouakchott', 'Nous proposons un appartement meublé à louer à la Cité Plage, côté gauche, pas loin de Rim Gaz. L\'appartement est composé de :\n\n-Une chambre avec salle de bain climatisée\n-Une chambre simple\n-Un salon climatisé avec balcon\nLe loyer est de 200 00 MRU par mois.', 30000, 2, 1, 'louer', 'quotidienne', 'mauritanie', 'nouakchott', '49517312', '49517312', '222', 'online', 'Appartement', '2023-08-18', 0, 'location/appartement-a-louer-cite-plage-nouakchott-mauritanie-4-25'),
(26, 'virtualmarketing001@gmail.com', 'Tevragh zeyna, Nouakchott', 'Nous proposons une grande villa duplex à louer à TVZ, route de Nouadhibou, derrière l\'ambassade des États-Unis. La villa dispose de 9 pièces, dont 2 salons, plusieurs chambres autonomes, une grande cuisine, une cour ouverte avec deux accès directs et un parking fermé pour 2 véhicules. La villa est idéale pour des bureaux ou une résidence privée.', 50000, 6, 1, 'louer', 'mensuel', 'mauritanie', 'nouakchott', '47828210', '47828210', '222', 'online', 'Villa', '2023-08-18', 0, 'location/villa-a-louer-tevragh-zeyna-nouakchott-mauritanie-2-26'),
(27, 'virtualmarketing001@gmail.com', 'cité plage, Nouakchott', 'Nous proposons un studio en location à la Cité Plage, à côté du Total et non loin des pompiers. Le studio est composé de deux chambres, d\'un séjour, de deux balcons (un dans la cuisine et l\'autre dans le couloir). Le loyer est de 80 000 MRU par mois.\n\nLes conditions de location sont les suivantes :\n\nDépôt de garantie : 3 mois de loyer', 8000, 2, 1, 'louer', 'mensuel', 'mauritanie', 'nouakchott', '48707382', '48707382', '222', 'online', 'Studio', '2023-08-18', 0, 'location/studio-a-louer-cite-plage-nouakchott-mauritanie-2-27'),
(28, 'virtualmarketing001@gmail.com', 'route de nouadhibou, Nouakchott', 'Nous proposons un duplex luxueux à la location longue durée à NKC, à 150 mètres de la route de Nouadhibou. Le duplex est équipé de toutes les technologies modernes pour vous offrir un confort maximal. Au rez-de-chaussée, vous trouverez une cuisine américaine entièrement équipée, un espace de vie et un grand salon avec une finition marocaine. À l\'étage, vous trouverez une grande suite parentale, une deuxième chambre et un autre salon. Le duplex est un vrai bijou.\n\nLe prix de la location vide est de 55 000 MRU par mois. Le prix de la location meublée est de 70 000 MRU par mois.', 55000, 2, 1, 'louer', 'mensuel', 'mauritanie', 'nouakchott', '42202268', '42202268', '222', 'online', 'Appartement', '2023-08-18', 0, 'location/appartement-a-louer-route-de-nouadhibou-nouakchott-mauritanie-2-28'),
(29, 'virtualmarketing001@gmail.com', 'sokogim ksar, Nouakchott', 'Nous proposons une maison à vendre de 1000 m² située derrière la présidence. La maison dispose de 4 chambres en haut, toutes avec salles de bain, 5 salons ouverts en bas et une piscine. Le prix de vente est de 15 millions MRU. Le loyer mensuel est de 200 mille MRU Contact 46918544-36918544.', 15000000, 4, 4, 'achat', '', 'mauritanie', 'nouakchott', '46918544', '46918544', '222', 'online', 'Maison', '2023-08-18', 0, 'vente/maison-a-vendre-sokogim-ksar-nouakchott-mauritanie-2-29'),
(30, 'virtualmarketing001@gmail.com', 'Gombe, Kinshasa', 'Deux beaux appartements à louer à Kinshasa-Gombe, vers INA.\n\nDescription:\n\nDeux chambres\nDeux salles de bain\nUn salon avec une cuisine américaine meublée\nUn parking\nPrix:\n\n1 200 $ par mois, payables trimestriellement.\nSpécifications:\n\nSécurité 24h/24\nÉlectricité stable, avec un groupe électrogène en cas de coupure\nEau courante permanente\nEmplacement:\n\nL\'appartement est situé dans un quartier calme de la commune de Gombe, à proximité de toutes les commodités.', 3100000, 2, 2, 'louer', 'mensuel', 'congo', 'kinshasa', '825074674', '825074674', '243', 'online', 'Appartement', '2023-08-18', 0, 'location/appartement-a-louer-gombe-kinshasa-congo-3-30'),
(31, 'virtualmarketing001@gmail.com', 'Huilerie, Kinshasa', 'Appartement climatisé à louer à Kinshasa/Huilerie\n\nCaractéristiques:\n\n3 chambres\n1 salon\n1 salle à manger\n1 cuisine\n2 salles de bain\n1 balcon\n1 parking\nClimatisation\nPrix: 750 $ par mois, toutes charges comprises\n\nEmplacement: L\'appartement est situé dans la commune de Kinshasa/Huilerie, à proximité de toutes les commodités, notamment des commerces, des écoles et des transports en commun.', 2000000, 3, 2, 'louer', 'mensuel', 'congo', 'kinshasa', '994999919', '994999919', '243', 'online', 'Appartement', '2023-08-18', 0, 'location/appartement-a-louer-huilerie-kinshasa-congo-2-31'),
(32, 'virtualmarketing001@gmail.com', 'Ngaliema, Kinshasa', 'Location d un appartement • 2 Chambres • Salon • Salle à manger • Cuisine équipée • 2 Salles de bain • Toilette Visiteur • Parking • Entièrement climatisé • L eau ok • Courant ok • Loyer : 550$ • Garantie : 3+1', 1400000, 2, 2, 'louer', 'mensuel', 'congo', 'kinshasa', '974964678', '974964678', '243', 'online', 'Appartement', '2023-08-18', 0, 'location/appartement-a-louer-ngaliema-kinshasa-congo-3-32'),
(33, 'virtualmarketing001@gmail.com', 'Limete, Kinshasa', 'Un appartement impeccable climatisé de 3 chambres, 2 salles de bains, avec jardin, vérandas et parking, situé au deuxième étage d\'un immeuble sécurisé et situé à Kinshasa, dans la commune de Limete, à la cité du fleuve, B.A.T. Poids Lourds, est disponible à la location pour 1 250 $ par mois.', 3000000, 3, 2, 'louer', 'mensuel', 'congo', 'kinshasa', '0906334637', '0906334637', '243', 'online', 'Appartement', '2023-08-18', 0, 'location/appartement-a-louer-limete-kinshasa-congo-3-33'),
(34, 'virtualmarketing001@gmail.com', 'Gombe, Kinshasa', 'TRÈS BEL APPARTEMENT MEUBLÉ EN LOCATION AU CENTRE VILLE DE KINSHASA 🔹Localisation: GOMBE 🔹Description: Vous offre un standing de bonne qualité, dans un cadre idéal qui vous correspond (Lumineux, accueillant, spacieux) 🔹2 chambres 🔹Salon cuisine équipée 🔹Salle de bain 🔹Terrasse 🔹Toutes les pièces sont climatisés. LOYER :2 chambres 120$jour 1 chambre 80$jour ', 280000, 2, 1, 'louer', 'quotidienne', 'congo', 'kinshasa', '811479899', '811479899', '243', 'online', 'Appartement', '2023-08-18', 0, 'location/appartement-a-louer-gombe-kinshasa-congo-3-34'),
(35, 'virtualmarketing001@gmail.com', 'Limete, Kinshasa', 'Un appartement vide mis en location à limete salongo No loin du blvd lumumba Réf/hôpital akram C est trois chambres salon cuisine et 2 salles de bains Parkings disponibles Garantie locative 4mois Loyer 500$', 1200000, 3, 2, 'louer', 'quotidienne', 'congo', 'kinshasa', '0810747280', '0810747280', '243', 'online', 'Appartement', '2023-08-18', 0, 'location/appartement-a-louer-limete-kinshasa-congo-3-35'),
(36, 'virtualmarketing001@gmail.com', 'Mbudi, Kinshasa', 'Kinshasa/ RDC🇨🇩 🔸Commune : *Mont-Ngafula* 🔸 Quartier : *Cpa-mushie* 🔸 Localité : *Mbudi* 🔸 Arrêt :*PHARMACIE* 🔸 Référence : *ESPACE GOLDEN PLAZA* La parcelle est non loin de Macadam Loyer : 110$ 🔸 Garantie :4+1 *Contient 🔆 STUDIO VASTE 🔆 SALLE DE BAIN 🔆 DOUCHE EXTÉRIEURE POUR VISITEUR 🔆Parking 🔆Clôturer + Portail 🔆 Courant départ unique ET L EAU STABLE Récemment construire ', 260000, 1, 1, 'louer', 'mensuel', 'congo', 'kinshasa', '826787802', '826787802', '243', 'online', 'Studio', '2023-08-18', 0, 'location/studio-a-louer-mbudi-kinshasa-congo-2-36'),
(37, 'virtualmarketing001@gmail.com', 'Kinshasa', 'Appartement très très propres mise en location Duplex GB 3 grand chambre Double salon Cuisine équipée 3 Salle de bains Parking disponible Climatiseur partout 2000$ x 4+1 Référence Mino Congo Nouvelle construction', 4700000, 3, 3, 'louer', 'mensuel', 'congo', 'kinshasa', '0850353355', '0850353355', '243', 'online', 'Appartement', '2023-08-18', 0, 'location/appartement-a-louer--kinshasa-congo-2-37'),
(38, 'virtualmarketing001@gmail.com', 'Ngaliema , Kinshasa', 'Location - Appartement dans la commune de Ngaliema - Prix : 450$- Garantie : 4 Mois + 1  = Description : • 3 Chambres • Salon • Cuisine • Salle de bain • Salle à manger = Autres détails : -  Climatisation -  Parking disponible -  L eau & L électricité Stable = Localisation : Kinshasa - Ngaliema = Référence : DGC vers l’arrêt Baleinière', 1000000, 3, 1, 'louer', 'mensuel', 'congo', 'kinshasa', '974116497', '974116497', '243', 'online', 'Appartement', '2023-08-18', 0, 'location/appartement-a-louer-ngaliema-kinshasa-congo-3-38'),
(39, 'virtualmarketing001@gmail.com', 'Ngaliema , Kinshasa', 'LOCATION D’UNE VILLA DUPLEX INDÉPENDANTE DOTÉE D’UN BÂTIMENT DE R+1 AVEC 3 CHAMBRES SITUÉE À NGALIEMA , DANS UN BEL EMPLACEMENT ACCESSIBLE. #LOYER : 2.000$  3 chambres avec terrasse,3 salle d’eau,1 vaste séjour, 1 coin repas, 1 cuisine spacieuse,1 magasin. Guérite Sanitaire personnel extérieur Cour pavée Garage couvert Espace parking Eau coule en permanence Électricité très stable Citerne d’eau Hydrophore DESCRIPTION Localisations : Kinshasa-Ngaliema Type de bien : villa duplex  Disponibilité : immédiate ( oui ) ', 4700000, 3, 3, 'louer', 'mensuel', 'congo', 'kinshasa', '993435035', '993435035', '243', 'online', 'Villa', '2023-08-18', 0, 'location/villa-a-louer-ngaliema-kinshasa-congo-2-39'),
(40, 'virtualmarketing001@gmail.com', 'Emana, Yaoundé', '2 chambres avec placard 2 douches Salon, cuisine dans le camp avec parking Prix :90mill/mois 3mois', 90000, 2, 2, 'louer', 'mensuel', 'cameroun', 'yaounde', '654974500', '654974500', '237', 'online', 'Maison', '2023-08-18', 0, 'location/maison-a-louer-emana-yaounde-cameroun-2-40'),
(41, 'virtualmarketing001@gmail.com', 'Bastos, Yaoundé', 'Jolie Studio meublé située à Yaoundé au Carrefour bastos accès bitumé et proche de la de moulin de france, et super marché dovv bastos Composée: ✅Salon, chambre , cuisine , douche , parking ✅Eau chaude , micro onde , vigile, canal+ prix 25 mil/ nuit .', 25000, 1, 1, 'louer', 'quotidienne', 'cameroun', 'yaounde', '699131417', '699131417', '237', 'online', 'Studio', '2023-08-18', 0, 'location/studio-a-louer-bastos-yaounde-cameroun-2-41'),
(42, 'virtualmarketing001@gmail.com', 'Damas, Yaoundé', 'Studio meublé disponible à Yaoundé Au quartier damas Chambre climatisée Salon avec Canalsat Cuisine équipée Douche avec eau chaude Wifi Prix 20.000 FCFA par jour', 20000, 1, 1, 'louer', 'quotidienne', 'cameroun', 'yaounde', '656938969', '656938969', '237', 'online', 'Studio', '2023-08-18', 0, 'location/studio-a-louer-damas-yaounde-cameroun-2-42'),
(43, 'virtualmarketing001@gmail.com', 'Bastos, Yaoundé', 'F2 meublé à #Yaoundé Cameroun Au quartier #bastos derrière Hybrid Chambre climatisée 2 douches avec eau chaude Machine à laver Salon climatisé canal plus Gardien parking Forage Salle de sport Groupe électrogène', 40000, 1, 2, 'louer', 'quotidienne', 'cameroun', 'yaounde', '656938969', '656938969', '237', 'online', 'propriete', '2023-08-18', 0, 'location/propriete-a-louer-bastos-yaounde-cameroun-2-43'),
(44, 'virtualmarketing001@gmail.com', 'Etoameki, Yaoundé', 'APPARTEMENT HAUT STANDING A LOUÉ À ETOAMEKI Deux Appartements nouvellement construit en location près D’elig Essono  02 belles chambres 02 jolies douches  salon staffé avec lumière intégré au Rez de chaussé et au premier niveau eau chaude parking', 170000, 2, 2, 'louer', 'mensuel', 'cameroun', 'yaounde', '696477700', '696477700', '237', 'online', 'Appartement', '2023-08-18', 0, 'location/appartement-a-louer-etoameki-yaounde-cameroun-2-44'),
(45, 'virtualmarketing001@gmail.com', 'Fougerol, Yaoundé', 'Studio Moderne Lieu : Fougerol Prix : 50.000 x 5 + 2 01 Salon 01 Chambre 01 Douche Cuisiné Parking Forage  Proche de la route', 50000, 1, 1, 'louer', 'mensuel', 'cameroun', 'yaounde', '655921588', '655921588', '237', 'online', 'Studio', '2023-08-18', 0, 'location/studio-a-louer-fougerol-yaounde-cameroun-2-45'),
(46, 'virtualmarketing001@gmail.com', 'Nkoabang, Yaoundé', 'Studio Moderne Lieu : Nkoabang Prix : 50.000 x 3+2 Salon Chambre Douche Cuisine Parking', 50000, 1, 1, 'louer', 'mensuel', 'cameroun', 'yaounde', '655921588', '655921588', '237', 'online', 'Studio', '2023-08-18', 0, 'location/studio-a-louer-nkoabang-yaounde-cameroun-2-46'),
(47, 'virtualmarketing001@gmail.com', 'Nkoabang, Yaoundé', 'Appartement Moderne Lieu : Nkoabang Prix : 80.000 x 4 + 2 01 Salon 02 Chambres 02 Douches  01 Cuisiné Forage Parking  ', 80000, 2, 2, 'louer', 'mensuel', 'cameroun', 'yaounde', '655921588', '655921588', '237', 'online', 'Appartement', '2023-08-18', 0, 'location/appartement-a-louer-nkoabang-yaounde-cameroun-2-47'),
(48, 'virtualmarketing001@gmail.com', 'Makepe, Yaoundé', 'Appartement haut standing à #makepe Localisation: #makepe Description : 02 belles chambres avec des placards 01 salon lumineux et ultra raffiné 01 cuisine avec des placards 02 douches modernes 02 balcons privés Parking forage et prépayé Gardien H24 ( a quelques mètres du goudron et à un prix très doux )', 80000, 2, 2, 'louer', 'mensuel', 'cameroun', 'yaounde', '681018801', '681018801', '237', 'online', 'Appartement', '2023-08-18', 0, 'location/appartement-a-louer-makepe-yaounde-cameroun-2-48'),
(49, 'virtualmarketing001@gmail.com', 'Fouda, Yaoundé', 'MAGNIFIQUE PETITE VILLA À FOUDA jolie maison individuelle en location au quartier fouda 03 chambres, 02douches Avec staff, dressing et buanderie Nouvellement construit Près de la route mais dans un environnement calme et sécurisé Ideal pour habitation comme pour bureau Parking interne de 02 voitures et externe de 05 voitures', 350000, 3, 2, 'louer', 'mensuel', 'cameroun', 'yaounde', '677023498', '677023498', '237', 'online', 'Villa', '2023-08-18', 0, 'location/villa-a-louer-fouda-yaounde-cameroun-2-49'),
(50, 'virtualmarketing001@gmail.com', 'Niamey2000, Niamey', 'Location d une mini villa très propres Prix location 80mille par mois Niamey2000 a côte de l école primaire route fillingue 7 Composée de Trois chambres salons Deux douches internes Une cuisine interne Un salle a mange Carreaux et vitrée Pavée dans la cour Une douche visiteurs', 80000, 3, 2, 'louer', 'mensuel', 'niger', 'niamey', '84842424', '84842424', '227', 'online', 'Villa', '2023-08-18', 0, 'location/villa-a-louer-2000-niamey-niger-2-50'),
(51, 'virtualmarketing001@gmail.com', 'Koubia, Niamey', 'Une très belle maison à vendre!!!! Elle est située au quartier Koubia non loin de l école Sikar. * Un grand salon,03 chambres,03 douches interne,01 magasin interne,01 cuisine interne,01salle à manger,01 douche externe,01 dépendance et une grande cour en pavé. * 50 millions à discuter légèrement.', 50000000, 3, 3, 'achat', '', 'niger', 'niamey', '96356499', '96356499', '227', 'online', 'Maison', '2023-08-18', 0, 'vente/maison-a-vendre-koubia-niamey-niger-2-51'),
(52, 'virtualmarketing001@gmail.com', 'Francophonie, Niamey', 'Une maison location au quartier francophonie vers indou koira une très belle villa nouvellement construite jamais habité sur 600m² avec deux grandes portails composé de : 3 grand chambre salon 3 douche interne cuisine salle à manger dépendance douche externe carreaux vitré pavé staffé peut prendre 6 voiture 300 mille', 300000, 3, 3, 'louer', 'mensuel', 'niger', 'niamey', '94402839', '94402839', '227', 'online', 'Maison', '2023-08-18', 0, 'location/maison-a-louer-francophonie-niamey-niger-2-52'),
(53, 'virtualmarketing001@gmail.com', 'Niamey 2000, Niamey', 'Location d une chambres salons nouvelle construction jamais habituée cours commune de 3personne avec douche interne et douche visiteurs terrasse compteur d électricité individuels a 35000fcfa/mois Niamey 2000 sur la 3éme latérite vers gandjiyo étage contacté moi ', 35000, 1, 1, 'louer', 'mensuel', 'niger', 'niamey', '84842424', '84842424', '227', 'online', 'Chambre', '2023-08-18', 0, 'location/chambre-a-louer-2000-niamey-niger-2-53'),
(54, 'virtualmarketing001@gmail.com', 'Niamey 2000, Niamey', 'location d une maison a étage très propres Prix location 125mille/mois Niamey2000 côte gauche juste derrière la station Oriba Composée de 4chambres salons 3douches internes Une cuisine interne Une salle a mange Carreaux et vitrée staffs Staffs terrasse Douche visiteurs', 125000, 4, 3, 'louer', 'mensuel', 'niger', 'niamey', '94402839', '94402839', '227', 'online', 'Maison', '2023-08-18', 0, 'location/maison-a-louer-2000-niamey-niger-5-54'),
(55, 'virtualmarketing001@gmail.com', 'Sonuci, Niamey', 'Location d une maison très propres Prix location 150mille par mois Sonuci vers l école sikar Composée de Trois chambres salons Deux douches internes Une cuisines internes Un salle a mange Carreaux et vitrée Une douche visiteurs Une annexée +pavée dans la maison', 150000, 3, 2, 'louer', 'mensuel', 'niger', 'niamey', '84842424', '84842424', '227', 'online', 'Maison', '2023-08-18', 0, 'location/maison-a-louer-sonuci-niamey-niger-2-55'),
(56, 'virtualmarketing001@gmail.com', 'Niamey 2000, Niamey', 'Mise en location d une maison en étage situé a Niamey 2000 a côté de barebari machine composé de:4 chambres 2 salons, 2 cuisin, 1magasin 3 douches interne,1 salle a manger 1 depandance a la porte Carrelé vitré, Staff Prix : 150.000 par mois', 150000, 4, 3, 'louer', 'mensuel', 'niger', 'niamey', '96578635', '96578635', '227', 'online', 'Maison', '2023-08-18', 0, 'location/maison-a-louer-2000-niamey-niger-5-56'),
(57, 'virtualmarketing001@gmail.com', 'Goudelle, Niamey', '1 chambre salon cours unique Quartier Goudelle devant plaque mamie dans le  virage de plaque koubeyni Prix 40mille /moi', 40000, 1, 1, 'louer', 'mensuel', 'niger', 'niamey', '91042188', '91042188', '227', 'online', 'Maison', '2023-08-18', 0, 'location/maison-a-louer-goudelle-niamey-niger-2-57'),
(58, 'virtualmarketing001@gmail.com', 'Niamey 2000, Niamey', 'Des chambres salon nouvellement construit mise en location composé d une chambre salon doushe inteur cuisine inteur avec staff quartier Niamey deux mille vers noura ponpi prix 40 mille par mois', 40000, 1, 1, 'louer', 'mensuel', 'niger', 'niamey', '88722897', '88722897', '227', 'online', 'Maison', '2023-08-18', 0, 'location/maison-a-louer-2000-niamey-niger-5-58'),
(59, 'virtualmarketing001@gmail.com', 'Niamey 2000, Niamey', 'Location d une maison en dalle climatisation dans chaque chambre, terrasse en haut, très propre situé a Niamey 2000 un peu devant tagabati composé de: 3chmbre salon 2douche interne 1cuisine 1magasin. 4climatiseurs 1depandance Carrelé, vitré, cour pavé, Prix : 100.000 par mois', 100000, 3, 2, 'louer', 'mensuel', 'niger', 'niamey', '97173230', '97173230', '227', 'online', 'Maison', '2023-08-18', 0, 'location/maison-a-louer-2000-niamey-niger-5-59'),
(60, 'virtualmarketing001@gmail.com', 'Aci 2000, Bamako', 'Nous vous proposons cet appartement magnifique meublé à louer Aci 2000 dans un endroit calme propre et sécurisé. Objet : Location appartement meublé Composition : 02 chambres, 01 salon, 02 toilettes, 01 cuisine moderne bien équipé, garage voiture , sécurisé assurée etc… NB: un endroit que vous allez apprécier Prix: 600.000f/ mois soit 30.000f/ nuitée ', 30000, 2, 2, 'louer', 'quotidienne', 'mali', 'bamako', '70672502', '70672502', '223', 'online', 'Appartement', '2023-08-18', 0, 'location/appartement-a-louer-aci-2000-bamako-mali-2-60'),
(61, 'virtualmarketing001@gmail.com', 'Tchimbamba, Bamako', 'Villa s3 mis en location mensuelle comportant :3 chambres à coucher Salon vaste Cuisine moderne équipée 2 salles d eau attenante Bach a eau suppresseur Climatisé entièrement Toilette visiteurs Prix du loyer 200.000fr hors charges Quartier tchimbamba', 200000, 3, 2, 'louer', 'mensuel', 'mali', 'bamako', '065765676', '065765676', '223', 'online', 'Villa', '2023-08-18', 0, 'location/villa-a-louer-tchimbamba-bamako-mali-2-61'),
(62, 'virtualmarketing001@gmail.com', 'Sebenicoro, Bamako', 'Nous vous proposons cet appartement chambre salon à louer Objet : location appartement meublé Composition : 01 chambre salon, toilette, cuisine très propre ! Prix : 20.000f/ jours soit 350.000f/ mois Lieu : sebenicoro BAMAKO ', 20000, 1, 1, 'louer', 'quotidienne', 'mali', 'bamako', '70672502', '70672502', '223', 'online', 'Appartement', '2023-08-18', 0, 'location/appartement-a-louer-sebenicoro-bamako-mali-2-62'),
(63, 'virtualmarketing001@gmail.com', 'ZERNY, Bamako', 'Location: Appartement Sépare tout neuf,il ya l eau et électricité disponible .Quartier:ZERNY(Terminus de Banankabougou). Composition:3 Chambre Salon,2 douchés interieur,dont 1 dans la chambre principale et l autre au couloir,Cuisiné moderné,Magasin,Garage. Prix:125000f/mois.', 125000, 3, 2, 'louer', 'quotidienne', 'mali', 'bamako', '75596719', '75596719', '223', 'online', 'Appartement', '2023-08-18', 0, 'location/appartement-a-louer-zerny-bamako-mali-2-63'),
(64, 'virtualmarketing001@gmail.com', 'Siracoro cité trésor, Bamako', 'Location des appartements séparés Quartier Siracoro cité trésor Composition : 2 chambres salon 2 douches , un magasin et une cuisine moderne Loyer mensuel : 100 000 Fcfa Infoline', 100000, 2, 2, 'louer', 'mensuel', 'mali', 'bamako', '74356459', '74356459', '223', 'online', 'Appartement', '2023-08-18', 0, 'location/appartement-a-louer-siracoro-cite-tresor-bamako-mali-2-64'),
(65, 'virtualmarketing001@gmail.com', 'Sotuba Aci, Bamako', 'Nous avons le plaisir de vous proposer cet appartement meublé très magnifique à louer dans un endroit calme propre et sécurisé.Objet : Location appartement meublé Lieu : Sotuba Aci Composition : 03 chambres, 01 salon, 02 toilettes, 01 cuisine moderne bien équipé, garage voiture, salle de gym ( sport) , haute standing ', 30000, 3, 2, 'louer', 'quotidienne', 'mali', 'bamako', '70672502', '70672502', '223', 'online', 'Appartement', '2023-08-18', 0, 'location/appartement-a-louer-sotuba-aci-bamako-mali-2-65'),
(66, 'virtualmarketing001@gmail.com', 'cité Tellem, Bamako', 'Location Villa base à la cité Tellem composé de : - 3chambres salon 2douches cuisine moderne 2 annexes garage toilette visiteurs ', 300000, 3, 2, 'louer', 'mensuel', 'mali', 'bamako', '74381682', '74381682', '223', 'online', 'Villa', '2023-08-18', 0, 'location/villa-a-louer-cite-tellem-bamako-mali-2-66'),
(67, 'virtualmarketing001@gmail.com', 'Sebenikoro, Bamako', 'Villa très propre à louer à sebenikoro, très accessible. Composée de 3 chambres salon cuisine cuisine, avec annexes.', 275000, 3, 1, 'louer', 'mensuel', 'mali', 'bamako', '68615656', '68615656', '223', 'online', 'Villa', '2023-08-18', 0, 'location/villa-a-louer-sebenikoro-bamako-mali-2-67'),
(68, 'virtualmarketing001@gmail.com', 'Magnabougou Corniche, Bamako', 'Appartement séparé disponible au Rez-de-chaussée situé à Magnabougou Corniche. Composition : 3 chambres ,Salon, 2 douche, cuisine moderne, 2 annexe, toilette visiteur.', 350000, 3, 2, 'louer', 'mensuel', 'mali', 'bamako', '74381682', '74381682', '223', 'online', 'Appartement', '2023-08-18', 0, 'location/appartement-a-louer-magnabougou-corniche-bamako-mali-2-68'),
(70, 'virtualmarketing001@gmail.com', 'COCODY RIVIERA, abidjan', 'VENTE Abidjan COCODY RIVIERA M BADON près de l ambassade de Chine.un DUPLEX 07 PIÈCES. -3 ch avec salle d eau à l étage avec 1 séjour. -1 ch au rez-de-chaussée avec 2 séjours. -1 annexe avec salle salle d eau. -1 WC visiteur. -une réserve -1 cuisine africaine -1 Cuisine européenne -1 Salle d eau service -1 salle à manger -1 garage 2 voitures -parcelle de 475 m2 Avec ACD.', 350000000, 3, 3, 'achat', '', 'cotedivoire', 'abidjan', '0143452380', '0143452380', '225', 'online', 'Maison', '2023-08-18', 0, 'vente/maison-a-vendre-cocody-riviera-abidjan-cotedivoire-2-70'),
(71, 'virtualmarketing001@gmail.com', 'Anyama, abidjan', '[ PROMOTION IMMOBILIÈRE ]Dans le grand Abidjan...🏠🏠 Située à Anyama précisément à Ebimpé non loin du stade olympique et du carrefour grand séminaire, LA CITE LES OLYMPES vous propose des villas de : 4 PIECES à 35.000.000 FCFA  sur 200 m² Dans une zone déjà habitée et en construction et accès très facile, Possibilité de paiement échelonné en faisant un apport initial de 30% à la réservation et le reliquat sur 2 ans, 📙 ACD , AGRÉMENT PROMOTEUR,PERMIS DE DE CONSTRUIRE DISPONIBLES. 🚨 Ne ratez pas cette belle opportunité d habiter dans le grand Abidjan.', 35000000, 2, 1, 'achat', '', 'cotedivoire', 'abidjan', '0505487383', '0505487383', '225', 'online', 'Maison', '2023-08-18', 0, 'vente/maison-a-vendre-anyama-abidjan-cotedivoire-2-71'),
(72, 'virtualmarketing001@gmail.com', 'cocody angré, abidjan', 'Très bel appartement de 3 pièces très bon standing et tout neuf, disponible en location à cocody angré zone nouveau chu, très facile d accès.Elle possède: * cour avant (moyenne) et arrière (plus grande) * grande cuisine + grande buanderie + chauffe-eau * Grand séjour avec spot * 2 grandes chambres autonomes + wc visiteur Loyer : 380mil Conditions : 5mois', 380000, 2, 1, 'louer', 'mensuel', 'cotedivoire', 'abidjan', '0707822390', '0707822390', '225', 'online', 'Appartement', '2023-08-18', 0, 'location/appartement-a-louer-cocody-angre-abidjan-cotedivoire-2-72'),
(73, 'virtualmarketing001@gmail.com', '2 PLATEAUX, abidjan', 'LOCATION_PENTHOUSE_AUX^2PLATEAUX Un Penthouse luxueux de 5 pièces est mis en location aux 2Plateaux 7em tranche 4chmabres autonomes, Toilette Visiteurs, De grande terrasses, Cuisine semi-équipée,Une vue panoramique sur Abidjan,Ascenseur, Groupe électrogène,Réserve d’eau, Parking interne et externe,Sécurisé h24/24.Loyer:1,5 millions ', 1500000, 4, 1, 'louer', 'mensuel', 'cotedivoire', 'abidjan', '0749709165', '0749709165', '225', 'online', 'Penthouse', '2023-08-18', 0, 'location/penthouse-a-louer-2-plateaux-abidjan-cotedivoire-2-73'),
(74, 'virtualmarketing001@gmail.com', 'Riviera 3, Bonoumin, abidjan', 'Résidences meublées de haut standing disponible Riviera 3, Bonoumin, près d’abdijan mall Appartement de 4pièces Prix: 140.000 CFA/nuit Chaque pièce dispose d un climatiseur et d une salle de bain privative. Vous aurez á votre disposition Netflix, Internet très haut débit et du cable TV. 3 Chambres - 3 lits - 4 douches - Espace de travail - Espace déjeuner avec machine Nespresso et capsules gratuites - Machine á laver - Cuisinière - Concièrgerie 24h/24 - Surveillance', 140000, 3, 4, 'louer', 'quotidienne', 'cotedivoire', 'abidjan', '0545579173', '0545579173', '225', 'online', 'Appartement', '2023-08-18', 0, 'location/appartement-a-louer-riviera-3-bonoumin-abidjan-cotedivoire-2-74'),
(75, 'virtualmarketing001@gmail.com', 'Cité Aralia, abidjan', '02 Deux Belles Villas en vente à 3 Min de China Mall et 10 min de l aéroport FHB dans une très belle cité viabilisée et habitée, la Cité Aralia. Bâtie sur une surface de 294,10 m²/Villa. Maisons très spacieuses et aérées avec chacune : - Des chambres autonomes - Une grande Toiture terrasse de 71m² - Un espace pour piscine et Jardin de 21,92 m² - Un garage Prix 75 000 000 Fcfa l unités ', 75000000, 2, 1, 'achat', '', 'cotedivoire', 'abidjan', '0707007674', '0707007674', '225', 'online', 'Villa', '2023-08-18', 0, 'vente/villa-a-vendre-cite-aralia-abidjan-cotedivoire-2-75'),
(76, 'virtualmarketing001@gmail.com', 'Riviera golf beverly hills, abidjan', 'RIVIERA GOLF BEVERLY HILLS Location d une superbe villa duplex de 4 chambres autonomes, 1 bureau, séjour,  salle à manger, cuisine spacieuse, grand jardin, belle piscine, parking 8 véhicules, guérite pour les vigiles. LOYER: 4 millions NB: Habitation exclusivement Visite sur rdv ferme ', 4000000, 4, 1, 'louer', 'mensuel', 'cotedivoire', 'abidjan', '0749709165', '0749709165', '225', 'online', 'Villa', '2023-08-18', 0, 'location/villa-a-louer-riviera-golf-beverly-hills-abidjan-cotedivoire-2-76'),
(77, 'virtualmarketing001@gmail.com', 'Bingerville laurier20, abidjan', 'LOCATION,D UNE JOLIE VILLA BASSE DE 4PIECES À BINGERVILLE LAURIER20 AVEC: UNE TERRASSE, COUR ARRIÈRE, BUANDERIE, TOUTES LES COMMODITÉS REQUISES. 2 CHAMBRES AUTONOMES 1 CHAMBRE COMMUNE AVEC TOILETTE VISITEURS LOYER MENSUEL 200.000FCFA CONDITIONS 5 MOIS', 200000, 3, 1, 'louer', 'mensuel', 'cotedivoire', 'abidjan', '0777995569', '0777995569', '225', 'online', 'Villa', '2023-08-18', 0, 'location/villa-a-louer-bingerville-laurier20-abidjan-cotedivoire-2-77'),
(78, 'virtualmarketing001@gmail.com', 'Riviera Faya, abidjan', '0789787720 / 0150868285 A Louer 2 pièces 2 douches Avec Cour Avant et Arrière Au Rez-de-chaussée Nouvelle Construction Loyer: 170.000fr Situé À Riviera Faya Après Cité Génie 2000 NB: une seule porte disponible vient avec ta caution. Conditions: 5 mois Visite: 5.000Fr', 170000, 2, 2, 'louer', 'mensuel', 'cotedivoire', 'abidjan', '0789787720', '0789787720', '225', 'online', 'Maison', '2023-08-18', 0, 'location/maison-a-louer-riviera-faya-abidjan-cotedivoire-2-78'),
(79, 'virtualmarketing001@gmail.com', 'Bingerville, abidjan', 'OPPORTUNITÉ À SAISIR À BINGERVILLE DERRIÈRE EMPT DANS LA CITÉ OPES 1 LOCATION D UNE VILLA BASSE DE 03 PIÈCES NOUVELLE CONSTRUCTION COMPOSÉE D UNE COUR ARRIÈRE  UNE COUR AVANT UN SALON SPACIEUX CHAMBRES AÉRÉES AVEC PLACARD STAFF UNE BUANDERIE  TOUTES LES CHAMBRES AUTONOMES  03 SALLES DE BAIN  LOYER : 200.000 F', 200000, 2, 3, 'louer', 'mensuel', 'cotedivoire', 'abidjan', '0707791308', '0707791308', '225', 'online', 'Villa', '2023-08-18', 0, 'location/villa-a-louer-bingerville-abidjan-cotedivoire-2-79'),
(80, 'virtualmarketing001@gmail.com', 'Sud foire, Dakar', 'Appartement F4 vide au 4ème étage📍Sud foire / Dakar, derrière la gendarmerie 🛏️ 3 chambres.🛋️ Salon confortable.🍽️ Cuisine équipée. 🌬️ Entièrement climatisé. L appartement est très propre et bien entretenu. 🔒 Une carte d accès est fournie pour assurer la sécurité et la tranquillité des résidents. 🌆Le quartier est calme et paisible, offrant une atmosphère agréable pour vivre. 💰 Loyer mensuel: 360.000 Fcfa Pour plus d’informations, nous contacter au: ☎️(221) 33 825 23 70 📞(221) 76 332 09 09 📞(221) 77 644 04 23 Par mail: 📩immotaissir@gmail.com Ou retrouvez-nous directement dans nos bureaux Point E, Avenue Birago Diop Rue 05 angle H.', 360000, 3, 1, 'louer', 'mensuel', 'senegal', 'dakar', '776440423', '776440423', '221', 'online', 'Appartement', '2023-08-18', 0, 'location/appartement-a-louer-sud-foire-dakar-senegal-2-80'),
(81, 'virtualmarketing001@gmail.com', 'Ouakam cite avion, Dakar', 'URGENT !!! URGENT !!! Il NE RESTE QU UN DERNIER APPARTEMENT NEUF A LOUER DANS LA MAISON POSSIBILITE COLLOCATION POUR ETUDIANT ETRANGER 3 CHAMBRES ; 3 SDB ; GRAND SALON ; 1 CUISINE ; QUARTIER : OUAKAM CITE AVION A 5MN DE LA ROUTE; 25MN du CENTRE VILLE DE DAKAR. LOCATION : 275.000/MOIS. CAUTION : 2 MOIS ; TEL : 77 176 80 93 (Mme MENDY) / 77 618 98 70 (Mme NGOM).', 275000, 3, 3, 'louer', 'mensuel', 'senegal', 'dakar', '771768093', '771768093', '221', 'online', 'Appartement', '2023-08-18', 0, 'location/appartement-a-louer-ouakam-cite-avion-dakar-senegal-2-81'),
(82, 'virtualmarketing001@gmail.com', 'Almadies, Dakar', '+221 78 280 09 45 Studio meublé climatisé standing aux Almadies disponibles à tous les niveaux Nuitée 30 000,  25000 Appartement meublé 2 chambres Nuitée 35000 , 40 000 +221 78 280 09 45', 30000, 2, 1, 'louer', 'quotidienne', 'senegal', 'dakar', '782800945', '782800945', '221', 'online', 'Appartement', '2023-08-18', 0, 'location/appartement-a-louer-almadies-dakar-senegal-4-82'),
(83, 'virtualmarketing001@gmail.com', 'Mamelles, Dakar', 'Chambre meublée aux Mamelles juste au terminus P7 15.000 la journée ou la nuitée Tel et whatsapp : 76.478.42.43 ☎️', 15000, 1, 1, 'louer', 'quotidienne', 'senegal', 'dakar', '764784243', '764784243', '221', 'online', 'Chambre', '2023-08-18', 0, 'location/chambre-a-louer-mamelles-dakar-senegal-3-83'),
(84, 'virtualmarketing001@gmail.com', 'Ouakam, Dakar', 'Location chambre meublée à ouakam Prix 8 000 CFA la nuitée. Contact 767402096', 8000, 1, 1, 'louer', 'quotidienne', 'senegal', 'dakar', '767402096', '767402096', '221', 'online', 'Chambre', '2023-08-18', 0, 'location/chambre-a-louer-ouakam-dakar-senegal-5-84'),
(85, 'virtualmarketing001@gmail.com', 'Almadies, Dakar', 'Superbe villa de 10 pièces réparties sur trois étages à louer dans le quartier prisé d\'Almadies 2. Le loyer s\'élève à 600 000 Fcfa. Cette propriété offre un cadre propice au confort et à l\'élégance.\n\nDotée de 07 chambres spacieuses pour des nuits sereines, la villa comprend également trois salons luxueux pour se détendre et accueillir vos invités. Les 09 toilettes modernes garantissent un confort optimal.\n\nLe garage double assure la sécurité de vos véhicules, tandis que la charmante cour avant invite à profiter de l\'espace extérieur. À l\'arrière, une cour paisible permet de se ressourcer et de se relaxer en toute tranquillité.\n\nPour obtenir de plus amples renseignements, veuillez nous contacter aux coordonnées suivantes :\n☎️(221) 33 825 23 70\n📞(221) 76 332 09 09\nPar courriel : 📩immotaissir@gmail.com\n\nVous pouvez également nous rendre visite directement à nos bureaux situés au Point E, Avenue Birago Diop, Rue 05 angle H. Votre satisfaction est notre priorité.', 600000, 7, 9, 'louer', 'mensuel', 'senegal', 'dakar', '763320909', '763320909', '221', 'online', 'Villa', '2023-08-18', 0, 'location/villa-a-louer-almadies-dakar-senegal-3-85'),
(86, 'virtualmarketing001@gmail.com', 'Ouakam, Dakar', 'Appartement meublé neuf à louer à Dakar, Sénégal.\nL\'appartement dispose de deux chambres, dont une chambre principale avec salle de bain climatisée et une chambre simple avec ventilateur.\nIl y a également un salon, une cuisine équipée, une toilette visiteur, un espace familial et un balcon.\nL\'appartement est situé dans un quartier calme et sécurisé, avec gardiennage 24h/24 et réservoirs d\'eau.\nLe prix de la nuitée est de 25 000 FCFA hors électricité, avec un minimum de 3 nuitées.\nLe prix mensuel est de 450 000 FCFA hors électricité.\nPour plus d\'informations ou pour réserver, veuillez contacter le propriétaire au +221781771390 (WhatsApp).', 25000, 2, 1, 'louer', 'quotidienne', 'senegal', 'dakar', '781771390', '781771390', '221', 'online', 'Appartement', '2023-08-18', 0, 'location/appartement-a-louer-ouakam-dakar-senegal-5-86'),
(87, 'virtualmarketing001@gmail.com', 'Yoff ocean, Dakar', 'Chambres meublées avec salle de bain disponibles à la location à Yoff Ocean, à quelques pas de la plage et de l\'aéroport.\nLes chambres sont propres et confortables, et elles sont équipées de tout ce dont vous avez besoin pour un séjour agréable, y compris une télévision, un réfrigérateur, et une connexion Wi-Fi.\nLe prix est de 10 000 FCFA par jour ou par nuit.\nPour plus d\'informations ou pour réserver, veuillez contacter le propriétaire au 773853810.', 10000, 2, 1, 'louer', 'quotidienne', 'senegal', 'dakar', '773853810', '773853810', '221', 'online', 'Chambre', '2023-08-18', 0, 'location/chambre-a-louer-yoff-ocean-dakar-senegal-2-87'),
(88, 'virtualmarketing001@gmail.com', 'Ouakam, Dakar', 'Duplex de 4 chambres avec cuisine américaine entièrement équipée, balcon, cours devant, sous-sol avec salon, terrasse et chambres avec salle de bain, gardiennage H24, suppresseur et réservoir d\'eau disponible à la location à Ouakam pour 1 200 000 FCFA par mois.', 1200000, 2, 1, 'louer', 'mensuel', 'senegal', 'dakar', '778734232', '778734232', '221', 'online', 'Appartement', '2023-08-18', 0, 'location/appartement-a-louer-ouakam-dakar-senegal-5-88'),
(89, 'virtualmarketing001@gmail.com', 'Ouakam, Dakar', 'Appartement de 3 chambres avec dressing, salon, cuisine équipée, balcon, toilette visiteur, gardiennage H24 et suppresseur disponible à la location à Ouakam pour 380 000 FCFA par mois.', 380000, 3, 2, 'louer', 'mensuel', 'senegal', 'dakar', '778734232', '778734232', '221', 'online', 'Appartement', '2023-08-18', 0, 'location/appartement-a-louer-ouakam-dakar-senegal-5-89'),
(90, 'virtualmarketing001@gmail.com', 'Mamelles, Dakar', 'Chambre meublée aux mamelles juste au terminus P7 15.000 la journée ou la nuitée.', 15000, 1, 1, 'louer', 'quotidienne', 'senegal', 'dakar', '764784243', '764784243', '221', 'online', 'Chambre', '2023-08-18', 0, 'location/chambre-a-louer-mamelles-dakar-senegal-3-90'),
(91, 'virtualmarketing001@gmail.com', 'Ouest Foire, Dakar', 'Venez découvrir nos Chambres meublées à louer la nuitée au niveau de ouest foire juste en face du mûr de l\'aéroport.', 10000, 1, 1, 'louer', 'quotidienne', 'senegal', 'dakar', '772360837', '772360837', '221', 'online', 'Chambre', '2023-08-18', 0, 'location/chambre-a-louer-ouest-foire-dakar-senegal-4-91'),
(92, 'virtualmarketing001@gmail.com', 'Ouakam, Dakar', 'Nous présentons des chambres meublées climatisées luxueuses et des studios meublés américains par jour et par nuit à Ouakam, Brioche Dorée. Les prix sont de 17 500 FCFA et 20 000 FCFA respectivement.', 17500, 1, 1, 'louer', 'quotidienne', 'senegal', 'dakar', '782800945', '782800945', '221', 'online', 'Chambre', '2023-08-18', 0, 'location/chambre-a-louer-ouakam-dakar-senegal-5-92'),
(93, '', 'Ouest foire, Dakar', 'Nous proposons une chambre meublée avec salle de bain à Ouest Foire, côté Keur Baboy après le marché Serigne Fallou. Le loyer est de 13 000 FCFA par mois. La chambre est équipée d\'une télévision, d\'une connexion Wi-Fi, d\'une climatisation et d\'une offre de jus.', 13000, 1, 1, 'louer', 'quotidienne', 'senegal', 'dakar', '781698658', '781698658', '221', 'online', 'Chambre', '2023-08-18', 0, 'location/chambre-a-louer-ouest-foire-dakar-senegal-4-93'),
(94, '', 'Ouakam, Dakar', 'Découvrez le confort abordable à Dakar avec notre chambre meublée située à Ouakam. Réservez dès aujourd\'hui pour 8 000 CFA la nuitée.', 8000, 1, 1, 'louer', 'quotidienne', 'senegal', 'dakar', '767402096', '767402096', '221', 'online', 'Chambre', '2023-09-05', 0, 'location/chambre-a-louer-ouakam-dakar-senegal-5-94'),
(95, '', 'Ouest foire, Dakar', 'Chambres meublées à Ouest Foire, côté Fédération sénégalaise, à partir de 10.000 FCFA. Situées dans un quartier calme et sécurisé, nos chambres sont entièrement équipées et confortables. Contactez-nous pour plus d\'informations.', 10000, 1, 1, 'louer', 'quotidienne', 'senegal', 'dakar', '773823641', '773823641', '221', 'online', 'Chambre', '2023-09-16', 0, 'location/chambre-a-louer-ouest-foire-dakar-senegal-4-95'),
(96, '', 'Ouakam, Dakar', 'Chambres meublées de qualité disponibles au terminus DDK 07, comprenant un lit pour 2 à 3 personnes, climatisation ou ventilateur, télévision intelligente, accès à Internet via WiFi, et utilisation de la cuisine. Les tarifs varient en fonction du type de chambre. Pour obtenir de plus amples informations, nous vous prions de bien vouloir nous contacter.', 20000, 1, 1, 'louer', 'quotidienne', 'senegal', 'dakar', '767470588', '767470588', '221', 'online', 'Chambre', '2023-10-03', 0, 'location/chambre-a-louer-ouakam-dakar-senegal-5-96'),
(97, '', 'Nord Foire, Dakar', 'Studio meublé à Nord Foire Situé en première position devant la route principale, ce studio meublé est entièrement climatisé (salon et chambre) et équipé de toutes les commodités nécessaires à un séjour confortable. Il dispose d\'un salon avec canapé, télévision et coin repas, d\'une chambre avec lit double, d\'une salle de bain avec douche et WC, et d\'une cuisine équipée. Le prix de la location est de 25 000 FCFA par jour, avec un minimum de 48 heures.', 25000, 1, 1, 'louer', 'quotidienne', 'senegal', 'dakar', '783720498', '783720498', '221', 'online', 'Studio', '2023-10-16', 0, 'location/studio-a-louer-nord-foire-dakar-senegal-2-97'),
(98, '', 'Ngor Almadies, Dakar', 'Appartement meublé de standing à Ngor Almadies, proche du stade, dans un immeuble sécurisé avec ascenseur. Salon, cuisine équipée, Wi-Fi, TV d\'Orange, gardiennage 24/7. Tarif mensuel de 30 000 FCFA par nuitée, électricité en sus. Disponible à partir de 48 heures. Réservez dès maintenant pour un séjour pratique à Dakar.', 30000, 1, 1, 'louer', 'quotidienne', 'senegal', 'dakar', '784326044', '784326044', '221', 'online', 'Appartement', '2023-10-18', 0, 'location/appartement-a-louer-ngor-almadies-dakar-senegal-2-98'),
(99, '', 'Cité Plage, Nouakchott', 'Studio et appartement meublés disponibles à Cité Plage. Location à 2 500 MRU par nuitée, 24h/24. Tarifs pour longs séjours négociables. Réservez dès maintenant pour une escapade agréable.', 2500, 1, 1, 'louer', 'quotidienne', 'mauritanie', 'nouakchott', '41843331', '41843331', '222', 'online', 'Appartement', '2023-10-18', 0, 'location/appartement-a-louer-cite-plage-nouakchott-mauritanie-4-99'),
(100, '', 'Cambérène 2, Dakar', 'Villa d\'Angle à Cambeuréne 2 : Villa de 154 m² en R+3 avec papiers en règle, bail en cours, et proximité de la mer. Composée de 3 chambres, salon, 3 toilettes, cuisine spacieuse, espace familial, chambre de palier, appartement double, nouvelle construction, et magasin. Emplacement idéal, villa d\'angle pour plus d\'intimité, appartements spacieux, proximité de la mer. Opportunité unique à ne pas manquer !', 210000000, 3, 3, 'achat', '', 'senegal', 'dakar', '776612093', '776612093', '221', 'online', 'villa', '2023-11-08', 0, 'vente/villa-a-vendre-camberene-2-dakar-senegal-2-100'),
(101, '', 'Almadies, dakar', 'À louer : Appartement de trois chambres avec salon, situé dans le quartier des Almadies, derrière Philippe Morris et avant la Zone de Recasement, à la cité Socabeg.\r\n\r\nCette propriété se trouve dans un immeuble doté d\'un ascenseur, d\'une salle d\'attente dans le hall d\'entrée, ainsi que d\'un poste de sécurité et d\'une conciergerie pour garantir un environnement sécurisé.\r\n\r\nChaque chambre bénéficie de sa propre salle de bain, en plus des toilettes visiteurs. De plus, la cuisine est équipée de placards de rangement pour une organisation optimale.\r\n\r\nIdéalement situé à seulement 5 minutes de l\'école Bilingue Américaine, ce bien est disponible à la location pour un loyer mensuel de 850 000 francs CFA.\r\n\r\nPour toute information supplémentaire ou pour planifier une visite, veuillez me contacter', 850000, 3, 4, 'louer', 'mensuel', 'senegal', 'dakar', '783001717', '783001717', '221', 'online', 'Appartement', '2023-11-09', 0, 'location/appartement-a-louer-almadies-dakar-senegal-4-101'),
(102, '', 'Almadies, dakar', 'Bonjour,\r\n\r\nJe mets en location des appartements de type F3 et F4 au Virage, à seulement 5 minutes de la plage, du côté de la Brioche Dorée, dans un immeuble de six étages (R+6) avec ascenseur et groupe électrogène.\r\n\r\nLes caractéristiques des appartements sont les suivantes :\r\n\r\nAppartements de type F3 (deux chambres et un salon) et F4 (trois chambres et un salon).\r\nChaque chambre est équipée d\'un climatiseur et d\'une salle de bain avec chauffe-eau. De plus, il y a des toilettes pour les visiteurs.\r\nLa cuisine est très bien équipée avec un grand réfrigérateur, un micro-ondes, une cuisinière moderne avec four, et un aspirateur mural, ainsi que des accessoires.\r\nIl existe également une buanderie prévue pour l\'installation d\'une machine à laver.\r\n\r\nLe loyer mensuel pour les appartements de type F4 est de 850 000 francs, tandis que celui des appartements de type F3 est de 650 000 francs.\r\n\r\nPour de plus amples informations ou pour organiser une visite, n\'hésitez pas à me contacter.\r\n\r\nCordialement,', 650000, 3, 4, 'louer', 'mensuel', 'senegal', 'dakar', '783001717', '783001717', '221', 'online', 'Appartement', '2023-11-09', 0, 'location/appartement-a-louer-almadies-dakar-senegal-4-102'),
(103, '', 'Almadies, dakar', 'Bonjour,\r\n\r\nNous mettons en location une villa d\'exception offrant une piscine, une vue panoramique sur l\'Océan Atlantique, ainsi qu\'un magnifique jardin. Cette propriété est idéalement située sur la Corniche Mamelles Ouakam.\r\n\r\nLes caractéristiques de cette villa sont les suivantes :\r\n\r\n4 chambres spacieuses avec salon\r\n2 cuisines, dont une de style américain et une autre de style africain\r\nUn studio indépendant prévu pour le personnel\r\nCette villa est disponible à la location au tarif de 2 000 000 francs par mois.\r\n\r\nPour toute information complémentaire ou pour organiser une visite, veuillez contacter la référence ThiaL Agence 🏩🏩🏩.\r\n\r\nProfitez de cette occasion unique de vivre dans un cadre exceptionnel avec une vue imprenable sur la mer.\r\n\r\nCordialement,', 2000000, 4, 2, 'louer', 'mensuel', 'senegal', 'dakar', '783001717', '783001717', '221', 'online', 'Villa', '2023-11-09', 0, 'location/villa-a-louer-almadies-dakar-senegal-3-103'),
(104, '', 'Boudiouck, saint louis', 'Deux chambres simples, situées dans un tout nouvel appartement à Saint-Louis Boudiouck, à proximité de l\'Université Gaston Berger (UGB), sont actuellement disponibles à la location. Voici les détails des chambres :\r\n\r\n1. Chambre Simple avec Balcon :\r\n   - Loyer mensuel : 40 000 francs CFA\r\n   - Possibilité d\'installation d\'un climatiseur neuf, qui sera proposé en location séparée à 30 000 francs par mois (électricité non incluse).\r\n   \r\n2. Salon Transformé en Chambre Simple :\r\n   - Loyer mensuel : 50 000 francs CFA\r\n   - Le plafond de cette chambre émet des couleurs époustouflantes, et elle dispose de 3 fenêtres d\'aération.\r\n   - Possibilité d\'installation d\'un climatiseur neuf, offert en location séparée à 30 000 francs par mois (électricité non incluse).\r\n   \r\nPour les deux chambres, il est également possible de les équiper avec un lit, un climatiseur, une télévision, et une armoire. Dans ce cas, le loyer de la chambre transformée en salon est de 90 000 francs par mois, et la chambre avec balcon est de 80 000 francs par mois.\r\n\r\nLes visites sont disponibles uniquement les samedis à partir de 18h et les dimanches. Des photos sont disponibles pour une meilleure visualisation.\r\n\r\nConditions : Un dépôt de garantie équivalent à deux mois de loyer est requis, quelle que soit l\'option que vous choisissez.\r\n\r\nPour plus d\'informations ou pour planifier une visite, veuillez nous contacter. Nous serions ravis de vous montrer ces chambres.\"\r\n\r\nCordialement', 40000, 1, 1, 'louer', 'mensuel', 'senegal', 'saint louis', '772188130', '772188130', '221', 'online', 'Chambre', '2023-11-09', 0, 'location/chambre-a-louer-boudiouck-saint-louis-senegal-2-104'),
(105, '', 'nouakchott, nouakchott', 'À louer : Une spacieuse villa de style canadien, neuve et élégante, avec 5 chambres, 4 salles de bains, 2 cuisines entièrement équipées, 2 salons (dont un salon-séjour ouvert), un walk-in closet dans la chambre principale, et une terrasse aménagée. Le loyer mensuel est de 85 000 MRU. Cette propriété offre un espace de vie luxueux et fonctionnel, avec une vue depuis le grand balcon de la chambre principale. Pour plus d\'informations et pour planifier une visite, veuillez nous contacter. Cette villa de prestige est une opportunité rare sur le marché de la location.\r\n', 85000, 5, 4, 'louer', 'mensuel', 'mauritanie', 'nouakchott', '43455924', '43455924', '222', 'online', 'Villa', '2023-11-09', 0, 'location/villa-a-louer--nouakchott-mauritanie-2-105'),
(106, '', 'Tevragh Zeina, nouakchott', 'Auberge Café Tunisie à Tavregh Zeina, Nouakchott...\r\n\r\nChambre Individuelle à partir de 800 MRU (avec petit-déjeuner gratuit et climatisation)\r\nService de transfert de l\'aéroport jusqu\'à l\'auberge pour 1000 MRU, offert gratuitement pour un séjour de plus de 7 jours.\r\n\r\nBienvenue dans notre charmante auberge. Profitez d\'un séjour agréable dans nos chambres individuelles, toutes équipées de la climatisation, avec un petit-déjeuner gratuit inclus.Nous sommes impatients de vous accueillir.\r\n\r\n', 800, 1, 1, 'louer', 'quotidienne', 'mauritanie', 'nouakchott', '32142205', '32142205', '222', 'online', 'Chambre', '2023-11-09', 0, 'location/chambre-a-louer-tevragh-zeina-nouakchott-mauritanie-2-106'),
(107, '', 'Almadies, dakar', 'Ce magnifique studio de 25 m² meublé est situé au Almadies, à proximité de toutes les commodités. Il se trouve dans un immeuble calme et sécurisé, avec un gardiennage 24h/24.\r\n\r\nLe studio est composé d\'un salon, d\'une cuisine équipée, d\'une connexion Wi-Fi et d`\'une télévision Orange.\r\n\r\nIl est disponible à la location au mois, au prix de 30 000 FCFA/nuitée, hors électricité.', 30000, 1, 1, 'louer', 'quotidienne', 'senegal', 'dakar', '771928870', '771928870', '221', 'online', 'Studio', '2023-11-13', 0, 'location/studio-a-louer-almadies-dakar-senegal-2-107'),
(108, '', 'Sacré Coeur, dakar', 'Ce bel appartement meublé est situé au Sacré-Cœur, un quartier central et animé de Dakar. Il est à proximité de toutes les commodités, notamment des restaurants, des bars, des magasins et des transports en commun.', 25000, 1, 1, 'louer', 'quotidienne', 'senegal', 'dakar', '776440033', '776440033', '221', 'online', 'Appartement', '2023-11-13', 0, 'location/appartement-a-louer-sacre-coeur-dakar-senegal-2-108');
INSERT INTO `listings_test` (`id`, `email`, `adresse`, `description`, `prix`, `chambre`, `sallebain`, `typeplan`, `typesejour`, `pays`, `ville`, `whatsapp`, `telephone`, `indicatif_whatsapp`, `statut`, `typeBien`, `date`, `superficie`, `url`) VALUES
(109, '', 'Scat Urbam, dakar', 'Ce bel appartement meublé de 3 chambres est situé au Scat Urbam, un quartier résidentiel et calme de Dakar. Il est à proximité de toutes les commodités, notamment des écoles, des hôpitaux, des restaurants et des transports en commun.\r\n\r\nL\'appartement est composé de 3 chambres, d\'un salon, d\'une cuisine équipée et de 2 salles de bain. Il est entièrement meublé et équipé, avec tout le nécessaire pour un séjour confortable.\r\n\r\nL\'appartement est disponible à la location à partir de 4 jours, au prix de 30 000 FCFA/jour, hors électricité.\r\n\r\n', 30000, 3, 2, 'louer', 'quotidienne', 'senegal', 'dakar', '772148486', '772148486', '221', 'online', 'Appartement', '2023-11-13', 0, 'location/appartement-a-louer-scat-urbam-dakar-senegal-2-109'),
(110, '', 'Lemba Salongo, Kinshasa', 'Ce magnifique appartement de deux chambres, un salon, une cuisine et deux salles de bain est situé au premier niveau d\'un immeuble neuf et luxueux situé sur l\'avenue Paroisse à Lemba Salongo, à proximité de l\'arrêt Paroisse.\r\n\r\nL\'appartement est entièrement meublé et équipé, et dispose de toutes les commodités nécessaires pour un confort optimal. Il est climatisé, dispose d\'une connexion Wi-Fi gratuite, d\'une télévision par satellite, d\'un lave-linge et d\'un sèche-linge.\r\n\r\nLoyer\r\n\r\nLe loyer mensuel est de 350 dollars américains 700 000 FC, et le dépôt de garantie est de 5 mois de loyer, plus un mois de loyer payable à l\'avance.\r\n\r\nDisponibilité\r\n\r\nL\'appartement est immédiatement disponible.', 700000, 2, 2, 'louer', 'mensuel', 'congo', 'Kinshasa', '813789294', '813789294', '243', 'online', 'Appartement', '2023-11-13', 0, 'location/appartement-a-louer-lemba-salongo-kinshasa-congo-3-110'),
(111, '', 'Lemba Salongo, Kinshasa', 'Ce magnifique appartement de 3 chambres, un salon avec salle à manger, une cuisine équipée, 2 salles de bain et une toilette visiteurs est situé dans un immeuble de standing à Gombe, à proximité du Pullman Hôtel.\r\n\r\nL\'appartement est entièrement meublé et équipé, et dispose de toutes les commodités nécessaires pour un confort optimal. Il est climatisé, dispose d\'une connexion Wi-Fi gratuite, d\'une télévision par satellite, d\'un lave-linge et d\'un sèche-linge.\r\n\r\nL\'appartement dispose également d\'un jardin privé avec une piscine, d\'un groupe électrogène pour assurer l\'électricité en cas de coupure, et d\'un parking sécurisé.\r\n\r\nLe loyer mensuel est de 3 000 dollars américains, et le dépôt de garantie est de 3 mois de loyer, plus un mois de loyer payable à l\'avance.', 6000000, 3, 2, 'louer', 'mensuel', 'congo', 'Kinshasa', '813789294', '813789294', '243', 'online', 'Appartement', '2023-11-13', 0, 'location/appartement-a-louer-lemba-salongo-kinshasa-congo-3-111'),
(112, '', 'Arafat, Nouakchott', 'Cette maison neuve est située à Arafat, à proximité des commodités et des transports publics. Elle est idéale pour une famille ou un groupe d\'amis.\r\nLa maison a une superficie de 180 m² et comprend : Un hall d\'entrée, Trois chambres à coucher, Un garage, Un salon, Deux cuisines, Deux salles de bain,\r\nLa maison est entièrement meublée et équipée, et dispose de toutes les commodités nécessaires pour un confort optimal.\r\nLe prix de vente est de 18 millions de FCFA.', 1400000, 3, 2, 'achat', '', 'mauritanie', 'nouakchott', '30434834', '30434834', '222', 'online', 'Maison', '2023-11-15', 0, 'vente/maison-a-vendre-arafat-nouakchott-mauritanie-2-112'),
(124, '', 'Ouest Foire, dakar', 'Ce studio meublé est situé à Ouest Foire, un quartier dynamique et bien desservi de Dakar. Il se trouve à proximité de toutes les commodités, notamment des commerces, des restaurants, des transports en commun et des établissements scolaires et universitaires.\r\n\r\nL\'immeuble:\r\n\r\nLe studio est situé dans un immeuble calme et sécurisé, avec gardiennage 24h/24. L\'immeuble dispose également d\'un ascenseur.\r\n\r\nLe studio:\r\n\r\nLe studio est entièrement meublé et équipé. Il comprend :\r\n\r\nUn salon confortable avec un canapé, une télévision et une table basse\r\nUne cuisine équipée avec un réfrigérateur, une plaque de cuisson, un four, une hotte, une machine à laver et un micro-ondes\r\nUne salle de bain.\r\n\r\nTarifs:\r\n\r\nLe studio est disponible à la location mensuelle ou à la nuitée.\r\n\r\nTarif nuitée : 25 000 FCFA (hors électricité)', 25000, 1, 1, 'louer', 'quotidienne', 'senegal', 'dakar', '771928870', '771928870', '221', 'online', 'Studio', '2023-11-20', 0, 'location/studio-a-louer-ouest-foire-dakar-senegal-2-124'),
(129, '', 'Ouest Foire,Dakar', 'Situé à OUEST FOIRE, ce spacieux appartement de type F3 est disponible à la location au rez-de-chaussée.\r\n\r\nComposition :\r\n\r\n2 Chambres\r\n1 Salle de bain\r\n1 Salon\r\n1 Cuisine\r\n1 Toilette\r\n1 Patio\r\nService de gardiennage', 250000, 2, 1, 'louer', 'mensuel', 'senegal', 'dakar', '704954979', '704954979', '221', 'online', 'Appartement', '2023-12-30', 0, 'location/appartement-a-louer-ouest-foire-dakar-senegal-2-129'),
(134, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 300 mètres carrés à Saly\r\nSise à Saly Carrefour\r\nPapier délibération\r\nEau et électricité disponibles \r\nQuartier calme et habitable \r\nBien placé et accessible\r\nPrès de tous les commerces et services\r\nCentre de Saly à 12 minutes en voiture\r\nPéage à 15 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers et à usage\r\nd\'habitations', 15000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-01-05', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-134'),
(135, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 300 mètres carrés à Saly\r\nSise à Saly Diambars\r\nPapier délibération\r\nDerrière Institut Diambars\r\nEau et électricité disponible\r\nQuartier résidentiel et calme\r\nBien placé, accessible et habitable\r\nCommerces et commodités tout près\r\nCentre de Saly à 12 minutes en voiture\r\nPéage à 15 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers', 22000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-01-05', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-135'),
(143, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 350 mètres carrés à Saly\r\nSise à Saly Diambars\r\nDerrière l\'Institut Diambars\r\nPapier délibération\r\nQuartier calme et résidentiel\r\nBien placé et accessible \r\nEau, électricité et internet disponible\r\nPrès de tous les commerces\r\nCentre de Saly à 12 minutes en voiture\r\nPéage à 15 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers et à usage d\'habitations', 20000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-01-08', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-143'),
(144, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 300 mètres carrés à Malicounda\r\nSise à Malicounda Ngogome \r\nPapier délibération\r\nEn angle de rue \r\nÀ 300 mètres du péage\r\nQuartier calme et habitable\r\nZone très prisé et en plein expansion\r\nSortie péage à 7 minutes\r\nAéroport AIBD à 30 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers', 2500000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-01-08', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-144'),
(145, '', 'Médina, Dakar', 'CHAMBRE MEUBLÉE  À DAKAR\r\n\r\nNous mettons en location de très belles chambres meublé toutes équipée. \r\n\r\nSituée à la Médina vers venisia non loin du rond point Sahm dans un environnement calme et sécurisé. \r\n\r\nPas loin des universités et du centre ville. \r\n\r\nPrix: 15.000/jour \r\nLocation mensuelle : 360.000/mois\r\n\r\nNB: Location à partir de 3 jours', 15000, 1, 1, 'louer', 'quotidienne', 'senegal', 'dakar', '765254823', '765254823', '221', 'online', 'Chambre', '2024-01-11', 0, 'location/chambre-a-louer-medina-dakar-senegal-2-145'),
(146, '', 'Liberté 6 Extension, Dakar', 'Chambre meublée bien équipée à louer par mois disponible \r\nLiberté 6extension au deuxième étage \r\nAvec toutes les commodités à 120 000 par mois \r\nContact : +221 78 280 09 45', 120000, 1, 1, 'louer', 'mensuel', 'senegal', 'dakar', '782800945', '782800945', '221', 'online', 'Chambre', '2024-01-11', 0, 'location/chambre-a-louer-liberte-6-extension-dakar-senegal-2-146'),
(147, '', 'Ngor, Dakar', 'APPARTEMENT MEUBLÉ A LOUER AU VIRAGE \r\n\r\nAppartement meublé lumineux de 3 chambres salon disponible à N’gor virage pour vos séjours sur Dakar. Il se trouve dans un immeuble au 4e Etage sans ascenseur et est situé à 200 m de l’océan( plage du virage) et 150 m de la route principale Ngor virage - Almadies.\r\n\r\nLe prix est de 45.000f / jour\r\n\r\nPrix pour long séjour :\r\n750.000f/ mois  \r\n2 mois de caution', 45000, 3, 1, 'louer', 'quotidienne', 'senegal', 'dakar', '775555570', '775555570', '221', 'online', 'Appartement ', '2024-01-11', 0, 'location/appartement -a-louer-ngor-dakar-senegal-2-147'),
(148, '', 'Ngor Almadies, Dakar', 'APPARTEMENT MEUBLÉ À DAKAR\r\n\r\nPour vos séjour à Dakar \r\nNous mettons en location un appartement meublé de 2 chambres salon tout équipé à Ngor-Almadies dans un environnement calme et sécurisé. \r\n\r\nPrix :30.000/jour \r\n\r\nPossibilité de louer par mois ', 30000, 2, 1, 'louer', 'quotidienne', 'senegal', 'dakar', '765254823', '765254823', '221', 'online', 'Appartement ', '2024-01-11', 0, 'location/appartement -a-louer-ngor-almadies-dakar-senegal-2-148'),
(149, '', 'Almadies, Dakar', 'APPARTEMENT F4 A LOUER\r\nSITUÉ : 📍 AUX ALMADIES 🇸🇳 DAKAR\r\nCÔTÉ SUPÉR MARCHÉ CASINO\r\n\r\ncomposé 3 chambres salon cuisine 2 toilette, \r\n2 balcon, niveau 3e étage ,sans ascenseur, suppresseur \r\nréservoir d\'eau, gardiennage 24 24,\r\nlieu très calme sécuriser, accessible\r\n\r\nPrix location : 450.000 frs\r\n\r\nContactez nous au : +221 78 382 32 20⁩ \r\nmail : tdsb2020@gmail.com\r\n\r\n', 450000, 3, 2, 'louer', 'mensuel', 'senegal', 'dakar', '783823220', '783823220', '221', 'online', 'Appartement ', '2024-01-11', 0, 'location/appartement -a-louer-almadies-dakar-senegal-2-149'),
(150, '', 'Tevragh zeina', 'Appartement meublé à louer dans le quartier de tavragh zeina soucouc\r\nIl se compose :\r\n\r\nd’une chambre à coucher (climatisé e) avec une salle de bain \r\nUn salon climatisé) et un hall\r\nUne salle de bain publique \r\nCuisine \r\nUn garage Mautorisé commande à distance \r\n\r\nLe prix \r\n20.000 par jour\r\n360.000 par mois', 2000, 1, 1, 'louer', 'mensuel', 'mauritanie', 'nouakchott', '36142223', '36142223', '222', 'online', 'Appartement ', '2024-01-11', 0, 'location/appartement -a-louer-tevragh-zeina-nouakchott-mauritanie-2-150'),
(151, '', 'Sahraoui, Nouakchott ', 'Appartements\r\n •Classification : Appartements de première classe\r\n •⏏️Type : Appartements familiaux S2 pour le repos uniquement\r\n •🛋️État du meuble : neuf\r\n •📍Lieu : Nouakchott, Sahraoui\r\n\r\n 🏠 :\r\n Chambre avec salle de bain en suite + chambre pour une personne + salon européen + salon + cuisine entièrement équipée + salle de bain publique pour invités\r\n\r\n Prestations de service:\r\n Ouvrier de nettoyage✅\r\n Climatisation✅\r\n Parking ✅\r\n Internet ✅\r\n\r\n -24h : 25 000 MRO\r\n\r\n -Mois : 500 000 de MRO\r\n\r\n ', 25000, 1, 1, 'louer', 'quotidienne', 'mauritanie ', 'nouakchott ', '36142223', '36142223', '222', 'online', 'Appartement ', '2024-01-11', 0, 'location/appartement -a-louer-sahraoui-nouakchott--mauritanie--2-151'),
(152, '', 'Yopougon maroc tiken jah, Abdijan', 'Résidence meublée\r\nStudio \r\nSituée à Yopougon Maroc Tiken Jah\r\nImmeuble calme et très sécurisé \r\nTrès beau cadre avec tous les équipements tels:\r\n- Réfrigérateur \r\n- Cuisinière \r\n- Micro Onde \r\n- Mixeur \r\n- Ustensiles de cuisine \r\n- Climatiseur \r\n- Canal+\r\nPrix : 15.000 francs \r\nN’hésitez pas à me contacter', 15000, 1, 1, 'louer', 'quotidienne', 'cotedivoire', 'abdijan', '0747022761', '0747022761', '225', 'online', 'Appartement ', '2024-01-11', 0, 'location/appartement -a-louer-yopougon-maroc-tiken-jah-abdijan-cotedivoire-2-152'),
(153, '', 'Yopougon maroc pretoci, Abdijan', 'DISPONIBLE DÈS MAINTENANT STUDIO MEUBLÉE , sis a Yopougon Maroc Petroci , dans un immeuble .\r\n\r\nSécurisé\r\nClimatisation\r\nTv,canal+ \r\n\r\nCuisine super équipée\r\nGRAND  balcon aménagé \r\n\r\nPrix: 20.000 Fcfa/ jour \r\npossibilité de remise pour les longs séjours avec des cadeaux inclus … \r\n\r\n‪+2250749483345 Whatsapp \r\n0759639761 appel\r\n#maison\r\n#residence\r\n#meuble', 20000, 1, 1, 'louer', 'quotidienne', 'cotedivoire', 'abdijan', '0749483345', '0749483345', '225', 'online', 'Studio', '2024-01-11', 0, 'location/studio-a-louer-yopougon-maroc-pretoci-abdijan-cotedivoire-2-153'),
(154, '', 'Lemba Camp Riche, Kinshasa', 'VOUS QUI AIMERIEZ VIVRE  À LEMBA CAMP-RICHE\r\n\r\nCONTACTER L\'AGENCE TIC TAC IMMO\r\nPOUR PLUS D\'INFO (+243 898281181)\r\n\r\nL\'AGENCE TIC TAC IMMO MET A VOTRE DISPOSITION UN MAGNIFIQUE APPARTEMENT  CLIMATISÉ À LEMBA CAMP-RICHE À 2 MIN À PIEDS DE LA ROUTE BY PASS  MISE EN LOCATION \r\n\r\nREF: ALLIANCE FRANCO\r\n\r\nCOMPOSITION :\r\n\r\n- 3 CHAMBRES\r\n- SALON \r\n- CUISINE ÉQUIPÉ\r\n- SALLE DE BAIN + TOILETTE VISITEUR\r\n\r\nLOYER : 650$ \r\n\r\nGARANTIE : 5+1 c.a.d 3mois de garantie + 2mois de loyer anticipative \r\n\r\nNB: LA MAISON EST VIDE.', 1750000, 3, 1, 'louer', 'mensuel', 'congo', 'kinshasa', '898281181', '898281181', '243', 'online', 'Appartement', '2024-01-11', 0, 'location/appartement-a-louer-lemba-camp-riche-kinshasa-congo-3-154'),
(155, '', 'Lemba Camp Riche, Kinshasa', 'VOUS QUI SOUHAITEZ VIVRE DANS LE LUXE\r\n\r\nCONTACTER L\'AGENCE TIC TAC IMMO\r\nPOUR PLUS D\'INFO(+243 898281181)\r\n\r\nL\'AGENCE TIC TAC MET À VOTRE DISPOSITION UN MAGNIFIQUE APPARTEMENT MEUBLÉ  ENTIÈREMENT CLIMATISÉ  MISE EN LOCATION À LEMBA CAMP-RICHE À 3MIN DE LA ROUTE BY PASS \r\n\r\nCOMPOSITION :\r\n\r\n- UNE CHAMBRE\r\n- SALON\r\n- SALLE À MANGER\r\n- CUISINE ÉQUIPÉE \r\n- SALLE DE BAIN\r\n\r\nPARKING : DISPONIBLE\r\n\r\nLOYER : 50$ PAR JOUR\r\n\r\nNB: FRAIS D\'AGENCE 25% DU MONTANT PRÉVUS  PAR LE CLIENT', 135000, 1, 1, 'louer', 'quotidienne', 'congo', 'kinshasa', '898281181', '898281181', '243', 'online', 'Appartement', '2024-01-11', 0, 'location/appartement-a-louer-lemba-camp-riche-kinshasa-congo-3-155'),
(156, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 400 mètres carrés à Saly\r\nSise à Saly Golf \r\nDerrière Golf de Saly \r\nPapier Titre foncier individuel\r\nQuartier calme et résidentiel\r\nTrès bien placé et accessible\r\nPrès de tous les commodités\r\nCentre de Saly à 10 minutes\r\nDakar à 45 minutes\r\nAéroport AIBD à 30 minutes\r\nBon pour projets immobiliers', 30000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-01-12', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-156'),
(157, '', 'Cité Batrain, Dakar', 'Appartement meublé F3 (2chambre salon 2 douches cuisine)\r\nDAKAR CITÉ BATRAIN vers Auchan mermoz \r\nWifi,\r\nIPTV, \r\nChauf eau électrique \r\ntoutes les pièces sont \r\nclimatisées \r\nUne ménagère qui passe 3 fois par semaine \r\n\r\nnuitée : 35.000fr \r\nÀ partir de 7 nuitée 30.000 \r\nLe mois 750.000 \r\nÀ partir de 2 mois 600.000\r\n\r\nPs: hors électricité\r\nMin 3 nuitée \r\nTel 00221772905579 (appel et whatsap)', 35000, 2, 2, 'louer', 'quotidienne', 'senegal', 'dakar', '772905579', '772905579', '221', 'online', 'Appartement ', '2024-01-12', 0, 'location/appartement -a-louer-cite-batrain-dakar-senegal-2-157'),
(158, '', 'Cité Batrain, Dakar', '🔴Appartement meublé DAKAR ( SÉNÉGAL 🇸🇳)\r\n\r\n📍 appartement Neuf \r\n\r\n👉 Deux chambres \r\n    🛏️une chambre salle de bain et chauffe-eau climatisée \r\n    🛏️ Une chambre simple ventilateur \r\n👉 salon climatisée \r\n👉cuisine équipée\r\n👉 toilette visiteur \r\n👉Espace familiale\r\n👉 balcon\r\n\r\n✅COMMODITÉS:RÉSERVOIRS ET GARDIENNAGE 24H24. \r\n\r\n✅nuitée : 25.000fr hors électricité\r\n                  \r\n\r\n⛔minimum : 3 nuitées réduction à partir d’une semaine \r\n\r\n👉 mensuel : 500.000fr hors électricité\r\n\r\n☎️Contact : +221781771390( Whatsapp)\r\n\r\nNB :Disponible à partir du 7 janvier seulement sur réservation', 25000, 2, 2, 'louer', 'quotidienne', 'senegal', 'dakar', '781771390', '781771390', '221', 'online', 'Appartement', '2024-01-12', 0, 'location/appartement-a-louer-cite-batrain-dakar-senegal-2-158'),
(159, '', 'Yopougon Maroc, Abidjan', 'Nouvelle residence meublé disponible à \r\n\r\nYOPOUGON MAROC Mosque  à proximité du \r\n\r\nsuper marché Éléphant blanc . \r\n\r\nStudio 15.000f / Jour \r\n\r\nChambre salon /20.000\r\n\r\nTel & What : 07 47 46 71 13', 15000, 1, 1, 'louer', 'quotidienne', 'cotedivoire', 'abidjan', '0747467113', '0747467113', '225', 'online', 'Studio', '2024-01-12', 0, 'location/studio-a-louer-yopougon-maroc-abidjan-cotedivoire-2-159'),
(160, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 800 mètres carrés à Saly\r\nSise à Saly Golf\r\nDerrière le Golfe de Saly \r\nPapier Titre foncier individuel\r\nViabilisé eau et électricité disponible\r\nQuartier calme et résidentiel\r\nBien situé et accessible\r\nCommerces et services aux environs\r\nCentre de Saly à 10 minutes\r\nDakar à 45 minutes\r\nAéroport AIBD à 30 minutes\r\nBon pour projets immobiliers', 60000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-01-15', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-160'),
(161, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 300 mètres carrés à Saly\r\nSise à Saly Golf \r\nDerrière le Golfe de Saly \r\nPapier Titre foncier individuel\r\nViabilisé ,eau et électricité disponible\r\nQuartier calme et résidentiel\r\nBien placé et accessible\r\nServices et commerces à proximité\r\nCentre de Saly à 10 minutes en voiture\r\nDakar à 45 minutes\r\nAéroport AIBD à 30 minutes\r\nAdéquat pour projets immobiliers', 25000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-01-15', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-161'),
(162, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 300 mètres carrés à Saly\r\nSise à Saly Carrefour\r\nPapier délibération \r\nEn face l\'Institut René Merceron\r\nPremière position de la route\r\nEau, électricité et internet disponible \r\nTrès bien placé, accessible et positionné\r\nPrès de tous les commerces et services\r\nCentre de Saly à 12 minutes en voiture\r\nSortie péage à 15 minutes \r\nDakar à 45 minutes \r\nAéroport AIBD à 30\r\nBon pour projets immobiliers et à usage d\'habitations', 35000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-01-15', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-162'),
(163, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 1500 mètres carrés à Saly\r\nSise à Saly Diambars\r\nPapier Titre foncier Individuel\r\nQuartier calme et résidentiel\r\nZone très prisé et habitable\r\nEau, électricité et internet disponible\r\nCommerces et services aux environs\r\nCentre de Saly à 10 minutes en voiture\r\nMbour Centre à 15 minutes\r\nSortie péage à 12 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 100000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-01-17', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-163'),
(164, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 600 mètres carrés à Saly\r\nSise à Saly Vélinguara\r\nPapier délibération\r\nEn angle de rue\r\nEau, électricité et internet disponible\r\nTres bien placé et accessible\r\nPrès de tous les commerces et services\r\nCentre de Saly à 10 minutes en voiture\r\nSortie péage à 12 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers et à usage d\'habitations', 20000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-01-18', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-164'),
(165, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 600 mètres carrés à Saly\r\nSise à Saly Vélinguara\r\nPapier délibération\r\nEn angle de rue\r\nEau, électricité et internet disponible\r\nTres bien placé et accessible\r\nPrès de tous les commerces et services\r\nCentre de Saly à 10 minutes en voiture\r\nSortie péage à 12 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers et à usage d\'habitations', 20000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-01-18', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-165'),
(166, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 300 mètres carrés à Saly\r\nSise à Saly Doutté \r\nDerrière Champ de Ferdinand Coly\r\nPrès rond-point Keur Balla \r\nPapier délibération\r\nEau et électricité pas loin \r\nBon pour projets immobiliers\r\n', 6000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-01-22', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-166'),
(167, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 600 mètres carrés à Saly\r\nDeux terrains jumelés \r\nSise à Saly Doutté\r\nDerrière champ Ferdinand Coly\r\nRond-point Keur Balla\r\nPapier délibération\r\nEau et électricité pas loin \r\nBon pour projets immobiliers\r\n', 12000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'online', 'terrain', '2024-01-23', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-167'),
(169, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 459 mètres carrés à Yéne\r\nSise à Yenne Todd \r\nPapier délibération\r\nEn angle de rue \r\nEntièrement clôturé \r\nÀ 50 mètres de la route\r\nBien placé et accessible\r\nBon pour projets immobiliers et à usage d\'habitations\r\n', 10000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Dakar', '776360467', '776360467', '221', 'online', 'terrain', '2024-01-25', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-dakar-senegal-3-169'),
(170, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain de 1000 mètres carrés à Ndiorokh\r\nFormant un grand lot \r\nSise à Ndiorokh\r\nPapier délibération\r\nÀ 5 minutes de l\'école Française\r\nZone très calme et habitable\r\nBien placé\r\nBon pour projets immobiliers\r\n', 35000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-01-25', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-170'),
(171, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 300 mètres carrés à Mbour\r\nSise à Mbour,\r\nSitué à l\'entrée \r\nTroisième position de la route nationale\r\nPapier délibération\r\nEau et électricité disponible\r\nQuartier calme et habitable\r\nTrès bien placé et accessible\r\nBon pour projets immobiliers\r\n', 15000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-01-25', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-171'),
(172, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 300 mètres carrés à Malicounda\r\nSise à Malicounda Wally \r\nPapier délibération\r\nEau et électricité disponible\r\nZone très prisé et calme\r\nBien placé et accessible \r\nSortie péage à 5 minutes\r\nMbour Centre à 15 minutes \r\nDakar à 45 minutes \r\nBon pour projets immobiliers et à usage d\'habitations\r\n', 4000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-01-25', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-172'),
(173, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 9431 mètres carrés à Louky\r\nSise à Louly Mbafaye \r\nSitué à 15 kilomètres de Mbour \r\nÀ 50 mètres de la route nationale\r\nÀ l\'intérieur il y\'a : \r\n- 300 citronniers\r\n- 20 manguiers\r\n- 2 baobabs\r\n- 1 poulailler en finition \r\nAdéquat pour beaucoup de projets \r\n', 40000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-01-26', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-173'),
(174, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 300 mètres carrés à Saly\r\nSise à Saly Joseph\r\nÀ côté de l\'école Française \r\nPapier délibération\r\nViabilisé: eau et électricité disponible\r\nQuartier calme et résidentiel\r\nBien placé et accessible\r\nCommerces et services aux environs\r\nCentre de Saly à 10 minutes en voiture\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 18000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-01-26', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-174'),
(175, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 1200 mètres carrés à Saly\r\nSise à Saly Joseph\r\nPapier délibération\r\nViabilisé : eau et électricité disponible\r\nZone calme et habitable\r\nBien placé\r\nCommerces et services pas loin \r\nCentre de Saly à 10 minutes en voiture\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 120000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-01-26', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-175'),
(176, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 1200 mètres carrés à Saly\r\nSise à Saly Joseph\r\nPapier délibération\r\nViabilisé : eau et électricité disponible\r\nZone calme et habitable\r\nBien placé\r\nCommerces et services pas loin \r\nCentre de Saly à 10 minutes en voiture\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 120000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'online', 'terrain', '2024-01-26', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-176'),
(177, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 300 mètres carrés à vendre à Mbour \r\nSise à Mbour \r\nQuartier Grand Mbour \r\nEn angle de rue \r\nPapier délibération\r\nEau et électricité disponible\r\nZone calme et habitable\r\nPas loin des commerces\r\nMbour Centre à 12 minutes en voiture\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 15000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'online', 'terrain', '2024-01-29', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-177'),
(178, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 1020 mètres carrés à vendre à Saly\r\nSise à Saly Niakhniakhal \r\nPapier délibération\r\nPied dans l\'eau \r\nEau et électricité disponible\r\nQuartier calme et résidentiel\r\nPrès de tous les commerces \r\nBien placé et accessible\r\nCentre de Saly à 10 minutes en voiture\r\nDakar à 45 minutes \r\nBon pour projets immobiliers \r\n', 300000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-01-30', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-178'),
(179, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 225 mètres carrés à vendre à Dakar\r\nSise à Dakar, Keur Ndiaye Lô \r\nPapier délibération\r\nÀ 200 mètres de la route principale\r\nEau, électricité et internet\r\nTrès bien placé et accessible\r\nZone habitable et et commerces aux alentours\r\nBon pour projets immobiliers\r\n', 12000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Dakar', '776360467', '776360467', '221', 'offline', 'terrain', '2024-01-30', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-dakar-senegal-3-179'),
(180, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 300 mètres carrés à vendre à Malicounda\r\nSise à Malicounda péage\r\nPapier délibération \r\nTroisième position de la route \r\nÀ 300 mètres du péage\r\nEau et électricité disponible\r\nZone calme et prisé\r\nAccessible et bien situé\r\nMbour centre à 15 minutes en voiture \r\nDakar à 45 minutes \r\nBon pour projets immobiliers et à usage d\'habitations\r\n', 12000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-01-31', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-180'),
(181, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 400 mètres carrés à Saly\r\nSise à Saly, derrière le Golfe\r\nPapier Bail\r\nEn angle de rue \r\nEau, électricité et internet disponibles \r\nQuartier résidentiel et calme\r\nCommerces et services aux environs\r\nCentre de Saly à 10 minutes en voiture\r\nAéroport AIBD à 30 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers et à usage d\'habitations\r\n', 30000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-01-31', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-181'),
(182, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 600 mètres carrés à Ngaparou\r\nSise à Ngaparou\r\nDeuxième position de la route goudronnée\r\nPapier délibération\r\nEau, électricité et internet disponibles \r\nQuartier calme et résidentiel\r\nBien placé, accessible \r\nCommerces et autres services aux alentours\r\nCentre de Saly à 15 minutes en voiture\r\nAéroport AIBD à 30 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 55000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-01-31', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-182'),
(183, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 600 mètres carrés à vendre à la Somone \r\nSise à Somone \r\nPapier délibération\r\nEn angle de rue \r\nEau, électricité et internet disponibles\r\nQuartier calme et habitable\r\nPas loin des commerces et services\r\nLagune de la Somone à 20 minutes en voiture\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 36000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-02-01', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-183'),
(184, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 600 mètres carrés à la Somone \r\nSise à Somone \r\nEntièrement clôturé\r\nPapier délibération\r\nEau et électricité disponibles \r\nQuartier résidentiel et calme\r\nBien situé et accessible\r\nLa lagune de la Somone non loin \r\nCommerces et services aux alentours\r\nAéroport AIBD à 30 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 30000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-02-01', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-184'),
(185, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 400 mètres carrés à la Somone \r\nSise à la Somone\r\nPapier délibération\r\nEau, électricité et disponibles \r\nQuartier résidentiel et calme\r\nZone prisé\r\nNon loin de la lagune de Somone\r\nPrès de tous les commodités\r\nAéroport AIBD à 30 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers et à usage d\'habitations\r\n', 22000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-02-05', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-185'),
(186, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 600 mètres carrés à la Somone \r\nSise à Somone \r\nPapier délibération \r\nEau, électricité et internet disponibles \r\nÀ 200 mètres de la route principale \r\nPas loin de la lagune de la Somone \r\nQuartier résidentiel et calme\r\nBien placé et accessible\r\nZone très prisé par les étrangers et la diaspora\r\nCommerces et services aux environs\r\nAéroport AIBD à 30 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 37000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-02-05', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-186'),
(187, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Villa à vendre à Saly\r\nSise à Saly Diambars\r\nElle est hors résidence\r\nSuperficie 600 mètres carrés\r\nPapier titre foncier\r\nElle est composée de deux logements : \r\n	1 logement: \r\n	Terrasse donnant sur piscine \r\n	2 chambres plus salle de bain \r\n	1 salon et une cuisine \r\n	2éme logement: \r\n	2 chambres\r\n	1 toilette\r\n	salon \r\n	1 entrée\r\n	1 cuisine \r\n	piscine, parking, arbres et autres \r\nBon pour projets immobiliers et à usage d\'habitations\r\n', 155000000, 4, 4, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-02-05', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-187'),
(188, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 300 mètres carrés à Saly\r\nSise à Saly Diacksao\r\nPapier délibération\r\nEn angle de rue \r\nEau et électricité disponibles \r\nQuartier calme et habitable\r\nPrès de tous les commerces\r\nCentre de Saly à 12 minutes en voiture\r\nSortie péage à 15 minutes \r\nDakar à 45 minutes \r\nBon pour projets immobiliers\r\n', 12000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-02-05', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-188'),
(189, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 225 mètres carrés à Malicounda\r\nSise à Malicounda, Keur Malick Bâ\r\nC\'est des lots de 6 parcelles \r\nPapier délibération\r\nPremière position sur la nouvelle route latérite\r\nEau et électricité pas loin \r\nZone prisé et calme \r\nPéage à 15 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers et usage d\'habitations\r\nPrix par parcelle\r\n', 3000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-02-05', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-189'),
(190, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 400 mètres carrés à Ngaparou\r\nSise à Ngaparou\r\nEn angle de rue\r\nPapier délibération\r\nEau et électricité disponibles \r\nQuartier résidentiel et calme\r\nBien placé et accessible\r\nPrès de tous les commodités\r\nCentre de Saly à 15 minutes en voiture\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 26000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-02-06', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-190'),
(191, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 600 mètres carrés à Ngaparou\r\nSise à Ngaparou\r\nPapier délibération\r\nEau et électricité disponibles\r\nQuartier calme et habitable\r\nNon loin des commerces et services\r\nSaly Centre à 15 minutes en voiture\r\nAéroport AIBD à 30 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 30000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-02-06', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-191'),
(192, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 400 mètres carrés à Nguérigne\r\nSise à Nguérigne Sérère\r\nPapier délibération\r\nEn angle de rue \r\nEau et électricité disponibles\r\nQuartier calme et résidentiel\r\nCommerces et services aux environs \r\nBien placé et accessible\r\nCentre Ngaparou à 15 minutes en voiture\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 25000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-02-06', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-192'),
(193, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 600 mètres carrés à Ngaparou\r\nSise à Ngaparou\r\nPapier délibération\r\nEn angle de rue \r\nEau et électricité disponibles \r\nQuartier calme et résidentiel\r\nBien placé et accessible\r\nCommerces et services aux environs\r\nCentre de Saly à 12 minutes en voiture\r\nSortie péage à 15 minutes \r\nAéroport AIBD en 30 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 35000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-02-07', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-193'),
(194, '', 'Nord Foire, Dakar', ' F4 luxueusement Meublé\r\n\r\n\r\nAppartement de standing(idéal pour famille)avec toutes les commodités et entièrement équipé.\r\nMénage ,salle de sport ect...\r\nClimatisé,wifi,eau chaude, pressing ds l\'immeuble, petit commerce dans la cité.\r\nSécurisé.\r\n\r\nDétails\r\n3 Chambres Salle de Bain \r\nCuisine équipée \r\n\r\nLocation journée: 60000frs \r\n\r\n📱 Téléphone: +221 77 503-47-45 / +221 77 635-00-61', 60000, 3, 1, 'louer', 'quotidienne', 'senegal', 'Dakar', '775034745', '775034745', '221', 'online', 'Appartement', '2024-02-07', 0, 'location/appartement-a-louer-nord-foire-dakar-senegal-2-194'),
(195, '', 'Centre ville, Dakar', 'APPARTEMENT MEUBLÉ EN VILLE (DAKAR) \r\n\r\nNous mettons en location un appartement de 2 chambres salon situé proche de la ville à l\'avenue Malick Sy. Très propre et tout équipé. \r\n\r\nPrix: 35.000/jour\r\n\r\nMensuel :500.000/mois\r\n\r\nNB: À PARTIR DE 3 JOURS \r\n\r\nContact :+221765254823', 35000, 2, 1, 'louer', 'quotidienne', 'senegal', 'Dakar', '765254823', '765254823', '221', 'online', 'Appartement ', '2024-02-07', 0, 'location/appartement -a-louer-centre-ville-dakar-senegal-2-195'),
(196, '', 'ebenezer, Yamoussoukro', 'résidence meublé 2 pièce / Chambre et Salon sécurisé, spacieux, paisible\r\n\r\nTarifs : 25.000f / weekend 30.000f\r\nRéduction possible sur des Long séjours\r\n\r\n✅ commodités 👇🏽\r\n✅ Deux climatiseurs \r\n✅ Télé dans chambres / et au salon \r\n✅ Canal 300 chaîne\r\n✅ Réfrigérateur \r\n✅ Micro onde \r\n✅ Cuisinière \r\n✅ Mixeur bouilloire électrique\r\n\r\n📍 Yamoussoukro ebenezer vers hôtel des princes au carrefour bagoro 📍\r\n\r\nRéservation 👇🏽✅\r\nWhatsApp : +225 0141011631', 25000, 1, 1, 'louer', 'quotidienne', 'cotedivoire', 'Yamoussoukro', '0141011631', '0141011631', '225', 'online', 'Appartement', '2024-02-07', 0, 'location/appartement-a-louer-ebenezer-yamoussoukro-cotedivoire-2-196'),
(197, '', 'Kokrenou, Yamoussoukro', 'Résidence meublé 2 pièce 1er étage\r\n\r\nYamoussoukro Dernière la Fondation a Kokrenou En face du collège moderne 2 / en bordure accès facile.\r\n\r\nTarifs : 25.000f / weekend 30.000f réduction possible à partir de 3 jours. \r\n\r\ncommodités 👇🏽✅\r\nClimatiseurs dans le salon et la chambre.\r\nCanal + et wifi haut débit.\r\nChauffe-eaux / PS3 \r\n\r\npour la réservation faite un capture\r\nvenez sur WhatsApp 👇🏽\r\n✅.. +225 0141011631 ..... ✅', 25000, 1, 1, 'louer', 'quotidienne', 'cotedivoire', 'yamoussoukro', '0141011631', '0141011631', '225', 'online', 'Appartement ', '2024-02-07', 0, 'location/appartement -a-louer-kokrenou-yamoussoukro-cotedivoire-2-197'),
(198, '', 'Makepe, Douala', 'catégorie location : Appartement haut standing à louer \r\n\r\nLocalisation : Douala // Makepe \r\n\r\nMagnifique et jolie appartement moderne bon standing non loin du goudron zone résidentielle \r\n\r\nDescription :\r\n\r\nSéjour lumineux \r\n02 chambres avec placard \r\n02 douches moderne \r\nCuisine avec coffre de rangement \r\nBuanderie \r\n\r\nParking sécurisé \r\nClimatisation \r\nForage \r\nCompteur énéo prépayé \r\nGardien 24h\r\n\r\nPrix mensuel : 180.000fcfa/ 06+02 caution minimum \r\n\r\nEau : 5000fcfa / mois\r\n\r\nService immobilier \r\n\r\nContact: 693 14 21 51 (appel et whatsapp)', 180000, 2, 2, 'louer', 'mensuel', 'cameroun', 'douala', '693142151', '693142151', '237', 'online', 'Appartement ', '2024-02-07', 0, 'location/appartement -a-louer-makepe-douala-cameroun-2-198'),
(199, '', 'Biyem-Assi, Yaoundé ', 'Appartement meublé Yaoundé Biyemassi carrefour acacia \r\nEn borndure de route bitumée. \r\n𝘀𝗲𝗰𝘂𝗿𝗶𝘁𝗲́\r\n𝗪𝗶𝗳𝗶 𝗴𝗿𝗮𝘁𝘂𝗶𝘁\r\n𝗲𝗮𝘂 𝗰𝗵𝗮𝘂𝗱𝗲\r\n𝗰𝘂𝗶𝘀𝗶𝗻𝗲 𝗲𝗾𝘂𝗶𝗽𝗲𝗲\r\n𝗧𝘃: 𝗰𝗮𝗻𝗮𝗹 𝘀𝗮𝘁\r\n𝗽𝗮𝗿𝗸𝗶𝗻𝗴 𝘀𝗲𝗰𝘂𝗿𝗶𝘀𝗲\r\n35000 𝐅𝐂𝐅𝐀/ 𝐣𝐨𝐮𝐫 \r\ninfoline: 📞 695364416\r\n\r\n#appartementmeublé', 35000, 2, 1, 'louer', 'mensuel', 'cameroun', 'yaounde', '695364416', '695364416', '237', 'online', 'Appartement ', '2024-02-07', 0, 'location/appartement -a-louer-biyem-assi-yaounde-cameroun-2-199'),
(200, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 600 mètres carrés à Ngaparou\r\nSise à Ngaparou\r\nEn angle de rue \r\nPapier délibération\r\nEau et électricité disponibles\r\nQuartier calme et résidentiel\r\nZone prisé et habitable \r\nAccessible et bien placé\r\nCommerces et services aux environs\r\nSituation : piste sud de Ngaparou- Nguérigne\r\nSaly Centre à 12 minutes en voiture\r\nSortie péage à 15 minutes\r\nAéroport AIBD à 30 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 30000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-02-08', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-200'),
(201, '', 'Elton, Saly', '𝗦𝘁𝘂𝗱𝗶𝗼 𝗮 𝗹𝗼𝘂𝗲𝗿 𝗮 𝗦𝗮𝗹𝘆 𝗻𝗼𝗻 𝗹𝗼𝗶𝗻 𝗱𝗲 𝗘𝗹𝘁𝗼𝗻 \r\n\r\nNous mettons en location un studio non meublé en cours de finition à Saly non loin de Elton.\r\n\r\nBon standing et très accessible.\r\n\r\nDisponibilité: Début Mars.\r\n\r\n𝗣𝗿𝗶𝘅: 𝟭𝟳𝟱 𝟬𝟬𝟬 𝗙𝗰𝗳𝗮 𝗽𝗮𝗿 𝗺𝗼𝗶𝘀', 175000, 1, 1, 'louer', 'mensuel', 'senegal', 'saly', '781334747', '781334747', '221', 'online', 'Studio', '2024-02-08', 0, 'location/studio-a-louer-elton-saly-senegal-2-201'),
(202, '', 'Cité Mbackiyou Faye Mamelles, dakar', 'A Louer Cité Mbackiyou Faye Mamelles : un appartement de grand standing avec 3 chambres avec 3 toilettes, salon, cuisine, espace familiale, balcon à 500000f', 500000, 3, 3, 'louer', 'mensuel', 'senegal', 'dakar', '774690712', '774690712', '221', 'online', 'Appartement', '2024-02-08', 0, 'location/appartement-a-louer-cite-mbackiyou-faye-mamelles-dakar-senegal-2-202'),
(203, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 225 mètres carrés à Saly\r\nSise à Saly Joseph\r\nKeur Younguar\r\nPapier délibération\r\nEau et électricité disponibles\r\nQuartier calme et habitable\r\nZone très prisé par les étrangers\r\nCentre de Saly à 12 minutes en voiture\r\nSortie péage à 15 minutes\r\nAéroport AIBD à 30 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 6000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-02-09', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-203'),
(204, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 330 mètres carrés à Nianing\r\nSise à Nianing Sinthiou Keïta\r\nEn angle de rue \r\nPapier délibération\r\nEau et électricité disponibles\r\nTrès bon sol de type dior\r\nÀ 800 mètres de la nouvelle route vers Pointe Saréne \r\nEt deux kilomètres de la route goudronnée\r\nMbour centre à 20 minutes en voiture \r\nBon pour projets immobiliers\r\n', 3500000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-02-12', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-204'),
(205, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 480 mètres carrés à Saly\r\nSise à Saly Niakhniakhal \r\nPapier délibération\r\nEau et électricité disponible\r\nQuartier calme et résidentiel\r\nPas loin de loin plage \r\nCommerces et services aux environs\r\nCentre de Saly à 12 minutes en voiture\r\nDakar à 45 minutes\r\nBon pour projets immobiliers', 40000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-02-12', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-205'),
(206, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 300 mètres carrés à Saly\r\nSise à Saly Niakhniakhal\r\nPapier délibération\r\nDerrière l\'hôtel Gracia Maria\r\nÀ 200 mètres de la plage \r\nEau, électricité et internet disponibles\r\nQuartier calme et résidentiel\r\nTrès bien placé, accessible et habitable\r\nPrès de tous les commodités\r\nCentre de Mbour à 15 minutes en voiture\r\nSaly Centre à 12 minutes\r\nAéroport AIBD à 30 minutes\r\nBon pour projets immobiliers\r\n', 20000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-02-13', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-206'),
(207, 'ibou.immosenegal@gmail.com', 'Saly Niakhniakhal piste des charrettes', 'Terrain 300 mètres carrés à Saly\r\nSise à Saly Niakhniakhal\r\nPapier délibération\r\nDerrière l\'hôtel Gracia Maria\r\nÀ 200 mètres de la plage \r\nEau, électricité et internet disponibles\r\nQuartier calme et résidentiel\r\nTrès bien placé, accessible et habitable\r\nPrès de tous les commodités\r\nCentre de Mbour à 15 minutes en voiture\r\nSaly Centre à 12 minutes\r\nAéroport AIBD à 30 minutes\r\nBon pour projets immobiliers\r\n', 20000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'online', 'terrain', '2024-02-13', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-43-207'),
(208, '', 'Riviéra Palmeraie, Abidjan ', '#Résidence_meublée 🏠\r\n\r\n#Sis: Riviera palmeraie zone de la Shish star 14\r\nNon du supermarché marché belle côte 📍\r\n\r\n🆘 🆘 tarif promotionnel Long_séjour : 18 milles \r\n\r\nUn grand #studio_meublé bon standing au Rez de chaussée accessible et sécurisé avec toutes les commodités \r\n\r\nWiffi 🛜\r\nChaud eaux \r\nCanal+\r\nAccès facile \r\n\r\n#Tarif_journalier : 25 milles\r\n\r\nWhatsapp / tel : 0101658790\r\n\r\nTel: 0768604007', 25000, 1, 1, 'louer', 'quotidienne', 'cotedivoire', 'Abidjan', '0101658790', '0101658790', '225', 'online', 'Appartement', '2024-02-13', 0, 'location/appartement-a-louer-riviera-palmeraie-abidjan-cotedivoire-2-208'),
(209, '', 'Cité synatresor (Abbata), Abidjan ', '#Résidence_meublée 🏠\r\n\r\n#Sis: Cite SinaTresor a la Rivierra Abatta.📍\r\n\r\nChic appart #meublé de #03pieces bon standing composer de\r\n1 Salon\r\n2 chambres tous autonomes\r\n1 sale de douche visiteur\r\n1 jardin\r\nParking\r\nWiFi \r\n\r\n#Prix_journalier : 60 milles \r\nMinimum de sejour c\'est 3 jours.\r\n\r\nPossibilite de revoir le prix si long sejour de plus de 30 jours.\r\n\r\nWhatsapp / tel : 0101658790\r\n\r\nTel : 0768604007\r\n', 60000, 2, 1, 'louer', 'quotidienne', 'cotedivoire', 'abidjan', '0101658790', '0101658790', '225', 'online', 'Appartement', '2024-02-13', 0, 'location/appartement-a-louer-cite-synatresor-(abbata)-abidjan-cotedivoire-2-209'),
(210, 'ibou.immosenegal@gmail.com', 'Saly niakhniakhal', 'Terrain 1000 mètres carrés à Ndiorokh\r\nSise à Ndiorokh\r\nPapier délibération\r\nEau électricité disponibles\r\nQuartier calme et résidentiel\r\nZone très prisé\r\nBien placé et accessible\r\nHabitable et bon à vivre\r\nAéroport AIBD à 30 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 35000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-02-14', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-thies-senegal-7-210'),
(211, '', 'Liberté 6 extension ', 'Location meublée :\r\n2 chambres Salons \r\nLiberté 6 extension \r\nEndroit calme et sécurité ', 35000, 2, 1, 'louer', 'quotidienne', 'senegal', 'dakar', '773251367', '773251367', '221', 'online', 'Appartement', '2024-02-14', 0, 'location/appartement-a-louer-liberte-6-extension-dakar-senegal-2-211');
INSERT INTO `listings_test` (`id`, `email`, `adresse`, `description`, `prix`, `chambre`, `sallebain`, `typeplan`, `typesejour`, `pays`, `ville`, `whatsapp`, `telephone`, `indicatif_whatsapp`, `statut`, `typeBien`, `date`, `superficie`, `url`) VALUES
(212, '', 'kounoune cité hawo dia', 'Chambre à louer à kounoune cité hawo dia à une longue durée minimum à partir d’une semaine conditions pas les couples non mariés seulement les couples mariés ou une seule personne prix 10000 Fcfa', 10000, 1, 1, 'louer', 'quotidienne', 'senegal', 'dakar', '763232364', '763232364', '221', 'online', 'Chambre', '2024-02-14', 0, 'location/chambre-a-louer-kounoune-cite-hawo-dia-dakar-senegal-2-212'),
(213, '', 'Logpom Charles de Gaulle', 'Appartement meublé situé à Logpom Charles de Gaulle, en bordure de route. 35000/nuitée', 35000, 1, 1, 'louer', 'quotidienne', 'cameroun', 'douala', '699513058', '699513058', '237', 'online', 'Appartement', '2024-02-14', 0, 'location/appartement-a-louer-logpom-charles-de-gaulle-douala-cameroun-2-213'),
(214, '', 'Douala-Mobile Guiness', 'STUDIO MEUBLÉ\r\nSitué à Douala-Mobile Guiness (non loin de Ange Raphaël)\r\nEau chaude (douches)\r\nClimatisé\r\nCanalsat \r\nparking \r\ngardien 24h/24\r\nService de nettoyage', 20000, 1, 1, 'louer', 'quotidienne', 'cameroun', 'douala', '699609864', '699609864', '237', 'online', 'Studio', '2024-02-14', 0, 'location/studio-a-louer--mobile-guiness-douala-cameroun-2-214'),
(215, '', 'Lingwala', 'Appartement meublé lingwala 1Chambre salon salle de bain cuisine 70/Jour', 200000, 1, 1, 'louer', 'quotidienne', 'congo', 'kinshasa', '820082232', '820082232', '243', 'online', 'Appartement', '2024-02-14', 0, 'location/appartement-a-louer-lingwala-kinshasa-congo-2-215'),
(216, 'ibou.immosenegal@gmail.com', 'Saly niakhniakhal', 'Terrain 800 mètres carrés à Ndiorokh\r\nSise à Ndiorokh\r\nPapier délibération\r\nEau et électricité disponibles\r\nQuartier calme et résidentiel\r\nZone très prisé\r\nAccessible et bien placé\r\nAéroport AIBD à 30 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 28000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-02-15', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-thies-senegal-7-216'),
(217, 'ibou.immosenegal@gmail.com', 'Saly niakhniakhal', 'Terrain 300 mètres carrés à Saly\r\nSise à Saly, Diacksao\r\nPapier délibération\r\nEau et électricité disponibles\r\nQuartier calme et habitable\r\nTrès accessible\r\nCommerces et services aux alentours\r\nCentre de Saly à 10 minutes en voiture\r\nSortie péage à 12 minutes\r\nAéroport AIBD à 30 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 13000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-02-15', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-thies-senegal-7-217'),
(218, 'ibou.immosenegal@gmail.com', 'Saly niakhniakhal', 'Terrain 300 mètres carrés à Saly\r\nSise à Saly Résidence\r\nPapier délibération\r\nEau et électricité disponibles\r\nQuartier calme et résidentiel\r\nZone très prisé et habitable\r\nBien situé et accessible\r\nNon loin des commerces \r\nCentre de Saly à 12 minutes\r\nSortie péage à 10 minutes\r\nAéroport AIBD à 30 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 13000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-02-15', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-thies-senegal-7-218'),
(219, 'ibou.immosenegal@gmail.com', 'Saly niakhniakhal', 'Terrain 300 mètres carrés à Saly\r\nSise à Saly Résidence\r\nPapier délibération \r\nEau, électricité et internet disponibles\r\nÀ 400 mètres de la route nationale\r\nRuelle en face station EDK\r\nQuartier calme et résidentiel\r\nBien placé et accessible\r\nNon loin des commerces \r\nSaly Centre à 15 minutes en voiture\r\nPéage à 12 minutes\r\nAéroport AIBD à 30 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 15000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'terrain', '2024-02-16', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-thies-senegal-7-219'),
(220, 'ibou.immosenegal@gmail.com', 'Saly niakhniakhal', 'Terrain 600 mètres carrés à Saly \r\nSise à Saly, Diamantine\r\nSur l\'allée Diamantine \r\nPapier délibération\r\nEau et électricité disponibles\r\nQuartier résidentiel et calme\r\nAccessible et bon à vivre \r\nZone très prisé par les étrangers résidents et la diaspora\r\nCommerces et services aux environs\r\nSaly Center à 10 minutes en voiture\r\nCentre de Saly à 12 minutes\r\nAéroport AIBD à 30 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers \r\n', 42000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'online', 'terrain', '2024-02-16', 0, 'vente/terrain-a-vendre-saly-niakhniakhal-thies-senegal-7-220'),
(222, '', 'Ouakam', 'Appartement une chambre ,salon meublé avec cuisine équipée ,accès piscine,groupe électrogène  ,canal,wifi ,chauffe eau ,sécurisé gardiennage 24h/24h à louer à coté du Lycée Français .\r\nNuitée : 50 000 fcfa (2 personnes max ) \r\nMinimum 2 nuitées .\r\n', 50000, 1, 1, 'louer', 'quotidienne', 'senegal', 'dakar', '777389858', '777389858', '221', 'online', 'Appartement', '2024-02-18', 0, 'location/appartement-a-louer-ouakam-dakar-senegal-5-222'),
(233, 'ibou.immosenegal@gmail.com', 'Saly ', 'Terrain 300 mètres carrés à Saly\r\nSise à Saly Joseph\r\nPapier délibération\r\nEau et électricité disponibles \r\nDerrière l\'école Française \r\nQuartier calme et habitable\r\nZone prisé et accessible\r\nCommerces et services aux environs \r\nCentre de Saly à 12 minutes en voiture\r\nAéroport AIBD à 30\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 15000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'propriete', '2024-02-20', 0, 'vente/propriete-a-vendre-saly-thies-senegal-2-233'),
(234, 'ibou.immosenegal@gmail.com', 'Saly niakhniakhal', 'Terrain 500 mètres carrés à Mbour \r\nSise à Mbour \r\nÀ 500 mètres de la mer, à pied \r\nQuartier Zone Résidence \r\nVers l\'hôpital Grand Mbour \r\nPapier délibération\r\nEau et électricité disponibles\r\nZone calme, bien placé\r\nPrès de tous les commerces et services \r\nMbour centre à 15 minutes en voiture\r\nDakar à 45 minutes en voiture\r\nBon pour projets immobiliers\r\n', 25000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'propriete', '2024-02-22', 0, 'vente/propriete-a-vendre-saly-niakhniakhal-thies-senegal-2-234'),
(235, 'ibou.immosenegal@gmail.com', 'Somone', 'Terrain 300 mètres carrés à Somone \r\nSise à Somone \r\nPapier délibération\r\nEau et électricité disponibles\r\nQuartier calme et résidentiel\r\nBien situé et accessible\r\nPas loin des commerces\r\nLa lagune à 15 minutes en voiture\r\nSomone centre à 12 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 18000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'offline', 'propriete', '2024-02-23', 0, 'vente/propriete-a-vendre-somone-thies-senegal-3-235'),
(236, 'ibou.immosenegal@gmail.com', 'Somone', 'Terrain 300 mètres carrés à Somone \r\nSise à Somone \r\nPapier délibération\r\nEau et électricité disponibles\r\nQuartier calme et résidentiel\r\nBien situé et habitable\r\nSur la piste Nguérigne-Somone \r\nNon loin de la lagune\r\nCommerces et services aux alentours\r\nSomone Centre à 12 minutes en voiture\r\nAéroport AIBD à 30 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 18000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '776360467', '221', 'online', 'Terrain', '2024-02-23', 0, 'vente/propriete-a-vendre-somone-thies-senegal-3-236'),
(237, 'ibou.immosenegal@gmail.com', 'Nianing', 'Villa 6 chambres à louer à Nianing\r\nLocation à l\'année\r\nAvec tout confort\r\nElle situé dans une zone calme et paisible\r\nAdéquat pour vos séjours en famille. \r\nBon pour projets d\'habitations. \r\n', 850000, 6, 6, 'louer', 'mensuel', 'senegal', 'Thies', '776360467', '776360467', '221', 'online', 'Villa', '2024-02-23', 0, 'location/propriete-a-louer-nianing-thies-senegal-2-237'),
(238, 'virtualmarketing001@gmail.com', 'Riviera palmeraie', 'Une très belle résidence meublée de 2 pièces \r\nPrécisément à la Riviera palmeraie en bordure de goudron disponible au 1er étage avec balcon et toutes les commodités suivantes\r\nWifi\r\nNetflix \r\n2 salles d’eaux \r\nUn service de chambre et sécurité \r\nParking interne \r\nPrix journalier 30.000/ jours ', 30000, 1, 1, 'louer', 'quotidienne', 'cotedivoire', 'Abidjan', '0556351930', '0556351930', '225', 'online', 'Appartement', '2024-02-23', 0, 'location/appartement-a-louer-riviera-palmeraie-abidjan-cotedivoire-1-238'),
(239, 'ibou.immosenegal@gmail.com', 'Somone', 'Terrain 300 mètres carrés à Somone \r\nSise à Somone \r\nPapier délibération\r\nEau et électricité disponibles\r\nQuartier calme et résidentiel\r\nBien situé et accessible\r\nPas loin des commerces\r\nLa lagune à 15 minutes en voiture\r\nSomone centre à 12 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 18000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '', NULL, 'offline', 'propriete', '2024-02-26', 0, 'vente/propriete-a-vendre-somone-thies-senegal-3-0'),
(240, 'ibou.immosenegal@gmail.com', 'Saly niakhniakhal, piste des charrettes', 'Terrain 300 mètres carrés à Somone \r\nSise à Somone \r\nPapier délibération\r\nEau et électricité disponibles\r\nQuartier calme et résidentiel\r\nBien situé et habitable\r\nSur la piste Nguérigne-Somone \r\nNon loin de la lagune\r\nCommerces et services aux alentours\r\nSomone Centre à 12 minutes en voiture\r\nAéroport AIBD à 30 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 18000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '', NULL, 'offline', 'propriete', '2024-02-26', 0, 'vente/propriete-a-vendre-saly-niakhniakhal-piste-des-charrettes-thies-senegal-0'),
(241, 'ibou.immosenegal@gmail.com', 'Somone', 'Terrain 300 mètres carrés à vendre à la Somone\r\nSise à Somone \r\nPapier délibération\r\nEau et électricité disponible\r\nQuartier calme et résidentiel\r\nZone très prisé et habitable\r\nPas loin des commerces et services\r\nLa lagune de la Somone à 15 minutes en voiture\r\nSomone Centre à 12 minutes\r\nAéroport AIBD à 30 minutes\r\nDakar à 45 minutes\r\nBon pour projets immobiliers\r\n', 20000000, 0, 0, 'achat', 'quotidienne', 'senegal', 'Thies', '776360467', '', NULL, 'offline', 'propriete', '2024-02-26', 0, 'vente/propriete-a-vendre-somone-thies-senegal-4-0');

-- --------------------------------------------------------

--
-- Table structure for table `listing_analytics`
--

CREATE TABLE `listing_analytics` (
  `id` int(11) NOT NULL,
  `listing_id` int(11) NOT NULL,
  `view_date` datetime DEFAULT current_timestamp(),
  `interaction_type` enum('view','click','impression') DEFAULT 'view',
  `ip_address` varchar(50) DEFAULT NULL,
  `user_agent` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `listing_equipments`
--

CREATE TABLE `listing_equipments` (
  `listing_id` int(11) NOT NULL,
  `equipment_id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `icon` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `listing_equipments`
--

INSERT INTO `listing_equipments` (`listing_id`, `equipment_id`, `name`, `icon`) VALUES
(74, 1, 'WiFi', 'fas fa-wifi'),
(74, 3, 'Télévision', 'fas fa-tv'),
(74, 5, 'Cuisine équipée', 'fas fa-utensils'),
(74, 6, 'Climatisation', 'fas fa-snowflake'),
(93, 1, 'WiFi', 'fas fa-wifi'),
(93, 2, 'Piscine', 'fas fa-swimming-pool'),
(93, 6, 'Climatisation', 'fas fa-snowflake'),
(107, 1, 'WiFi', 'fas fa-wifi'),
(107, 3, 'Télévision', 'fas fa-tv'),
(151, 1, 'WiFi', 'fas fa-wifi'),
(151, 2, 'Piscine', 'fas fa-swimming-pool'),
(151, 10, 'Parking', 'fas fa-car'),
(152, 3, 'Télévision', 'fas fa-tv'),
(152, 6, 'Climatisation', 'fas fa-snowflake'),
(157, 1, 'WiFi', 'fas fa-wifi'),
(157, 3, 'Télévision', 'fas fa-tv'),
(157, 6, 'Climatisation', 'fas fa-snowflake'),
(194, 1, 'WiFi', 'fas fa-wifi'),
(194, 6, 'Climatisation', 'fas fa-snowflake'),
(196, 3, 'Télévision', 'fas fa-tv'),
(196, 6, 'Climatisation', 'fas fa-snowflake'),
(197, 1, 'WiFi', 'fas fa-wifi'),
(197, 3, 'Télévision', 'fas fa-tv'),
(197, 6, 'Climatisation', 'fas fa-snowflake'),
(198, 6, 'Climatisation', 'fas fa-snowflake'),
(198, 9, 'Alarme', 'fas fa-bell'),
(198, 10, 'Parking', 'fas fa-car'),
(199, 1, 'WiFi', 'fas fa-wifi'),
(199, 3, 'Télévision', 'fas fa-tv'),
(199, 5, 'Cuisine équipée', 'fas fa-utensils'),
(199, 10, 'Parking', 'fas fa-car'),
(202, 5, 'Cuisine équipée', 'fas fa-utensils'),
(202, 11, 'Balcon', 'fas fa-door-closed'),
(208, 1, 'WiFi', 'fas fa-wifi'),
(208, 3, 'Télévision', 'fas fa-tv'),
(214, 5, 'Cuisine équipée', 'fas fa-utensils'),
(214, 6, 'Climatisation', 'fas fa-snowflake'),
(214, 7, 'Entrée sécurisée', 'fas fa-shield-alt'),
(214, 10, 'Parking', 'fas fa-car'),
(214, 11, 'Balcon', 'fas fa-door-closed'),
(214, 12, 'Lave-vaisselle', 'fas fa-utensils'),
(222, 1, 'WiFi', 'fas fa-wifi'),
(222, 2, 'Piscine', 'fas fa-swimming-pool'),
(222, 3, 'Télévision', 'fas fa-tv'),
(222, 4, 'Cafetière', 'fas fa-coffee'),
(222, 5, 'Cuisine équipée', 'fas fa-utensils'),
(222, 6, 'Climatisation', 'fas fa-snowflake'),
(264, 1, 'WiFi', 'fas fa-wifi'),
(264, 2, 'Piscine', 'fas fa-swimming-pool'),
(264, 3, 'Télévision', 'fas fa-tv'),
(264, 5, 'Cuisine équipée', 'fas fa-utensils'),
(305, 1, 'Climatisation', 'fa-solid fa-temperature-arrow-down'),
(305, 2, 'Cuisine équipée', 'fa-solid fa-utensils'),
(305, 3, 'Jardin', 'fa-solid fa-tree'),
(305, 4, 'Baignoire', 'fa-solid fa-bath'),
(307, 1, 'Climatisation', 'fa-solid fa-temperature-arrow-down'),
(307, 2, 'Terrasse', 'fas fa-door-open'),
(307, 3, 'Salon', 'fa-solid fa-couch'),
(307, 4, 'Cuisine équipée', 'fa-solid fa-utensils'),
(307, 5, 'Salle de bain', 'fa-solid fa-shower'),
(339, 3, '', NULL),
(339, 5, '', NULL),
(339, 6, '', NULL),
(339, 14, '', NULL),
(340, 3, '', NULL),
(340, 5, '', NULL),
(340, 6, '', NULL),
(341, 3, '', NULL),
(341, 5, '', NULL),
(341, 14, '', NULL),
(342, 1, '', NULL),
(342, 3, '', NULL),
(342, 14, '', NULL),
(343, 1, '', NULL),
(343, 3, '', NULL),
(343, 14, '', NULL),
(344, 1, '', NULL),
(344, 3, '', NULL),
(344, 4, '', NULL),
(344, 5, '', NULL),
(344, 6, '', NULL),
(344, 7, '', NULL),
(344, 8, '', NULL),
(344, 9, '', NULL),
(344, 10, '', NULL),
(344, 11, '', NULL),
(345, 11, '', NULL),
(345, 15, '', NULL),
(346, 1, '', NULL),
(346, 2, '', NULL),
(346, 3, '', NULL),
(346, 4, '', NULL),
(346, 5, '', NULL),
(346, 6, '', NULL),
(346, 7, '', NULL),
(346, 8, '', NULL),
(346, 9, '', NULL),
(346, 10, '', NULL),
(346, 11, '', NULL),
(346, 12, '', NULL),
(346, 13, '', NULL),
(346, 14, '', NULL),
(346, 15, '', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `listing_images`
--

CREATE TABLE `listing_images` (
  `id` int(11) NOT NULL,
  `listing_id` int(11) DEFAULT NULL,
  `image_order` int(11) DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `listing_images`
--

INSERT INTO `listing_images` (`id`, `listing_id`, `image_order`, `image_url`) VALUES
(1, 22, 1, '/images/mauritanie-1-1.jpg'),
(2, 23, 1, '/images/mauritanie-2-1.jpg'),
(3, 24, 1, '/images/mauritanie-3.jpg'),
(4, 25, 1, '/images/mauritanie-4-1.jpg'),
(5, 26, 1, '/images/mauritanie-5-1.jpg'),
(6, 27, 1, '/images/mauritanie-6.jpg'),
(7, 28, 1, '/images/mauritanie-7-1.jpg'),
(8, 29, 1, '/images/mauritanie-8.jpg'),
(9, 30, 1, '/images/congo-1-1.jpg'),
(10, 31, 1, '/images/congo-2-1.jpg'),
(11, 32, 1, '/images/congo-3-1.jpg'),
(12, 33, 1, '/images/congo-4-1.jpg'),
(13, 34, 1, '/images/congo-5-1.jpg'),
(14, 35, 1, '/images/congo-6-1.jpg'),
(15, 36, 1, '/images/congo-7-1.jpg'),
(16, 37, 1, '/images/congo-8-1.jpg'),
(17, 38, 1, '/images/congo-9-1.jpg'),
(18, 39, 1, '/images/congo-10-1.jpg'),
(19, 40, 1, '/images/cameroun-1-1.jpg'),
(20, 41, 1, '/images/cameroun-2-1.jpg'),
(21, 42, 1, '/images/cameroun-3-1.jpg'),
(22, 43, 1, '/images/cameroun-4-1.jpg'),
(23, 44, 1, '/images/cameroun-5-1.jpg'),
(24, 45, 1, '/images/cameroun-6-1.jpg'),
(25, 46, 1, '/images/cameroun-7-1.jpg'),
(26, 47, 1, '/images/cameroun-8-1.jpg'),
(27, 48, 1, '/images/cameroun-9-1.jpg'),
(28, 49, 1, '/images/cameroun-10-1.jpg'),
(29, 50, 1, '/images/niger-1-1.jpg'),
(30, 51, 1, '/images/niger-2-1.jpg'),
(31, 52, 1, '/images/niger-3-1.jpg'),
(32, 53, 1, '/images/niger-4-1.jpg'),
(33, 54, 1, '/images/niger-5-1.jpg'),
(34, 55, 1, '/images/niger-6-1.jpg'),
(35, 56, 1, '/images/niger-7-1.jpg'),
(36, 57, 1, '/images/niger-8-1.jpg'),
(37, 58, 1, '/images/niger-9-1.jpg'),
(38, 59, 1, '/images/niger-10-1.jpg'),
(39, 60, 1, '/images/mali-1-1.jpg'),
(40, 61, 1, '/images/mali-2-1.jpg'),
(41, 62, 1, '/images/mali-3-1.jpg'),
(42, 63, 1, '/images/mali-4-1.jpg'),
(43, 64, 1, '/images/mali-5-1.jpg'),
(44, 65, 1, '/images/mali-6-1.jpg'),
(45, 66, 1, '/images/mali-7-1.jpg'),
(46, 67, 1, '/images/mali-8-1.jpg'),
(47, 68, 1, '/images/mali-9-1.jpg'),
(48, 70, 1, '/images/cotedivoire-1.jpg'),
(49, 71, 1, '/images/cotedivoire-2-1.jpg'),
(50, 72, 1, '/images/cotedivoire-3-1.jpg'),
(51, 73, 1, '/images/cotedivoire-4-1.jpg'),
(52, 74, 1, '/images/cotedivoire-5-1.jpg'),
(53, 75, 1, '/images/cotedivoire-6-1.jpg'),
(54, 76, 1, '/images/cotedivoire-7-1.jpg'),
(55, 77, 1, '/images/cotedivoire-8-1.jpg'),
(56, 78, 1, '/images/cotedivoire-9-1.jpg'),
(57, 79, 1, '/images/cotedivoire-10-1.jpg'),
(58, 80, 1, '/images/senegal-1-1.jpg'),
(59, 81, 1, '/images/senegal-2-1.jpg'),
(60, 82, 1, '/images/senegal-3-1.jpg'),
(61, 83, 1, '/images/senegal-4-1.jpg'),
(62, 84, 1, '/images/senegal-5-1.jpg'),
(63, 85, 1, '/images/senegal-6-1.jpg'),
(64, 86, 1, '/images/senegal-7-1.jpg'),
(65, 87, 1, '/images/senegal-8-1.jpg'),
(66, 88, 1, '/images/senegal-9-1.jpg'),
(67, 89, 1, '/images/senegal-10-1.jpg'),
(68, 90, 1, '/images/senegal-11-1.jpg'),
(69, 91, 1, '/images/senegal-12-1.jpg'),
(70, 92, 1, '/images/senegal-13-1.jpg'),
(71, 93, 1, '/images/8-23/senegal-14-1.jpg'),
(72, 94, 1, '/images/9-23/senegal-1-1.jpg'),
(73, 95, 1, '/images/9-23/senegal-2-1.jpg'),
(74, 96, 1, '/images/9-23/senegal-3-1.jpg'),
(75, 97, 1, '/images/9-23/senegal-4-1.jpg'),
(76, 98, 1, '/images/9-23/senegal-5-1.jpg'),
(77, 99, 1, '/images/9-23/mauritanie-1-1.jpg'),
(78, 100, 1, '/images/11-23/senegal-1-1.jpg'),
(79, 101, 1, '/images/11-23/senegal-2-1.jpg'),
(80, 102, 1, '/images/11-23/senegal-3-1.jpg'),
(81, 103, 1, '/images/11-23/senegal-4-1.jpg'),
(82, 104, 1, '/images/11-23/senegal-5-1.jpg'),
(83, 105, 1, '/images/11-23/mauritanie-1-1.jpg'),
(84, 106, 1, '/images/11-23/mauritanie-2-1.jpg'),
(85, 107, 1, '/images/11-23/senegal-6-1.jpg'),
(86, 108, 1, '/images/11-23/senegal-7-1.jpg'),
(87, 109, 1, '/images/11-23/senegal-8-1.jpg'),
(88, 110, 1, '/images/11-23/congo-1-1.jpg'),
(89, 111, 1, '/images/11-23/congo-2-1.jpg'),
(90, 112, 1, '/images/11-23/mauritanie-3-1.jpg'),
(91, 124, 1, '/images/11-23/img_id_113_country_senegal_n_1'),
(92, 22, 2, '/images/mauritanie-1-2.jpg'),
(93, 23, 2, '/images/mauritanie-2-2.jpg'),
(95, 25, 2, '/images/mauritanie-4-2.jpg'),
(96, 26, 2, '/images/mauritanie-5-2.jpg'),
(98, 28, 2, '/images/mauritanie-7-2.jpg'),
(100, 30, 2, '/images/congo-1-2.jpg'),
(101, 31, 2, '/images/congo-2-2.jpg'),
(102, 32, 2, '/images/congo-3-2.jpg'),
(103, 33, 2, '/images/congo-4-2.jpg'),
(104, 34, 2, '/images/congo-5-2.jpg'),
(105, 35, 2, '/images/congo-6-2.jpg'),
(106, 36, 2, '/images/congo-7-2.jpg'),
(107, 37, 2, '/images/congo-8-2.jpg'),
(108, 38, 2, '/images/congo-9-2.jpg'),
(109, 39, 2, '/images/congo-10-2.jpg'),
(110, 40, 2, '/images/cameroun-1-2.jpg'),
(111, 41, 2, '/images/cameroun-2-2.jpg'),
(112, 42, 2, '/images/cameroun-3-2.jpg'),
(113, 43, 2, '/images/cameroun-4-2.jpg'),
(114, 44, 2, '/images/cameroun-5-2.jpg'),
(115, 45, 2, '/images/cameroun-6-2.jpg'),
(116, 46, 2, '/images/cameroun-7-2.jpg'),
(117, 47, 2, '/images/cameroun-8-2.jpg'),
(119, 49, 2, '/images/cameroun-10-2.jpg'),
(120, 50, 2, '/images/niger-1-2.jpg'),
(121, 51, 2, '/images/niger-2-2.jpg'),
(122, 52, 2, '/images/niger-3-2.jpg'),
(123, 53, 2, '/images/niger-4-2.jpg'),
(124, 54, 2, '/images/niger-5-2.jpg'),
(125, 55, 2, '/images/niger-6-2.jpg'),
(126, 56, 2, '/images/niger-7-2.jpg'),
(127, 57, 2, '/images/niger-8-2.jpg'),
(128, 58, 2, '/images/niger-9-2.jpg'),
(129, 59, 2, '/images/niger-10-2.jpg'),
(130, 60, 2, '/images/mali-1-2.jpg'),
(131, 61, 2, '/images/mali-2-2.jpg'),
(132, 62, 2, '/images/mali-3-2.jpg'),
(133, 63, 2, '/images/mali-4-2.jpg'),
(134, 64, 2, '/images/mali-5-2.jpg'),
(135, 65, 2, '/images/mali-6-2.jpg'),
(136, 66, 2, '/images/mali-7-2.jpg'),
(137, 67, 2, '/images/mali-8-2.jpg'),
(138, 68, 2, '/images/mali-9-2.jpg'),
(140, 71, 2, '/images/cotedivoire-2-2.jpg'),
(141, 72, 2, '/images/cotedivoire-3-2.jpg'),
(142, 73, 2, '/images/cotedivoire-4-2.jpg'),
(143, 74, 2, '/images/cotedivoire-5-2.jpg'),
(145, 76, 2, '/images/cotedivoire-7-2.jpg'),
(146, 77, 2, '/images/cotedivoire-8-2.jpg'),
(147, 78, 2, '/images/cotedivoire-9-2.jpg'),
(148, 79, 2, '/images/cotedivoire-10-2.jpg'),
(149, 80, 2, '/images/senegal-1-2.jpg'),
(150, 81, 2, '/images/senegal-2-2.jpg'),
(151, 82, 2, '/images/senegal-3-2.jpg'),
(152, 83, 2, '/images/senegal-4-2.jpg'),
(153, 84, 2, '/images/senegal-5-2.jpg'),
(154, 85, 2, '/images/senegal-6-2.jpg'),
(155, 86, 2, '/images/senegal-7-2.jpg'),
(156, 87, 2, '/images/senegal-8-2.jpg'),
(157, 88, 2, '/images/senegal-9-2.jpg'),
(158, 89, 2, '/images/senegal-10-2.jpg'),
(159, 90, 2, '/images/senegal-11-2.jpg'),
(160, 91, 2, '/images/senegal-12-2.jpg'),
(163, 94, 2, '/images/9-23/senegal-1-2.jpg'),
(164, 95, 2, '/images/9-23/senegal-2-2.jpg'),
(165, 96, 2, '/images/9-23/senegal-3-2.jpg'),
(166, 97, 2, '/images/9-23/senegal-4-2.jpg'),
(167, 98, 2, '/images/9-23/senegal-5-2.jpg'),
(168, 99, 2, '/images/9-23/mauritanie-1-2.jpg'),
(169, 100, 2, '/images/11-23/senegal-1-2.jpg'),
(170, 101, 2, '/images/11-23/senegal-2-2.jpg'),
(171, 102, 2, '/images/11-23/senegal-3-2.jpg'),
(172, 103, 2, '/images/11-23/senegal-4-2.jpg'),
(173, 104, 2, '/images/11-23/senegal-5-2.jpg'),
(174, 105, 2, '/images/11-23/mauritanie-1-2.jpg'),
(175, 106, 2, '/images/11-23/mauritanie-2-2.jpg'),
(176, 107, 2, '/images/11-23/senegal-6-2.jpg'),
(177, 108, 2, '/images/11-23/senegal-7-2.jpg'),
(178, 109, 2, '/images/11-23/senegal-8-2.jpg'),
(180, 111, 2, '/images/11-23/congo-2-2.jpg'),
(181, 112, 2, '/images/11-23/mauritanie-3-2.jpg'),
(182, 124, 2, '/images/11-23/img_id_113_country_senegal_n_2'),
(183, 22, 3, '/images/mauritanie-1-3.jpg'),
(184, 23, 3, '/images/mauritanie-2-3.jpg'),
(189, 28, 3, '/images/mauritanie-7-3.jpg'),
(191, 30, 3, '/images/congo-1-3.jpg'),
(192, 31, 3, '/images/congo-2-3.jpg'),
(193, 32, 3, '/images/congo-3-3.jpg'),
(194, 33, 3, '/images/congo-4-3.jpg'),
(195, 34, 3, '/images/congo-5-3.jpg'),
(196, 35, 3, '/images/congo-6-3.jpg'),
(197, 36, 3, '/images/congo-7-3.jpg'),
(198, 37, 3, '/images/congo-8-3.jpg'),
(199, 38, 3, '/images/congo-9-3.jpg'),
(200, 39, 3, '/images/congo-10-3.jpg'),
(201, 40, 3, '/images/cameroun-1-3.jpg'),
(202, 41, 3, '/images/cameroun-2-3.jpg'),
(203, 42, 3, '/images/cameroun-3-3.jpg'),
(204, 43, 3, '/images/cameroun-4-3.jpg'),
(205, 44, 3, '/images/cameroun-5-3.jpg'),
(206, 45, 3, '/images/cameroun-6-3.jpg'),
(207, 46, 3, '/images/cameroun-7-3.jpg'),
(208, 47, 3, '/images/cameroun-8-3.jpg'),
(210, 49, 3, '/images/cameroun-10-3.jpg'),
(211, 50, 3, '/images/niger-1-3.jpg'),
(212, 51, 3, '/images/niger-2-3.jpg'),
(213, 52, 3, '/images/niger-3-3.jpg'),
(214, 53, 3, '/images/niger-4-3.jpg'),
(215, 54, 3, '/images/niger-5-3.jpg'),
(216, 55, 3, '/images/niger-6-3.jpg'),
(217, 56, 3, '/images/niger-7-3.jpg'),
(218, 57, 3, '/images/niger-8-3.jpg'),
(219, 58, 3, '/images/niger-9-3.jpg'),
(220, 59, 3, '/images/niger-10-3.jpg'),
(221, 60, 3, '/images/mali-1-3.jpg'),
(222, 61, 3, '/images/mali-2-3.jpg'),
(223, 62, 3, '/images/mali-3-3.jpg'),
(224, 63, 3, '/images/mali-4-3.jpg'),
(225, 64, 3, '/images/mali-5-3.jpg'),
(226, 65, 3, '/images/mali-6-3.jpg'),
(227, 66, 3, '/images/mali-7-3.jpg'),
(228, 67, 3, '/images/mali-8-3.jpg'),
(229, 68, 3, '/images/mali-9-3.jpg'),
(231, 71, 3, '/images/cotedivoire-2-3.jpg'),
(232, 72, 3, '/images/cotedivoire-3-3.jpg'),
(233, 73, 3, '/images/cotedivoire-4-3.jpg'),
(234, 74, 3, '/images/cotedivoire-5-3.jpg'),
(236, 76, 3, '/images/cotedivoire-7-3.jpg'),
(237, 77, 3, '/images/cotedivoire-8-3.jpg'),
(238, 78, 3, '/images/cotedivoire-9-3.jpg'),
(239, 79, 3, '/images/cotedivoire-10-3.jpg'),
(240, 80, 3, '/images/senegal-1-3.jpg'),
(241, 81, 3, '/images/senegal-2-3.jpg'),
(242, 82, 3, '/images/senegal-3-3.jpg'),
(243, 83, 3, '/images/senegal-4-3.jpg'),
(245, 85, 3, '/images/senegal-6-3.jpg'),
(246, 86, 3, '/images/senegal-7-3.jpg'),
(247, 87, 3, '/images/senegal-8-3.jpg'),
(248, 88, 3, '/images/senegal-9-3.jpg'),
(249, 89, 3, '/images/senegal-10-3.jpg'),
(250, 90, 3, '/images/senegal-11-3.jpg'),
(254, 94, 3, '/images/9-23/senegal-1-3.jpg'),
(255, 95, 3, '/images/9-23/senegal-2-3.jpg'),
(256, 96, 3, '/images/9-23/senegal-3-3.jpg'),
(257, 97, 3, '/images/9-23/senegal-4-3.jpg'),
(258, 98, 3, '/images/9-23/senegal-5-3.jpg'),
(259, 99, 3, '/images/9-23/mauritanie-1-3.jpg'),
(260, 100, 3, '/images/11-23/senegal-1-3.jpg'),
(261, 101, 3, '/images/11-23/senegal-2-3.jpg'),
(262, 102, 3, '/images/11-23/senegal-3-3.jpg'),
(263, 103, 3, '/images/11-23/senegal-4-3.jpg'),
(264, 104, 3, '/images/11-23/senegal-5-3.jpg'),
(265, 105, 3, '/images/11-23/mauritanie-1-3.jpg'),
(266, 106, 3, '/images/11-23/mauritanie-2-3.jpg'),
(267, 107, 3, '/images/11-23/senegal-6-3.jpg'),
(268, 108, 3, '/images/11-23/senegal-7-3.jpg'),
(269, 109, 3, '/images/11-23/senegal-8-3.jpg'),
(271, 111, 3, '/images/11-23/congo-2-3.jpg'),
(272, 112, 3, '/images/11-23/mauritanie-3-3.jpg'),
(273, 124, 3, '/images/11-23/img_id_113_country_senegal_n_3'),
(275, 23, 4, '/images/mauritanie-2-4.jpg'),
(280, 28, 4, '/images/mauritanie-7-4.jpg'),
(283, 31, 4, '/images/congo-2-4.jpg'),
(284, 32, 4, '/images/congo-3-4.jpg'),
(285, 33, 4, '/images/congo-4-4.jpg'),
(286, 34, 4, '/images/congo-5-4.jpg'),
(287, 35, 4, '/images/congo-6-4.jpg'),
(289, 37, 4, '/images/congo-8-4.jpg'),
(290, 38, 4, '/images/congo-9-4.jpg'),
(291, 39, 4, '/images/congo-10-4.jpg'),
(292, 40, 4, '/images/cameroun-1-4.jpg'),
(293, 41, 4, '/images/cameroun-2-4.jpg'),
(294, 42, 4, '/images/cameroun-3-4.jpg'),
(295, 43, 4, '/images/cameroun-4-4.jpg'),
(296, 44, 4, '/images/cameroun-5-4.jpg'),
(297, 45, 4, '/images/cameroun-6-4.jpg'),
(298, 46, 4, '/images/cameroun-7-4.jpg'),
(299, 47, 4, '/images/cameroun-8-4.jpg'),
(301, 49, 4, '/images/cameroun-10-4.jpg'),
(302, 50, 4, '/images/niger-1-4.jpg'),
(303, 51, 4, '/images/niger-2-4.jpg'),
(304, 52, 4, '/images/niger-3-4.jpg'),
(305, 53, 4, '/images/niger-4-4.jpg'),
(306, 54, 4, '/images/niger-5-4.jpg'),
(307, 55, 4, '/images/niger-6-4.jpg'),
(308, 56, 4, '/images/niger-7-4.jpg'),
(309, 57, 4, '/images/niger-8-4.jpg'),
(310, 58, 4, '/images/niger-9-4.jpg'),
(311, 59, 4, '/images/niger-10-4.jpg'),
(312, 60, 4, '/images/mali-1-4.jpg'),
(313, 61, 4, '/images/mali-2-4.jpg'),
(314, 62, 4, '/images/mali-3-4.jpg'),
(315, 63, 4, '/images/mali-4-4.jpg'),
(316, 64, 4, '/images/mali-5-4.jpg'),
(317, 65, 4, '/images/mali-6-4.jpg'),
(318, 66, 4, '/images/mali-7-4.jpg'),
(319, 67, 4, '/images/mali-8-4.jpg'),
(320, 68, 4, '/images/mali-9-4.jpg'),
(322, 71, 4, '/images/cotedivoire-2-4.jpg'),
(323, 72, 4, '/images/cotedivoire-3-4.jpg'),
(324, 73, 4, '/images/cotedivoire-4-4.jpg'),
(325, 74, 4, '/images/cotedivoire-5-4.jpg'),
(327, 76, 4, '/images/cotedivoire-7-4.jpg'),
(328, 77, 4, '/images/cotedivoire-8-4.jpg'),
(329, 78, 4, '/images/cotedivoire-9-4.jpg'),
(330, 79, 4, '/images/cotedivoire-10-4.jpg'),
(331, 80, 4, '/images/senegal-1-4.jpg'),
(332, 81, 4, '/images/senegal-2-4.jpg'),
(334, 83, 4, '/images/senegal-4-4.jpg'),
(336, 85, 4, '/images/senegal-6-4.jpg'),
(337, 86, 4, '/images/senegal-7-4.jpg'),
(338, 87, 4, '/images/senegal-8-4.jpg'),
(339, 88, 4, '/images/senegal-9-4.jpg'),
(340, 89, 4, '/images/senegal-10-4.jpg'),
(347, 96, 4, '/images/9-23/senegal-3-4.jpg'),
(348, 97, 4, '/images/9-23/senegal-4-4.jpg'),
(349, 98, 4, '/images/9-23/senegal-5-4.jpg'),
(350, 99, 4, '/images/9-23/mauritanie-1-4.jpg'),
(351, 100, 4, '/images/11-23/senegal-1-4.jpg'),
(352, 101, 4, '/images/11-23/senegal-2-4.jpg'),
(353, 102, 4, '/images/11-23/senegal-3-4.jpg'),
(354, 103, 4, '/images/11-23/senegal-4-4.jpg'),
(355, 104, 4, '/images/11-23/senegal-5-4.jpg'),
(356, 105, 4, '/images/11-23/mauritanie-1-4.jpg'),
(357, 106, 4, '/images/11-23/mauritanie-2-4.jpg'),
(358, 107, 4, '/images/11-23/senegal-6-4.jpg'),
(359, 108, 4, '/images/11-23/senegal-7-4.jpg'),
(360, 109, 4, '/images/11-23/senegal-8-4.jpg'),
(362, 111, 4, '/images/11-23/congo-2-4.jpg'),
(364, 124, 4, '/images/11-23/img_id_113_country_senegal_n_4'),
(371, 28, 5, '/images/mauritanie-7-5.jpg'),
(376, 33, 5, '/images/congo-4-5.jpg'),
(377, 34, 5, '/images/congo-5-5.jpg'),
(378, 35, 5, '/images/congo-6-5.jpg'),
(380, 37, 5, '/images/congo-8-5.jpg'),
(381, 38, 5, '/images/congo-9-5.jpg'),
(382, 39, 5, '/images/congo-10-5.jpg'),
(385, 42, 5, '/images/cameroun-3-5.jpg'),
(386, 43, 5, '/images/cameroun-4-5.jpg'),
(387, 44, 5, '/images/cameroun-5-5.jpg'),
(388, 45, 5, '/images/cameroun-6-5.jpg'),
(389, 46, 5, '/images/cameroun-7-5.jpg'),
(390, 47, 5, '/images/cameroun-8-5.jpg'),
(392, 49, 5, '/images/cameroun-10-5.jpg'),
(393, 50, 5, '/images/niger-1-5.jpg'),
(394, 51, 5, '/images/niger-2-5.jpg'),
(395, 52, 5, '/images/niger-3-5.jpg'),
(396, 53, 5, '/images/niger-4-5.jpg'),
(397, 54, 5, '/images/niger-5-5.jpg'),
(398, 55, 5, '/images/niger-6-5.jpg'),
(399, 56, 5, '/images/niger-7-5.jpg'),
(400, 57, 5, '/images/niger-8-5.jpg'),
(401, 58, 5, '/images/niger-9-5.jpg'),
(402, 59, 5, '/images/niger-10-5.jpg'),
(403, 60, 5, '/images/mali-1-5.jpg'),
(404, 61, 5, '/images/mali-2-5.jpg'),
(405, 62, 5, '/images/mali-3-5.jpg'),
(406, 63, 5, '/images/mali-4-5.jpg'),
(407, 64, 5, '/images/mali-5-5.jpg'),
(408, 65, 5, '/images/mali-6-5.jpg'),
(409, 66, 5, '/images/mali-7-5.jpg'),
(410, 67, 5, '/images/mali-8-5.jpg'),
(411, 68, 5, '/images/mali-9-5.jpg'),
(414, 72, 5, '/images/cotedivoire-3-5.jpg'),
(415, 73, 5, '/images/cotedivoire-4-5.jpg'),
(416, 74, 5, '/images/cotedivoire-5-5.jpg'),
(418, 76, 5, '/images/cotedivoire-7-5.jpg'),
(419, 77, 5, '/images/cotedivoire-8-5.jpg'),
(420, 78, 5, '/images/cotedivoire-9-5.jpg'),
(421, 79, 5, '/images/cotedivoire-10-5.jpg'),
(422, 80, 5, '/images/senegal-1-5.jpg'),
(423, 81, 5, '/images/senegal-2-5.jpg'),
(427, 85, 5, '/images/senegal-6-5.jpg'),
(428, 86, 5, '/images/senegal-7-5.jpg'),
(429, 87, 5, '/images/senegal-8-5.jpg'),
(430, 88, 5, '/images/senegal-9-5.jpg'),
(431, 89, 5, '/images/senegal-10-5.jpg'),
(438, 96, 5, '/images/9-23/senegal-3-5.jpg'),
(439, 97, 5, '/images/9-23/senegal-4-5.jpg'),
(440, 98, 5, '/images/9-23/senegal-5-5.jpg'),
(442, 100, 5, '/images/11-23/senegal-1-5.jpg'),
(443, 101, 5, '/images/11-23/senegal-2-5.jpg'),
(444, 102, 5, '/images/11-23/senegal-3-5.jpg'),
(445, 103, 5, '/images/11-23/senegal-4-5.jpg'),
(446, 104, 5, '/images/11-23/senegal-5-5.jpg'),
(448, 106, 5, '/images/11-23/mauritanie-2-5.jpg'),
(451, 109, 5, '/images/11-23/senegal-8-5.jpg'),
(453, 111, 5, '/images/11-23/congo-2-5.jpg'),
(455, 124, 5, '/images/11-23/img_id_113_country_senegal_n_5'),
(517, 129, 1, '/images/image_id_129_country_senegal_n_1'),
(518, 129, 2, '/images/image_id_129_country_senegal_n_2'),
(519, 129, 3, '/images/image_id_129_country_senegal_n_3'),
(549, 145, 1, '/images/image_id_145_country_senegal_n_1'),
(550, 145, 2, '/images/image_id_145_country_senegal_n_2'),
(551, 145, 3, '/images/image_id_145_country_senegal_n_3'),
(552, 146, 1, '/images/image_id_146_country_senegal_n_1'),
(553, 147, 1, '/images/image_id_147_country_senegal_n_1'),
(554, 147, 2, '/images/image_id_147_country_senegal_n_2'),
(555, 147, 3, '/images/image_id_147_country_senegal_n_3'),
(556, 147, 4, '/images/image_id_147_country_senegal_n_4'),
(557, 147, 5, '/images/image_id_147_country_senegal_n_5'),
(558, 148, 1, '/images/image_id_148_country_senegal_n_1'),
(559, 148, 2, '/images/image_id_148_country_senegal_n_2'),
(560, 148, 3, '/images/image_id_148_country_senegal_n_3'),
(561, 148, 4, '/images/image_id_148_country_senegal_n_4'),
(562, 148, 5, '/images/image_id_148_country_senegal_n_5'),
(563, 149, 1, '/images/image_id_149_country_senegal_n_1'),
(564, 149, 2, '/images/image_id_149_country_senegal_n_2'),
(565, 149, 3, '/images/image_id_149_country_senegal_n_3'),
(566, 150, 1, '/images/image_id_150_country_nouakchott_n_1'),
(567, 150, 2, '/images/image_id_150_country_nouakchott_n_2'),
(568, 150, 3, '/images/image_id_150_country_nouakchott_n_3'),
(569, 150, 4, '/images/image_id_150_country_nouakchott_n_4'),
(570, 150, 5, '/images/image_id_150_country_nouakchott_n_5'),
(571, 151, 1, '/images/image_id_151_country_mauritanie _n_1'),
(572, 151, 2, '/images/image_id_151_country_mauritanie _n_2'),
(573, 151, 3, '/images/image_id_151_country_mauritanie _n_3'),
(574, 151, 4, '/images/image_id_151_country_mauritanie _n_4'),
(575, 151, 5, '/images/image_id_151_country_mauritanie _n_5'),
(576, 152, 1, '/images/image_id_152_country_cotedivoire_n_1'),
(577, 152, 2, '/images/image_id_152_country_cotedivoire_n_2'),
(578, 152, 3, '/images/image_id_152_country_cotedivoire_n_3'),
(579, 152, 4, '/images/image_id_152_country_cotedivoire_n_4'),
(580, 152, 5, '/images/image_id_152_country_cotedivoire_n_5'),
(581, 153, 1, '/images/image_id_153_country_cotedivoire_n_1'),
(582, 153, 2, '/images/image_id_153_country_cotedivoire_n_2'),
(583, 154, 1, '/images/image_id_154_country_kinshasa_n_1'),
(584, 154, 2, '/images/image_id_154_country_kinshasa_n_2'),
(585, 154, 3, '/images/image_id_154_country_kinshasa_n_3'),
(586, 155, 1, '/images/image_id_155_country_kinshasa_n_1'),
(587, 155, 2, '/images/image_id_155_country_kinshasa_n_2'),
(588, 155, 3, '/images/image_id_155_country_kinshasa_n_3'),
(594, 157, 1, '/images/image_id_157_country_senegal_n_1'),
(595, 157, 2, '/images/image_id_157_country_senegal_n_2'),
(596, 157, 3, '/images/image_id_157_country_senegal_n_3'),
(597, 157, 4, '/images/image_id_157_country_senegal_n_4'),
(598, 157, 5, '/images/image_id_157_country_senegal_n_5'),
(599, 158, 1, '/images/image_id_158_country_senegal_n_1'),
(600, 158, 2, '/images/image_id_158_country_senegal_n_2'),
(601, 158, 3, '/images/image_id_158_country_senegal_n_3'),
(602, 158, 4, '/images/image_id_158_country_senegal_n_4'),
(603, 158, 5, '/images/image_id_158_country_senegal_n_5'),
(604, 159, 1, '/images/image_id_159_country_cotedivoire_n_1'),
(605, 159, 2, '/images/image_id_159_country_cotedivoire_n_2'),
(738, 187, 1, '/images/image_id_187_country_senegal_n_1'),
(739, 187, 2, '/images/image_id_187_country_senegal_n_2'),
(740, 187, 3, '/images/image_id_187_country_senegal_n_3'),
(741, 187, 4, '/images/image_id_187_country_senegal_n_4'),
(742, 187, 5, '/images/image_id_187_country_senegal_n_5'),
(772, 194, 1, '/images/image_id_194_country_senegal_n_1'),
(773, 194, 2, '/images/image_id_194_country_senegal_n_2'),
(774, 194, 3, '/images/image_id_194_country_senegal_n_3'),
(775, 194, 4, '/images/image_id_194_country_senegal_n_4'),
(776, 194, 5, '/images/image_id_194_country_senegal_n_5'),
(777, 195, 1, '/images/image_id_195_country_senegal_n_1'),
(778, 195, 2, '/images/image_id_195_country_senegal_n_2'),
(779, 195, 3, '/images/image_id_195_country_senegal_n_3'),
(780, 195, 4, '/images/image_id_195_country_senegal_n_4'),
(781, 195, 5, '/images/image_id_195_country_senegal_n_5'),
(782, 196, 1, '/images/image_id_196_country_senegal_n_1'),
(783, 196, 2, '/images/image_id_196_country_senegal_n_2'),
(784, 196, 3, '/images/image_id_196_country_senegal_n_3'),
(785, 196, 4, '/images/image_id_196_country_senegal_n_4'),
(786, 196, 5, '/images/image_id_196_country_senegal_n_5'),
(787, 197, 1, '/images/image_id_197_country_cotedivoire_n_1'),
(788, 197, 2, '/images/image_id_197_country_cotedivoire_n_2'),
(789, 197, 3, '/images/image_id_197_country_cotedivoire_n_3'),
(790, 197, 4, '/images/image_id_197_country_cotedivoire_n_4'),
(791, 197, 5, '/images/image_id_197_country_cotedivoire_n_5'),
(792, 198, 1, '/images/image_id_198_country_cameroun_n_1'),
(793, 198, 2, '/images/image_id_198_country_cameroun_n_2'),
(794, 198, 3, '/images/image_id_198_country_cameroun_n_3'),
(795, 198, 4, '/images/image_id_198_country_cameroun_n_4'),
(796, 198, 5, '/images/image_id_198_country_cameroun_n_5'),
(797, 199, 1, '/images/image_id_199_country_cameroun_n_1'),
(798, 199, 2, '/images/image_id_199_country_cameroun_n_2'),
(799, 199, 3, '/images/image_id_199_country_cameroun_n_3'),
(800, 199, 4, '/images/image_id_199_country_cameroun_n_4'),
(801, 199, 5, '/images/image_id_199_country_cameroun_n_5'),
(807, 201, 1, '/images/image_id_201_country_senegal_n_1'),
(808, 201, 2, '/images/image_id_201_country_senegal_n_2'),
(809, 201, 3, '/images/image_id_201_country_senegal_n_3'),
(810, 202, 1, '/images/image_id_202_country_senegal_n_1'),
(811, 202, 2, '/images/image_id_202_country_senegal_n_2'),
(812, 202, 3, '/images/image_id_202_country_senegal_n_3'),
(813, 202, 4, '/images/image_id_202_country_senegal_n_4'),
(814, 202, 5, '/images/image_id_202_country_senegal_n_5'),
(838, 208, 1, '/images/image_id_208_country_senegal_n_1'),
(839, 208, 2, '/images/image_id_208_country_senegal_n_2'),
(840, 208, 3, '/images/image_id_208_country_senegal_n_3'),
(841, 208, 4, '/images/image_id_208_country_senegal_n_4'),
(842, 208, 5, '/images/image_id_208_country_senegal_n_5'),
(843, 209, 1, '/images/image_id_209_country_cotedivoire_n_1'),
(844, 209, 2, '/images/image_id_209_country_cotedivoire_n_2'),
(845, 209, 3, '/images/image_id_209_country_cotedivoire_n_3'),
(846, 209, 4, '/images/image_id_209_country_cotedivoire_n_4'),
(847, 209, 5, '/images/image_id_209_country_cotedivoire_n_5'),
(853, 211, 1, '/images/image_id_211_country_senegal_n_1'),
(854, 211, 2, '/images/image_id_211_country_senegal_n_2'),
(855, 211, 3, '/images/image_id_211_country_senegal_n_3'),
(856, 211, 4, '/images/image_id_211_country_senegal_n_4'),
(857, 211, 5, '/images/image_id_211_country_senegal_n_5'),
(858, 212, 1, '/images/image_id_212_country_senegal_n_1'),
(859, 212, 2, '/images/image_id_212_country_senegal_n_2'),
(860, 212, 3, '/images/image_id_212_country_senegal_n_3'),
(861, 213, 1, '/images/image_id_213_country_cameroun_n_1'),
(862, 213, 2, '/images/image_id_213_country_cameroun_n_2'),
(863, 213, 3, '/images/image_id_213_country_cameroun_n_3'),
(864, 213, 4, '/images/image_id_213_country_cameroun_n_4'),
(865, 213, 5, '/images/image_id_213_country_cameroun_n_5'),
(866, 214, 1, '/images/image_id_214_country_cameroun_n_1'),
(867, 214, 2, '/images/image_id_214_country_cameroun_n_2'),
(868, 214, 3, '/images/image_id_214_country_cameroun_n_3'),
(869, 214, 4, '/images/image_id_214_country_cameroun_n_4'),
(870, 214, 5, '/images/image_id_214_country_cameroun_n_5'),
(871, 215, 1, '/images/image_id_215_country_congo_n_1'),
(872, 215, 2, '/images/image_id_215_country_congo_n_2'),
(873, 215, 3, '/images/image_id_215_country_congo_n_3'),
(874, 215, 4, '/images/image_id_215_country_congo_n_4'),
(875, 215, 5, '/images/image_id_215_country_congo_n_5'),
(905, 222, 1, '/images/image_id_222_country_senegal_n_1'),
(906, 222, 2, '/images/image_id_222_country_senegal_n_2'),
(907, 222, 3, '/images/image_id_222_country_senegal_n_3'),
(908, 222, 4, '/images/image_id_222_country_senegal_n_4'),
(909, 222, 5, '/images/image_id_222_country_senegal_n_5'),
(970, 237, 1, '/images/image_id_237_country_senegal_n_1'),
(971, 237, 2, '/images/image_id_237_country_senegal_n_2'),
(972, 237, 3, '/images/image_id_237_country_senegal_n_3'),
(973, 237, 4, '/images/image_id_237_country_senegal_n_4'),
(974, 237, 5, '/images/image_id_237_country_senegal_n_5'),
(975, 238, 1, '/images/image_id_238_country_cotedivoire_n_1'),
(976, 238, 2, '/images/image_id_238_country_cotedivoire_n_2'),
(977, 238, 3, '/images/image_id_238_country_cotedivoire_n_3'),
(978, 238, 4, '/images/image_id_238_country_cotedivoire_n_4'),
(979, 238, 5, '/images/image_id_238_country_cotedivoire_n_5'),
(1063, 259, 1, '/images/image_id_259_country_senegal_n_1'),
(1064, 259, 2, '/images/image_id_259_country_senegal_n_2'),
(1065, 259, 3, '/images/image_id_259_country_senegal_n_3'),
(1066, 259, 4, '/images/image_id_259_country_senegal_n_4'),
(1067, 259, 5, '/images/image_id_259_country_senegal_n_5'),
(1068, 259, 6, '/images/image_id_259_country_senegal_n_6'),
(1069, 260, 1, '/images/image_id_260_country_senegal_n_1'),
(1070, 260, 2, '/images/image_id_260_country_senegal_n_2'),
(1071, 260, 3, '/images/image_id_260_country_senegal_n_3'),
(1072, 260, 4, '/images/image_id_260_country_senegal_n_4'),
(1073, 260, 5, '/images/image_id_260_country_senegal_n_5'),
(1074, 260, 6, '/images/image_id_260_country_senegal_n_6'),
(1100, 264, 1, '/images/image_id_264_country_senegal_n_1'),
(1101, 264, 2, '/images/image_id_264_country_senegal_n_2'),
(1102, 264, 3, '/images/image_id_264_country_senegal_n_3'),
(1103, 264, 4, '/images/image_id_264_country_senegal_n_4'),
(1104, 264, 5, '/images/image_id_264_country_senegal_n_5'),
(1105, 264, 6, '/images/image_id_264_country_senegal_n_6'),
(1106, 264, 7, '/images/image_id_264_country_senegal_n_7'),
(1107, 264, 8, '/images/image_id_264_country_senegal_n_8'),
(1108, 265, 1, '/images/image_id_265_country_senegal_n_1'),
(1109, 265, 2, '/images/image_id_265_country_senegal_n_2'),
(1110, 265, 3, '/images/image_id_265_country_senegal_n_3'),
(1111, 265, 4, '/images/image_id_265_country_senegal_n_4'),
(1112, 266, 1, '/images/image_id_266_country_senegal_n_1'),
(1113, 266, 2, '/images/image_id_266_country_senegal_n_2'),
(1114, 266, 3, '/images/image_id_266_country_senegal_n_3'),
(1115, 266, 4, '/images/image_id_266_country_senegal_n_4'),
(1116, 266, 5, '/images/image_id_266_country_senegal_n_5'),
(1117, 267, 1, '/images/image_id_267_country_senegal_n_1'),
(1118, 267, 2, '/images/image_id_267_country_senegal_n_2'),
(1119, 267, 3, '/images/image_id_267_country_senegal_n_3'),
(1120, 267, 4, '/images/image_id_267_country_senegal_n_4'),
(1121, 268, 1, '/images/image_id_268_country_senegal_n_1'),
(1122, 268, 2, '/images/image_id_268_country_senegal_n_2'),
(1123, 268, 3, '/images/image_id_268_country_senegal_n_3'),
(1124, 268, 4, '/images/image_id_268_country_senegal_n_4'),
(1125, 269, 1, '/images/image_id_269_country_senegal_n_1'),
(1126, 269, 2, '/images/image_id_269_country_senegal_n_2'),
(1127, 269, 3, '/images/image_id_269_country_senegal_n_3'),
(1128, 269, 4, '/images/image_id_269_country_senegal_n_4'),
(1129, 269, 5, '/images/image_id_269_country_senegal_n_5'),
(1130, 270, 1, '/images/image_id_270_country_senegal_n_1'),
(1131, 270, 2, '/images/image_id_270_country_senegal_n_2'),
(1132, 270, 3, '/images/image_id_270_country_senegal_n_3'),
(1133, 270, 4, '/images/image_id_270_country_senegal_n_4'),
(1134, 270, 5, '/images/image_id_270_country_senegal_n_5'),
(1135, 271, 1, '/images/image_id_271_country_senegal_n_1'),
(1136, 271, 2, '/images/image_id_271_country_senegal_n_2'),
(1137, 271, 3, '/images/image_id_271_country_senegal_n_3'),
(1138, 271, 4, '/images/image_id_271_country_senegal_n_4'),
(1139, 271, 5, '/images/image_id_271_country_senegal_n_5'),
(1140, 272, 1, '/images/image_id_272_country_senegal_n_1'),
(1141, 272, 2, '/images/image_id_272_country_senegal_n_2'),
(1142, 272, 3, '/images/image_id_272_country_senegal_n_3'),
(1143, 272, 4, '/images/image_id_272_country_senegal_n_4'),
(1144, 272, 5, '/images/image_id_272_country_senegal_n_5'),
(1145, 273, 1, '/images/image_id_273_country_senegal_n_1'),
(1146, 273, 2, '/images/image_id_273_country_senegal_n_2'),
(1147, 273, 3, '/images/image_id_273_country_senegal_n_3'),
(1148, 273, 4, '/images/image_id_273_country_senegal_n_4'),
(1149, 273, 5, '/images/image_id_273_country_senegal_n_5'),
(1150, 273, 6, '/images/image_id_273_country_senegal_n_6'),
(1151, 274, 1, '/images/image_id_274_country_senegal_n_1'),
(1152, 274, 2, '/images/image_id_274_country_senegal_n_2'),
(1153, 274, 3, '/images/image_id_274_country_senegal_n_3'),
(1154, 274, 4, '/images/image_id_274_country_senegal_n_4'),
(1155, 274, 5, '/images/image_id_274_country_senegal_n_5'),
(1156, 275, 1, '/images/image_id_275_country_senegal_n_1'),
(1157, 275, 2, '/images/image_id_275_country_senegal_n_2'),
(1158, 275, 3, '/images/image_id_275_country_senegal_n_3'),
(1159, 275, 4, '/images/image_id_275_country_senegal_n_4'),
(1160, 276, 1, '/images/image_id_276_country_senegal_n_1'),
(1161, 276, 2, '/images/image_id_276_country_senegal_n_2'),
(1162, 276, 3, '/images/image_id_276_country_senegal_n_3'),
(1163, 276, 4, '/images/image_id_276_country_senegal_n_4'),
(1164, 276, 5, '/images/image_id_276_country_senegal_n_5'),
(1165, 276, 6, '/images/image_id_276_country_senegal_n_6'),
(1166, 277, 1, '/images/image_id_277_country_senegal_n_1'),
(1167, 277, 2, '/images/image_id_277_country_senegal_n_2'),
(1168, 277, 3, '/images/image_id_277_country_senegal_n_3'),
(1169, 277, 4, '/images/image_id_277_country_senegal_n_4'),
(1170, 277, 5, '/images/image_id_277_country_senegal_n_5'),
(1171, 278, 1, '/images/image_id_278_country_senegal_n_1'),
(1172, 278, 2, '/images/image_id_278_country_senegal_n_2'),
(1173, 278, 3, '/images/image_id_278_country_senegal_n_3'),
(1174, 278, 4, '/images/image_id_278_country_senegal_n_4'),
(1175, 279, 1, '/images/image_id_279_country_senegal_n_1'),
(1176, 279, 2, '/images/image_id_279_country_senegal_n_2'),
(1177, 279, 3, '/images/image_id_279_country_senegal_n_3'),
(1178, 279, 4, '/images/image_id_279_country_senegal_n_4'),
(1179, 279, 5, '/images/image_id_279_country_senegal_n_5'),
(1180, 280, 1, '/images/image_id_280_country_senegal_n_1'),
(1181, 280, 2, '/images/image_id_280_country_senegal_n_2'),
(1182, 280, 3, '/images/image_id_280_country_senegal_n_3'),
(1183, 280, 4, '/images/image_id_280_country_senegal_n_4'),
(1184, 281, 1, '/images/image_id_281_country_senegal_n_1'),
(1185, 281, 2, '/images/image_id_281_country_senegal_n_2'),
(1186, 281, 3, '/images/image_id_281_country_senegal_n_3'),
(1187, 282, 1, '/images/image_id_282_country_senegal_n_1'),
(1188, 282, 2, '/images/image_id_282_country_senegal_n_2'),
(1189, 282, 3, '/images/image_id_282_country_senegal_n_3'),
(1190, 282, 4, '/images/image_id_282_country_senegal_n_4'),
(1191, 283, 1, '/images/image_id_283_country_senegal_n_1'),
(1192, 283, 2, '/images/image_id_283_country_senegal_n_2'),
(1193, 283, 3, '/images/image_id_283_country_senegal_n_3'),
(1194, 283, 4, '/images/image_id_283_country_senegal_n_4'),
(1195, 284, 1, '/images/image_id_284_country_senegal_n_1'),
(1196, 284, 2, '/images/image_id_284_country_senegal_n_2'),
(1197, 284, 3, '/images/image_id_284_country_senegal_n_3'),
(1198, 284, 4, '/images/image_id_284_country_senegal_n_4'),
(1199, 284, 5, '/images/image_id_284_country_senegal_n_5'),
(1200, 285, 1, '/images/image_id_285_country_senegal_n_1'),
(1201, 286, 1, '/images/image_id_286_country_senegal_n_1'),
(1202, 286, 2, '/images/image_id_286_country_senegal_n_2'),
(1203, 286, 3, '/images/image_id_286_country_senegal_n_3'),
(1204, 286, 4, '/images/image_id_286_country_senegal_n_4'),
(1205, 286, 5, '/images/image_id_286_country_senegal_n_5'),
(1206, 287, 1, '/images/image_id_287_country_cotedivoire_n_1'),
(1207, 287, 2, '/images/image_id_287_country_cotedivoire_n_2'),
(1208, 287, 3, '/images/image_id_287_country_cotedivoire_n_3'),
(1209, 287, 4, '/images/image_id_287_country_cotedivoire_n_4'),
(1210, 287, 5, '/images/image_id_287_country_cotedivoire_n_5'),
(1211, 287, 6, '/images/image_id_287_country_cotedivoire_n_6'),
(1212, 287, 7, '/images/image_id_287_country_cotedivoire_n_7'),
(1213, 287, 8, '/images/image_id_287_country_cotedivoire_n_8'),
(1214, 288, 1, '/images/image_id_288_country_cotedivoire_n_1'),
(1215, 288, 2, '/images/image_id_288_country_cotedivoire_n_2'),
(1216, 288, 3, '/images/image_id_288_country_cotedivoire_n_3'),
(1217, 288, 4, '/images/image_id_288_country_cotedivoire_n_4'),
(1218, 288, 5, '/images/image_id_288_country_cotedivoire_n_5'),
(1219, 288, 6, '/images/image_id_288_country_cotedivoire_n_6'),
(1220, 289, 1, '/images/image_id_289_country_cameroun_n_1'),
(1221, 289, 2, '/images/image_id_289_country_cameroun_n_2'),
(1222, 289, 3, '/images/image_id_289_country_cameroun_n_3'),
(1223, 289, 4, '/images/image_id_289_country_cameroun_n_4'),
(1224, 289, 5, '/images/image_id_289_country_cameroun_n_5'),
(1225, 289, 6, '/images/image_id_289_country_cameroun_n_6'),
(1226, 290, 1, '/images/image_id_290_country_cameroun_n_1'),
(1227, 290, 2, '/images/image_id_290_country_cameroun_n_2'),
(1228, 290, 3, '/images/image_id_290_country_cameroun_n_3'),
(1229, 291, 1, '/images/image_id_291_country_senegal_n_1'),
(1230, 291, 2, '/images/image_id_291_country_senegal_n_2'),
(1231, 291, 3, '/images/image_id_291_country_senegal_n_3'),
(1232, 291, 4, '/images/image_id_291_country_senegal_n_4'),
(1233, 291, 5, '/images/image_id_291_country_senegal_n_5'),
(1234, 292, 1, '/images/image_id_292_country_senegal_n_1'),
(1235, 292, 2, '/images/image_id_292_country_senegal_n_2'),
(1236, 292, 3, '/images/image_id_292_country_senegal_n_3'),
(1237, 292, 4, '/images/image_id_292_country_senegal_n_4'),
(1238, 292, 5, '/images/image_id_292_country_senegal_n_5'),
(1239, 292, 6, '/images/image_id_292_country_senegal_n_6'),
(1240, 293, 1, '/images/image_id_293_country_senegal_n_1'),
(1241, 293, 2, '/images/image_id_293_country_senegal_n_2'),
(1242, 293, 3, '/images/image_id_293_country_senegal_n_3'),
(1243, 293, 4, '/images/image_id_293_country_senegal_n_4'),
(1244, 294, 1, '/images/image_id_294_country_senegal_n_1'),
(1245, 294, 2, '/images/image_id_294_country_senegal_n_2'),
(1246, 294, 3, '/images/image_id_294_country_senegal_n_3'),
(1247, 294, 4, '/images/image_id_294_country_senegal_n_4'),
(1248, 294, 5, '/images/image_id_294_country_senegal_n_5'),
(1249, 294, 6, '/images/image_id_294_country_senegal_n_6'),
(1250, 294, 7, '/images/image_id_294_country_senegal_n_7'),
(1251, 294, 8, '/images/image_id_294_country_senegal_n_8'),
(1252, 295, 1, '/images/image_id_295_country_senegal_n_1'),
(1253, 295, 2, '/images/image_id_295_country_senegal_n_2'),
(1254, 295, 3, '/images/image_id_295_country_senegal_n_3'),
(1255, 295, 4, '/images/image_id_295_country_senegal_n_4'),
(1256, 296, 1, '/images/image_id_296_country_senegal_n_1'),
(1257, 296, 2, '/images/image_id_296_country_senegal_n_2'),
(1258, 296, 3, '/images/image_id_296_country_senegal_n_3'),
(1259, 296, 4, '/images/image_id_296_country_senegal_n_4'),
(1260, 296, 5, '/images/image_id_296_country_senegal_n_5'),
(1261, 296, 6, '/images/image_id_296_country_senegal_n_6'),
(1262, 296, 7, '/images/image_id_296_country_senegal_n_7'),
(1263, 296, 8, '/images/image_id_296_country_senegal_n_8'),
(1264, 296, 9, '/images/image_id_296_country_senegal_n_9'),
(1265, 296, 10, '/images/image_id_296_country_senegal_n_10'),
(1266, 297, 1, '/images/image_id_297_country_senegal_n_1'),
(1267, 297, 2, '/images/image_id_297_country_senegal_n_2'),
(1268, 297, 3, '/images/image_id_297_country_senegal_n_3'),
(1269, 297, 4, '/images/image_id_297_country_senegal_n_4'),
(1270, 297, 5, '/images/image_id_297_country_senegal_n_5'),
(1271, 297, 6, '/images/image_id_297_country_senegal_n_6'),
(1272, 297, 7, '/images/image_id_297_country_senegal_n_7'),
(1273, 298, 1, '/images/image_id_298_country_senegal_n_1'),
(1274, 298, 2, '/images/image_id_298_country_senegal_n_2'),
(1275, 298, 3, '/images/image_id_298_country_senegal_n_3'),
(1276, 298, 4, '/images/image_id_298_country_senegal_n_4'),
(1277, 299, 7, '/images/image_id_299_country_senegal_n_1'),
(1278, 299, 8, '/images/image_id_299_country_senegal_n_2'),
(1279, 299, 1, '/images/image_id_299_country_senegal_n_3'),
(1280, 299, 2, '/images/image_id_299_country_senegal_n_4'),
(1281, 299, 3, '/images/image_id_299_country_senegal_n_5'),
(1282, 299, 4, '/images/image_id_299_country_senegal_n_6'),
(1283, 299, 5, '/images/image_id_299_country_senegal_n_7'),
(1284, 299, 6, '/images/image_id_299_country_senegal_n_8'),
(1285, 299, NULL, '/images/image_id_299_country_senegal_n_9'),
(1286, 299, NULL, '/images/image_id_299_country_senegal_n_10'),
(1287, 300, 1, '/images/image_id_300_country_senegal_n_1'),
(1288, 300, 2, '/images/image_id_300_country_senegal_n_2'),
(1289, 300, 3, '/images/image_id_300_country_senegal_n_3'),
(1290, 300, 4, '/images/image_id_300_country_senegal_n_4'),
(1291, 301, 1, '/images/image_id_301_country_senegal_n_1'),
(1292, 301, 2, '/images/image_id_301_country_senegal_n_2'),
(1293, 301, 3, '/images/image_id_301_country_senegal_n_3'),
(1294, 301, 4, '/images/image_id_301_country_senegal_n_4'),
(1300, 304, 1, '/images/image_id_304_country_congo_n_1'),
(1301, 304, 2, '/images/image_id_304_country_congo_n_2'),
(1302, 304, 3, '/images/image_id_304_country_congo_n_3'),
(1303, 304, 4, '/images/image_id_304_country_congo_n_4'),
(1304, 304, 5, '/images/image_id_304_country_congo_n_5'),
(1305, 304, 6, '/images/image_id_304_country_congo_n_6'),
(1306, 304, 7, '/images/image_id_304_country_congo_n_7'),
(1307, 305, 1, '/images/image_id_305_country_congo_n_1'),
(1308, 305, 2, '/images/image_id_305_country_congo_n_2'),
(1309, 305, 3, '/images/image_id_305_country_congo_n_3'),
(1310, 305, 4, '/images/image_id_305_country_congo_n_4'),
(1311, 305, 5, '/images/image_id_305_country_congo_n_5'),
(1312, 305, 6, '/images/image_id_305_country_congo_n_6'),
(1313, 305, 7, '/images/image_id_305_country_congo_n_7'),
(1314, 305, 8, '/images/image_id_305_country_congo_n_8'),
(1315, 305, 9, '/images/image_id_305_country_congo_n_9'),
(1316, 305, 10, '/images/image_id_305_country_congo_n_10'),
(1325, 307, 1, '/images/image_id_307_country_senegal_n_1'),
(1326, 307, 2, '/images/image_id_307_country_senegal_n_2'),
(1327, 307, 3, '/images/image_id_307_country_senegal_n_3'),
(1328, 307, 4, '/images/image_id_307_country_senegal_n_4'),
(1329, 307, 5, '/images/image_id_307_country_senegal_n_5'),
(1330, 307, 6, '/images/image_id_307_country_senegal_n_6'),
(1331, 307, 7, '/images/image_id_307_country_senegal_n_7'),
(1332, 307, 8, '/images/image_id_307_country_senegal_n_8'),
(1333, 307, 9, '/images/image_id_307_country_senegal_n_9'),
(1334, 307, 10, '/images/image_id_307_country_senegal_n_10'),
(1339, 309, 1, '/images/image_id_309_country_senegal_n_1'),
(1340, 309, 2, '/images/image_id_309_country_senegal_n_2'),
(1341, 309, 3, '/images/image_id_309_country_senegal_n_3'),
(1342, 309, 4, '/images/image_id_309_country_senegal_n_4'),
(1343, 309, 5, '/images/image_id_309_country_senegal_n_5'),
(1348, 311, 1, '/images/image_id_311_country_senegal_n_1'),
(1349, 311, 2, '/images/image_id_311_country_senegal_n_2'),
(1350, 311, 3, '/images/image_id_311_country_senegal_n_3'),
(1351, 311, 4, '/images/image_id_311_country_senegal_n_4'),
(1352, 311, 5, '/images/image_id_311_country_senegal_n_5'),
(1353, 312, 1, '/images/image_id_312_country_senegal_n_1'),
(1354, 312, 2, '/images/image_id_312_country_senegal_n_2'),
(1355, 312, 3, '/images/image_id_312_country_senegal_n_3'),
(1356, 312, 4, '/images/image_id_312_country_senegal_n_4'),
(1357, 312, 5, '/images/image_id_312_country_senegal_n_5'),
(1358, 312, 6, '/images/image_id_312_country_senegal_n_6'),
(1359, 312, 7, '/images/image_id_312_country_senegal_n_7'),
(1360, 312, 8, '/images/image_id_312_country_senegal_n_8'),
(1361, 313, 1, '/images/image_id_313_country_senegal_n_1'),
(1362, 313, 2, '/images/image_id_313_country_senegal_n_2'),
(1363, 313, 3, '/images/image_id_313_country_senegal_n_3'),
(1364, 314, 1, '/images/image_id_314_country_senegal_n_1'),
(1365, 314, 2, '/images/image_id_314_country_senegal_n_2'),
(1366, 314, 3, '/images/image_id_314_country_senegal_n_3'),
(1367, 314, 4, '/images/image_id_314_country_senegal_n_4'),
(1368, 314, 5, '/images/image_id_314_country_senegal_n_5'),
(1487, 339, 1, '/images/11-24/image_id_339_country_senegal_n_1.jpg'),
(1488, 339, 2, '/images/11-24/image_id_339_country_senegal_n_2'),
(1489, 339, 3, '/images/11-24/image_id_339_country_senegal_n_3'),
(1490, 339, 4, '/images/11-24/image_id_339_country_senegal_n_4'),
(1491, 339, 5, '/images/11-24/image_id_339_country_senegal_n_5'),
(1492, 339, 6, '/images/11-24/image_id_339_country_senegal_n_6'),
(1493, 339, 7, '/images/11-24/image_id_339_country_senegal_n_7'),
(1494, 339, 8, '/images/11-24/image_id_339_country_senegal_n_8'),
(1495, 339, 9, '/images/11-24/image_id_339_country_senegal_n_9'),
(1496, 339, 10, '/images/11-24/image_id_339_country_senegal_n_10'),
(1497, 340, 1, '/images/11-24/image_id_340_country_senegal_n_1.jpg'),
(1498, 340, 2, '/images/11-24/image_id_340_country_senegal_n_2'),
(1499, 340, 3, '/images/11-24/image_id_340_country_senegal_n_3'),
(1500, 340, 4, '/images/11-24/image_id_340_country_senegal_n_4'),
(1501, 340, 5, '/images/11-24/image_id_340_country_senegal_n_5'),
(1502, 340, 6, '/images/11-24/image_id_340_country_senegal_n_6'),
(1503, 340, 7, '/images/11-24/image_id_340_country_senegal_n_7'),
(1504, 340, 8, '/images/11-24/image_id_340_country_senegal_n_8'),
(1505, 340, 9, '/images/11-24/image_id_340_country_senegal_n_9'),
(1506, 340, 10, '/images/11-24/image_id_340_country_senegal_n_10'),
(1507, 340, 11, '/images/11-24/image_id_340_country_senegal_n_11'),
(1508, 340, 12, '/images/11-24/image_id_340_country_senegal_n_12'),
(1509, 340, 13, '/images/11-24/image_id_340_country_senegal_n_13'),
(1510, 340, 14, '/images/11-24/image_id_340_country_senegal_n_14'),
(1511, 340, 15, '/images/11-24/image_id_340_country_senegal_n_15'),
(1512, 340, 16, '/images/11-24/image_id_340_country_senegal_n_16'),
(1513, 340, 17, '/images/11-24/image_id_340_country_senegal_n_17'),
(1514, 340, 18, '/images/11-24/image_id_340_country_senegal_n_18'),
(1515, 340, 19, '/images/11-24/image_id_340_country_senegal_n_19'),
(1516, 340, 20, '/images/11-24/image_id_340_country_senegal_n_20'),
(1517, 341, 1, '/images/11-24/image_id_341_country_senegal_n_1.jpg'),
(1518, 341, 2, '/images/11-24/image_id_341_country_senegal_n_2'),
(1519, 341, 3, '/images/11-24/image_id_341_country_senegal_n_3'),
(1520, 341, 4, '/images/11-24/image_id_341_country_senegal_n_4'),
(1521, 341, 5, '/images/11-24/image_id_341_country_senegal_n_5'),
(1522, 341, 6, '/images/11-24/image_id_341_country_senegal_n_6'),
(1523, 341, 7, '/images/11-24/image_id_341_country_senegal_n_7'),
(1524, 341, 8, '/images/11-24/image_id_341_country_senegal_n_8'),
(1525, 341, 9, '/images/11-24/image_id_341_country_senegal_n_9'),
(1526, 341, 10, '/images/11-24/image_id_341_country_senegal_n_10'),
(1527, 342, 1, '/images/11-24/image_id_342_country_senegal_n_1.jpg'),
(1528, 342, 2, '/images/11-24/image_id_342_country_senegal_n_2'),
(1529, 342, 3, '/images/11-24/image_id_342_country_senegal_n_3'),
(1530, 343, 1, '/images/11-24/image_id_343_country_senegal_n_1.jpg'),
(1531, 343, 2, '/images/11-24/image_id_343_country_senegal_n_2'),
(1532, 343, 3, '/images/11-24/image_id_343_country_senegal_n_3'),
(1533, 343, 4, '/images/11-24/image_id_343_country_senegal_n_4');

-- --------------------------------------------------------

--
-- Table structure for table `listing_locations`
--

CREATE TABLE `listing_locations` (
  `id` int(11) NOT NULL,
  `listing_id` int(11) DEFAULT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `listing_locations`
--

INSERT INTO `listing_locations` (`id`, `listing_id`, `latitude`, `longitude`) VALUES
(24, 339, 14.72435482, -17.47056866);

-- --------------------------------------------------------

--
-- Table structure for table `listing_seo_info`
--

CREATE TABLE `listing_seo_info` (
  `id` int(11) NOT NULL,
  `listing_id` int(11) DEFAULT NULL,
  `custom_title` varchar(255) DEFAULT NULL,
  `meta_description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `listing_seo_info`
--

INSERT INTO `listing_seo_info` (`id`, `listing_id`, `custom_title`, `meta_description`) VALUES
(1, 22, 'Appartement à louer à PK7 - Confort et commodités', 'Profitez d\'un appartement confortable à PK7, face à l\'école Beeli. 1 chambre, salon, cuisine, salle de bain. Électricité et eau gratuites. Loyer: 27 000 FCFA/mois.'),
(2, 23, 'Appartement meublé haut standing à Cité Plage - Nuitée 30 000 MRU', 'Appartement meublé haut standing à Cité Plage, Nouakchott. Parfait pour un séjour confortable. 30 000 MRU/nuitée.'),
(3, 24, 'Maison à vendre/louer 6ème - 4 appartements, boutique, douche, cuisine', 'Grande maison à vendre/louer à 6ème, Nouakchott. 4 appartements, boutique, douche, cuisine. Vente: 25 millions MRU. Location: 220 000 MRU/mois.'),
(4, 25, 'Appartement meublé Cité Plage - 2 chambres, salon, balcon', 'Appartement meublé 2 chambres, salon, balcon à Cité Plage, Nouakchott. Climatisé, proche Rim Gaz. 200 000 MRU/mois.'),
(5, 26, 'Grande villa duplex TVZ - 9 pièces, cour, parking', 'Grande villa duplex à louer à TVZ, Nouakchott. 9 pièces, cour, parking. Idéale pour bureaux ou résidence. 50 000 MRU/mois.'),
(6, 27, 'Studio à louer Cité Plage - 2 chambres, séjour, 2 balcons', 'Studio 2 chambres, séjour, 2 balcons à Cité Plage, Nouakchott. Près du Total et des pompiers. 80 000 MRU/mois. Dépôt: 3 mois.'),
(7, 28, 'Duplex luxueux NKC - 150m route Nouadhibou, tout équipé', 'Duplex luxueux à louer à NKC, Nouakchott. Technologies modernes, confort maximal. Vide: 55 000 MRU/mois. Meublé: 70 000 MRU/mois.'),
(8, 29, 'Maison à vendre Sokogim Ksar - 1000m², 4 chambres, 5 salons, piscine', 'Maison à vendre de 1000m² à Sokogim Ksar, Nouakchott. 4 chambres avec SDB, 5 salons, piscine. 15 millions MRU. Location: 200 000 MRU/mois.'),
(9, 30, 'Appartements meublés à louer Kinshasa-Gombe - 2 chambres, cuisine, parking', 'Deux appartements meublés à louer à Kinshasa-Gombe, RDC. 2 chambres, cuisine, parking. 1 200 $/mois. Sécurité 24/7, électricité stable, eau courante.'),
(10, 31, 'Appartement climatisé à louer à Kinshasa/Huilerie - 3 chambres, salon, salle à manger, parking', 'Appartement 3 chambres à Kinshasa/Huilerie. Climatisé, parking. 750 $/mois.'),
(11, 32, 'Appartement 2 chambres à louer à Ngaliema - Salon, salle à manger, cuisine équipée, parking', 'Appartement 2 chambres à Ngaliema, Kinshasa. Climatisé, parking. 550 $/mois.'),
(12, 33, 'Appartement 3 chambres à louer à Limete - Jardin, vérandas, parking', 'Appartement 3 chambres à Limete, Kinshasa. Climatisé, jardin, parking. 1 250 $/mois.'),
(13, 34, 'Appartement meublé 2 chambres à louer à Gombe - Terrasse, climatisé', 'Appartement meublé 2 chambres à Gombe, Kinshasa. Terrasse, climatisé. 120 $/jour (2 chambres) ou 80 $/jour (1 chambre).'),
(14, 35, 'Appartement 3 chambres vide à louer à Limete - Parking', 'Appartement 3 chambres vide à Limete, Kinshasa. Parking. 500 $/mois.'),
(15, 36, 'Studio à louer à Mbudi - Parking, eau stable', 'Studio à louer à Mbudi, Kinshasa. Parking, eau stable. 110 $/mois.'),
(16, 37, 'Appartement duplex 3 chambres à louer à Kinshasa - Parking, climatisé', 'Appartement duplex 3 chambres à Kinshasa. Parking, climatisé. 2 000 $/mois.'),
(17, 38, 'Appartement 3 chambres à louer à Ngaliema - Parking, eau & électricité stables', 'Appartement 3 chambres à Ngaliema, Kinshasa. Parking, eau & électricité stables. 450 $/mois.'),
(18, 39, 'Villa duplex 3 chambres à louer à Ngaliema - Garage, piscine', 'Villa duplex 3 chambres à Ngaliema, Kinshasa. Garage, piscine. 2 000 $/mois.'),
(19, 40, 'Maison 2 chambres à louer à Yaoundé - Parking', 'Maison 2 chambres à Yaoundé, Cameroun. Parking. 90 000 FCFA/mois.'),
(20, 41, 'Studio meublé à louer à Yaoundé - Carrefour Bastos', 'Studio meublé 1 chambre à Yaoundé. Parking, proche supermarché. 25 000 FCFA/nuit.'),
(21, 42, 'Studio meublé à louer à Yaoundé - Damas', 'Studio meublé à Yaoundé - Damas. Climatisé, WiFi. 20 000 FCFA/jour.'),
(22, 43, 'F2 meublé à louer à Yaoundé - Bastos', 'F2 meublé à Yaoundé - Bastos. Climatisé, parking, salle de sport. 40 000 FCFA/jour.'),
(23, 44, 'Appartement haut standing à louer à Yaoundé - Etoameki', 'Appartement 2 chambres à Yaoundé - Etoameki. Parking, eau chaude. 170 000 FCFA/mois.'),
(24, 45, 'Studio moderne à louer à Yaoundé - Fougerol', 'Studio moderne à Yaoundé - Fougerol. Parking, forage. 50 000 FCFA/jour.'),
(25, 46, 'Studio moderne à louer à Yaoundé - Nkoabang', 'Studio moderne à Yaoundé - Nkoabang. Parking. 50 000 FCFA/jour.'),
(26, 47, 'Appartement moderne à louer à Yaoundé - Nkoabang', 'Appartement 2 chambres à Yaoundé - Nkoabang. Parking, forage. 80 000 FCFA/jour.'),
(27, 48, 'Appartement haut standing à louer à Yaoundé - Makepe', 'Appartement 2 chambres à Yaoundé - Makepe. Parking, forage, gardien. 80 000 FCFA/jour.'),
(28, 49, 'Magnifique petite villa à louer à Yaoundé - Fouda', 'Villa 3 chambres à Yaoundé - Fouda. Parking, forage. 350 000 FCFA/mois.'),
(29, 50, 'Location d\'une mini villa à Niamey - Niamey2000', 'Villa 3 chambres à Niamey - Niamey2000. Parking. 80 000 FCFA/mois.'),
(30, 51, 'Une très belle maison à vendre à Niamey - Koubia', 'Maison 3 chambres à Niamey - Koubia. Cour pavée. 50 000 000 FCFA.'),
(31, 52, 'Une maison à louer à Niamey - Francophonie', 'Maison 3 chambres à Niamey - Francophonie. Parking, terrasse. 300 000 FCFA/mois.'),
(32, 53, 'Location d\'une chambre à Niamey - Niamey 2000', 'Chambre à Niamey - Niamey 2000. Douche interne et externe. 35 000 FCFA/mois.'),
(33, 54, 'Location d\'une maison à étage à Niamey - Niamey 2000', 'Maison 4 chambres à Niamey - Niamey 2000. Parking, terrasse. 125 000 FCFA/mois.'),
(34, 55, 'Location d\'une maison à Niamey - Sonuci', 'Maison 3 chambres à Niamey - Sonuci. Parking, douche visiteurs. 150 000 FCFA/mois.'),
(35, 56, 'Mise en location d\'une maison en étage à Niamey - Niamey 2000', 'Maison 4 chambres à Niamey - Niamey 2000. Parking, dépendance. 150 000 FCFA/mois.'),
(36, 57, '1 chambre salon à louer à Niamey - Goudelle', 'Chambre à Niamey - Goudelle. Cour unique. 40 000 FCFA/mois.'),
(37, 58, 'Des chambres salon nouvellement construit à louer à Niamey - Niamey 2000', 'Chambre à Niamey - Niamey 2000. Douche interne, cuisine interne. 40 000 FCFA/mois.'),
(38, 59, 'Location d\'une maison en dalle à Niamey - Niamey 2000', 'Maison 3 chambres à Niamey - Niamey 2000. Climatisée, terrasse, cour pavée. 100 000 FCFA/mois.'),
(39, 60, 'Appartement meublé à louer à Bamako - Aci 2000', 'Appartement meublé 2 chambres à louer à Bamako - Aci 2000. Garage, sécurisé. 30 000 FCFA/nuit.'),
(40, 61, 'Villa 3 chambres à louer à Bamako - Tchimbamba', 'Villa 3 chambres à Bamako - Tchimbamba. Climatisée, cour, garage. 200 000 FCFA/mois.'),
(41, 62, 'Appartement chambre salon à louer à Bamako - Sebenicoro', 'Appartement 1 chambre à louer à Bamako - Sebenicoro. Cuisine, toilette. 20 000 FCFA/jour ou 350 000 FCFA/mois.'),
(42, 63, 'Appartement 3 chambres à louer à Bamako - ZERNY', 'Appartement 3 chambres à louer à Bamako - ZERNY. Eau, électricité, parking. 125 000 FCFA/mois.'),
(43, 64, 'Appartements séparés à louer à Bamako - Siracoro cité trésor', 'Appartements 2 chambres à louer à Bamako - Siracoro cité trésor. 2 douches, cuisine, magasin. 100 000 FCFA/mois.'),
(44, 65, 'Appartement meublé 3 chambres à louer à Bamako - Sotuba Aci', 'Appartement meublé 3 chambres à louer à Bamako - Sotuba Aci. Garage, salle de gym, haute standing. 30 000 FCFA/jour.'),
(45, 66, 'Villa 3 chambres à louer à Bamako - cité Tellem', 'Villa 3 chambres à louer à Bamako - cité Tellem. Cuisine, annexes, garage. 300 000 FCFA/mois.'),
(46, 67, 'Villa 3 chambres à louer à Bamako - Sebenikoro', 'Villa 3 chambres à louer à Bamako - Sebenikoro. Annexes. 275 000 FCFA/mois.'),
(47, 68, 'Appartement 3 chambres à louer à Bamako - Magnabougou Corniche', 'Appartement 3 chambres à louer à Bamako - Magnabougou Corniche. 2 douches, cuisine, annexes. 350 000 FCFA/mois.'),
(48, 70, 'Vente Duplex 7 pièces à Abidjan - COCODY RIVIERA', 'Duplex 7 pièces à vendre à Abidjan - COCODY RIVIERA. 3 chambres avec salle d\'eau, 2 séjours, cuisine africaine et européenne, salle à manger, garage 2 voitures. 350 000 000 FCFA.'),
(49, 71, 'Vente Villas 4 pièces à Abidjan - Anyama', 'Villas 4 pièces à vendre à Abidjan - Anyama. 200 m², possibilité de paiement échelonné. 35 000 000 FCFA.'),
(50, 72, 'Appartement 3 pièces à louer à Abidjan - cocody angré', 'Appartement 3 pièces à louer à Abidjan - cocody angré. Cour, cuisine, buanderie, chauffe-eau, séjour, 2 chambres autonomes. 380 000 FCFA/mois.'),
(51, 73, 'Location Penthouse 5 pièces à Abidjan - 2 PLATEAUX', 'Penthouse 5 pièces à louer à Abidjan - 2 PLATEAUX. 4 chambres autonomes, toilette visiteurs, terrasses, cuisine semi-équipée, vue panoramique, ascenseur, groupe électrogène, réserve d\'eau, parking interne et externe, sécurité 24/24. 1 500 000 FCFA/mois.'),
(52, 74, 'Résidence meublée 4 pièces à louer à Abidjan - Riviera 3, Bonoumin', 'Résidence meublée 4 pièces à louer à Abidjan - Riviera 3, Bonoumin. Climatisation, salle de bain privative, Netflix, Internet, TV par câble, machine à laver, cuisinière, conciergerie, surveillance. 140 000 FCFA/nuit.'),
(53, 75, 'Vente Villas 5 pièces à Abidjan - Cité Aralia', 'Villas 5 pièces à vendre à Abidjan - Cité Aralia. 294,10 m², chambres autonomes, terrasse, espace piscine et jardin, garage. 75 000 000 FCFA l\'unité.'),
(54, 76, 'Villa 4 chambres à louer à Abidjan - Riviera golf beverly hills', 'Villa 4 chambres à louer à Abidjan - Riviera golf beverly hills. 1 bureau, séjour, salle à manger, cuisine, jardin, piscine, parking. 4 000 000 FCFA/mois.'),
(55, 77, 'Villa 4 pièces à louer à Abidjan - Bingerville laurier20', 'Villa 4 pièces à louer à Abidjan - Bingerville laurier20. Terrasse, cour arrière, buanderie. 200 000 FCFA/mois.'),
(56, 78, 'Appartement 2 pièces à louer à Abidjan - Riviera Faya', 'Appartement 2 pièces à louer à Abidjan - Riviera Faya. Cour avant et arrière. 170 000 FCFA/mois.'),
(57, 79, 'Villa 3 pièces à louer à Abidjan - Bingerville', 'Villa 3 pièces à louer à Abidjan - Bingerville. Cour avant et arrière, salon, chambres, buanderie. 200 000 FCFA/mois.'),
(58, 80, 'Appartement F4 à louer à Dakar - Sud foire', 'Appartement F4 à louer à Dakar - Sud foire. 3 chambres, salon, cuisine, climatisé. 360 000 FCFA/mois.'),
(59, 81, 'Appartement 3 chambres à louer à Dakar - Ouakam cite avion', 'Appartement 3 chambres à louer à Dakar - Ouakam cite avion. 2 salles de bain, salon, cuisine. 275 000 FCFA/mois.'),
(60, 82, 'Studio meublé climatisé à louer à Dakar - Almadies', 'Studio meublé climatisé à louer à Dakar - Almadies. Nuitée : 30 000 FCFA. Appartement 2 chambres meublé à louer : Nuitée 35 000 FCFA.'),
(61, 83, 'Chambre meublée à louer à Dakar - Mamelles', 'Chambre meublée à louer à Dakar - Mamelles. 15 000 FCFA la journée ou la nuitée.'),
(62, 84, 'Chambre meublée à louer à Dakar - Ouakam', 'Chambre meublée à louer à Dakar - Ouakam. 8 000 FCFA la nuitée.'),
(63, 85, 'Villa 10 pièces à louer à Dakar - Almadies', 'Villa 10 pièces à louer à Dakar - Almadies. 7 chambres, 3 salons, 9 toilettes, garage, cour avant et arrière. 600 000 FCFA/mois.'),
(64, 86, 'Appartement meublé 2 chambres à louer à Dakar - Ouakam', 'Appartement meublé 2 chambres à louer à Dakar - Ouakam. Salle de bain principale avec climatisation, chambre simple avec ventilateur, salon, cuisine, toilette visiteur, espace familial, balcon. 25 000 FCFA la nuitée ou 450 000 FCFA/mois.'),
(65, 87, 'Chambres meublées à louer à Dakar - Yoff ocean', 'Chambres meublées à louer à Dakar - Yoff ocean. 10 000 FCFA la journée ou la nuitée.'),
(66, 88, 'Duplex 4 chambres à louer à Dakar - Ouakam', 'Duplex 4 chambres à louer à Dakar - Ouakam. Cuisine américaine, balcon, cour, sous-sol, terrasse, chambres avec salle de bain, gardiennage, suppresseur, réservoir d\'eau. 1 200 000 FCFA/mois.'),
(67, 89, 'Appartement 3 chambres à louer à Dakar - Ouakam', 'Appartement 3 chambres à louer à Dakar - Ouakam. Dressing, salon, cuisine équipée, balcon, toilette visiteur, gardiennage, suppresseur. 380 000 FCFA/mois.'),
(68, 90, 'Chambre meublée à louer à Dakar - Mamelles', 'Chambre meublée à louer à Dakar - Mamelles. 15 000 FCFA la journée ou la nuitée.'),
(69, 91, 'Chambre meublée à louer à Ouest Foire, Dakar', 'Chambre meublée à louer à Ouest Foire, Dakar. 10 000 FCFA la nuitée.'),
(70, 92, 'Chambres et studios meublés à louer à Ouakam, Dakar', 'Chambres et studios meublés à louer à Ouakam, Dakar. A partir de 17 500 FCFA la nuitée.'),
(71, 93, 'Chambre meublée avec salle de bain à louer à Ouest Foire, Dakar', 'Chambre meublée avec salle de bain à louer à Ouest Foire, Dakar. 13 000 FCFA par mois.'),
(72, 94, 'Chambre meublée à louer à Ouakam, Dakar', 'Chambre meublée à louer à Ouakam, Dakar. 8 000 FCFA la nuitée.'),
(73, 95, 'Chambres meublées à louer à Ouest Foire, Dakar', 'Chambres meublées à louer à Ouest Foire, Dakar. A partir de 10 000 FCFA la nuitée.'),
(74, 96, 'Chambres meublées de qualité à louer à Ouakam, Dakar', 'Chambres meublées de qualité à louer à Ouakam, Dakar. Tarifs variables selon le type de chambre.'),
(75, 97, 'Studio meublé à louer à Nord Foire, Dakar', 'Studio meublé à louer à Nord Foire, Dakar. 25 000 FCFA par jour (minimum 48 heures).'),
(76, 98, 'Appartement meublé de standing à louer à Ngor Almadies, Dakar', 'Appartement meublé de standing à louer à Ngor Almadies, Dakar. 30 000 FCFA par nuitée (électricité en sus).'),
(77, 99, 'Studio et appartement meublés à louer à Cité Plage, Nouakchott', 'Studio et appartement meublés à louer à Cité Plage, Nouakchott. 2 500 MRU par nuitée.'),
(78, 100, 'Villa d\'Angle à louer à Cambérène 2, Dakar', 'Villa d\'Angle à louer à Cambérène 2, Dakar. 210 000 000 FCFA.'),
(79, 101, 'Appartement 3 chambres à louer à Almadies, Dakar', 'Appartement 3 chambres à louer à Almadies, Dakar. 850 000 FCFA par mois.'),
(80, 102, 'Appartements F3 et F4 à louer à Almadies, Dakar', 'Appartements F3 et F4 à louer à Almadies, Dakar. F3: 650 000 FCFA par mois, F4: 850 000 FCFA par mois.'),
(81, 103, 'Villa avec piscine et vue panoramique sur l\'océan à louer à Almadies, Dakar', 'Villa avec piscine et vue panoramique sur l\'océan à louer à Almadies, Dakar. 2 000 000 FCFA par mois.'),
(82, 104, 'Chambres simples à louer à Saint-Louis Boudiouck', 'Chambres simples à louer à Saint-Louis Boudiouck. A partir de 40 000 FCFA par mois.'),
(83, 105, 'Villa de style canadien à louer à Nouakchott', 'Villa de style canadien à louer à Nouakchott. 85 000 MRU par mois.'),
(84, 106, 'Auberge Café Tunisie à Tevragh Zeina - Chambre Individuelle', 'Auberge Café Tunisie à Tevragh Zeina - Chambre Individuelle à partir de 800 MRU. Petit-déjeuner et transfert Aéroport/Auberge offerts.'),
(85, 107, 'Studio meublé à louer à Almadies, Dakar', 'Studio meublé de 25 m² à louer à Almadies, Dakar. 30 000 FCFA/nuitée (hors électricité).'),
(86, 108, 'Appartement meublé à louer au Sacré-Cœur, Dakar', 'Appartement meublé à louer au Sacré-Cœur, Dakar. Quartier central et animé.'),
(87, 109, 'Appartement meublé de 3 chambres à louer à Scat Urbam, Dakar', 'Appartement meublé de 3 chambres à louer à Scat Urbam, Dakar. Quartier résidentiel et calme. A partir de 4 jours, 30 000 FCFA/jour (hors électricité).'),
(88, 110, 'Appartement 2 chambres à louer à Lemba Salongo, Kinshasa', 'Appartement 2 chambres à louer à Lemba Salongo, Kinshasa. 700 000 FC/mois. Toutes commodités. Piscine. Parking sécurisé.'),
(89, 111, 'Appartement 3 chambres à louer à Gombe, Kinshasa', 'Appartement 3 chambres à louer à Gombe, Kinshasa. 3 000 USD/mois. Toutes commodités. Piscine. Parking sécurisé.'),
(90, 112, 'Maison 3 chambres à vendre à Arafat, Nouakchott', 'Maison 3 chambres à vendre à Arafat, Nouakchott. 18 000 000 FCFA.'),
(91, 124, 'Studio meublé à louer à Ouest Foire, Dakar', 'Studio meublé à louer à Ouest Foire, Dakar. 25 000 FCFA/nuitée (hors électricité).'),
(92, 129, 'Appartement F3 à louer à Ouest Foire, Dakar', 'Appartement F3 à louer à Ouest Foire, Dakar. Rez-de-chaussée. Terrasse. Gardiennage.'),
(93, 145, 'CHAMBRE MEUBLÉE  À DAKAR', 'CHAMBRE MEUBLÉE  À DAKAR à la Médina. 15 000 FCFA/jour, 360 000 FCFA/mois.'),
(94, 146, 'Chambre meublée à louer par mois à Liberté 6 Extension, Dakar', 'Chambre meublée à louer par mois à Liberté 6 Extension, Dakar. 120 000 FCFA/mois.'),
(95, 147, 'APPARTEMENT MEUBLÉ A LOUER AU VIRAGE', 'APPARTEMENT MEUBLÉ A LOUER AU VIRAGE à Ngor, Dakar. 45 000 FCFA/jour, 750 000 FCFA/mois.'),
(96, 148, 'APPARTEMENT MEUBLÉ A DAKAR', 'APPARTEMENT MEUBLÉ A DAKAR à Ngor-Almadies. 30 000 FCFA/jour.'),
(97, 149, 'APPARTEMENT F4 A LOUER', 'APPARTEMENT F4 A LOUER aux Almadies, Dakar. 450 000 FCFA/mois.'),
(98, 150, 'Appartement meublé à louer à Tevragh zeina', 'Appartement meublé à louer à Tevragh zeina, Nouakchott. 20 000 MRU/jour, 360 000 MRU/mois.'),
(99, 151, 'Appartements à louer à Nouakchott - Sahraoui', 'Appartements familiaux S2 à louer à Nouakchott, Sahraoui. 25 000 MRO/jour, 500 000 MRO/mois.'),
(100, 152, 'Résidence meublée à Yopougon, Abidjan', 'Studio meublé à louer à Yopougon Maroc Tiken Jah, Abidjan. 15 000 FCFA/jour.'),
(101, 153, 'Studio meublé à louer à Yopougon, Abidjan', 'Studio meublé à louer à Yopougon Maroc Petroci, Abidjan. 20 000 FCFA/jour.'),
(102, 154, 'Appartement à louer à Kinshasa - Lemba Camp Riche', 'Appartement 3 chambres à louer à Kinshasa, Lemba Camp Riche. 650 USD/mois.'),
(103, 155, 'Appartement meublé à louer à Kinshasa - Lemba Camp Riche', 'Appartement 1 chambre meublé à louer à Kinshasa, Lemba Camp Riche. 50 USD/jour.'),
(104, 157, 'Appartement meublé F3 à louer à Dakar - Cité Batrain', 'Appartement meublé F3 à louer à Dakar, Cité Batrain. 35 000 FCFA/nuitée, 750 000 FCFA/mois.'),
(105, 158, 'Appartement meublé à louer à Dakar - Cité Batrain', 'Appartement meublé 2 chambres à louer à Dakar, Cité Batrain. 25 000 FCFA/nuitée, 500 000 FCFA/mois.'),
(106, 159, 'Studio meublé à louer à Abidjan - Yopougon Maroc', 'Studio meublé à louer à Abidjan, Yopougon Maroc Mosque. 15 000 FCFA/jour.'),
(107, 187, 'Villa à vendre à Saly', 'Villa à vendre à Saly Diambars. 155 000 000 FCFA.'),
(108, 194, 'Appartement meublé F4 à louer à Dakar - Nord Foire', 'Appartement meublé F4 à louer à Dakar, Nord Foire. 60 000 FCFA/jour.'),
(109, 195, 'Appartement meublé à louer à Dakar - Centre ville', 'Appartement meublé 2 chambres à louer à Dakar, Centre ville. 35 000 FCFA/jour, 500 000 FCFA/mois.'),
(110, 196, 'Appartement meublé 2 pièces à louer à Yamoussoukro - Ebenezer', 'Appartement meublé 2 pièces à louer à Yamoussoukro, Ebenezer. 25 000 FCFA/weekend.'),
(111, 197, 'Appartement meublé 2 pièces à louer à Yamoussoukro - Kokrenou', 'Appartement meublé 2 pièces à louer à Yamoussoukro, Kokrenou. 25 000 FCFA/weekend.'),
(112, 198, 'Appartement haut standing à louer à Douala - Makepe', 'Appartement haut standing à louer à Douala, Makepe. 180 000 FCFA/mois.'),
(113, 199, 'Appartement meublé à louer à Yaoundé - Biyem-Assi', 'Appartement meublé à louer à Yaoundé, Biyemassi. 35 000 FCFA/jour.'),
(114, 201, 'Studio à louer à Saly - Elton', 'Studio non meublé à louer à Saly, non loin de Elton. 175 000 FCFA/mois.'),
(115, 202, 'Appartement à louer à PK7 - Électricité et eau gratuites', 'Séjournez confortablement à PK7 dans cet appartement 1 chambre avec électricité et eau gratuites !'),
(116, 208, 'Studio meublé à Riviera Palmeraie - Abidjan', 'Studio meublé standing à Riviera Palmeraie pour un séjour économique. Wifi, eau chaude, Canal+, accès facile. Tarif journalier : 25 000 FCFA.'),
(117, 209, 'Appartement meublé 3 pièces à Cité SinaTresor Abidjan', 'Appartement meublé 3 pièces de standing à Cité SinaTresor Abatta. Wifi, parking, jardin. Tarif journalier : 60 000 FCFA. Séjour minimum 3 jours.'),
(118, 211, 'Location meublée 2 chambres à Liberté 6 extension Dakar', 'Location meublée 2 chambres à Liberté 6 extension Dakar. Endroit calme et sécurisé.'),
(119, 212, 'Chambre à louer à Kounoune cité Hawo Dia Dakar', 'Chambre à louer à Kounoune cité Hawo Dia Dakar pour une longue durée (minimum une semaine). Conditions : couples mariés ou personne seule. Prix : 10 000 FCFA.'),
(120, 213, 'Appartement meublé à Logpom Charles de Gaulle Douala', 'Appartement meublé à Logpom Charles de Gaulle Douala, en bordure de route. 35 000 FCFA/nuitée.'),
(121, 214, 'Studio meublé à Douala-Mobile Guiness', 'Studio meublé climatisé avec eau chaude, Canal+, parking, gardien et service de nettoyage à Douala-Mobile Guiness. 20 000 FCFA/jour.'),
(122, 215, 'Appartement meublé 1 chambre à Lingwala Kinshasa', 'Appartement meublé 1 chambre à Lingwala Kinshasa. 70 000 FCFA/jour.'),
(123, 222, 'Appartement meublé 1 chambre à Ouakam Dakar', 'Appartement meublé 1 chambre avec cuisine équipée, accès piscine, groupe électrogène, Canal+, Wifi, chauffe-eau, sécurité 24h/24 à louer à Ouakam Dakar. 50 000 FCFA/nuitée (2 personnes max). Minimum 2 nuitées.'),
(124, 237, 'Villa 6 chambres à louer à Nianing', 'Villa 6 chambres tout confort à louer à Nianing pour des séjours en famille ou des projets d\'habitation.'),
(125, 238, 'Appartement meublé 2 pièces à Riviera Palmeraie Abidjan', 'Appartement meublé 2 pièces avec balcon, Wifi, Netflix, 2 salles d\'eau, service de chambre et sécurité à louer à Riviera Palmeraie Abidjan. 30 000 FCFA/jour.'),
(126, 259, 'Terrain 450m² à Saly Niakhniakhal', 'Terrain 450m² à Saly Niakhniakhal, à 200m de la plage et des commodités'),
(127, 260, 'Terrain 475m² à Saly Niakhniakhal', 'Terrain 475m² à Saly Niakhniakhal, à 200m de la plage et des commodités'),
(128, 264, 'Villa à vendre à Ngaparou - 5 chambres - Piscine', 'Villa R+1 de 160m² à Ngaparou avec 4 chambres, piscine, jardin et parking. Parfaite pour une famille ou un investissement immobilier.'),
(129, 265, 'Terrain 500m² à Saly - Opportunité à saisir', 'Terrain de 500m² à Saly Niakhniakhal, eau et électricité disponibles, quartier calme et habitable, proche des commerces et services. Bon pour projets immobiliers.'),
(130, 266, 'Terrain 300m² à Nguérigne - Papier délibération', 'Terrain de 300m² à Nguérigne Peulh, eau et électricité disponibles, quartier calme et résidentiel, zone d\'avenir et prisée. Bon pour projets immobiliers.'),
(131, 267, 'Terrains 225m² à Nguérigne - Papier délibération', 'Terrains de 225m² à Nguérigne Sérère, eau et électricité disponibles, quartier calme et habitable, bien placé et accessible. Bon pour projets immobiliers.'),
(132, 268, 'Terrain 450m² à Nguérigne - Papier délibération', 'Terrain de 450m² à Nguérigne Sérère, eau et électricité disponibles, quartier calme et habitable, accessible et bien placé. Bon pour projets immobiliers.'),
(133, 269, 'Terrain 300m² à la Somone - Papier délibération', 'Terrain de 300m² à la Somone, Canada, eau, électricité et internet disponibles, quartier résidentiel et calme, zone très prisée. Bon pour projets immobiliers.'),
(134, 270, 'Terrain 300m² à Mbour - Papier délibération', 'Terrain de 300m² à Mbour, Cité enseignants, eau, électricité et internet disponibles, à 5 minutes de la route nationale, quartier calme et habitable. Bon pour projets immobiliers.'),
(135, 271, 'Terrain 250m² à Mbour - Papier délibération', 'Terrain de 250m² à Mbour, Médine Extension, eau et électricité disponibles, zone calme et habitable, à 500 mètres de la route latérite de Médine. Bon pour projets immobiliers.'),
(136, 272, 'Terrain 300m² à Saly - Papier Bail Sapco', 'Terrain de 300m² à Saly Golf, viabilisé, eau et électricité disponibles, quartier calme et résidentiel, derrière le golf de Saly. Bon pour projets immobiliers et à usage d\'habitations.'),
(137, 273, 'Terrain 600m² à Saly - Papier Bail Sapco', 'Terrain de 600m² à Saly Golf, eau et électricité disponibles, quartier résidentiel et calme, zone très prisée, derrière le Golfe de Saly. Bon pour projets immobiliers!'),
(138, 274, 'Terrain 2250m² à Ngaparou - Papier délibération', 'Terrain de 2250m² à Ngaparou, eau et électricité disponibles, quartier résidentiel et calme, très bon zone et bien prisé. Adéquat pour projets immobiliers et autres.'),
(139, 275, 'Terrain 2500m² à Saly - Papier Titre foncier individuel', 'Terrain de 2500m² à Saly Portugal, première position, eau et électricité disponibles, très bien placé et accessible. Bon pour projets immobiliers.'),
(140, 276, 'Terrain 300m² à Nianing - Papier délibération', 'Terrain de 300m² à Nianing Baobabs, eau et électricité disponibles, quartier calme et habitable, pas loin des villas blanches de Nianing. Bon pour projets immobiliers.'),
(141, 277, 'Terrain 4700m² à Mbour - Papier délibération', 'Terrain de 4700m² à Mbour, Keur Balla, en face du péage, eau et électricité disponibles, très bien placé et accessible. Bon pour projets immobiliers et à usage d\'habitations.'),
(142, 278, 'Terrain 1000m² à Saly - Papier Bail', 'Terrain de 1000m² à Saly Golf, eau, électricité et internet disponibles, quartier calme et résidentiel, derrière le Golfe. Bon pour projets immobiliers et à usage d\'habitations.'),
(143, 279, 'Terrain 225m² à Nguékhokh - Papier délibération', 'Terrain de 225m² à Nguékhokh, Campement Ndolor, eau et électricité disponibles, quartier calme et habitable, non loin des commerces. Bon pour projets immobiliers.'),
(144, 280, 'Terrain 225m² à Nguékhokh - Papier délibération', 'Terrain de 225m² à Nguékhokh, Campement Ndolor, à 300 mètres de la route nationale, eau et électricité disponibles, quartier calme, bien placé et accessible. Bon pour projets immobiliers et à usage d\'habitations.'),
(145, 281, 'Appartement 2 chambres à louer à Saly - Route nationale 1', 'Appartement 2 chambres à louer à Saly, très accessible et bien placé sur la route nationale 1. Parfait pour un séjour confortable.'),
(146, 282, 'Appartement 3 chambres à louer à Saly - Route nationale 1', 'Appartement 3 chambres à louer à Saly, au 3ème étage, avec vue imprenable sur la route nationale 1. Proche de tous les commerces et services.'),
(147, 283, 'Terrains 200m² à Yéne - Papier délibération', 'Terrains de 200m² à Yéne Niangal, viabilisés, eau et électricité disponibles. Zone d\'avenir et très prisée, à 30 minutes de l\'aéroport AIBD. Bon pour projets immobiliers et à usage d\'habitations.');

-- --------------------------------------------------------

--
-- Table structure for table `locations`
--

CREATE TABLE `locations` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `city` varchar(100) NOT NULL,
  `country` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `locations`
--

INSERT INTO `locations` (`id`, `name`, `city`, `country`) VALUES
(1, 'Sud foire', 'dakar', 'senegal'),
(2, 'Ouakam cite avion', 'dakar', 'senegal'),
(3, 'Almadies', 'dakar', 'senegal'),
(4, 'Mamelles', 'dakar', 'senegal'),
(5, 'Ouakam', 'dakar', 'senegal'),
(6, 'Yoff ocean', 'dakar', 'senegal'),
(7, 'Nord Foire', 'dakar', 'senegal'),
(8, 'Ngor Almadies', 'dakar', 'senegal'),
(9, 'Cambérène 2', 'dakar', 'senegal'),
(10, 'Boudiouck', 'saint louis', 'senegal'),
(11, 'Sacré Coeur', 'dakar', 'senegal'),
(12, 'Scat Urbam', 'dakar', 'senegal'),
(13, 'Médina', 'dakar', 'senegal'),
(14, 'Liberté 6 Extension', 'dakar', 'senegal'),
(15, 'Ngor', 'dakar', 'senegal'),
(16, 'Cité Batrain', 'dakar', 'senegal'),
(17, 'Piste des Charrettes', 'saly', 'senegal'),
(18, 'Centre ville', 'dakar', 'senegal'),
(19, 'Elton', 'saly', 'senegal'),
(20, 'Cité Mbackiyou Faye Mamelles', 'dakar', 'senegal'),
(21, 'Liberté 6 extension ', 'dakar', 'senegal'),
(22, 'kounoune cité hawo dia', 'dakar', 'senegal'),
(23, 'Nianing', 'saly', 'senegal'),
(24, 'Saly', 'saly', 'senegal'),
(25, 'Saly niakhniakhal', 'saly', 'senegal'),
(26, 'Almadies', 'dakar', 'senegal'),
(27, 'Point E', 'dakar', 'senegal'),
(28, 'Ngor Almadies ', 'dakar', 'senegal'),
(29, 'Ngaparou', 'dakar', 'senegal'),
(30, 'Somone', 'saly', 'senegal'),
(31, 'Mbour', 'saly', 'senegal'),
(32, 'Pk 7', 'Nouakchott', 'Mauritanie'),
(33, 'Cité Plage', 'Nouakchott', 'Mauritanie'),
(34, '6ème', 'Nouakchott', 'Mauritanie'),
(35, 'Tevragh Zeyna', 'Nouakchott', 'Mauritanie'),
(36, 'Route de Nouadhibou', 'Nouakchott', 'Mauritanie'),
(37, 'Sokogim Ksar', 'Nouakchott', 'Mauritanie'),
(38, 'Nouakchott', 'Nouakchott', 'Mauritanie'),
(39, 'Tevragh Zeina', 'Nouakchott', 'Mauritanie'),
(40, 'Arafat', 'Nouakchott', 'Mauritanie'),
(41, 'Sahraoui', 'Nouakchott', 'Mauritanie'),
(47, 'Gombe', 'kinshasa', 'congo'),
(48, 'Huilerie', 'kinshasa', 'congo'),
(49, 'Ngaliema', 'kinshasa', 'congo'),
(50, 'Limete', 'kinshasa', 'congo'),
(51, 'Mbudi', 'kinshasa', 'congo'),
(52, 'Kinshasa', 'kinshasa', 'congo'),
(53, 'Lemba Salongo', 'kinshasa', 'congo'),
(54, 'Lemba Camp Riche', 'kinshasa', 'congo'),
(62, 'Emana', 'yaoundé', 'cameroun'),
(63, 'Bastos', 'yaoundé', 'cameroun'),
(64, 'Damas', 'yaoundé', 'cameroun'),
(65, 'Etoameki', 'yaoundé', 'cameroun'),
(66, 'Fougerol', 'yaoundé', 'cameroun'),
(67, 'Nkoabang', 'yaoundé', 'cameroun'),
(68, 'Makepe', 'yaoundé', 'cameroun'),
(69, 'Fouda', 'yaoundé', 'cameroun'),
(70, 'Biyem-Assi', 'yaoundé', 'cameroun'),
(77, 'Niamey 2000', 'niamey', 'niger'),
(78, 'Koubia', 'niamey', 'niger'),
(79, 'Francophonie', 'niamey', 'niger'),
(80, '', 'niamey', 'niger'),
(81, 'Sonuci', 'niamey', 'niger'),
(82, 'Goudelle', 'niamey', 'niger'),
(84, 'Aci 2000', 'bamako', 'mali'),
(85, 'Tchimbamba', 'bamako', 'mali'),
(86, 'Sebenicoro', 'bamako', 'mali'),
(87, 'Zerny', 'bamako', 'mali'),
(88, 'Siracoro Cité Trésor', 'bamako', 'mali'),
(89, 'Sotuba Aci', 'bamako', 'mali'),
(90, 'Cité Tellem', 'bamako', 'mali'),
(91, 'Sebenikoro', 'bamako', 'mali'),
(92, 'Magnabougou Corniche', 'bamako', 'mali'),
(99, 'Cocody Riviera', 'abidjan', 'côte d\'Ivoire'),
(100, 'Anyama', 'abidjan', 'côte d\'Ivoire'),
(101, 'Cocody Angré', 'abidjan', 'côte d\'Ivoire'),
(102, '2 Plateaux', 'abidjan', 'côte d\'Ivoire'),
(103, 'Riviera 3 Bonoumin', 'abidjan', 'côte d\'Ivoire'),
(104, 'Cité Aralia', 'abidjan', 'côte d\'Ivoire'),
(105, 'Riviera Golf Beverly Hills', 'abidjan', 'côte d\'Ivoire'),
(106, 'Bingerville Laurier20', 'abidjan', 'côte d\'Ivoire'),
(107, 'Riviera Faya', 'abidjan', 'côte d\'Ivoire'),
(108, 'Bingerville', 'abidjan', 'côte d\'Ivoire'),
(109, 'Yopougon Maroc', 'abidjan', 'côte d\'Ivoire'),
(110, 'Riviéra Palmeraie', 'abidjan', 'côte d\'Ivoire'),
(111, 'Cité Synatresor (Abbata)', 'abidjan', 'côte d\'Ivoire'),
(115, 'Golf Plateau', 'Lubumbashi', 'congo');

-- --------------------------------------------------------

--
-- Table structure for table `location_advantages`
--

CREATE TABLE `location_advantages` (
  `id` int(11) NOT NULL,
  `location_id` int(11) NOT NULL,
  `icon_class` varchar(50) NOT NULL,
  `description` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `location_advantages`
--

INSERT INTO `location_advantages` (`id`, `location_id`, `icon_class`, `description`) VALUES
(1, 1, 'fas fa-shopping-cart', 'Magasins variés'),
(2, 1, 'fas fa-utensils', 'Restaurants divers'),
(3, 1, 'fas fa-university', 'Écoles à proximité'),
(4, 1, 'fas fa-hospital-alt', 'Centre de santé'),
(5, 1, 'fas fa-bus', 'Transport public'),
(6, 1, 'fas fa-paw', 'Parcs et loisirs'),
(7, 2, 'fas fa-hospital', 'Hôpitaux accessibles'),
(8, 2, 'fas fa-tree', 'Environnement naturel'),
(9, 2, 'fas fa-bus', 'Transport pratique'),
(10, 2, 'fas fa-coffee', 'Cafés et détente'),
(11, 2, 'fas fa-shopping-bag', 'Marchés locaux'),
(12, 2, 'fas fa-sun', 'Climat agréable'),
(13, 3, 'fas fa-beach-ball', 'Belles plages'),
(14, 3, 'fas fa-surfboard', 'Activités nautiques'),
(15, 3, 'fas fa-coffee', 'Cafés pittoresques'),
(16, 3, 'fas fa-soccer-ball-o', 'Terrains de sport'),
(17, 3, 'fas fa-bicycle', 'Circulation fluide'),
(18, 3, 'fas fa-camera', 'Sites touristiques'),
(19, 4, 'fas fa-tree', 'Vue panoramique'),
(20, 4, 'fas fa-book', 'Culture et histoire'),
(21, 4, 'fas fa-globe', 'Vue sur l\'océan'),
(22, 4, 'fas fa-hiking', 'Sentiers de randonnée'),
(23, 4, 'fas fa-binoculars', 'Observation de la faune'),
(24, 4, 'fas fa-music', 'Scènes artistiques'),
(25, 5, 'fas fa-bus', 'Transports en commun'),
(26, 5, 'fas fa-play-circle', 'Activités sportives'),
(27, 5, 'fas fa-utensils', 'Restauration locale'),
(28, 5, 'fas fa-shopping-basket', 'Commodités de quartier'),
(29, 5, 'fas fa-hospital-alt', 'Services médicaux'),
(30, 5, 'fas fa-wifi', 'Connectivité'),
(31, 1, 'fas fa-book', 'Bibliothèques proches'),
(32, 6, 'fas fa-beach-ball', 'Plages magnifiques'),
(33, 6, 'fas fa-utensils', 'Restaurants de fruits de mer'),
(34, 6, 'fas fa-bus', 'Transports en commun'),
(35, 6, 'fas fa-hospital', 'Services médicaux'),
(36, 6, 'fas fa-tree', 'Cadre naturel'),
(37, 6, 'fas fa-shopping-cart', 'Magasins de proximité'),
(38, 7, 'fas fa-shopping-cart', 'Centres commerciaux'),
(39, 7, 'fas fa-university', 'Écoles et lycées'),
(40, 7, 'fas fa-bus', 'Transports pratiques'),
(41, 7, 'fas fa-tree', 'Espaces verts'),
(42, 7, 'fas fa-hospital', 'Cliniques médicales'),
(43, 7, 'fas fa-coffee', 'Cafés conviviaux'),
(44, 8, 'fas fa-beach-ball', 'Plages renommées'),
(45, 8, 'fas fa-surfboard', 'Surf et sports nautiques'),
(46, 8, 'fas fa-coffee', 'Cafés branchés'),
(47, 8, 'fas fa-hotel', 'Hébergement de qualité'),
(48, 8, 'fas fa-utensils', 'Restaurants gastronomiques'),
(49, 8, 'fas fa-shopping-bag', 'Boutiques haut de gamme'),
(50, 9, 'fas fa-mosque', 'Proximité des lieux de culte'),
(51, 9, 'fas fa-bus', 'Facilité de déplacement'),
(52, 9, 'fas fa-hospital-alt', 'Centres médicaux'),
(53, 9, 'fas fa-tree', 'Espaces verts'),
(54, 9, 'fas fa-play-circle', 'Aires de jeux pour enfants'),
(55, 9, 'fas fa-shopping-cart', 'Marchés locaux'),
(56, 10, 'fas fa-historical-place', 'Sites historiques'),
(57, 10, 'fas fa-coffee', 'Cafés traditionnels'),
(58, 10, 'fas fa-hiking', 'Sentiers de randonnée'),
(59, 10, 'fas fa-bicycle', 'Circulation tranquille'),
(60, 10, 'fas fa-hospital', 'Services de santé'),
(61, 10, 'fas fa-shopping-basket', 'Commodités locales'),
(62, 11, 'fas fa-university', 'Institutions éducatives'),
(63, 11, 'fas fa-soccer-ball-o', 'Terrains de sport'),
(64, 11, 'fas fa-shopping-cart', 'Supermarchés accessibles'),
(65, 11, 'fas fa-bus', 'Transports en commun'),
(66, 11, 'fas fa-paw', 'Parcs et espaces verts'),
(67, 11, 'fas fa-coffee', 'Cafés et restaurants'),
(68, 12, 'fas fa-book', 'Bibliothèques à proximité'),
(69, 12, 'fas fa-hospital-alt', 'Services médicaux'),
(70, 12, 'fas fa-utensils', 'Restaurants variés'),
(71, 12, 'fas fa-bus', 'Transports pratiques'),
(72, 12, 'fas fa-tree', 'Cadre naturel'),
(73, 12, 'fas fa-shopping-cart', 'Magasins locaux'),
(74, 13, 'fas fa-shopping-cart', 'Marchés animés'),
(75, 13, 'fas fa-mosque', 'Lieux de culte accessibles'),
(76, 13, 'fas fa-hospital-alt', 'Centres médicaux proches'),
(77, 13, 'fas fa-bus', 'Transports publics variés'),
(78, 13, 'fas fa-utensils', 'Restaurants locaux'),
(79, 13, 'fas fa-tree', 'Espaces de détente'),
(80, 14, 'fas fa-shopping-cart', 'Commodités de quartier'),
(81, 14, 'fas fa-university', 'Établissements éducatifs'),
(82, 14, 'fas fa-bus', 'Transports pratiques'),
(83, 14, 'fas fa-hospital-alt', 'Services de santé'),
(84, 14, 'fas fa-paw', 'Parcs et espaces verts'),
(85, 14, 'fas fa-coffee', 'Cafés et restaurants'),
(86, 15, 'fas fa-beach-ball', 'Plages magnifiques'),
(87, 15, 'fas fa-surfboard', 'Sports nautiques'),
(88, 15, 'fas fa-shopping-cart', 'Boutiques locales'),
(89, 15, 'fas fa-utensils', 'Cuisine raffinée'),
(90, 15, 'fas fa-hotel', 'Hébergement de qualité'),
(91, 15, 'fas fa-bus', 'Transports accessibles'),
(92, 16, 'fas fa-tree', 'Environnement naturel'),
(93, 16, 'fas fa-hiking', 'Sentiers de randonnée'),
(94, 16, 'fas fa-play-circle', 'Aires de jeux pour enfants'),
(95, 16, 'fas fa-bus', 'Transports en commun'),
(96, 16, 'fas fa-hospital-alt', 'Services médicaux'),
(97, 16, 'fas fa-coffee', 'Cafés et détente'),
(98, 17, 'fas fa-beach-ball', 'Proximité de la plage'),
(99, 17, 'fas fa-golf-ball', 'Terrains de golf'),
(100, 17, 'fas fa-utensils', 'Restaurants variés'),
(101, 17, 'fas fa-shopping-cart', 'Commodités locales'),
(102, 17, 'fas fa-hospital-alt', 'Services médicaux'),
(103, 17, 'fas fa-bus', 'Transports pratiques'),
(104, 18, 'fas fa-shopping-bag', 'Grands magasins'),
(105, 18, 'fas fa-university', 'Proximité des institutions'),
(106, 18, 'fas fa-bus', 'Transports en commun'),
(107, 18, 'fas fa-coffee', 'Cafés et restaurants'),
(108, 18, 'fas fa-hotel', 'Options d\'hébergement'),
(109, 18, 'fas fa-tree', 'Parcs et espaces verts'),
(110, 19, 'fas fa-beach-ball', 'Accès direct à la plage'),
(111, 19, 'fas fa-surfboard', 'Activités nautiques'),
(112, 19, 'fas fa-utensils', 'Restaurants locaux'),
(113, 19, 'fas fa-shopping-cart', 'Commodités à proximité'),
(114, 19, 'fas fa-hospital-alt', 'Services médicaux'),
(115, 19, 'fas fa-bus', 'Transports accessibles'),
(116, 20, 'fas fa-beach-ball', 'Plages magnifiques'),
(117, 20, 'fas fa-hiking', 'Randonnées pédestres'),
(118, 20, 'fas fa-university', 'Proximité des écoles'),
(119, 20, 'fas fa-bus', 'Transports pratiques'),
(120, 20, 'fas fa-coffee', 'Cafés et détente'),
(121, 20, 'fas fa-shopping-cart', 'Magasins locaux'),
(122, 21, 'fas fa-shopping-cart', 'Commodités de quartier'),
(123, 21, 'fas fa-university', 'Institutions éducatives'),
(124, 21, 'fas fa-bus', 'Transports pratiques'),
(125, 21, 'fas fa-hospital-alt', 'Services médicaux'),
(126, 21, 'fas fa-paw', 'Parcs et espaces verts'),
(127, 21, 'fas fa-coffee', 'Cafés et restaurants'),
(128, 22, 'fas fa-tree', 'Environnement naturel'),
(129, 22, 'fas fa-bus', 'Transports en commun'),
(130, 22, 'fas fa-hospital-alt', 'Services médicaux'),
(131, 22, 'fas fa-coffee', 'Cafés de quartier'),
(132, 22, 'fas fa-shopping-cart', 'Magasins de proximité'),
(133, 22, 'fas fa-soccer-ball-o', 'Terrains de sport'),
(134, 23, 'fas fa-beach-ball', 'Plages paisibles'),
(135, 23, 'fas fa-utensils', 'Restaurants de fruits de mer'),
(136, 23, 'fas fa-hotel', 'Hébergement confortable'),
(137, 23, 'fas fa-golf-ball', 'Terrains de golf'),
(138, 23, 'fas fa-bus', 'Transports accessibles'),
(139, 23, 'fas fa-shopping-cart', 'Commodités locales'),
(140, 24, 'fas fa-beach-ball', 'Plages populaires'),
(141, 24, 'fas fa-surfboard', 'Sports nautiques'),
(142, 24, 'fas fa-shopping-cart', 'Boutiques et marchés'),
(143, 24, 'fas fa-utensils', 'Restaurants variés'),
(144, 24, 'fas fa-hospital-alt', 'Services médicaux'),
(145, 24, 'fas fa-bus', 'Transports pratiques'),
(146, 25, 'fas fa-beach-ball', 'Accès direct à la plage'),
(147, 25, 'fas fa-surfboard', 'Activités nautiques'),
(148, 25, 'fas fa-utensils', 'Restaurants locaux'),
(149, 25, 'fas fa-shopping-cart', 'Commodités à proximité'),
(150, 25, 'fas fa-hospital-alt', 'Services médicaux'),
(151, 25, 'fas fa-bus', 'Transports accessibles'),
(152, 32, 'fas fa-umbrella-beach', 'Plages de sable fin'),
(153, 32, 'fas fa-utensils', 'Restaurants variés'),
(154, 32, 'fas fa-hotel', 'Hébergement tous budgets'),
(155, 32, 'fas fa-shopping-cart', 'Commodités pour séjour'),
(156, 33, 'fas fa-sun', 'Loisirs en plein air'),
(157, 33, 'fas fa-swimmer', 'Activités nautiques'),
(158, 33, 'fas fa-utensils', 'Fruits de mer frais'),
(159, 33, 'fas fa-bus', 'Transports pratiques'),
(160, 34, 'fas fa-park', 'Espaces verts & jeux'),
(161, 34, 'fas fa-utensils', 'Cafés & restaurants'),
(162, 34, 'fas fa-hotel', 'Séjour relaxant'),
(163, 35, 'fas fa-tree', 'Paysages & panoramas'),
(164, 35, 'fas fa-hiking', 'Randonnées & nature'),
(165, 35, 'fas fa-camera', 'Sites touristiques'),
(166, 36, 'fas fa-road', 'Accès route Nouadhibou'),
(167, 36, 'fas fa-bus-alt', 'Transports publics'),
(168, 36, 'fas fa-gas-pump', 'Stations-service'),
(169, 37, 'fas fa-home', 'Quartier calme & paisible'),
(170, 37, 'fas fa-shopping-basket', 'Produits frais & artisanaux'),
(171, 37, 'fas fa-wifi', 'Connexion Internet'),
(172, 38, 'fas fa-landmark', 'Centre-ville animé'),
(173, 38, 'fas fa-shopping-bag', 'Souvenirs & produits locaux'),
(174, 38, 'fas fa-hospital', 'Services médicaux'),
(175, 39, 'fas fa-mosque', 'Mosquées à proximité'),
(176, 39, 'fas fa-school', 'Écoles & éducation'),
(177, 39, 'fas fa-library', 'Bibliothèques publiques'),
(178, 40, 'fas fa-car', 'Accès routier facile'),
(179, 40, 'fas fa-bus', 'Transports fréquents'),
(180, 40, 'fas fa-shopping-cart', 'Commodités à proximité'),
(181, 41, 'fas fa-wifi', 'Connexion Internet'),
(182, 41, 'fas fa-park', 'Espaces verts & nature'),
(183, 47, 'fas fa-city', 'Centre-ville animé'),
(184, 47, 'fas fa-cutlery', 'Restaurants & bars branchés'),
(185, 47, 'fas fa-suitcase', 'Hôtels & sièges sociaux'),
(186, 47, 'fas fa-shopping-bag', 'Boutiques & centres commerciaux'),
(187, 47, 'fas fa-landmark', 'Monuments historiques'),
(188, 47, 'fas fa-briefcase', 'Quartier des affaires'),
(189, 48, 'fas fa-warehouse', 'Zone industrielle'),
(190, 48, 'fas fa-truck', 'Transports & logistique'),
(191, 48, 'fas fa-building', 'Entrepôts et manufactures'),
(192, 48, 'fas fa-hard-hat', 'Secteur industriel clé'),
(193, 48, 'fas fa-box', 'Import-export et commerce'),
(194, 48, 'fas fa-money-bill-alt', 'Opportunités d\'affaires'),
(195, 49, 'fas fa-plane', 'Proche de l\'aéroport N\'Djili'),
(196, 49, 'fas fa-hotel', 'Hôtels pour voyageurs'),
(197, 49, 'fas fa-shuttle-van', 'Transports vers le centre-ville'),
(198, 49, 'fas fa-passport', 'Formalités d\'immigration faciles'),
(199, 49, 'fas fa-compass', 'Point de départ pour explorer Kinshasa'),
(200, 49, 'fas fa-suitcase', 'Hôtels et locations de courte durée'),
(201, 50, 'fas fa-university', 'Universités & écoles réputées'),
(202, 50, 'fas fa-hospital', 'Hôpitaux et cliniques'),
(203, 50, 'fas fa-graduation-cap', 'Formation supérieure et continue'),
(204, 50, 'fas fa-book', 'Bibliothèques et centres culturels'),
(205, 50, 'fas fa-microscope', 'Instituts de recherche'),
(206, 50, 'fas fa-user-graduate', 'Préparation aux études supérieures'),
(207, 51, 'fas fa-business-center', 'Quartier d\'affaires animé'),
(208, 51, 'fas fa-suitcase', 'Bureaux et sièges sociaux'),
(209, 51, 'fas fa-handshake', 'Réseautage et opportunités professionnelles'),
(210, 51, 'fas fa-chart-line', 'Secteur financier et commercial'),
(211, 51, 'fas fa-building-circle-arrow-right', 'Bâtiments modernes et infrastructures'),
(212, 51, 'fas fa-coffee', 'Cafés et restaurants d\'affaires'),
(213, 52, 'fas fa-landmark', 'Capitale de la RDC - Fleuve Congo'),
(214, 52, 'fas fa-music', 'Vie culturelle et artistique'),
(215, 52, 'fas fa-museum', 'Musées et sites historiques'),
(216, 52, 'fas fa-fire', 'Scène musicale animée'),
(217, 52, 'fas fa-futbol', 'Stades et événements sportifs'),
(218, 52, 'fas fa-shopping-cart', 'Marchés et centres commerciaux'),
(219, 53, 'fas fa-home', 'Quartier résidentiel calme'),
(220, 53, 'fas fa-school', 'Écoles et centres de formation'),
(221, 53, 'fas fa-baby-carriage', 'Environnement familial'),
(222, 53, 'fas fa-tree', 'Espaces verts et parcs'),
(223, 53, 'fas fa-shopping-basket', 'Commerces de proximité'),
(224, 54, 'fas fa-mountain', 'Collines de Lemba - Vue panoramique'),
(225, 54, 'fas fa-running', 'Espace vert pour loisirs sportifs'),
(226, 54, 'fas fa-peace', 'Calme et tranquillité'),
(227, 54, 'fas fa-eye', 'Vue imprenable sur la ville'),
(228, 62, 'fas fa-city', 'Quartier animé de Yaoundé'),
(229, 62, 'fas fa-shopping-bag', 'Boutiques et centres commerciaux'),
(230, 62, 'fas fa-utensils', 'Restaurants et bars pour tous les goûts'),
(231, 62, 'fas fa-nightlife', 'Vie nocturne animée'),
(232, 62, 'fas fa-hotel', 'Hôtels et options d\'hébergement'),
(233, 62, 'fas fa-bus', 'Transports en commun accessibles'),
(234, 63, 'fas fa-home', 'Quartier résidentiel huppé'),
(235, 63, 'fas fa-building', 'Villas et résidences luxueuses'),
(236, 63, 'fas fa-school', 'Écoles internationales et privées'),
(237, 63, 'fas fa-security', 'Quartier sécurisé et surveillé'),
(238, 63, 'fas fa-golf', 'Terrains de golf et clubs'),
(239, 63, 'fas fa-spa', 'Spas et centres de bien-être'),
(240, 64, 'fas fa-university', 'Quartier universitaire'),
(241, 64, 'fas fa-book', 'Bibliothèques et centres de recherche'),
(242, 64, 'fas fa-graduation-cap', 'Formation supérieure et continue'),
(243, 64, 'fas fa-coffee', 'Cafés étudiants et restaurants abordables'),
(244, 64, 'fas fa-bus', 'Transports en commun fréquents'),
(245, 64, 'fas fa-wifi', 'Accès Internet fiable'),
(246, 65, 'fas fa-market', 'Marchés traditionnels et produits locaux'),
(247, 65, 'fas fa-utensils', 'Cuisine authentique et restaurants populaires'),
(248, 65, 'fas fa-art', 'Artisanat et galeries d\'art'),
(249, 65, 'fas fa-music', 'Musique et spectacles locaux'),
(250, 65, 'fas fa-taxi', 'Transports abordables et taxis'),
(251, 65, 'fas fa-language', 'Diversité culturelle et linguistique'),
(252, 66, 'fas fa-park', 'Espaces verts et aires de jeux'),
(253, 66, 'fas fa-running', 'Parc pour joggings et activités sportives'),
(254, 66, 'fas fa-picnic', 'Endroit idéal pour pique-niques et détente'),
(255, 66, 'fas fa-family', 'Quartier familial et convivial'),
(256, 66, 'fas fa-school', 'Écoles publiques et privées'),
(257, 66, 'fas fa-supermarket', 'Supermarchés et commerces de proximité'),
(258, 67, 'fas fa-business-center', 'Quartier d\'affaires en plein essor'),
(259, 67, 'fas fa-building', 'Bureaux et sièges sociaux'),
(260, 67, 'fas fa-handshake', 'Réseautage et opportunités professionnelles'),
(261, 67, 'fas fa-chart-line', 'Secteur économique dynamique'),
(262, 67, 'fas fa-coffee', 'Cafés et restaurants d\'affaires'),
(263, 67, 'fas fa-wifi', 'Accès Internet haut débit'),
(264, 68, 'fas fa-hospital', 'Hôpitaux et cliniques de qualité'),
(265, 68, 'fas fa-pharmacy', 'Pharmacies et centres de santé'),
(266, 68, 'fas fa-education', 'Écoles et universités réputées'),
(267, 68, 'fas fa-market', 'Marchés et supermarchés bien achalandés'),
(268, 69, 'fas fa-administration', 'Quartier administratif et institutions'),
(269, 69, 'fas fa-landmark', 'Monuments et bâtiments gouvernementaux'),
(270, 69, 'fas fa-briefcase', 'Emplois et opportunités dans le secteur public'),
(271, 69, 'fas fa-bus', 'Transports en commun efficaces'),
(272, 69, 'fas fa-security', 'Quartier sécurisé et surveillé'),
(273, 69, 'fas fa-park', 'Espaces verts et jardins publics'),
(274, 70, 'fas fa-residential', 'Quartier résidentiel calme et abordable'),
(275, 70, 'fas fa-family', 'Environnement familial et convivial'),
(276, 70, 'fas fa-school', 'Écoles primaires et secondaires'),
(277, 70, 'fas fa-shopping-basket', 'Commerces de proximité et supermarchés'),
(278, 70, 'fas fa-bus', 'Transports en commun accessibles'),
(279, 70, 'fas fa-peace', 'Calme et tranquillité'),
(280, 77, 'fas fa-city', 'Quartier moderne de Niamey'),
(281, 77, 'fas fa-building', 'Bâtiments modernes et infrastructures'),
(282, 77, 'fas fa-shopping-bag', 'Boutiques et centres commerciaux'),
(283, 77, 'fas fa-restaurant', 'Restaurants et cafés branchés'),
(284, 77, 'fas fa-nightlife', 'Vie nocturne animée'),
(285, 77, 'fas fa-hotel', 'Hôtels de luxe et options d\'hébergement'),
(286, 78, 'fas fa-market', 'Marchés traditionnels et produits locaux'),
(287, 78, 'fas fa-utensils', 'Cuisine authentique et restaurants populaires'),
(288, 78, 'fas fa-art', 'Artisanat et galeries d\'art'),
(289, 78, 'fas fa-music', 'Musique et spectacles locaux'),
(290, 78, 'fas fa-taxi', 'Transports abordables et taxis'),
(291, 78, 'fas fa-language', 'Diversité culturelle et linguistique'),
(292, 79, 'fas fa-university', 'Quartier universitaire'),
(293, 79, 'fas fa-book', 'Bibliothèques et centres de recherche'),
(294, 79, 'fas fa-graduation-cap', 'Formation supérieure et continue'),
(295, 79, 'fas fa-coffee', 'Cafés étudiants et restaurants abordables'),
(296, 79, 'fas fa-bus', 'Transports en commun fréquents'),
(297, 79, 'fas fa-wifi', 'Accès Internet fiable'),
(298, 81, 'fas fa-business-center', 'Quartier d\'affaires en plein essor'),
(299, 81, 'fas fa-building', 'Bureaux et sièges sociaux'),
(300, 81, 'fas fa-handshake', 'Réseautage et opportunités professionnelles'),
(301, 81, 'fas fa-chart-line', 'Secteur économique dynamique'),
(302, 81, 'fas fa-coffee', 'Cafés et restaurants d\'affaires'),
(303, 81, 'fas fa-wifi', 'Accès Internet haut débit'),
(304, 82, 'fas fa-hospital', 'Hôpitaux et cliniques de qualité'),
(305, 82, 'fas fa-pharmacy', 'Pharmacies et centres de santé'),
(306, 82, 'fas fa-ambulance', 'Services d\'urgence et soins médicaux'),
(307, 82, 'fas fa-education', 'Écoles et universités réputées'),
(308, 82, 'fas fa-market', 'Marchés et supermarchés bien achalandés'),
(309, 82, 'fas fa-bus', 'Transports en commun efficaces'),
(310, 84, 'fas fa-city', 'Quartier moderne et animé de Bamako'),
(311, 84, 'fas fa-shopping-bag', 'Centres commerciaux et boutiques haut de gamme'),
(312, 84, 'fas fa-utensils', 'Restaurants et cafés branchés'),
(313, 84, 'fas fa-hotel', 'Hôtels de luxe et options d\'hébergement'),
(314, 84, 'fas fa-bus', 'Transports en commun accessibles'),
(315, 85, 'fas fa-home', 'Quartier résidentiel calme et familial'),
(316, 85, 'fas fa-school', 'Écoles et centres de formation'),
(317, 85, 'fas fa-park', 'Espaces verts et aires de jeux pour enfants'),
(318, 85, 'fas fa-supermarket', 'Supermarchés et commerces de proximité'),
(319, 85, 'fas fa-bus', 'Transports en commun réguliers'),
(320, 86, 'fas fa-university', 'Quartier étudiant et universitaire'),
(321, 86, 'fas fa-book', 'Bibliothèques et centres de recherche'),
(322, 86, 'fas fa-graduation-cap', 'Formation supérieure et continue'),
(323, 86, 'fas fa-coffee', 'Cafés étudiants et restaurants abordables'),
(324, 86, 'fas fa-bus', 'Transports en commun fréquents'),
(325, 86, 'fas fa-wifi', 'Accès Internet fiable'),
(326, 87, 'fas fa-market', 'Marchés traditionnels et produits locaux'),
(327, 87, 'fas fa-utensils', 'Cuisine authentique et restaurants populaires'),
(328, 87, 'fas fa-art', 'Artisanat et galeries d\'art'),
(329, 87, 'fas fa-music', 'Musique et spectacles locaux'),
(330, 87, 'fas fa-taxi', 'Transports abordables et taxis'),
(331, 87, 'fas fa-language', 'Diversité culturelle et linguistique'),
(332, 88, 'fas fa-home', 'Quartier résidentiel en plein essor'),
(333, 88, 'fas fa-building', 'Villas et appartements modernes'),
(334, 88, 'fas fa-school', 'Écoles et centres de formation'),
(335, 88, 'fas fa-supermarket', 'Supermarchés et commerces de proximité'),
(336, 88, 'fas fa-bus', 'Transports en commun réguliers'),
(337, 88, 'fas fa-security', 'Quartier sécurisé et surveillé'),
(338, 89, 'fas fa-industry', 'Quartier industriel et commercial'),
(339, 89, 'fas fa-building', 'Entreprises et bureaux'),
(340, 89, 'fas fa-handshake', 'Réseautage et opportunités professionnelles'),
(341, 89, 'fas fa-chart-line', 'Secteur économique dynamique'),
(342, 89, 'fas fa-coffee', 'Cafés et restaurants d\'affaires'),
(343, 89, 'fas fa-wifi', 'Accès Internet haut débit'),
(344, 90, 'fas fa-hospital', 'Proximité de l\'hôpital du Point G'),
(345, 90, 'fas fa-pharmacy', 'Pharmacies et centres de santé'),
(346, 90, 'fas fa-school', 'Écoles et centres de formation'),
(347, 90, 'fas fa-supermarket', 'Supermarchés et commerces de proximité'),
(348, 90, 'fas fa-bus', 'Transports en commun réguliers'),
(349, 90, 'fas fa-security', 'Quartier sécurisé et surveillé'),
(350, 91, 'fas fa-home', 'Quartier résidentiel calme et familial'),
(351, 91, 'fas fa-school', 'Écoles et centres de formation'),
(352, 91, 'fas fa-park', 'Espaces verts et aires de jeux pour enfants'),
(353, 91, 'fas fa-supermarket', 'Supermarchés et commerces de proximité'),
(354, 91, 'fas fa-bus', 'Transports en commun réguliers'),
(355, 91, 'fas fa-security', 'Quartier sécurisé et surveillé'),
(356, 92, 'fas fa-residential', 'Quartier résidentiel en bordure du fleuve Niger'),
(357, 92, 'fas fa-home', 'Villas et appartements avec vue sur le fleuve'),
(358, 92, 'fas fa-school', 'Écoles et centres de formation'),
(359, 92, 'fas fa-supermarket', 'Supermarchés et commerces de proximité'),
(360, 92, 'fas fa-bus', 'Transports en commun réguliers'),
(361, 92, 'fas fa-peace', 'Calme et tranquillité en bordure du fleuve'),
(362, 99, 'fas fa-city', 'Quartier chic et animé d\'Abidjan'),
(363, 99, 'fas fa-shopping-bag', 'Boutiques de luxe et centres commerciaux'),
(364, 99, 'fas fa-restaurant', 'Restaurants gastronomiques et bars branchés'),
(365, 99, 'fas fa-nightlife', 'Vie nocturne animée et clubs de plage'),
(366, 99, 'fas fa-hotel', 'Hôtels 5 étoiles et options d\'hébergement de luxe'),
(367, 99, 'fas fa-beach', 'Plages magnifiques et sports nautiques'),
(368, 100, 'fas fa-university', 'Quartier universitaire et centres de recherche'),
(369, 100, 'fas fa-book', 'Bibliothèques et librairies spécialisées'),
(370, 100, 'fas fa-graduation-cap', 'Formation supérieure et programmes d\'études'),
(371, 100, 'fas fa-coffee', 'Cafés étudiants et restaurants abordables'),
(372, 100, 'fas fa-bus', 'Transports en commun accessibles'),
(373, 100, 'fas fa-wifi', 'Accès Internet fiable et abordable'),
(374, 101, 'fas fa-residential', 'Quartier résidentiel calme et sécurisé'),
(375, 101, 'fas fa-family', 'Environnement familial et convivial'),
(376, 101, 'fas fa-school', 'Écoles privées et institutions éducatives'),
(377, 101, 'fas fa-shopping-basket', 'Commerces de proximité et supermarchés'),
(378, 101, 'fas fa-park', 'Espaces verts et aires de jeux pour enfants'),
(379, 101, 'fas fa-bus', 'Transports en commun efficaces'),
(380, 102, 'fas fa-business-center', 'Quartier d\'affaires moderne et dynamique'),
(381, 102, 'fas fa-building', 'Bureaux et sièges sociaux d\'entreprises'),
(382, 102, 'fas fa-handshake', 'Réseautage et opportunités professionnelles'),
(383, 102, 'fas fa-chart-line', 'Secteur économique en plein essor'),
(384, 102, 'fas fa-coffee', 'Cafés et restaurants d\'affaires'),
(385, 102, 'fas fa-wifi', 'Accès Internet haut débit et fiable'),
(386, 103, 'fas fa-shopping-bag', 'Centres commerciaux et magasins d\'usine'),
(387, 103, 'fas fa-restaurant', 'Restaurants et fast-foods à prix abordables'),
(388, 103, 'fas fa-entertainment', 'Cinémas, salles de spectacles et attractions'),
(389, 103, 'fas fa-family', 'Environnement familial et activités pour enfants'),
(390, 103, 'fas fa-bus', 'Transports en commun fréquents'),
(391, 103, 'fas fa-parking', 'Parkings publics et privés disponibles'),
(392, 104, 'fas fa-residential', 'Quartier résidentiel paisible et verdoyant'),
(393, 104, 'fas fa-family', 'Environnement familial et convivial'),
(394, 104, 'fas fa-school', 'Écoles et crèches à proximité'),
(395, 104, 'fas fa-security', 'Sécurité et surveillance renforcées'),
(396, 104, 'fas fa-bus', 'Transports en commun accessibles'),
(397, 105, 'fas fa-luxury', 'Quartier huppé et luxueux'),
(398, 105, 'fas fa-golf', 'Terrains de golf et clubs privés'),
(399, 105, 'fas fa-mansion', 'Villas et résidences de luxe'),
(400, 105, 'fas fa-security', 'Sécurité et surveillance 24h/24'),
(401, 105, 'fas fa-spa', 'Spas et centres de bien-être haut de gamme'),
(402, 105, 'fas fa-water', 'Vue imprenable sur le lac et la lagune'),
(403, 106, 'fas fa-residential', 'Quartier résidentiel calme et abordable'),
(404, 106, 'fas fa-family', 'Environnement familial et paisible'),
(405, 106, 'fas fa-school', 'Écoles publiques et privées à proximité'),
(406, 106, 'fas fa-shopping-basket', 'Commerces de proximité et marchés locaux'),
(407, 106, 'fas fa-bus', 'Transports en commun efficaces'),
(408, 106, 'fas fa-nature', 'Proximité de la forêt et des parcs nationaux'),
(409, 107, 'fas fa-lake', 'Bord de lac et activités nautiques'),
(410, 107, 'fas fa-fishing', 'Pêche, kayak et sports nautiques'),
(411, 107, 'fas fa-restaurant', 'Restaurants avec vue sur le lac'),
(412, 107, 'fas fa-picnic', 'Endroit idéal pour pique-niques et détente'),
(413, 107, 'fas fa-nature', 'Environnement calme et naturel'),
(414, 107, 'fas fa-bus', 'Transports en commun accessibles'),
(415, 108, 'fas fa-historical', 'Ville historique et coloniale'),
(416, 108, 'fas fa-museum', 'Musées et sites historiques'),
(417, 108, 'fas fa-art', 'Artisanat et galeries d\'art'),
(418, 108, 'fas fa-botanical-garden', 'Jardin botanique de Bingerville'),
(419, 108, 'fas fa-restaurant', 'Restaurants avec cuisine locale et internationale'),
(420, 108, 'fas fa-bus', 'Transports en commun reliant Abidjan'),
(421, 109, 'fas fa-market', 'Marchés animés et produits frais'),
(422, 109, 'fas fa-street-food', 'Variété de plats de rue et de restauration rapide'),
(423, 109, 'fas fa-music', 'Vie nocturne animée et bars musicaux'),
(424, 109, 'fas fa-affordable', 'Quartier animé et abordable'),
(425, 109, 'fas fa-bus', 'Transports en commun fréquents et taxis'),
(426, 109, 'fas fa-diversity', 'Diversité culturelle et ambiance cosmopolite'),
(427, 110, 'fas fa-luxury', 'Quartier chic et résidentiel'),
(428, 110, 'fas fa-house-luxury', 'Villas de luxe et appartements haut de gamme'),
(429, 110, 'fas fa-water', 'Vue imprenable sur la lagune Ebrié'),
(430, 111, 'fas fa-residential', 'Quartier résidentiel calme et familial'),
(431, 111, 'fas fa-school', 'Écoles primaires et secondaires à proximité'),
(432, 111, 'fas fa-shopping-basket', 'Commerces de proximité et supermarchés'),
(433, 111, 'fas fa-park', 'Espaces verts et aires de jeux pour enfants'),
(434, 111, 'fas fa-bus', 'Transports en commun accessibles'),
(435, 115, 'fas fa-school', 'Écoles à proximité'),
(436, 115, 'fas fa-shopping-cart', 'Magasins à proximité'),
(437, 115, 'fas fa-leaf', 'Espaces verts');

-- --------------------------------------------------------

--
-- Table structure for table `newsletter_subscriptions`
--

CREATE TABLE `newsletter_subscriptions` (
  `id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `subscribed_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_log`
--

CREATE TABLE `password_reset_log` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `reset_timestamp` timestamp NULL DEFAULT current_timestamp(),
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `success` tinyint(1) NOT NULL,
  `method` varchar(50) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `password_reset_log`
--

INSERT INTO `password_reset_log` (`id`, `user_id`, `email`, `reset_timestamp`, `ip_address`, `user_agent`, `success`, `method`, `location`) VALUES
(1, 32, 'dahsylla00@gmail.com', '2025-01-27 18:19:35', '41.214.96.125', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Safari/537.36', 1, 'OTP', NULL),
(2, 25, 'lmp.estates03@gmail.com', '2025-03-04 16:22:42', '102.244.45.26', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/133.0.0.0 Safari/537.36', 1, 'OTP', NULL),
(3, 25, 'lmp.estates03@gmail.com', '2025-09-06 11:33:17', '2a02:aa10:e27c:9e80:e8f3:eb85:2e4f:d9f7', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 1, 'OTP', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `payment_id` int(11) NOT NULL,
  `payment_method` varchar(255) DEFAULT NULL,
  `payment_info` varchar(255) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `payment_date` date DEFAULT NULL,
  `affiliate_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`payment_id`, `payment_method`, `payment_info`, `amount`, `status`, `payment_date`, `affiliate_id`) VALUES
(2, 'Wave', 'Indicatif: 221, Number: 78 867 96 88', 50000.00, 'En attente', '2024-08-15', 1),
(7891, 'orange money', '225 781234567', 1000000.00, 'attente', '2024-01-20', 1);

-- --------------------------------------------------------

--
-- Table structure for table `pays`
--

CREATE TABLE `pays` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pays`
--

INSERT INTO `pays` (`id`, `name`) VALUES
(1, 'mauritanie'),
(2, 'congo'),
(3, 'cameroun'),
(4, 'niger'),
(5, 'mali'),
(6, 'cotedivoire'),
(7, 'senegal');

-- --------------------------------------------------------

--
-- Table structure for table `premium_listings`
--

CREATE TABLE `premium_listings` (
  `id` int(11) NOT NULL,
  `listing_id` int(11) NOT NULL,
  `premium_plan_id` int(11) NOT NULL,
  `start_date` datetime DEFAULT NULL,
  `end_date` datetime DEFAULT NULL,
  `amount_paid` bigint(20) NOT NULL,
  `payment_status` varchar(20) DEFAULT 'pending',
  `transaction_number` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `premium_listings`
--

INSERT INTO `premium_listings` (`id`, `listing_id`, `premium_plan_id`, `start_date`, `end_date`, `amount_paid`, `payment_status`, `transaction_number`) VALUES
(1, 290, 2, '2024-11-04 15:52:44', '2024-11-04 15:52:44', 15000, 'rejected', 'TXN_290_482909462'),
(2, 305, 2, '2024-11-08 23:33:28', '2024-11-08 23:33:28', 15000, 'rejected', 'TXN_305_333605357'),
(3, 305, 4, '2024-11-08 23:36:00', '2024-11-08 23:36:00', 60000, 'rejected', 'TXN_305_768489389'),
(4, 305, 4, '2024-11-08 23:36:44', '2024-11-08 23:36:44', 60000, 'rejected', 'TXN_305_735506039'),
(5, 305, 3, '2024-11-08 23:36:54', '2024-11-08 23:36:54', 30000, 'rejected', 'TXN_305_526378315'),
(6, 305, 2, '2024-11-08 23:37:03', '2024-11-08 23:37:03', 15000, 'rejected', 'TXN_305_166459185'),
(7, 305, 1, '2024-11-08 23:37:10', '2024-11-08 23:37:10', 5000, 'rejected', 'TXN_305_636325027'),
(8, 209, 2, '2024-11-08 23:43:50', '2024-11-08 23:43:50', 15000, 'rejected', 'TXN_209_455732614'),
(9, 305, 3, '2024-11-09 00:16:18', '2024-11-09 00:16:18', 30000, 'rejected', 'TXN_305_120768559'),
(10, 305, 4, '2024-11-09 00:17:16', '2024-11-09 00:17:16', 60000, 'rejected', 'TXN_305_893047667'),
(11, 106, 1, '2024-11-09 09:56:34', '2024-11-09 09:56:34', 5000, 'rejected', 'TXN_106_319089783'),
(12, 106, 4, '2024-11-09 09:57:04', '2024-11-09 09:57:04', 60000, 'rejected', 'TXN_106_649767311'),
(13, 287, 4, '2024-11-13 15:05:42', '2024-12-13 15:05:42', 60000, 'verified', 'TXN_287_801388085'),
(14, 305, 3, '2024-11-13 15:12:12', '2024-11-13 15:12:12', 30000, 'rejected', 'TXN_305_634765312'),
(15, 289, 1, '2024-11-13 15:25:31', '2024-11-13 15:25:31', 5000, 'rejected', 'TXN_289_516674043'),
(16, 288, 3, '2024-11-14 09:50:20', '2024-11-14 09:50:20', 30000, 'rejected', 'TXN_288_802098005'),
(17, 305, 2, '2024-11-18 13:02:58', '2024-11-25 13:02:58', 15000, 'verified', 'TXN_305_483053046'),
(18, 305, 1, '2024-11-17 20:01:06', '2024-11-19 20:01:06', 5000, 'verified', 'TXN_305_350553917'),
(19, 290, 1, '2024-11-17 20:04:30', '2024-11-17 20:04:30', 5000, 'rejected', 'TXN_290_729246581'),
(20, 288, 1, '2024-11-17 20:32:15', '2024-11-17 20:32:15', 5000, 'rejected', 'TXN_288_621805623'),
(21, 288, 1, '2024-11-17 20:33:44', '2024-11-17 20:33:44', 5000, 'rejected', 'TXN_288_221978671'),
(22, 288, 1, '2024-11-17 20:34:07', '2024-11-17 20:34:07', 5000, 'rejected', 'TXN_288_590501424'),
(23, 288, 1, '2024-11-17 20:35:15', '2024-11-17 20:35:15', 5000, 'rejected', 'TXN_288_585361480'),
(24, 288, 1, '2024-11-18 13:03:29', '2024-11-20 13:03:29', 5000, 'verified', 'TXN_288_974319450'),
(25, 288, 1, '2024-11-17 20:39:35', '2024-11-17 20:39:35', 5000, 'rejected', 'TXN_288_160223578'),
(26, 290, 1, '2024-11-17 20:41:57', '2024-11-17 20:41:57', 5000, 'rejected', 'TXN_290_994312208'),
(27, 290, 1, '2024-11-17 20:49:33', '2024-11-17 20:49:33', 5000, 'rejected', 'TXN_290_727094213'),
(28, 290, 1, '2024-11-17 20:49:37', '2024-11-17 20:49:37', 5000, 'rejected', 'TXN_290_111468437'),
(29, 290, 1, '2024-11-17 20:49:50', '2024-11-17 20:49:50', 5000, 'rejected', 'TXN_290_982495772'),
(30, 290, 1, '2024-11-17 20:50:35', '2024-11-17 20:50:35', 5000, 'rejected', 'TXN_290_575491257'),
(31, 290, 1, '2024-11-17 20:55:41', '2024-11-17 20:55:41', 5000, 'rejected', 'TXN_290_616405941'),
(32, 290, 3, '2024-11-18 13:01:39', '2024-12-03 13:01:39', 30000, 'verified', 'TXN_290_514274907'),
(33, 290, 1, '2024-11-17 23:26:54', '2024-11-17 23:26:54', 5000, 'rejected', 'TXN_290_500468453'),
(34, 305, 1, '2024-12-22 11:48:13', '2024-12-22 11:48:13', 5000, 'rejected', 'TXN_305_782545562');

-- --------------------------------------------------------

--
-- Table structure for table `premium_plans`
--

CREATE TABLE `premium_plans` (
  `id` int(11) NOT NULL,
  `plan_name` varchar(50) NOT NULL,
  `duration_days` int(11) NOT NULL,
  `price` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `premium_plans`
--

INSERT INTO `premium_plans` (`id`, `plan_name`, `duration_days`, `price`) VALUES
(1, 'Premium', 2, 5000),
(2, 'Gold', 7, 15000),
(3, 'Platinum', 15, 30000),
(4, 'Diamond', 30, 60000),
(5, 'Premium', 2, 5000),
(6, 'Gold', 7, 15000),
(7, 'Platinum', 15, 30000),
(8, 'Diamond', 30, 60000),
(9, 'Premium', 2, 5000),
(10, 'Gold', 7, 15000),
(11, 'Platinum', 15, 30000),
(12, 'Diamond', 30, 60000),
(13, 'Premium', 2, 5000),
(14, 'Gold', 7, 15000),
(15, 'Platinum', 15, 30000),
(16, 'Diamond', 30, 60000);

-- --------------------------------------------------------

--
-- Table structure for table `premium_requests`
--

CREATE TABLE `premium_requests` (
  `id` int(11) NOT NULL,
  `listing_id` int(11) NOT NULL,
  `plan` varchar(50) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `whatsapp` varchar(20) NOT NULL,
  `payment_method` varchar(50) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `premium_requests`
--

INSERT INTO `premium_requests` (`id`, `listing_id`, `plan`, `name`, `email`, `whatsapp`, `payment_method`, `created_at`) VALUES
(1, 290, 'Gold', 'Amadou abdellahi sylla', 'dahsylla00@gmail.com', '+22136777889', 'wave', '2024-11-04 15:52:44');

-- --------------------------------------------------------

--
-- Table structure for table `referrals`
--

CREATE TABLE `referrals` (
  `referral_id` int(11) NOT NULL,
  `referrer_id` int(11) DEFAULT NULL,
  `referred_id` int(11) DEFAULT NULL,
  `registration_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `referrals`
--

INSERT INTO `referrals` (`referral_id`, `referrer_id`, `referred_id`, `registration_date`) VALUES
(4, 1, 13, '2024-01-19 22:22:05'),
(5, 16, 17, '2024-02-04 00:00:56');

-- --------------------------------------------------------

--
-- Table structure for table `referral_earnings`
--

CREATE TABLE `referral_earnings` (
  `earning_id` int(11) NOT NULL,
  `affiliate_id` int(11) DEFAULT NULL,
  `referred_id` int(11) DEFAULT NULL,
  `earnings_amount` decimal(10,2) DEFAULT 0.00,
  `total_earnings` decimal(10,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `referral_earnings`
--

INSERT INTO `referral_earnings` (`earning_id`, `affiliate_id`, `referred_id`, `earnings_amount`, `total_earnings`) VALUES
(3, 1, 13, 30.02, 30.02),
(4, 16, 17, 0.16, 0.16);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `profile_picture` varchar(255) DEFAULT NULL,
  `facebook_id` varchar(255) DEFAULT NULL,
  `google_id` varchar(255) DEFAULT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `deletion_requested_at` datetime DEFAULT NULL,
  `join_date` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `email`, `password`, `profile_picture`, `facebook_id`, `google_id`, `full_name`, `phone_number`, `address`, `deletion_requested_at`, `join_date`) VALUES
(12, 'virtualmarketing001@gmail.com', '$2y$10$1TELUdpSQWNhBf7YDOZO5O6Os.U33vdu87gp4paLSkFUUanLoUKJW', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-11-07 12:39:01'),
(13, 'manambodj@gmail.com', '$2y$10$nKWZp4uie0lt4Ve0BBzWOuM5T8XcWtw/lTUrAD/71niVpS7e4uXNC', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-11-07 12:39:01'),
(16, 'virtualmarketing001@gmail.co', 'Password', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-11-07 12:39:01'),
(19, 'alphadiop322@gmail.com', '$2y$10$gP1GIkBkY7zhUp8H2DpnAe90naK0uxyjDx34QE9RKNzmTyAknl8j2', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-11-07 12:39:01'),
(20, 'alphadiop32@gmail.com', 'Password1', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-11-07 12:39:01'),
(21, 'example-admin@gmail.com', '$2y$10$W.I3FOg.CjwpEvJAowMMWO5bEb0dDkS9FbjNFrrjiC05JZiCoskOa', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-11-07 12:39:01'),
(23, 'example@maisonenafrique.com', '$2y$10$OxtyfTfMWXZcOcUJSeT5JO2y.yUB/yMQcA0yHZg4tWGHaoDGynSTy', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-11-07 12:39:01'),
(25, 'lmp.estates03@gmail.com', '$2y$10$eZqVkwS1BakWx7ErrBS.yuADM.Pu5Vy6KDnz.ZsWa.VBS4cEHOe8K', '/compte/avatar/img25_5534.png', NULL, NULL, 'LMPLATINUM ESTATES', '692850584', 'lmp.estates03@gmail.com', NULL, '2024-11-07 12:39:01'),
(26, 'test2@maisonenafrique.com', '$2y$10$dUz0fMSi60KP3HboIOU3vOSInAvyLDcnz9a7xsSPsPIGWwcmyZ.z6', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-11-07 12:39:01'),
(27, 'ibou.immosenegal@gmail.com', '$2y$10$vlC//3ikkB2dWa1FDSTtk.vg5FqI8wTLdbx7eKgXv.B2YaNpYTFuS', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-11-07 12:39:01'),
(28, 'sidyndiaye1415@gmail.com', '$2y$10$pC5B4nX/xl7.32xEXNvb/e3tnrb1diVPPVXy09Keqx4ohdC3nQPkO', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-11-07 12:39:01'),
(29, 'yekpletg@gmail.com', '$2y$10$VCCVJjwKKkeDQk5QJqVWiOFkVhL4pXBMFxLpmniF2G2a60PGRNOZG', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-11-07 12:39:01'),
(30, 'bengnon@yahoo.fr', '$2y$10$40111CfbJ8tMgmvQGIMuyeCTyS5EyN39ABbZYhdBoBnjgW43Ua7rO', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-11-07 12:39:01'),
(31, 'ludovicsumbukassa@gmail.com', '$2y$10$H6KMaNUn0ib5hIG1WYGfoOwubJsz0463FEvCbmHRCeljTkqDb2wVK', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-11-07 12:39:01'),
(32, 'dahsylla00@gmail.com', '$2y$10$U5bW0HxlDExVmbnSmVWUXOAhVvXHxs17vxddCcMXxwGicE1Oq9YMW', '/compte/avatar/img32_9451.jpg', NULL, NULL, 'Mae', '+22227720799', 'Chicago, usa', NULL, '2024-11-07 12:39:01'),
(33, 'connect@quitannia-strategies.com', '$2y$10$Bxjc8tY4NU8X3OrSnW/lPuJKfMO04XVS1DW64EqNFTxh3gemWs.9m', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-11-12 19:15:16'),
(34, 'moussaseyidi@gmail.com', '$2y$10$/IR11E1zzoKEEjWomHSohO5Nh9VHqdpkeYiC9v1lfkqQC.j3jAFqi', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-05-05 16:59:01'),
(35, 'testify@gmail.com', '$2y$10$7tu79ATOHgG7j3EfdHdt2eZeWTf/.6DdNfewtJscJa21avRTja342', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-06-26 01:07:33'),
(36, 'nabroulabatous@gmail.com', '$2y$10$2gzs6QJ0DOHs.fatZsN63OEXc4yssOSTdzE1TELBGrh4Ho8dMtB7O', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-08-28 16:44:18'),
(37, 'africapart01@gmail.com', '$2y$10$iaphxtVzH63QIbAk2uieNea6rZ0Km0/Ezo5pFCyqqP2rCYPKZt1t.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-11 09:25:55');

-- --------------------------------------------------------

--
-- Table structure for table `user_notifications`
--

CREATE TABLE `user_notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `type` enum('Listing_Boosted','Listing_Rejected','Listing_Approved','Payment_Successful','Payment_Failed','Subscription_Expired','Subscription_Renewed','Password_Reset','Account_Suspended','Website_Update','Promotion_Offer','News_Announcement') NOT NULL,
  `message` text NOT NULL,
  `status` enum('unread','read') DEFAULT 'unread',
  `link` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `read_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_notifications`
--

INSERT INTO `user_notifications` (`id`, `user_id`, `type`, `message`, `status`, `link`, `created_at`, `read_at`) VALUES
(1, 32, 'Listing_Boosted', 'Votre annonce a été boostée avec succès !', 'read', '/compte/mes-annonces', '2024-11-04 19:20:40', '2024-11-04 19:23:12'),
(2, 32, 'Listing_Rejected', 'Votre annonce a été rejetée. Veuillez vérifier les critères requis.', 'read', '/compte/?rel=annonce', '2024-11-04 19:20:40', '2024-11-07 21:12:01'),
(3, 32, 'Listing_Approved', 'Félicitations ! Votre annonce a été approuvée et est maintenant en ligne.', 'read', '/compte/?rel=annonce', '2024-11-04 19:20:40', '2024-11-07 21:12:02'),
(4, 32, 'Payment_Successful', 'Votre paiement a été effectué avec succès. Merci pour votre confiance.', 'read', '/compte/?rel=payment_history', '2024-11-04 19:20:40', '2024-11-07 21:12:03'),
(5, 32, 'Payment_Failed', 'Votre paiement a échoué. Veuillez réessayer ou contacter le support.', 'read', '/compte/?rel=payment_history', '2024-11-04 19:20:40', '2024-11-07 21:12:05'),
(6, 32, 'Subscription_Expired', 'Votre abonnement a expiré. Renouvelez-le pour continuer à profiter de nos services.', 'read', '/compte/?rel=publicites', '2024-11-04 19:20:40', '2024-11-07 21:12:06'),
(7, 32, 'Subscription_Renewed', 'Merci ! Votre abonnement a été renouvelé avec succès.', 'read', '/compte/?rel=publicites', '2024-11-04 19:20:40', '2024-11-07 21:12:10'),
(8, NULL, 'Website_Update', 'Nouvelle mise à jour du site ! Découvrez les nouvelles fonctionnalités.', 'read', NULL, '2024-11-04 19:21:43', '2024-11-04 19:22:20'),
(9, NULL, 'Promotion_Offer', 'Profitez de notre offre promotionnelle spéciale pour booster vos annonces !', 'read', '/promo/', '2024-11-04 19:21:43', '2024-11-04 19:22:29'),
(10, NULL, 'News_Announcement', 'Nouvelles annonces ajoutées sur notre plateforme. Trouvez la propriété de vos rêves !', 'read', '/blog/', '2024-11-04 19:21:43', '2024-11-04 19:22:51'),
(11, 25, 'Listing_Approved', 'Votre annonce pour « Yaoundé, olezoa » a été approuvée et est maintenant en ligne.', 'read', NULL, '2024-11-07 20:04:17', '2024-11-09 08:08:41'),
(12, 25, 'Listing_Approved', 'Votre annonce pour « Yaoundé, avenue germaine » a été approuvée et est maintenant en ligne.', 'read', NULL, '2024-11-07 20:04:57', '2024-11-09 08:08:40'),
(13, 25, 'Listing_Approved', 'Votre annonce pour « MFOU » a été approuvée et est maintenant en ligne.', 'unread', NULL, '2024-11-07 20:05:15', NULL),
(14, 25, 'Listing_Approved', 'Votre annonce pour « yaoundé, Nyom » a été approuvée et est maintenant en ligne.', 'unread', NULL, '2024-11-07 20:05:31', NULL),
(15, 25, 'Listing_Approved', 'Votre annonce pour « yaoundé,soa » a été approuvée et est maintenant en ligne.', 'unread', NULL, '2024-11-07 20:05:53', NULL),
(16, 25, 'Listing_Approved', 'Votre annonce pour « Yaoundé, nkoabang » a été approuvée et est maintenant en ligne.', 'unread', NULL, '2024-11-07 20:06:00', NULL),
(17, 25, 'Listing_Approved', 'Votre annonce pour « Yaoundé, nkoabang » a été approuvée et est maintenant en ligne.', 'unread', NULL, '2024-11-07 20:06:34', NULL),
(18, 25, 'Listing_Rejected', 'Votre annonce pour « Yaoundé, Ekoumdoum » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:06:51', NULL),
(19, 25, 'Listing_Approved', 'Votre annonce pour « yaoundé,mbankomo » a été approuvée et est maintenant en ligne.', 'unread', NULL, '2024-11-07 20:07:08', NULL),
(20, 25, 'Listing_Rejected', 'Votre annonce pour « zalom,mfou » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:07:19', NULL),
(21, 25, 'Listing_Approved', 'Votre annonce pour « Yaoundé, Nomayos » a été approuvée et est maintenant en ligne.', 'unread', NULL, '2024-11-07 20:07:48', NULL),
(22, 25, 'Listing_Rejected', 'Votre annonce pour « yaoundé,nkolondom » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:08:12', NULL),
(23, 25, 'Listing_Approved', 'Votre annonce pour « MFOU » a été approuvée et est maintenant en ligne.', 'unread', NULL, '2024-11-07 20:08:28', NULL),
(24, 25, 'Listing_Rejected', 'Votre annonce pour « Ngousso, Yaoundé » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:08:58', NULL),
(25, 27, 'Listing_Rejected', 'Votre annonce pour « Malicounda Sénégal » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:09:15', NULL),
(26, 27, 'Listing_Rejected', 'Votre annonce pour « Nguékhokh Sénégal » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:09:24', NULL),
(27, 27, 'Listing_Rejected', 'Votre annonce pour « Nguékhokh Sénégal » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:09:34', NULL),
(28, 27, 'Listing_Approved', 'Votre annonce pour « Ngaparou Sénégal » a été approuvée et est maintenant en ligne.', 'unread', NULL, '2024-11-07 20:09:53', NULL),
(29, 27, 'Listing_Rejected', 'Votre annonce pour « Sandiara Sénégal » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:10:06', NULL),
(30, 27, 'Listing_Approved', 'Votre annonce pour « Saly » a été approuvée et est maintenant en ligne.', 'unread', NULL, '2024-11-07 20:10:30', NULL),
(31, 27, 'Listing_Approved', 'Votre annonce pour « Saly Joseph » a été approuvée et est maintenant en ligne.', 'unread', NULL, '2024-11-07 20:34:28', NULL),
(32, 27, 'Listing_Rejected', 'Votre annonce pour « Grand Yoff, Dakar » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:38:19', NULL),
(33, 27, 'Listing_Rejected', 'Votre annonce pour « Saly » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:38:34', NULL),
(34, 27, 'Listing_Rejected', 'Votre annonce pour « Saly » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:38:44', NULL),
(35, 27, 'Listing_Approved', 'Votre annonce pour « Saly » a été approuvée et est maintenant en ligne.', 'unread', NULL, '2024-11-07 20:39:00', NULL),
(36, 27, 'Listing_Rejected', 'Votre annonce pour « Mbour » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:40:04', NULL),
(37, 27, 'Listing_Rejected', 'Votre annonce pour « Vélingara » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:40:15', NULL),
(38, 27, 'Listing_Rejected', 'Votre annonce pour « Yène » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:40:26', NULL),
(39, 27, 'Listing_Rejected', 'Votre annonce pour « Saly » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:41:21', NULL),
(40, 27, 'Listing_Rejected', 'Votre annonce pour « Croisement Saly » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:41:31', NULL),
(41, 27, 'Listing_Rejected', 'Votre annonce pour « Nguékhokh » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:41:52', NULL),
(42, 27, 'Listing_Rejected', 'Votre annonce pour « Nguékhokh » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:42:05', NULL),
(43, 27, 'Listing_Rejected', 'Votre annonce pour « Saly » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:42:16', NULL),
(44, 27, 'Listing_Rejected', 'Votre annonce pour « Saly » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:42:27', NULL),
(45, 27, 'Listing_Rejected', 'Votre annonce pour « Nianing » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:42:36', NULL),
(46, 27, 'Listing_Rejected', 'Votre annonce pour « Ngaparou » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:42:49', NULL),
(47, 27, 'Listing_Rejected', 'Votre annonce pour « Saly » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:43:19', NULL),
(48, 27, 'Listing_Rejected', 'Votre annonce pour « Saly » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:43:33', NULL),
(49, 27, 'Listing_Rejected', 'Votre annonce pour « Saly  » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:43:42', NULL),
(50, 27, 'Listing_Rejected', 'Votre annonce pour « Mbour » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:43:58', NULL),
(51, 27, 'Listing_Rejected', 'Votre annonce pour « Mbour » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:44:08', NULL),
(52, 27, 'Listing_Rejected', 'Votre annonce pour « Somone » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:44:28', NULL),
(53, 27, 'Listing_Approved', 'Votre annonce pour « Nguérigne » a été approuvée et est maintenant en ligne.', 'unread', NULL, '2024-11-07 20:44:38', NULL),
(54, 27, 'Listing_Rejected', 'Votre annonce pour « Nguérigne » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:45:02', NULL),
(55, 27, 'Listing_Approved', 'Votre annonce pour « Saly niakhniakhal, piste des charrettes » a été approuvée et est maintenant en ligne.', 'unread', NULL, '2024-11-07 20:45:14', NULL),
(56, 27, 'Listing_Approved', 'Votre annonce pour « Nguérigne » a été approuvée et est maintenant en ligne.', 'unread', NULL, '2024-11-07 20:45:23', NULL),
(57, 27, 'Listing_Rejected', 'Votre annonce pour « Saly niakhniakhal » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:45:33', NULL),
(58, 27, 'Listing_Rejected', 'Votre annonce pour « Saly niakhniakhal, piste des charrettes » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'unread', NULL, '2024-11-07 20:45:46', NULL),
(59, 32, 'Listing_Rejected', 'Nous n\'avons pas pu vérifier votre paiement. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter contact@maisonenfrique.com.', 'read', NULL, '2024-11-07 20:46:13', '2024-11-07 21:11:56'),
(60, 25, 'Listing_Approved', 'Votre annonce pour « Yaoundé, Mbankomo » a été approuvée et est maintenant en ligne.', 'unread', NULL, '2024-11-08 10:56:14', NULL),
(61, 25, 'Listing_Rejected', 'Votre annonce pour « Yaoundé, Mfou » a été rejetée pour le motif suivant : Les informations fournies ne sont pas complètes ou sont incorrectes.', 'read', NULL, '2024-11-08 19:33:08', '2025-02-25 13:46:12'),
(62, 25, 'Listing_Rejected', 'Votre annonce pour « Yaoundé, Elat » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'read', NULL, '2024-11-08 19:33:21', '2025-02-25 13:46:10'),
(63, 25, 'Listing_Rejected', 'Votre annonce pour « Yaoundé, Elat » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'read', NULL, '2024-11-08 19:33:44', '2025-02-25 13:46:09'),
(64, 25, 'Listing_Rejected', 'Votre annonce pour « Yaoundé, Nomayos » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'read', NULL, '2024-11-08 19:34:03', '2025-02-25 13:46:07'),
(65, 25, 'Listing_Rejected', 'Votre annonce pour « yaounde, Nkolondom » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'read', NULL, '2024-11-08 19:34:15', '2025-02-25 13:46:03'),
(66, 25, 'Listing_Rejected', 'Votre annonce pour « yaounde, Nkolnda » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'read', NULL, '2024-11-08 19:34:28', '2025-02-25 13:45:54'),
(67, 25, 'Listing_Approved', 'Votre annonce pour « yaounde, essomba » a été approuvée et est maintenant en ligne.', 'unread', NULL, '2024-11-08 19:35:40', NULL),
(68, 25, 'Listing_Rejected', 'Votre annonce pour « Yaoundé, nkolnda » a été rejetée pour le motif suivant : Les photos associées à l\'annonce ne respectent pas nos normes de qualité.', 'read', NULL, '2024-11-10 11:11:16', '2025-02-25 13:45:41'),
(69, 25, 'Listing_Rejected', 'Votre annonce pour « Yaoundé, mfou » a été rejetée pour le motif suivant : Les informations fournies ne sont pas complètes ou sont incorrectes.', 'read', NULL, '2024-11-12 13:16:58', '2025-02-25 13:45:25'),
(70, 32, 'Listing_Rejected', 'Nous n\'avons pas pu vérifier votre paiement. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter contact@maisonenfrique.com.', 'read', NULL, '2024-11-13 14:59:52', '2024-11-13 15:04:24'),
(71, 32, 'Listing_Rejected', 'Nous n\'avons pas pu vérifier votre paiement. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter contact@maisonenfrique.com.', 'read', NULL, '2024-11-13 14:59:56', '2024-11-13 15:04:22'),
(72, 32, 'Listing_Rejected', 'Nous n\'avons pas pu vérifier votre paiement. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter contact@maisonenfrique.com.', 'read', NULL, '2024-11-13 14:59:58', '2024-11-13 15:04:21'),
(73, 32, 'Listing_Rejected', 'Nous n\'avons pas pu vérifier votre paiement. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter contact@maisonenfrique.com.', 'read', NULL, '2024-11-13 15:00:01', '2024-11-13 15:04:20'),
(74, 32, 'Listing_Rejected', 'Nous n\'avons pas pu vérifier votre paiement. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter contact@maisonenfrique.com.', 'read', NULL, '2024-11-13 15:00:04', '2024-11-13 15:04:19'),
(75, 32, 'Listing_Rejected', 'Nous n\'avons pas pu vérifier votre paiement. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter contact@maisonenfrique.com.', 'read', NULL, '2024-11-13 15:00:07', '2024-11-13 15:04:18'),
(76, 32, 'Listing_Rejected', 'Nous n\'avons pas pu vérifier votre paiement. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter contact@maisonenfrique.com.', 'read', NULL, '2024-11-13 15:00:09', '2024-11-13 15:04:17'),
(77, 32, 'Listing_Rejected', 'Nous n\'avons pas pu vérifier votre paiement. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter contact@maisonenfrique.com.', 'read', NULL, '2024-11-13 15:00:13', '2024-11-13 15:04:16'),
(78, 32, 'Listing_Rejected', 'Nous n\'avons pas pu vérifier votre paiement. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter contact@maisonenfrique.com.', 'read', NULL, '2024-11-13 15:00:16', '2024-11-13 15:04:15'),
(79, 32, 'Listing_Rejected', 'Nous n\'avons pas pu vérifier votre paiement. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter contact@maisonenfrique.com.', 'read', NULL, '2024-11-13 15:00:20', '2024-11-13 15:04:14'),
(80, 32, 'Listing_Rejected', 'Nous n\'avons pas pu vérifier votre paiement. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter contact@maisonenfrique.com.', 'read', NULL, '2024-11-13 15:00:28', '2024-11-13 15:04:13'),
(81, 32, 'Listing_Approved', 'Votre paiement a été effectué avec succès. Merci pour votre achat.', 'read', '//compte/?rel=annonce', '2024-11-13 15:05:42', '2024-11-13 15:14:20'),
(82, 32, 'Listing_Rejected', 'Nous n\'avons pas pu vérifier votre paiement. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter contact@maisonenfrique.com.', 'read', NULL, '2024-11-13 15:29:45', '2024-11-14 09:50:11'),
(83, 32, 'Listing_Rejected', 'Nous n\'avons pas pu vérifier votre paiement. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter contact@maisonenfrique.com.', 'read', NULL, '2024-11-13 15:29:47', '2024-11-14 09:50:10'),
(84, 32, 'Listing_Approved', 'Votre paiement a été effectué avec succès. Merci pour votre achat.', 'read', '/compte/?rel=annonce', '2024-11-17 20:01:06', '2024-11-18 13:06:43'),
(85, 32, 'Listing_Approved', 'Votre paiement a été effectué avec succès. Merci pour votre achat.', 'read', '/annonce/location/studio-a-louer-ange-raphael-douala-cameroun-290', '2024-11-18 13:01:39', '2024-11-18 13:06:40'),
(86, 32, 'Listing_Approved', 'Votre paiement a été effectué avec succès. Merci pour votre achat.', 'read', '/annonce/vente/villa-a-vendre-quartier-golf-plateau-lubumbashi-congo-305', '2024-11-18 13:02:58', '2024-11-18 13:06:39'),
(87, 32, 'Listing_Approved', 'Votre paiement a été effectué avec succès. Merci pour votre achat.', 'read', '/annonce/location/appartement-a-louer-angre-carrefour-oscar-abidjan-cotedivoire-288', '2024-11-18 13:03:29', '2024-11-18 13:06:37'),
(88, 32, 'Listing_Rejected', 'Nous n\'avons pas pu vérifier votre paiement. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter contact@maisonenfrique.com.', 'read', NULL, '2024-11-18 13:04:10', '2024-11-18 13:06:36'),
(89, 32, 'Listing_Rejected', 'Nous n\'avons pas pu vérifier votre paiement. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter contact@maisonenfrique.com.', 'read', NULL, '2024-11-18 13:04:13', '2024-11-18 13:06:34'),
(90, 32, 'Listing_Rejected', 'Nous n\'avons pas pu vérifier votre paiement. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter contact@maisonenfrique.com.', 'read', NULL, '2024-11-18 13:04:16', '2024-11-18 13:06:33'),
(91, 32, 'Listing_Rejected', 'Nous n\'avons pas pu vérifier votre paiement. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter contact@maisonenfrique.com.', 'read', NULL, '2024-11-18 13:04:18', '2024-11-18 13:06:32'),
(92, 32, 'Listing_Rejected', 'Nous n\'avons pas pu vérifier votre paiement. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter contact@maisonenfrique.com.', 'read', NULL, '2024-11-18 13:04:21', '2024-11-18 13:06:29'),
(93, 32, 'Listing_Rejected', 'Nous n\'avons pas pu vérifier votre paiement. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter contact@maisonenfrique.com.', 'read', NULL, '2024-11-18 13:04:23', '2024-11-18 13:06:28'),
(94, 32, 'Listing_Rejected', 'Nous n\'avons pas pu vérifier votre paiement. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter contact@maisonenfrique.com.', 'read', NULL, '2024-11-18 13:04:27', '2024-11-18 13:06:27'),
(95, 32, 'Listing_Rejected', 'Nous n\'avons pas pu vérifier votre paiement. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter contact@maisonenfrique.com.', 'read', NULL, '2024-11-18 13:05:06', '2024-11-18 13:06:25'),
(96, 32, 'Listing_Rejected', 'Nous n\'avons pas pu vérifier votre paiement. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter contact@maisonenfrique.com.', 'read', NULL, '2024-11-18 13:05:09', '2024-11-18 13:06:24'),
(97, 32, 'Listing_Rejected', 'Nous n\'avons pas pu vérifier votre paiement. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter contact@maisonenfrique.com.', 'read', NULL, '2024-11-18 13:05:12', '2024-11-18 13:06:23'),
(98, 32, 'Listing_Rejected', 'Nous n\'avons pas pu vérifier votre paiement. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter contact@maisonenfrique.com.', 'read', NULL, '2024-11-18 13:05:34', '2024-11-18 13:06:22'),
(99, 32, 'Listing_Rejected', 'Nous n\'avons pas pu vérifier votre paiement. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter contact@maisonenfrique.com.', 'read', NULL, '2024-11-18 13:05:37', '2024-11-18 13:06:20'),
(100, 32, 'Listing_Rejected', 'Nous n\'avons pas pu vérifier votre paiement. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter contact@maisonenfrique.com.', 'read', NULL, '2024-11-18 13:05:40', '2024-11-18 13:06:19'),
(101, 32, 'Listing_Rejected', 'Nous n\'avons pas pu vérifier votre paiement. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter contact@maisonenfrique.com.', 'read', NULL, '2024-11-18 13:05:44', '2024-11-18 13:06:18'),
(102, 32, 'Listing_Approved', 'Votre annonce pour « Liberte 6 extension, VDN » a été approuvée et est maintenant en ligne.', 'read', NULL, '2024-11-19 12:10:31', '2024-12-22 14:15:05'),
(103, 32, 'Listing_Approved', 'Votre annonce pour « Keurmassar, Cité Kamil » a été approuvée et est maintenant en ligne.', 'read', NULL, '2024-11-19 12:59:00', '2024-12-22 14:15:05'),
(104, 32, 'Listing_Approved', 'Votre annonce pour « Almadies Ngor » a été approuvée et est maintenant en ligne.', 'read', NULL, '2024-11-19 13:47:28', '2024-12-22 14:15:04'),
(105, 32, 'Listing_Approved', 'Votre annonce pour « Nord Foire » a été approuvée et est maintenant en ligne.', 'read', NULL, '2024-11-19 14:58:21', '2024-12-22 14:15:03'),
(106, 32, 'Listing_Approved', 'Votre annonce pour « Nord Foire » a été approuvée et est maintenant en ligne.', 'read', NULL, '2024-11-19 14:58:24', '2024-12-22 14:15:02'),
(107, 32, 'Listing_Rejected', 'Nous n\'avons pas pu vérifier votre paiement. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter contact@maisonenfrique.com.', 'read', NULL, '2025-01-24 16:18:43', '2025-01-27 18:23:54');

-- --------------------------------------------------------

--
-- Table structure for table `user_reviews`
--

CREATE TABLE `user_reviews` (
  `id` int(11) NOT NULL,
  `listing_id` int(11) NOT NULL,
  `rating` decimal(3,1) NOT NULL,
  `posted_date` date NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `comment` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_reviews`
--

INSERT INTO `user_reviews` (`id`, `listing_id`, `rating`, `posted_date`, `ip_address`, `title`, `comment`) VALUES
(10, 213, 4.0, '2024-04-24', NULL, 'tres belle appart', 'incroyable'),
(15, 222, 3.0, '2024-05-12', NULL, 'Très belle appart', 'J ai pas les mots c était un endroit incroyable '),
(16, 105, 4.0, '2024-10-04', NULL, 'Merveille ', 'Très joli villa'),
(17, 287, 3.0, '2024-11-04', '41.223.98.126', 'Joli appartement ', 'Franchement un très joli décor très moderne ');

-- --------------------------------------------------------

--
-- Table structure for table `ville`
--

CREATE TABLE `ville` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `country_id` int(11) DEFAULT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ville`
--

INSERT INTO `ville` (`id`, `name`, `country_id`, `latitude`, `longitude`) VALUES
(1, 'dakar', 7, 14.69370000, -17.44406000),
(2, 'thies', 7, 14.78944000, -16.92602000),
(3, 'kaolack', 7, 14.15197000, -16.07259000),
(4, 'saint-louis', 7, 16.01793000, -16.48962000),
(5, 'ziguinchor', 7, 12.56801000, -16.27326000),
(6, 'louga', 7, 15.61867000, -16.22436000),
(7, 'tambacounda', 7, 13.77073000, -13.66734000),
(8, 'diourbel', 7, 14.64792000, -16.24363000),
(9, 'richard toll', 7, 16.46250000, -15.70083000),
(10, 'fatick', 7, 14.33236000, -16.40513000),
(11, 'kinshasa', 2, -4.32758000, 15.31357000),
(12, 'lubumbashi', 2, -11.66666700, 27.48333400),
(13, 'mbuji-mayi', 2, -6.13603000, 23.58979000),
(14, 'kananga', 2, -5.89624000, 22.41659000),
(15, 'kisangani', 2, 0.51528000, 25.19099000),
(16, 'bukavu', 2, -2.49077000, 28.84281000),
(17, 'tshikapa', 2, -6.41621000, 20.79995000),
(18, 'matadi', 2, -5.83861000, 13.46306000),
(19, 'goma', 2, -1.67409000, 29.22845000),
(20, 'likasi', 2, -10.98303000, 26.73840000),
(21, 'yaounde', 3, 3.86667000, 11.51667000),
(22, 'douala', 3, 4.04827000, 9.70428000),
(23, 'bamenda', 3, 5.95970000, 10.14597000),
(24, 'bafoussam', 3, 5.47775000, 10.41759000),
(25, 'garoua', 3, 9.30143000, 13.39771000),
(26, 'maroua', 3, 10.59095000, 14.31593000),
(27, 'ngaoundere', 3, 7.32765000, 13.58472000),
(28, 'kumba', 3, 4.63630000, 9.44690000),
(29, 'loum', 3, 4.71820000, 9.73510000),
(30, 'ebolowa', 3, 2.92629580, 11.15607320),
(31, 'nouakchott', 1, 18.09539200, -15.96700900),
(32, 'nouadhibou', 1, 20.94251790, -17.03622720),
(33, 'rosso', 1, 16.51378000, -15.80503000),
(34, 'zouerate', 1, 22.73542000, -12.47134000),
(35, 'kiffa', 1, 16.62073000, -11.40208000),
(36, 'atar', 1, 20.51770000, -13.04857000),
(37, 'tidjikja', 1, 18.55644000, -11.42715000),
(38, 'selibaby', 1, 15.15846000, -12.18430000),
(39, 'kaedi', 1, 16.15027000, -13.50370000),
(40, 'aleg', 1, 17.05314000, -13.91312000),
(41, 'abidjan', 6, 5.35444000, -4.00167000),
(42, 'bouake', 6, 7.69385000, -5.03031000),
(43, 'daloa', 6, 6.87735000, -6.45022000),
(44, 'yamoussoukro', 6, 6.82055000, -5.27674000),
(45, 'san-pedro', 6, 4.74851000, -6.63630000),
(46, 'korhogo', 6, 9.45803000, -5.62961000),
(47, 'man', 6, 7.41251000, -7.55383000),
(48, 'divo', 6, 5.83739000, -5.35723000),
(49, 'gagnoa', 6, 6.13193000, -5.95060000),
(50, 'abengourou', 6, 6.72972000, -3.49639000),
(51, 'bamako', 5, 12.65000000, -8.00000000),
(52, 'segou', 5, 13.44032000, -6.25947000),
(53, 'kayes', 5, 14.44693000, -11.44448000),
(54, 'mopti', 5, 14.48430000, -4.18296000),
(55, 'sikasso', 5, 11.31755000, -5.66654000),
(56, 'gao', 5, 16.27167000, -0.04472000),
(57, 'koulikoro', 5, 12.86273000, -7.55985000),
(58, 'kidal', 5, 18.44111000, 1.40778000),
(59, 'timbuktu', 5, 16.77348000, -3.00742000),
(60, 'bougouni', 5, 11.41769000, -7.48323000),
(61, 'niamey', 4, 13.51366000, 2.10980000),
(62, 'zinder', 4, 13.80716000, 8.98810000),
(63, 'maradi', 4, 13.50000000, 7.10174000),
(64, 'agadez', 4, 16.97333000, 7.99111000),
(65, 'tahoua', 4, 14.88880000, 5.26920000),
(66, 'dosso', 4, 13.04900000, 3.19370000),
(67, 'diffa', 4, 13.31536000, 12.61135000),
(68, 'tillaberi', 4, 14.20711000, 1.45418000),
(69, 'ayorou', 4, 14.73075000, 0.91739000),
(70, 'gaya', 4, 11.88435000, 3.44919000);

-- --------------------------------------------------------

--
-- Table structure for table `weekly_traffic_data`
--

CREATE TABLE `weekly_traffic_data` (
  `record_id` int(11) NOT NULL,
  `affiliate_id` int(11) DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  `day_of_week` enum('Lun','Mar','Mer','Jeu','Ven','Sam','Dim') NOT NULL,
  `traffic_count` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `weekly_traffic_data`
--

INSERT INTO `weekly_traffic_data` (`record_id`, `affiliate_id`, `timestamp`, `day_of_week`, `traffic_count`) VALUES
(8, 1, '2024-02-03 21:05:05', 'Sam', 1.00),
(9, 15, '2024-02-03 21:06:20', 'Sam', 8.00),
(10, 6, '2024-02-03 22:48:21', 'Sam', 1.00),
(11, 13, '2024-02-03 22:48:49', 'Sam', 1.00),
(12, 16, '2024-02-03 23:54:53', 'Sam', 3.00),
(13, 17, '2024-02-04 00:02:38', 'Dim', 3.00),
(14, 17, '2024-02-05 11:59:23', 'Lun', 2.00),
(15, 2, '2024-02-23 15:35:32', 'Ven', 2.00),
(16, 17, '2024-02-23 22:09:32', 'Ven', 1.00),
(17, 17, '2024-02-24 12:24:50', 'Sam', 1.00),
(18, 17, '2024-03-19 12:20:01', 'Mar', 1.00),
(19, 21, '2024-05-22 02:01:15', 'Mer', 2.00);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `affiliates`
--
ALTER TABLE `affiliates`
  ADD PRIMARY KEY (`affiliate_id`);

--
-- Indexes for table `affiliate_traffic_earnings`
--
ALTER TABLE `affiliate_traffic_earnings`
  ADD PRIMARY KEY (`earning_id`),
  ADD KEY `affiliate_id` (`affiliate_id`);

--
-- Indexes for table `blog_posts`
--
ALTER TABLE `blog_posts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contact_form_submissions`
--
ALTER TABLE `contact_form_submissions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `equipments`
--
ALTER TABLE `equipments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `favorites`
--
ALTER TABLE `favorites`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `listing_id` (`listing_id`);

--
-- Indexes for table `listings`
--
ALTER TABLE `listings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_listings_locations` (`location_id`),
  ADD KEY `fk_listings_ville` (`ville_id`);

--
-- Indexes for table `listings_test`
--
ALTER TABLE `listings_test`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `listing_analytics`
--
ALTER TABLE `listing_analytics`
  ADD PRIMARY KEY (`id`),
  ADD KEY `listing_id` (`listing_id`);

--
-- Indexes for table `listing_equipments`
--
ALTER TABLE `listing_equipments`
  ADD PRIMARY KEY (`listing_id`,`equipment_id`),
  ADD KEY `equipment_id` (`equipment_id`);

--
-- Indexes for table `listing_images`
--
ALTER TABLE `listing_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_listing_images_listings` (`listing_id`);

--
-- Indexes for table `listing_locations`
--
ALTER TABLE `listing_locations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `listing_id` (`listing_id`);

--
-- Indexes for table `listing_seo_info`
--
ALTER TABLE `listing_seo_info`
  ADD PRIMARY KEY (`id`),
  ADD KEY `listing_id` (`listing_id`);

--
-- Indexes for table `locations`
--
ALTER TABLE `locations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `location_advantages`
--
ALTER TABLE `location_advantages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `location_id` (`location_id`);

--
-- Indexes for table `newsletter_subscriptions`
--
ALTER TABLE `newsletter_subscriptions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `password_reset_log`
--
ALTER TABLE `password_reset_log`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`payment_id`),
  ADD KEY `fk_payment_affiliate_id` (`affiliate_id`);

--
-- Indexes for table `pays`
--
ALTER TABLE `pays`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `premium_listings`
--
ALTER TABLE `premium_listings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `listing_id` (`listing_id`),
  ADD KEY `fk_premium_plan` (`premium_plan_id`);

--
-- Indexes for table `premium_plans`
--
ALTER TABLE `premium_plans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `premium_requests`
--
ALTER TABLE `premium_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `listing_id` (`listing_id`);

--
-- Indexes for table `referrals`
--
ALTER TABLE `referrals`
  ADD PRIMARY KEY (`referral_id`),
  ADD KEY `fk_referrer_id` (`referrer_id`),
  ADD KEY `fk_referred_id` (`referred_id`);

--
-- Indexes for table `referral_earnings`
--
ALTER TABLE `referral_earnings`
  ADD PRIMARY KEY (`earning_id`),
  ADD KEY `fk_earning_affiliate_id` (`affiliate_id`),
  ADD KEY `fk_earning_referred_id` (`referred_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_notifications`
--
ALTER TABLE `user_notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `user_reviews`
--
ALTER TABLE `user_reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `listing_id` (`listing_id`);

--
-- Indexes for table `ville`
--
ALTER TABLE `ville`
  ADD PRIMARY KEY (`id`),
  ADD KEY `country_id` (`country_id`);

--
-- Indexes for table `weekly_traffic_data`
--
ALTER TABLE `weekly_traffic_data`
  ADD PRIMARY KEY (`record_id`),
  ADD KEY `fk_affiliate_id` (`affiliate_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `affiliates`
--
ALTER TABLE `affiliates`
  MODIFY `affiliate_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `affiliate_traffic_earnings`
--
ALTER TABLE `affiliate_traffic_earnings`
  MODIFY `earning_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `blog_posts`
--
ALTER TABLE `blog_posts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `contact_form_submissions`
--
ALTER TABLE `contact_form_submissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `equipments`
--
ALTER TABLE `equipments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `favorites`
--
ALTER TABLE `favorites`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- AUTO_INCREMENT for table `listings`
--
ALTER TABLE `listings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=347;

--
-- AUTO_INCREMENT for table `listings_test`
--
ALTER TABLE `listings_test`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=242;

--
-- AUTO_INCREMENT for table `listing_analytics`
--
ALTER TABLE `listing_analytics`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `listing_images`
--
ALTER TABLE `listing_images`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1534;

--
-- AUTO_INCREMENT for table `listing_locations`
--
ALTER TABLE `listing_locations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `listing_seo_info`
--
ALTER TABLE `listing_seo_info`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=148;

--
-- AUTO_INCREMENT for table `locations`
--
ALTER TABLE `locations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=116;

--
-- AUTO_INCREMENT for table `location_advantages`
--
ALTER TABLE `location_advantages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=438;

--
-- AUTO_INCREMENT for table `newsletter_subscriptions`
--
ALTER TABLE `newsletter_subscriptions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `password_reset_log`
--
ALTER TABLE `password_reset_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7893;

--
-- AUTO_INCREMENT for table `pays`
--
ALTER TABLE `pays`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `premium_listings`
--
ALTER TABLE `premium_listings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `premium_plans`
--
ALTER TABLE `premium_plans`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `premium_requests`
--
ALTER TABLE `premium_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `referrals`
--
ALTER TABLE `referrals`
  MODIFY `referral_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `referral_earnings`
--
ALTER TABLE `referral_earnings`
  MODIFY `earning_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `user_notifications`
--
ALTER TABLE `user_notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=108;

--
-- AUTO_INCREMENT for table `user_reviews`
--
ALTER TABLE `user_reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `ville`
--
ALTER TABLE `ville`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=71;

--
-- AUTO_INCREMENT for table `weekly_traffic_data`
--
ALTER TABLE `weekly_traffic_data`
  MODIFY `record_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `affiliate_traffic_earnings`
--
ALTER TABLE `affiliate_traffic_earnings`
  ADD CONSTRAINT `affiliate_traffic_earnings_ibfk_1` FOREIGN KEY (`affiliate_id`) REFERENCES `affiliates` (`affiliate_id`);

--
-- Constraints for table `favorites`
--
ALTER TABLE `favorites`
  ADD CONSTRAINT `favorites_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `favorites_ibfk_2` FOREIGN KEY (`listing_id`) REFERENCES `listings` (`id`);

--
-- Constraints for table `listings`
--
ALTER TABLE `listings`
  ADD CONSTRAINT `fk_listings_locations` FOREIGN KEY (`location_id`) REFERENCES `locations` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_listings_ville` FOREIGN KEY (`ville_id`) REFERENCES `ville` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `listing_analytics`
--
ALTER TABLE `listing_analytics`
  ADD CONSTRAINT `listing_analytics_ibfk_1` FOREIGN KEY (`listing_id`) REFERENCES `listings` (`id`);

--
-- Constraints for table `listing_equipments`
--
ALTER TABLE `listing_equipments`
  ADD CONSTRAINT `listing_equipments_ibfk_1` FOREIGN KEY (`listing_id`) REFERENCES `listings` (`id`),
  ADD CONSTRAINT `listing_equipments_ibfk_2` FOREIGN KEY (`equipment_id`) REFERENCES `equipments` (`id`);

--
-- Constraints for table `listing_images`
--
ALTER TABLE `listing_images`
  ADD CONSTRAINT `fk_listing_images_listings` FOREIGN KEY (`listing_id`) REFERENCES `listings` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `listing_images_ibfk_1` FOREIGN KEY (`listing_id`) REFERENCES `listings` (`id`);

--
-- Constraints for table `listing_locations`
--
ALTER TABLE `listing_locations`
  ADD CONSTRAINT `listing_locations_ibfk_1` FOREIGN KEY (`listing_id`) REFERENCES `listings` (`id`);

--
-- Constraints for table `listing_seo_info`
--
ALTER TABLE `listing_seo_info`
  ADD CONSTRAINT `listing_seo_info_ibfk_1` FOREIGN KEY (`listing_id`) REFERENCES `listings` (`id`);

--
-- Constraints for table `location_advantages`
--
ALTER TABLE `location_advantages`
  ADD CONSTRAINT `location_advantages_ibfk_1` FOREIGN KEY (`location_id`) REFERENCES `locations` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `fk_payment_affiliate_id` FOREIGN KEY (`affiliate_id`) REFERENCES `affiliates` (`affiliate_id`);

--
-- Constraints for table `premium_listings`
--
ALTER TABLE `premium_listings`
  ADD CONSTRAINT `fk_premium_plan` FOREIGN KEY (`premium_plan_id`) REFERENCES `premium_plans` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `premium_listings_ibfk_1` FOREIGN KEY (`listing_id`) REFERENCES `listings` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `premium_requests`
--
ALTER TABLE `premium_requests`
  ADD CONSTRAINT `premium_requests_ibfk_1` FOREIGN KEY (`listing_id`) REFERENCES `listings` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `referrals`
--
ALTER TABLE `referrals`
  ADD CONSTRAINT `fk_referred_id` FOREIGN KEY (`referred_id`) REFERENCES `affiliates` (`affiliate_id`),
  ADD CONSTRAINT `fk_referrer_id` FOREIGN KEY (`referrer_id`) REFERENCES `affiliates` (`affiliate_id`);

--
-- Constraints for table `referral_earnings`
--
ALTER TABLE `referral_earnings`
  ADD CONSTRAINT `fk_earning_affiliate_id` FOREIGN KEY (`affiliate_id`) REFERENCES `affiliates` (`affiliate_id`),
  ADD CONSTRAINT `fk_earning_referred_id` FOREIGN KEY (`referred_id`) REFERENCES `affiliates` (`affiliate_id`);

--
-- Constraints for table `user_notifications`
--
ALTER TABLE `user_notifications`
  ADD CONSTRAINT `user_notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `user_reviews`
--
ALTER TABLE `user_reviews`
  ADD CONSTRAINT `user_reviews_ibfk_1` FOREIGN KEY (`listing_id`) REFERENCES `listings` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `ville`
--
ALTER TABLE `ville`
  ADD CONSTRAINT `ville_ibfk_1` FOREIGN KEY (`country_id`) REFERENCES `pays` (`id`);

--
-- Constraints for table `weekly_traffic_data`
--
ALTER TABLE `weekly_traffic_data`
  ADD CONSTRAINT `fk_affiliate_id` FOREIGN KEY (`affiliate_id`) REFERENCES `affiliates` (`affiliate_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
