-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: MySQL-8.4:3306
-- Generation Time: Dec 24, 2026 at 10:43 AM
-- Server version: 8.4.8
-- PHP Version: 8.2.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `laravel_eshop`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-eshop-cache-c1dfd96eea8cc2b62785275bca38ac261256e278', 'i:2;', 1797148199),
('laravel-eshop-cache-c1dfd96eea8cc2b62785275bca38ac261256e278:timer', 'i:1797148199;', 1797148199),
('laravel-eshop-cache-categories_data', 's:1926:\"<li  wire:key=\"1\">\r\n           <a class=\"dropdown-item\" wire:current=\"active\" wire:navigate\r\n           href=\"https://laravel-eshop.loc/category/shoes\">Shoes</a>\r\n   </li>\r\n\r\n<li  wire:key=\"2\">\r\n           <a class=\"dropdown-item\" wire:current=\"active\" wire:navigate\r\n           href=\"https://laravel-eshop.loc/category/jeans\">Jeans</a>\r\n   </li>\r\n\r\n<li  class=\"nav-item dropend\"  wire:key=\"3\">\r\n           <a class=\"dropdown-item dropdown-toggle\" href=\"#\"  wire:navigate data-bs-toggle=\"dropdown\"\r\n           data-bs-auto-close=\"outside\">Sportswear</a>\r\n        <ul class=\"dropdown-menu dropdown-menu-end\">\r\n           <li  wire:key=\"6\">\r\n           <a class=\"dropdown-item\" wire:current=\"active\" wire:navigate\r\n           href=\"https://laravel-eshop.loc/category/mens-sportswear\">Men&#039;s Sportswear</a>\r\n   </li>\r\n\r\n<li  wire:key=\"7\">\r\n           <a class=\"dropdown-item\" wire:current=\"active\" wire:navigate\r\n           href=\"https://laravel-eshop.loc/category/womens-sportswear\">Women&#039;s Sportswear</a>\r\n   </li>\r\n\r\n<li  wire:key=\"8\">\r\n           <a class=\"dropdown-item\" wire:current=\"active\" wire:navigate\r\n           href=\"https://laravel-eshop.loc/category/babys-sportswear\">Baby&#039;s Sportswear</a>\r\n   </li>\r\n\r\n\r\n        </ul>\r\n  </li>\r\n\r\n<li  class=\"nav-item dropend\"  wire:key=\"4\">\r\n           <a class=\"dropdown-item dropdown-toggle\" href=\"#\"  wire:navigate data-bs-toggle=\"dropdown\"\r\n           data-bs-auto-close=\"outside\">Coat</a>\r\n        <ul class=\"dropdown-menu dropdown-menu-end\">\r\n           <li  wire:key=\"5\">\r\n           <a class=\"dropdown-item\" wire:current=\"active\" wire:navigate\r\n           href=\"https://laravel-eshop.loc/category/shirts\">Shirts</a>\r\n   </li>\r\n\r\n\r\n        </ul>\r\n  </li>\r\n\r\n<li  wire:key=\"32\">\r\n           <a class=\"dropdown-item\" wire:current=\"active\" wire:navigate\r\n           href=\"https://laravel-eshop.loc/category/new-test-category\">new test category</a>\r\n   </li>\r\n\r\n\";', 1798169409);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_id` bigint UNSIGNED NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `title`, `slug`, `parent_id`, `created_at`, `updated_at`) VALUES
(1, 'Shoes', 'shoes', 0, '2026-11-22 00:22:12', '2026-11-22 00:22:12'),
(2, 'Jeans', 'jeans', 0, '2026-11-22 00:22:12', '2026-11-22 00:22:12'),
(3, 'Sportswear', 'sportswear', 0, '2026-11-22 00:22:12', '2026-11-22 00:22:12'),
(4, 'Coat', 'coat', 0, '2026-11-22 00:22:12', '2026-11-22 00:22:12'),
(5, 'Shirts', 'shirts', 4, '2026-11-22 00:22:12', '2026-11-25 10:00:44'),
(6, 'Men\'s Sportswear', 'mens-sportswear', 3, '2026-11-22 00:22:12', '2026-11-22 00:22:12'),
(7, 'Women\'s Sportswear', 'womens-sportswear', 3, '2026-11-22 00:22:12', '2026-11-22 00:22:12'),
(8, 'Baby\'s Sportswear', 'babys-sportswear', 3, '2026-11-22 00:22:12', '2026-11-22 00:22:12'),
(32, 'new test category', 'new-test-category', 0, '2026-12-15 10:12:46', '2026-12-15 10:12:46');

-- --------------------------------------------------------

--
-- Table structure for table `category_filters`
--

CREATE TABLE `category_filters` (
  `category_id` bigint UNSIGNED NOT NULL,
  `filter_group_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `category_filters`
--

INSERT INTO `category_filters` (`category_id`, `filter_group_id`) VALUES
(1, 1),
(2, 1),
(4, 1),
(6, 1),
(32, 1),
(2, 2),
(4, 2),
(6, 2),
(1, 3);

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `filters`
--

CREATE TABLE `filters` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `filter_group_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `filters`
--

INSERT INTO `filters` (`id`, `title`, `filter_group_id`, `created_at`, `updated_at`) VALUES
(1, 'Black', 1, NULL, NULL),
(2, 'White', 1, NULL, NULL),
(3, 'Red', 1, NULL, NULL),
(4, 'Yellow', 1, NULL, NULL),
(5, 'XS', 2, NULL, NULL),
(6, 'S', 2, NULL, NULL),
(7, 'M', 2, NULL, NULL),
(8, 'L', 2, NULL, NULL),
(9, 'XL', 2, NULL, NULL),
(10, '37', 3, NULL, NULL),
(11, '38', 3, NULL, NULL),
(12, '39', 3, NULL, NULL),
(13, '40', 3, NULL, NULL),
(14, '41', 3, NULL, NULL),
(15, '42', 3, NULL, NULL),
(16, '43', 3, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `filter_groups`
--

CREATE TABLE `filter_groups` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `filter_groups`
--

INSERT INTO `filter_groups` (`id`, `title`, `created_at`, `updated_at`) VALUES
(1, 'Color', NULL, NULL),
(2, 'Clothing size', NULL, NULL),
(3, 'Shoes size', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `filter_products`
--

CREATE TABLE `filter_products` (
  `filter_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `filter_group_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `filter_products`
--

INSERT INTO `filter_products` (`filter_id`, `product_id`, `filter_group_id`) VALUES
(1, 1, 1),
(1, 2, 1),
(1, 4, 1),
(1, 6, 1),
(1, 7, 1),
(1, 9, 1),
(1, 10, 1),
(1, 11, 1),
(1, 12, 1),
(1, 14, 1),
(1, 21, 1),
(1, 22, 1),
(1, 24, 1),
(1, 108, 1),
(1, 110, 1),
(1, 111, 1),
(1, 114, 1),
(1, 121, 1),
(2, 5, 1),
(2, 8, 1),
(2, 15, 1),
(2, 18, 1),
(2, 25, 1),
(2, 28, 1),
(2, 108, 1),
(2, 110, 1),
(2, 111, 1),
(2, 114, 1),
(3, 109, 1),
(5, 11, 2),
(5, 21, 2),
(5, 109, 2),
(5, 121, 2),
(6, 12, 2),
(6, 22, 2),
(6, 109, 2),
(6, 110, 2),
(8, 14, 2),
(8, 24, 2),
(9, 15, 2),
(9, 25, 2),
(10, 1, 3),
(10, 2, 3),
(10, 4, 3),
(11, 2, 3),
(15, 5, 3);

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `media`
--

CREATE TABLE `media` (
  `id` bigint UNSIGNED NOT NULL,
  `path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `media`
--

