-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 05, 2025 at 11:28 AM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `vip_mlm`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `username` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `name`, `email`, `username`, `email_verified_at`, `image`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'ramlalsaranofficial@gmail.com', 'Admin', NULL, '651bdced394fb1696324845.jpg', '$2y$10$au2PNp7njSuplhPJy1adz.nXGYO2RgXUY9Ua0RVXykAecMQPKdr52', '', NULL, '2025-10-27 07:09:21');

-- --------------------------------------------------------

--
-- Table structure for table `admin_notifications`
--

CREATE TABLE `admin_notifications` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL DEFAULT '0',
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `read_status` tinyint(1) NOT NULL DEFAULT '0',
  `click_url` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_notifications`
--

INSERT INTO `admin_notifications` (`id`, `user_id`, `title`, `read_status`, `click_url`, `created_at`, `updated_at`) VALUES
(1, 1, 'New member registered', 0, '/admin/users/detail/1', '2022-07-02 06:58:41', '2022-07-02 06:58:41'),
(2, 2, 'New member registered', 0, '/admin/users/detail/2', '2022-07-02 08:06:37', '2022-07-02 08:06:37'),
(3, 3, 'New member registered', 0, '/admin/users/detail/3', '2022-07-02 09:24:21', '2022-07-02 09:24:21'),
(4, 4, 'New member registered', 0, '/admin/users/detail/4', '2022-07-03 10:01:08', '2022-07-03 10:01:08'),
(5, 5, 'New member registered', 0, '/admin/users/detail/5', '2022-07-04 05:46:12', '2022-07-04 05:46:12'),
(6, 5, 'Deposit request from agent11', 0, '/admin/deposit/details/1', '2022-07-04 05:53:55', '2022-07-04 05:53:55'),
(7, 6, 'New member registered', 0, '/admin/users/detail/6', '2022-07-04 18:12:43', '2022-07-04 18:12:43'),
(8, 7, 'New member registered', 0, '/admin/users/detail/7', '2022-07-04 19:00:07', '2022-07-04 19:00:07'),
(9, 8, 'New member registered', 0, '/admin/users/detail/8', '2022-07-05 13:34:54', '2022-07-05 13:34:54'),
(10, 9, 'New member registered', 0, '/admin/users/detail/9', '2022-07-05 13:37:10', '2022-07-05 13:37:10'),
(11, 10, 'New member registered', 0, '/admin/users/detail/10', '2022-07-05 13:44:51', '2022-07-05 13:44:51'),
(12, 7, 'Deposit request from othobamarket', 1, '/admin/deposit/details/4', '2022-07-05 17:00:11', '2022-07-05 17:00:53'),
(13, 11, 'New member registered', 0, '/admin/users/detail/11', '2022-07-06 07:52:23', '2022-07-06 07:52:23'),
(14, 11, 'Deposit request from Othoba', 0, '/admin/deposit/details/2', '2022-07-06 11:54:25', '2022-07-06 11:54:25'),
(15, 11, 'Deposit request from Othoba', 0, '/admin/deposit/details/3', '2022-07-06 12:13:34', '2022-07-06 12:13:34'),
(16, 12, 'New member registered', 0, '/admin/users/detail/12', '2022-07-06 23:55:59', '2022-07-06 23:55:59'),
(17, 12, 'New withdraw request from user123', 0, '/admin/withdraw/details/6', '2022-07-07 10:01:13', '2022-07-07 10:01:13'),
(18, 7, 'New withdraw request from othobamarket', 0, '/admin/withdraw/details/7', '2022-07-07 10:05:16', '2022-07-07 10:05:16'),
(19, 13, 'New member registered', 0, '/admin/users/detail/13', '2022-07-07 20:43:56', '2022-07-07 20:43:56'),
(20, 14, 'New member registered', 0, '/admin/users/detail/14', '2022-07-08 17:36:36', '2022-07-08 17:36:36'),
(21, 15, 'New member registered', 0, '/admin/users/detail/15', '2022-07-08 17:55:39', '2022-07-08 17:55:39'),
(22, 16, 'New member registered', 0, '/admin/users/detail/16', '2022-07-21 16:41:10', '2022-07-21 16:41:10'),
(23, 17, 'New member registered', 0, '/admin/users/detail/17', '2022-07-21 21:08:37', '2022-07-21 21:08:37'),
(24, 16, 'New support ticket has opened', 0, '/admin/tickets/view/1', '2022-07-21 21:30:17', '2022-07-21 21:30:17'),
(25, 18, 'New member registered', 0, '/admin/users/detail/18', '2022-07-23 13:15:03', '2022-07-23 13:15:03'),
(26, 1, 'New member registered', 0, '/admin/users/detail/1', '2022-08-30 01:53:59', '2022-08-30 01:53:59'),
(27, 2, 'New member registered', 0, '/admin/users/detail/2', '2022-08-30 01:59:04', '2022-08-30 01:59:04'),
(28, 3, 'New member registered', 0, '/admin/users/detail/3', '2022-08-31 03:04:26', '2022-08-31 03:04:26'),
(29, 4, 'New member registered', 0, '/admin/users/detail/4', '2022-09-01 02:56:37', '2022-09-01 02:56:37'),
(30, 5, 'New member registered', 0, '/admin/users/detail/5', '2022-09-02 06:14:09', '2022-09-02 06:14:09'),
(31, 1, 'Deposit request from user123', 0, '/admin/deposit/details/1', '2022-09-03 20:54:27', '2022-09-03 20:54:27'),
(32, 6, 'New member registered', 0, '/admin/users/detail/6', '2022-09-04 01:16:54', '2022-09-04 01:16:54'),
(33, 7, 'New member registered', 0, '/admin/users/detail/7', '2022-09-04 01:19:37', '2022-09-04 01:19:37'),
(34, 8, 'New member registered', 0, '/admin/users/detail/8', '2022-09-04 01:21:33', '2022-09-04 01:21:33'),
(35, 1, 'New withdraw request from user123', 0, '/admin/withdraw/details/1', '2022-09-04 01:28:53', '2022-09-04 01:28:53'),
(36, 9, 'New member registered', 0, '/admin/users/detail/9', '2022-09-04 09:36:15', '2022-09-04 09:36:15'),
(37, 9, 'Deposit request from user1122', 0, '/admin/deposit/details/6', '2022-09-04 09:49:50', '2022-09-04 09:49:50'),
(38, 10, 'New member registered', 0, '/admin/users/detail/10', '2022-09-04 09:52:39', '2022-09-04 09:52:39'),
(39, 10, 'Deposit request from user112233', 0, '/admin/deposit/details/7', '2022-09-04 09:53:13', '2022-09-04 09:53:13'),
(40, 10, 'Deposit request from user112233', 0, '/admin/deposit/details/8', '2022-09-04 09:57:29', '2022-09-04 09:57:29'),
(41, 11, 'New member registered', 0, '/admin/users/detail/11', '2022-09-04 10:02:00', '2022-09-04 10:02:00'),
(42, 11, 'Deposit request from user11223344', 0, '/admin/deposit/details/9', '2022-09-04 10:02:56', '2022-09-04 10:02:56'),
(43, 12, 'New member registered', 0, '/admin/users/detail/12', '2022-09-03 22:08:59', '2022-09-03 22:08:59'),
(44, 13, 'New member registered', 0, '/admin/users/detail/13', '2022-09-03 22:10:09', '2022-09-03 22:10:09'),
(45, 13, 'Deposit request from user556677', 0, '/admin/deposit/details/11', '2022-09-03 22:10:33', '2022-09-03 22:10:33'),
(46, 1, 'New member registered', 0, '/admin/users/detail/1', '2022-09-03 23:11:23', '2022-09-03 23:11:23'),
(47, 2, 'New member registered', 0, '/admin/users/detail/2', '2022-09-03 23:12:06', '2022-09-03 23:12:06'),
(48, 1, 'Deposit request from user123', 0, '/admin/deposit/details/1', '2022-09-03 23:19:19', '2022-09-03 23:19:19'),
(49, 2, 'Deposit request from admin123', 0, '/admin/deposit/details/2', '2022-09-03 23:20:14', '2022-09-03 23:20:14'),
(50, 2, 'Deposit request from admin123', 0, '/admin/deposit/details/3', '2022-09-03 23:21:53', '2022-09-03 23:21:53'),
(51, 2, 'Deposit request from admin123', 0, '/admin/deposit/details/4', '2022-09-03 23:23:38', '2022-09-03 23:23:38'),
(52, 3, 'New member registered', 0, '/admin/users/detail/3', '2022-09-03 23:23:41', '2022-09-03 23:23:41'),
(53, 4, 'New member registered', 0, '/admin/users/detail/4', '2022-09-03 23:24:49', '2022-09-03 23:24:49'),
(54, 4, 'Deposit request from user112233', 0, '/admin/deposit/details/5', '2022-09-03 23:25:05', '2022-09-03 23:25:05'),
(55, 5, 'New member registered', 0, '/admin/users/detail/5', '2022-09-03 23:52:00', '2022-09-03 23:52:00'),
(56, 5, 'Deposit request from user11223344', 0, '/admin/deposit/details/6', '2022-09-03 23:52:21', '2022-09-03 23:52:21'),
(57, 5, 'Deposit request from user11223344', 0, '/admin/deposit/details/8', '2022-09-03 23:53:48', '2022-09-03 23:53:48'),
(58, 6, 'New member registered', 0, '/admin/users/detail/6', '2022-09-04 00:10:46', '2022-09-04 00:10:46'),
(59, 7, 'New member registered', 0, '/admin/users/detail/7', '2022-09-04 00:11:44', '2022-09-04 00:11:44'),
(60, 7, 'Deposit request from raihan12', 0, '/admin/deposit/details/9', '2022-09-04 00:11:59', '2022-09-04 00:11:59'),
(61, 8, 'New member registered', 0, '/admin/users/detail/8', '2022-09-04 00:28:10', '2022-09-04 00:28:10'),
(62, 9, 'New member registered', 0, '/admin/users/detail/9', '2022-09-04 01:00:37', '2022-09-04 01:00:37'),
(63, 10, 'New member registered', 0, '/admin/users/detail/10', '2022-09-04 03:00:49', '2022-09-04 03:00:49'),
(64, 11, 'New member registered', 0, '/admin/users/detail/11', '2022-09-04 03:01:43', '2022-09-04 03:01:43'),
(65, 11, 'Deposit request from Abul123', 0, '/admin/deposit/details/10', '2022-09-04 03:02:02', '2022-09-04 03:02:02'),
(66, 12, 'New member registered', 0, '/admin/users/detail/12', '2022-09-04 03:06:01', '2022-09-04 03:06:01'),
(67, 12, 'Deposit request from Abulmia', 0, '/admin/deposit/details/11', '2022-09-04 03:06:16', '2022-09-04 03:06:16'),
(68, 8, 'Deposit request from islamyearul', 0, '/admin/deposit/details/12', '2022-09-04 03:31:53', '2022-09-04 03:31:53'),
(69, 13, 'New member registered', 0, '/admin/users/detail/13', '2022-09-04 04:04:44', '2022-09-04 04:04:44'),
(70, 14, 'New member registered', 0, '/admin/users/detail/14', '2022-09-04 04:15:19', '2022-09-04 04:15:19'),
(71, 15, 'New member registered', 0, '/admin/users/detail/15', '2022-09-04 04:18:02', '2022-09-04 04:18:02'),
(72, 16, 'New member registered', 0, '/admin/users/detail/16', '2022-09-04 04:26:39', '2022-09-04 04:26:39'),
(73, 17, 'New member registered', 0, '/admin/users/detail/17', '2022-09-04 04:28:10', '2022-09-04 04:28:10'),
(74, 18, 'New member registered', 0, '/admin/users/detail/18', '2022-09-04 04:30:21', '2022-09-04 04:30:21'),
(75, 19, 'New member registered', 0, '/admin/users/detail/19', '2022-09-04 04:49:14', '2022-09-04 04:49:14'),
(76, 19, 'Deposit request from qatitakedu', 0, '/admin/deposit/details/13', '2022-09-04 04:58:44', '2022-09-04 04:58:44'),
(77, 19, 'Deposit request from qatitakedu', 0, '/admin/deposit/details/14', '2022-09-04 05:02:49', '2022-09-04 05:02:49'),
(78, 19, 'Deposit request from qatitakedu', 0, '/admin/deposit/details/15', '2022-09-04 05:13:31', '2022-09-04 05:13:31'),
(79, 19, 'Deposit request from qatitakedu', 0, '/admin/deposit/details/16', '2022-09-04 05:16:20', '2022-09-04 05:16:20'),
(80, 19, 'Deposit request from qatitakedu', 0, '/admin/deposit/details/17', '2022-09-04 05:18:53', '2022-09-04 05:18:53'),
(81, 19, 'Deposit request from qatitakedu', 0, '/admin/deposit/details/18', '2022-09-04 05:22:18', '2022-09-04 05:22:18'),
(82, 19, 'Deposit request from qatitakedu', 0, '/admin/deposit/details/19', '2022-09-04 05:24:22', '2022-09-04 05:24:22'),
(83, 20, 'New member registered', 0, '/admin/users/detail/20', '2022-09-04 05:32:52', '2022-09-04 05:32:52'),
(84, 21, 'New member registered', 0, '/admin/users/detail/21', '2022-09-04 05:33:34', '2022-09-04 05:33:34'),
(85, 21, 'Deposit request from Abulcaci', 0, '/admin/deposit/details/20', '2022-09-04 05:33:50', '2022-09-04 05:33:50'),
(86, 22, 'New member registered', 0, '/admin/users/detail/22', '2022-09-04 05:49:46', '2022-09-04 05:49:46'),
(87, 23, 'New member registered', 0, '/admin/users/detail/23', '2022-09-04 05:51:15', '2022-09-04 05:51:15'),
(88, 23, 'Deposit request from licumefo', 0, '/admin/deposit/details/21', '2022-09-04 05:52:01', '2022-09-04 05:52:01'),
(89, 23, 'Deposit request from licumefo', 0, '/admin/deposit/details/22', '2022-09-04 05:55:13', '2022-09-04 05:55:13'),
(90, 16, 'Deposit request from hridiiiii', 0, '/admin/deposit/details/23', '2022-09-04 05:59:40', '2022-09-04 05:59:40'),
(91, 16, 'Deposit request from hridiiiii', 0, '/admin/deposit/details/24', '2022-09-04 06:05:22', '2022-09-04 06:05:22'),
(92, 24, 'New member registered', 0, '/admin/users/detail/24', '2022-09-04 06:09:13', '2022-09-04 06:09:13'),
(93, 25, 'New member registered', 0, '/admin/users/detail/25', '2022-09-04 06:09:37', '2022-09-04 06:09:37'),
(94, 25, 'Deposit request from qofobal', 0, '/admin/deposit/details/26', '2022-09-04 06:10:16', '2022-09-04 06:10:16'),
(95, 25, 'Deposit request from qofobal', 0, '/admin/deposit/details/27', '2022-09-04 06:17:19', '2022-09-04 06:17:19'),
(96, 26, 'New member registered', 0, '/admin/users/detail/26', '2022-09-04 06:22:25', '2022-09-04 06:22:25'),
(97, 26, 'Deposit request from giticyhaq', 0, '/admin/deposit/details/28', '2022-09-04 06:22:55', '2022-09-04 06:22:55'),
(98, 26, 'Deposit request from giticyhaq', 0, '/admin/deposit/details/29', '2022-09-04 06:27:28', '2022-09-04 06:27:28'),
(99, 25, 'Deposit request from qofobal', 0, '/admin/deposit/details/30', '2022-09-04 06:28:46', '2022-09-04 06:28:46'),
(100, 25, 'Deposit request from qofobal', 0, '/admin/deposit/details/31', '2022-09-04 06:28:58', '2022-09-04 06:28:58'),
(101, 25, 'Deposit request from qofobal', 0, '/admin/deposit/details/32', '2022-09-04 06:29:11', '2022-09-04 06:29:11'),
(102, 25, 'Deposit request from qofobal', 0, '/admin/deposit/details/33', '2022-09-04 06:38:53', '2022-09-04 06:38:53'),
(103, 25, 'Deposit request from qofobal', 0, '/admin/deposit/details/42', '2022-09-04 06:41:36', '2022-09-04 06:41:36'),
(104, 27, 'New member registered', 0, '/admin/users/detail/27', '2022-09-04 09:46:55', '2022-09-04 09:46:55'),
(105, 28, 'New member registered', 0, '/admin/users/detail/28', '2022-09-04 09:47:12', '2022-09-04 09:47:12'),
(106, 28, 'Deposit request from kuraga', 0, '/admin/deposit/details/133', '2022-09-04 09:47:38', '2022-09-04 09:47:38'),
(107, 28, 'Deposit request from kuraga', 0, '/admin/deposit/details/134', '2022-09-04 09:49:04', '2022-09-04 09:49:04'),
(108, 29, 'New member registered', 0, '/admin/users/detail/29', '2022-09-04 09:50:54', '2022-09-04 09:50:54'),
(109, 30, 'New member registered', 0, '/admin/users/detail/30', '2022-09-04 09:52:06', '2022-09-04 09:52:06'),
(110, 30, 'Deposit request from Mastan1', 0, '/admin/deposit/details/135', '2022-09-04 09:53:11', '2022-09-04 09:53:11'),
(111, 31, 'New member registered', 0, '/admin/users/detail/31', '2022-09-04 17:40:09', '2022-09-04 17:40:09'),
(112, 32, 'New member registered', 0, '/admin/users/detail/32', '2022-09-04 20:53:34', '2022-09-04 20:53:34'),
(113, 33, 'New member registered', 0, '/admin/users/detail/33', '2022-09-04 21:43:35', '2022-09-04 21:43:35'),
(114, 34, 'New member registered', 0, '/admin/users/detail/34', '2022-09-04 22:08:44', '2022-09-04 22:08:44'),
(115, 1, 'Deposit request from user123', 0, '/admin/deposit/details/136', '2022-09-05 05:07:08', '2022-09-05 05:07:08'),
(116, 1, 'New withdraw request from user123', 0, '/admin/withdraw/details/1', '2022-09-05 05:09:30', '2022-09-05 05:09:30'),
(117, 35, 'New member registered', 0, '/admin/users/detail/35', '2022-09-05 05:13:32', '2022-09-05 05:13:32'),
(118, 35, 'Deposit request from User123456', 0, '/admin/deposit/details/137', '2022-09-05 05:14:16', '2022-09-05 05:14:16'),
(119, 36, 'New member registered', 0, '/admin/users/detail/36', '2022-09-07 10:33:48', '2022-09-07 10:33:48'),
(120, 37, 'New member registered', 0, '/admin/users/detail/37', '2022-09-07 18:21:26', '2022-09-07 18:21:26'),
(121, 38, 'New member registered', 0, '/admin/users/detail/38', '2022-09-07 18:41:48', '2022-09-07 18:41:48'),
(122, 39, 'New member registered', 0, '/admin/users/detail/39', '2022-09-07 19:49:39', '2022-09-07 19:49:39'),
(123, 40, 'New member registered', 0, '/admin/users/detail/40', '2022-09-08 01:33:31', '2022-09-08 01:33:31'),
(124, 41, 'New member registered', 0, '/admin/users/detail/41', '2022-09-08 01:34:53', '2022-09-08 01:34:53'),
(125, 42, 'New member registered', 0, '/admin/users/detail/42', '2023-10-01 02:10:13', '2023-10-01 02:10:13'),
(126, 1, 'New member registered', 0, '/admin/users/detail/1', '2023-10-01 02:48:20', '2023-10-01 02:48:20'),
(127, 2, 'New member registered', 0, '/admin/users/detail/2', '2023-10-01 02:51:46', '2023-10-01 02:51:46'),
(128, 3, 'New member registered', 0, '/admin/users/detail/3', '2023-10-01 04:37:38', '2023-10-01 04:37:38'),
(129, 4, 'New member registered', 0, '/admin/users/detail/4', '2023-10-01 04:41:37', '2023-10-01 04:41:37'),
(130, 1, 'Deposit request from nizum007', 0, '/admin/deposit/details/2', '2023-10-01 04:47:41', '2023-10-01 04:47:41'),
(131, 5, 'New member registered', 0, '/admin/users/detail/5', '2023-10-01 04:49:37', '2023-10-01 04:49:37'),
(132, 6, 'New member registered', 0, '/admin/users/detail/6', '2023-10-02 08:06:51', '2023-10-02 08:06:51'),
(133, 7, 'New member registered', 0, '/admin/users/detail/7', '2023-10-02 08:13:28', '2023-10-02 08:13:28'),
(134, 8, 'New member registered', 0, '/admin/users/detail/8', '2023-10-02 08:16:41', '2023-10-02 08:16:41'),
(135, 9, 'New member registered', 0, '/admin/users/detail/9', '2023-10-02 21:49:31', '2023-10-02 21:49:31'),
(136, 9, 'Deposit request from Admin24', 0, '/admin/deposit/details/12', '2023-10-02 21:56:58', '2023-10-02 21:56:58'),
(137, 10, 'New member registered', 0, '/admin/users/detail/10', '2023-10-03 05:50:36', '2023-10-03 05:50:36'),
(138, 10, 'New withdraw request from demouser44', 0, '/admin/withdraw/details/2', '2023-10-03 05:56:11', '2023-10-03 05:56:11'),
(139, 11, 'New member registered', 0, '/admin/users/detail/11', '2023-10-03 08:45:21', '2023-10-03 08:45:21'),
(140, 12, 'New member registered', 0, '/admin/users/detail/12', '2023-10-03 10:20:52', '2023-10-03 10:20:52'),
(141, 13, 'New member registered', 0, '/admin/users/detail/13', '2023-10-03 10:22:25', '2023-10-03 10:22:25'),
(142, 1, 'Deposit request from nizum007', 0, '/admin/deposit/details/35', '2023-10-03 10:28:58', '2023-10-03 10:28:58'),
(143, 13, 'Deposit request from admin12580', 0, '/admin/deposit/details/36', '2023-10-03 10:30:14', '2023-10-03 10:30:14'),
(144, 14, 'New member registered', 0, '/admin/users/detail/14', '2023-10-03 12:31:32', '2023-10-03 12:31:32'),
(145, 15, 'New member registered', 0, '/admin/users/detail/15', '2023-10-03 12:32:09', '2023-10-03 12:32:09'),
(146, 9, 'Deposit request from Admin24', 0, '/admin/deposit/details/47', '2023-10-03 12:33:13', '2023-10-03 12:33:13'),
(147, 14, 'Deposit request from Dhanus234', 0, '/admin/deposit/details/48', '2023-10-03 12:34:21', '2023-10-03 12:34:21'),
(148, 16, 'New member registered', 0, '/admin/users/detail/16', '2023-10-03 12:37:07', '2023-10-03 12:37:07'),
(149, 9, 'Deposit request from Admin24', 0, '/admin/deposit/details/49', '2023-10-03 12:39:09', '2023-10-03 12:39:09'),
(150, 17, 'New member registered', 0, '/admin/users/detail/17', '2023-10-03 14:41:54', '2023-10-03 14:41:54'),
(151, 17, 'Deposit request from Done2345', 0, '/admin/deposit/details/55', '2023-10-03 14:43:34', '2023-10-03 14:43:34'),
(152, 18, 'New member registered', 0, '/admin/users/detail/18', '2023-10-03 17:28:39', '2023-10-03 17:28:39'),
(153, 19, 'New member registered', 0, '/admin/users/detail/19', '2025-10-27 05:33:45', '2025-10-27 05:33:45');

-- --------------------------------------------------------

--
-- Table structure for table `admin_password_resets`
--

CREATE TABLE `admin_password_resets` (
  `id` bigint UNSIGNED NOT NULL,
  `email` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `token` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_password_resets`
