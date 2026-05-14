-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: May 14, 2026 at 12:41 AM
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
-- Database: `spk-api`
--

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2026_04_28_161616_create_smartphones_table', 1),
(6, '2026_05_13_000000_change_harga_column_type_on_smartphones_table', 2),
(7, '2026_05_13_033609_create_vikor_results_table', 3),
(8, '2026_05_13_040921_create_wp_results_table', 4);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `smartphones`
--

CREATE TABLE `smartphones` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_hp` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `harga` decimal(15,2) NOT NULL,
  `ram` double(8,2) NOT NULL,
  `kamera` double(8,2) NOT NULL,
  `baterai` double(8,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `smartphones`
--

INSERT INTO `smartphones` (`id`, `nama_hp`, `harga`, `ram`, `kamera`, `baterai`, `created_at`, `updated_at`) VALUES
(1, 'Apple 15 Pro', '19000000.00', 16.00, 62.00, 5500.00, '2026-04-28 08:34:50', '2026-05-12 19:33:14'),
(2, 'Samsung A54', '5500000.00', 8.00, 50.00, 5000.00, '2026-04-28 08:42:09', '2026-05-12 19:34:06'),
(4, 'iPhone 11', '7000000.00', 8.00, 20.00, 3110.00, '2026-04-28 08:42:30', '2026-05-12 19:34:22'),
(12, 'Samsung S30', '1750000.00', 16.00, 90.00, 7500.00, '2026-05-12 18:33:55', '2026-05-12 20:23:15'),
(14, 'Infinix', '3500000.00', 8.00, 60.00, 5500.00, '2026-05-12 19:21:15', '2026-05-12 19:31:14'),
(15, 'Oppo 15 Pro', '5750000.00', 16.00, 72.00, 6500.00, '2026-05-12 22:03:56', '2026-05-12 22:03:56');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vikor_results`
--

CREATE TABLE `vikor_results` (
  `id` bigint UNSIGNED NOT NULL,
  `smartphone_id` bigint UNSIGNED NOT NULL,
  `nilai_s` double NOT NULL,
  `nilai_r` double NOT NULL,
  `nilai_q` double NOT NULL,
  `ranking` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `vikor_results`
--

INSERT INTO `vikor_results` (`id`, `smartphone_id`, `nilai_s`, `nilai_r`, `nilai_q`, `ranking`, `created_at`, `updated_at`) VALUES
(1, 12, 0, 0, 0, 1, '2026-05-12 22:04:01', NULL),
(2, 15, 0.17835075953725, 0.092753623188406, 0.23949827806252, 2, '2026-05-12 22:04:01', NULL),
(3, 14, 0.44463112569976, 0.25, 0.62052758708116, 3, '2026-05-12 22:04:01', NULL),
(4, 2, 0.53666364832553, 0.25, 0.68428505757491, 4, '2026-05-12 22:04:01', NULL),
(5, 4, 0.72173913043478, 0.25, 0.8125, 5, '2026-05-12 22:04:01', NULL),
(6, 1, 0.54833712984055, 0.4, 0.87987210802207, 6, '2026-05-12 22:04:01', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `wp_results`
--

CREATE TABLE `wp_results` (
  `id` bigint UNSIGNED NOT NULL,
  `smartphone_id` bigint UNSIGNED NOT NULL,
  `nilai_s` double NOT NULL,
  `nilai_v` double NOT NULL,
  `ranking` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `wp_results`
--

INSERT INTO `wp_results` (`id`, `smartphone_id`, `nilai_s`, `nilai_v`, `ranking`, `created_at`, `updated_at`) VALUES
(1, 12, 0.059692871038448, 0.30844022171777, 1, '2026-05-12 22:04:08', NULL),
(2, 15, 0.034718932266227, 0.17939688575378, 2, '2026-05-12 22:04:08', NULL),
(3, 14, 0.033483429408971, 0.17301289435589, 3, '2026-05-12 22:04:08', NULL),
(4, 2, 0.026562376150891, 0.13725098235022, 4, '2026-05-12 22:04:08', NULL),
(5, 1, 0.020373296074447, 0.10527126353626, 5, '2026-05-12 22:04:08', NULL),
(6, 4, 0.018700505154046, 0.096627752286087, 6, '2026-05-12 22:04:08', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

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
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `smartphones`
--
ALTER TABLE `smartphones`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `vikor_results`
--
ALTER TABLE `vikor_results`
  ADD PRIMARY KEY (`id`),
  ADD KEY `vikor_results_smartphone_id_foreign` (`smartphone_id`);

--
-- Indexes for table `wp_results`
--
ALTER TABLE `wp_results`
  ADD PRIMARY KEY (`id`),
  ADD KEY `wp_results_smartphone_id_foreign` (`smartphone_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `smartphones`
--
ALTER TABLE `smartphones`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `vikor_results`
--
ALTER TABLE `vikor_results`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `wp_results`
--
ALTER TABLE `wp_results`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `vikor_results`
--
ALTER TABLE `vikor_results`
  ADD CONSTRAINT `vikor_results_smartphone_id_foreign` FOREIGN KEY (`smartphone_id`) REFERENCES `smartphones` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `wp_results`
--
ALTER TABLE `wp_results`
  ADD CONSTRAINT `wp_results_smartphone_id_foreign` FOREIGN KEY (`smartphone_id`) REFERENCES `smartphones` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