INSERT INTO `media` (`id`, `path`, `created_at`, `updated_at`) VALUES
(1, 'uploads/2026/12/13/DbYzsPmXzv9OqiNgsSHlsGggs1wvjljOLVn74TvX.jpg', '2026-12-13 00:03:11', '2026-12-13 00:03:11'),
(2, 'uploads/2026/12/13/iUeaZWWcuaF9c4zkeJM7d2y3yV1lBSt6i4Jo4HMf.jpg', '2026-12-13 00:07:27', '2026-12-13 00:07:27'),
(3, 'uploads/2026/12/13/B8J3cWboxmj83FCnLtPjjSnEZU7jLeKCnURfWKnp.jpg', '2026-12-13 00:07:39', '2026-12-13 00:07:39'),
(4, 'uploads/2026/12/13/VEqvw6zp59WqXhI2IomBjkJzhtmCdj2fMqopf8mo.jpg', '2026-12-13 00:08:27', '2026-12-13 00:08:27'),
(5, 'uploads/2026/12/13/KlQvbEqqrgEmshntQb82oE5KZgIuisdPDaHQHntq.jpg', '2026-12-13 00:08:40', '2026-12-13 00:08:40'),
(6, 'uploads/2026/12/13/1xppMyrOa7LZT0J6U9Jszjk4c7EaKeZ3AHNnbaSI.png', '2026-12-13 00:23:21', '2026-12-13 00:23:21'),
(7, 'uploads/2026/12/13/27i3eY8NwkrWiesVk5PpJ1ihpCzGfkv3aUACCP78.png', '2026-12-13 00:23:29', '2026-12-13 00:23:29'),
(8, 'uploads/2026/12/13/42WTjoPt6DKmHhyRO3DnD0uYFI5PokxffY56PH9h.jpg', '2026-12-13 00:23:37', '2026-12-13 00:23:37'),
(9, 'uploads/2026/12/13/C3bWCywuosuHPQbdMcbNbjtSc3H9YxdJ2YDOxbf1.png', '2026-12-13 01:24:15', '2026-12-13 01:24:15'),
(10, 'uploads/2026/12/13/WCBb782PvIEIQtpSkXep3gUzg4qgDeVverMSH6xa.png', '2026-12-13 01:24:57', '2026-12-13 01:24:57'),
(11, 'uploads/2026/12/13/TqGPULON6E3m18M0mIV0Bom3HGkBsynzoMBUwHJx.png', '2026-12-13 01:47:08', '2026-12-13 01:47:08'),
(12, 'uploads/2026/12/13/hAu4UXuQ22uxBUEFl0tNh4WqHvH78O9edOr620aY.jpg', '2026-12-13 01:47:16', '2026-12-13 01:47:16'),
(13, 'uploads/2026/12/13/sMsvXAkaSK1FS1rkVa5rDAabgOw718GRRBpwlvYW.png', '2026-12-13 01:47:42', '2026-12-13 01:47:42');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_10_03_155236_create_categories_table', 1),
(5, '2026_10_03_155248_create_products_table', 1),
(6, '2026_10_25_032640_create_filter_groups_table', 1),
(7, '2026_10_25_032644_create_filters_table', 1),
(8, '2026_10_25_032904_create_category_filters_table', 1),
(9, '2026_10_25_033007_create_filter_products_table', 1),
(10, '2026_11_07_122405_create_orders_table', 2),
(11, '2026_11_07_122433_create_order_products_table', 2),
(12, '2026_12_13_053054_create_media_table', 3);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `total` bigint UNSIGNED NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `name`, `email`, `note`, `total`, `status`, `created_at`, `updated_at`) VALUES
(18, NULL, 'Giacomo Cox', 'zugumi@mailinator.com', 'Eius culpa ipsa to', 1035, 0, '2026-11-08 00:20:40', '2026-11-08 00:20:40'),
(19, NULL, 'Kevin Mcdonald', 'kusorajacu@mailinator.com', 'Dolorem culpa in al', 1035, 0, '2026-11-08 00:20:59', '2026-11-08 00:20:59'),
(20, NULL, 'Blaine Wiley', 'ludasym@mailinator.com', 'Voluptas sunt incidi', 1035, 0, '2026-11-08 00:29:05', '2026-11-08 00:29:05'),
(40, NULL, 'Xena Williamson', 'saniw@mailinator.com', 'Sapiente quo ad dolo', 975, 0, '2026-11-08 04:27:42', '2026-11-08 04:27:42'),
(41, NULL, 'Reagan Avila', 'xopojirabe@mailinator.com', 'zzzzzzzzzzzzz', 1420, 0, '2026-11-08 04:28:17', '2026-11-08 04:28:17'),
(42, NULL, 'Shafira Moss', 'jeticu@mailinator.com', 'xxxxxxxxxxx', 1420, 0, '2026-11-08 04:30:55', '2026-11-08 04:30:55'),
(47, NULL, 'Giselle Tucker', 'didupawe@mailinator.com', 'Praesentium deleniti', 2410, 0, '2026-11-09 04:33:39', '2026-11-09 04:33:39'),
(48, NULL, 'Meredith Lyons', 'danko21284-84@mail.ru', 'ccccccccc', 2769, 0, '2026-11-09 04:35:50', '2026-11-09 04:35:50'),
(62, 6, 'daniyar', 'sdaniyar.8-4@mail.ru', NULL, 1035, 0, '2026-11-09 18:54:44', '2026-11-09 18:54:44'),
(63, 6, 'daniyar', 'sdaniyar.8-4@mail.ru', 'xxx', 1420, 0, '2026-11-10 10:18:04', '2026-11-10 10:18:04'),
(64, 6, 'daniyar', 'sdaniyar.8-4@mail.ru', NULL, 978, 0, '2026-11-10 10:18:54', '2026-11-10 10:18:54'),
(65, 6, 'daniyar', 'sdaniyar.8-4@mail.ru', NULL, 3596, 0, '2026-11-10 10:19:44', '2026-11-10 10:19:44'),
(66, 6, 'daniyar', 'sdaniyar.8-4@mail.ru', '1', 1035, 0, '2026-11-11 06:39:52', '2026-12-17 00:09:56'),
(67, 6, 'daniyar', 'sdaniyar.8-4@mail.ru', NULL, 897, 0, '2026-11-11 06:40:34', '2026-11-11 06:40:34'),
(68, 6, 'daniyar', 'sdaniyar.8-4@mail.ru', '2', 880, 0, '2026-11-11 06:41:04', '2026-11-11 06:41:04'),
(69, 6, 'daniyar', 'sdaniyar.8-4@mail.ru', '3', 1342, 0, '2026-11-11 06:41:34', '2026-11-11 06:41:34'),
(70, 6, 'daniyar', 'sdaniyar.8-4@mail.ru', '4', 646, 0, '2026-11-11 06:42:00', '2026-11-11 06:42:00'),
(71, 6, 'daniyar', 'sdaniyar.8-4@mail.ru', '5', 927, 0, '2026-11-11 06:42:24', '2026-11-11 06:42:24'),
(72, 6, 'daniyar', 'sdaniyar.8-4@mail.ru', '6', 630, 0, '2026-11-11 06:43:49', '2026-11-11 06:43:49'),
(73, 6, 'daniyar', 'sdaniyar.8-4@mail.ru', '11', 430, 0, '2026-11-11 06:46:50', '2026-11-11 06:46:50'),
(74, 6, 'daniyar', 'sdaniyar.8-4@mail.ru', NULL, 990, 0, '2026-11-11 06:53:47', '2026-11-11 06:53:47'),
(75, 6, 'daniyar', 'sdaniyar.8-4@mail.ru', 'kkkk', 1836, 0, '2026-11-11 06:54:05', '2026-11-11 06:54:05'),
(76, 6, 'daniyar', 'sdaniyar.8-4@mail.ru', NULL, 545, 0, '2026-11-11 06:54:50', '2026-11-11 06:54:50'),
(77, 6, 'daniyar', 'sdaniyar.8-4@mail.ru', NULL, 653, 0, '2026-11-11 06:55:05', '2026-11-11 06:55:05'),
(78, 6, 'daniyar', 'sdaniyar.8-4@mail.ru', NULL, 405, 0, '2026-11-11 07:16:38', '2026-11-11 07:16:38'),
(79, 6, 'daniyar', 'sdaniyar.8-4@mail.ru', 'super stars', 6270, 0, '2026-11-14 19:32:39', '2026-11-14 19:32:39'),
(80, 6, 'daniyar', 'sdaniyar.8-4@mail.ru', NULL, 990, 0, '2026-11-14 19:34:58', '2026-11-14 19:34:58'),
(88, 6, 'daniyar', 'admin.84@mail.ru', 'test 111', 1032, 0, '2026-12-20 00:02:41', '2026-12-20 00:02:41'),
(89, 6, 'daniyar', 'admin.84@mail.ru', 'test !', 1548, 0, '2026-12-20 00:03:37', '2026-12-20 00:03:37'),
(90, 6, 'daniyar', 'admin.84@mail.ru', 'xxxx', 2492, 1, '2026-12-20 00:05:43', '2026-12-20 00:09:32'),
(92, NULL, 'Garrison Reese', 'fylotuk@mailinator.com', NULL, 1692, 0, '2026-12-20 04:13:40', '2026-12-20 04:15:34');

-- --------------------------------------------------------

--
-- Table structure for table `order_products`
--

CREATE TABLE `order_products` (
  `id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` int UNSIGNED NOT NULL,
  `quantity` int UNSIGNED NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_products`
--

INSERT INTO `order_products` (`id`, `order_id`, `product_id`, `title`, `price`, `quantity`, `image`, `slug`, `created_at`, `updated_at`) VALUES
(11, 18, 10, 'Excepturi qui eos voluptatem.', 978, 1, 'assets/img/products/3.jpg', 'excepturi-qui-eos-voluptatem', '2026-11-08 00:20:40', '2026-11-08 00:20:40'),
(12, 18, 9, 'Dicta dolorem ad dolorem.', 57, 1, 'assets/img/products/7.jpg', 'dicta-dolorem-ad-dolorem', '2026-11-08 00:20:40', '2026-11-08 00:20:40'),
(13, 19, 10, 'Excepturi qui eos voluptatem.', 978, 1, 'assets/img/products/3.jpg', 'excepturi-qui-eos-voluptatem', '2026-11-08 00:20:59', '2026-11-08 00:20:59'),
(14, 19, 9, 'Dicta dolorem ad dolorem.', 57, 1, 'assets/img/products/7.jpg', 'dicta-dolorem-ad-dolorem', '2026-11-08 00:20:59', '2026-11-08 00:20:59'),
(15, 20, 10, 'Excepturi qui eos voluptatem.', 978, 1, 'assets/img/products/3.jpg', 'excepturi-qui-eos-voluptatem', '2026-11-08 00:29:05', '2026-11-08 00:29:05'),
(16, 20, 9, 'Dicta dolorem ad dolorem.', 57, 1, 'assets/img/products/7.jpg', 'dicta-dolorem-ad-dolorem', '2026-11-08 00:29:05', '2026-11-08 00:29:05'),
(53, 40, 19, 'Et quo illo.', 430, 1, 'assets/img/products/8.jpg', 'et-quo-illo', '2026-11-08 04:27:42', '2026-11-08 04:27:42'),
(54, 40, 18, 'Quos alias voluptatum sit.', 545, 1, 'assets/img/products/5.jpg', 'quos-alias-voluptatum-sit', '2026-11-08 04:27:42', '2026-11-08 04:27:42'),
(55, 41, 20, 'Veritatis rerum omnis.', 990, 1, 'assets/img/products/2.jpg', 'veritatis-rerum-omnis', '2026-11-08 04:28:17', '2026-11-08 04:28:17'),
(56, 41, 19, 'Et quo illo.', 430, 1, 'assets/img/products/8.jpg', 'et-quo-illo', '2026-11-08 04:28:17', '2026-11-08 04:28:17'),
(57, 42, 20, 'Veritatis rerum omnis.', 990, 1, 'assets/img/products/2.jpg', 'veritatis-rerum-omnis', '2026-11-08 04:30:55', '2026-11-08 04:30:55'),
(58, 42, 19, 'Et quo illo.', 430, 1, 'assets/img/products/8.jpg', 'et-quo-illo', '2026-11-08 04:30:55', '2026-11-08 04:30:55'),
(68, 47, 20, 'Veritatis rerum omnis.', 990, 2, 'assets/img/products/2.jpg', 'veritatis-rerum-omnis', '2026-11-09 04:33:40', '2026-11-09 04:33:40'),
(69, 47, 19, 'Et quo illo.', 430, 1, 'assets/img/products/8.jpg', 'et-quo-illo', '2026-11-09 04:33:40', '2026-11-09 04:33:40'),
(70, 48, 59, 'Sed rerum.', 712, 1, 'assets/img/products/3.jpg', 'sed-rerum', '2026-11-09 04:35:50', '2026-11-09 04:35:50'),
(71, 48, 60, 'Deleniti perferendis nulla.', 630, 2, 'assets/img/products/8.jpg', 'deleniti-perferendis-nulla', '2026-11-09 04:35:50', '2026-11-09 04:35:50'),
(72, 48, 58, 'Harum ipsam magnam.', 797, 1, 'assets/img/products/2.jpg', 'harum-ipsam-magnam', '2026-11-09 04:35:50', '2026-11-09 04:35:50'),
(100, 62, 10, 'Excepturi qui eos voluptatem.', 978, 1, 'assets/img/products/3.jpg', 'excepturi-qui-eos-voluptatem', '2026-11-09 18:54:44', '2026-11-09 18:54:44'),
(101, 62, 9, 'Dicta dolorem ad dolorem.', 57, 1, 'assets/img/products/7.jpg', 'dicta-dolorem-ad-dolorem', '2026-11-09 18:54:44', '2026-11-09 18:54:44'),
(102, 63, 20, 'Veritatis rerum omnis.', 990, 1, 'assets/img/products/2.jpg', 'veritatis-rerum-omnis', '2026-11-10 10:18:04', '2026-11-10 10:18:04'),
(103, 63, 19, 'Et quo illo.', 430, 1, 'assets/img/products/8.jpg', 'et-quo-illo', '2026-11-10 10:18:04', '2026-11-10 10:18:04'),
(104, 64, 10, 'Excepturi qui eos voluptatem.', 978, 1, 'assets/img/products/3.jpg', 'excepturi-qui-eos-voluptatem', '2026-11-10 10:18:54', '2026-11-10 10:18:54'),
(105, 65, 39, 'Corrupti quis nihil.', 880, 3, 'assets/img/products/3.jpg', 'corrupti-quis-nihil', '2026-11-10 10:19:44', '2026-11-10 10:19:44'),
(106, 65, 38, 'In eius at expedita.', 956, 1, 'assets/img/products/1.jpg', 'in-eius-at-expedita', '2026-11-10 10:19:44', '2026-11-10 10:19:44'),
(107, 66, 10, 'Excepturi qui eos voluptatem.', 978, 1, 'assets/img/products/3.jpg', 'excepturi-qui-eos-voluptatem', '2026-11-11 06:39:53', '2026-11-11 06:39:53'),
(108, 66, 9, 'Dicta dolorem ad dolorem.', 57, 1, 'assets/img/products/7.jpg', 'dicta-dolorem-ad-dolorem', '2026-11-11 06:39:53', '2026-11-11 06:39:53'),
(109, 67, 1, 'Et tenetur odio.', 897, 1, 'assets/img/products/8.jpg', 'et-tenetur-odio', '2026-11-11 06:40:34', '2026-11-11 06:40:34'),
(110, 68, 39, 'Corrupti quis nihil.', 880, 1, 'assets/img/products/3.jpg', 'corrupti-quis-nihil', '2026-11-11 06:41:04', '2026-11-11 06:41:04'),
(111, 69, 59, 'Sed rerum.', 712, 1, 'assets/img/products/3.jpg', 'sed-rerum', '2026-11-11 06:41:34', '2026-11-11 06:41:34'),
(112, 69, 60, 'Deleniti perferendis nulla.', 630, 1, 'assets/img/products/8.jpg', 'deleniti-perferendis-nulla', '2026-11-11 06:41:34', '2026-11-11 06:41:34'),
(113, 70, 49, 'Quis sed quaerat.', 646, 1, 'assets/img/products/1.jpg', 'quis-sed-quaerat', '2026-11-11 06:42:00', '2026-11-11 06:42:00'),
(114, 71, 48, 'Aut qui aut vitae dolores.', 927, 1, 'assets/img/products/7.jpg', 'aut-qui-aut-vitae-dolores', '2026-11-11 06:42:24', '2026-11-11 06:42:24'),
(115, 72, 60, 'Deleniti perferendis nulla.', 630, 1, 'assets/img/products/8.jpg', 'deleniti-perferendis-nulla', '2026-11-11 06:43:49', '2026-11-11 06:43:49'),
(116, 73, 19, 'Et quo illo.', 430, 1, 'assets/img/products/8.jpg', 'et-quo-illo', '2026-11-11 06:46:50', '2026-11-11 06:46:50'),
(117, 74, 20, 'Veritatis rerum omnis.', 990, 1, 'assets/img/products/2.jpg', 'veritatis-rerum-omnis', '2026-11-11 06:53:47', '2026-11-11 06:53:47'),
(118, 75, 39, 'Corrupti quis nihil.', 880, 1, 'assets/img/products/3.jpg', 'corrupti-quis-nihil', '2026-11-11 06:54:05', '2026-11-11 06:54:05'),
(119, 75, 38, 'In eius at expedita.', 956, 1, 'assets/img/products/1.jpg', 'in-eius-at-expedita', '2026-11-11 06:54:05', '2026-11-11 06:54:05'),
(120, 76, 18, 'Quos alias voluptatum sit.', 545, 1, 'assets/img/products/5.jpg', 'quos-alias-voluptatum-sit', '2026-11-11 06:54:50', '2026-11-11 06:54:50'),
(121, 77, 33, 'Quia consequatur aut.', 653, 1, 'assets/img/products/2.jpg', 'quia-consequatur-aut', '2026-11-11 06:55:05', '2026-11-11 06:55:05'),
(122, 78, 7, 'Culpa quidem.', 405, 1, 'assets/img/products/3.jpg', 'culpa-quidem', '2026-11-11 07:16:39', '2026-11-11 07:16:39'),
(123, 79, 59, 'Sed rerum.', 712, 2, 'assets/img/products/3.jpg', 'sed-rerum', '2026-11-14 19:32:39', '2026-11-14 19:32:39'),
(124, 79, 60, 'Deleniti perferendis nulla.', 630, 2, 'assets/img/products/8.jpg', 'deleniti-perferendis-nulla', '2026-11-14 19:32:39', '2026-11-14 19:32:39'),
(125, 79, 58, 'Harum ipsam magnam.', 797, 2, 'assets/img/products/2.jpg', 'harum-ipsam-magnam', '2026-11-14 19:32:39', '2026-11-14 19:32:39'),
(126, 79, 51, 'Dolorem quaerat maiores a.', 664, 3, 'assets/img/products/4.jpg', 'dolorem-quaerat-maiores-a', '2026-11-14 19:32:39', '2026-11-14 19:32:39'),
(127, 80, 20, 'Veritatis rerum omnis.', 990, 1, 'assets/img/products/2.jpg', 'veritatis-rerum-omnis', '2026-11-14 19:34:58', '2026-11-14 19:34:58'),
(141, 88, 112, 'Voluptatem Est est ', 516, 2, 'assets/img/no-image.png', 'voluptatem-est-est', '2026-12-20 00:02:41', '2026-12-20 00:02:41'),
(142, 89, 112, 'Voluptatem Est est ', 516, 3, 'assets/img/no-image.png', 'voluptatem-est-est', '2026-12-20 00:03:37', '2026-12-20 00:03:37'),
(143, 90, 112, 'Voluptatem Est est ', 516, 2, 'assets/img/no-image.png', 'voluptatem-est-est', '2026-12-20 00:05:43', '2026-12-20 00:05:43'),
(144, 90, 114, 'Non obcaecati nesciu', 292, 5, 'uploads/2026/11/29/0ZTDnb2rYpyAu1kLzqCbhg5tqnoc6RJu3NJbXY1n.png', 'non-obcaecati-nesciu', '2026-12-20 00:05:43', '2026-12-20 00:05:43'),
(148, 92, 111, 'Excepteur consequat', 495, 1, 'assets/img/no-image.png', 'excepteur-consequat', '2026-12-20 04:13:40', '2026-12-20 04:13:40'),
(149, 92, 114, 'Non obcaecati nesciu', 292, 1, 'uploads/2026/11/29/0ZTDnb2rYpyAu1kLzqCbhg5tqnoc6RJu3NJbXY1n.png', 'non-obcaecati-nesciu', '2026-12-20 04:13:40', '2026-12-20 04:13:40'),
(150, 92, 12, 'A et ut sed.', 905, 1, 'assets/img/products/5.jpg', 'a-et-ut-sed', '2026-12-20 04:13:40', '2026-12-20 04:13:40');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category_id` bigint UNSIGNED NOT NULL,
  `excerpt` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gallery` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` bigint UNSIGNED NOT NULL,
  `old_price` bigint UNSIGNED NOT NULL DEFAULT '0',
  `is_hit` tinyint(1) NOT NULL DEFAULT '0',
  `is_new` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `title`, `slug`, `category_id`, `excerpt`, `content`, `image`, `gallery`, `price`, `old_price`, `is_hit`, `is_new`, `created_at`, `updated_at`) VALUES
