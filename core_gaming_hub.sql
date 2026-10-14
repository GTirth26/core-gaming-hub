-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Generation Time: May 09, 2026 at 01:50 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `core_gaming_hub`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(255) NOT NULL,
  `time` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activity_logs`
--


-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `game_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `comment` text NOT NULL,
  `rating` int(11) NOT NULL DEFAULT 5,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `comments`
--


-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `games`
--

CREATE TABLE `games` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `info` text DEFAULT NULL,
  `category` varchar(255) NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `images` varchar(255) DEFAULT NULL,
  `file_size_mb` varchar(255) DEFAULT NULL,
  `download_link` varchar(255) DEFAULT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'standard',
  `is_free` tinyint(1) NOT NULL DEFAULT 1,
  `price` decimal(8,2) DEFAULT NULL,
  `popularity` int(11) NOT NULL DEFAULT 0,
  `official_link` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `games`
--

INSERT INTO `games` (`id`, `title`, `info`, `category`, `image_path`, `images`, `file_size_mb`, `download_link`, `type`, `is_free`, `price`, `popularity`, `official_link`, `created_at`, `updated_at`) VALUES
(1, 'Grand Theft Auto V', 'Experience the thrill of Grand Theft Auto V! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Action & Adventure', 'assets/images/gta_v.png', 'assets/images/gta_v.png', '120885', NULL, 'standard', 1, NULL, 100, 'https://www.rockstargames.com/gta-v', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(2, 'Red Dead Redemption 2', 'Experience the thrill of Red Dead Redemption 2! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Action & Adventure', 'assets/images/rdr2.png', 'assets/images/rdr2.png', '31589', NULL, 'standard', 0, 24.99, 99, 'https://www.rockstargames.com/reddeadredemption2/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(3, 'Assassin\'s Creed Valhalla', 'Experience the thrill of Assassin\'s Creed Valhalla! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Action & Adventure', 'assets/images/sa1.png', 'assets/images/sa1.png', '46933', NULL, 'standard', 0, 35.99, 98, 'https://www.ubisoft.com/en-us/game/assassins-creed/valhalla', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(4, 'The Witcher 3: Wild Hunt', 'Experience the thrill of The Witcher 3: Wild Hunt! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Action & Adventure', 'assets/images/witcher3.png', 'assets/images/witcher3.png', '114524', NULL, 'standard', 1, NULL, 97, 'https://thewitcher.com/en/witcher3', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(5, 'Ghost of Tsushima', 'Experience the thrill of Ghost of Tsushima! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Action & Adventure', 'assets/images/sa2.png', 'assets/images/sa2.png', '105732', NULL, 'standard', 0, 48.99, 96, 'https://www.suckerpunch.com/category/games/ghost-of-tsushima/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(6, 'Horizon Zero Dawn', 'Experience the thrill of Horizon Zero Dawn! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Action & Adventure', 'assets/images/horizon_fw.png', 'assets/images/horizon_fw.png', '35053', NULL, 'standard', 0, 34.99, 95, 'https://www.guerrilla-games.com/games/horizon-zero-dawn', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(7, 'Elden Ring', 'Experience the thrill of Elden Ring! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Action & Adventure', 'assets/images/elden_ring.png', 'assets/images/elden_ring.png', '17507', NULL, 'standard', 1, NULL, 94, 'https://en.bandainamcoent.eu/elden-ring/elden-ring', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(8, 'Cyberpunk 2077', 'Experience the thrill of Cyberpunk 2077! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Action & Adventure', 'assets/images/cyberpunk.png', 'assets/images/cyberpunk.png', '24642', NULL, 'standard', 0, 42.99, 93, 'https://www.cyberpunk.net/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(9, 'Spider-Man 2', 'Experience the thrill of Spider-Man 2! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Action & Adventure', 'assets/images/spider man 2.jpg', 'assets/images/spider man 2.jpg', '77941', NULL, 'standard', 0, 27.99, 92, 'https://insomniac.games/game/marvels-spider-man-2/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(10, 'God of War', 'Experience the thrill of God of War! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Action & Adventure', 'assets/images/god_of_war.png', 'assets/images/god_of_war.png', '22717', NULL, 'standard', 1, NULL, 91, 'https://www.playstation.com/en-us/games/god-of-war/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(11, 'Baldur\'s Gate 3', 'Experience the thrill of Baldur\'s Gate 3! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'RPG & Strategy', 'assets/images/baldurs_gate_3.png', 'assets/images/baldurs_gate_3.png', '38446', NULL, 'standard', 1, NULL, 90, 'https://baldursgate3.game/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(12, 'Final Fantasy XIV', 'Experience the thrill of Final Fantasy XIV! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'RPG & Strategy', 'assets/images/ffxiv.png', 'assets/images/ffxiv.png', '41446', NULL, 'standard', 0, 31.99, 89, 'https://www.finalfantasyxiv.com/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(13, 'Persona 5 Royal', 'Experience the thrill of Persona 5 Royal! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'RPG & Strategy', 'assets/images/r1.png', 'assets/images/r1.png', '106592', NULL, 'standard', 0, 52.99, 88, 'https://atlus.com/p5r/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(14, 'Dragon Age: Inquisition', 'Experience the thrill of Dragon Age: Inquisition! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'RPG & Strategy', 'assets/images/r2.png', 'assets/images/r2.png', '90068', NULL, 'standard', 1, NULL, 87, 'https://www.ea.com/games/dragon-age/dragon-age-inquisition', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(15, 'Divinity: Original Sin 2', 'Experience the thrill of Divinity: Original Sin 2! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'RPG & Strategy', 'assets/images/r3.png', 'assets/images/r3.png', '48453', NULL, 'standard', 0, 37.99, 86, 'https://divinity.game/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(16, 'Civilization VI', 'Experience the thrill of Civilization VI! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'RPG & Strategy', 'assets/images/civ6.png', 'assets/images/civ6.png', '126481', NULL, 'standard', 0, 54.99, 85, 'https://civilization.com/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(17, 'Age of Empires IV', 'Experience the thrill of Age of Empires IV! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'RPG & Strategy', 'assets/images/aoe4.png', 'assets/images/aoe4.png', '74023', NULL, 'standard', 1, NULL, 84, 'https://www.ageofempires.com/games/age-of-empires-iv/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(18, 'Crusader Kings III', 'Experience the thrill of Crusader Kings III! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'RPG & Strategy', 'assets/images/s1.png', 'assets/images/s1.png', '35112', NULL, 'standard', 0, 19.99, 83, 'https://www.paradoxinteractive.com/games/crusader-kings-iii/about', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(19, 'Stellaris', 'Experience the thrill of Stellaris! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'RPG & Strategy', 'assets/images/s2.png', 'assets/images/s2.png', '42072', NULL, 'standard', 0, 25.99, 82, 'https://www.paradoxinteractive.com/games/stellaris/about', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(20, 'XCOM 2', 'Experience the thrill of XCOM 2! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'RPG & Strategy', 'assets/images/xcom_2.png', 'assets/images/xcom_2.png', '72346', NULL, 'standard', 1, NULL, 81, 'https://xcom.com/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(21, 'EA SPORTS FC 24', 'Experience the thrill of EA SPORTS FC 24! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Sports & Racing', 'assets/images/g1.png', 'assets/images/g1.png', '90456', NULL, 'standard', 1, NULL, 80, 'https://www.ea.com/games/ea-sports-fc/fc-24', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(22, 'NBA 2K24', 'Experience the thrill of NBA 2K24! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Sports & Racing', 'assets/images/g2.png', 'assets/images/g2.png', '123299', NULL, 'standard', 0, 21.99, 79, 'https://nba.2k.com/2k24/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(23, 'Forza Horizon 5', 'Experience the thrill of Forza Horizon 5! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Sports & Racing', 'assets/images/forza5.png', 'assets/images/forza5.png', '125564', NULL, 'standard', 0, 28.99, 78, 'https://forza.net/horizon/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(24, 'F1 24', 'Experience the thrill of F1 24! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Sports & Racing', 'assets/images/f1_24.png', 'assets/images/f1_24.png', '37673', NULL, 'standard', 1, NULL, 77, 'https://www.ea.com/games/f1/f1-24', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(25, 'Madden NFL 24', 'Experience the thrill of Madden NFL 24! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Sports & Racing', 'assets/images/g3.png', 'assets/images/g3.png', '100922', NULL, 'standard', 0, 49.99, 76, 'https://www.ea.com/games/madden-nfl/madden-nfl-24', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(26, 'Gran Turismo 7', 'Experience the thrill of Gran Turismo 7! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Sports & Racing', 'assets/images/gt7.png', 'assets/images/gt7.png', '48987', NULL, 'standard', 0, 63.99, 75, 'https://www.playstation.com/en-us/games/gran-turismo-7/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(27, 'Asphalt 9: Legends', 'Experience the thrill of Asphalt 9: Legends! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Sports & Racing', 'assets/images/asphalt_9.png', 'assets/images/asphalt_9.png', '36663', NULL, 'standard', 1, NULL, 74, 'https://www.gameloft.com/game/asphalt-9', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(28, 'WWE 2K23', 'Experience the thrill of WWE 2K23! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Sports & Racing', 'assets/images/g4.png', 'assets/images/g4.png', '61029', NULL, 'standard', 0, 30.99, 73, 'https://wwe.2k.com/2k23/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(29, 'Need for Speed Unbound', 'Experience the thrill of Need for Speed Unbound! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Sports & Racing', 'assets/images/nfs_unbound.png', 'assets/images/nfs_unbound.png', '112756', NULL, 'standard', 0, 43.99, 72, 'https://www.ea.com/games/need-for-speed/need-for-speed-unbound', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(30, 'Tony Hawk\'s Pro Skater 1 + 2', 'Experience the thrill of Tony Hawk\'s Pro Skater 1 + 2! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Sports & Racing', 'assets/images/g5.png', 'assets/images/g5.png', '136215', NULL, 'standard', 1, NULL, 71, 'https://www.tonyhawkthegame.com/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(31, 'Call of Duty: Warzone', 'Experience the thrill of Call of Duty: Warzone! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Shooters & Battle Royale', 'assets/images/cod_warzone.png', 'assets/images/cod_warzone.png', '94384', NULL, 'standard', 1, NULL, 70, 'https://www.callofduty.com/warzone', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(32, 'Apex Legends', 'Experience the thrill of Apex Legends! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Shooters & Battle Royale', 'assets/images/apex.png', 'assets/images/apex.png', '119615', NULL, 'standard', 0, 44.99, 69, 'https://www.ea.com/games/apex-legends', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(33, 'Fortnite', 'Experience the thrill of Fortnite! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Shooters & Battle Royale', 'assets/images/fortnite.png', 'assets/images/fortnite.png', '33261', NULL, 'standard', 0, 26.99, 68, 'https://www.fortnite.com/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(34, 'Valorant', 'Experience the thrill of Valorant! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Shooters & Battle Royale', 'assets/images/valorant_3layer.png', 'assets/images/valorant_3layer.png', '109934', NULL, 'standard', 1, NULL, 67, 'https://playvalorant.com/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(35, 'Counter-Strike 2', 'Experience the thrill of Counter-Strike 2! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Shooters & Battle Royale', 'assets/images/cs2.png', 'assets/images/cs2.png', '126211', NULL, 'standard', 0, 23.99, 66, 'https://www.counter-strike.net/cs2', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(36, 'Overwatch 2', 'Experience the thrill of Overwatch 2! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Shooters & Battle Royale', 'assets/images/overwatch2.png', 'assets/images/overwatch2.png', '94223', NULL, 'standard', 0, 31.99, 65, 'https://overwatch.blizzard.com/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(37, 'Among Us', 'Experience the thrill of Among Us! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Shooters & Battle Royale', 'assets/images/among_us.png', 'assets/images/among_us.png', '362', 'downloads/games/among-us.zip', 'standard', 1, NULL, 64, 'https://www.innersloth.com/games/among-us/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(38, 'Rainbow Six Siege', 'Experience the thrill of Rainbow Six Siege! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Shooters & Battle Royale', 'assets/images/r6.png', 'assets/images/r6.png', '32676', NULL, 'standard', 0, 51.99, 63, 'https://www.ubisoft.com/en-us/game/rainbow-six/siege', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(39, 'Destiny 2', 'Experience the thrill of Destiny 2! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Shooters & Battle Royale', 'assets/images/destiny2.png', 'assets/images/destiny2.png', '107976', NULL, 'standard', 0, 27.99, 62, 'https://www.bungie.net/7/en/destiny/newlight', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(40, 'Warframe', 'Experience the thrill of Warframe! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', 'Shooters & Battle Royale', 'assets/images/warframe.png', 'assets/images/warframe.png', '105339', NULL, 'standard', 1, NULL, 61, 'https://www.warframe.com/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(41, 'Black Myth: Wukong', 'Experience the thrill of Black Myth: Wukong! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', '4K Ultra HD Classics', 'assets/images/wukong_cover.png', 'assets/images/wukong_cover.png', '40225', NULL, 'ultra', 1, NULL, 60, 'https://www.heishenhua.com/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(42, 'Honkai: Star Rail', 'Experience the thrill of Honkai: Star Rail! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', '4K Ultra HD Classics', 'assets/images/Honkai Star Rail.jpg', 'assets/images/Honkai Star Rail.jpg', '103529', NULL, 'ultra', 0, 69.99, 59, 'https://hsr.hoyoverse.com/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(43, 'Alan Wake 2', 'Experience the thrill of Alan Wake 2! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', '4K Ultra HD Classics', 'assets/images/alan_wake_2.png', 'assets/images/alan_wake_2.png', '94772', NULL, 'ultra', 0, 60.99, 58, 'https://www.alanwake.com/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(44, 'Genshin Impact', 'Experience the thrill of Genshin Impact! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', '4K Ultra HD Classics', 'assets/images/genshin.png', 'assets/images/genshin.png', '108845', NULL, 'ultra', 1, NULL, 57, 'https://genshin.hoyoverse.com/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(45, 'Diablo IV', 'Experience the thrill of Diablo IV! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', '4K Ultra HD Classics', 'assets/images/diablo_4.png', 'assets/images/diablo_4.png', '122023', NULL, 'ultra', 0, 61.99, 56, 'https://diablo4.blizzard.com/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(46, 'Resident Evil 4', 'Experience the thrill of Resident Evil 4! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', '4K Ultra HD Classics', 'assets/images/g6.png', 'assets/images/g6.png', '131691', NULL, 'ultra', 0, 48.99, 55, 'https://www.residentevil.com/re4/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(47, 'Rocket League', 'Experience the thrill of Rocket League! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', '4K Ultra HD Classics', 'assets/images/rocket_league.png', 'assets/images/rocket_league.png', '468', 'downloads/games/rocket-league.zip', 'ultra', 1, NULL, 54, 'https://www.rocketleague.com/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(48, 'Dota 2', 'Experience the thrill of Dota 2! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', '4K Ultra HD Classics', 'assets/images/dota_2.png', 'assets/images/dota_2.png', '41843', NULL, 'ultra', 0, 55.99, 53, 'https://www.dota2.com/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(49, 'Clash of Clans', 'Experience the thrill of Clash of Clans! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', '4K Ultra HD Classics', 'assets/images/clash_of_clans.png', 'assets/images/clash_of_clans.png', '144247', NULL, 'ultra', 0, 49.99, 52, 'https://supercell.com/en/games/clashofclans/', '2026-04-07 08:47:32', '2026-04-07 08:47:32'),
(50, 'Roblox', 'Experience the thrill of Roblox! Packed with intense action, stunning visuals, and incredible gameplay. System requirements vary.', '4K Ultra HD Classics', 'assets/images/roblox.png', 'assets/images/roblox.png', '674', 'downloads/games/roblox.zip', 'ultra', 1, NULL, 51, 'https://www.roblox.com/', '2026-04-07 08:47:32', '2026-04-07 08:47:32');

-- --------------------------------------------------------

--
-- Table structure for table `game_images`
--

CREATE TABLE `game_images` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `game_id` bigint(20) UNSIGNED NOT NULL,
  `image_url` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `game_images`
--

INSERT INTO `game_images` (`id`, `game_id`, `image_url`, `created_at`, `updated_at`) VALUES
(1, 1, 'assets/images/gta 1.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(2, 1, 'assets/images/gta 2.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(3, 1, 'assets/images/gta 3.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(4, 1, 'assets/images/gta 4.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(5, 1, 'assets/images/gta 5.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(6, 1, 'assets/images/gta 6.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(7, 2, 'assets/images/rdr 1.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(8, 2, 'assets/images/rdr 2.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(9, 2, 'assets/images/rdr 3.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(10, 2, 'assets/images/rdr 4.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(11, 2, 'assets/images/rdr 5.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(12, 2, 'assets/images/rdr 6.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(13, 3, 'assets/images/ac 1.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(14, 3, 'assets/images/ac 2.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(15, 3, 'assets/images/ac 3.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(16, 3, 'assets/images/ac 4.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(17, 3, 'assets/images/ac 5.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(18, 3, 'assets/images/ac 6.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(19, 4, 'assets/images/the witcher 3 1.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(20, 4, 'assets/images/the witcher 3 2.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(21, 4, 'assets/images/the witcher 3 3.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(22, 4, 'assets/images/the witcher 3 4.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(23, 4, 'assets/images/the witcher 3 5.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(24, 4, 'assets/images/the witcher 3 6.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(25, 5, 'assets/images/got 1.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(26, 5, 'assets/images/got 2.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(27, 5, 'assets/images/got 3.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(28, 5, 'assets/images/got 4.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(29, 5, 'assets/images/got 5.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(30, 5, 'assets/images/got 6.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(31, 6, 'assets/images/horizon.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(32, 6, 'assets/images/horizon 2.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(33, 6, 'assets/images/horizon 3.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(34, 6, 'assets/images/horizon 4.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(35, 6, 'assets/images/horizon 5.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(36, 6, 'assets/images/horizon 6.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(37, 7, 'assets/images/elden ring.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(38, 7, 'assets/images/elden ring 2.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(39, 7, 'assets/images/elden ring 3.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(40, 7, 'assets/images/elden ring 4.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(41, 7, 'assets/images/elden ring 5.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(42, 7, 'assets/images/elden ring 6.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(43, 8, 'assets/images/syberpunk.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(44, 8, 'assets/images/syberpunk 2.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(45, 8, 'assets/images/syberpunk 3.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(46, 8, 'assets/images/syberpunk 4.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(47, 8, 'assets/images/syberpunk 5.jpg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(48, 8, 'assets/images/syberpunk 6.jpeg', '2026-04-07 08:48:06', '2026-04-07 08:48:06'),
(945, 43, 'assets/images/project/Alan Wake 2/images (1).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(946, 43, 'assets/images/project/Alan Wake 2/images (2).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(947, 43, 'assets/images/project/Alan Wake 2/images (3).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(948, 43, 'assets/images/project/Alan Wake 2/images (4).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(949, 43, 'assets/images/project/Alan Wake 2/images (5).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(950, 43, 'assets/images/project/Alan Wake 2/images.jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(951, 37, 'assets/images/project/Among Us/images (1).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(952, 37, 'assets/images/project/Among Us/images (2).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(953, 37, 'assets/images/project/Among Us/images (3).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(954, 37, 'assets/images/project/Among Us/images (4).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(955, 37, 'assets/images/project/Among Us/images (5).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(956, 37, 'assets/images/project/Among Us/images (6).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(957, 37, 'assets/images/project/Among Us/images (7).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(958, 37, 'assets/images/project/Among Us/images (8).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(959, 37, 'assets/images/project/Among Us/images.jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(960, 32, 'assets/images/project/Apex Legends/images (1).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(961, 32, 'assets/images/project/Apex Legends/images (2).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(962, 32, 'assets/images/project/Apex Legends/images (3).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(963, 32, 'assets/images/project/Apex Legends/images (4).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(964, 32, 'assets/images/project/Apex Legends/images (5).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(965, 32, 'assets/images/project/Apex Legends/images (6).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(966, 32, 'assets/images/project/Apex Legends/images (7).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(967, 32, 'assets/images/project/Apex Legends/images.jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(968, 27, 'assets/images/project/Asphalt 9 Legends/images (1).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(969, 27, 'assets/images/project/Asphalt 9 Legends/images (2).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(970, 27, 'assets/images/project/Asphalt 9 Legends/images (3).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(971, 27, 'assets/images/project/Asphalt 9 Legends/images (4).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(972, 27, 'assets/images/project/Asphalt 9 Legends/images (5).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(973, 27, 'assets/images/project/Asphalt 9 Legends/images.jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(974, 31, 'assets/images/project/Call of Duty Warzone/images (1).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(975, 31, 'assets/images/project/Call of Duty Warzone/images (2).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(976, 31, 'assets/images/project/Call of Duty Warzone/images (3).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(977, 31, 'assets/images/project/Call of Duty Warzone/images (4).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(978, 31, 'assets/images/project/Call of Duty Warzone/images (5).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(979, 31, 'assets/images/project/Call of Duty Warzone/images.jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(980, 49, 'assets/images/project/Clash of Clans/images (1).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(981, 49, 'assets/images/project/Clash of Clans/images (2).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(982, 49, 'assets/images/project/Clash of Clans/images (3).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(983, 49, 'assets/images/project/Clash of Clans/images (4).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(984, 49, 'assets/images/project/Clash of Clans/images (5).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(985, 49, 'assets/images/project/Clash of Clans/images.jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(986, 35, 'assets/images/project/Counter-Strike 2/images (1).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(987, 35, 'assets/images/project/Counter-Strike 2/images (2).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(988, 35, 'assets/images/project/Counter-Strike 2/images (3).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(989, 35, 'assets/images/project/Counter-Strike 2/images (4).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(990, 35, 'assets/images/project/Counter-Strike 2/images (5).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(991, 35, 'assets/images/project/Counter-Strike 2/images.jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(992, 39, 'assets/images/project/Destiny 2/images (1).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(993, 39, 'assets/images/project/Destiny 2/images (2).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(994, 39, 'assets/images/project/Destiny 2/images (3).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(995, 39, 'assets/images/project/Destiny 2/images (4).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(996, 39, 'assets/images/project/Destiny 2/images (5).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(997, 39, 'assets/images/project/Destiny 2/images.jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(998, 45, 'assets/images/project/Diablo IV/images (1).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(999, 45, 'assets/images/project/Diablo IV/images (2).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1000, 45, 'assets/images/project/Diablo IV/images (3).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1001, 45, 'assets/images/project/Diablo IV/images (4).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1002, 45, 'assets/images/project/Diablo IV/images (5).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1003, 45, 'assets/images/project/Diablo IV/images.jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1004, 48, 'assets/images/project/Dota 2/images (1).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1005, 48, 'assets/images/project/Dota 2/images (2).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1006, 48, 'assets/images/project/Dota 2/images (3).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1007, 48, 'assets/images/project/Dota 2/images (4).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1008, 48, 'assets/images/project/Dota 2/images (5).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1009, 48, 'assets/images/project/Dota 2/images.jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1010, 21, 'assets/images/project/EA SPORTS FC 24/images (1).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1011, 21, 'assets/images/project/EA SPORTS FC 24/images (2).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1012, 21, 'assets/images/project/EA SPORTS FC 24/images (3).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1013, 21, 'assets/images/project/EA SPORTS FC 24/images (4).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1014, 21, 'assets/images/project/EA SPORTS FC 24/images (5).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1015, 21, 'assets/images/project/EA SPORTS FC 24/images.jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1016, 24, 'assets/images/project/F1 24/images (1).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1017, 24, 'assets/images/project/F1 24/images (2).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1018, 24, 'assets/images/project/F1 24/images (3).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1019, 24, 'assets/images/project/F1 24/images (4).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1020, 24, 'assets/images/project/F1 24/images (6).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1021, 24, 'assets/images/project/F1 24/images.jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1022, 33, 'assets/images/project/Fortnite/images (8).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1023, 33, 'assets/images/project/Fortnite/images.jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1024, 23, 'assets/images/project/Forza Horizon 5/images (1).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1025, 23, 'assets/images/project/Forza Horizon 5/images (2).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1026, 23, 'assets/images/project/Forza Horizon 5/images (3).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1027, 23, 'assets/images/project/Forza Horizon 5/images (4).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1028, 23, 'assets/images/project/Forza Horizon 5/images (5).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1029, 23, 'assets/images/project/Forza Horizon 5/images.jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1030, 44, 'assets/images/project/Genshin Impact/images (1).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1031, 44, 'assets/images/project/Genshin Impact/images (2).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1032, 44, 'assets/images/project/Genshin Impact/images (3).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1033, 44, 'assets/images/project/Genshin Impact/images (4).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1034, 44, 'assets/images/project/Genshin Impact/images (5).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1035, 44, 'assets/images/project/Genshin Impact/images.jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1036, 26, 'assets/images/project/Gran Turismo 7/images (1).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1037, 26, 'assets/images/project/Gran Turismo 7/images (2).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1038, 26, 'assets/images/project/Gran Turismo 7/images (3).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1039, 26, 'assets/images/project/Gran Turismo 7/images (4).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1040, 26, 'assets/images/project/Gran Turismo 7/images (7).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1041, 26, 'assets/images/project/Gran Turismo 7/images.jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1042, 42, 'assets/images/project/Honkai Star Rail/images (1).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1043, 42, 'assets/images/project/Honkai Star Rail/images (2).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1044, 42, 'assets/images/project/Honkai Star Rail/images (3).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1045, 42, 'assets/images/project/Honkai Star Rail/images (4).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1046, 42, 'assets/images/project/Honkai Star Rail/images (5).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1047, 42, 'assets/images/project/Honkai Star Rail/images.jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1048, 25, 'assets/images/project/Madden NFL 24/images (1).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1049, 25, 'assets/images/project/Madden NFL 24/images (2).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1050, 25, 'assets/images/project/Madden NFL 24/images (3).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1051, 25, 'assets/images/project/Madden NFL 24/images (4).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1052, 25, 'assets/images/project/Madden NFL 24/images (5).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1053, 25, 'assets/images/project/Madden NFL 24/images (6).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1054, 25, 'assets/images/project/Madden NFL 24/images.jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1055, 22, 'assets/images/project/NBA 2K24/images (1).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1056, 22, 'assets/images/project/NBA 2K24/images (2).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1057, 22, 'assets/images/project/NBA 2K24/images (3).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1058, 22, 'assets/images/project/NBA 2K24/images (4).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1059, 22, 'assets/images/project/NBA 2K24/images (6).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1060, 22, 'assets/images/project/NBA 2K24/images.jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1061, 29, 'assets/images/project/Need for Speed Unbound/images (1).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1062, 29, 'assets/images/project/Need for Speed Unbound/images (2).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1063, 29, 'assets/images/project/Need for Speed Unbound/images (3).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1064, 29, 'assets/images/project/Need for Speed Unbound/images (4).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1065, 29, 'assets/images/project/Need for Speed Unbound/images (5).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1066, 29, 'assets/images/project/Need for Speed Unbound/images.jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1067, 36, 'assets/images/project/Overwatch 2/images (1).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1068, 36, 'assets/images/project/Overwatch 2/images (2).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1069, 36, 'assets/images/project/Overwatch 2/images (3).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1070, 36, 'assets/images/project/Overwatch 2/images (4).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1071, 36, 'assets/images/project/Overwatch 2/images (5).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1072, 36, 'assets/images/project/Overwatch 2/images.jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1073, 38, 'assets/images/project/Rainbow Six Siege/images (1).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1074, 38, 'assets/images/project/Rainbow Six Siege/images (2).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1075, 38, 'assets/images/project/Rainbow Six Siege/images (3).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1076, 38, 'assets/images/project/Rainbow Six Siege/images (4).jpg', '2026-04-15 08:15:30', '2026-04-15 08:15:30'),
(1077, 38, 'assets/images/project/Rainbow Six Siege/images (5).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1078, 38, 'assets/images/project/Rainbow Six Siege/images.jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1079, 46, 'assets/images/project/Resident Evil 4/images (1).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1080, 46, 'assets/images/project/Resident Evil 4/images (2).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1081, 46, 'assets/images/project/Resident Evil 4/images (3).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1082, 46, 'assets/images/project/Resident Evil 4/images (4).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1083, 46, 'assets/images/project/Resident Evil 4/images (5).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1084, 46, 'assets/images/project/Resident Evil 4/images.jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1085, 50, 'assets/images/project/Roblox/images (1).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1086, 50, 'assets/images/project/Roblox/images (2).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1087, 50, 'assets/images/project/Roblox/images (3).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1088, 50, 'assets/images/project/Roblox/images (4).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1089, 50, 'assets/images/project/Roblox/images (5).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1090, 50, 'assets/images/project/Roblox/images (6).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1091, 47, 'assets/images/project/Rocket League/images (1).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1092, 47, 'assets/images/project/Rocket League/images (2).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1093, 47, 'assets/images/project/Rocket League/images (3).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1094, 47, 'assets/images/project/Rocket League/images (4).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1095, 47, 'assets/images/project/Rocket League/images (5).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1096, 47, 'assets/images/project/Rocket League/images.jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1097, 30, 'assets/images/project/Tony Hawk\'s Pro Skater 1 + 2/images (1).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1098, 30, 'assets/images/project/Tony Hawk\'s Pro Skater 1 + 2/images (2).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1099, 30, 'assets/images/project/Tony Hawk\'s Pro Skater 1 + 2/images (3).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1100, 30, 'assets/images/project/Tony Hawk\'s Pro Skater 1 + 2/images (4).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1101, 30, 'assets/images/project/Tony Hawk\'s Pro Skater 1 + 2/images (6).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1102, 30, 'assets/images/project/Tony Hawk\'s Pro Skater 1 + 2/images.jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1103, 34, 'assets/images/project/Valorant/images (10).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1104, 34, 'assets/images/project/Valorant/images (11).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1105, 34, 'assets/images/project/Valorant/images (6).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1106, 34, 'assets/images/project/Valorant/images (7).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1107, 34, 'assets/images/project/Valorant/images (8).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1108, 34, 'assets/images/project/Valorant/images (9).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1109, 28, 'assets/images/project/WWE 2K23/images (1).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1110, 28, 'assets/images/project/WWE 2K23/images (2).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1111, 28, 'assets/images/project/WWE 2K23/images (3).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1112, 28, 'assets/images/project/WWE 2K23/images (4).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1113, 28, 'assets/images/project/WWE 2K23/images (6).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1114, 28, 'assets/images/project/WWE 2K23/images.jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1115, 40, 'assets/images/project/Warframe/images (1).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1116, 40, 'assets/images/project/Warframe/images (2).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1117, 40, 'assets/images/project/Warframe/images (3).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1118, 40, 'assets/images/project/Warframe/images (4).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1119, 40, 'assets/images/project/Warframe/images (5).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1120, 40, 'assets/images/project/Warframe/images.jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1121, 17, 'assets/images/project/age of empire/images (1).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1122, 17, 'assets/images/project/age of empire/images (2).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1123, 17, 'assets/images/project/age of empire/images (3).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1124, 17, 'assets/images/project/age of empire/images (4).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1125, 17, 'assets/images/project/age of empire/images (5).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1126, 17, 'assets/images/project/age of empire/images (6).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1127, 17, 'assets/images/project/age of empire/images.jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1128, 11, 'assets/images/project/baldursgate3/download (1).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1129, 11, 'assets/images/project/baldursgate3/download (2).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1130, 11, 'assets/images/project/baldursgate3/download (3).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1131, 11, 'assets/images/project/baldursgate3/download (4).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1132, 11, 'assets/images/project/baldursgate3/download (5).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1133, 11, 'assets/images/project/baldursgate3/download.jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1134, 14, 'assets/images/project/dragon age/download (1).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1135, 14, 'assets/images/project/dragon age/download (2).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1136, 14, 'assets/images/project/dragon age/download (3).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1137, 14, 'assets/images/project/dragon age/download (4).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1138, 14, 'assets/images/project/dragon age/download (5).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1139, 14, 'assets/images/project/dragon age/download.jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1140, 12, 'assets/images/project/final fantasy xiv/download (1).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1141, 12, 'assets/images/project/final fantasy xiv/download (2).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1142, 12, 'assets/images/project/final fantasy xiv/download (3).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1143, 12, 'assets/images/project/final fantasy xiv/download (4).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1144, 12, 'assets/images/project/final fantasy xiv/download (6).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1145, 12, 'assets/images/project/final fantasy xiv/download.jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1146, 15, 'assets/images/project/origin/images (1).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1147, 15, 'assets/images/project/origin/images (2).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1148, 15, 'assets/images/project/origin/images (3).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1149, 15, 'assets/images/project/origin/images (4).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1150, 15, 'assets/images/project/origin/images (5).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1151, 15, 'assets/images/project/origin/images.jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1152, 13, 'assets/images/project/personal 5 royal/download (1).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1153, 13, 'assets/images/project/personal 5 royal/download (2).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1154, 13, 'assets/images/project/personal 5 royal/download (5).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1155, 13, 'assets/images/project/personal 5 royal/download.jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1156, 13, 'assets/images/project/personal 5 royal/images (1).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1157, 13, 'assets/images/project/personal 5 royal/images.jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1158, 41, 'assets/images/project/wookon/images (1).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1159, 41, 'assets/images/project/wookon/images (2).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1160, 41, 'assets/images/project/wookon/images (3).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1161, 41, 'assets/images/project/wookon/images (4).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1162, 41, 'assets/images/project/wookon/images (5).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1163, 41, 'assets/images/project/wookon/images.jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1164, 20, 'assets/images/project/xom2/images (1).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1165, 20, 'assets/images/project/xom2/images (2).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1166, 20, 'assets/images/project/xom2/images (3).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1167, 20, 'assets/images/project/xom2/images (4).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1168, 20, 'assets/images/project/xom2/images (7).jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31'),
(1169, 20, 'assets/images/project/xom2/images.jpg', '2026-04-15 08:15:31', '2026-04-15 08:15:31');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_03_23_092457_create_games_table', 1),
(5, '2026_03_23_121052_add_official_link_to_games_table', 1),
(6, '2026_03_23_125304_create_purchases_table', 1),
(7, '2026_03_23_130336_add_contact_and_role_to_users_table', 1),
(8, '2026_03_23_135054_create_activity_logs_table', 1),
(9, '2026_03_24_161233_add_redirect_choice_to_purchases_table', 1),
(10, '2026_03_30_143737_add_game_details_to_games_table', 1),
(11, '2026_03_30_151835_create_game_images_table', 1),
(12, '2026_04_21_000000_create_comments_table', 2);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchases`
--

CREATE TABLE `purchases` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `game_title` varchar(255) NOT NULL,
  `customer_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `contact` varchar(255) NOT NULL,
  `price` decimal(8,2) DEFAULT NULL,
  `official_link` varchar(255) NOT NULL,
  `redirect_choice` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchases`
--


-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `contact` varchar(255) DEFAULT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'user'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--


--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `activity_logs_user_id_foreign` (`user_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `comments_game_id_foreign` (`game_id`),
  ADD KEY `comments_user_id_foreign` (`user_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `games`
--
ALTER TABLE `games`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `game_images`
--
ALTER TABLE `game_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `game_images_game_id_foreign` (`game_id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `purchases`
--
ALTER TABLE `purchases`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=100;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=280;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `games`
--
ALTER TABLE `games`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `game_images`
--
ALTER TABLE `game_images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1170;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `purchases`
--
ALTER TABLE `purchases`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `comments_game_id_foreign` FOREIGN KEY (`game_id`) REFERENCES `games` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `comments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `game_images`
--
ALTER TABLE `game_images`
  ADD CONSTRAINT `game_images_game_id_foreign` FOREIGN KEY (`game_id`) REFERENCES `games` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