--

INSERT INTO `admin_password_resets` (`id`, `email`, `token`, `status`, `created_at`, `updated_at`) VALUES
(1, 'ramlalsaranofficial@gmail.com', '935746', 0, '2025-10-27 06:07:50', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `commission_logs`
--

CREATE TABLE `commission_logs` (
  `id` bigint UNSIGNED NOT NULL,
  `to_id` int NOT NULL DEFAULT '0',
  `from_id` int NOT NULL DEFAULT '0',
  `level` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(11,2) NOT NULL,
  `type` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `details` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `trx` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `commission_logs`
--

INSERT INTO `commission_logs` (`id`, `to_id`, `from_id`, `level`, `amount`, `type`, `details`, `trx`, `created_at`, `updated_at`) VALUES
(21, 24, 25, '1', '12.20', 'deposit_commission', '1st level referral commission from qofobal', '2GHERXE17H4J', '2022-09-04 09:44:12', NULL),
(22, 24, 25, '1', '12.20', 'deposit_commission', '1st level referral commission from qofobal', '2GHERXE17H4J', '2022-09-04 09:44:47', NULL),
(23, 27, 28, '1', '2.20', 'deposit_commission', '1st level referral commission from kuraga', 'XNWU1PMAUDDM', '2022-09-04 09:48:11', NULL),
(24, 27, 28, '1', '23.40', 'deposit_commission', '1st level referral commission from kuraga', 'T6PO9WC1BMNM', '2022-09-04 09:49:13', NULL),
(25, 29, 30, '1', '50.00', 'deposit_commission', '1st level referral commission from Mastan1', 'BRUUMJPXMQ6O', '2022-09-04 09:53:21', NULL),
(26, 29, 30, '1', '50.00', 'plan_subscribe_commission', '1st level referral commission from Mastan1', 'SEDUSX692V9U', '2022-09-04 09:54:10', NULL),
(27, 29, 30, '1', '1.00', 'ptc_view_commission', '1st level referral commission from Mastan1', 'H5MHZZPK2NUQ', '2022-09-04 09:55:09', NULL),
(28, 29, 30, '1', '1.00', 'ptc_view_commission', '1st level referral commission from Mastan1', 'XWE7X5EVCW47', '2022-09-04 09:55:36', NULL),
(29, 1, 13, '1', '30.00', 'deposit_commission', '1st level referral commission from admin12580', 'WEF8O7FD6U8O', '2023-10-03 10:31:04', NULL),
(30, 9, 17, '1', '20.00', 'deposit_commission', '1st level referral commission from Done2345', 'R25NHZQ62AYH', '2023-10-03 14:43:54', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `deposits`
--

CREATE TABLE `deposits` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL DEFAULT '0',
  `method_code` int UNSIGNED NOT NULL DEFAULT '0',
  `amount` decimal(28,8) NOT NULL DEFAULT '0.00000000',
  `method_currency` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `charge` decimal(28,8) NOT NULL DEFAULT '0.00000000',
  `rate` decimal(28,8) NOT NULL DEFAULT '0.00000000',
  `final_amo` decimal(28,8) NOT NULL DEFAULT '0.00000000',
  `detail` text COLLATE utf8mb4_unicode_ci,
  `btc_amo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `btc_wallet` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `trx` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `try` int NOT NULL DEFAULT '0',
  `status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '1=>success, 2=>pending, 3=>cancel',
  `from_api` tinyint(1) NOT NULL DEFAULT '0',
  `admin_feedback` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `extensions`
--

CREATE TABLE `extensions` (
  `id` bigint UNSIGNED NOT NULL,
  `act` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `script` text COLLATE utf8mb4_unicode_ci,
  `shortcode` text COLLATE utf8mb4_unicode_ci COMMENT 'object',
  `support` text COLLATE utf8mb4_unicode_ci COMMENT 'help section',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1=>enable, 2=>disable',
  `deleted_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `extensions`
--

INSERT INTO `extensions` (`id`, `act`, `name`, `description`, `image`, `script`, `shortcode`, `support`, `status`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'tawk-chat', 'Tawk.to', 'Key location is shown bellow', 'tawky_big.png', '<script>\r\n                        var Tawk_API=Tawk_API||{}, Tawk_LoadStart=new Date();\r\n                        (function(){\r\n                        var s1=document.createElement(\"script\"),s0=document.getElementsByTagName(\"script\")[0];\r\n                        s1.async=true;\r\n                        s1.src=\"https://embed.tawk.to/{{app_key}}\";\r\n                        s1.charset=\"UTF-8\";\r\n                        s1.setAttribute(\"crossorigin\",\"*\");\r\n                        s0.parentNode.insertBefore(s1,s0);\r\n                        })();\r\n                    </script>', '{\"app_key\":{\"title\":\"App Key\",\"value\":\"------\"}}', 'twak.png', 0, NULL, '2019-10-18 23:16:05', '2022-03-22 05:22:24'),
(2, 'google-recaptcha2', 'Google Recaptcha 2', 'Key location is shown bellow', 'recaptcha3.png', '\r\n<script src=\"https://www.google.com/recaptcha/api.js\"></script>\r\n<div class=\"g-recaptcha\" data-sitekey=\"{{site_key}}\" data-callback=\"verifyCaptcha\"></div>\r\n<div id=\"g-recaptcha-error\"></div>', '{\"site_key\":{\"title\":\"Site Key\",\"value\":\"-\"},\"secret_key\":{\"title\":\"Secret Key\",\"value\":\"-\"}}', 'recaptcha.png', 0, NULL, '2019-10-18 23:16:05', '2022-05-07 23:33:26'),
(3, 'custom-captcha', 'Custom Captcha', 'Just put any random string', 'customcaptcha.png', NULL, '{\"random_key\":{\"title\":\"Random String\",\"value\":\"-----\"}}', 'na', 0, NULL, '2019-10-18 23:16:05', '2022-05-08 00:25:27'),
(4, 'google-analytics', 'Google Analytics', 'Key location is shown bellow', 'google_analytics.png', '<script async src=\"https://www.googletagmanager.com/gtag/js?id={{app_key}}\"></script>\r\n                <script>\r\n                  window.dataLayer = window.dataLayer || [];\r\n                  function gtag(){dataLayer.push(arguments);}\r\n                  gtag(\"js\", new Date());\r\n                \r\n                  gtag(\"config\", \"{{app_key}}\");\r\n                </script>', '{\"app_key\":{\"title\":\"App Key\",\"value\":\"------\"}}', 'ganalytics.png', 0, NULL, NULL, '2021-05-04 10:19:12'),
(5, 'fb-comment', 'Facebook Comment ', 'Key location is shown bellow', 'Facebook.png', '<div id=\"fb-root\"></div><script async defer crossorigin=\"anonymous\" src=\"https://connect.facebook.net/en_GB/sdk.js#xfbml=1&version=v4.0&appId={{app_key}}&autoLogAppEvents=1\"></script>', '{\"app_key\":{\"title\":\"App Key\",\"value\":\"----\"}}', 'fb_com.PNG', 0, NULL, NULL, '2022-04-28 04:38:36');

-- --------------------------------------------------------

--
-- Table structure for table `forms`
--

CREATE TABLE `forms` (
  `id` bigint UNSIGNED NOT NULL,
  `act` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `form_data` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `forms`
--

INSERT INTO `forms` (`id`, `act`, `form_data`, `created_at`, `updated_at`) VALUES
(1, 'manual_deposit', '{\"trx\":{\"name\":\"trx\",\"label\":\"trx\",\"is_required\":\"required\",\"extensions\":\"\",\"options\":[],\"type\":\"text\"}}', '2022-09-03 23:18:31', '2022-09-03 23:18:31'),
(2, 'withdraw_method', '{\"inter_your_bkash_number\":{\"name\":\"Inter your Bkash Number\",\"label\":\"inter_your_bkash_number\",\"is_required\":\"required\",\"extensions\":\"\",\"options\":[],\"type\":\"text\"}}', '2022-09-05 05:09:01', '2022-09-05 05:09:01'),
(3, 'withdraw_method', '{\"inter_your_bkash_number\":{\"name\":\"Inter your Bkash Number\",\"label\":\"inter_your_bkash_number\",\"is_required\":\"required\",\"extensions\":\"\",\"options\":[],\"type\":\"text\"}}', '2022-09-08 02:22:27', '2022-09-08 02:22:27'),
(4, 'manual_deposit', '[]', '2023-10-01 02:35:48', '2023-10-01 02:35:48'),
(5, 'manual_deposit', '{\"withdrawal_number\":{\"name\":\"Withdrawal number\",\"label\":\"withdrawal_number\",\"is_required\":\"required\",\"extensions\":\"\",\"options\":[],\"type\":\"text\"}}', '2023-10-01 03:20:12', '2023-10-01 03:20:12'),
(6, 'withdraw_method', '{\"bkash_personal_number\":{\"name\":\"BKash personal number\",\"label\":\"bkash_personal_number\",\"is_required\":\"required\",\"extensions\":\"\",\"options\":[],\"type\":\"text\"}}', '2023-10-01 04:51:28', '2023-10-03 08:26:05'),
(7, 'manual_deposit', '{\"transaction_id\":{\"name\":\"Transaction Id\",\"label\":\"transaction_id\",\"is_required\":\"required\",\"extensions\":\"\",\"options\":[],\"type\":\"text\"},\"your_nagad_number\":{\"name\":\"Your nagad number\",\"label\":\"your_nagad_number\",\"is_required\":\"required\",\"extensions\":\"\",\"options\":[],\"type\":\"text\"},\"screenshots_proof\":{\"name\":\"Screenshots proof\",\"label\":\"screenshots_proof\",\"is_required\":\"required\",\"extensions\":null,\"options\":[],\"type\":\"file\"}}', '2023-10-03 06:26:56', '2023-10-03 06:26:56'),
(8, 'withdraw_method', '{\"nagad_personal_number\":{\"name\":\"Nagad Personal Number\",\"label\":\"nagad_personal_number\",\"is_required\":\"required\",\"extensions\":\"\",\"options\":[],\"type\":\"text\"}}', '2023-10-03 08:27:20', '2023-10-03 08:27:20'),
(9, 'withdraw_method', '{\"usdt_wallet_address\":{\"name\":\"Usdt Wallet Address\",\"label\":\"usdt_wallet_address\",\"is_required\":\"required\",\"extensions\":\"\",\"options\":[],\"type\":\"text\"}}', '2023-10-03 08:29:20', '2023-10-03 08:29:20'),
(10, 'manual_deposit', '{\"trnjxsion_id\":{\"name\":\"Trnjxsion id\",\"label\":\"trnjxsion_id\",\"is_required\":\"required\",\"extensions\":\"\",\"options\":[],\"type\":\"text\"}}', '2023-10-03 09:55:30', '2023-10-03 09:55:30'),
(11, 'manual_deposit', '{\"trnjxsion_id\":{\"name\":\"Trnjxsion id\",\"label\":\"trnjxsion_id\",\"is_required\":\"required\",\"extensions\":\"\",\"options\":[],\"type\":\"textarea\"},\"skin_short_uploed\":{\"name\":\"Skin short uploed\",\"label\":\"skin_short_uploed\",\"is_required\":\"required\",\"extensions\":\"jpg,jpeg,png\",\"options\":[],\"type\":\"file\"}}', '2023-10-03 09:57:24', '2023-10-03 09:57:24'),
(12, 'manual_deposit', '{\"trnjxsion_id\":{\"name\":\"Trnjxsion id\",\"label\":\"trnjxsion_id\",\"is_required\":\"required\",\"extensions\":\"\",\"options\":[],\"type\":\"textarea\"},\"skin_short_uploed\":{\"name\":\"Skin short uploed\",\"label\":\"skin_short_uploed\",\"is_required\":\"required\",\"extensions\":\"jpg,jpeg,pdf\",\"options\":[],\"type\":\"file\"}}', '2023-10-03 12:57:58', '2023-10-03 12:57:58'),
(13, 'manual_deposit', '{\"your_bkash_number\":{\"name\":\"Your Bkash Number\",\"label\":\"your_bkash_number\",\"is_required\":\"required\",\"extensions\":\"\",\"options\":[],\"type\":\"text\"},\"transaction_id\":{\"name\":\"Transaction Id\",\"label\":\"transaction_id\",\"is_required\":\"required\",\"extensions\":\"\",\"options\":[],\"type\":\"text\"},\"screenshots_proof\":{\"name\":\"Screenshots proof\",\"label\":\"screenshots_proof\",\"is_required\":\"required\",\"extensions\":null,\"options\":[],\"type\":\"file\"}}', '2023-10-03 14:55:35', '2023-10-03 17:25:40'),
(14, 'manual_deposit', '{\"your_nagad_number\":{\"name\":\"Your Nagad Number\",\"label\":\"your_nagad_number\",\"is_required\":\"required\",\"extensions\":\"\",\"options\":[],\"type\":\"text\"},\"transaction_id\":{\"name\":\"Transaction Id\",\"label\":\"transaction_id\",\"is_required\":\"required\",\"extensions\":\"\",\"options\":[],\"type\":\"text\"},\"screenshots_proof\":{\"name\":\"Screenshots proof\",\"label\":\"screenshots_proof\",\"is_required\":\"required\",\"extensions\":null,\"options\":[],\"type\":\"file\"}}', '2023-10-03 15:50:55', '2023-10-03 17:20:38'),
(15, 'manual_deposit', '{\"transaction_id\":{\"name\":\"Transaction Id\",\"label\":\"transaction_id\",\"is_required\":\"required\",\"extensions\":\"\",\"options\":[],\"type\":\"text\"},\"screenshots_proof\":{\"name\":\"Screenshots proof\",\"label\":\"screenshots_proof\",\"is_required\":\"required\",\"extensions\":null,\"options\":[],\"type\":\"file\"}}', '2023-10-03 15:51:58', '2023-10-03 17:10:55');

-- --------------------------------------------------------

--
-- Table structure for table `frontends`
--

CREATE TABLE `frontends` (
  `id` bigint UNSIGNED NOT NULL,
  `data_keys` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `data_values` longtext COLLATE utf8mb4_unicode_ci,
  `view` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `frontends`
--

INSERT INTO `frontends` (`id`, `data_keys`, `data_values`, `view`, `created_at`, `updated_at`) VALUES
(1, 'seo.data', '{\"seo_image\":\"1\",\"keywords\":[\"ppc\",\"ptc\",\"pay per click\",\"earn money\",\"ppv\",\"pey per view\",\"paid click\",\"earn per click\"],\"description\":\"Central Hoby\",\"social_title\":\"Central Hoby\",\"social_description\":\"Central Hoby\",\"image\":\"651b0e999c7ea1696272025.jpg\"}', 0, '2020-07-04 23:42:52', '2023-10-02 22:40:25'),
(41, 'cookie.data', '{\"short_desc\":\"We may use cookies or any other tracking technologies when you visit our website, including any other media form, mobile website, or mobile application related or connected to help customize the Site and improve your experience.\",\"description\":\"<div class=\\\"mb-5\\\" style=\\\"color: rgb(111, 111, 111); font-family: Nunito, sans-serif; margin-bottom: 3rem !important;\\\"><h3 class=\\\"mb-3\\\" style=\\\"font-weight: 600; line-height: 1.3; font-size: 24px; font-family: Exo, sans-serif; color: rgb(54, 54, 54);\\\">What information do we collect?<\\/h3><p class=\\\"font-18\\\" style=\\\"margin-right: 0px; margin-left: 0px; font-size: 18px !important;\\\">We gather data from you when you register on our site, submit a request, buy any services, react to an overview, or round out a structure. At the point when requesting any assistance or enrolling on our site, as suitable, you might be approached to enter your: name, email address, or telephone number. You may, nonetheless, visit our site anonymously.<\\/p><\\/div><div class=\\\"mb-5\\\" style=\\\"color: rgb(111, 111, 111); font-family: Nunito, sans-serif; margin-bottom: 3rem !important;\\\"><h3 class=\\\"mb-3\\\" style=\\\"font-weight: 600; line-height: 1.3; font-size: 24px; font-family: Exo, sans-serif; color: rgb(54, 54, 54);\\\">How do we protect your information?<\\/h3><p class=\\\"font-18\\\" style=\\\"margin-right: 0px; margin-left: 0px; font-size: 18px !important;\\\">All provided delicate\\/credit data is sent through Stripe.<br>After an exchange, your private data (credit cards, social security numbers, financials, and so on) won\'t be put away on our workers.<\\/p><\\/div><div class=\\\"mb-5\\\" style=\\\"color: rgb(111, 111, 111); font-family: Nunito, sans-serif; margin-bottom: 3rem !important;\\\"><h3 class=\\\"mb-3\\\" style=\\\"font-weight: 600; line-height: 1.3; font-size: 24px; font-family: Exo, sans-serif; color: rgb(54, 54, 54);\\\">Do we disclose any information to outside parties?<\\/h3><p class=\\\"font-18\\\" style=\\\"margin-right: 0px; margin-left: 0px; font-size: 18px !important;\\\">We don\'t sell, exchange, or in any case move to outside gatherings by and by recognizable data. This does exclude confided in outsiders who help us in working our site, leading our business, or adjusting you, since those gatherings consent to keep this data private. We may likewise deliver your data when we accept discharge is suitable to follow the law, implement our site strategies, or ensure our own or others\' rights, property, or wellbeing.<\\/p><\\/div><div class=\\\"mb-5\\\" style=\\\"color: rgb(111, 111, 111); font-family: Nunito, sans-serif; margin-bottom: 3rem !important;\\\"><h3 class=\\\"mb-3\\\" style=\\\"font-weight: 600; line-height: 1.3; font-size: 24px; font-family: Exo, sans-serif; color: rgb(54, 54, 54);\\\">Children\'s Online Privacy Protection Act Compliance<\\/h3><p class=\\\"font-18\\\" style=\\\"margin-right: 0px; margin-left: 0px; font-size: 18px !important;\\\">We are consistent with the prerequisites of COPPA (Children\'s Online Privacy Protection Act), we don\'t gather any data from anybody under 13 years old. Our site, items, and administrations are completely coordinated to individuals who are in any event 13 years of age or more established.<\\/p><\\/div><div class=\\\"mb-5\\\" style=\\\"color: rgb(111, 111, 111); font-family: Nunito, sans-serif; margin-bottom: 3rem !important;\\\"><h3 class=\\\"mb-3\\\" style=\\\"font-weight: 600; line-height: 1.3; font-size: 24px; font-family: Exo, sans-serif; color: rgb(54, 54, 54);\\\">Changes to our Privacy Policy<\\/h3><p class=\\\"font-18\\\" style=\\\"margin-right: 0px; margin-left: 0px; font-size: 18px !important;\\\">If we decide to change our privacy policy, we will post those changes on this page.<\\/p><\\/div><div class=\\\"mb-5\\\" style=\\\"color: rgb(111, 111, 111); font-family: Nunito, sans-serif; margin-bottom: 3rem !important;\\\"><h3 class=\\\"mb-3\\\" style=\\\"font-weight: 600; line-height: 1.3; font-size: 24px; font-family: Exo, sans-serif; color: rgb(54, 54, 54);\\\">How long we retain your information?<\\/h3><p class=\\\"font-18\\\" style=\\\"margin-right: 0px; margin-left: 0px; font-size: 18px !important;\\\">At the point when you register for our site, we cycle and keep your information we have about you however long you don\'t erase the record or withdraw yourself (subject to laws and guidelines).<\\/p><\\/div><div class=\\\"mb-5\\\" style=\\\"color: rgb(111, 111, 111); font-family: Nunito, sans-serif; margin-bottom: 3rem !important;\\\"><h3 class=\\\"mb-3\\\" style=\\\"font-weight: 600; line-height: 1.3; font-size: 24px; font-family: Exo, sans-serif; color: rgb(54, 54, 54);\\\">What we don\\u2019t do with your data<\\/h3><p class=\\\"font-18\\\" style=\\\"margin-right: 0px; margin-left: 0px; font-size: 18px !important;\\\">We don\'t and will never share, unveil, sell, or in any case give your information to different organizations for the promoting of their items or administrations.<\\/p><\\/div>\",\"status\":1}', 0, '2020-07-04 23:42:52', '2022-03-30 11:23:12'),
(44, 'maintenance.data', '{\"description\":\"<div class=\\\"mb-5\\\" style=\\\"color: rgb(111, 111, 111); font-family: Nunito, sans-serif; margin-bottom: 3rem !important;\\\"><h3 class=\\\"mb-3\\\" style=\\\"font-weight: 600; line-height: 1.3; font-size: 24px; font-family: Exo, sans-serif; color: rgb(54, 54, 54);\\\">What information do we collect?<\\/h3><p class=\\\"font-18\\\" style=\\\"margin-right: 0px; margin-left: 0px; font-size: 18px !important;\\\">We gather data from you when you register on our site, submit a request, buy any services, react to an overview, or round out a structure. At the point when requesting any assistance or enrolling on our site, as suitable, you might be approached to enter your: name, email address, or telephone number. You may, nonetheless, visit our site anonymously.<\\/p><\\/div><div class=\\\"mb-5\\\" style=\\\"color: rgb(111, 111, 111); font-family: Nunito, sans-serif; margin-bottom: 3rem !important;\\\"><h3 class=\\\"mb-3\\\" style=\\\"font-weight: 600; line-height: 1.3; font-size: 24px; font-family: Exo, sans-serif; color: rgb(54, 54, 54);\\\">How do we protect your information?<\\/h3><p class=\\\"font-18\\\" style=\\\"margin-right: 0px; margin-left: 0px; font-size: 18px !important;\\\">All provided delicate\\/credit data is sent through Stripe.<br>After an exchange, your private data (credit cards, social security numbers, financials, and so on) won\'t be put away on our workers.<\\/p><\\/div><div class=\\\"mb-5\\\" style=\\\"color: rgb(111, 111, 111); font-family: Nunito, sans-serif; margin-bottom: 3rem !important;\\\"><h3 class=\\\"mb-3\\\" style=\\\"font-weight: 600; line-height: 1.3; font-size: 24px; font-family: Exo, sans-serif; color: rgb(54, 54, 54);\\\">Do we disclose any information to outside parties?<\\/h3><p class=\\\"font-18\\\" style=\\\"margin-right: 0px; margin-left: 0px; font-size: 18px !important;\\\">We don\'t sell, exchange, or in any case move to outside gatherings by and by recognizable data. This does exclude confided in outsiders who help us in working our site, leading our business, or adjusting you, since those gatherings consent to keep this data private. We may likewise deliver your data when we accept discharge is suitable to follow the law, implement our site strategies, or ensure our own or others\' rights, property, or wellbeing.<\\/p><\\/div><div class=\\\"mb-5\\\" style=\\\"color: rgb(111, 111, 111); font-family: Nunito, sans-serif; margin-bottom: 3rem !important;\\\"><h3 class=\\\"mb-3\\\" style=\\\"font-weight: 600; line-height: 1.3; font-size: 24px; font-family: Exo, sans-serif; color: rgb(54, 54, 54);\\\">Children\'s Online Privacy Protection Act Compliance<\\/h3><p class=\\\"font-18\\\" style=\\\"margin-right: 0px; margin-left: 0px; font-size: 18px !important;\\\">We are consistent with the prerequisites of COPPA (Children\'s Online Privacy Protection Act), we don\'t gather any data from anybody under 13 years old. Our site, items, and administrations are completely coordinated to individuals who are in any event 13 years of age or more established.<\\/p><\\/div><div class=\\\"mb-5\\\" style=\\\"color: rgb(111, 111, 111); font-family: Nunito, sans-serif; margin-bottom: 3rem !important;\\\"><h3 class=\\\"mb-3\\\" style=\\\"font-weight: 600; line-height: 1.3; font-size: 24px; font-family: Exo, sans-serif; color: rgb(54, 54, 54);\\\">Changes to our Privacy Policy<\\/h3><p class=\\\"font-18\\\" style=\\\"margin-right: 0px; margin-left: 0px; font-size: 18px !important;\\\">If we decide to change our privacy policy, we will post those changes on this page.<\\/p><\\/div><div class=\\\"mb-5\\\" style=\\\"color: rgb(111, 111, 111); font-family: Nunito, sans-serif; margin-bottom: 3rem !important;\\\"><h3 class=\\\"mb-3\\\" style=\\\"font-weight: 600; line-height: 1.3; font-size: 24px; font-family: Exo, sans-serif; color: rgb(54, 54, 54);\\\">How long we retain your information?<\\/h3><p class=\\\"font-18\\\" style=\\\"margin-right: 0px; margin-left: 0px; font-size: 18px !important;\\\">At the point when you register for our site, we cycle and keep your information we have about you however long you don\'t erase the record or withdraw yourself (subject to laws and guidelines).<\\/p><\\/div><div class=\\\"mb-5\\\" style=\\\"color: rgb(111, 111, 111); font-family: Nunito, sans-serif; margin-bottom: 3rem !important;\\\"><h3 class=\\\"mb-3\\\" style=\\\"font-weight: 600; line-height: 1.3; font-size: 24px; font-family: Exo, sans-serif; color: rgb(54, 54, 54);\\\">What we don\\u2019t do with your data<\\/h3><p class=\\\"font-18\\\" style=\\\"margin-right: 0px; margin-left: 0px; font-size: 18px !important;\\\">We don\'t and will never share, unveil, sell, or in any case give your information to different organizations for the promoting of their items or administrations.<\\/p><\\/div>\"}', 0, '2020-07-04 23:42:52', '2022-04-13 05:33:42'),
(45, 'banner.element', '{\"has_image\":\"1\",\"heading\":\"Amazon\",\"subheading\":\"eco\",\"image\":\"62c325a11f3bf1656956321.jpg\"}', 0, '2022-04-23 07:00:40', '2022-07-04 22:38:41'),
(47, 'about.content', '{\"has_image\":\"1\",\"heading\":\"Income tech\",\"description\":\"<p style=\\\"margin-top:15px;margin-right:0px;margin-left:0px;color:rgb(111,111,111);font-size:16px;font-family:Roboto, sans-serif;\\\">\\u00a0Best Possible Way for Earn From Home. Temporibus eveniet commodi obcaecati voluptates reiciendis quis ipsum incidunt quibusdam aperiam autem suscipit maiores temporTemporibus eveniet commodi obcaecati voluptates reiciendis quis ipsum incidunt quibusdam aperiam autem suscipit maiores tempora impedit, exercitationem ratione distinctio nulla magni nemo cumque inventore sapiente nisi at vel. Laborum suscipit fuga.<\\/p><ul class=\\\"cmn-list\\\" style=\\\"margin-top:20px;font-family:Roboto, sans-serif;\\\"><li style=\\\"color:rgb(111,111,111);margin-top:0px;margin-right:0px;margin-left:0px;font-size:16px;line-height:1.7;padding-left:40px;\\\">Dolores velit ad excepturi omnis quod nesciunt.<\\/li><li style=\\\"color:rgb(111,111,111);margin-top:15px;margin-right:0px;margin-left:0px;font-size:16px;line-height:1.7;padding-left:40px;\\\">Cumque non labore recusandae, eaque quo sint.<\\/li><li style=\\\"color:rgb(111,111,111);margin-top:15px;margin-right:0px;margin-left:0px;font-size:16px;line-height:1.7;padding-left:40px;\\\">Accusamus facere possimus illum, nulla nemo dolores.<\\/li><li style=\\\"color:rgb(111,111,111);margin-top:15px;margin-right:0px;margin-left:0px;font-size:16px;line-height:1.7;padding-left:40px;\\\">Seriores nisi iure consequatur incidunt aliquam sunt.<\\/li><\\/ul>\",\"video_url\":\"https:\\/\\/www.youtube.com\\/embed\\/GYYvKxchHrM\",\"video_button_icon\":\"<i class=\\\"las la-play-circle\\\"><\\/i>\",\"image\":\"6263ba6f2de1c1650702959.png\"}', 0, '2022-04-23 07:05:59', '2022-08-30 09:24:48'),
(48, 'features.content', '{\"heading\":\"Benefits And Facilities\",\"subheading\":\"Lorem ipsum dolor sit, amet consectetur adipisicing elit. Doloribus necessitatibus repudiandae porro reprehenderit, beatae perferendis repellat quo ipsa omnis, vitae!\"}', 0, '2022-04-23 07:17:22', '2022-04-23 07:17:23'),
(49, 'features.element', '{\"icon\":\"<i class=\\\"fas fa-globe-africa\\\"><\\/i>\",\"title\":\"We\'re Global\",\"content\":\"Voluptatibus at vero, amet sit esse sequi quam odio debitis. Nulla porro tenetur adipisci laborum sunt repellendus error, asperiores quam nobis sit!\"}', 0, '2022-04-23 07:17:55', '2022-04-23 07:17:55'),
(50, 'features.element', '{\"icon\":\"<i class=\\\"fas fa-headset\\\"><\\/i>\",\"title\":\"Best Support\",\"content\":\"Voluptatibus at vero, amet sit esse sequi quam odio debitis. Nulla porro tenetur adipisci laborum sunt repellendus error, asperiores quam nobis sit!\"}', 0, '2022-04-23 07:19:04', '2022-04-23 07:19:04'),
(51, 'features.element', '{\"icon\":\"<i class=\\\"lab la-bitcoin\\\"><\\/i>\",\"title\":\"We Accept Crypto\",\"content\":\"Voluptatibus at vero, amet sit esse sequi quam odio debitis. Nulla porro tenetur adipisci laborum sunt repellendus error, asperiores quam nobis sit!\"}', 0, '2022-04-23 07:20:19', '2022-04-23 07:20:20'),
(52, 'features.element', '{\"icon\":\"<i class=\\\"fas fa-chart-area\\\"><\\/i>\",\"title\":\"We\'re Profitable\",\"content\":\"Voluptatibus at vero, amet sit esse sequi quam odio debitis. Nulla porro tenetur adipisci laborum sunt repellendus error, asperiores quam nobis sit!\"}', 0, '2022-04-23 07:21:09', '2022-04-23 07:21:09'),
(53, 'features.element', '{\"icon\":\"<i class=\\\"fas fa-lock\\\"><\\/i>\",\"title\":\"We\'re Secure\",\"content\":\"Voluptatibus at vero, amet sit esse sequi quam odio debitis. Nulla porro tenetur adipisci laborum sunt repellendus error, asperiores quam nobis sit!\"}', 0, '2022-04-23 07:21:25', '2022-04-23 07:21:25'),
(54, 'features.element', '{\"icon\":\"<i class=\\\"fas fa-copy\\\"><\\/i>\",\"title\":\"We\'re Certified\",\"content\":\"Voluptatibus at vero, amet sit esse sequi quam odio debitis. Nulla porro tenetur adipisci laborum sunt repellendus error, asperiores quam nobis sit!\"}', 0, '2022-04-23 07:21:43', '2022-04-23 07:21:43'),
(55, 'plan.content', '{\"heading\":\"Membership Plans\",\"subheading\":\"Lorem ipsum dolor sit, amet consectetur adipisicing elit. Doloribus necessitatibus repudiandae porro reprehenderit, beatae perferendis repellat quo ipsa omnis, vitae!\"}', 0, '2022-04-23 07:24:18', '2022-04-23 07:24:18'),
(56, 'counter.content', '{\"has_image\":\"1\",\"heading\":\"Best Place To Earn Money Online\",\"sub_heading\":\"Lorem ipsum dolor sit, amet consectetur adipisicing elit. Doloribus necessitatibus repudiandae porro reprehenderit, beatae perferendis repellat quo ipsa omnis, vitae!\",\"image\":\"6263bfd419cc41650704340.png\"}', 0, '2022-04-23 07:29:00', '2022-04-23 07:29:00'),
(57, 'counter.element', '{\"icon\":\"<i class=\\\"far fa-money-bill-alt\\\"><\\/i>\",\"title\":\"Withdraw\",\"number\":\"$750K+\"}', 0, '2022-04-23 07:29:20', '2022-04-23 07:29:20'),
(58, 'counter.element', '{\"icon\":\"<i class=\\\"fas fa-users\\\"><\\/i>\",\"title\":\"Users\",\"number\":\"50K+\"}', 0, '2022-04-23 07:29:49', '2022-04-23 07:29:49'),
(59, 'counter.element', '{\"icon\":\"<i class=\\\"fas fa-link\\\"><\\/i>\",\"title\":\"Impression\",\"number\":\"20M+\"}', 0, '2022-04-23 07:30:14', '2022-04-23 07:30:59'),
(60, 'counter.element', '{\"icon\":\"<i class=\\\"fas fa-ad\\\"><\\/i>\",\"title\":\"Advertisement\",\"number\":\"568K+\"}', 0, '2022-04-23 07:30:43', '2022-04-23 07:30:44'),
(61, 'testimonial.content', '{\"heading\":\"What People Says\",\"subheading\":\"Lorem ipsum dolor sit, amet consectetur adipisicing elit. Doloribus necessitatibus repudiandae porro reprehenderit, beatae perferendis repellat quo ipsa omnis, vitae!\"}', 0, '2022-04-23 07:40:32', '2022-04-23 07:40:32'),
(62, 'testimonial.element', '{\"has_image\":\"1\",\"name\":\"Chris Hamsorth\",\"designation\":\"PTC Player\",\"comment\":\"Lorem ipsum dolor sit amet, consectetur adipisicing elit. Voluptatibus fuga, lauda ium odio dolor ut  iusto,  pariatur neque ique quod ratione tempore velit iure sapiente beatae id dolores.\",\"image\":\"6263c2b65eb0b1650705078.jpg\"}', 0, '2022-04-23 07:41:18', '2022-04-23 07:41:18'),
(63, 'testimonial.element', '{\"has_image\":\"1\",\"name\":\"John Doe\",\"designation\":\"Businessman\",\"comment\":\"Lorem ipsum dolor sit amet, consectetur adipisicing elit. Voluptatibus fuga, lauda ium odio dolor ut  iusto,  pariatur neque ique quod ratione tempore velit iure sapiente beatae id dolores.\",\"image\":\"6263c2c7a0f131650705095.jpg\"}', 0, '2022-04-23 07:41:35', '2022-04-23 07:41:35'),
(64, 'testimonial.element', '{\"has_image\":\"1\",\"name\":\"Rajendra\",\"designation\":\"Web Developer\",\"comment\":\"Lorem ipsum dolor sit amet, consectetur adipisicing elit. Voluptatibus fuga, lauda ium odio dolor ut  iusto,  pariatur neque ique quod ratione tempore velit iure sapiente beatae id dolores.v\",\"image\":\"6263c2dd9b0931650705117.jpg\"}', 0, '2022-04-23 07:41:57', '2022-04-23 07:41:57'),
(65, 'faq.content', '{\"heading\":\"Frequently Asked Question\",\"subheading\":\"Lorem ipsum dolor sit, amet consectetur adipisicing elit. Doloribus necessitatibus repudiandae porro reprehenderit, beatae perferendis repellat quo ipsa omnis, vitae!\"}', 0, '2022-04-23 07:44:21', '2022-04-23 07:44:21'),
(66, 'faq.element', '{\"question\":\"What constitutes a quorum in a PTC?\",\"answer\":\"The standard definition of a quorum in Robert\'s Rules of Order is that the majority of an assembly must be present to conduct business. That is, if there are twenty members of a group, eleven must be present to constitute a quorum. The same requirement for a quorum applies to PTCs, with one additional provision. The Handbook (4.1.8.3) provides that absentee votes will be counted in PTCs, whereas Robert\'s Rules really do not provide for a mixture of absentee and in-person votes in an assembly\"}', 0, '2022-04-23 07:44:36', '2022-04-23 07:44:36'),
(67, 'faq.element', '{\"question\":\"What constitutes a positive or negative vote in PTCs?\",\"answer\":\"The standard definition of a quorum in Robert\'s Rules of Order is that the majority of an assembly must be present to conduct business. That is, if there are twenty members of a group, eleven must be present to constitute a quorum. The same requirement for a quorum applies to PTCs, with one additional provision. The Handbook (4.1.8.3) provides that absentee votes will be counted in PTCs, whereas Robert\'s Rules really do not provide for a mixture of absentee and in-person votes in an assembly\"}', 0, '2022-04-23 07:44:51', '2022-04-23 07:44:51'),
(68, 'faq.element', '{\"question\":\"Can an abstention vote be cast at a PTC meeting?\",\"answer\":\"The standard definition of a quorum in Robert\'s Rules of Order is that the majority of an assembly must be present to conduct business. That is, if there are twenty members of a group, eleven must be present to constitute a quorum. The same requirement for a quorum applies to PTCs, with one additional provision. The Handbook (4.1.8.3) provides that absentee votes will be counted in PTCs, whereas Robert\'s Rules really do not provide for a mixture of absentee and in-person votes in an assembly\"}', 0, '2022-04-23 07:45:04', '2022-04-23 07:45:04'),
(69, 'faq.element', '{\"question\":\"Can a faculty member on OCSA or FML serve on a PTC?\",\"answer\":\"The standard definition of a quorum in Robert\'s Rules of Order is that the majority of an assembly must be present to conduct business. That is, if there are twenty members of a group, eleven must be present to constitute a quorum. The same requirement for a quorum applies to PTCs, with one additional provision. The Handbook (4.1.8.3) provides that absentee votes will be counted in PTCs, whereas Robert\'s Rules really do not provide for a mixture of absentee and in-person votes in an assembly\"}', 0, '2022-04-23 07:45:19', '2022-04-23 07:45:19'),
(70, 'faq.element', '{\"question\":\"How will additional members of PTCs be elected in departments with fewer than four tenured faculty members?\",\"answer\":\"The standard definition of a quorum in Robert\'s Rules of Order is that the majority of an assembly must be present to conduct business. That is, if there are twenty members of a group, eleven must be present to constitute a quorum. The same requirement for a quorum applies to PTCs, with one additional provision. The Handbook (4.1.8.3) provides that absentee votes will be counted in PTCs, whereas Robert\'s Rules really do not provide for a mixture of absentee and in-person votes in an assembly\"}', 0, '2022-04-23 07:45:34', '2022-04-23 07:45:34'),
(71, 'faq.element', '{\"question\":\"How can absentee ballots be cast?\",\"answer\":\"The standard definition of a quorum in Robert\'s Rules of Order is that the majority of an assembly must be present to conduct business. That is, if there are twenty members of a group, eleven must be present to constitute a quorum. The same requirement for a quorum applies to PTCs, with one additional provision. The Handbook (4.1.8.3) provides that absentee votes will be counted in PTCs, whereas Robert\'s Rules really do not provide for a mixture of absentee and in-person votes in an assembly\"}', 0, '2022-04-23 07:45:48', '2022-04-23 07:45:48'),
(72, 'faq.element', '{\"question\":\"Why should members of the PTC fill out vote justification forms explaining their votes?\",\"answer\":\"The standard definition of a quorum in Robert\'s Rules of Order is that the majority of an assembly must be present to conduct business. That is, if there are twenty members of a group, eleven must be present to constitute a quorum. The same requirement for a quorum applies to PTCs, with one additional provision. The Handbook (4.1.8.3) provides that absentee votes will be counted in PTCs, whereas Robert\'s Rules really do not provide for a mixture of absentee and in-person votes in an assembly\"}', 0, '2022-04-23 07:46:00', '2022-04-23 07:46:01'),
(73, 'policy_pages.element', '{\"title\":\"Privacy and Policy\",\"details\":\"<div class=\\\"mb-5\\\" style=\\\"color:rgb(111,111,111);font-family:Nunito, sans-serif;margin-bottom:3rem;\\\"><h3 class=\\\"mb-3\\\" style=\\\"font-weight:600;line-height:1.3;font-size:24px;font-family:Exo, sans-serif;color:rgb(54,54,54);\\\">What information do we collect?<\\/h3><p class=\\\"font-18\\\" style=\\\"margin-right:0px;margin-left:0px;font-size:18px;\\\">We gather data from you when you register on our site, submit a request, buy any services, react to an overview, or round out a structure. At the point when requesting any assistance or enrolling on our site, as suitable, you might be approached to enter your: name, email address, or telephone number. You may, nonetheless, visit our site anonymously.<\\/p><\\/div><div class=\\\"mb-5\\\" style=\\\"color:rgb(111,111,111);font-family:Nunito, sans-serif;margin-bottom:3rem;\\\"><h3 class=\\\"mb-3\\\" style=\\\"font-weight:600;line-height:1.3;font-size:24px;font-family:Exo, sans-serif;color:rgb(54,54,54);\\\">How do we protect your information?<\\/h3><p class=\\\"font-18\\\" style=\\\"margin-right:0px;margin-left:0px;font-size:18px;\\\">All provided delicate\\/credit data is sent through Stripe.<br \\/>After an exchange, your private data (credit cards, social security numbers, financials, and so on) won\'t be put away on our workers.<\\/p><\\/div><div class=\\\"mb-5\\\" style=\\\"color:rgb(111,111,111);font-family:Nunito, sans-serif;margin-bottom:3rem;\\\"><h3 class=\\\"mb-3\\\" style=\\\"font-weight:600;line-height:1.3;font-size:24px;font-family:Exo, sans-serif;color:rgb(54,54,54);\\\">Do we disclose any information to outside parties?<\\/h3><p class=\\\"font-18\\\" style=\\\"margin-right:0px;margin-left:0px;font-size:18px;\\\">We don\'t sell, exchange, or in any case move to outside gatherings by and by recognizable data. This does exclude confided in outsiders who help us in working our site, leading our business, or adjusting you, since those gatherings consent to keep this data private. We may likewise deliver your data when we accept discharge is suitable to follow the law, implement our site strategies, or ensure our own or others\' rights, property, or wellbeing.<\\/p><\\/div><div class=\\\"mb-5\\\" style=\\\"color:rgb(111,111,111);font-family:Nunito, sans-serif;margin-bottom:3rem;\\\"><h3 class=\\\"mb-3\\\" style=\\\"font-weight:600;line-height:1.3;font-size:24px;font-family:Exo, sans-serif;color:rgb(54,54,54);\\\">Children\'s Online Privacy Protection Act Compliance<\\/h3><p class=\\\"font-18\\\" style=\\\"margin-right:0px;margin-left:0px;font-size:18px;\\\">We are consistent with the prerequisites of COPPA (Children\'s Online Privacy Protection Act), we don\'t gather any data from anybody under 13 years old. Our site, items, and administrations are completely coordinated to individuals who are in any event 13 years of age or more established.<\\/p><\\/div><div class=\\\"mb-5\\\" style=\\\"color:rgb(111,111,111);font-family:Nunito, sans-serif;margin-bottom:3rem;\\\"><h3 class=\\\"mb-3\\\" style=\\\"font-weight:600;line-height:1.3;font-size:24px;font-family:Exo, sans-serif;color:rgb(54,54,54);\\\">Changes to our Privacy Policy<\\/h3><p class=\\\"font-18\\\" style=\\\"margin-right:0px;margin-left:0px;font-size:18px;\\\">If we decide to change our privacy policy, we will post those changes on this page.<\\/p><\\/div><div class=\\\"mb-5\\\" style=\\\"color:rgb(111,111,111);font-family:Nunito, sans-serif;margin-bottom:3rem;\\\"><h3 class=\\\"mb-3\\\" style=\\\"font-weight:600;line-height:1.3;font-size:24px;font-family:Exo, sans-serif;color:rgb(54,54,54);\\\">How long we retain your information?<\\/h3><p class=\\\"font-18\\\" style=\\\"margin-right:0px;margin-left:0px;font-size:18px;\\\">At the point when you register for our site, we cycle and keep your information we have about you however long you don\'t erase the record or withdraw yourself (subject to laws and guidelines).<\\/p><\\/div><div class=\\\"mb-5\\\" style=\\\"color:rgb(111,111,111);font-family:Nunito, sans-serif;margin-bottom:3rem;\\\"><h3 class=\\\"mb-3\\\" style=\\\"font-weight:600;line-height:1.3;font-size:24px;font-family:Exo, sans-serif;color:rgb(54,54,54);\\\">What we don\\u2019t do with your data<\\/h3><p class=\\\"font-18\\\" style=\\\"margin-right:0px;margin-left:0px;font-size:18px;\\\">We don\'t and will never share, unveil, sell, or in any case give your information to different organizations for the promoting of their items or administrations.<\\/p><\\/div>\"}', 0, '2022-04-23 07:49:43', '2022-04-23 08:37:03'),
(74, 'policy_pages.element', '{\"title\":\"Payment Policy\",\"details\":\"<div class=\\\"mb-5\\\" style=\\\"color:rgb(111,111,111);font-family:Nunito, sans-serif;margin-bottom:3rem;\\\"><h3 class=\\\"mb-3\\\" style=\\\"font-weight:600;line-height:1.3;font-size:24px;font-family:Exo, sans-serif;color:rgb(54,54,54);\\\">What information do we collect?<\\/h3><p class=\\\"font-18\\\" style=\\\"margin-right:0px;margin-left:0px;font-size:18px;\\\">We gather data from you when you register on our site, submit a request, buy any services, react to an overview, or round out a structure. At the point when requesting any assistance or enrolling on our site, as suitable, you might be approached to enter your: name, email address, or telephone number. You may, nonetheless, visit our site anonymously.<\\/p><\\/div><div class=\\\"mb-5\\\" style=\\\"color:rgb(111,111,111);font-family:Nunito, sans-serif;margin-bottom:3rem;\\\"><h3 class=\\\"mb-3\\\" style=\\\"font-weight:600;line-height:1.3;font-size:24px;font-family:Exo, sans-serif;color:rgb(54,54,54);\\\">How do we protect your information?<\\/h3><p class=\\\"font-18\\\" style=\\\"margin-right:0px;margin-left:0px;font-size:18px;\\\">All provided delicate\\/credit data is sent through Stripe.<br \\/>After an exchange, your private data (credit cards, social security numbers, financials, and so on) won\'t be put away on our workers.<\\/p><\\/div><div class=\\\"mb-5\\\" style=\\\"color:rgb(111,111,111);font-family:Nunito, sans-serif;margin-bottom:3rem;\\\"><h3 class=\\\"mb-3\\\" style=\\\"font-weight:600;line-height:1.3;font-size:24px;font-family:Exo, sans-serif;color:rgb(54,54,54);\\\">Do we disclose any information to outside parties?<\\/h3><p class=\\\"font-18\\\" style=\\\"margin-right:0px;margin-left:0px;font-size:18px;\\\">We don\'t sell, exchange, or in any case move to outside gatherings by and by recognizable data. This does exclude confided in outsiders who help us in working our site, leading our business, or adjusting you, since those gatherings consent to keep this data private. We may likewise deliver your data when we accept discharge is suitable to follow the law, implement our site strategies, or ensure our own or others\' rights, property, or wellbeing.<\\/p><\\/div><div class=\\\"mb-5\\\" style=\\\"color:rgb(111,111,111);font-family:Nunito, sans-serif;margin-bottom:3rem;\\\"><h3 class=\\\"mb-3\\\" style=\\\"font-weight:600;line-height:1.3;font-size:24px;font-family:Exo, sans-serif;color:rgb(54,54,54);\\\">Children\'s Online Privacy Protection Act Compliance<\\/h3><p class=\\\"font-18\\\" style=\\\"margin-right:0px;margin-left:0px;font-size:18px;\\\">We are consistent with the prerequisites of COPPA (Children\'s Online Privacy Protection Act), we don\'t gather any data from anybody under 13 years old. Our site, items, and administrations are completely coordinated to individuals who are in any event 13 years of age or more established.<\\/p><\\/div><div class=\\\"mb-5\\\" style=\\\"color:rgb(111,111,111);font-family:Nunito, sans-serif;margin-bottom:3rem;\\\"><h3 class=\\\"mb-3\\\" style=\\\"font-weight:600;line-height:1.3;font-size:24px;font-family:Exo, sans-serif;color:rgb(54,54,54);\\\">Changes to our Privacy Policy<\\/h3><p class=\\\"font-18\\\" style=\\\"margin-right:0px;margin-left:0px;font-size:18px;\\\">If we decide to change our privacy policy, we will post those changes on this page.<\\/p><\\/div><div class=\\\"mb-5\\\" style=\\\"color:rgb(111,111,111);font-family:Nunito, sans-serif;margin-bottom:3rem;\\\"><h3 class=\\\"mb-3\\\" style=\\\"font-weight:600;line-height:1.3;font-size:24px;font-family:Exo, sans-serif;color:rgb(54,54,54);\\\">How long we retain your information?<\\/h3><p class=\\\"font-18\\\" style=\\\"margin-right:0px;margin-left:0px;font-size:18px;\\\">At the point when you register for our site, we cycle and keep your information we have about you however long you don\'t erase the record or withdraw yourself (subject to laws and guidelines).<\\/p><\\/div><div class=\\\"mb-5\\\" style=\\\"color:rgb(111,111,111);font-family:Nunito, sans-serif;margin-bottom:3rem;\\\"><h3 class=\\\"mb-3\\\" style=\\\"font-weight:600;line-height:1.3;font-size:24px;font-family:Exo, sans-serif;color:rgb(54,54,54);\\\">What we don\\u2019t do with your data<\\/h3><p class=\\\"font-18\\\" style=\\\"margin-right:0px;margin-left:0px;font-size:18px;\\\">We don\'t and will never share, unveil, sell, or in any case give your information to different organizations for the promoting of their items or administrations.<\\/p><\\/div>\"}', 0, '2022-04-23 07:50:04', '2022-04-23 07:50:04'),
(75, 'blog.content', '{\"heading\":\"Our Latest Blog\",\"subheading\":\"Lorem ipsum dolor sit, amet consectetur adipisicing elit. Doloribus necessitatibus repudiandae porro reprehenderit, beatae perferendis repellat quo ipsa omnis, vitae!\"}', 0, '2022-04-23 07:51:10', '2022-04-23 07:51:10'),
(76, 'blog.element', '{\"has_image\":[\"1\"],\"title\":\"Dit boek is een verhand eling over de\",\"description\":\"<p style=\\\"margin:20px 0px 21px;font-size:16px;color:rgb(102,102,102);line-height:30px;font-family:\'Noto Sans\', sans-serif;\\\">There are many variations of passages of Lorem Ipsum available, but the majority have suffered that the alteration in some form by injected humour or the an randomised words which don\'t look even evry is and slightly believable. If you are going to use a passage of Lorem Ipsum you need to be sure there isn\'t is the anything aembarrassing hidden in the middle of text.Ipsum available but the majority have that suffered is alteration in some form by injected humour or randomised words.<\\/p><p class=\\\"marked\\\" style=\\\"margin:20px 0px 21px;font-size:16px;color:rgb(0,0,80);line-height:30px;font-style:italic;font-family:\'Noto Sans\', sans-serif;\\\">All their equipment and instruments are alive.All their equipment and instruments are alive. I the that about to watched storm, so beautiful terrific.Silver mist suffused the deck the ship.The are recorded voice the a dumm a scratched the Tthst speaker. Almost before we knew it.Almost is before we knew it we had left the dummy is ground.<\\/p><p style=\\\"margin:20px 0px 6px;font-size:16px;color:rgb(102,102,102);line-height:30px;font-family:\'Noto Sans\', sans-serif;\\\">The face of the moon was in shadow.The spectacle before us was indeed sublime.All their equipment tha is and instruments are alive.All their equipment and instruments are alive.I watched the storm so beautiful yet terrific.Silver mist suffused the deck of the ship.<\\/p>\",\"image\":\"6263c534d4d551650705716.jpg\"}', 3, '2022-04-23 07:51:56', '2022-04-23 08:30:57'),
(77, 'blog.element', '{\"has_image\":[\"1\"],\"title\":\"Dit boek is een verhand eling over de\",\"description\":\"<p style=\\\"margin:20px 0px 21px;font-size:16px;color:rgb(102,102,102);line-height:30px;font-family:\'Noto Sans\', sans-serif;\\\">There are many variations of passages of Lorem Ipsum available, but the majority have suffered that the alteration in some form by injected humour or the an randomised words which don\'t look even evry is and slightly believable. If you are going to use a passage of Lorem Ipsum you need to be sure there isn\'t is the anything aembarrassing hidden in the middle of text.Ipsum available but the majority have that suffered is alteration in some form by injected humour or randomised words.<\\/p><p class=\\\"marked\\\" style=\\\"margin:20px 0px 21px;font-size:16px;color:rgb(0,0,80);line-height:30px;font-style:italic;font-family:\'Noto Sans\', sans-serif;\\\">All their equipment and instruments are alive.All their equipment and instruments are alive. I the that about to watched storm, so beautiful terrific.Silver mist suffused the deck the ship.The are recorded voice the a dumm a scratched the Tthst speaker. Almost before we knew it.Almost is before we knew it we had left the dummy is ground.<\\/p><p style=\\\"margin:20px 0px 6px;font-size:16px;color:rgb(102,102,102);line-height:30px;font-family:\'Noto Sans\', sans-serif;\\\">The face of the moon was in shadow.The spectacle before us was indeed sublime.All their equipment tha is and instruments are alive.All their equipment and instruments are alive.I watched the storm so beautiful yet terrific.Silver mist suffused the deck of the ship.<\\/p>\",\"image\":\"6263c5776573b1650705783.jpg\"}', 0, '2022-04-23 07:53:03', '2022-04-23 07:53:03'),
(78, 'blog.element', '{\"has_image\":[\"1\"],\"title\":\"Er zijn vele variaties van passages van\",\"description\":\"<p style=\\\"margin:20px 0px 21px;font-size:16px;color:rgb(102,102,102);line-height:30px;font-family:\'Noto Sans\', sans-serif;\\\">There are many variations of passages of Lorem Ipsum available, but the majority have suffered that the alteration in some form by injected humour or the an randomised words which don\'t look even evry is and slightly believable. If you are going to use a passage of Lorem Ipsum you need to be sure there isn\'t is the anything aembarrassing hidden in the middle of text.Ipsum available but the majority have that suffered is alteration in some form by injected humour or randomised words.<\\/p><p class=\\\"marked\\\" style=\\\"margin:20px 0px 21px;font-size:16px;color:rgb(0,0,80);line-height:30px;font-style:italic;font-family:\'Noto Sans\', sans-serif;\\\">All their equipment and instruments are alive.All their equipment and instruments are alive. I the that about to watched storm, so beautiful terrific.Silver mist suffused the deck the ship.The are recorded voice the a dumm a scratched the Tthst speaker. Almost before we knew it.Almost is before we knew it we had left the dummy is ground.<\\/p><p style=\\\"margin:20px 0px 6px;font-size:16px;color:rgb(102,102,102);line-height:30px;font-family:\'Noto Sans\', sans-serif;\\\">The face of the moon was in shadow.The spectacle before us was indeed sublime.All their equipment tha is and instruments are alive.All their equipment and instruments are alive.I watched the storm so beautiful yet terrific.Silver mist suffused the deck of the ship.<\\/p>\",\"image\":\"6263c5ca845e61650705866.jpg\"}', 3, '2022-04-23 07:54:26', '2022-04-23 08:30:45'),
(79, 'blog.element', '{\"has_image\":[\"1\"],\"title\":\"Het is al geruime tijd een bekend geg\",\"description\":\"<p style=\\\"margin:20px 0px 21px;font-size:16px;color:rgb(102,102,102);line-height:30px;font-family:\'Noto Sans\', sans-serif;\\\">There are many variations of passages of Lorem Ipsum available, but the majority have suffered that the alteration in some form by injected humour or the an randomised words which don\'t look even evry is and slightly believable. If you are going to use a passage of Lorem Ipsum you need to be sure there isn\'t is the anything aembarrassing hidden in the middle of text.Ipsum available but the majority have that suffered is alteration in some form by injected humour or randomised words.<\\/p><p class=\\\"marked\\\" style=\\\"margin:20px 0px 21px;font-size:16px;color:rgb(0,0,80);line-height:30px;font-style:italic;font-family:\'Noto Sans\', sans-serif;\\\">All their equipment and instruments are alive.All their equipment and instruments are alive. I the that about to watched storm, so beautiful terrific.Silver mist suffused the deck the ship.The are recorded voice the a dumm a scratched the Tthst speaker. Almost before we knew it.Almost is before we knew it we had left the dummy is ground.<\\/p><p style=\\\"margin:20px 0px 6px;font-size:16px;color:rgb(102,102,102);line-height:30px;font-family:\'Noto Sans\', sans-serif;\\\">The face of the moon was in shadow.The spectacle before us was indeed sublime.All their equipment tha is and instruments are alive.All their equipment and instruments are alive.I watched the storm so beautiful yet terrific.Silver mist suffused the deck of the ship.<\\/p>\",\"image\":\"6263c5e6ee3281650705894.jpg\"}', 0, '2022-04-23 07:54:54', '2022-04-23 07:54:55'),
(80, 'blog.element', '{\"has_image\":[\"1\"],\"title\":\"Law firm opened near to that gonig to\",\"description\":\"<p style=\\\"margin:20px 0px 21px;font-size:16px;color:rgb(102,102,102);line-height:30px;font-family:\'Noto Sans\', sans-serif;\\\">There are many variations of passages of Lorem Ipsum available, but the majority have suffered that the alteration in some form by injected humour or the an randomised words which don\'t look even evry is and slightly believable. If you are going to use a passage of Lorem Ipsum you need to be sure there isn\'t is the anything aembarrassing hidden in the middle of text.Ipsum available but the majority have that suffered is alteration in some form by injected humour or randomised words.<\\/p><p class=\\\"marked\\\" style=\\\"margin:20px 0px 21px;font-size:16px;color:rgb(0,0,80);line-height:30px;font-style:italic;font-family:\'Noto Sans\', sans-serif;\\\">All their equipment and instruments are alive.All their equipment and instruments are alive. I the that about to watched storm, so beautiful terrific.Silver mist suffused the deck the ship.The are recorded voice the a dumm a scratched the Tthst speaker. Almost before we knew it.Almost is before we knew it we had left the dummy is ground.<\\/p><p style=\\\"margin:20px 0px 6px;font-size:16px;color:rgb(102,102,102);line-height:30px;font-family:\'Noto Sans\', sans-serif;\\\">The face of the moon was in shadow.The spectacle before us was indeed sublime.All their equipment tha is and instruments are alive.All their equipment and instruments are alive.I watched the storm so beautiful yet terrific.Silver mist suffused the deck of the ship.<\\/p>\",\"image\":\"6263c5ff668751650705919.jpg\"}', 2, '2022-04-23 07:55:19', '2022-04-28 04:38:23'),
(81, 'blog.element', '{\"has_image\":[\"1\"],\"title\":\"Law firm opened near to that gonig to\",\"description\":\"<p style=\\\"margin:20px 0px 21px;font-size:16px;color:rgb(102,102,102);line-height:30px;font-family:\'Noto Sans\', sans-serif;\\\">There are many variations of passages of Lorem Ipsum available, but the majority have suffered that the alteration in some form by injected humour or the an randomised words which don\'t look even evry is and slightly believable. If you are going to use a passage of Lorem Ipsum you need to be sure there isn\'t is the anything aembarrassing hidden in the middle of text.Ipsum available but the majority have that suffered is alteration in some form by injected humour or randomised words.<\\/p><p class=\\\"marked\\\" style=\\\"margin:20px 0px 21px;font-size:16px;color:rgb(0,0,80);line-height:30px;font-style:italic;font-family:\'Noto Sans\', sans-serif;\\\">All their equipment and instruments are alive.All their equipment and instruments are alive. I the that about to watched storm, so beautiful terrific.Silver mist suffused the deck the ship.The are recorded voice the a dumm a scratched the Tthst speaker. Almost before we knew it.Almost is before we knew it we had left the dummy is ground.<\\/p><p style=\\\"margin:20px 0px 6px;font-size:16px;color:rgb(102,102,102);line-height:30px;font-family:\'Noto Sans\', sans-serif;\\\">The face of the moon was in shadow.The spectacle before us was indeed sublime.All their equipment tha is and instruments are alive.All their equipment and instruments are alive.I watched the storm so beautiful yet terrific.Silver mist suffused the deck of the ship.<\\/p>\",\"image\":\"6263c61391bf31650705939.jpg\"}', 6, '2022-04-23 07:55:39', '2022-04-23 08:34:29'),
(82, 'breadcrumb.content', '{\"has_image\":\"1\",\"image\":\"6263cd14a6e8d1650707732.png\"}', 0, '2022-04-23 08:25:32', '2022-04-23 08:25:34'),
(83, 'contact.content', '{\"heading\":\"Contact with us\",\"subheading\":\"Lorem ipsum dolor sit, amet consectetur adipisicing elit. Doloribus necessitatibus repudiandae porro reprehenderit, beatae perferendis repellat quo ipsa omnis, vitae!\"}', 0, '2022-04-23 08:42:01', '2022-04-23 08:42:01'),
(84, 'contact.element', '{\"icon\":\"<i class=\\\"far fa-envelope\\\"><\\/i>\",\"title\":\"Email Address\",\"content\":\"contact@ptcl.com\"}', 0, '2022-04-23 08:42:19', '2022-04-23 08:42:19'),
(85, 'contact.element', '{\"icon\":\"<i class=\\\"fas fa-phone\\\"><\\/i>\",\"title\":\"Phone Number\",\"content\":\"+012-345-67890\"}', 0, '2022-04-23 08:42:36', '2022-04-23 08:42:36'),
(86, 'contact.element', '{\"icon\":\"<i class=\\\"fas fa-map-marker-alt\\\"><\\/i>\",\"title\":\"Office Address\",\"content\":\"ABC road street, Cool City\"}', 0, '2022-04-23 08:42:51', '2022-04-23 08:42:51'),
(87, 'login.content', '{\"heading\":\"Hi. Welcome To income Tech\"}', 0, '2022-04-24 07:43:31', '2022-08-30 09:25:46'),
(88, 'register.content', '{\"heading\":\"Register New Account\",\"subheading\":\"Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incint ut labore et am, quis nostrud exercitation ullamco laboris\"}', 0, '2022-04-24 07:43:48', '2022-04-24 07:43:48'),
(89, 'kyc_info.content', '{\"verification_content\":\"Lorem ipsum, dolor sit amet consectetur adipisicing elit. Hic officia quod natus, non dicta perspiciatis, quae repellendus ea illum aut debitis sint amet? Ratione voluptates beatae numquam.\",\"pending_content\":\"Lorem ipsum, dolor sit amet consectetur adipisicing elit. Hic officia quod natus, non dicta perspiciatis, quae repellendus ea illum aut debitis sint amet? Ratione voluptates beatae numquam.\"}', 0, '2022-04-24 22:29:41', '2022-04-24 22:29:41');

-- --------------------------------------------------------

--
-- Table structure for table `gateways`
--

CREATE TABLE `gateways` (
  `id` bigint UNSIGNED NOT NULL,
  `form_id` int UNSIGNED NOT NULL DEFAULT '0',
  `code` int DEFAULT NULL,
  `name` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alias` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'NULL',
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1=>enable, 2=>disable',
  `gateway_parameters` text COLLATE utf8mb4_unicode_ci,
  `supported_currencies` text COLLATE utf8mb4_unicode_ci,
  `crypto` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0: fiat currency, 1: crypto currency',
  `extra` text COLLATE utf8mb4_unicode_ci,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `gateway_currencies`
--

CREATE TABLE `gateway_currencies` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `currency` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `symbol` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `method_code` int DEFAULT NULL,
  `gateway_alias` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `min_amount` decimal(28,8) NOT NULL DEFAULT '0.00000000',
  `max_amount` decimal(28,8) NOT NULL DEFAULT '0.00000000',
  `percent_charge` decimal(5,2) NOT NULL DEFAULT '0.00',
  `fixed_charge` decimal(28,8) NOT NULL DEFAULT '0.00000000',
  `rate` decimal(28,8) NOT NULL DEFAULT '0.00000000',
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gateway_parameter` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `gateway_currencies`
--

INSERT INTO `gateway_currencies` (`id`, `name`, `currency`, `symbol`, `method_code`, `gateway_alias`, `min_amount`, `max_amount`, `percent_charge`, `fixed_charge`, `rate`, `image`, `gateway_parameter`, `created_at`, `updated_at`) VALUES
(9, 'Bkash', 'টাকা', '', 1000, 'bkash', '400.00000000', '25000.00000000', '0.00', '0.00000000', '1.00000000', NULL, NULL, '2023-10-03 14:55:35', '2023-10-03 17:25:40'),
(10, 'Nagad', 'টাকা', '', 1001, 'nagad', '400.00000000', '25000.00000000', '0.00', '0.00000000', '1.00000000', NULL, NULL, '2023-10-03 15:50:55', '2023-10-03 17:21:03'),
(11, 'USDT', 'USDT', '', 1002, 'usdt', '400.00000000', '1000000.00000000', '0.00', '0.00000000', '0.01000000', NULL, NULL, '2023-10-03 15:51:58', '2023-10-03 17:16:54');

-- --------------------------------------------------------

--
-- Table structure for table `general_settings`
--

CREATE TABLE `general_settings` (
  `id` bigint UNSIGNED NOT NULL,
  `site_name` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cur_text` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'currency text',
  `cur_sym` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'currency symbol',
  `email_from` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_template` text COLLATE utf8mb4_unicode_ci,
  `sms_body` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sms_from` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `base_color` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `secondary_color` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mail_config` text COLLATE utf8mb4_unicode_ci COMMENT 'email configuration',
  `sms_config` text COLLATE utf8mb4_unicode_ci,
  `global_shortcodes` text COLLATE utf8mb4_unicode_ci,
  `kv` tinyint(1) NOT NULL DEFAULT '0',
  `ev` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'email verification, 0 - dont check, 1 - check',
  `en` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'email notification, 0 - dont send, 1 - send',
  `sv` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'mobile verication, 0 - dont check, 1 - check',
  `sn` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'sms notification, 0 - dont send, 1 - send',
  `force_ssl` tinyint(1) NOT NULL DEFAULT '0',
  `maintenance_mode` tinyint(1) NOT NULL DEFAULT '0',
  `secure_password` tinyint(1) NOT NULL DEFAULT '0',
  `agree` tinyint(1) NOT NULL DEFAULT '0',
  `registration` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0: Off	, 1: On',
  `active_template` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deposit_commission` tinyint(1) NOT NULL DEFAULT '0',
  `plan_subscribe_commission` tinyint(1) NOT NULL DEFAULT '0',
  `ptc_view_commission` tinyint(1) NOT NULL DEFAULT '0',
  `system_info` text COLLATE utf8mb4_unicode_ci,
  `registration_bonus` decimal(28,8) NOT NULL DEFAULT '0.00000000',
  `bt_fixed` decimal(28,8) NOT NULL DEFAULT '0.00000000',
  `bt_percent` decimal(11,2) NOT NULL DEFAULT '0.00',
  `balance_transfer` tinyint(1) NOT NULL DEFAULT '0',
  `default_plan` int NOT NULL DEFAULT '0',
  `user_ads_post` tinyint(1) NOT NULL DEFAULT '0',
  `ad_auto_approve` tinyint(1) NOT NULL DEFAULT '0',
  `ads_setting` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `general_settings`
--

INSERT INTO `general_settings` (`id`, `site_name`, `cur_text`, `cur_sym`, `email_from`, `email_template`, `sms_body`, `sms_from`, `base_color`, `secondary_color`, `mail_config`, `sms_config`, `global_shortcodes`, `kv`, `ev`, `en`, `sv`, `sn`, `force_ssl`, `maintenance_mode`, `secure_password`, `agree`, `registration`, `active_template`, `deposit_commission`, `plan_subscribe_commission`, `ptc_view_commission`, `system_info`, `registration_bonus`, `bt_fixed`, `bt_percent`, `balance_transfer`, `default_plan`, `user_ads_post`, `ad_auto_approve`, `ads_setting`, `created_at`, `updated_at`) VALUES
(1, 'Central Hoby', 'INR', 'INR', 'support@othobamarket.com', '<meta http-equiv=\"Content-Type\" content=\"text/html; charset=utf-8\">\r\n  <!--[if !mso]><!-->\r\n  <meta http-equiv=\"X-UA-Compatible\" content=\"IE=edge\">\r\n  <!--<![endif]-->\r\n  <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\r\n  <title></title>\r\n  <style type=\"text/css\">\r\n.ReadMsgBody { width: 100%; background-color: #ffffff; }\r\n.ExternalClass { width: 100%; background-color: #ffffff; }\r\n.ExternalClass, .ExternalClass p, .ExternalClass span, .ExternalClass font, .ExternalClass td, .ExternalClass div { line-height: 100%; }\r\nhtml { width: 100%; }\r\nbody { -webkit-text-size-adjust: none; -ms-text-size-adjust: none; margin: 0; padding: 0; }\r\ntable { border-spacing: 0; table-layout: fixed; margin: 0 auto;border-collapse: collapse; }\r\ntable table table { table-layout: auto; }\r\n.yshortcuts a { border-bottom: none !important; }\r\nimg:hover { opacity: 0.9 !important; }\r\na { color: #0087ff; text-decoration: none; }\r\n.textbutton a { font-family: \'open sans\', arial, sans-serif !important;}\r\n.btn-link a { color:#FFFFFF !important;}\r\n\r\n@media only screen and (max-width: 480px) {\r\nbody { width: auto !important; }\r\n*[class=\"table-inner\"] { width: 90% !important; text-align: center !important; }\r\n*[class=\"table-full\"] { width: 100% !important; text-align: center !important; }\r\n/* image */\r\nimg[class=\"img1\"] { width: 100% !important; height: auto !important; }\r\n}\r\n</style>\r\n\r\n\r\n\r\n  <table bgcolor=\"#414a51\" width=\"100%\" border=\"0\" align=\"center\" cellpadding=\"0\" cellspacing=\"0\"><tbody><tr><td height=\"50\"></td></tr><tr><td align=\"center\" style=\"text-align:center;vertical-align:top;font-size:0;\"><table align=\"center\" border=\"0\" cellpadding=\"0\" cellspacing=\"0\"><tbody><tr><td align=\"center\" width=\"600\"><table class=\"table-inner\" width=\"95%\" border=\"0\" cellspacing=\"0\" cellpadding=\"0\"><tbody><tr><td bgcolor=\"#FFFFFF\" align=\"center\" style=\"text-align:center;vertical-align:top;font-size:0;\"><table align=\"center\" width=\"90%\" border=\"0\" cellspacing=\"0\" cellpadding=\"0\"><tbody>\r\n                      <!--headline-->\r\n                      <tr>\r\n                        <td align=\"center\" style=\"font-family: \'Open Sans\', Arial, sans-serif; font-size: 22px;color:#414a51;font-weight: bold;\">Hello {{fullname}} ({{username}})</td>\r\n                      </tr>\r\n                      <!--end headline-->\r\n                      <tr>\r\n                        <td align=\"center\" style=\"text-align:center;vertical-align:top;font-size:0;\">\r\n                          <table width=\"40\" border=\"0\" align=\"center\" cellpadding=\"0\" cellspacing=\"0\">\r\n                            <tbody><tr>\r\n                              <td height=\"20\" style=\" border-bottom:3px solid #0087ff;\"></td>\r\n                            </tr>\r\n                          </tbody></table>\r\n                        </td>\r\n                      </tr>\r\n                      <tr>\r\n                        <td height=\"20\"></td>\r\n                      </tr>\r\n                      <!--content-->\r\n                      <tr>\r\n                        <td align=\"left\" style=\"font-family: \'Open sans\', Arial, sans-serif; color:#7f8c8d; font-size:16px; line-height: 28px;\">{{message}}</td>\r\n                      </tr>\r\n                      <!--end content-->\r\n                      <tr>\r\n                        <td height=\"40\"></td>\r\n                      </tr>\r\n              \r\n                    </tbody></table>\r\n                  </td>\r\n                </tr>\r\n                <tr>\r\n                  <td height=\"45\" align=\"center\" bgcolor=\"#f4f4f4\" style=\"border-bottom-left-radius:6px;border-bottom-right-radius:6px;\">\r\n                    <table align=\"center\" width=\"90%\" border=\"0\" cellspacing=\"0\" cellpadding=\"0\">\r\n                      <tbody><tr>\r\n                        <td height=\"10\"></td>\r\n                      </tr>\r\n                      <!--preference-->\r\n                      <tr>\r\n                        <td class=\"preference-link\" align=\"center\" style=\"font-family: \'Open sans\', Arial, sans-serif; color:#95a5a6; font-size:14px;\">\r\n                          © 2022&nbsp;<a href=\"#\">{{site_name}}</a>&nbsp;. All Rights Reserved. \r\n                        </td>\r\n                      </tr>\r\n                      <!--end preference-->\r\n                      <tr>\r\n                        <td height=\"10\"></td>\r\n                      </tr>\r\n                    </tbody></table>\r\n                  </td>\r\n                </tr>\r\n              </tbody></table>\r\n            </td>\r\n          </tr>\r\n        </tbody></table>\r\n      </td>\r\n    </tr>\r\n    <tr>\r\n      <td height=\"60\"></td>\r\n    </tr>\r\n  </tbody></table>', 'hi {{fullname}} ({{username}}), {{message}}', 'othobamarket', 'ffffff', 'ffffff', '{\"name\":\"php\"}', '{\"name\":\"infobip\",\"clickatell\":{\"api_key\":\"----------------\"},\"infobip\":{\"username\":\"----------------\",\"password\":\"-----------------\"},\"message_bird\":{\"api_key\":\"-------------------\"},\"nexmo\":{\"api_key\":\"----------------------\",\"api_secret\":\"----------------------\"},\"sms_broadcast\":{\"username\":\"----------------------\",\"password\":\"-----------------------------\"},\"twilio\":{\"account_sid\":\"-----------------------\",\"auth_token\":\"---------------------------\",\"from\":\"----------------------\"},\"text_magic\":{\"username\":\"-----------------------\",\"apiv2_key\":\"-------------------------------\"},\"custom\":{\"method\":\"get\",\"url\":\"https:\\/\\/hostname\\/demo-api-v1\",\"headers\":{\"name\":[\"api_key\"],\"value\":[\"test_api 555\"]},\"body\":{\"name\":[\"from_number\"],\"value\":[\"5657545757\"]}}}', '{\n    \"site_name\":\"Name of your site\",\n    \"site_currency\":\"Currency of your site\",\n    \"currency_symbol\":\"Symbol of currency\"\n}', 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'basic', 1, 0, 0, '[]', '35.00000000', '2.00000000', '2.00', 0, 0, 1, 0, '{\"ad_price\":{\"script\":\"0.25\",\"image\":\"0.25\",\"url\":\"0.25\",\"youtube\":\"0.25\"},\"amount_for_user\":{\"script\":\"0.15\",\"image\":\"0.15\",\"url\":\"0.15\",\"youtube\":\"0.15\"}}', NULL, '2025-10-27 07:26:24');

-- --------------------------------------------------------

--
-- Table structure for table `languages`
--

CREATE TABLE `languages` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `code` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `text_align` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0: left to right text align, 1: right to left text align',
  `is_default` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0: not default language, 1: default language',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `languages`
--

INSERT INTO `languages` (`id`, `name`, `code`, `icon`, `text_align`, `is_default`, `created_at`, `updated_at`) VALUES
(1, 'English', 'en', '5f15968db08911595250317.png', 0, 1, '2020-07-06 03:47:55', '2022-04-09 03:47:04'),
(5, 'Hindi', 'hn', NULL, 0, 0, '2020-12-29 02:20:07', '2022-04-09 03:47:04'),
(9, 'Bangla', 'bn', NULL, 0, 0, '2021-03-14 04:37:41', '2022-03-30 12:31:55'),
(11, 'Spanish', 'es', NULL, 0, 0, '2022-04-28 04:39:33', '2022-04-28 04:39:33');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` bigint UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2020_06_14_061757_create_support_tickets_table', 3),
(5, '2020_06_14_061837_create_support_messages_table', 3),
(6, '2020_06_14_061904_create_support_attachments_table', 3),
(7, '2020_06_14_062359_create_admins_table', 3),
(8, '2020_06_14_064604_create_transactions_table', 4),
(9, '2020_06_14_065247_create_general_settings_table', 5),
(12, '2014_10_12_100000_create_password_resets_table', 6),
(13, '2020_06_14_060541_create_user_logins_table', 6),
(14, '2020_06_14_071708_create_admin_password_resets_table', 7),
(15, '2020_09_14_053026_create_countries_table', 8),
(16, '2021_03_15_084721_create_admin_notifications_table', 9),
(17, '2016_06_01_000001_create_oauth_auth_codes_table', 10),
(18, '2016_06_01_000002_create_oauth_access_tokens_table', 10),
(19, '2016_06_01_000003_create_oauth_refresh_tokens_table', 10),
(20, '2016_06_01_000004_create_oauth_clients_table', 10),
(21, '2016_06_01_000005_create_oauth_personal_access_clients_table', 10),
(22, '2021_05_08_103925_create_sms_gateways_table', 11),
(23, '2019_12_14_000001_create_personal_access_tokens_table', 12),
(24, '2021_05_23_111859_create_email_logs_table', 13),
(25, '2022_02_26_061836_create_forms_table', 14);

-- --------------------------------------------------------

--
-- Table structure for table `notices`
--

CREATE TABLE `notices` (
  `id` int NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notice` varchar(350) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `app` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telegram` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `notices`
--

INSERT INTO `notices` (`id`, `name`, `notice`, `app`, `telegram`, `created_at`, `updated_at`) VALUES
(1, 'Welcome To Central Hoby', 'dd', 'https://drive.google.com/file/d/1_h8ItkuPyHakrapKrQATEwEZS4d4DBSW/view?usp=sharing', 'https://t.me/', '2022-08-30 07:49:35', '2023-10-02 08:26:44');

-- --------------------------------------------------------

--
-- Table structure for table `notification_logs`
--

CREATE TABLE `notification_logs` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL DEFAULT '0',
  `sender` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sent_from` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sent_to` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subject` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message` text COLLATE utf8mb4_unicode_ci,
  `notification_type` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notification_templates`
--

CREATE TABLE `notification_templates` (
  `id` bigint UNSIGNED NOT NULL,
  `act` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subj` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_body` text COLLATE utf8mb4_unicode_ci,
  `sms_body` text COLLATE utf8mb4_unicode_ci,
  `shortcodes` text COLLATE utf8mb4_unicode_ci,
  `email_status` tinyint(1) NOT NULL DEFAULT '1',
  `sms_status` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pages`
--

CREATE TABLE `pages` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tempname` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'template name',
  `secs` text COLLATE utf8mb4_unicode_ci,
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pages`
--

INSERT INTO `pages` (`id`, `name`, `slug`, `tempname`, `secs`, `is_default`, `created_at`, `updated_at`) VALUES
(1, 'HOME', '/', 'templates.basic.', '[\"about\",\"features\",\"plan\",\"counter\",\"faq\",\"testimonial\",\"blog\"]', 1, '2020-07-11 06:23:58', '2022-04-23 08:01:20'),
(4, 'Blog', 'blog', 'templates.basic.', NULL, 1, '2020-10-22 01:14:43', '2020-10-22 01:14:43'),
(5, 'Contact', 'contact', 'templates.basic.', NULL, 1, '2020-10-22 01:14:53', '2020-10-22 01:14:53'),
(19, 'About', 'about-us', 'templates.basic.', '[\"about\",\"testimonial\",\"counter\",\"features\",\"faq\"]', 0, '2022-05-08 03:18:46', '2022-05-08 03:20:06');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `token` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `plans`
--

CREATE TABLE `plans` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(28,8) NOT NULL DEFAULT '0.00000000',
  `daily_limit` int NOT NULL DEFAULT '0',
  `earn` int NOT NULL DEFAULT '0',
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `ref_level` int NOT NULL DEFAULT '0',
  `validity` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `plans`
--

INSERT INTO `plans` (`id`, `name`, `price`, `daily_limit`, `earn`, `status`, `ref_level`, `validity`, `created_at`, `updated_at`) VALUES
(9, 'Test', '500.00000000', 10, 10, 1, 0, 1, '2025-10-27 07:14:35', '2025-10-27 07:14:35'),
(10, 'level 2', '500.00000000', 10, 10, 1, 1, 1, '2025-10-27 07:27:45', '2025-10-27 07:27:45');

-- --------------------------------------------------------

--
-- Table structure for table `ptcs`
--

CREATE TABLE `ptcs` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` tinyint NOT NULL DEFAULT '0',
  `plan_id` int DEFAULT NULL,
  `ads_type` tinyint(1) NOT NULL DEFAULT '0' COMMENT '1 = link | 2 = image | 3 = script',
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ads_body` longtext COLLATE utf8mb4_unicode_ci,
  `amount` decimal(28,8) NOT NULL DEFAULT '0.00000000',
  `duration` int NOT NULL DEFAULT '0',
  `max_show` int NOT NULL DEFAULT '0',
  `showed` int NOT NULL DEFAULT '0',
  `remain` int NOT NULL DEFAULT '0',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '0 = inactive, 1 = active, 2 = pending, 3 = rejected',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ptcs`
--

INSERT INTO `ptcs` (`id`, `user_id`, `plan_id`, `ads_type`, `title`, `ads_body`, `amount`, `duration`, `max_show`, `showed`, `remain`, `status`, `created_at`, `updated_at`) VALUES
(5, 0, 1, 2, 'HOBY 1', '2023/10/03/651b0b24efb2e1696271140.jpg', '35.00000000', 10, 100000000, 3, 99999997, 1, '2023-10-02 22:25:41', '2023-10-03 13:49:46'),
(6, 0, 2, 2, 'HOBY 2', '2023/10/03/651b0b4ef04df1696271182.jpg', '80.00000000', 10, 1000000, 2, 999998, 1, '2023-10-02 22:26:23', '2023-10-03 14:27:50'),
(7, 0, 3, 2, 'HOBY 3', '2023/10/03/651bb437127de1696314423.jpg', '160.00000000', 10, 10000000, 0, 10000000, 1, '2023-10-03 09:57:03', '2023-10-03 09:57:03'),
(8, 0, 4, 2, 'HOBY 4', '2023/10/03/651bb4e1b3e1d1696314593.jpg', '360.00000000', 10, 1000000, 0, 1000000, 1, '2023-10-03 09:59:53', '2023-10-03 09:59:53'),
(9, 0, 5, 2, 'HOBY 5', '2023/10/03/651bb5fb6316e1696314875.jpg', '560.00000000', 10, 1000000, 0, 1000000, 1, '2023-10-03 10:04:35', '2023-10-03 10:04:35'),
(10, 0, 6, 2, 'HOBY 6', '2023/10/03/651bb6ef249c31696315119.jpg', '880.00000000', 10, 10000000, 0, 10000000, 1, '2023-10-03 10:08:39', '2023-10-03 10:08:39'),
(11, 0, 7, 2, 'HOBY 7', '2023/10/03/651bb758f22f71696315224.jpg', '1350.00000000', 10, 1000000, 0, 1000000, 1, '2023-10-03 10:10:25', '2023-10-03 10:10:25'),
(12, 0, 8, 2, 'HOBY 8', '2023/10/03/651bb7a9c24a41696315305.jpg', '1800.00000000', 10, 10000000, 1, 9999999, 1, '2023-10-03 10:11:45', '2023-10-03 17:33:43'),
(13, 0, NULL, 4, 'Test', 'https://www.youtube.com/@lagacyoframa', '10.00000000', 10, 100, 0, 100, 0, '2025-10-27 07:24:47', '2025-10-27 07:24:47'),
(14, 0, NULL, 1, 'Test level 2', 'https://youtu.be/i5m2oR6nynk?si=A259CM2Q8kDkAIGl', '10.00000000', 10, 10000, 0, 10000, 1, '2025-10-27 07:35:35', '2025-10-27 07:37:45'),
(15, 0, 9, 1, 'Watch the video', 'https://youtu.be/i5m2oR6nynk?si=A259CM2Q8kDkAIGl', '10.00000000', 10, 100000, 1, 99999, 1, '2025-10-27 07:39:13', '2025-10-27 07:40:14');

-- --------------------------------------------------------

--
-- Table structure for table `ptc_views`
--

CREATE TABLE `ptc_views` (
  `id` bigint NOT NULL,
  `ptc_id` int DEFAULT '0',
  `user_id` int DEFAULT '0',
  `view_date` datetime DEFAULT NULL,
  `amount` decimal(28,8) DEFAULT '0.00000000',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ptc_views`
--

INSERT INTO `ptc_views` (`id`, `ptc_id`, `user_id`, `view_date`, `amount`, `created_at`, `updated_at`) VALUES
(14, 15, 19, '2025-10-27 13:10:14', '10.00000000', '2025-10-27 07:40:14', '2025-10-27 07:40:14');

-- --------------------------------------------------------

--
-- Table structure for table `referrals`
--

CREATE TABLE `referrals` (
  `id` bigint UNSIGNED NOT NULL,
  `level` int NOT NULL,
  `percent` decimal(11,2) NOT NULL DEFAULT '0.00',
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `commission_type` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `referrals`
--

INSERT INTO `referrals` (`id`, `level`, `percent`, `status`, `commission_type`, `created_at`, `updated_at`) VALUES
(20, 1, '0.10', 0, 'plan_subscribe_commission', '2023-10-02 20:39:11', '2023-10-02 20:39:11'),
(21, 1, '0.10', 0, 'ptc_view_commission', '2023-10-02 20:39:26', '2023-10-02 20:39:26');

-- --------------------------------------------------------

--
-- Table structure for table `support_attachments`
--

CREATE TABLE `support_attachments` (
  `id` bigint UNSIGNED NOT NULL,
  `support_message_id` int UNSIGNED DEFAULT NULL,
  `attachment` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `support_messages`
--

CREATE TABLE `support_messages` (
  `id` bigint UNSIGNED NOT NULL,
  `support_ticket_id` int UNSIGNED NOT NULL DEFAULT '0',
  `admin_id` int UNSIGNED NOT NULL DEFAULT '0',
  `message` longtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `support_tickets`
--

CREATE TABLE `support_tickets` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` int DEFAULT '0',
  `name` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ticket` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subject` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0: Open, 1: Answered, 2: Replied, 3: Closed',
  `priority` tinyint(1) NOT NULL DEFAULT '0' COMMENT '1 = Low, 2 = medium, 3 = heigh',
  `last_reply` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL DEFAULT '0',
  `amount` decimal(28,8) NOT NULL DEFAULT '0.00000000',
  `charge` decimal(28,8) NOT NULL DEFAULT '0.00000000',
  `post_balance` decimal(28,8) NOT NULL DEFAULT '0.00000000',
  `trx_type` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `trx` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `details` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remark` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `user_id`, `amount`, `charge`, `post_balance`, `trx_type`, `trx`, `details`, `remark`, `created_at`, `updated_at`) VALUES
(49, 19, '35.00000000', '0.00000000', '35.00000000', '+', 'B4CF5X7QMZS8', 'Registration Bonus', 'registration_bonus', '2025-10-27 05:33:45', '2025-10-27 05:33:45'),
(50, 19, '1000.00000000', '0.00000000', '1035.00000000', '+', 'MR1C9STS7H84', 'ddd', 'balance_add', '2025-10-27 07:28:55', '2025-10-27 07:28:55'),
(51, 19, '500.00000000', '0.00000000', '535.00000000', '-', '19HMMOC5DVBV', 'Subscribe level 2 Plan', 'subscribe_plan', '2025-10-27 07:29:13', '2025-10-27 07:29:13'),
(52, 19, '500.00000000', '0.00000000', '35.00000000', '-', 'VQ9FK3FAMWYZ', 'Subscribe Test Plan', 'subscribe_plan', '2025-10-27 07:38:32', '2025-10-27 07:38:32'),
(53, 19, '10.00000000', '0.00000000', '45.00000000', '+', 'ACJ4VXAR6NEZ', 'Earn amount from ads', 'ptc_earn', '2025-10-27 07:40:14', '2025-10-27 07:40:14');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `plan_id` int NOT NULL DEFAULT '0',
  `ref_by` int UNSIGNED NOT NULL DEFAULT '0',
  `daily_limit` int NOT NULL DEFAULT '0',
  `firstname` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lastname` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `username` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `country_code` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mobile` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `balance` decimal(28,8) NOT NULL DEFAULT '0.00000000',
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci COMMENT 'contains full address',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '0: banned, 1: active',
  `kyc_data` text COLLATE utf8mb4_unicode_ci,
  `kv` tinyint(1) NOT NULL DEFAULT '1' COMMENT '0: KYC Unverified, 2: KYC pending, 1: KYC verified',
  `ev` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0: email unverified, 1: email verified',
  `sv` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0: mobile unverified, 1: mobile verified',
  `reg_step` tinyint(1) NOT NULL DEFAULT '1',
  `ver_code` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'stores verification code',
  `ver_code_send_at` datetime DEFAULT NULL COMMENT 'verification send time',
  `ts` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0: 2fa off, 1: 2fa on',
  `tv` tinyint(1) NOT NULL DEFAULT '1' COMMENT '0: 2fa unverified, 1: 2fa verified',
  `tsc` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ban_reason` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `expire_date` datetime DEFAULT NULL,
  `remember_token` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `plan_id`, `ref_by`, `daily_limit`, `firstname`, `lastname`, `username`, `email`, `country_code`, `mobile`, `balance`, `password`, `image`, `address`, `status`, `kyc_data`, `kv`, `ev`, `sv`, `reg_step`, `ver_code`, `ver_code_send_at`, `ts`, `tv`, `tsc`, `ban_reason`, `expire_date`, `remember_token`, `created_at`, `updated_at`) VALUES
(19, 9, 0, 10, NULL, NULL, 'Ram333', 'ramlalsal@gmail.com', NULL, NULL, '45.00000000', '$2y$10$SlW1AKcKA2UlHJiHXSsWreIqUXfixekm6LZ2BWrmadyQ9eobGZdqe', NULL, NULL, 1, NULL, 1, 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, '2025-10-28 13:08:32', NULL, '2025-10-27 05:33:45', '2025-10-27 07:40:14');

-- --------------------------------------------------------

--
-- Table structure for table `user_logins`
--

CREATE TABLE `user_logins` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL DEFAULT '0',
  `user_ip` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country_code` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `longitude` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `latitude` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `browser` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `os` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_logins`
--

INSERT INTO `user_logins` (`id`, `user_id`, `user_ip`, `city`, `country`, `country_code`, `longitude`, `latitude`, `browser`, `os`, `created_at`, `updated_at`) VALUES
(93, 19, '127.0.0.1', '', '', '', '', '', 'Chrome', 'Windows 10', '2025-10-27 05:33:45', '2025-10-27 05:33:45'),
(94, 19, '127.0.0.1', '', '', '', '', '', 'Chrome', 'Windows 10', '2025-10-27 07:07:56', '2025-10-27 07:07:56');

-- --------------------------------------------------------

--
-- Table structure for table `withdrawals`
--

CREATE TABLE `withdrawals` (
  `id` bigint UNSIGNED NOT NULL,
  `method_id` int UNSIGNED NOT NULL DEFAULT '0',
  `user_id` int NOT NULL,
  `amount` decimal(28,8) NOT NULL DEFAULT '0.00000000',
  `currency` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rate` decimal(28,8) NOT NULL DEFAULT '0.00000000',
  `charge` decimal(28,8) NOT NULL DEFAULT '0.00000000',
  `trx` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `final_amount` decimal(28,8) NOT NULL DEFAULT '0.00000000',
  `after_charge` decimal(28,8) NOT NULL DEFAULT '0.00000000',
  `withdraw_information` text COLLATE utf8mb4_unicode_ci,
  `status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '1=>success, 2=>pending, 3=>cancel,  ',
  `admin_feedback` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `withdraw_methods`
--

CREATE TABLE `withdraw_methods` (
  `id` bigint UNSIGNED NOT NULL,
  `form_id` int UNSIGNED NOT NULL DEFAULT '0',
  `plan_id` int DEFAULT NULL,
  `name` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `min_limit` decimal(28,8) DEFAULT '0.00000000',
  `max_limit` decimal(28,8) NOT NULL DEFAULT '0.00000000',
  `fixed_charge` decimal(28,8) DEFAULT '0.00000000',
  `rate` decimal(28,8) DEFAULT '0.00000000',
  `percent_charge` decimal(5,2) DEFAULT NULL,
  `currency` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`,`username`);

--
-- Indexes for table `admin_notifications`
--
ALTER TABLE `admin_notifications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `admin_password_resets`
--
ALTER TABLE `admin_password_resets`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `commission_logs`
--
ALTER TABLE `commission_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `deposits`
--
ALTER TABLE `deposits`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `extensions`
--
ALTER TABLE `extensions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `forms`
--
ALTER TABLE `forms`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `frontends`
--
ALTER TABLE `frontends`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `gateways`
--
ALTER TABLE `gateways`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `gateway_currencies`
--
ALTER TABLE `gateway_currencies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `general_settings`
--
ALTER TABLE `general_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `languages`
--
ALTER TABLE `languages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notices`
--
ALTER TABLE `notices`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notification_logs`
--
ALTER TABLE `notification_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notification_templates`
--
ALTER TABLE `notification_templates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pages`
--
ALTER TABLE `pages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `plans`
--
ALTER TABLE `plans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ptcs`
--
ALTER TABLE `ptcs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ptc_views`
--
ALTER TABLE `ptc_views`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `referrals`
--
ALTER TABLE `referrals`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `support_attachments`
--
ALTER TABLE `support_attachments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `support_messages`
--
ALTER TABLE `support_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `support_tickets`
--
ALTER TABLE `support_tickets`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`,`email`);

--
-- Indexes for table `user_logins`
--
ALTER TABLE `user_logins`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `withdrawals`
--
ALTER TABLE `withdrawals`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `withdraw_methods`
--
ALTER TABLE `withdraw_methods`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `admin_notifications`
--
ALTER TABLE `admin_notifications`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=154;

--
-- AUTO_INCREMENT for table `admin_password_resets`
--
ALTER TABLE `admin_password_resets`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `commission_logs`
--
ALTER TABLE `commission_logs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `deposits`
--
ALTER TABLE `deposits`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=78;

--
-- AUTO_INCREMENT for table `extensions`
--
ALTER TABLE `extensions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `forms`
--
ALTER TABLE `forms`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `frontends`
--
ALTER TABLE `frontends`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=92;

--
-- AUTO_INCREMENT for table `gateways`
--
ALTER TABLE `gateways`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `gateway_currencies`
--
ALTER TABLE `gateway_currencies`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `general_settings`
--
ALTER TABLE `general_settings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `languages`
--
ALTER TABLE `languages`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `notices`
--
ALTER TABLE `notices`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `notification_logs`
--
ALTER TABLE `notification_logs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notification_templates`
--
ALTER TABLE `notification_templates`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pages`
--
ALTER TABLE `pages`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `plans`
--
ALTER TABLE `plans`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `ptcs`
--
ALTER TABLE `ptcs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `ptc_views`
--
ALTER TABLE `ptc_views`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `referrals`
--
ALTER TABLE `referrals`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `support_attachments`
--
ALTER TABLE `support_attachments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `support_messages`
--
ALTER TABLE `support_messages`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `support_tickets`
--
ALTER TABLE `support_tickets`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `user_logins`
--
ALTER TABLE `user_logins`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=95;

--
-- AUTO_INCREMENT for table `withdrawals`
--
ALTER TABLE `withdrawals`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `withdraw_methods`
--
ALTER TABLE `withdraw_methods`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
