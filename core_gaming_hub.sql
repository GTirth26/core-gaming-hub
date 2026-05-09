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

INSERT INTO `activity_logs` (`id`, `user_id`, `type`, `time`, `created_at`, `updated_at`) VALUES
(1, 11, 'LOGIN', '2026-04-06 19:47:36', '2026-04-07 08:47:36', '2026-04-07 08:47:36'),
(2, 6, 'LOGOUT', '2026-04-06 11:47:36', '2026-04-07 08:47:36', '2026-04-07 08:47:36'),
(3, 3, 'LOGIN', '2026-04-06 18:47:36', '2026-04-07 08:47:36', '2026-04-07 08:47:36'),
(4, 2, 'LOGOUT', '2026-04-05 14:47:36', '2026-04-07 08:47:36', '2026-04-07 08:47:36'),
(5, 8, 'LOGOUT', '2026-04-06 22:47:36', '2026-04-07 08:47:36', '2026-04-07 08:47:36'),
(6, 4, 'LOGOUT', '2026-04-07 06:47:36', '2026-04-07 08:47:36', '2026-04-07 08:47:36'),
(7, 6, 'LOGOUT', '2026-04-06 06:47:36', '2026-04-07 08:47:36', '2026-04-07 08:47:36'),
(8, 4, 'LOGIN', '2026-04-06 11:47:36', '2026-04-07 08:47:36', '2026-04-07 08:47:36'),
(9, 8, 'LOGIN', '2026-04-06 10:47:36', '2026-04-07 08:47:36', '2026-04-07 08:47:36'),
(10, 9, 'LOGIN', '2026-04-05 14:47:36', '2026-04-07 08:47:36', '2026-04-07 08:47:36'),
(11, 11, 'LOGIN', '2026-04-05 09:47:36', '2026-04-07 08:47:36', '2026-04-07 08:47:36'),
(12, 4, 'LOGIN', '2026-04-06 10:47:36', '2026-04-07 08:47:36', '2026-04-07 08:47:36'),
(13, 5, 'LOGOUT', '2026-04-07 01:47:36', '2026-04-07 08:47:36', '2026-04-07 08:47:36'),
(14, 2, 'LOGOUT', '2026-04-06 15:47:36', '2026-04-07 08:47:36', '2026-04-07 08:47:36'),
(15, 7, 'LOGIN', '2026-04-06 14:47:36', '2026-04-07 08:47:36', '2026-04-07 08:47:36'),
(45, 19, 'NEW REGISTRATION', '2026-04-15 10:27:33', '2026-04-15 10:27:33', '2026-04-15 10:27:33'),
(46, 19, 'LOGOUT', '2026-04-15 10:29:24', '2026-04-15 10:29:24', '2026-04-15 10:29:24'),
(47, 19, 'LOGIN', '2026-04-15 10:29:44', '2026-04-15 10:29:44', '2026-04-15 10:29:44'),
(48, 19, 'LOGOUT', '2026-04-15 10:36:17', '2026-04-15 10:36:17', '2026-04-15 10:36:17'),
(49, 20, 'ADMIN LOGIN', '2026-04-15 10:54:05', '2026-04-15 10:54:05', '2026-04-15 10:54:05'),
(50, 21, 'NEW REGISTRATION', '2026-04-15 10:54:45', '2026-04-15 10:54:45', '2026-04-15 10:54:45'),
(51, 21, 'LOGOUT', '2026-04-15 10:55:44', '2026-04-15 10:55:44', '2026-04-15 10:55:44'),
(52, 21, 'ACCOUNT DETAILS RESTORED / LOGIN', '2026-04-15 11:08:02', '2026-04-15 11:08:02', '2026-04-15 11:08:02'),
(53, 21, 'LOGOUT', '2026-04-15 11:08:17', '2026-04-15 11:08:17', '2026-04-15 11:08:17'),
(54, 22, 'NEW REGISTRATION (Unified)', '2026-04-15 11:12:46', '2026-04-15 11:12:46', '2026-04-15 11:12:46'),
(55, 22, 'LOGOUT', '2026-04-15 11:13:41', '2026-04-15 11:13:41', '2026-04-15 11:13:41'),
(56, 23, 'NEW REGISTRATION (Login Page)', '2026-04-15 11:23:56', '2026-04-15 11:23:56', '2026-04-15 11:23:56'),
(57, 23, 'LOGOUT', '2026-04-15 11:25:14', '2026-04-15 11:25:14', '2026-04-15 11:25:14'),
(58, 23, 'LOGIN (Unified)', '2026-04-15 11:25:28', '2026-04-15 11:25:28', '2026-04-15 11:25:28'),
(59, 23, 'LOGOUT', '2026-04-15 11:34:52', '2026-04-15 11:34:52', '2026-04-15 11:34:52'),
(60, 22, 'ACCOUNT UPDATE / LOGIN', '2026-04-15 11:35:24', '2026-04-15 11:35:24', '2026-04-15 11:35:24'),
(61, 22, 'LOGOUT', '2026-04-15 11:35:31', '2026-04-15 11:35:31', '2026-04-15 11:35:31'),
(62, 20, 'ACCOUNT UPDATE / LOGIN', '2026-04-15 23:58:19', '2026-04-15 23:58:19', '2026-04-15 23:58:19'),
(63, 20, 'LOGOUT', '2026-04-15 23:59:13', '2026-04-15 23:59:13', '2026-04-15 23:59:13'),
(64, 21, 'ACCOUNT UPDATE / LOGIN', '2026-04-15 23:59:31', '2026-04-15 23:59:31', '2026-04-15 23:59:31'),
(65, 21, 'LOGOUT', '2026-04-16 00:02:21', '2026-04-16 00:02:21', '2026-04-16 00:02:21'),
(66, 24, 'ADMIN LOGIN (Master Key)', '2026-04-16 00:08:54', '2026-04-16 00:08:54', '2026-04-16 00:08:54'),
(67, 24, 'LOGOUT', '2026-04-16 00:09:25', '2026-04-16 00:09:25', '2026-04-16 00:09:25'),
(68, 25, 'NEW REGISTRATION (Unified)', '2026-04-16 00:09:53', '2026-04-16 00:09:53', '2026-04-16 00:09:53'),
(69, 25, 'LOGOUT', '2026-04-16 00:12:26', '2026-04-16 00:12:26', '2026-04-16 00:12:26'),
(70, 26, 'NEW REGISTRATION (Unified)', '2026-04-16 00:13:31', '2026-04-16 00:13:31', '2026-04-16 00:13:31'),
(71, 26, 'LOGOUT', '2026-04-16 00:17:51', '2026-04-16 00:17:51', '2026-04-16 00:17:51'),
(72, 27, 'NEW REGISTRATION (Unified)', '2026-04-16 00:18:20', '2026-04-16 00:18:20', '2026-04-16 00:18:20'),
(73, 27, 'LOGOUT', '2026-04-16 00:18:37', '2026-04-16 00:18:37', '2026-04-16 00:18:37'),
(74, 28, 'NEW REGISTRATION (Unified)', '2026-04-16 00:19:43', '2026-04-16 00:19:43', '2026-04-16 00:19:43'),
(75, 28, 'LOGOUT', '2026-04-16 00:20:03', '2026-04-16 00:20:03', '2026-04-16 00:20:03'),
(76, 20, 'ACCOUNT UPDATE / LOGIN', '2026-04-16 00:20:47', '2026-04-16 00:20:47', '2026-04-16 00:20:47'),
(77, 20, 'ACCOUNT UPDATE / LOGIN', '2026-04-21 09:48:23', '2026-04-21 09:48:23', '2026-04-21 09:48:23'),
(78, 29, 'NEW REGISTRATION', '2026-04-21 09:54:09', '2026-04-21 09:54:09', '2026-04-21 09:54:09'),
(79, 29, 'LOGOUT', '2026-04-21 09:54:48', '2026-04-21 09:54:48', '2026-04-21 09:54:48'),
(80, 30, 'NEW REGISTRATION', '2026-04-21 09:55:27', '2026-04-21 09:55:27', '2026-04-21 09:55:27'),
(81, 30, 'LOGOUT', '2026-04-21 10:06:18', '2026-04-21 10:06:18', '2026-04-21 10:06:18'),
(82, 29, 'LOGIN (Unified)', '2026-04-21 10:12:01', '2026-04-21 10:12:01', '2026-04-21 10:12:01'),
(83, 20, 'ACCOUNT UPDATE / LOGIN', '2026-05-01 21:43:59', '2026-05-01 21:43:59', '2026-05-01 21:43:59'),
(84, 20, 'LOGOUT', '2026-05-01 21:44:24', '2026-05-01 21:44:24', '2026-05-01 21:44:24'),
(87, 32, 'ADMIN LOGIN (Master Key)', '2026-05-01 21:54:35', '2026-05-01 21:54:35', '2026-05-01 21:54:35'),
(88, 32, 'LOGOUT', '2026-05-01 21:55:45', '2026-05-01 21:55:45', '2026-05-01 21:55:45'),
(89, 29, 'ACCOUNT UPDATE / LOGIN', '2026-05-01 21:56:05', '2026-05-01 21:56:05', '2026-05-01 21:56:05'),
(90, 29, 'LOGOUT', '2026-05-01 21:59:58', '2026-05-01 21:59:58', '2026-05-01 21:59:58'),
(91, 33, 'NEW ADMIN SIGNUP', '2026-05-01 22:16:06', '2026-05-01 22:16:06', '2026-05-01 22:16:06'),
(92, 29, 'ACCOUNT UPDATE / LOGIN', '2026-05-01 22:24:36', '2026-05-01 22:24:36', '2026-05-01 22:24:36'),
(93, 29, 'LOGOUT', '2026-05-01 22:33:12', '2026-05-01 22:33:12', '2026-05-01 22:33:12'),
(94, 19, 'ACCOUNT UPDATE / LOGIN', '2026-05-01 22:33:34', '2026-05-01 22:33:34', '2026-05-01 22:33:34'),
(95, 20, 'ACCOUNT UPDATE / LOGIN', '2026-05-02 01:27:05', '2026-05-02 01:27:05', '2026-05-02 01:27:05'),
(96, 20, 'LOGOUT', '2026-05-02 02:05:47', '2026-05-02 02:05:47', '2026-05-02 02:05:47'),
(97, 29, 'ACCOUNT UPDATE / LOGIN', '2026-05-02 02:06:38', '2026-05-02 02:06:38', '2026-05-02 02:06:38'),
(98, 29, 'LOGOUT', '2026-05-02 02:18:41', '2026-05-02 02:18:41', '2026-05-02 02:18:41'),
(99, 29, 'ACCOUNT UPDATE / LOGIN', '2026-05-02 02:18:58', '2026-05-02 02:18:58', '2026-05-02 02:18:58');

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