(1, 'Et tenetur odio.', 'et-tenetur-odio', 1, 'Blanditiis enim aut eos autem sit. Labore veniam enim iusto aliquam mollitia explicabo aliquid itaque. Exercitationem sed tempora pariatur fugiat quos ea.', 'Perferendis voluptatem minima minus aspernatur magni architecto qui id. Et placeat consequatur rem sed et maxime. Tempore laudantium magnam provident vel laborum qui officiis. Eligendi ipsam aliquid aliquam sed voluptatem porro velit.', 'assets/img/products/8.jpg', '[\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/2.jpg\"]', 897, 986, 0, 0, '2026-11-02 08:22:26', '2026-11-02 08:22:26'),
(2, 'Consequatur enim libero.', 'consequatur-enim-libero', 1, 'Voluptates laborum quibusdam neque labore non aut. Consequatur ea beatae distinctio perferendis aut. Eum tempore animi ut saepe cum placeat temporibus aut.', 'Est voluptatem suscipit nemo asperiores praesentium quis fugiat. Officia sapiente vero rerum corporis voluptas repudiandae. Sunt ad quam quia consectetur adipisci ea et. Est sequi et necessitatibus id.', 'assets/img/products/3.jpg', '[\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/4.jpg\",\"assets\\/img\\/products\\/3.jpg\",\"assets\\/img\\/products\\/1.jpg\"]', 97, 0, 1, 1, '2026-11-02 08:22:26', '2026-11-02 08:22:26'),
(3, 'Sint nulla id.', 'sint-nulla-id', 1, 'Perferendis ullam assumenda sequi quibusdam est consequatur voluptatibus. Aliquam a expedita amet illum et.', 'Amet deleniti eum velit consequatur deserunt. Nihil unde suscipit voluptate perspiciatis. Autem maiores ut qui quo.', 'assets/img/products/4.jpg', '[\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/2.jpg\"]', 899, 0, 1, 1, '2026-11-02 08:22:26', '2026-12-15 11:16:20'),
(4, 'Magni debitis nostrum.', 'magni-debitis-nostrum', 1, 'Atque expedita sit quaerat enim neque id. Sequi esse dolorem ut tenetur dolorem veritatis.', 'Vitae dolor vel iusto harum molestiae ea laborum. Quo reprehenderit sed neque et sequi eveniet odio. Iste ut sit quo inventore.', 'uploads/2026/12/11/MEK1Z80z1OpBkj0R3cbLw1zoENXp7JO2umgtMxF5.jpg', '[\"assets\\/img\\/products\\/4.jpg\",\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/2.jpg\"]', 925, 0, 0, 1, '2026-11-02 08:22:26', '2026-12-11 09:21:39'),
(5, 'Sit fugiat earum qui tenetur.', 'sit-fugiat-earum-qui-tenetur', 1, 'Est eum est nostrum et. Vero ut corrupti et nihil consectetur qui.', 'Dicta qui aperiam sunt consequuntur quia fugit aut. Ex ut suscipit ut quisquam sint. Tempora qui quia recusandae. Veritatis id ullam aut consequatur.', 'assets/img/products/2.jpg', '[\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/3.jpg\",\"assets\\/img\\/products\\/1.jpg\"]', 307, 0, 1, 1, '2026-11-02 08:22:26', '2026-11-02 08:22:26'),
(6, 'Eius id quia ullam.', 'eius-id-quia-ullam', 1, 'Et laudantium sed laudantium maiores et beatae nemo. Nihil maiores error dolorum aliquid repellendus. Sit sapiente id sint qui.', 'Veritatis fuga non necessitatibus voluptates perferendis libero consequatur amet. Omnis aliquam quasi molestias vero. A nobis aperiam repudiandae. Est dicta ut quidem at est quo.', 'assets/img/products/1.jpg', NULL, 424, 466, 0, 1, '2026-11-02 08:22:26', '2026-11-02 08:22:26'),
(7, 'Culpa quidem.', 'culpa-quidem', 1, 'Explicabo enim earum corrupti corrupti natus quod ducimus. Beatae omnis sit ad. Repellendus consequatur alias est omnis.', 'Doloribus laborum sequi maiores aut vero. Sunt maxime illo et ex debitis incidunt. Doloribus et quaerat sit quia numquam nobis. Quo eveniet laudantium facilis possimus earum.', 'assets/img/products/3.jpg', '[\"assets\\/img\\/products\\/3.jpg\",\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/2.jpg\"]', 405, 445, 1, 1, '2026-11-02 08:22:26', '2026-11-02 08:22:26'),
(8, 'Deserunt consectetur dolorum laudantium.', 'deserunt-consectetur-dolorum-laudantium', 1, 'Vitae ad aut ratione repellendus animi cumque nam. Veniam et velit autem cum eaque voluptatibus quae.', 'Quaerat quasi dolorem est. Distinctio magnam aut accusantium doloribus porro. Quo illum quis eligendi unde saepe. Labore earum ipsa assumenda tenetur reiciendis vitae modi.', 'assets/img/products/2.jpg', '[\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/4.jpg\",\"assets\\/img\\/products\\/3.jpg\",\"assets\\/img\\/products\\/1.jpg\"]', 885, 0, 1, 1, '2026-11-02 08:22:27', '2026-11-02 08:22:27'),
(9, 'Dicta dolorem ad dolorem.', 'dicta-dolorem-ad-dolorem', 1, 'Voluptatum possimus atque blanditiis earum aut in. Nulla quo eum dolor eos veritatis corporis iure.', 'Et aut provident commodi fugit fugiat. Velit sint eum a delectus qui dignissimos accusamus alias.', 'assets/img/products/7.jpg', '[\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/3.jpg\"]', 57, 62, 1, 0, '2026-11-02 08:22:27', '2026-11-02 08:22:27'),
(10, 'Excepturi qui eos voluptatem.', 'excepturi-qui-eos-voluptatem', 1, 'Autem dolorem sint eveniet mollitia et corrupti nihil. Sunt blanditiis natus et enim ex. Temporibus cupiditate dolorem delectus aliquam quasi aut et deleniti.', 'Quo et perferendis mollitia sint repellat. Sit enim qui reprehenderit blanditiis nisi. Velit provident dolorem saepe est inventore necessitatibus. Laborum quia tempora similique veritatis consequatur sed.', 'assets/img/products/3.jpg', '[\"assets\\/img\\/products\\/4.jpg\",\"assets\\/img\\/products\\/3.jpg\",\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/1.jpg\"]', 978, 0, 0, 1, '2026-11-02 08:22:27', '2026-11-02 08:22:27'),
(11, 'Qui eos dolorem.', 'qui-eos-dolorem', 2, 'Vel nostrum sapiente modi enim odit quae rerum est. Expedita quia aut exercitationem sunt iusto. Alias repudiandae dolor et quas ad voluptate cum eum.', 'Ut at veniam iusto autem corporis iusto. Cumque id illum sit fuga. Est vero sint quidem amet distinctio corporis error.', 'assets/img/products/8.jpg', '[\"assets\\/img\\/products\\/3.jpg\",\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/2.jpg\"]', 92, 0, 0, 1, '2026-11-02 08:22:28', '2026-11-02 08:22:28'),
(12, 'A et ut sed.', 'a-et-ut-sed', 2, 'Similique autem laudantium impedit qui. Ratione omnis eos vel et expedita consequatur necessitatibus.', 'Nostrum expedita iusto molestiae odit id. Adipisci id in commodi dolore sapiente. Est debitis qui molestiae alias autem. Possimus et voluptatem voluptates.', 'assets/img/products/5.jpg', '[\"assets\\/img\\/products\\/4.jpg\",\"assets\\/img\\/products\\/3.jpg\",\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/5.jpg\"]', 905, 0, 1, 0, '2026-11-02 08:22:28', '2026-11-02 08:22:28'),
(13, 'Qui est quod adipisci.', 'qui-est-quod-adipisci', 2, 'Repellendus itaque vel modi et. Ex qui esse nihil sit est iste voluptas.', 'Et provident necessitatibus omnis assumenda. Id magnam non rerum ut dolorum aliquid. Ea sit amet cupiditate possimus autem dicta ut reiciendis. Nihil sint qui ab.', 'assets/img/products/1.jpg', '[\"assets\\/img\\/products\\/1.jpg\"]', 725, 797, 0, 0, '2026-11-02 08:22:28', '2026-11-02 08:22:28'),
(14, 'Consequatur veritatis vitae commodi.', 'consequatur-veritatis-vitae-commodi', 2, 'Praesentium veniam voluptatem enim et explicabo ipsa odio. Qui quam adipisci itaque ipsa ducimus cum magni.', 'Autem veniam voluptas ut est est. Ut amet sunt vel blanditiis tempora necessitatibus voluptatem. Enim consequatur quod molestias sequi et sed. Impedit quasi rerum possimus laudantium occaecati qui.', 'assets/img/products/8.jpg', '[\"assets\\/img\\/products\\/3.jpg\",\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/1.jpg\"]', 682, 750, 0, 1, '2026-11-02 08:22:28', '2026-11-02 08:22:28'),
(15, 'Explicabo sequi reprehenderit in quas.', 'explicabo-sequi-reprehenderit-in-quas', 2, 'Hic minus omnis non fuga beatae non nobis qui. Corrupti quasi et qui quis natus soluta.', 'Id labore unde sed aut ut mollitia nam. Explicabo nulla laboriosam occaecati quia repudiandae. Culpa ut non vel ipsum odit mollitia quam.', 'assets/img/products/2.jpg', NULL, 972, 1069, 1, 1, '2026-11-02 08:22:28', '2026-11-02 08:22:28'),
(16, 'Odio nobis perferendis labore.', 'odio-nobis-perferendis-labore', 2, 'Eligendi corrupti quidem iure. Quo corrupti architecto ad vel earum ducimus. Numquam id rerum ex quos voluptatem eos eveniet.', 'Ut est vitae in doloremque. Sed est voluptates ut accusantium. Et voluptate exercitationem dolorem amet voluptate omnis. Cumque quo porro harum nemo.', 'assets/img/products/8.jpg', '[\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/2.jpg\"]', 412, 453, 0, 1, '2026-11-02 08:22:28', '2026-11-02 08:22:28'),
(17, 'In quas porro similique.', 'in-quas-porro-similique', 2, 'Repudiandae repudiandae blanditiis tempora distinctio molestiae omnis consequatur. Dolor eum magnam dolore nihil.', 'Consequuntur accusamus minus aliquid voluptatum nostrum magnam. Beatae explicabo iste quis voluptatem sed nihil.', 'assets/img/products/1.jpg', '[\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/2.jpg\"]', 480, 528, 1, 1, '2026-11-02 08:22:28', '2026-11-02 08:22:28'),
(18, 'Quos alias voluptatum sit.', 'quos-alias-voluptatum-sit', 2, 'Est et earum architecto quibusdam omnis natus iste. Accusantium a pariatur est voluptatem dicta dignissimos rem.', 'Rerum nostrum neque ex unde. Sunt ducimus quis sapiente quas enim illo.', 'assets/img/products/5.jpg', '[\"assets\\/img\\/products\\/4.jpg\",\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/3.jpg\"]', 545, 0, 0, 1, '2026-11-02 08:22:29', '2026-11-02 08:22:29'),
(19, 'Et quo illo.', 'et-quo-illo', 2, 'Voluptas ex molestiae minima. Minima tempora excepturi distinctio consequuntur.', 'Commodi amet numquam accusantium deserunt placeat. Vero fuga sequi quo dolor blanditiis. Quia voluptatem ea facere non et natus eveniet.', 'assets/img/products/8.jpg', '[\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/3.jpg\",\"assets\\/img\\/products\\/4.jpg\"]', 430, 473, 0, 1, '2026-11-02 08:22:29', '2026-11-02 08:22:29'),
(20, 'Veritatis rerum omnis.', 'veritatis-rerum-omnis', 2, 'Ipsum quis sit non reprehenderit aut fuga modi illum. Ipsa minus porro facilis dolor qui quibusdam.', 'Et accusamus ex voluptatem et rerum autem et quae. Omnis impedit quis perspiciatis quibusdam tempore sit quia. Voluptatem ut temporibus est quod et. Optio officiis dolores laboriosam voluptatem nemo reiciendis.', 'assets/img/products/2.jpg', '[\"assets\\/img\\/products\\/3.jpg\",\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/1.jpg\"]', 990, 0, 1, 1, '2026-11-02 08:22:29', '2026-11-02 08:22:29'),
(21, 'Qui architecto culpa doloremque.', 'qui-architecto-culpa-doloremque', 3, 'Inventore dolor quisquam illum ipsam debitis blanditiis. Deserunt autem porro autem.', 'In ea expedita dicta voluptatem. Voluptas necessitatibus est qui. Cum aperiam in enim explicabo a praesentium architecto quia. Consequatur rerum pariatur cum.', 'assets/img/products/7.jpg', '[\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/3.jpg\"]', 95, 104, 1, 1, '2026-11-02 08:22:29', '2026-11-02 08:22:29'),
(22, 'Harum qui eligendi.', 'harum-qui-eligendi', 3, 'Sit perferendis consequatur perferendis ducimus at. Rerum ut eum quis nulla quia nam quis voluptatem. Quis qui ea ut provident quia aliquid.', 'Optio consequuntur beatae veritatis sed ullam dolorem. Id eligendi minus molestiae tenetur eos. Aspernatur sint debitis at et sed.', 'assets/img/products/3.jpg', '[\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/1.jpg\"]', 198, 217, 1, 1, '2026-11-02 08:22:29', '2026-11-02 08:22:29'),
(23, 'Optio repudiandae non et.', 'optio-repudiandae-non-et', 3, 'Enim ea laudantium et atque. Odit corrupti eum consequatur enim molestias reiciendis.', 'Aliquam sed qui nulla totam. Exercitationem est cupiditate quia asperiores. Et culpa quidem consequuntur quibusdam et sit ipsam.', 'assets/img/products/1.jpg', '[\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/1.jpg\"]', 126, 138, 1, 1, '2026-11-02 08:22:29', '2026-11-02 08:22:29'),
(24, 'Quasi explicabo magnam eius.', 'quasi-explicabo-magnam-eius', 3, 'Aliquam voluptatibus est deleniti delectus mollitia ullam omnis. Itaque eius accusamus corrupti deleniti.', 'Iure qui in neque quis non odio. Ut sit odit fugit repellat et assumenda consectetur. Aut molestiae vel sunt ratione exercitationem delectus.', 'assets/img/products/3.jpg', NULL, 911, 1002, 0, 0, '2026-11-02 08:22:29', '2026-11-02 08:22:29'),
(25, 'Voluptatum qui non et.', 'voluptatum-qui-non-et', 3, 'Voluptas expedita est est odio. Natus eveniet quidem labore cum repellat similique perspiciatis reprehenderit.', 'Aut rem vero sunt molestiae fuga dolores. Asperiores facilis odio et sunt. Rerum quia et nemo corrupti reiciendis quasi. Nihil quam sunt libero quo excepturi nam.', 'assets/img/products/1.jpg', '[\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/2.jpg\"]', 357, 0, 0, 0, '2026-11-02 08:22:29', '2026-11-02 08:22:29'),
(26, 'Sint nulla et.', 'sint-nulla-et', 3, 'Esse ea voluptatem et repudiandae harum. Error ducimus sit dolores recusandae dolorem explicabo et qui.', 'Doloribus aut commodi voluptatum soluta. Odio ipsum nesciunt vel eos sint laudantium. Voluptatem aperiam saepe ad ab. Ut alias et ut optio.', 'assets/img/products/7.jpg', '[\"assets\\/img\\/products\\/1.jpg\"]', 935, 1028, 0, 1, '2026-11-02 08:22:29', '2026-11-02 08:22:29'),
(27, 'Aut eos.', 'aut-eos', 3, 'Aliquam impedit soluta illo laudantium quia corrupti. Quo labore dolores et velit velit eum. Nam pariatur voluptates officia dolores nihil ea.', 'Odio officia ut eveniet. Ex rerum voluptatem pariatur quia fugiat. Qui quibusdam vel incidunt atque.', 'assets/img/products/6.jpg', '[\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/1.jpg\"]', 632, 695, 0, 1, '2026-11-02 08:22:29', '2026-11-02 08:22:29'),
(28, 'Nisi dolorum.', 'nisi-dolorum', 3, 'Maiores nihil temporibus laudantium sunt. Quia doloremque nihil maiores qui ea tempore sint.', 'Ullam et nostrum totam sit quis. Aut recusandae quia doloribus aspernatur quasi reiciendis eligendi. Voluptates blanditiis laboriosam veritatis quia.', 'assets/img/products/3.jpg', '[\"assets\\/img\\/products\\/1.jpg\"]', 92, 0, 0, 1, '2026-11-02 08:22:29', '2026-11-02 08:22:29'),
(29, 'Unde distinctio ullam doloribus.', 'unde-distinctio-ullam-doloribus', 3, 'Exercitationem incidunt veritatis illum perspiciatis et eius. Ea similique eum deserunt itaque dolor.', 'Harum est id odit earum dolor animi. Aliquid sint quasi aut in.', 'assets/img/products/8.jpg', '[\"assets\\/img\\/products\\/1.jpg\"]', 543, 0, 1, 1, '2026-11-02 08:22:29', '2026-11-02 08:22:29'),
(30, 'Alias ea rerum placeat minima.', 'alias-ea-rerum-placeat-minima', 3, 'Iure quo sunt itaque numquam eveniet enim blanditiis qui. Voluptas fugiat sed rerum odit qui est est.', 'Perspiciatis enim quasi sunt magni ut. Ducimus dicta voluptatem facilis vero omnis nemo. Culpa voluptas doloremque impedit repellendus.', 'assets/img/products/2.jpg', NULL, 539, 592, 1, 0, '2026-11-02 08:22:29', '2026-11-02 08:22:29'),
(31, 'Ad non rerum sit.', 'ad-non-rerum-sit', 4, 'Consequatur sunt corrupti modi amet earum nam vel blanditiis. Corrupti molestiae quasi autem maiores.', 'Autem voluptatum ipsum id cumque consequuntur. Optio voluptate eum hic ipsa ut. Atque animi ut fugit quae odio et. Consequatur exercitationem vitae qui maxime voluptatum doloremque.', 'assets/img/products/3.jpg', '[\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/2.jpg\"]', 645, 0, 1, 1, '2026-11-02 08:22:29', '2026-11-02 08:22:29'),
(32, 'Ut voluptas asperiores.', 'ut-voluptas-asperiores', 4, 'Sit provident ex quis inventore. Accusamus labore distinctio vitae aut.', 'Sunt facilis rem aliquid similique ex. Sapiente sed voluptatibus provident et cupiditate eum. Cupiditate neque unde minus voluptatem.', 'assets/img/products/5.jpg', NULL, 596, 655, 1, 0, '2026-11-02 08:22:29', '2026-11-02 08:22:29'),
(33, 'Quia consequatur aut.', 'quia-consequatur-aut', 4, 'Praesentium vitae eum ut fuga consequuntur deserunt quis. Quibusdam quaerat aut quisquam omnis nihil et.', 'Est pariatur voluptate explicabo et fugiat. Tenetur quidem et nihil. Quis nostrum dolorum omnis repellat.', 'assets/img/products/2.jpg', '[\"assets\\/img\\/products\\/4.jpg\",\"assets\\/img\\/products\\/5.jpg\",\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/3.jpg\"]', 653, 0, 1, 1, '2026-11-02 08:22:29', '2026-11-02 08:22:29'),
(34, 'Corporis provident.', 'corporis-provident', 4, 'Placeat maxime dolor sed est ut. Et et aut non tempora culpa optio in voluptas.', 'Distinctio nemo reprehenderit doloremque cumque. Sint sed numquam nemo rerum accusamus. Molestiae magni illum adipisci eum harum aut tempora.', 'assets/img/products/1.jpg', '[\"assets\\/img\\/products\\/1.jpg\"]', 448, 492, 1, 1, '2026-11-02 08:22:29', '2026-11-02 08:22:29'),
(35, 'Ea et qui.', 'ea-et-qui', 4, 'Et magni voluptates officia libero nihil ratione corrupti. Similique quae qui eum cumque.', 'Est suscipit corporis voluptas aut doloribus suscipit. Quis et facere consequatur qui nostrum itaque. Repudiandae ut fuga molestiae ea doloribus reiciendis officia.', 'assets/img/products/2.jpg', '[\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/2.jpg\"]', 684, 0, 0, 1, '2026-11-02 08:22:29', '2026-11-02 08:22:29'),
(36, 'Et qui molestiae ut.', 'et-qui-molestiae-ut', 4, 'Facere aut molestiae alias nihil nihil eligendi est. Placeat quasi autem ipsam quis suscipit. Voluptatem laborum necessitatibus omnis excepturi beatae alias mollitia.', 'Itaque officiis voluptates velit non voluptatibus culpa et odit. Reprehenderit nemo est voluptatem. Nemo sit libero et repellendus doloremque. Molestiae inventore voluptas incidunt sit delectus qui accusamus.', 'assets/img/products/8.jpg', '[\"assets\\/img\\/products\\/3.jpg\",\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/1.jpg\"]', 262, 0, 1, 0, '2026-11-02 08:22:29', '2026-11-02 08:22:29'),
(37, 'Sed tempore nulla omnis.', 'sed-tempore-nulla-omnis', 4, 'Nihil ea consequatur modi id. Ratione tempore possimus ut optio id dolorem iste dolores.', 'Sint delectus dolor expedita quas libero veritatis et. Minima consequuntur non aut sunt recusandae hic enim. Et facilis consectetur inventore in voluptas sunt repellendus.', 'assets/img/products/5.jpg', NULL, 228, 250, 1, 1, '2026-11-02 08:22:31', '2026-11-02 08:22:31'),
(38, 'In eius at expedita.', 'in-eius-at-expedita', 4, 'Repudiandae repudiandae et modi culpa sunt. Et aspernatur aut est incidunt inventore. Quos dicta fugiat ipsam maxime tenetur.', 'Enim quasi qui harum id in. Adipisci omnis eos vel et pariatur. Molestiae nemo iure reprehenderit eaque voluptatum ullam eum. Et quisquam adipisci est.', 'assets/img/products/1.jpg', '[\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/2.jpg\"]', 956, 1051, 0, 0, '2026-11-02 08:22:35', '2026-11-02 08:22:35'),
(39, 'Corrupti quis nihil.', 'corrupti-quis-nihil', 4, 'Autem in aut labore voluptatum ratione autem. Sed aut consectetur unde omnis et nesciunt exercitationem.', 'Molestiae deserunt similique accusantium esse in id maxime. Qui consequuntur non alias quod. Est qui voluptatem maxime delectus. Libero ad quae aut nesciunt et dolore.', 'assets/img/products/3.jpg', '[\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/3.jpg\"]', 880, 968, 0, 1, '2026-11-02 08:22:36', '2026-11-02 08:22:36'),
(40, 'Dolorem autem natus atque.', 'dolorem-autem-natus-atque', 4, 'Veniam dicta ratione rem harum. Accusamus doloribus quisquam et et nam harum. Ad est et quae autem itaque ullam.', 'Non sed aperiam id iure consectetur rerum praesentium. Accusamus excepturi earum consequatur deleniti quam. Laudantium accusamus neque quis.', 'assets/img/products/2.jpg', NULL, 195, 214, 1, 0, '2026-11-02 08:22:37', '2026-11-02 08:22:37'),
(41, 'Ratione eaque quidem.', 'ratione-eaque-quidem', 5, 'Quae error exercitationem dolorem. Excepturi excepturi veritatis quia ex occaecati aut facere. Qui eaque quia veritatis ipsam fugit iusto amet.', 'Voluptas voluptatem quaerat nulla ipsum perspiciatis. Voluptas amet molestias aliquam ullam. Perspiciatis qui ipsum sed qui reprehenderit odit velit. Deserunt qui dolore provident non.', 'assets/img/products/1.jpg', '[\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/3.jpg\",\"assets\\/img\\/products\\/2.jpg\"]', 97, 106, 1, 1, '2026-11-02 08:22:38', '2026-11-02 08:22:38'),
(42, 'Ratione et ad ea.', 'ratione-et-ad-ea', 5, 'Aliquid architecto et magni magnam iusto harum. Iusto in laborum cupiditate vel corporis itaque distinctio. Quia sunt saepe culpa neque.', 'Qui necessitatibus sit in dolorem sit. Perspiciatis sint soluta adipisci eos tempore voluptatem enim.', 'assets/img/products/1.jpg', '[\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/3.jpg\",\"assets\\/img\\/products\\/1.jpg\"]', 748, 822, 0, 1, '2026-11-02 08:22:38', '2026-11-02 08:22:38'),
(43, 'Non laudantium culpa labore.', 'non-laudantium-culpa-labore', 5, 'Beatae eos ut aut nisi tempora architecto est vitae. Omnis omnis rerum accusantium voluptatem qui minus inventore.', 'Qui corrupti dolorem sed repudiandae. Nostrum impedit maxime sunt autem voluptates.', 'assets/img/products/1.jpg', '[\"assets\\/img\\/products\\/1.jpg\"]', 272, 0, 0, 0, '2026-11-02 08:22:38', '2026-11-02 08:22:38'),
(44, 'Impedit non sint quae.', 'impedit-non-sint-quae', 5, 'Nulla ipsum nobis id dolore a. Est iste ut porro consequuntur blanditiis qui qui.', 'Quam labore alias sit sint beatae velit aliquam expedita. Sapiente voluptatum sint officia cupiditate sunt. Quos fugiat sed veritatis. Incidunt eos nam fugit eum aut vel distinctio.', 'assets/img/products/8.jpg', '[\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/1.jpg\"]', 240, 0, 0, 1, '2026-11-02 08:22:39', '2026-11-02 08:22:39'),
(45, 'Eius saepe repellendus non.', 'eius-saepe-repellendus-non', 5, 'Ab quidem itaque et est dolor ut sequi. Rerum perferendis aliquid veniam vitae atque est.', 'Accusantium deserunt fugiat natus eligendi tempora impedit. Voluptas reiciendis est autem natus vel est accusamus. Enim ut neque quaerat laborum eum. Non sapiente quo porro nihil corrupti.', 'assets/img/products/5.jpg', '[\"assets\\/img\\/products\\/3.jpg\",\"assets\\/img\\/products\\/4.jpg\",\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/1.jpg\"]', 477, 524, 0, 0, '2026-11-02 08:22:39', '2026-11-02 08:22:39'),
(46, 'Corporis eligendi et.', 'corporis-eligendi-et', 5, 'Magni architecto minima ad asperiores. Ex reprehenderit natus sunt sit magni. Sed deleniti deserunt suscipit sequi tempore et.', 'Aliquam sit est esse dolore autem in quo. Pariatur exercitationem velit et minus culpa. Inventore qui suscipit expedita blanditiis non molestias autem sint.', 'assets/img/products/8.jpg', '[\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/2.jpg\"]', 304, 0, 0, 0, '2026-11-02 08:22:40', '2026-11-02 08:22:40'),
(47, 'Voluptatem eos provident.', 'voluptatem-eos-provident', 5, 'Amet possimus voluptate nemo blanditiis. Voluptas animi eaque nesciunt. Nisi repellat doloremque excepturi voluptatum.', 'Molestiae eum dolorum accusantium sunt magnam. Quibusdam facilis esse et sed. Quo ab numquam sed ut.', 'assets/img/products/8.jpg', '[\"assets\\/img\\/products\\/1.jpg\"]', 909, 999, 1, 1, '2026-11-02 08:22:40', '2026-11-02 08:22:40'),
(48, 'Aut qui aut vitae dolores.', 'aut-qui-aut-vitae-dolores', 5, 'Sed distinctio quos neque eum eos. Praesentium aspernatur quod itaque nihil explicabo nihil fugit perferendis.', 'Laudantium dolor qui voluptatem sint sit porro enim. Consequatur aut doloremque odit pariatur. Facere delectus est assumenda cumque itaque.', 'assets/img/products/7.jpg', NULL, 927, 0, 0, 1, '2026-11-02 08:22:40', '2026-11-02 08:22:40'),
(49, 'Quis sed quaerat.', 'quis-sed-quaerat', 5, 'Sit autem voluptatum praesentium enim assumenda qui qui. Voluptatem hic vitae est suscipit.', 'Tempora repellendus veritatis ipsum qui est natus. Voluptas ipsa eos consequatur fugiat quia molestias totam. Suscipit et assumenda labore. Rerum distinctio iste nihil fuga unde omnis. Eligendi qui quis voluptatem modi rem.', 'assets/img/products/1.jpg', '[\"assets\\/img\\/products\\/4.jpg\",\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/3.jpg\"]', 646, 710, 0, 1, '2026-11-02 08:22:41', '2026-11-02 08:22:41'),
(50, 'Odio vel voluptate.', 'odio-vel-voluptate', 5, 'Est molestiae illum et. Impedit sequi suscipit amet et.', 'Cupiditate optio odio distinctio pariatur ut. Voluptatibus id deserunt eos officia.', 'assets/img/products/4.jpg', '[\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/2.jpg\"]', 778, 0, 1, 0, '2026-11-02 08:22:41', '2026-11-02 08:22:41'),
(51, 'Dolorem quaerat maiores a.', 'dolorem-quaerat-maiores-a', 6, 'Quis rerum ab inventore modi impedit consequatur repellat. Adipisci sint est neque enim. Cumque necessitatibus deleniti tenetur nisi sed.', 'Aut id adipisci sint facilis similique officia. Voluptas numquam maxime ipsam quae praesentium ut eos.', 'assets/img/products/4.jpg', '[\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/3.jpg\",\"assets\\/img\\/products\\/4.jpg\"]', 664, 730, 1, 0, '2026-11-02 08:22:41', '2026-11-02 08:22:41'),
(52, 'Autem fuga.', 'autem-fuga', 6, 'Est est facere in officiis laudantium. Provident aspernatur reiciendis voluptatem ipsa quia. Voluptatum iusto nobis harum aspernatur ut.', 'Minus est corporis nostrum ut qui cumque. Voluptatem quam porro illum. Et odit rem ex perspiciatis.', 'assets/img/products/3.jpg', '[\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/2.jpg\"]', 961, 0, 0, 0, '2026-11-02 08:22:42', '2026-11-02 08:22:42'),
(53, 'Dolorum sequi voluptatum ut delectus.', 'dolorum-sequi-voluptatum-ut-delectus', 6, 'Sapiente accusantium laudantium sit dignissimos est aperiam eveniet. Velit aut vero nemo expedita commodi illum. Vitae velit blanditiis temporibus nobis.', 'Velit quaerat quia et culpa. Necessitatibus magnam doloribus quaerat vel ad officiis. Molestiae ea numquam soluta enim tenetur eum vitae. Praesentium facilis dolorem quae et.', 'assets/img/products/7.jpg', NULL, 906, 0, 0, 0, '2026-11-02 08:22:42', '2026-11-02 08:22:42'),
(54, 'Tempore eos occaecati nisi.', 'tempore-eos-occaecati-nisi', 6, 'Sit magnam quia ipsum error laboriosam. Ut hic et deserunt quia explicabo sed nobis.', 'Maxime ratione qui praesentium omnis nulla enim. Dolorem tempora pariatur ut accusamus. Eum quia dolorem voluptas ducimus et. Vel et tempore repellendus quod rerum exercitationem.', 'assets/img/products/1.jpg', '[\"assets\\/img\\/products\\/1.jpg\"]', 307, 337, 0, 0, '2026-11-02 08:22:42', '2026-11-02 08:22:42'),
(55, 'Quos magni natus dolorum.', 'quos-magni-natus-dolorum', 6, 'Ut rerum deleniti est earum natus maiores ea. Incidunt molestiae sapiente ut voluptas excepturi sunt blanditiis atque. At dolorem beatae aut velit magni.', 'Velit vel et porro. Quam exercitationem sapiente dolorem doloremque quia alias explicabo. Dolor ipsam sunt nostrum corporis non at nostrum.', 'assets/img/products/4.jpg', '[\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/3.jpg\"]', 654, 719, 0, 0, '2026-11-02 08:22:42', '2026-11-02 08:22:42'),
(56, 'Voluptas aut aliquam.', 'voluptas-aut-aliquam', 6, 'Corrupti quidem nihil debitis aut in. Aliquid tempore aspernatur porro iste. Ea consequatur rerum quia qui doloremque iusto pariatur porro.', 'Voluptate consectetur nesciunt deleniti aut nihil tempore qui. Consectetur aut recusandae minima harum ut earum sed. Autem ea et fugiat rem distinctio ipsam quaerat. Et dolore delectus facere occaecati deserunt dignissimos.', 'assets/img/products/7.jpg', '[\"assets\\/img\\/products\\/3.jpg\",\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/1.jpg\"]', 654, 0, 0, 1, '2026-11-02 08:22:42', '2026-11-02 08:22:42'),
(57, 'Veniam quo praesentium corporis.', 'veniam-quo-praesentium-corporis', 6, 'Autem velit eveniet temporibus nulla consequatur. Distinctio sit rerum necessitatibus deserunt consectetur. Magnam cumque quae cum nulla modi voluptate rerum tempore.', 'Non dolore blanditiis eveniet delectus accusantium sed. Laudantium possimus id vel eaque veritatis officiis placeat. Quidem nobis quam dolore quis nihil incidunt.', 'assets/img/products/3.jpg', '[\"assets\\/img\\/products\\/1.jpg\"]', 975, 1072, 0, 1, '2026-11-02 08:22:42', '2026-11-02 08:22:42'),
(58, 'Harum ipsam magnam.', 'harum-ipsam-magnam', 6, 'Quis recusandae quasi omnis quis ipsam vitae accusantium. Et aliquam error quasi maxime exercitationem animi culpa magnam. Consequatur dolores nihil magni fuga deleniti quod commodi culpa.', 'Quo aliquam non culpa aut tempore ut. Unde iure accusantium ipsa quod. Nobis autem est et voluptatem.', 'assets/img/products/2.jpg', '[\"assets\\/img\\/products\\/1.jpg\"]', 797, 876, 1, 1, '2026-11-02 08:22:43', '2026-11-02 08:22:43'),
(59, 'Sed rerum.', 'sed-rerum', 6, 'Consequuntur laboriosam porro iste occaecati. Ipsam fugiat repellat repellendus consequatur eius itaque delectus accusamus.', 'Itaque velit quae a reiciendis et et. Fugit ut enim alias autem illo. Voluptas mollitia odio reiciendis vel adipisci dolores porro. Deleniti sunt quae et omnis consequatur.', 'assets/img/products/3.jpg', '[\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/1.jpg\"]', 712, 783, 1, 0, '2026-11-02 08:22:43', '2026-11-02 08:22:43'),
(60, 'Deleniti perferendis nulla.', 'deleniti-perferendis-nulla', 6, 'Pariatur quo blanditiis impedit dicta et impedit velit. Repellendus sint eos rerum expedita.', 'Sapiente recusandae nemo et debitis eaque tempora adipisci. Est aut dolor perferendis ratione quis. Aut natus dolores error ipsum. Velit assumenda occaecati aut placeat et.', 'assets/img/products/8.jpg', NULL, 630, 693, 1, 1, '2026-11-02 08:22:43', '2026-11-02 08:22:43'),
(61, 'Perferendis aliquam deserunt dolorem.', 'perferendis-aliquam-deserunt-dolorem', 7, 'Culpa molestiae et odit. Culpa ut velit iste alias qui aut non. Est iure id dolor rerum qui neque exercitationem.', 'Et qui in laudantium tempora voluptatem. Consequatur quaerat corrupti sequi cum ipsa est unde. Ad rerum vitae aut cumque.', 'assets/img/products/8.jpg', '[\"assets\\/img\\/products\\/1.jpg\"]', 952, 1047, 0, 1, '2026-11-02 08:22:43', '2026-11-02 08:22:43'),
(62, 'Explicabo laudantium sapiente.', 'explicabo-laudantium-sapiente', 7, 'Minima dolores velit ipsam non ut dolores aut sunt. Totam nesciunt qui illum accusamus est eius. Quos ut dolorum quia atque natus.', 'Ab quod itaque soluta illum et. Ut ipsa necessitatibus at voluptas quaerat minus eos quae. Voluptatem beatae sit fuga quidem harum. Quidem error et deleniti nobis dolorum.', 'assets/img/products/3.jpg', '[\"assets\\/img\\/products\\/5.jpg\",\"assets\\/img\\/products\\/3.jpg\",\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/4.jpg\",\"assets\\/img\\/products\\/1.jpg\"]', 837, 0, 0, 0, '2026-11-02 08:22:43', '2026-11-02 08:22:43'),
(63, 'Sint molestiae.', 'sint-molestiae', 7, 'Fuga provident est quidem. Iste accusamus repellendus eveniet.', 'Sed rem in similique ut. Eos rerum voluptas aliquid et et accusamus. Eveniet eveniet labore praesentium. Molestias nobis officiis dolores quia. Aut earum tempore perferendis qui et.', 'assets/img/products/4.jpg', NULL, 284, 312, 0, 0, '2026-11-02 08:22:43', '2026-11-02 08:22:43'),
(64, 'Autem sapiente quia enim perferendis.', 'autem-sapiente-quia-enim-perferendis', 7, 'Doloribus natus vel cupiditate sit. Quam debitis neque aut illum et et ut. Esse quis incidunt praesentium.', 'Aperiam pariatur exercitationem at eos. Et unde sunt fugit aliquam. Ut quo dolores ut. Sapiente quam quo vel ut cum aut.', 'assets/img/products/8.jpg', '[\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/3.jpg\",\"assets\\/img\\/products\\/2.jpg\"]', 171, 188, 1, 1, '2026-11-02 08:22:43', '2026-11-02 08:22:43'),
(65, 'Sed minima quos.', 'sed-minima-quos', 7, 'Nesciunt commodi dolores tempora voluptatem inventore nisi. Odio qui voluptates minus deserunt quas.', 'Est quis voluptas illum impedit ex. Quia et a debitis soluta quisquam quia non. Nisi dolorem quidem vel qui est aliquam nam.', 'assets/img/products/4.jpg', '[\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/2.jpg\"]', 931, 0, 0, 1, '2026-11-02 08:22:43', '2026-11-02 08:22:43'),
(66, 'Dolor est optio nobis aut.', 'dolor-est-optio-nobis-aut', 7, 'Assumenda sequi aut est est. Est nobis nihil veritatis corrupti ad minus quam. Quibusdam eveniet dolore illum assumenda architecto in.', 'Et est voluptatum iure. Assumenda quod corrupti iste ea tenetur architecto adipisci sint. Quam ut blanditiis adipisci placeat modi voluptas.', 'assets/img/products/2.jpg', '[\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/1.jpg\"]', 464, 510, 1, 1, '2026-11-02 08:22:43', '2026-11-02 08:22:43'),
(67, 'Nemo ex harum.', 'nemo-ex-harum', 7, 'Officia aut sint rerum blanditiis labore cumque culpa. Voluptatem amet est dolore provident iure sed voluptate minima. Quaerat velit quia sed excepturi beatae.', 'Incidunt dolores eveniet officiis quos. Ad aut est hic. Veritatis et eligendi ad in aperiam aut expedita. Fugiat veritatis minus earum iste.', 'assets/img/products/7.jpg', '[\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/4.jpg\",\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/3.jpg\"]', 957, 1052, 0, 1, '2026-11-02 08:22:43', '2026-11-02 08:22:43'),
(68, 'Commodi et magnam recusandae.', 'commodi-et-magnam-recusandae', 7, 'Exercitationem nihil dolorem quia quibusdam quis. Iusto quidem dolore neque voluptas et sit rerum. Sint consectetur temporibus fugiat.', 'Non adipisci quis sapiente quia deleniti aliquam sed. Aut excepturi repellendus tenetur quis saepe possimus aut in. Cum voluptates minima beatae minima.', 'assets/img/products/2.jpg', NULL, 993, 1092, 0, 1, '2026-11-02 08:22:43', '2026-11-02 08:22:43'),
(69, 'Explicabo qui enim officiis enim.', 'explicabo-qui-enim-officiis-enim', 7, 'Vero sunt accusamus ipsa beatae. Voluptatem repudiandae modi et rerum. Voluptate quo quas vitae qui quo repellendus illo.', 'Provident voluptatem quia qui quia incidunt voluptatum. Perferendis reprehenderit id vitae ducimus. Quod blanditiis facere sit vero voluptatem.', 'assets/img/products/3.jpg', '[\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/1.jpg\"]', 793, 0, 0, 1, '2026-11-02 08:22:43', '2026-11-02 08:22:43'),
(70, 'Est quia voluptatem non.', 'est-quia-voluptatem-non', 7, 'Reprehenderit illum molestias ullam aperiam. Alias expedita nihil rerum. Illo aut doloremque quo saepe.', 'Minima ut maiores consectetur eaque. Sunt ad reiciendis nobis ut. Non excepturi explicabo vel earum aut quisquam rerum nihil. Est ut enim reprehenderit maiores ea corrupti.', 'assets/img/products/7.jpg', '[\"assets\\/img\\/products\\/3.jpg\",\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/2.jpg\"]', 470, 0, 0, 1, '2026-11-02 08:22:43', '2026-11-02 08:22:43'),
(71, 'Placeat neque sed.', 'placeat-neque-sed', 8, 'Illo modi est qui repudiandae at autem vitae earum. Quasi odio possimus qui consequatur voluptas.', 'Laudantium quisquam dolorem in aliquid consequatur quasi. Ut nostrum provident aperiam aut aliquam. Delectus voluptatibus amet est corporis vel.', 'assets/img/products/7.jpg', '[\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/1.jpg\"]', 122, 134, 1, 0, '2026-11-02 08:22:43', '2026-11-02 08:22:43'),
(72, 'Corrupti ipsa veniam reiciendis.', 'corrupti-ipsa-veniam-reiciendis', 8, 'Dolores perspiciatis eveniet et ut. Libero aut ea accusamus quia vitae. Voluptas voluptatem et qui sunt.', 'Animi vitae minima voluptas vero nihil officia. In rerum optio architecto laboriosam. Cupiditate natus eos debitis mollitia voluptatem inventore.', 'assets/img/products/6.jpg', '[\"assets\\/img\\/products\\/1.jpg\"]', 954, 0, 1, 0, '2026-11-02 08:22:43', '2026-11-02 08:22:43'),
(73, 'Qui ducimus ipsam.', 'qui-ducimus-ipsam', 8, 'Quis aspernatur impedit sequi optio. Quod molestias sequi id quo vero eos. Praesentium voluptatibus dolores sint et.', 'Qui itaque rerum officia ab enim. Cupiditate vel voluptatem ipsa error. Rerum mollitia voluptatem sapiente. Fugiat fuga illum sequi consequatur repellendus voluptatem assumenda.', 'assets/img/products/7.jpg', '[\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/3.jpg\"]', 56, 0, 0, 1, '2026-11-02 08:22:43', '2026-11-02 08:22:43'),
(74, 'Error aut unde quibusdam.', 'error-aut-unde-quibusdam', 8, 'Ipsa amet quia aperiam nesciunt consequatur. Quis vel tempore in ut blanditiis. Omnis officiis modi modi necessitatibus animi.', 'Doloribus distinctio at quod nemo ea sed. Dolores omnis excepturi omnis quis nihil eos alias. Esse laborum distinctio non dolorem mollitia possimus aliquam sequi. Exercitationem quidem porro nihil iste.', 'assets/img/products/2.jpg', NULL, 267, 0, 1, 1, '2026-11-02 08:22:43', '2026-11-02 08:22:43'),
(75, 'Non eaque ipsum.', 'non-eaque-ipsum', 8, 'Ipsam necessitatibus iste pariatur voluptatibus quas eum veritatis. A est consequatur sed ullam dicta. Laudantium aut ut mollitia sit qui sapiente.', 'Dolorem dolorem sit quia aut. Necessitatibus odit aut cupiditate recusandae consectetur nobis itaque quisquam. Nulla quia occaecati numquam voluptatem. Quas voluptas sequi in est ducimus ea.', 'assets/img/products/8.jpg', '[\"assets\\/img\\/products\\/3.jpg\",\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/1.jpg\"]', 471, 0, 1, 1, '2026-11-02 08:22:43', '2026-11-02 08:22:43'),
(76, 'At accusantium.', 'at-accusantium', 8, 'Aut architecto soluta voluptas ut quaerat. Modi ut aut eum.', 'Pariatur dolor reprehenderit ea eum animi voluptatem quae fugit. Quibusdam nihil qui excepturi. Quo illum et rerum.', 'assets/img/products/5.jpg', '[\"assets\\/img\\/products\\/1.jpg\"]', 174, 0, 0, 0, '2026-11-02 08:22:43', '2026-11-02 08:22:43'),
(77, 'A dolor atque cum.', 'a-dolor-atque-cum', 8, 'Sunt quidem ratione amet culpa libero commodi qui voluptatem. Libero quidem rem non cupiditate ex. Voluptate quia eum fuga modi qui molestiae.', 'Corrupti qui voluptatibus at at non maxime rerum voluptatem. Aliquid voluptas qui dolorem doloribus. Repudiandae in sit sit vitae nihil ut.', 'assets/img/products/1.jpg', '[\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/4.jpg\",\"assets\\/img\\/products\\/3.jpg\"]', 819, 0, 0, 1, '2026-11-02 08:22:43', '2026-11-02 08:22:43'),
(78, 'Corporis ullam.', 'corporis-ullam', 8, 'Ut velit optio neque. Aut dolores sapiente tempora rerum suscipit error dolorum.', 'Sunt ipsa non et sit quia reiciendis expedita. Voluptatum sit commodi voluptas impedit. Dignissimos repellat quasi quod non placeat modi. Dolor et dolor doloremque veritatis accusantium.', 'assets/img/products/6.jpg', '[\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/3.jpg\",\"assets\\/img\\/products\\/5.jpg\",\"assets\\/img\\/products\\/4.jpg\"]', 179, 196, 1, 1, '2026-11-02 08:22:43', '2026-11-02 08:22:43'),
(79, 'Quasi rerum voluptas.', 'quasi-rerum-voluptas', 8, 'Quia sunt ex sed exercitationem officiis velit. Quo illum itaque vitae qui. Alias excepturi et aperiam facere et fuga doloremque culpa.', 'Qui nulla non optio nemo. Expedita velit hic atque nesciunt laborum dolores.', 'assets/img/products/2.jpg', NULL, 937, 1030, 0, 0, '2026-11-02 08:22:43', '2026-11-02 08:22:43'),
(80, 'Ut qui eum voluptas.', 'ut-qui-eum-voluptas', 8, 'Corporis quos consectetur consequuntur numquam nostrum. Ut rerum sit ea quia iste. Natus nobis vitae illo perspiciatis laudantium.', 'Ab suscipit possimus eveniet nulla quas odit. Amet id delectus qui distinctio quasi. Quo reprehenderit quia soluta cumque quod et. Et quam eos accusantium eveniet consequatur rerum.', 'assets/img/products/1.jpg', '[\"assets\\/img\\/products\\/4.jpg\",\"assets\\/img\\/products\\/1.jpg\",\"assets\\/img\\/products\\/2.jpg\",\"assets\\/img\\/products\\/3.jpg\",\"assets\\/img\\/products\\/5.jpg\"]', 992, 1091, 0, 1, '2026-11-02 08:22:44', '2026-11-02 08:22:44'),
(86, 'Voluptate nulla sapi', 'voluptate-nulla-sapi', 3, 'Magni sunt sit inv', 'Aut dolore qui esse ', NULL, NULL, 588, 414, 1, 1, '2026-11-29 05:06:47', '2026-11-29 05:06:47'),
(87, 'In aliquam delectus', 'in-aliquam-delectus', 3, 'Ratione excepteur qu', 'Sed distinctio Odit', 'uploads/2026/11/29/drCqYDdSNxQtUSuiCBVecpJiUihbA3BekhlTEAj0.jpg', '[\"uploads\\/2026\\/11\\/29\\/SbnMVKIZV4jelKhBBNwfMrnW14HlajyjmJNAN68e.jpg\",\"uploads\\/2026\\/11\\/29\\/MEEa7IBSmlVEMvfsVMflo0pYP6FNRXmNZdtY2I12.jpg\"]', 840, 509, 0, 1, '2026-11-29 05:07:07', '2026-11-29 05:07:07'),
(91, 'Dignissimos nostrum ', 'dignissimos-nostrum', 6, 'Magni sed laborum ni', 'Quibusdam ut dolores', NULL, NULL, 454, 183, 0, 1, '2026-11-29 05:32:51', '2026-11-29 05:32:51'),
(93, 'Perferendis commodi ', 'perferendis-commodi', 2, 'Sed delectus sunt ', 'Consectetur ut tene', 'uploads/2026/11/29/qJcWN886wXNUuEpa9DVEIUtlYRWedPrMSwFHCOFZ.jpg', '[\"uploads\\/2026\\/11\\/29\\/y6qImoFxlSsPSyjAKr6ya1VrBLQU1Ja7H3E9WZW7.jpg\",\"uploads\\/2026\\/11\\/29\\/1gMab87Rs2uQajhDwGBzCuKbk130fvjeeJzmsSPm.jpg\",\"uploads\\/2026\\/11\\/29\\/5LoeqAqFycfbMC8be3iW21WrplgryQjV0s0W5Lmo.jpg\",\"uploads\\/2026\\/11\\/29\\/tYQoYZeJuuKBC2RM1SLh', 739, 486, 1, 1, '2026-11-29 05:35:53', '2026-11-29 05:35:53'),
(94, 'Voluptatem sint nemo', 'voluptatem-sint-nemo', 5, 'Sed odit voluptatum ', 'Tenetur aperiam obca', 'uploads/2026/11/29/ckHc5BQrw7gpIxCkcZkzOGa8Qarxt7yZauIdb3GT.jpg', '[\"uploads\\/2026\\/11\\/29\\/5D6EF11ETCtNbyb235RNEriOqwahLIURFZYEn1el.jpg\",\"uploads\\/2026\\/11\\/29\\/a4fkwXDvi9UVRyix28JvHlfcT2eODNdb4Ckv9Urt.png\",\"uploads\\/2026\\/11\\/29\\/M0CwMYeHQv3AUdhrfG4EAWGfcmKNTjYOSepcJfkd.jpg\"]', 27, 372, 0, 1, '2026-11-29 05:40:58', '2026-11-29 05:40:58'),
(98, 'Lorem dolore ut aliq', 'lorem-dolore-ut-aliq', 2, 'Itaque accusamus mol', 'Qui consequat Bland', NULL, NULL, 892, 424, 0, 0, '2026-11-29 06:11:51', '2026-11-29 06:11:51'),
(108, 'Aut magni ex quod nu', 'aut-magni-ex-quod-nu', 2, 'Atque dolores fugiat', 'Qui saepe consectetu', NULL, NULL, 121, 665, 1, 1, '2026-11-29 06:38:12', '2026-11-29 06:38:12'),
(109, 'Cumque libero atque ', 'cumque-libero-atque', 3, 'Distinctio Et qui i', 'Quo consequat Rerum', 'uploads/2026/11/29/w5ibmSJacnDDaiw8kL6DlZmVGiIdPT1y7JQjEuay.jpg', '[\"uploads\\/2026\\/11\\/29\\/Zf9y038AyTXzOyospiwj6f7DVfltqUtZuyYzyrM2.png\",\"uploads\\/2026\\/11\\/29\\/7URmaCRrGpoJFyhIWrw5dgJPQKG7cQenjKFex6lo.jpg\",\"uploads\\/2026\\/11\\/29\\/ihz8dgX3NGEihiQku8SczpFbIrGHLsBdqM618kq5.jpg\"]', 827, 330, 1, 0, '2026-11-29 06:39:15', '2026-11-29 06:39:15'),
(110, 'Ea temporibus aspern', 'ea-temporibus-aspern', 2, 'Hic consequuntur ut ', 'Eum obcaecati tempor', 'uploads/2026/11/29/hOx5T69ZYu0IAHOs8eHH7SfxKnku0KXhankWUHMo.jpg', NULL, 958, 23, 1, 1, '2026-11-29 06:39:49', '2026-11-29 06:39:49'),
(111, 'Excepteur consequat', 'excepteur-consequat', 2, 'Sint lorem fugit id', 'Eiusmod fugit conse', NULL, NULL, 495, 378, 0, 1, '2026-11-29 06:41:05', '2026-11-29 06:41:05'),
(112, 'Voluptatem Est est ', 'voluptatem-est-est', 3, 'Voluptatem Ipsum ni', 'Occaecat ad quis a m', NULL, NULL, 516, 851, 1, 0, '2026-11-29 06:48:51', '2026-11-29 06:48:51'),
(113, 'Amet cupidatat nobi', 'amet-cupidatat-nobi', 7, 'Facere deserunt cupi', 'Velit distinctio Cu', 'uploads/2026/11/29/xU1FnfwmA3kD962snBjF7beYsyaaIvkMm12arPxH.jpg', '[\"uploads\\/2026\\/11\\/29\\/zAjR3Wmi6cMqK3DOIPBi9qy5CtFZNspZyApcFV0O.jpg\",\"uploads\\/2026\\/11\\/29\\/kzUGtmdYX50OfHVJ9wo4pNqY7PsRSERUbGn5EMcl.jpg\",\"uploads\\/2026\\/11\\/29\\/fCBUuLvEN2cTeUC6Yp0t7cTVQsBFLpLa85vKZd8a.jpg\"]', 278, 490, 0, 0, '2026-11-29 06:49:20', '2026-11-29 06:49:20'),
(114, 'Non obcaecati nesciu', 'non-obcaecati-nesciu', 2, 'Inventore voluptatem', 'Aut ad obcaecati ab ', 'uploads/2026/11/29/0ZTDnb2rYpyAu1kLzqCbhg5tqnoc6RJu3NJbXY1n.png', '[\"uploads\\/2026\\/11\\/29\\/fSf7DNzoSwHIwA4leJGEVRuN48YPKzUceFqlLcq0.jpg\",\"uploads\\/2026\\/11\\/29\\/6voKO9NvqZf5Bx2ZtOvpLNrFtEcahd8ifloUTeaI.jpg\"]', 292, 331, 1, 1, '2026-11-29 06:51:52', '2026-11-29 06:51:52'),
(121, 'test 1', 'test-1', 3, 'ddddd', '<p>gvrgdgrdgrrrrrrrrrrrrrrr&nbsp;&nbsp;<span style=\"font-size: 1rem;\">gvrgdgrdgrrrrrrrrrrrrrrr</span><span style=\"font-size: 1rem;\">gvrgdgrdgrrrrrrrrrrrrrrr</span><span style=\"font-size: 1rem;\">gvrgdgrdgrrrrrrrrrrrrrrr</span><span style=\"font-size: 1rem;\">gvrgdgrdgrrrrrrrrrrrrrrr</span><span style=\"font-size: 1rem;\">gvrgdgrdgrrrrrrrrrrrrrrr</span></p><p>&nbsp;&nbsp;<img src=\"https://laravel-eshop.loc/uploads/2026/12/13/sMsvXAkaSK1FS1rkVa5rDAabgOw718GRRBpwlvYW.png\" style=\"width: 290.222px; height: 130.453px;\"><span style=\"font-size: 1rem;\">gvrgd</span><span style=\"font-size: 1rem;\">gvrgdgrdgrrrrrrrrrrrrrrr</span><span style=\"font-size: 1rem;\"><br></span></p><p><span style=\"font-size: 1rem;\">gvrgdgrdgrrrrrrrrrrrrrrr</span><span style=\"font-size: 1rem;\"><br></span></p><p><span style=\"font-size: 1rem;\">gvrgdgrdgrrrrrrrrrrrrrrr</span><span style=\"font-size: 1rem;\"><br></span></p><p><span style=\"font-size: 1rem;\">gvrgdgrdgrrrrrrrrrrrrrrr</span><span style=\"font-size: 1rem;\"><br></span></p><p><span style=\"font-size: 1rem;\">gvrgdgrdgrrrrrrrrrrrrrrr</span><span style=\"font-size: 1rem;\"><br></span></p><p><span style=\"font-size: 1rem;\">vgrdgrrrrrrrrrrrrrrr</span><span style=\"font-size: 1rem;\">gvrgdgrdgrrrrrrrrrrrrrrr</span><span style=\"font-size: 1rem;\">gvrgdgrdgrrrrrrrrrrrrrrr&nbsp; &nbsp;</span></p><p><img src=\"https://laravel-eshop.loc/uploads/2026/12/13/TqGPULON6E3m18M0mIV0Bom3HGkBsynzoMBUwHJx.png\" style=\"width: 188px;\">&nbsp;<span style=\"font-size: 1rem;\">vgrdgrrrrrrrrrrrrrrr</span><span style=\"font-size: 1rem;\">gvrgdgrdgrrrrrrrrrrrrrrr</span><span style=\"font-size: 1rem;\">gvrgdgrdgrrrrrrrrrrrrrrr&nbsp; &nbsp;</span><span style=\"font-size: 1rem;\"><br></span></p><p><span style=\"font-size: 1rem;\">vgrdgrrrrrrrrrrrrrrr</span><span style=\"font-size: 1rem;\">gvrgdgrdgrrrrrrrrrrrrrrr</span><span style=\"font-size: 1rem;\">gvrgdgrdgrrrrrrrrrrrrrrr&nbsp; &nbsp;</span><span style=\"font-size: 1rem;\"></span></p><p><span style=\"font-size: 1rem;\">vgrdgrrrrrrrrrrrrrrr</span><span style=\"font-size: 1rem;\">gvrgdgrdgrrrrrrrrrrrrrrr</span><span style=\"font-size: 1rem;\">gvrgdgrdgrrrrrrrrrrrrrrr&nbsp; &nbsp;</span><span style=\"font-size: 1rem;\"></span></p><p><span style=\"font-size: 1rem;\">vgrdgrrrrrrrrrrrrrrr</span><span style=\"font-size: 1rem;\">gvrgdgrdgrrrrrrrrrrrrrrr</span><span style=\"font-size: 1rem;\">gvrgdgrdgrrrrrrrrrrrrrrr&nbsp; &nbsp;</span><span style=\"font-size: 1rem;\"></span></p><p><span style=\"font-size: 1rem;\"><br></span></p>', 'uploads/2026/12/13/OatJSRJj5A7wVMku8QEYsacGdGFNYZIXfF0iQYoc.png', '[\"uploads\\/2026\\/12\\/13\\/BrSa1v1zXqxx6DZQwJ8B7gPYmOYTpWhUbx4d9nDw.png\"]', 331, 441, 1, 0, '2026-12-13 01:49:08', '2026-12-13 01:49:08');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('3POTdU6FcDJccRZyxGFkQsP9xJgugbMXe9RLkCDC', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM0N3aTVURmR0aWthbkRETDRaSHdsdzU2d3lXUnBzRW5MeURsNXFwMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzg6Imh0dHBzOi8vbGFyYXZlbC1lc2hvcC5sb2MvYWRtaW4vb3JkZXJzIjtzOjU6InJvdXRlIjtzOjE4OiJhZG1pbi5vcmRlcnMuaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1798084054),
('81UjsUwIllpsKvyu2JSXpZ4KcISRgmloPL5uYYTc', 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTo2OntzOjY6Il90b2tlbiI7czo0MDoiS3V0V0FzenAxcTlEaTFiZHVqMFpZTlFQSGF5aWhNVDg2elo1cUE5MCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjU6Imh0dHBzOi8vbGFyYXZlbC1lc2hvcC5sb2MiO3M6NToicm91dGUiO3M6NDoiaG9tZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6MTc6InBhc3N3b3JkX2hhc2hfd2ViIjtzOjY0OiIwODdlYTlhMzNmODBjN2ExZGYxOWE0NzA3YTZkMGE4NTVjM2JmNTA2MzQ3ZTI3OWRlMDIwMmY3MTY3MGQyOTNiIjtzOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aTo2O3M6NDoiY2FydCI7YTowOnt9fQ==', 1797779706),
('NsYgJQPwb8mdO1C6UyZYxOxCYDpgtoDJSCW6FgLS', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSlo1SnVETm1FQ1hNWGc3ME5aTEpPNWxsbkVMVFhNaFRocWRoSmtQUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzQ6Imh0dHBzOi8vbGFyYXZlbC1lc2hvcC5sb2MvY2hlY2tvdXQiO3M6NToicm91dGUiO3M6ODoiY2hlY2tvdXQiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1798083012);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_admin` tinyint(1) NOT NULL DEFAULT '0',
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `is_admin`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 1, 'admin@example.com', '2026-11-02 08:22:25', '$2y$12$KQ9Vp0lvBcAGoLxIVZ85yOk6jRAC/qf1yWB5Cl7.s0JIZZCa8sWJm', 'T4Uj4q5dAj', '2026-11-02 08:22:26', '2026-11-02 08:22:26'),
(4, 'Zia Travis', 0, 'qypemet@mailinator.com', NULL, '$2y$12$dAugKNOIMr19rnmJ48QCDu.So4nZ9mxKCo77MyL6LrJhISziAA90S', NULL, '2026-11-05 02:51:04', '2026-11-05 02:51:04'),
(6, 'daniyar', 1, 'admin.84@mail.ru', NULL, '$2y$12$G0b2uswBwG1lpEAB5qMJDeDbADRz3M7o6gqbrd1oZUDBlBCeZnmqe', NULL, '2026-11-09 08:47:30', '2026-12-19 23:38:43'),
(8, 'test 1', 0, 'user1@mail.com', NULL, '$2y$12$NaZtAm9X371XguGmEjHwnub9vcdAlTcSQCyRK53L2xMDFyzBF3Y3m', NULL, '2026-12-17 10:25:12', '2026-12-19 23:21:34'),
(10, 'manager!!!', 0, 'manager!@mail.com', NULL, '$2y$12$VSLm5F.CTDhN5Uq8V.EsHe8CntUphlHnSFlNBLu633pW5t0MHKkSu', NULL, '2026-12-17 10:27:24', '2026-12-19 23:29:33');

--
-- Indexes for dumped tables
--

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
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_slug_unique` (`slug`);

--
-- Indexes for table `category_filters`
--
ALTER TABLE `category_filters`
  ADD PRIMARY KEY (`category_id`,`filter_group_id`),
  ADD KEY `category_filters_filter_group_id_foreign` (`filter_group_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `filters`
--
ALTER TABLE `filters`
  ADD PRIMARY KEY (`id`),
  ADD KEY `filters_filter_group_id_foreign` (`filter_group_id`);

--
-- Indexes for table `filter_groups`
--
ALTER TABLE `filter_groups`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `filter_products`
--
ALTER TABLE `filter_products`
  ADD PRIMARY KEY (`filter_id`,`product_id`),
  ADD KEY `filter_products_product_id_foreign` (`product_id`),
  ADD KEY `filter_products_filter_group_id_foreign` (`filter_group_id`),
  ADD KEY `filter_id` (`filter_id`);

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
-- Indexes for table `media`
--
ALTER TABLE `media`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_user_id_foreign` (`user_id`);

--
-- Indexes for table `order_products`
--
ALTER TABLE `order_products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_products_order_id_foreign` (`order_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_slug_unique` (`slug`),
  ADD KEY `products_category_id_foreign` (`category_id`);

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
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `filters`
--
ALTER TABLE `filters`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `filter_groups`
--
ALTER TABLE `filter_groups`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `media`
--
ALTER TABLE `media`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=93;

--
-- AUTO_INCREMENT for table `order_products`
--
ALTER TABLE `order_products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=151;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=122;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `category_filters`
--
ALTER TABLE `category_filters`
  ADD CONSTRAINT `category_filters_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `category_filters_filter_group_id_foreign` FOREIGN KEY (`filter_group_id`) REFERENCES `filter_groups` (`id`);

--
-- Constraints for table `filters`
--
ALTER TABLE `filters`
  ADD CONSTRAINT `filters_filter_group_id_foreign` FOREIGN KEY (`filter_group_id`) REFERENCES `filter_groups` (`id`);

--
-- Constraints for table `filter_products`
--
ALTER TABLE `filter_products`
  ADD CONSTRAINT `filter_products_filter_group_id_foreign` FOREIGN KEY (`filter_group_id`) REFERENCES `filter_groups` (`id`),
  ADD CONSTRAINT `filter_products_filter_id_foreign` FOREIGN KEY (`filter_id`) REFERENCES `filters` (`id`),
  ADD CONSTRAINT `filter_products_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `order_products`
--
ALTER TABLE `order_products`
  ADD CONSTRAINT `order_products_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