INSERT INTO `comments` (`id`, `game_id`, `user_id`, `name`, `email`, `comment`, `rating`, `created_at`, `updated_at`) VALUES
(1, 12, 30, 'yuji', 'yuji420@gmail.com', 'very nice game', 5, '2026-04-21 10:05:58', '2026-04-21 10:05:58'),
(2, 1, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:08:40', '2026-04-21 10:08:40'),
(3, 1, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:08:40', '2026-04-21 10:08:40'),
(4, 1, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:08:40', '2026-04-21 10:08:40'),
(5, 1, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:08:40', '2026-04-21 10:08:40'),
(6, 1, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:08:40', '2026-04-21 10:08:40'),
(7, 2, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:08:40', '2026-04-21 10:08:40'),
(8, 2, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:08:41', '2026-04-21 10:08:41'),
(9, 2, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:08:41', '2026-04-21 10:08:41'),
(10, 2, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:08:41', '2026-04-21 10:08:41'),
(11, 2, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:08:41', '2026-04-21 10:08:41'),
(12, 3, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:08:41', '2026-04-21 10:08:41'),
(13, 3, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:08:41', '2026-04-21 10:08:41'),
(14, 3, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:08:41', '2026-04-21 10:08:41'),
(15, 3, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:08:41', '2026-04-21 10:08:41'),
(16, 3, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:08:41', '2026-04-21 10:08:41'),
(17, 4, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:08:41', '2026-04-21 10:08:41'),
(18, 4, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:08:41', '2026-04-21 10:08:41'),
(19, 4, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:08:41', '2026-04-21 10:08:41'),
(20, 4, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:08:41', '2026-04-21 10:08:41'),
(21, 4, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:08:41', '2026-04-21 10:08:41'),
(22, 5, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:08:41', '2026-04-21 10:08:41'),
(23, 5, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:08:41', '2026-04-21 10:08:41'),
(24, 5, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:08:41', '2026-04-21 10:08:41'),
(25, 5, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:08:41', '2026-04-21 10:08:41'),
(26, 5, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:08:41', '2026-04-21 10:08:41'),
(27, 1, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(28, 1, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(29, 1, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(30, 1, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(31, 1, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(32, 2, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(33, 2, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(34, 2, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(35, 2, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(36, 2, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(37, 3, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(38, 3, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(39, 3, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(40, 3, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(41, 3, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(42, 4, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(43, 4, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(44, 4, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(45, 4, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(46, 4, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(47, 5, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(48, 5, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(49, 5, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(50, 5, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(51, 5, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(52, 6, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(53, 6, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(54, 6, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(55, 6, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(56, 6, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(57, 7, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(58, 7, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(59, 7, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(60, 7, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(61, 7, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(62, 8, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(63, 8, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(64, 8, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(65, 8, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(66, 8, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(67, 9, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(68, 9, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(69, 9, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(70, 9, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(71, 9, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(72, 10, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(73, 10, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(74, 10, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(75, 10, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(76, 10, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(77, 11, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(78, 11, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(79, 11, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(80, 11, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(81, 11, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(82, 12, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(83, 12, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(84, 12, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(85, 12, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(86, 12, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(87, 13, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(88, 13, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(89, 13, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(90, 13, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(91, 13, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(92, 14, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(93, 14, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(94, 14, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(95, 14, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(96, 14, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(97, 15, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(98, 15, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(99, 15, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(100, 15, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(101, 15, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:44', '2026-04-21 10:10:44'),
(102, 16, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(103, 16, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(104, 16, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(105, 16, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(106, 16, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(107, 17, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(108, 17, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(109, 17, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(110, 17, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(111, 17, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(112, 18, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(113, 18, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(114, 18, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(115, 18, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(116, 18, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(117, 19, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(118, 19, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(119, 19, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(120, 19, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(121, 19, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(122, 20, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(123, 20, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(124, 20, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(125, 20, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(126, 20, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(127, 21, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(128, 21, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(129, 21, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(130, 21, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(131, 21, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(132, 22, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(133, 22, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(134, 22, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(135, 22, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(136, 22, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(137, 23, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(138, 23, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(139, 23, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(140, 23, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(141, 23, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(142, 24, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(143, 24, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(144, 24, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(145, 24, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(146, 24, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(147, 25, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(148, 25, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(149, 25, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(150, 25, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(151, 25, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(152, 26, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(153, 26, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(154, 26, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(155, 26, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(156, 26, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(157, 27, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(158, 27, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(159, 27, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(160, 27, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(161, 27, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(162, 28, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(163, 28, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(164, 28, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(165, 28, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(166, 28, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(167, 29, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(168, 29, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(169, 29, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(170, 29, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(171, 29, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(172, 30, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(173, 30, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(174, 30, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(175, 30, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(176, 30, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(177, 31, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(178, 31, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(179, 31, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(180, 31, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(181, 31, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(182, 32, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(183, 32, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(184, 32, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(185, 32, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(186, 32, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(187, 33, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(188, 33, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(189, 33, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(190, 33, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(191, 33, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(192, 34, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(193, 34, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(194, 34, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(195, 34, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(196, 34, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(197, 35, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(198, 35, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(199, 35, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(200, 35, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(201, 35, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(202, 36, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(203, 36, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(204, 36, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(205, 36, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(206, 36, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(207, 37, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(208, 37, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(209, 37, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(210, 37, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(211, 37, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(212, 38, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(213, 38, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(214, 38, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(215, 38, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(216, 38, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(217, 39, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(218, 39, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(219, 39, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(220, 39, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(221, 39, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(222, 40, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(223, 40, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(224, 40, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(225, 40, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(226, 40, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(227, 41, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(228, 41, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(229, 41, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(230, 41, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(231, 41, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(232, 42, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(233, 42, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(234, 42, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(235, 42, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(236, 42, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(237, 43, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(238, 43, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(239, 43, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(240, 43, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(241, 43, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(242, 44, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(243, 44, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(244, 44, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(245, 44, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(246, 44, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(247, 45, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(248, 45, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(249, 45, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(250, 45, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(251, 45, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(252, 46, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(253, 46, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(254, 46, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(255, 46, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(256, 46, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(257, 47, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(258, 47, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(259, 47, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(260, 47, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(261, 47, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(262, 48, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(263, 48, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(264, 48, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(265, 48, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(266, 48, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(267, 49, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(268, 49, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(269, 49, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(270, 49, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(271, 49, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(272, 50, NULL, 'ShadowGamer', 'shadowgamer@hub.com', 'Absolute masterpiece! The graphics are next level.', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(273, 50, NULL, 'ProPlayer99', 'proplayer99@hub.com', 'Is it just me or is the final boss too easy?', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(274, 50, NULL, 'NeonDrifter', 'neondrifter@hub.com', 'Best game of 2026 hands down. 10/10', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(275, 50, NULL, 'GhostProtocol', 'ghostprotocol@hub.com', 'Loving the core servers, zero lag!', 5, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(276, 50, NULL, 'PixelKnight', 'pixelknight@hub.com', 'Can\'t wait for the DLC!', 4, '2026-04-21 10:10:45', '2026-04-21 10:10:45'),
(277, 13, NULL, 'eran', 'titan10@gmail.com', 'nice graphics of this game', 5, '2026-05-01 21:45:57', '2026-05-01 21:45:57'),
(278, 37, 29, 'gojo', 'gojo@gmail.com', 'best friends groups games in the the world', 5, '2026-05-01 22:25:31', '2026-05-01 22:25:31'),
(279, 49, 19, 'kurama', 'kurama@gmail.com', 'best battle and mind game defined for king', 5, '2026-05-01 22:34:11', '2026-05-01 22:34:11');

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

INSERT INTO `purchases` (`id`, `game_title`, `customer_name`, `email`, `contact`, `price`, `official_link`, `redirect_choice`, `created_at`, `updated_at`) VALUES
(13, 'Red Dead Redemption 2', 'goku365', 'goku365@gmail.com', 'N/A', 24.99, 'https://www.rockstargames.com/reddeadredemption2/', 'Core Direct Server', '2026-04-15 08:44:36', '2026-04-15 08:44:36'),
(14, 'Red Dead Redemption 2', 'goku365', 'goku365@gmail.com', 'N/A', 24.99, 'https://www.rockstargames.com/reddeadredemption2/', 'Core Direct Server', '2026-04-15 08:44:45', '2026-04-15 08:44:45'),
(15, 'Red Dead Redemption 2', 'gtirth21', 'gtirth21@gmail.com', 'N/A', 24.99, 'https://www.rockstargames.com/reddeadredemption2/', 'Core Direct Server', '2026-04-15 09:00:13', '2026-04-15 09:00:13'),
(16, 'Assassin\'s Creed Valhalla', 'sukuna26', 'sukuna26@gmail.com', 'N/A', 35.99, 'https://www.ubisoft.com/en-us/game/assassins-creed/valhalla', 'Core Direct Server', '2026-04-15 09:04:27', '2026-04-15 09:04:27'),
(17, 'Assassin\'s Creed Valhalla', 'sukuna26', 'sukuna26@gmail.com', 'N/A', 35.99, 'https://www.ubisoft.com/en-us/game/assassins-creed/valhalla', 'Official Vendor', '2026-04-15 09:04:34', '2026-04-15 09:04:34'),
(18, 'Call of Duty: Warzone', 'sukuna26', 'sukuna26@gmail.com', 'N/A', 0.00, 'https://www.callofduty.com/warzone', 'Core Direct Server', '2026-04-15 10:00:08', '2026-04-15 10:00:08'),
(19, 'Red Dead Redemption 2', 'gojo', 'gojo@gmail.com', 'N/A', 24.99, 'https://www.rockstargames.com/reddeadredemption2/', 'Core Direct Server', '2026-04-15 10:23:59', '2026-04-15 10:23:59'),
(20, 'Forza Horizon 5', 'kurama', 'kurama@gmail.com', '7134971382', 28.99, 'https://forza.net/horizon/', 'Core Direct Server', '2026-04-15 10:29:58', '2026-04-15 10:29:58'),
(21, 'Diablo IV', 'zaid shaikh', 'zaid420@gmail.com', '1234567089', 61.99, 'https://diablo4.blizzard.com/', 'Core Direct Server', '2026-04-15 11:29:20', '2026-04-15 11:29:20'),
(22, 'Final Fantasy XIV', 'black goku', 'goku25@gmail.com', '1532046197', 31.99, 'https://www.finalfantasyxiv.com/', 'Core Direct Server', '2026-04-16 00:01:26', '2026-04-16 00:01:26'),
(23, 'Red Dead Redemption 2', 'chirag12', 'chirag12@gmail.com', 'N/A', 24.99, 'https://www.rockstargames.com/reddeadredemption2/', 'Core Direct Server', '2026-04-16 00:17:36', '2026-04-16 00:17:36'),
(24, 'Persona 5 Royal', 'eran', 'titan10@gmail.com', '4532512553', 52.99, 'https://atlus.com/p5r/', 'Core Direct Server', '2026-05-01 21:46:21', '2026-05-01 21:46:21'),
(25, 'Assassin\'s Creed Valhalla', 'eran', 'titan10@gmail.com', '4532512553', 35.99, 'https://www.ubisoft.com/en-us/game/assassins-creed/valhalla', 'Core Direct Server', '2026-05-01 21:47:26', '2026-05-01 21:47:26'),
(26, 'Grand Theft Auto V', 'gojo', 'gojo@gmail.com', '7089440579', 0.00, 'https://www.rockstargames.com/gta-v', 'Core Direct Server', '2026-05-02 02:22:49', '2026-05-02 02:22:49'),
(27, 'Grand Theft Auto V', 'gojo', 'gojo@gmail.com', '7089440579', 0.00, 'https://www.rockstargames.com/gta-v', 'Official Vendor', '2026-05-02 02:22:58', '2026-05-02 02:22:58');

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

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `contact`, `role`) VALUES
(2, 'Rahul V', 'rahul.v@example.com', NULL, '$2y$12$ODYQfQE5axrxaETKr9TUXesDf6kJNXbX/n3x2Upz1StakeJB.xefa', NULL, '2026-04-06 08:47:32', '2026-04-07 08:47:32', '+91 9876589947', 'user'),
(3, 'Priya Sharma', 'priya.sharma@gaming.in', NULL, '$2y$12$9gHEZoBQAX1LI47tbPRK.ef0EGrEjAQM.JoVGyS85Ujq0qv8qLTbK', NULL, '2026-04-04 08:47:33', '2026-04-07 08:47:33', '+91 9876540659', 'user'),
(4, 'Amit Kumar', 'amit.kumar@core.com', NULL, '$2y$12$twZYu5GXFKeQI6lzaQwU7.eveLt6xfxnWW9a51DrKZ49Ni0NO5K5y', NULL, '2026-04-04 08:47:33', '2026-04-07 08:47:33', '+91 9876578493', 'user'),
(5, 'Sneha Patel', 'sneha.patel@web.com', NULL, '$2y$12$E3AFUPzThApCLIExk4qnEue0h5QkVqAx/WnYHdiFo6Un6jf.N0AwG', NULL, '2026-04-04 08:47:33', '2026-04-07 08:47:33', '+91 9876533784', 'user'),
(6, 'Vikram Rathore', 'vikram.rathore@hub.in', NULL, '$2y$12$CYvFMxdOp2vA5combv8tI./IVapOvpCI5Pju3nvZlYuIBp5lc.JFe', NULL, '2026-04-03 08:47:34', '2026-04-07 08:47:34', '+91 9876522632', 'user'),
(7, 'Ananya Iyer', 'ananya.iyer@play.com', NULL, '$2y$12$pPsF3EG.1tgsFYR0DIKbTuD1Q0lhBiwFKgzPWJuzX8THoWFyU9Vp6', NULL, '2026-04-04 08:47:34', '2026-04-07 08:47:34', '+91 9876597699', 'user'),
(8, 'Rohit Mehta', 'rohit.mehta@example.com', NULL, '$2y$12$Wl151GnAmqDTvLIPNtjk5.DRpii38lq9AMfI1NZuSztG8jgpMrVGa', NULL, '2026-04-02 08:47:35', '2026-04-07 08:47:35', '+91 9876521854', 'user'),
(9, 'Divya Nair', 'divya.nair@gaming.in', NULL, '$2y$12$Kcfo66YO5FxDgz6mHOBOHeH32STcv8o4uy1oAmlp3TA4W2qCRFpGW', NULL, '2026-04-04 08:47:35', '2026-04-07 08:47:35', '+91 9876561538', 'user'),
(10, 'Karan Jain', 'karan.jain@core.com', NULL, '$2y$12$BdBsigiUoxonY3BhatiqvupglQib2gKRYUZ5HrrQkpfjjoxhdVnPu', NULL, '2026-04-02 08:47:35', '2026-04-07 08:47:35', '+91 9876528900', 'user'),
(11, 'Tanvi Gill', 'tanvi.gill@web.com', NULL, '$2y$12$kUsTMPd26DY1eAxkVlih2e7rYB68nF13STDytd9pKUbda9ZOmIKqC', NULL, '2026-04-02 08:47:36', '2026-04-07 08:47:36', '+91 9876537376', 'user'),
(19, 'kurama', 'kurama@gmail.com', NULL, '$2y$12$pqig6ipRj2LqOt0reM47AO3aFSbh2m5LwVvz6H8CLm0dox48P24g.', NULL, '2026-04-15 10:27:33', '2026-05-01 22:33:34', '7134971382', 'user'),
(20, 'tirth gandhi', 'gtirth21@gmail.com', NULL, '$2y$12$NknrS.qYHLvy.xRcacA/UOtmo6aYt/8QV/C6dibJ57//fhrMyAFF2', NULL, '2026-04-15 10:54:05', '2026-05-02 01:27:05', '5252552552', 'admin'),
(21, 'black goku', 'goku25@gmail.com', NULL, '$2y$12$vKpw9GwOVoSR5TCNsIdNMeGKl3Vq4KXatUgnTPLCON4cF87e4xzeu', NULL, '2026-04-15 10:54:45', '2026-04-15 23:59:31', '1532046197', 'user'),
(22, 'Seyeman Sukuna', 'King25@gmail.com', NULL, '$2y$12$noUJyECwkb21Ib1/T/qSVOKQF1wn4dDOnkt3swhJ624dG31fQM/b6', NULL, '2026-04-15 11:12:46', '2026-04-15 11:35:24', '4545454546', 'user'),
(23, 'zaid shaikh', 'zaid420@gmail.com', NULL, '$2y$12$smIlPE98TgKF/g5CH9QCAuFU.m9ul8U7qdiXH2.djIY93zvwCFmMu', NULL, '2026-04-15 11:23:56', '2026-04-15 11:24:55', '1234567089', 'user'),
(24, 'System Admin', 'devil@gmail.com', NULL, '$2y$12$ZYbckc9ZgU9TuYr5XTG/1egSTxvEnuT4UzQNDuueHkYno2P7DKdka', NULL, '2026-04-16 00:08:54', '2026-04-16 00:08:54', 'Internal', 'admin'),
(25, 'chirag', 'chirag@gmail.com', NULL, '$2y$12$yx.vHzpkd/49Tb629LArLeMbwlkm./tZs4TJLPHYtVLGQ21Bf.aP6', NULL, '2026-04-16 00:09:53', '2026-04-16 00:11:53', '4469765346', 'user'),
(26, 'chirag12', 'chirag12@gmail.com', NULL, '$2y$12$Z5F4BknDnr7QBciIy3gjT.gpgzwsDTGtjORBNJ08oKKWvZ3lqWFW2', NULL, '2026-04-16 00:13:31', '2026-04-16 00:13:31', 'N/A', 'user'),
(27, 'acer122', 'acer122@gmail.com', NULL, '$2y$12$KrzH/hDf7m5DkFjcLz9DHO4gVhceHDhnpql8LrKg29uVJTDFyzg6u', NULL, '2026-04-16 00:18:20', '2026-04-16 00:18:20', 'N/A', 'user'),
(28, 'naruto7', 'naruto7@gmail.com', NULL, '$2y$12$yN9RnQbDPo7oDRP2nLKUc.pDCrB.xmkUa99IF0DSCD5DnBv.XatSW', NULL, '2026-04-16 00:19:43', '2026-04-16 00:19:43', 'N/A', 'user'),
(29, 'gojo', 'gojo@gmail.com', NULL, '$2y$12$1OrnROrq5ILFdmzsyv2RieF1Ad.QJjWT7LLlA.np8VWYDHNtEUgVG', NULL, '2026-04-21 09:54:09', '2026-05-02 02:18:58', '7089440579', 'user'),
(30, 'yuji', 'yuji420@gmail.com', NULL, '$2y$12$0QgX91sD5a1hDLPKW.Do6uGeUk9mumrZR0P0cotM3Is9b6YzLJkvy', NULL, '2026-04-21 09:55:27', '2026-04-21 09:55:27', '1154561654', 'user'),
(32, 'System Admin', 'titan10@gmail.com', NULL, '$2y$12$6tJrldW47KOjGjCudJVCwOxMhvIrK.el6Avb9YTRSmlUHe3WwQ2Tq', NULL, '2026-05-01 21:54:35', '2026-05-01 21:54:35', 'Internal', 'admin'),
(33, 'gtirth21', 'gtirth21@gamil.com', NULL, '$2y$12$XuVgS4REq1Mr.shO0mXO8esFRPVj3So5loQDFnp4ITKwp9rG5ktKy', NULL, '2026-05-01 22:16:06', '2026-05-01 22:16:06', 'N/A', 'admin');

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
