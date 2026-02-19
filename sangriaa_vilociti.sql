-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Aug 13, 2025 at 04:06 PM
-- Server version: 10.11.13-MariaDB-cll-lve
-- PHP Version: 8.3.23

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sangriaa_vilociti`
--

-- --------------------------------------------------------

--
-- Table structure for table `abouts`
--

CREATE TABLE `abouts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `sub_title` varchar(50) DEFAULT NULL,
  `card_1` varchar(100) DEFAULT NULL,
  `card_2` varchar(100) DEFAULT NULL,
  `meta_title` text DEFAULT NULL,
  `desc` text NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `status` int(11) NOT NULL DEFAULT 0,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `banners`
--

CREATE TABLE `banners` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `image` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

CREATE TABLE `blogs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `desc` text NOT NULL,
  `image` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `status` int(11) NOT NULL DEFAULT 0,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
-- Table structure for table `careers`
--

CREATE TABLE `careers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `desc` text NOT NULL,
  `responsibility` text NOT NULL,
  `salary` varchar(255) NOT NULL,
  `vacancy` varchar(255) DEFAULT NULL,
  `end_date` date NOT NULL,
  `slug` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `status` int(11) NOT NULL DEFAULT 2 COMMENT '0 = Draft',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `status` varchar(255) NOT NULL DEFAULT '1',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `is_active`, `status`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 'Genarel', 'genarel-1751498882QOopI5l9JhFS00DKvUi7', 1, '1', 1, 1, '2025-07-03 05:28:02', '2025-07-03 05:28:02'),
(2, 'Female', 'female-1751498900Rl4RAUCJII1jlagrn4LG', 1, '1', 1, 1, '2025-07-03 05:28:20', '2025-07-03 05:28:20'),
(3, 'Student', 'student-1751498911tm0VSGHpLPzYgtgSoG9W', 1, '1', 1, 1, '2025-07-03 05:28:31', '2025-07-03 05:28:31');

-- --------------------------------------------------------

--
-- Table structure for table `companies`
--

CREATE TABLE `companies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slogan` varchar(255) DEFAULT NULL,
  `phone` varchar(15) NOT NULL,
  `email` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `thana` varchar(255) DEFAULT NULL,
  `district` varchar(255) DEFAULT NULL,
  `logo` varchar(255) NOT NULL,
  `favicon` varchar(255) DEFAULT NULL,
  `info` text NOT NULL,
  `map` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `companies`
--

INSERT INTO `companies` (`id`, `name`, `slogan`, `phone`, `email`, `address`, `thana`, `district`, `logo`, `favicon`, `info`, `map`, `created_at`, `updated_at`) VALUES
(1, 'Velociti', 'Beat Your Best', '01898797319', 'info@velocitibd.com', 'Banasree, Dhaka', NULL, NULL, 'assets/upload/logo/logo_1751569935-190751.png', 'assets/upload/favicon/favicon_1751569935-704951.png', 'Empowering youth through running, resilience & rhythm', NULL, '2025-07-03 05:17:45', '2025-07-04 01:31:51');

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `email` varchar(150) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `category` varchar(255) NOT NULL,
  `sub_category` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `status` int(11) NOT NULL DEFAULT 0,
  `is_seen` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `districts`
--

CREATE TABLE `districts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `districts`
--

INSERT INTO `districts` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Comilla', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(2, 'Feni', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(3, 'Brahmanbaria', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(4, 'Rangamati', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(5, 'Noakhali', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(6, 'Chandpur', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(7, 'Lakshmipur', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(8, 'Chattogram', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(9, 'Coxsbazar', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(10, 'Khagrachhari', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(11, 'Bandarban', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(12, 'Sirajganj', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(13, 'Pabna', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(14, 'Bogura', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(15, 'Rajshahi', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(16, 'Natore', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(17, 'Joypurhat', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(18, 'Chapainawabganj', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(19, 'Naogaon', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(20, 'Jashore', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(21, 'Satkhira', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(22, 'Meherpur', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(23, 'Narail', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(24, 'Chuadanga', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(25, 'Kushtia', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(26, 'Magura', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(27, 'Khulna', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(28, 'Bagerhat', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(29, 'Jhenaidah', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(30, 'Jhalakathi', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(31, 'Patuakhali', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(32, 'Pirojpur', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(33, 'Barisal', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(34, 'Bhola', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(35, 'Barguna', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(36, 'Sylhet', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(37, 'Moulvibazar', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(38, 'Habiganj', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(39, 'Sunamganj', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(40, 'Narsingdi', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(41, 'Gazipur', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(42, 'Shariatpur', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(43, 'Narayanganj', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(44, 'Tangail', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(45, 'Kishoreganj', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(46, 'Manikganj', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(47, 'Dhaka', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(48, 'Munshiganj', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(49, 'Rajbari', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(50, 'Madaripur', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(51, 'Gopalganj', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(52, 'Faridpur', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(53, 'Panchagarh', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(54, 'Dinajpur', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(55, 'Lalmonirhat', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(56, 'Nilphamari', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(57, 'Gaibandha', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(58, 'Thakurgaon', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(59, 'Rangpur', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(60, 'Kurigram', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(61, 'Sherpur', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(62, 'Mymensingh', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(63, 'Jamalpur', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(64, 'Netrokona', '2025-07-03 05:17:45', '2025-07-03 05:17:45');

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `category_name` varchar(255) NOT NULL,
  `price` decimal(15,2) NOT NULL DEFAULT 0.00,
  `discount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `desc` text NOT NULL,
  `image` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `status` varchar(255) NOT NULL DEFAULT '1',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`id`, `name`, `category_id`, `category_name`, `price`, `discount`, `desc`, `image`, `slug`, `is_active`, `status`, `created_by`, `updated_by`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'Student 15KM', 3, 'Student', 1099.00, 0.00, 'Student 15KM', 'assets/upload/event/event_1751573310-374774360372.png', 'test-event-1751499046Hs1xcweLmBVnKfyYdgUF', 1, '2', 1, 1, NULL, '2025-07-03 05:30:46', '2025-07-04 02:10:40'),
(2, 'Student 7.5KM', 3, 'Student', 899.00, 0.00, 'Student 7.5KM', 'assets/upload/event/event_1751573370-610467469592.png', 'test-event2-1751501357dokqBLCXdy9723UiWSmc', 1, '2', 1, 1, NULL, '2025-07-03 06:09:17', '2025-07-04 02:10:51'),
(3, 'Female 15KM', 2, 'Female', 1099.00, 0.00, 'Female 15KM', 'assets/upload/event/event-1751573487-680261028109.png', 'female-15km-17515734877MF9Azb1YwzhdIRMaYsx', 1, '2', 1, 1, NULL, '2025-07-04 02:11:27', '2025-07-04 02:11:27'),
(4, 'Female 7.5KM', 2, 'Female', 899.00, 0.00, 'Female 7.5KM', 'assets/upload/event/event-1751573521-929291449198.png', 'female-75km-1751573521W6KdnYYIQhSQxAJr6WbZ', 1, '2', 1, 1, NULL, '2025-07-04 02:12:01', '2025-07-04 02:12:01'),
(5, 'General 15KM', 1, 'Genarel', 1199.00, 0.00, 'General 15KM', 'assets/upload/event/event-1751573587-612944880080.png', 'general-15km-1751573587ToGQ3bCBgMWpElx0pfCt', 1, '2', 1, 1, NULL, '2025-07-04 02:13:07', '2025-07-04 02:13:07'),
(6, 'General 7.5KM', 1, 'Genarel', 999.00, 0.00, 'General 7.5KM', 'assets/upload/event/event-1751573631-569600317540.png', 'general-75km-17515736312ZRej3fPGe2S1amtwqy0', 1, '2', 1, 1, NULL, '2025-07-04 02:13:51', '2025-07-04 02:13:51'),
(7, 'General 1KM', 1, 'Genarel', 800.00, 0.00, 'General 1KM', 'assets/upload/event/event_1753568924-362461166969.png', 'general-1km-1751573691rBcPn0VpAglyfbRbHT02', 1, '2', 1, 1, NULL, '2025-07-04 02:14:51', '2025-07-27 04:28:44');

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
-- Table structure for table `f_a_q_s`
--

CREATE TABLE `f_a_q_s` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
(4, '2024_07_07_111553_create_districts_table', 1),
(5, '2024_07_07_111624_create_thanas_table', 1),
(6, '2024_10_15_063204_create_companies_table', 1),
(7, '2025_02_04_044605_create_sliders_table', 1),
(8, '2025_02_04_044637_create_settings_table', 1),
(9, '2025_02_04_044710_create_social_media_table', 1),
(10, '2025_02_04_044733_create_abouts_table', 1),
(11, '2025_02_04_044757_create_blogs_table', 1),
(12, '2025_02_04_044923_create_contacts_table', 1),
(13, '2025_02_04_045354_create_banners_table', 1),
(14, '2025_02_04_085547_create_services_table', 1),
(15, '2025_02_10_104056_create_terms_conditions_table', 1),
(16, '2025_03_22_021105_create_f_a_q_s_table', 1),
(17, '2025_03_23_232136_create_careers_table', 1),
(18, '2025_03_25_012036_create_testimonials_table', 1),
(19, '2025_03_26_045952_create_roles_table', 1),
(20, '2025_04_24_033755_create_partners_table', 1),
(21, '2025_05_06_024656_create_categories_table', 1),
(22, '2025_05_06_024707_create_sub_categories_table', 1),
(23, '2025_05_07_185122_create_teams_table', 1),
(24, '2025_06_30_011040_create_events_table', 1),
(25, '2025_06_30_194056_create_orders_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `event_id` bigint(20) UNSIGNED NOT NULL,
  `invoice` varchar(255) NOT NULL,
  `firstName` varchar(255) NOT NULL,
  `lastName` varchar(255) NOT NULL,
  `gender` varchar(255) NOT NULL,
  `date_of_birth` date NOT NULL,
  `nid` varchar(255) DEFAULT NULL,
  `phone` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `tshirt` varchar(255) NOT NULL,
  `institute` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `studentId` varchar(255) DEFAULT NULL,
  `uploadNID` varchar(255) DEFAULT NULL,
  `amount` decimal(15,2) NOT NULL,
  `payment_method` varchar(255) NOT NULL,
  `account_number` varchar(255) DEFAULT NULL,
  `transactionId` varchar(255) DEFAULT NULL,
  `transaction_image` varchar(255) DEFAULT NULL,
  `slug` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `is_seen` tinyint(1) NOT NULL DEFAULT 1,
  `status` varchar(255) NOT NULL DEFAULT '1',
  `payment_status` enum('0','1','2','3','4') NOT NULL DEFAULT '0' COMMENT '0 = No Payment, 1 = Pending, 2 = Complete, 3 = Incomplete, 4 = Failed',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `event_id`, `invoice`, `firstName`, `lastName`, `gender`, `date_of_birth`, `nid`, `phone`, `email`, `address`, `tshirt`, `institute`, `image`, `studentId`, `uploadNID`, `amount`, `payment_method`, `account_number`, `transactionId`, `transaction_image`, `slug`, `is_active`, `is_seen`, `status`, `payment_status`, `created_at`, `updated_at`) VALUES
(27, 7, 'INV-1753072603pZtI2Z5A', 'Shahraan', 'Shaheer', 'Male', '2018-11-26', NULL, '01764492708', 'shahreen.hoque@gmail.com', 'House # 43/4, Block -D , South Chayabithi , Joydevpur , Gazipur', '7-8 Years', NULL, NULL, '', '', 800.00, 'Bkash', '01764492708', 'CGL2T7UOPW', '', '-1753072603vFvEgJ25UcweIB5qTYAE', 1, 1, '1', '2', '2025-07-21 10:36:43', '2025-07-21 22:44:33'),
(28, 3, 'INV-1753088312U6v1SFrS', 'Sabrin', 'Akter Shorna', 'Female', '1998-07-27', '1040888123', '01688699118', 'sabrinshorna118@gmail.com', 'Banani Dhaka', 'M', NULL, NULL, '', '', 1099.00, 'Bkash', NULL, NULL, NULL, '-1753088312OleIr4o52BNekAN7OBMQ', 1, 1, '1', '0', '2025-07-21 14:58:32', '2025-07-21 14:58:32'),
(29, 2, 'INV-1753110539Mvm5QFxl', 'Sazidul', 'Islam', 'Male', '2006-04-25', NULL, '01639289334', 'msdasidulislam184@gmail.com', 'Word no. -06, Kashimpur, Gazipur City Corporation, Gazipur', 'L', 'Ghatail Cantonment Public School & College', NULL, '', '', 899.00, 'Bkash', NULL, NULL, NULL, '-1753110539gWv1dWSnPZBfRAZWMOZ1', 1, 1, '1', '0', '2025-07-21 21:08:59', '2025-07-21 21:08:59'),
(30, 6, 'INV-1753506066EgJP6bUQ', 'Rashidul', 'Hasan', 'Male', '1986-11-23', NULL, '01748281222', 'rmassociatesdhk@gmail.com', '266/1, Fakirapool, Motijheel dhaka 1000', '5XL', NULL, NULL, '', '', 999.00, 'Bkash', NULL, NULL, NULL, '-1753506066YjHoippEpeZ8diNEUTIj', 1, 1, '1', '0', '2025-07-26 11:01:06', '2025-07-26 11:01:06'),
(31, 6, 'INV-1753620165ZbzhLHGR', 'Rasel Mehedi', 'Parves', 'Male', '1988-11-23', NULL, '01719442609', 'rmparves@gmail.com', 'Mohammadpur, Dhaka', 'XL', NULL, NULL, '', '', 999.00, 'Bkash', NULL, NULL, NULL, '-1753620165kCsPyFNUkUfkGGkhkHwW', 1, 1, '1', '0', '2025-07-27 18:42:45', '2025-07-27 18:42:45'),
(32, 6, 'INV-1753621641IWWRoFkv', 'Rasel Mehedi', 'Parves', 'Male', '1988-11-23', NULL, '01719442609', 'rmparves@gmail.com', 'Mohammadpur, Dhaka', 'XL', NULL, NULL, '', '', 999.00, 'Bkash', '01956828921', 'CGR71RQO09', '', '-1753621641iDXNL8gQAJ1egpuaLLqr', 1, 1, '1', '2', '2025-07-27 19:07:21', '2025-07-27 23:10:05'),
(33, 5, 'INV-1753627430vBpjsXm1', 'Md.Nahid Hasan Khan', 'Nipu', 'Male', '1979-08-01', NULL, '01711789643', 'nipu_24@yahoo.com', 'House 655; Road 09; Block I; Bashundhara R/A', 'S', NULL, NULL, '', '', 1199.00, 'Bkash', NULL, NULL, NULL, '-1753627430IFMPM3ntgPd8twDRTzw5', 1, 1, '1', '0', '2025-07-27 20:43:50', '2025-07-27 20:43:50'),
(34, 4, 'INV-17536311164gIqwcjt', 'Sabrin', 'Akter', 'Female', '1998-07-27', '1040888123', '01688699118', 'sabrinshorna118@gmail.com', 'Banai Dhaka', 'L', NULL, NULL, '', 'assets/upload/checkout/uploadNID/uploadNID-1753631116-67415813083.jpg', 899.00, 'Bkash', NULL, NULL, NULL, '-1753631116id9Z23SLiRJFCs0xfRro', 1, 1, '1', '0', '2025-07-27 21:45:16', '2025-07-27 21:45:16'),
(35, 5, 'INV-1753635531yyf6tZOO', 'Ashir Jawad', 'Jawad', 'Male', '1993-03-13', NULL, '01968421626', 'ashirjawad28666@gmail.com', 'Badda', 'XL', NULL, NULL, '', '', 1199.00, 'Bkash', NULL, NULL, NULL, '-1753635531q8DHx3COUbjV2FJcUTYT', 1, 1, '1', '0', '2025-07-27 22:58:51', '2025-07-27 22:58:51'),
(36, 5, 'INV-175363570409jZV3NP', 'Ashir Jawad', 'Jawad', 'Male', '1993-03-13', NULL, '01968421626', 'ashirjawad28666@gmail.com', 'Badda', 'XL', NULL, NULL, '', '', 1199.00, 'Bkash', '01968421626', 'CGR020FROC', '', '-1753635704S1bZbY0bKpZfZ9vuHLGN', 1, 1, '1', '2', '2025-07-27 23:01:44', '2025-07-27 23:10:50'),
(37, 2, 'INV-1753650590RdRTQIEy', 'Basit', 'Ibrahim', 'Male', '2002-10-31', NULL, '01889179696', 'basit.ibrahim@g.bracu.ac.bd', '210, Free School Street, Kathalbagan Bazar, Dhaka', '2XL', 'BRAC University', NULL, 'assets/upload/checkout/studentId/studentId-1753650590-120674000189.jpg', '', 899.00, 'Bkash', '01889179696', 'CGS722YE3H', 'assets/upload/checkout/payment/payment-1753650717-180896147381.png', '-1753650590zNrDbXjWCh2B4VBVpnjN', 1, 1, '1', '2', '2025-07-28 03:09:50', '2025-07-28 03:19:08'),
(38, 5, 'INV-1753689039zDdfLNtZ', 'Yeasin', 'Arafat Shohag', 'Male', '1991-01-21', NULL, '01761097280', 'mdyeasinarafatbd@gmail.com', '55, Palmal Tower, Gulshan -1, Dhaka 1212', '2XL', NULL, NULL, '', '', 1199.00, 'Bkash', '01761097280', 'CGS92E9UXL', 'assets/upload/checkout/payment/payment-1753689254-320536293742.jpg', '-17536890391sYo1gvfkgmyxmnJlbj0', 1, 1, '1', '2', '2025-07-28 13:50:39', '2025-07-28 15:13:49'),
(39, 1, 'INV-1753691583W9cr4VVf', 'Fahad', 'Hossen', 'Male', '1994-10-07', NULL, '01710202383', 'fahadhossen665@gmail.com', 'H-4/1, Main Road Kallanpur, Dhaka', 'L', 'bubt', NULL, 'assets/upload/checkout/studentId/studentId-1753691583-569903952253.png', '', 1099.00, 'Upay', NULL, NULL, NULL, '-1753691583No8j45HqVlBx36FMvfpQ', 1, 1, '1', '0', '2025-07-28 14:33:03', '2025-07-28 14:33:03'),
(40, 1, 'INV-1753691598RJbMEhL8', 'Fahad', 'Hossen', 'Male', '1994-10-07', NULL, '01710202383', 'fahadhossen665@gmail.com', 'H-4/1, Main Road Kallanpur, Dhaka', 'L', 'bubt', NULL, 'assets/upload/checkout/studentId/studentId-1753691598-792736114756.png', '', 1099.00, 'Rocket', NULL, NULL, NULL, '-175369159811WJeoyntn6ehUxkhelG', 1, 1, '1', '0', '2025-07-28 14:33:18', '2025-07-28 14:33:18'),
(41, 1, 'INV-1753691631ZIxLo7UZ', 'Fahad', 'Hossen', 'Male', '1994-10-07', NULL, '01710202383', 'fahadhossen665@gmail.com', 'H-4/1, Main Road Kallanpur, Dhaka', 'L', 'bubt', NULL, 'assets/upload/checkout/studentId/studentId-1753691631-607454104600.png', '', 1099.00, 'Nagad', NULL, NULL, NULL, '-175369163173iDshN2fkYgOXrxF5gy', 1, 1, '1', '0', '2025-07-28 14:33:51', '2025-07-28 14:33:51'),
(42, 4, 'INV-1753694317H0ruAA8s', 'Meherun', 'Tuley', 'Female', '1988-07-27', '6885884194', '01711960598', 'rongtuley@gmail.com', 'West Nakhalpara , Dhaka', 'M', NULL, NULL, '', 'assets/upload/checkout/uploadNID/uploadNID-1753694317-572782465500.pdf', 899.00, 'Bkash', '01711960598', 'CGS92GKNG7', 'assets/upload/checkout/payment/payment-1753694528-588026553977.png', '-1753694317BVp5ivdYwnTrqgvAW0mA', 1, 1, '1', '2', '2025-07-28 15:18:37', '2025-07-28 17:15:19'),
(43, 6, 'INV-1753714857xXyRDzHl', 'Shohag', 'Ahmed', 'Male', '1983-05-25', NULL, '01913111180', 'awadud83@yahoo.com', 'CB-11/A old Kochukhet,Dhaka cantonment', '3XL', NULL, NULL, '', '', 999.00, 'Bkash', NULL, NULL, NULL, '-175371485774ybgrm6Tj1ixDWizVN6', 1, 1, '1', '0', '2025-07-28 21:00:57', '2025-07-28 21:00:57'),
(44, 5, 'INV-1753750450ltbARmsC', 'Adv. Sahin Biswas', 'Sun', 'Male', '1989-02-07', NULL, '01783389627', 'adv.sbsun@gmail.com', '55, Gulshan Avenue, Gulshan, Dhaka', 'XL', NULL, NULL, '', '', 1199.00, 'Bkash', '01783389627', 'CGT7308ZKB', '', '-1753750450zh5RBdQiAeT57Ygo4pez', 1, 1, '1', '2', '2025-07-29 06:54:10', '2025-07-29 12:52:57'),
(45, 5, 'INV-1753774084vRn0V1T3', 'Md. Nahid Hasan Khan', 'Nipu', 'Male', '1979-08-01', NULL, '01711789643', 'nipu_24@yahoo.com', 'Bashundhara', 'S', NULL, NULL, '', '', 1199.00, 'Bkash', '01711789643', 'CGT13A9ZVX', '', '-1753774084KG7Q4J8FkAq4BUVILqhT', 1, 1, '1', '2', '2025-07-29 13:28:04', '2025-07-29 21:18:52'),
(46, 3, 'INV-1753786558WOTEW51N', 'Jonaki Akter', 'Moni', 'Female', '1988-12-20', '5075959931', '01671333236', 'tu.azad@gmail.com', 'House#182,Road#02,Mohakhali,DOHS', 'M', NULL, NULL, '', 'assets/upload/checkout/uploadNID/uploadNID-1753786558-366870366578.pdf', 1099.00, 'Bkash', '01671333236', 'CGT93FXXIH', 'assets/upload/checkout/payment/payment-1753786968-84887078421.jpg', '-17537865581x6aAb5ltxjRS85iFHFi', 1, 1, '1', '2', '2025-07-29 16:55:58', '2025-07-29 17:28:40'),
(47, 5, 'INV-1753789398a42BiDpJ', 'Md. Zohurul', 'Haque', 'Male', '1979-08-22', NULL, '01716253568', 'zohurul97@gmail.com', 'House 14, Flat 1/C, Mirpur Road, Newmarket, Dhaka.', 'M', NULL, NULL, '', '', 1199.00, 'Bkash', '01716253568', 'CGT63HEN2C', '', '-1753789398sHkZ3PD3zg5nndBvD7H9', 1, 1, '1', '2', '2025-07-29 17:43:18', '2025-07-29 21:20:10'),
(48, 4, 'INV-1753793875i0JomG4I', 'Sabrin', 'Akter', 'Female', '1998-07-27', '1040888123', '01688699118', 'sabrinshorna118@gmail.com', 'Banani Dhaka', 'L', NULL, NULL, '', 'assets/upload/checkout/uploadNID/uploadNID-1753793874-456055308180.jpg', 899.00, 'Bkash', '01688699118', 'CGT93K7YPF', 'assets/upload/checkout/payment/payment-1753794219-752715418689.png', '-1753793875vXOEPlhb7AJVGr8BhQHT', 1, 1, '1', '2', '2025-07-29 18:57:55', '2025-07-29 21:20:44'),
(49, 2, 'INV-1753804220FJ69oycK', 'Md Ishtiaq', 'Howlader', 'Male', '2007-01-12', NULL, '01746660819', 'mdishtiaqhowlader@gmail.com', 'National Institute of Kidney Disease & Urology, Staff Dormitory (Hospital Area). Sher-E-Bangla Nagar, Dhaka -1207', 'L', 'Mohammadpur Kendriya College', NULL, 'assets/upload/checkout/studentId/studentId-1753804220-758179992135.jpg', '', 899.00, 'Bkash', '01966894087', 'CGT93RNQA5', 'assets/upload/checkout/payment/payment-1753804969-289971662515.jpg', '-17538042202jlMAnytDSCk2eQzGYGR', 1, 1, '1', '2', '2025-07-29 21:50:20', '2025-07-30 00:18:18'),
(50, 6, 'INV-1753804842Ca2olHpb', 'Dewan Md', 'Abdul Kader', 'Male', '1980-03-15', NULL, '01718382250', 'kader25bcs@gmail.com', 'Apt- A6-T2-12-02, Bijoy Rakeen City, Mirpur-13, Dhaka', 'XL', NULL, NULL, '', '', 999.00, 'Nagad', NULL, NULL, NULL, '-1753804842q1Qkr2cnUguzN7EfD41t', 1, 1, '1', '0', '2025-07-29 22:00:42', '2025-07-29 22:00:42'),
(51, 6, 'INV-17538059690KXVAMGG', 'Dewan Md', 'Abdul Kader', 'Male', '1980-03-15', NULL, '01718382250', 'kader25bcs@gmail.com', 'Apt- A6-T2-12-02, Bijoy Rakeen City, Mirpur-13, Dhaka', 'XL', NULL, NULL, '', '', 999.00, 'Nagad', '01718382250', '747EBX38', 'assets/upload/checkout/payment/payment-1753806190-215113692271.jpg', '-1753805969YqyXePbxRcZTJuGEAmAS', 1, 1, '1', '2', '2025-07-29 22:19:29', '2025-07-30 00:18:52'),
(52, 6, 'INV-1753806784QDRrwTB1', 'Abu Taher', 'Touhid', 'Male', '1989-09-15', NULL, '01711136827', 'tahertouhid@gmail.com', 'Mirpur, Dhaka', 'L', NULL, NULL, '', '', 999.00, 'Bkash', '01711136827', 'CGT73SQ93X', 'assets/upload/checkout/payment/payment-1753807020-60447076410.jpg', '-1753806784atKnmFqL1sULgjKr1KzD', 1, 1, '1', '2', '2025-07-29 22:33:04', '2025-07-30 00:19:12'),
(53, 6, 'INV-1753886944LKId2euJ', 'Proshanta Kumar Saha', 'Saha', 'Male', '1976-09-19', NULL, '01714047326', 'prosanta.kumar@bracbank.com', 'Proma, E-2, 05 Siddehswari road, Ramna, Dhaka', 'L', NULL, NULL, '', '', 999.00, 'Bkash', NULL, NULL, NULL, '-175388694459miJFTpRPUUoLS8lRGJ', 1, 1, '1', '0', '2025-07-30 20:49:04', '2025-07-30 20:49:04'),
(54, 6, 'INV-17538875967N5uVrlD', 'Proshanta Kumar Saha', 'Saha', 'Male', '1976-09-19', NULL, '01714047326', 'prosanta.kumar@bracbank.com', 'Proma, E-2, 05 Siddehswari road, Ramna, Dhaka', 'L', NULL, NULL, '', '', 999.00, 'Bkash', '01714047326', 'CGU34MCWSP', 'assets/upload/checkout/payment/payment-1753887663-891747838358.jpg', '-1753887596OwLoLi2XLHENM97hd8kI', 1, 1, '1', '2', '2025-07-30 20:59:56', '2025-07-30 23:02:15'),
(55, 5, 'INV-1753959539GIVhjc8h', 'Md Abu', 'Taher', 'Male', '1990-01-01', NULL, '01717113853', 'sagor11a@gmail.com', 'Visa Ghor, 44 Gulshan Avenue, Gulshan-1, Dhaka-1212', 'L', NULL, NULL, '', '', 1199.00, 'Bkash', '01717113853', 'CGV95AJM3Z', 'assets/upload/checkout/payment/payment-1753959640-547902502892.jpg', '-1753959539H98TE6YvJuxLmqjh2rZt', 1, 1, '1', '2', '2025-07-31 16:58:59', '2025-07-31 17:24:26'),
(58, 7, 'INV-1753964134fNe27HWB', 'Ahnaf Tahmid', 'Ayaan', 'Male', '2020-02-25', NULL, '01672399444', 'mobarakehfl@gmail.com', 'HOUSE-25/A2, UMAR ALI LANE, RAMPURA, DHAKA', '5-6 Years', NULL, NULL, '', '', 800.00, 'Bkash', '01715125883', 'CGV45DM5YA', 'assets/upload/checkout/payment/payment-1753964525-212195533424.jpg', '-1753964134ltxfyYtiSj1BdhXvn2oT', 1, 1, '1', '2', '2025-07-31 18:15:34', '2025-07-31 19:24:01'),
(60, 6, 'INV-1753964634SisLdynj', 'Mobarak', 'Hasan', 'Male', '1994-11-27', NULL, '01715125883', 'mobarakehfl@gmail.com', 'HOUSE-25/A2, UMAR ALI LANE, RAMPURA, DHAKA', 'L', NULL, NULL, '', '', 999.00, 'Nagad', '01715125883', '747LJ251', 'assets/upload/checkout/payment/payment-1753964745-709883856050.jpg', '-1753964634lGPXLPXPisV3zg0fW1EX', 1, 1, '1', '2', '2025-07-31 18:23:54', '2025-07-31 19:22:59'),
(62, 6, 'INV-1753981062tfi2vWOY', 'Bappi', 'Kanji lal', 'Male', '2025-07-31', NULL, '01747321659', 'bappikanjilal1@gmail.com', '19/C shahi manjil Singapore road madartek Dhaka 1214', 'L', NULL, NULL, '', '', 999.00, 'Bkash', NULL, NULL, NULL, '-1753981062qErJRo2XSdxf8c6pqe3W', 1, 1, '1', '2', '2025-07-31 22:57:42', '2025-08-01 01:25:22'),
(64, 7, 'INV-1753982479NIvu8HKf', 'Mdzubair', 'khan', 'Male', '1982-10-10', NULL, '01712868137', 'md.zubair.khan@hsbc.com.bd', 'Bay’s Park Heights, Level: 3 Plot: 2, Road No: 9, Dhaka Dhanmondi 1205, Bangladesh', 'XL', NULL, NULL, '', '', 800.00, 'Bkash', '01712868137', 'CGV15OXLPN', '', '-17539824799YxjjY38Tu0EhgFnRMuS', 1, 1, '1', '1', '2025-07-31 23:21:19', '2025-07-31 23:22:11'),
(65, 5, 'INV-1754021125y9MCekSz', 'Fahad', 'Hossain', 'Male', '1988-09-10', NULL, '01728047979', 'masterfahad2020@gmail.com', 'House : 07,Road:08, Block :C Mirpur 10', 'XL', NULL, NULL, '', '', 1199.00, 'Nagad', '01728047979', '747O0R0I', 'assets/upload/checkout/payment/payment-1754021527-554043315155.jpg', '-1754021125NAFOxgUWtFyD1poH5G0y', 1, 1, '1', '2', '2025-08-01 10:05:25', '2025-08-01 13:03:31'),
(66, 2, 'INV-1754038514nMywHLGo', 'Md Shakil', 'Hasan (S21ARP)', 'Male', '1997-01-11', NULL, '01535133987', 'shakilhasan898@gmail.com', 'Kawlar Jamtola Dakshinkhan, Dhaka', 'M', 'Uttara Town College', NULL, 'assets/upload/checkout/studentId/studentId-1754038514-198421780041.jpg', '', 899.00, 'Bkash', '01535133987', 'CH1662DGGI', '', '-1754038514sRcpPFyTZxJaA3XusB38', 1, 1, '1', '2', '2025-08-01 14:55:14', '2025-08-01 22:59:08'),
(67, 6, 'INV-1754059617GBZN8Z8q', 'Mohammad', 'Hares', 'Male', '1994-08-20', NULL, '01877700205', 'hares.zums@gmail.com', 'Plot 41,43 Road 5/1, Block B, Banasree, East Rampura, Dhaka', 'XL', NULL, NULL, '', '', 999.00, 'Nagad', '01834509646', '747QXG3L', '', '-1754059617779DpG6AZteWkDLcc5py', 1, 1, '1', '2', '2025-08-01 20:46:57', '2025-08-01 22:58:14'),
(68, 6, 'INV-1754061854RAhOgZsl', 'MD', 'MOHSIN', 'Male', '1995-11-30', NULL, '01620705949', 'mohsin301195@gmail.com', 'House - 417/1/2, Road - 01,  Block - C, Khilgaon, Dhaka - 1219', 'L', NULL, NULL, '', '', 999.00, 'Bkash', '01620705949', 'CH156F42BH', 'assets/upload/checkout/payment/payment-1754062002-175037589849.jpg', '-1754061854lHuiXu51nUwpCOPIy055', 1, 1, '1', '2', '2025-08-01 21:24:14', '2025-08-01 22:57:50'),
(69, 6, 'INV-1754074968RwAtuTwS', 'Abdul Kadir', 'Zilani', 'Male', '1996-06-12', NULL, '01340941744', 'ak.zilani95@gmail.com', '(2nd floor) House:38, Road:07,Block: E, Banasree,Rampura,Dhaka-1219', 'M', NULL, NULL, '', '', 999.00, 'Bkash', '01521515308', 'CGV15FXFJJ', '', '-1754074968DjdbMkdAjB6ej5bCFuFQ', 1, 1, '1', '2', '2025-08-02 01:02:48', '2025-08-02 01:03:38'),
(70, 6, 'INV-1754114847BMdaljSG', 'Mahamudul Hoque', 'Bhuiyan', 'Male', '1992-10-31', NULL, '01982400572', 'sajid_niloy@icloud.com', 'House-28, Road-1, Block-A, Aftbnagar, Dhaka', 'L – chest 42', NULL, NULL, '', '', 999.00, 'Bkash', '01982400572', 'CH206RUIU4', 'assets/upload/checkout/payment/payment-1754115056-270037118537.png', '-175411484721JiNEemGeDH8h8UsgoN', 1, 1, '1', '2', '2025-08-02 12:07:27', '2025-08-02 13:30:24'),
(71, 5, 'INV-1754140651u1sGk1lc', 'Sumon', 'Bormon', 'Male', '1983-08-09', NULL, '01716607979', 'bormon08@yahoo.com', 'H#10, R#5E, Sector#11, Uttara, Dhaka', 'S – chest 38', NULL, NULL, '', '', 1199.00, 'Bkash', NULL, NULL, NULL, '-1754140651UR5MfPppErrl7Bf3oFO3', 1, 1, '1', '0', '2025-08-02 19:17:31', '2025-08-02 19:17:31'),
(72, 5, 'INV-1754151710aPh23AUJ', 'Sumon', 'Bormon', 'Male', '1983-08-09', NULL, '01716607979', 'bormon08@yahoo.com', 'H#10, R#5E, Sector#11, Uttara, Dhaka', 'S – chest 38', NULL, NULL, '', '', 1199.00, 'Bkash', NULL, NULL, NULL, '-1754151710nMVHntQqKgBk4kZ1uR0R', 1, 1, '1', '0', '2025-08-02 22:21:50', '2025-08-02 22:21:50'),
(73, 6, 'INV-1754271989kxFBFdkC', 'Palash', 'Mazumder', 'Male', '1986-01-02', NULL, '01717041427', 'palash5271@gmail.com', '44 , Sharat Gupta Road, Narinda, Dhaka - 1100', '2XL – chest 46', NULL, NULL, '', '', 999.00, 'Nagad', NULL, NULL, NULL, '-1754271989s97WOhQVNzx4VABCBY17', 1, 1, '1', '0', '2025-08-04 07:46:29', '2025-08-04 07:46:29'),
(74, 5, 'INV-1754275708qH8RNiag', 'Fahad', 'Hossain', 'Male', '1988-09-10', NULL, '01728047979', 'masterfahad2020@gmail.com', 'House : 07, Road:08, Block: C, Mirpur 10', 'XL – chest 44', NULL, NULL, '', '', 1199.00, 'Nagad', NULL, NULL, NULL, '-17542757087YRCETVhOV5oP4wzOAUC', 1, 1, '1', '0', '2025-08-04 08:48:28', '2025-08-04 08:48:28'),
(75, 5, 'INV-1754276977iWwh2KLG', 'Sumon', 'Bormon', 'Male', '1983-08-09', NULL, '01716607979', 'bormon08@yahoo.com', 'H#10, R#5E, Sector#11, Uttara, Dhaka', 'S – chest 38', NULL, NULL, '', '', 1199.00, 'Bkash', '01716607979', 'CH428G989W', 'assets/upload/checkout/payment/payment-1754277168-971975496597.jpg', '-1754276977DscX6IGQ7JNPb9TBDljR', 1, 1, '1', '2', '2025-08-04 09:09:37', '2025-08-04 09:23:44'),
(76, 3, 'INV-1754295524BT7iTfOD', 'KANIJ', 'ISLAM', 'Female', '1992-09-24', '3723657213', '01916755184', 'ela.kanij@gmail.com', '172/1, Molla Bari,  Pushposree Kollayan Samiti, East Rampura,  Dhaka-1219', 'L – chest 42', NULL, NULL, '', 'assets/upload/checkout/uploadNID/uploadNID-1754295524-501546334495.pdf', 1099.00, 'Bkash', NULL, NULL, NULL, '-17542955249DkLNYXFqoV93J0rPQg1', 1, 1, '1', '0', '2025-08-04 14:18:44', '2025-08-04 14:18:44'),
(77, 3, 'INV-1754299436nzJYQhyf', 'KANIJ', 'ISLAM', 'Female', '1992-09-24', '3723657213', '01916755184', 'ela.kanij@gmail.com', '172/1 Molla Bari,  East Rampura, Dhaka-1219', 'L – chest 42', NULL, NULL, '', 'assets/upload/checkout/uploadNID/uploadNID-1754299436-153539947585.pdf', 1099.00, 'Bkash', NULL, NULL, NULL, '-1754299436Qm7YCw3d1bVmvmyv6eG8', 1, 1, '1', '0', '2025-08-04 15:23:56', '2025-08-04 15:23:56'),
(78, 7, 'INV-1754303494xdQPdLYh', 'SHEIKH', 'ILHAAM', 'Female', '2021-11-25', NULL, '01943717544', 'skmmborshon@gmail.com', '172/1 East Rampura, Dhaka-1212', '3–4 Years – chest 26', NULL, NULL, '', '', 800.00, 'Bkash', '01916755184', 'CH478TWANZ', 'assets/upload/checkout/payment/payment-1754303799-465444674597.png', '-1754303494RngFuhPT8NiNFEdaLixs', 1, 1, '1', '2', '2025-08-04 16:31:34', '2025-08-04 16:52:40'),
(79, 3, 'INV-17543042763tZxeL6V', 'KANIJ', 'ISLAM', 'Female', '1992-09-24', '3723657213', '01916755184', 'ela.kanij@gmail.com', '172/1 East Rampura,  Djaka-1212', 'L – chest 42', NULL, NULL, '', 'assets/upload/checkout/uploadNID/uploadNID-1754304276-750278331075.pdf', 1099.00, 'Bkash', '01916755184', 'CH478UAUGX', 'assets/upload/checkout/payment/payment-1754304516-855217883650.jpg', '-1754304276kF8MICzryH5aOz49wDgA', 1, 1, '1', '2', '2025-08-04 16:44:36', '2025-08-04 16:50:46'),
(80, 7, 'INV-1754320495Yt07AnTP', 'Md.Mubashir Hossain', 'Ayan', 'Male', '2019-10-18', NULL, '01914339877', 'shahjad229@gmail.com', 'House-16,Road-11, Block-L,South Banasree,Dhaka.', '9–10 Years – chest 32', NULL, NULL, '', '', 800.00, 'Bkash', NULL, NULL, NULL, '-17543204956PCiJpr9BhnTPCnH4T54', 1, 1, '1', '0', '2025-08-04 21:14:55', '2025-08-04 21:14:55'),
(81, 7, 'INV-1754320989TY2ktDgc', 'Md.Mubashir Hossain', 'Ayan', 'Male', '2019-10-18', NULL, '01914339877', 'shahjad229@gmail.com', 'House-16, Road-11,Block-L,South Banasree,Dhaka.', '9–10 Years – chest 32', NULL, NULL, '', '', 800.00, 'Bkash', '01914339877', 'CH4795EBR1', '', '-1754320989qmfN5VY05ycniPaCaw4w', 1, 1, '1', '2', '2025-08-04 21:23:09', '2025-08-04 22:19:19'),
(82, 6, 'INV-1754328649oQPo5Lw8', 'Palash', 'Mazumder', 'Male', '1986-01-02', NULL, '01717041427', 'palash5271@gmail.com', '44 , Sharat Gupta Road, Narinda, Dhaka - 1100.', '2XL – chest 46', NULL, NULL, '', '', 999.00, 'Bkash', NULL, NULL, NULL, '-1754328649C9QRXvDoOL1WNvJ6ZoBL', 1, 1, '1', '0', '2025-08-04 23:30:49', '2025-08-04 23:30:49'),
(83, 6, 'INV-175432942248q4erY5', 'Palash', 'Mazumder', 'Male', '1986-01-02', NULL, '01717041427', 'palash5271@gmail.com', '44 , Sharat gupta road, Narinda, Dhaka', '2XL – chest 46', NULL, NULL, '', '', 999.00, 'Bkash', '01717041427', 'CH4999GSNJ', '', '-1754329422SmoC4Mu91W1SUPrQksSo', 1, 1, '1', '2', '2025-08-04 23:43:42', '2025-08-07 18:31:48'),
(84, 1, 'INV-1754337265ZdWCi7eD', 'Md. Shakhawat', 'Hossain', 'Male', '1987-12-31', NULL, '01916842929', 'shobuj25bd@gmail.com', 'Bismillah Nibash, Beside Culvert, 2nd Floor, House#2, Road#7, Block#E, Kaderabad Housing, Mohammadpur, Dhaka#1207.', '2XL – chest 46', 'University Of Dhaka', NULL, 'assets/upload/checkout/studentId/studentId-1754337265-905841395338.jpg', '', 1099.00, 'Bkash', '01916842929', 'CH579B0VND', 'assets/upload/checkout/payment/payment-1754338083-607290016335.png', '-17543372658Qrirb18IlNCqev0qF9j', 1, 1, '1', '2', '2025-08-05 01:54:25', '2025-08-05 02:53:31'),
(85, 5, 'INV-1754371273VprmLiJY', 'AL-AMIN', 'ABIR', 'Male', '1994-09-18', NULL, '01731177866', 'alaminabir389@gmail.com', 'Raipura, Narsingdi.', 'L – chest 42', NULL, NULL, '', '', 1199.00, 'Bkash', '01731177866', 'CH589HD2MA', '', '-1754371273hcUvf1kUbDgbJTaFyJ6X', 1, 1, '1', '2', '2025-08-05 11:21:13', '2025-08-07 18:32:27'),
(86, 6, 'INV-1754375279RByy04xv', 'Md. Nayem', 'Mahmud', 'Male', '1994-10-16', NULL, '01680096008', 'nayem32196@gmail.com', '878/1,kushumbag khalpar, East Jurain, kodomtoli, Dhaka-1204', 'XL – chest 44', NULL, NULL, '', '', 999.00, 'Bkash', NULL, NULL, NULL, '-17543752794McMZHvkk8qjMqiMZJc6', 1, 1, '1', '0', '2025-08-05 12:27:59', '2025-08-05 12:27:59'),
(87, 6, 'INV-1754404952rdomvLMT', 'WEI', 'LIU', 'Male', '1997-07-24', NULL, '01752274825', 'elintlcorp@gmail.com', 'a6, navana usha, plot 53/b, road 26, gulshan 1, Dhaka', 'L – chest 42', NULL, NULL, '', '', 999.00, 'Bkash', '01752274825', 'RAKIB SIR', '', '-1754404952WZvE8wPH9FjFdaD7BjGU', 1, 1, '1', '2', '2025-08-05 20:42:32', '2025-08-05 20:44:09'),
(88, 6, 'INV-1754406288LyuX4vbt', 'XINHONG', 'HUANG', 'Male', '1990-08-16', NULL, '01781603425', 'liuwei6927@gmail.com', 'a6, navana usha, plot 53/b, road 26, gulshan 1, Dhaka', 'M – chest 40', NULL, NULL, '', '', 999.00, 'Bkash', NULL, NULL, NULL, '-1754406288CoFtfIXNPq3lgTMAEELO', 1, 1, '1', '0', '2025-08-05 21:04:48', '2025-08-05 21:04:48'),
(89, 6, 'INV-1754406386uIz88z1R', 'Safin Alam', 'seen', 'Male', '2004-10-31', NULL, '01753647352', 'seensa65@gmail.com', 'BANANI DHAKA', 'L – chest 42', NULL, NULL, '', '', 999.00, 'Bkash', '01318197480', 'CH54A0CW5U', 'assets/upload/checkout/payment/payment-1754406640-44582522199.jpg', '-17544063868pZ01qwZh4QpUBUSLLMy', 1, 1, '1', '2', '2025-08-05 21:06:26', '2025-08-06 17:51:51'),
(90, 6, 'INV-1754406610OFuXz45H', 'XINHONG', 'HUANG', 'Male', '1990-07-24', NULL, '01781603425', 'liuwei6927@gmail.com', 'a6 navana usha, plot 53/b, road 26, gulshan 1, Dhaka', 'M – chest 40', NULL, NULL, '', '', 999.00, 'Bkash', '01781603425', 'RAKIB SIR', '', '-1754406610TDEvZpwae15fU9ywiFCL', 1, 1, '1', '2', '2025-08-05 21:10:10', '2025-08-05 21:18:24'),
(91, 7, 'INV-1754406680Ym352jXA', 'Sehzeen', 'Niaz', 'Female', '2022-10-27', NULL, '01308553879', 'niazsunny13@gmail.com', 'Meradia,Khilgao', '3–4 Years – chest 26', NULL, NULL, '', '', 800.00, 'Bkash', '01308553879', 'RAKIB SIR', '', '-175440668039dKsOVXxLe9pMFvpMnJ', 1, 1, '1', '2', '2025-08-05 21:11:20', '2025-08-05 21:18:31'),
(92, 6, 'INV-1754406732nDcnUq4c', 'XINHONG', 'HUANG', 'Male', '1990-07-24', NULL, '01781603425', 'liuwei6927@gmail.com', 'a6 navana usha, plot 53/b, road 26, gulshan 1, Dhaka', 'M – chest 40', NULL, NULL, '', '', 999.00, 'Bkash', '01781603425', 'rakibsir', '', '-1754406732UxXLbHNPtFAYfxiwVMe0', 1, 1, '1', '2', '2025-08-05 21:12:12', '2025-08-05 23:07:38'),
(93, 6, 'INV-17544665474LdO08t6', 'F M', 'OHIDUZZAMAN', 'Male', '1989-06-30', NULL, '01308634463', 'fokirmoni007@gmail.com', 'House-20,Road-02,Block-G,Mirpur-01,Dhaka-1216', 'L – chest 42', NULL, NULL, '', '', 999.00, 'Bkash', NULL, NULL, NULL, '-1754466547kgWppDCQP77J4Muv04zL', 1, 1, '1', '0', '2025-08-06 13:49:07', '2025-08-06 13:49:07'),
(94, 6, 'INV-17544669883igvFOYJ', 'F M', 'OHIDUZZAMAN', 'Male', '1989-06-30', NULL, '01308634463', 'fokirmoni007@gmail.com', 'House-20,Road-02,Block-G,Mirpur-1,Dhaka-1216', 'L – chest 42', NULL, NULL, '', '', 999.00, 'Bkash', NULL, NULL, NULL, '-1754466988Gl6jKCIk0MYeDtNzBDFz', 1, 1, '1', '0', '2025-08-06 13:56:28', '2025-08-06 13:56:28'),
(95, 6, 'INV-1754467268GUFdqQ3l', 'F M', 'OHIDUZZAMAN', 'Male', '1989-06-30', NULL, '01308634463', 'fokirmoni007@gmail.com', 'House-20,Road-02,Block-G, Mirpur-1, Dhaka-1216', 'L – chest 42', NULL, NULL, '', '', 999.00, 'Bkash', '01308634463', 'CH60AK7S32', 'assets/upload/checkout/payment/payment-1754467415-278494140488.jpg', '-1754467268bVu6hilP9H9rBtmwZ7Py', 1, 1, '1', '2', '2025-08-06 14:01:08', '2025-08-06 16:30:19'),
(96, 6, 'INV-17544747885zk7KU08', 'Nasik', 'Monowar', 'Male', '1995-10-10', NULL, '01648061494', 'nasikmonowar10@gmail.com', 'House-3, Road-2, Block-J, Rampura Banasree', '2XL – chest 46', NULL, NULL, '', '', 999.00, 'Bkash', '01303129380', 'CH60ANPKC0', 'assets/upload/checkout/payment/payment-1754475095-296085449333.jpg', '-1754474788mmayjrSserSPSCJ2Ftru', 1, 1, '1', '2', '2025-08-06 16:06:28', '2025-08-06 16:30:14'),
(97, 6, 'INV-1754544639bkcffv4Y', 'F M', 'OHIDUZZAMAN', 'Male', '1989-08-07', NULL, '01308634463', 'fokirmoni007@gmail.com', 'House-20,Road-02,Block-G,Mirpur-1,Dhaka-1216', 'XL – chest 44', NULL, NULL, '', '', 999.00, 'Bkash', '01308634463', 'CH60AK7S32', 'assets/upload/checkout/payment/payment-1754544791-791037686597.jpg', '-17545446390XQpNIWavAWfaxkL5Sgh', 1, 1, '1', '2', '2025-08-07 11:30:39', '2025-08-07 12:08:10'),
(98, 7, 'INV-1754557343Wpg7r3PU', 'Arafat Rahman', 'Eyan', 'Male', '2025-08-07', NULL, '01511958845', 'arafatrahmaneyan12@gmail.com', 'Road#5,block#J, house#6, banasree, rampura', 'M – chest 40', NULL, NULL, '', '', 800.00, 'Nagad', '01611958845', '748EEQZX', '', '-1754557343RtZTcWBFu0oN73lTu4Wb', 1, 1, '1', '2', '2025-08-07 15:02:23', '2025-08-07 15:09:06'),
(99, 6, 'INV-1754625548VSm2afie', 'Md. Nayem', 'Mahmud', 'Male', '1994-10-16', NULL, '01680096008', 'nayem32196@gmail.com', '878/1,Kusumbaag, East Jurain,Kodomtoli,Dhaka-1204', 'XL – chest 44', NULL, NULL, '', '', 999.00, 'Bkash', '01822741448', 'CH85C9N9PH', 'assets/upload/checkout/payment/payment-1754625719-759097221749.jpg', '-1754625548fDLPobCgfJPIpMTRarOe', 1, 1, '1', '2', '2025-08-08 09:59:08', '2025-08-08 12:54:50'),
(100, 6, 'INV-1754628273u1Mzyny1', 'Shourov', 'Sikder', 'Male', '2001-08-08', NULL, '01478457966', 'sm206599@gmail.com', 'Gyugfujvfu', 'L – chest 42', NULL, NULL, '', '', 999.00, 'Bkash', NULL, NULL, NULL, '-1754628273QxfyPL2cg4TQ14lqiI7V', 1, 1, '1', '0', '2025-08-08 10:44:33', '2025-08-08 10:44:33'),
(101, 6, 'INV-1754628293WYQ4rQjg', 'Shourov', 'Sikder', 'Male', '2001-08-08', NULL, '01478457966', 'sm206599@gmail.com', 'Gyugfujvfu', 'L – chest 42', NULL, NULL, '', '', 999.00, 'Nagad', NULL, NULL, NULL, '-1754628293HlzwS8zknSkFLKO2WeEr', 1, 1, '1', '0', '2025-08-08 10:44:53', '2025-08-08 10:44:53'),
(102, 6, 'INV-1754628298EorSTRfp', 'Shourov', 'Sikder', 'Male', '2001-08-08', NULL, '01478457966', 'sm206599@gmail.com', 'Gyugfujvfu', 'L – chest 42', NULL, NULL, '', '', 999.00, 'Rocket', NULL, NULL, NULL, '-1754628298QvOSUGTLr0aKptbqZYrE', 1, 1, '1', '0', '2025-08-08 10:44:58', '2025-08-08 10:44:58'),
(103, 6, 'INV-1754628303cfrN7S5u', 'Shourov', 'Sikder', 'Male', '2001-08-08', NULL, '01478457966', 'sm206599@gmail.com', 'Gyugfujvfu', 'L – chest 42', NULL, NULL, '', '', 999.00, 'Upay', NULL, NULL, NULL, '-1754628303kMd6NJdb4h3Lt8tmpyg4', 1, 1, '1', '0', '2025-08-08 10:45:03', '2025-08-08 10:45:03'),
(104, 1, 'INV-1754647541G848fiGs', 'Robin', 'Sheikh', 'Male', '2025-03-25', NULL, '01814123594', 'mohamedrobin46@gmail.com', '18/1/E Akkhay das lane. Gandaria ,Dhaka -1204 Fozlul hauqe mohila college', 'L – chest 42', 'DHAKA POLYTECHNIC INSTITUTE', NULL, 'assets/upload/checkout/studentId/studentId-1754647541-709400116323.jpg', '', 1099.00, 'Bkash', '01814123594', 'CH85CJ8BX7', 'assets/upload/checkout/payment/payment-1754647802-225538947117.png', '-1754647541XwayiEkk8oTSMzSjqlJK', 1, 1, '1', '2', '2025-08-08 16:05:41', '2025-08-08 16:40:31'),
(105, 2, 'INV-1754648588wuWb6q0l', 'Arash', 'Ahmed', 'Male', '2012-04-27', NULL, '01862315391', 'sheikhrifat018600@gmail.com', 'Gandaria ,Dhaka-1204 ,Fozlul hauqe mohila College .', 'S – chest 38', 'School:Anjuman jamilur rahman islamia junior high school', NULL, '', '', 899.00, 'Bkash', '01814123594', 'CH82CJOXOK', 'assets/upload/checkout/payment/payment-1754648682-552621365391.png', '-1754648588bZkMOVX7nT0962r9idQY', 1, 1, '1', '2', '2025-08-08 16:23:08', '2025-08-08 16:42:28'),
(106, 5, 'INV-1754649088IPSHUA7A', 'Md Shahin', 'Miha', 'Male', '1991-03-01', NULL, '01842401077', 'shahinmiha29@gmail.com', 'Dakshin Khan, Dakshin khan, dhaka1230', 'L – chest 42', NULL, NULL, '', '', 1199.00, 'Nagad', '01842401077', '748J1HUR', 'assets/upload/checkout/payment/payment-1754649208-829216192744.jpg', '-1754649088foe8xMdqrJs82oF3rwg2', 1, 1, '1', '2', '2025-08-08 16:31:28', '2025-08-08 16:42:23'),
(107, 5, 'INV-17546493023xwlP43d', 'Md.Shamim Ahmed', 'Joy', 'Male', '1992-01-02', NULL, '01672639174', 'shamimahmedjoy21@gmail.com', 'Dakshin khan, Dakshin khan, Dhaka 1230.', 'XL – chest 44', NULL, NULL, '', '', 1199.00, 'Bkash', '01672639174', 'CH84CK3810', 'assets/upload/checkout/payment/payment-1754649429-530113363859.jpg', '-1754649302p5rzOnGDZTdKkDkjuwkx', 1, 1, '1', '2', '2025-08-08 16:35:02', '2025-08-08 16:42:02'),
(108, 5, 'INV-17546494440oPo5UAJ', 'Mohammad Rezwan', 'Chowdhury', 'Male', '1984-09-01', NULL, '01711080219', 'rezwanclm@gmail.com', 'House 09, Road 10, Sector 04, Uttara, Dhaka', 'XL – chest 44', NULL, NULL, '', '', 1199.00, 'Bkash', '01711080219', 'CH84CK544O', 'assets/upload/checkout/payment/payment-1754649562-790852974820.png', '-1754649444yoAm1JSnfYrchyWlK3cl', 1, 1, '1', '2', '2025-08-08 16:37:24', '2025-08-08 16:41:19'),
(109, 6, 'INV-1754663340Iss96VOf', 'Mohammad Ali', 'Ullah', 'Male', '1979-07-25', NULL, '01861696969', 'aliullah36@gmail.com', 'H # 54, R # 11, Banani', 'XL – chest 44', NULL, NULL, '', '', 999.00, 'Bkash', '01861696969', 'CH88CTCO0G', '', '-1754663340UxljptjjvVcs5IZ0yn8h', 1, 1, '1', '2', '2025-08-08 20:29:00', '2025-08-09 21:42:38'),
(110, 4, 'INV-175466370674wNvDAF', 'Anjuman', 'Ara Lucky', 'Female', '1981-12-29', '3700472586', '01861696969', 'ullahmdali69@gmail.com', 'H # 54, R # 11, Banani', '3XL – chest 48', NULL, NULL, '', 'assets/upload/checkout/uploadNID/uploadNID-1754663706-671203846049.pdf', 899.00, 'Bkash', '01861696969', 'CH89CTIUT1', '', '-1754663706z8DfpF0i1an6x0tLQjcb', 1, 1, '1', '2', '2025-08-08 20:35:06', '2025-08-09 21:43:16'),
(111, 2, 'INV-1754670202UsRbBnJj', 'Aurpo kumar', 'Mondal', 'Male', '1995-10-17', NULL, '01750019014', 'aurpokumar.ak@gmail.com', 'D block 06 no road 20 number house', '4XL – chest 50', 'Dhaka university', NULL, '', '', 899.00, 'Nagad', '01844290088', '748KVEOX', '', '-1754670202d8R1HDddFZNRCNbFYzBq', 1, 1, '1', '2', '2025-08-08 22:23:22', '2025-08-09 01:17:08'),
(112, 5, 'INV-1754674715wbAFKaEy', 'Zuhair', 'Khan', 'Male', '2009-03-11', NULL, '01769051519', 'zuhairraiyankhan@gmail.com', 'Niharika, 81 Brig Commander Bungalow, Savar Cantonment, Savar', 'M – chest 40', NULL, NULL, '', '', 1199.00, 'Bkash', NULL, NULL, NULL, '-1754674715CX8GLqj3srZJBQuBvbK3', 1, 1, '1', '0', '2025-08-08 23:38:35', '2025-08-08 23:38:35'),
(113, 5, 'INV-1754677912oinLHOqi', 'MOHAMMAD', 'LUTFAR RAHMAN', 'Male', '1984-12-31', NULL, '01626866522', 'russel2445.ad@gmail.com', '319/3, Jafrabad, Mohammadpur, Fhaka', 'M – chest 40', NULL, NULL, '', '', 1199.00, 'Bkash', NULL, NULL, NULL, '-1754677912cHWQwQGHRhhSajduhKrY', 1, 1, '1', '0', '2025-08-09 00:31:52', '2025-08-09 00:31:52'),
(114, 5, 'INV-1754679392lWKxQ2Lx', 'Zuhair', 'Khan', 'Male', '2009-11-03', NULL, '01769051519', 'zuhairraiyankhan@gmail.com', 'Niharika, 81 Brig Commander Bungalow, Savar Cantonment, Savar', 'M – chest 40', NULL, NULL, '', '', 1199.00, 'Bkash', NULL, NULL, NULL, '-1754679392TjO46T9m14Hof77Aeq9X', 1, 1, '1', '0', '2025-08-09 00:56:32', '2025-08-09 00:56:32'),
(115, 1, 'INV-1754716996PNEDN9r6', 'Mohammad', 'Sujan', 'Male', '1998-12-31', NULL, '01882466678', 'mdsujan.cu66678@gmail.com', 'Khilkhet, Dhaka', 'L – chest 42', 'Uttara University', NULL, 'assets/upload/checkout/studentId/studentId-1754716996-998328128523.pdf', '', 1099.00, 'Bkash', NULL, NULL, NULL, '-1754716996O2EwU0qx3bi7I03dQIlk', 1, 1, '1', '0', '2025-08-09 11:23:16', '2025-08-09 11:23:16'),
(116, 2, 'INV-175471814525Omqmnr', 'এইচ', 'haha', 'Male', '2025-08-10', NULL, '01811471325', 'h@gmail.com', 'haha', 'S – chest 38', 'haha', NULL, 'assets/upload/checkout/studentId/studentId-1754718145-870669782135.jpg', '', 899.00, 'Bkash', NULL, NULL, NULL, '-1754718145EaUWPcY02ddTMibWWJYH', 1, 1, '1', '0', '2025-08-09 11:42:25', '2025-08-09 11:42:25'),
(117, 4, 'INV-1754720761umnvaod7', 'Anwara', 'Shanta', 'Female', '1994-07-01', '4613347956', '01687941942', 'shnta.0701@gmail.com', 'Dakshin khan, Dakshin Khan, Dhaka.', 'XL – chest 44', NULL, NULL, '', 'assets/upload/checkout/uploadNID/uploadNID-1754720761-925637995961.jpg', 899.00, 'Bkash', NULL, NULL, NULL, '-1754720761ap5KNuwbAdVGV04whItK', 1, 1, '1', '0', '2025-08-09 12:26:01', '2025-08-09 12:26:01'),
(118, 4, 'INV-1754721166iTQ4VDps', 'Anwara', 'Shanta', 'Female', '1994-07-01', '4613347956', '01687941942', 'shnta.0701@gmail.com', 'Dhakshin khan ,Dhashkin khan ,Dhaka-1230', 'L – chest 42', NULL, NULL, '', 'assets/upload/checkout/uploadNID/uploadNID-1754721166-168587952867.jpg', 899.00, 'Bkash', '01672639174', 'CH91DA65C5', 'assets/upload/checkout/payment/payment-1754721206-503501450409.jpg', '-1754721166V6VCL8plJQ73X1s9LD7q', 1, 1, '1', '2', '2025-08-09 12:32:46', '2025-08-09 13:56:40'),
(119, 2, 'INV-17547214442WhL2Qi4', 'Shafayat', 'Hossen', 'Male', '2005-10-14', NULL, '01615318575', 'shnta.0701@gmail.com', 'Dhakshin khan ,Dhakshin khan ,Dhaka-1230', 'L – chest 42', 'Rajuk uttara model college', NULL, 'assets/upload/checkout/studentId/studentId-1754721444-350404240977.jpg', '', 899.00, 'Bkash', '01672639174', 'CH95DAL2CH', 'assets/upload/checkout/payment/payment-1754721553-279522799406.jpg', '-1754721444fCjKyFMT620OoeZBaj1Z', 1, 1, '1', '2', '2025-08-09 12:37:24', '2025-08-09 13:57:00'),
(120, 5, 'INV-1754730934w8oRFblq', 'MD AZLAN', 'JOHAR', 'Male', '1985-09-21', NULL, '01718064679', 'ssf9225@yahoo.com', 'Falcon tower, BAF OFFICERS mess Tejgaon, near prime Ministers office', 'L – chest 42', NULL, NULL, '', '', 1199.00, 'Bkash', '01931739904', 'CH97DF0UL3', '', '-1754730934frzcSUOt7rIUvBcfM0wn', 1, 1, '1', '2', '2025-08-09 15:15:34', '2025-08-10 03:58:42'),
(121, 4, 'INV-1754737354JiYeE1kV', 'Amreen', 'Hossain', 'Female', '1998-03-30', '8715158807', '01730011034', 'amreenhossain.ah@gmail.com', '86 Park Road, Baridhara, 2nd floor', 'XL – chest 44', NULL, NULL, '', '', 899.00, 'Bkash', NULL, NULL, NULL, '-1754737354RPyCA2lku87v7XJnjsPM', 1, 1, '1', '0', '2025-08-09 17:02:34', '2025-08-09 17:02:34'),
(122, 6, 'INV-1754738170IDLCZPCG', 'Amiran', 'Hossain', 'Female', '1995-10-29', NULL, '01701217107', 'hossainamiran@gmail.com', 'hs 10a, rd 81 gulshan 2', 'L – chest 42', NULL, NULL, '', '', 999.00, 'Bkash', NULL, NULL, NULL, '-1754738170eJF4RPrz4ptmKsQ2qsga', 1, 1, '1', '0', '2025-08-09 17:16:10', '2025-08-09 17:16:10'),
(123, 6, 'INV-1754738357gyHsVEhC', 'Amiran', 'Hossain', 'Female', '1995-10-29', NULL, '01701217107', 'hossainamiran@gmail.com', 'rd 81, gulshan 2', 'L – chest 42', NULL, NULL, '', '', 999.00, 'Bkash', '01701217103', 'CH93DIIYEL', 'assets/upload/checkout/payment/payment-1754738730-331162549135.jpg', '-1754738357OGJkKRUzhnhC1ChsXT1m', 1, 1, '1', '2', '2025-08-09 17:19:17', '2025-08-10 03:58:13'),
(124, 4, 'INV-1754738481Z23SBHsS', 'Amreen', 'Hossain', 'Female', '1998-03-30', '8715158807', '01730011034', 'amreenhossain.ah@gmail.com', '86 Park Road, Baridhara, 2nd floor', 'XL – chest 44', NULL, NULL, '', 'assets/upload/checkout/uploadNID/uploadNID-1754738481-898650318830.jpg', 899.00, 'Bkash', '01701217103', 'CH93DIT9JZ', 'assets/upload/checkout/payment/payment-1754739187-546568632273.jpg', '-1754738481WsqQdEEJhou6WasyImme', 1, 1, '1', '2', '2025-08-09 17:21:21', '2025-08-10 03:56:16'),
(125, 2, 'INV-1754745777AQ9koIvM', 'Mir Nazmus', 'Sadat', 'Male', '2002-11-23', NULL, '01611399397', 'mirsadat00.bd@gmail.com', 'Kudrat E khuda Hostel , Dhaka University,  Hazaribagh', 'XL – chest 44', 'Dhaka University', NULL, 'assets/upload/checkout/studentId/studentId-1754745777-188665638019.jpg', '', 899.00, 'Bkash', '01611399397', 'CH97DN724N', '', '-1754745777xjfyPIVUVneEPuhyQGs7', 1, 1, '1', '2', '2025-08-09 19:22:57', '2025-08-10 03:55:42'),
(126, 2, 'INV-1754745935Y3gL7oty', 'Mohammad  Ashraful', 'Islam', 'Male', '2002-01-26', NULL, '01881432017', 'mdashraful-2020017305@ilet.du.ac.bd', 'Shahid Sergeant Zahurul Haq Hall,University of Dhaka', 'XL – chest 44', 'University of Dhaka', NULL, 'assets/upload/checkout/studentId/studentId-1754745935-364888753805.jpg', '', 899.00, 'Bkash', '01881432017', 'CH97DN9SJF', '', '-1754745935qkauGjlK5EbhyOJKDted', 1, 1, '1', '2', '2025-08-09 19:25:35', '2025-08-09 21:33:30'),
(127, 2, 'INV-17547497361ud4sGAP', 'Safin Alam', 'seen', 'Male', '2004-10-31', NULL, '01753647352', 'seensa65@gmail.com', 'BANANI DHAKA', 'L – chest 42', 'University Of Scholars', NULL, 'assets/upload/checkout/studentId/studentId-1754749736-170348941698.jpg', '', 899.00, 'Bkash', '01318197480', 'CH98DQ5HU2', 'assets/upload/checkout/payment/payment-1754749978-948010387664.jpg', '-1754749736ETDghOXZ2v14gTeSpCS1', 1, 1, '1', '4', '2025-08-09 20:28:56', '2025-08-09 21:55:21'),
(128, 2, 'INV-1754763603jzfUKl3g', 'MD', 'ASADUZZAMAN', 'Male', '2014-02-02', NULL, '01719657333', 'shobuznoyontara@gmail.com', '123/5, South Bishil', 'XL – chest 44', 'dfdfdf', NULL, 'assets/upload/checkout/studentId/studentId-1754763603-508706728031.jpg', '', 899.00, 'Bkash', NULL, NULL, NULL, '-17547636037XmT6z4S3UwUNqcW5mNT', 1, 1, '1', '0', '2025-08-10 00:20:03', '2025-08-10 00:20:03'),
(129, 6, 'INV-1754798976uTtOooBw', 'Mohammed', 'Mahabubur Rahman', 'Male', '1980-10-10', NULL, '01715118239', 'mahabub96@gmail.com', 'Banani, Dhaka', 'XL – chest 44', NULL, NULL, '', '', 999.00, 'Bkash', '01715118239', '01686644292', '', '-1754798976uE5aOQcfM4jz7EhsFSln', 1, 1, '1', '1', '2025-08-10 10:09:36', '2025-08-10 10:10:51'),
(130, 6, 'INV-1754799478aowSHHgQ', 'Fahim', 'Ahmed', 'Male', '1985-05-13', NULL, '01755532610', 'sffeahmed@gmail.com', 'Banani Dhaka', '3XL – chest 48', NULL, NULL, '', '', 999.00, 'Bkash', '01719088303', 'CHA9E3GAZL', '', '-1754799478bUHy8s1GZDHp4cmTD8tB', 1, 1, '1', '2', '2025-08-10 10:17:58', '2025-08-10 12:46:59'),
(131, 5, 'INV-1754803097e119n6yk', 'ASHIKUZZAMAN', 'ASHIKUZZAMAN', 'Male', '1989-08-20', NULL, '01735094215', 'ashik4215@yahoo.com', 'Malibagh, Ramna, Dhaka', 'M – chest 40', NULL, NULL, '', '', 1199.00, 'Bkash', '01735094215', 'CHA9E5PGOF', 'assets/upload/checkout/payment/payment-1754803384-896974244253.png', '-1754803097VXBq2ZgXRtLze5hHrc8Y', 1, 1, '1', '2', '2025-08-10 11:18:17', '2025-08-10 12:46:24'),
(132, 2, 'INV-1754805614HAgwaWmX', 'Md. Roufir', 'Rahid', 'Male', '1997-08-10', NULL, '01713782044', 'runwithalin@gmail.com', '332/1, haji sattar sarani, west shewra para, kamrul, dhaka', 'M – chest 40', 'Carmichael college, rangpur', NULL, 'assets/upload/checkout/studentId/studentId-1754805614-379122720146.png', '', 899.00, 'Rocket', NULL, NULL, NULL, '-1754805614lWJXxKAwUnaIPqrWHBkl', 1, 1, '1', '0', '2025-08-10 12:00:14', '2025-08-10 12:00:14'),
(133, 6, 'INV-1754806146D9ZqKsz2', 'Muhammad', 'Mostafa', 'Male', '1998-08-10', NULL, '01929652368', 'runwithalin@gmail.com', '1000/1, orbit goli, east shewra para, kafrul, dhaka.', 'M – chest 40', NULL, NULL, '', '', 999.00, 'Rocket', '01713782044', '01929-652368', 'assets/upload/checkout/payment/payment-1754806319-644364468057.png', '-1754806146BKB9EoFfZAhDXt2fhwYb', 1, 1, '1', '1', '2025-08-10 12:09:06', '2025-08-10 12:11:59'),
(134, 6, 'INV-1754817038qhhEJJRo', 'MOHAMMAD TAUHIDUR', 'RAHAMAN', 'Male', '1983-02-14', NULL, '01913648439', 'tauhid.rajbari@gmail.com', 'Office of the Commissioner, Dhaka - 1st 12 floor Government Building, Segun Bagicha, Dhaka, 1000', 'L – chest 42', NULL, NULL, '', '', 999.00, 'Bkash', '01913648439', 'CHA9EDUA4N', '', '-1754817038ssjd9PZqSlj7h40Ibwap', 1, 1, '1', '2', '2025-08-10 15:10:38', '2025-08-10 17:14:04'),
(135, 2, 'INV-1754817849bMLczHNj', 'MD. ZAHIDUL', 'ISLAM', 'Male', '2000-01-01', NULL, '01400335532', 'zahidul.personal@gmail.com', 'Office of the Commissioner, Dhaka - 1st 12 floor Government Building, Segun Bagicha, Dhaka, 1000', 'L – chest 42', 'Habibullah Bahar College', NULL, 'assets/upload/checkout/studentId/studentId-1754817849-461012707959.pdf', '', 899.00, 'Bkash', '01913648439', 'CHA4EE6BC2', '', '-1754817849dcpjmFdrbDw1Ld4Vq8F4', 1, 1, '1', '2', '2025-08-10 15:24:09', '2025-08-10 17:13:52'),
(136, 2, 'INV-1754824180Vqffm4xc', 'Mahabubul Haque', 'Chowdhury', 'Male', '2002-09-20', NULL, '01616778295', 'arman.chowdhuryyyyy@gmail.com', '14/a helen view, Singapore road madartake bashabo Dhaka', 'M – chest 40', 'Dania College', NULL, 'assets/upload/checkout/studentId/studentId-1754824180-400203804230.jpg', '', 899.00, 'Bkash', '01798527666', 'CHA9EHFBH5', 'assets/upload/checkout/payment/payment-1754824480-233940859808.jpg', '-1754824180y9eXI0j30VhnQVWgOIeS', 1, 1, '1', '2', '2025-08-10 17:09:40', '2025-08-10 20:12:50'),
(137, 5, 'INV-175483382250jF7OME', 'Sanjoy', 'Ghosh', 'Male', '1992-09-02', NULL, '01714203605', 'passionatesanjoy@gmail.com', '15,mayakanan,basabo,sabujbagh, Dhaka-1214', 'XL – chest 44', NULL, NULL, '', '', 1199.00, 'Bkash', '01676418329', 'CHA4EOHMKC', 'assets/upload/checkout/payment/payment-1754834130-56431566028.jpg', '-1754833822pLO4X3CNoLUJF8r3ipkA', 1, 1, '1', '2', '2025-08-10 19:50:22', '2025-08-12 02:03:49'),
(138, 1, 'INV-1754834198gTHVecek', 'Mohammad', 'Sujan', 'Male', '1998-12-31', NULL, '01882466678', 'mdsujan.cu66678@gmail.com', 'Khilkhet, Dhaka', 'L – chest 42', 'Uttara University', NULL, 'assets/upload/checkout/studentId/studentId-1754834198-223852448827.pdf', '', 1099.00, 'Nagad', NULL, NULL, NULL, '-1754834198OQNVnXxWyKP18NL7ZmMa', 1, 1, '1', '0', '2025-08-10 19:56:38', '2025-08-10 19:56:38'),
(139, 1, 'INV-1754834290dPwSEODw', 'Mohammad', 'Sujan', 'Male', '1998-12-31', NULL, '01882466678', 'mdsujan.cu66678@gmail.com', 'Khilkhet, Dhaka', 'L – chest 42', 'Uttara University', NULL, 'assets/upload/checkout/studentId/studentId-1754834290-904280643036.pdf', '', 1099.00, 'Bkash', NULL, NULL, NULL, '-1754834290owGDMAF4y33nN5rlbLr5', 1, 1, '1', '0', '2025-08-10 19:58:10', '2025-08-10 19:58:10'),
(140, 1, 'INV-1754834750vRGTiWve', 'Mohammad', 'Sujan', 'Male', '1998-12-31', NULL, '01882466678', 'mdsujan.cu66678@gmail.com', 'Khilkhet, Dhaka', 'L – chest 42', 'Uttara University', NULL, 'assets/upload/checkout/studentId/studentId-1754834750-694382144250.pdf', '', 1099.00, 'Bkash', NULL, NULL, NULL, '-1754834750pJqExtEXThu4mheLyCgi', 1, 1, '1', '0', '2025-08-10 20:05:50', '2025-08-10 20:05:50'),
(141, 1, 'INV-1754834933ZUQ6N75M', 'Mohammad', 'Sujan', 'Male', '1998-12-31', NULL, '01882466678', 'mdsujan.cu66678@gmail.com', 'Khilkhet, Dhaka', 'L – chest 42', 'Uttara University', NULL, 'assets/upload/checkout/studentId/studentId-1754834933-851621294962.pdf', '', 1099.00, 'Bkash', '01882466678', 'CHA2EP6NWC', 'assets/upload/checkout/payment/payment-1754835024-218819936576.png', '-1754834933nhoLo5wYpJxhyx9p2bMk', 1, 1, '1', '2', '2025-08-10 20:08:53', '2025-08-10 20:12:05'),
(142, 2, 'INV-1754835793ZYJDy06j', 'SINHA', 'TARAFDER', 'Male', '2007-06-07', NULL, '01879724440', 'sinhasinha519@gmail.com', 'Sankipara Sesh Mor, Sadar, Mymensingh', 'L – chest 42', 'Cantonment public school and College, momenshahi', NULL, 'assets/upload/checkout/studentId/studentId-1754835793-862991171786.jpg', '', 899.00, 'Nagad', '01844399673', '748T0Z9Q', 'assets/upload/checkout/payment/payment-1754836225-630162624358.jpg', '-1754835793kSADQtIxyYVxwAPEB2kC', 1, 1, '1', '2', '2025-08-10 20:23:13', '2025-08-12 06:08:14'),
(143, 6, 'INV-1754836241igNJi5X0', 'Md.Mitu', 'Sana', 'Male', '1990-08-04', NULL, '01794097877', 'Mmisa5871@gmail.com', 'Dakshin Khan, Dakshin khan, Dhaka 1230', 'L – chest 42', NULL, NULL, '', '', 999.00, 'Bkash', '01842401077', 'CHA7EQES4V', 'assets/upload/checkout/payment/payment-1754836374-517082798634.jpg', '-1754836241R0NOzr2rQImFYyJ4sAok', 1, 1, '1', '2', '2025-08-10 20:30:41', '2025-08-10 21:49:20'),
(144, 2, 'INV-1754836714HE6cpfsX', 'MD. RAFIUL HASAN', 'SIJAN', 'Male', '2007-09-26', NULL, '01844399673', 'rafiulhasansijan@gmail.com', 'Sankipara, Sesh Mor,  Sadar,  Mymensingh', 'L – chest 42', 'Cantonment Public School And College, Momenshahi', NULL, 'assets/upload/checkout/studentId/studentId-1754836714-206019757361.jpg', '', 899.00, 'Nagad', '01844399673', '748T3MHW', 'assets/upload/checkout/payment/payment-1754836903-648280568229.jpg', '-1754836714DRbln56VFlisRbQMM6Ir', 1, 1, '1', '2', '2025-08-10 20:38:34', '2025-08-12 06:12:58'),
(145, 6, 'INV-1754839144SBLzfjgB', 'Mohammed', 'Mahabubur Rahman', 'Male', '1980-10-10', NULL, '01715118239', 'mahabub96@gmail.com', 'Banani, Dhaka', 'XL – chest 44', NULL, NULL, '', '', 999.00, 'Bkash', '01715118239', '01686644292', '', '-1754839144mbKIpWNbFcR4gFP61k7f', 1, 1, '1', '1', '2025-08-10 21:19:04', '2025-08-10 21:19:42'),
(146, 5, 'INV-1754839438N9xXYkbR', 'Rafsan', 'Ahmed', 'Male', '2004-11-19', NULL, '01926445064', 'nurulazimkhan6@gmail.com', 'Dhaka', 'M – chest 40', NULL, NULL, '', '', 1199.00, 'Bkash', '8864', 'CH8BSOQI05', 'assets/upload/checkout/payment/payment-1754839546-40429208714.jpg', '-1754839438WRhy2gCpCeTuOxIyv7Lp', 1, 1, '1', '1', '2025-08-10 21:23:58', '2025-08-10 21:25:46'),
(147, 4, 'INV-1754839811TZZhE6ci', 'Mohammad', 'Ali', 'Male', '1986-08-21', '1901991008', '01861696969', 'aliullah36@gmail.com', 'bsnani', 'XL – chest 44', NULL, NULL, '', '', 899.00, 'Bkash', NULL, NULL, NULL, '-1754839811v6A3HF3eRhcrzcqP3Zgm', 1, 1, '1', '0', '2025-08-10 21:30:11', '2025-08-10 21:30:11'),
(148, 5, 'INV-1754843758Y4c4Bdkd', 'Md', 'Monirul Islam', 'Male', '1983-02-15', NULL, '01715726529', 'monir777723@gmail.com', 'House no. 16, Road no. 16, sector 03 Uttara Dhaka', 'XL – chest 44', NULL, NULL, '', '', 1199.00, 'Bkash', '01715726529', 'CHA7EVMKR3', 'assets/upload/checkout/payment/payment-1754843885-284030923881.jpg', '-1754843758vhK6UGnfEbjkePGijdTt', 1, 1, '1', '2', '2025-08-10 22:35:58', '2025-08-10 22:48:18'),
(149, 6, 'INV-1754844457PFB7W6ru', 'Asif', 'Ahmed', 'Male', '2000-03-17', NULL, '01824400698', 'asifahmedd2002@gmail.com', 'Dhaka', 'L – chest 42', NULL, NULL, '', '', 999.00, 'Bkash', '6663', 'CH6L0PMZEY', '', '-1754844457vNSarrjTXjLjrbgu1j0C', 1, 1, '1', '1', '2025-08-10 22:47:37', '2025-08-10 22:48:27'),
(150, 5, 'INV-17548468072unmYo2q', 'Moinul Hosain', 'Mahim', 'Male', '1998-11-28', NULL, '01621249380', 'armankabirr15@gmail.com', 'Mirpur Dhaka', 'M – chest 40', NULL, NULL, '', '', 1199.00, 'Nagad', NULL, NULL, NULL, '-1754846807DLlykQvhyeTkvSz44TdR', 1, 1, '1', '0', '2025-08-10 23:26:47', '2025-08-10 23:26:47'),
(151, 5, 'INV-1754846860Pl5OU4NJ', 'Moinul Hosain', 'Mahim', 'Male', '1998-11-28', NULL, '01621249380', 'armankabirr15@gmail.com', 'Mirpur Dhaka', 'M – chest 40', NULL, NULL, '', '', 1199.00, 'Bkash', '0924', 'CH07LMPVZ6', '', '-1754846860eNZESJcec71HyMKD1Mrp', 1, 1, '1', '1', '2025-08-10 23:27:40', '2025-08-10 23:28:05'),
(152, 6, 'INV-1754847916cZJyQcjI', 'Saymon', 'Khan', 'Male', '2005-12-23', NULL, '01842387674', 'saymon2010tuhin@gmail.com', 'Cumilla', 'M – chest 40', NULL, NULL, '', '', 999.00, 'Bkash', '89076', 'CH94R71IZM', '', '-175484791617wVmGVvjkakGVA27sJP', 1, 1, '1', '1', '2025-08-10 23:45:16', '2025-08-10 23:46:05'),
(153, 2, 'INV-17548484909JdhGt37', 'Mohammad Shajid', 'Rafan', 'Male', '2005-11-14', NULL, '01711441517', 'shahidul0471@gmail.com', 'Wapda officers quater, poribag, Dhaka', 'L – chest 42', 'Ahsanullah University Of Science and Technology', NULL, 'assets/upload/checkout/studentId/studentId-1754848490-767745616336.jpg', '', 899.00, 'Bkash', '01711441517', 'CHB8EY3NZO', 'assets/upload/checkout/payment/payment-1754850526-351003593948.jpg', '-1754848490xHIjEsk5js7bxpeDZ104', 1, 1, '1', '2', '2025-08-10 23:54:50', '2025-08-11 00:41:43'),
(154, 5, 'INV-1754848576WY62CE9g', 'Modammad', 'Sumon', 'Male', '1996-12-20', NULL, '01903579117', 'acholkhan40@gmail.com', 'Dhaka', 'L – chest 42', NULL, NULL, '', '', 1199.00, 'Bkash', '7533', 'CHQR4WN0UL', '', '-1754848576sJbJ7pyxLuKtcC18F71L', 1, 1, '1', '1', '2025-08-10 23:56:16', '2025-08-10 23:57:50'),
(155, 4, 'INV-1754854114scDk8Ktm', 'Fairoza', 'Islam', 'Female', '2000-12-29', '6008611060', '01324534998', 'fairoza990@gmail.com', 'Banani , F block, road-7', 'M – chest 40', NULL, NULL, '', 'assets/upload/checkout/uploadNID/uploadNID-1754854114-216626562117.jpg', 899.00, 'Bkash', NULL, NULL, NULL, '-17548541144y41ZIci6lAs1fzLn3Kc', 1, 1, '1', '0', '2025-08-11 01:28:34', '2025-08-11 01:28:34'),
(156, 5, 'INV-1754854804f6aYtdnn', 'Abdullah-Al-', 'Asem', 'Male', '1987-10-30', NULL, '01711396176', 'asem.abdullah@gmail.com', 'East Bashabo, Dhaka-1214', 'M – chest 40', NULL, NULL, '', '', 1199.00, 'Bkash', '01711396176', 'CHB3EYYC8V', '', '-1754854804IbWKIhWToiXQ7kAULpnC', 1, 1, '1', '2', '2025-08-11 01:40:04', '2025-08-12 02:02:53'),
(157, 2, 'INV-1754858018VW5hjsUu', 'Rasel', 'Mia', 'Male', '2001-08-11', NULL, '01828317009', 'rishatshantorasel@gmail.com', 'H#5, R#4,Nikunja-2, Khilkhet, Dhaka-1229', 'XL – chest 44', 'Uttara Town College', NULL, 'assets/upload/checkout/studentId/studentId-1754858018-221152345.jpg', '', 899.00, 'Nagad', NULL, NULL, NULL, '-17548580184aZoYgtGF7ud96spHS5V', 1, 1, '1', '0', '2025-08-11 02:33:38', '2025-08-11 02:33:38');
INSERT INTO `orders` (`id`, `event_id`, `invoice`, `firstName`, `lastName`, `gender`, `date_of_birth`, `nid`, `phone`, `email`, `address`, `tshirt`, `institute`, `image`, `studentId`, `uploadNID`, `amount`, `payment_method`, `account_number`, `transactionId`, `transaction_image`, `slug`, `is_active`, `is_seen`, `status`, `payment_status`, `created_at`, `updated_at`) VALUES
(158, 5, 'INV-1754869193fleItXPr', 'Md Moinul', 'Howue', 'Male', '1977-03-10', NULL, '01552303373', 'masudgv@gmail.com', 'KA 18 A Rasulbag mohakhali Dhaka', 'L – chest 42', NULL, NULL, '', '', 1199.00, 'Bkash', '01552303373', 'BGXTREF', '', '-1754869193sInRhsVFv9iDwjIr7dY1', 1, 1, '1', '2', '2025-08-11 05:39:53', '2025-08-12 16:49:33'),
(159, 6, 'INV-17548802839mV7xvzV', 'Md Mosfaqur', 'Rahaman', 'Male', '1989-12-31', NULL, '01799782782', 'mushfiqur888@gmail.com', '65/K Shaymoli PC Culture Housing Society, Road No: 03, Dhaka 1207', '4XL – chest 50', NULL, NULL, '', '', 999.00, 'Bkash', NULL, NULL, NULL, '-1754880283VXoCmkRl1RKOBsHDv46Z', 1, 1, '1', '0', '2025-08-11 08:44:43', '2025-08-11 08:44:43'),
(160, 6, 'INV-1754880327j2xmZr2F', 'Md Mosfaqur', 'Rahaman', 'Male', '1989-12-31', NULL, '01799782782', 'mushfiqur888@gmail.com', '65/K Shaymoli PC Culture Housing Society, Road No: 03, Dhaka 1207', '4XL – chest 50', NULL, NULL, '', '', 999.00, 'Bkash', NULL, NULL, NULL, '-1754880327Rc9dgWYZgzr12eAYR8ga', 1, 1, '1', '0', '2025-08-11 08:45:27', '2025-08-11 08:45:27'),
(161, 6, 'INV-1754883966j0RmxiJo', 'Mosharrof', 'Hosain', 'Male', '1997-10-07', NULL, '01774656830', 'mhosain673@gmail.com', 'Kalabagan, Dhaka', 'M – chest 40', NULL, NULL, '', '', 999.00, 'Bkash', '01774656830', 'Mosharrof', '', '-1754883966Cz4dAvCfLUzmCluT6QuB', 1, 1, '1', '2', '2025-08-11 09:46:06', '2025-08-11 10:45:18'),
(162, 5, 'INV-1754887398JZXhJKhG', 'Md. Khorshed', 'Alam', 'Male', '1972-06-09', NULL, '01717116870', 'khorshedalam0609@gmail.com', 'College taylors ant fabrics Azimpur Uttara Dhaka', 'M – chest 40', NULL, NULL, '', '', 1199.00, 'Bkash', NULL, NULL, NULL, '-1754887398MJ5u381ig0AAAnTSySSz', 1, 1, '1', '0', '2025-08-11 10:43:18', '2025-08-11 10:43:18'),
(164, 5, 'INV-1754887767wlDYcdS5', 'Mosharrof', 'Hosain', 'Male', '1997-10-07', NULL, '01774656830', 'mhosain673@gmail.com', 'Kalabagan, Dhaka', 'M – chest 40', NULL, NULL, '', '', 1199.00, 'Bkash', '01774656830', 'Mosharrof', '', '-1754887767M3yOD3JcI7vc0l8WtW6z', 1, 1, '1', '1', '2025-08-11 10:49:27', '2025-08-11 10:49:33'),
(165, 7, 'INV-1754887973SsuKBQYi', 'Mosharrof', 'Hosain', 'Male', '1997-10-07', NULL, '01774656830', 'mhosain673@gmail.com', 'Kalabagan, Dhaka', 'M – chest 40', NULL, NULL, '', '', 800.00, 'Bkash', '01774656830', 'Mosharrof', '', '-1754887973EQkLuolqvZYVDDU5sUw1', 1, 1, '1', '1', '2025-08-11 10:52:53', '2025-08-11 10:52:59'),
(166, 7, 'INV-1754888078GT0VXrCj', 'Mosharrof', 'Hosain', 'Male', '1997-10-07', NULL, '01774656830', 'mhosain673@gmail.com', 'Kalabagan, Dhaka', 'M – chest 40', NULL, NULL, '', '', 800.00, 'Bkash', '01774656830', 'Mosharrof', '', '-1754888078SHj0HpaBxdBzEJpXqtFQ', 1, 1, '1', '1', '2025-08-11 10:54:38', '2025-08-11 10:54:45'),
(167, 5, 'INV-1754912697SuBzSFhY', 'MD.', 'Oli', 'Male', '1994-06-03', NULL, '01884619927', 'mdoliullah842@gmail.com', 'Racecourse, Cumilla city, Cumilla', 'L – chest 42', NULL, NULL, '', '', 1199.00, 'Nagad', '01852191548', '748WNSX6', 'assets/upload/checkout/payment/payment-1754912912-530665464748.jpg', '-1754912697wEj4Ff3KOhAvpbPbbRmh', 1, 1, '1', '2', '2025-08-11 17:44:57', '2025-08-11 21:35:12'),
(168, 6, 'INV-1754936009sBvotYjU', 'MD', 'SHORIF', 'Male', '2000-12-31', NULL, '01770197705', 'shoriful672@gmail.com', 'Road 04. House 57.Block C .Banani 1213 Dhaka', 'L – chest 42', NULL, NULL, '', '', 999.00, 'Bkash', '01770197705', 'CHC7FWQEK5', 'assets/upload/checkout/payment/payment-1754936085-445417041707.png', '-17549360095o3HFpamKaUkdnz716Qt', 1, 1, '1', '2', '2025-08-12 00:13:29', '2025-08-12 00:28:57'),
(169, 5, 'INV-1754972310zflsummH', 'BIDYUT', 'PAL', 'Male', '1987-09-08', NULL, '01711033238', 'bpal.ru.mse@gmail.com', 'ZN Tower , Eastern Bank , Gulsan 1, Dhaka', 'M – chest 40', NULL, NULL, '', '', 1199.00, 'Bkash', NULL, NULL, NULL, '-1754972310zsip1ZenMO6e6akOCZku', 1, 1, '1', '0', '2025-08-12 10:18:30', '2025-08-12 10:18:30'),
(170, 5, 'INV-1754972535lvX9dz8O', 'BIDYUT', 'PAL', 'Male', '1987-09-08', NULL, '01711033238', 'dipto.du24@gmail.com', 'ZN Tower , Eastern Bank , Gulsan 1, Dhaka', 'M – chest 40', NULL, NULL, '', '', 1199.00, 'Bkash', '01338184689', 'CHC7G2UA0J', 'assets/upload/checkout/payment/payment-1754972683-650560865439.jpg', '-17549725350EEoVJOu5PIrfBNTglWl', 1, 1, '1', '2', '2025-08-12 10:22:15', '2025-08-12 17:09:53'),
(171, 4, 'INV-1754985986zF1bQmto', 'Suma', 'Akter', 'Female', '1999-09-26', '2861313233', '01944537371', 'suma20922@gmail.com', '21/3 Baitul aman housing', 'XL – chest 44', NULL, NULL, '', 'assets/upload/checkout/uploadNID/uploadNID-1754985986-930883109049.jpg', 899.00, 'Bkash', NULL, NULL, NULL, '-17549859867Z0N7kYALth3QAVgNwDm', 1, 1, '1', '0', '2025-08-12 14:06:26', '2025-08-12 14:06:26'),
(172, 4, 'INV-1754994935qtVqNweE', 'suma', 'Akter', 'Female', '1999-09-26', '2690243026832', '01944537371', 'suma20922@gmail.com', '21/3 Bitul Aman Housing,Road no:05', 'XL – chest 44', NULL, NULL, '', 'assets/upload/checkout/uploadNID/uploadNID-1754994935-624862598263.jpg', 899.00, 'Bkash', '01944537371', 'CHC4GERCBE', 'assets/upload/checkout/payment/payment-1754995105-292435133896.jpg', '-1754994935HIQE2KswQcabQDbQg1sX', 1, 1, '1', '2', '2025-08-12 16:35:35', '2025-08-12 23:18:24'),
(173, 6, 'INV-1755014617cmz2Q52W', 'Arif', 'Palash', 'Male', '1985-08-16', NULL, '01730338490', 'bupalash@yahoo.com', 'Aftabnagor', 'M – chest 40', NULL, NULL, '', '', 999.00, 'Bkash', '01730338490', 'CHC5GRYT77', '', '-1755014617niQmBTarZhXWDCJVc3hc', 1, 1, '1', '2', '2025-08-12 22:03:37', '2025-08-12 23:31:03'),
(174, 6, 'INV-1755072184PGXhTxDu', 'Md. Arif', 'Hossain', 'Male', '1996-03-13', NULL, '01788832762', 'arifhossain2762@gmail.com', 'Kawlar, Dakshinkhan,  Dhaka', 'M – chest 40', NULL, NULL, '', '', 999.00, 'Bkash', '01535133987', 'CHD4H8ZVY4', 'assets/upload/checkout/payment/payment-1755072298-627255737777.png', '-1755072184Usoka31EhIrWOdhWaxp0', 1, 1, '1', '1', '2025-08-13 14:03:04', '2025-08-13 14:04:58'),
(175, 6, 'INV-17550877865ZqYAeRh', 'Ahsanul', 'Haque', 'Male', '1974-09-15', NULL, '01975020119', 'ahsan1509@gmail.com', 'h 18/a, R 16, sector 4 uttara', 'L – chest 42', NULL, NULL, '', '', 999.00, 'Bkash', '01861010103', 'chapol', '', '-1755087786URkegYd9v4kLwtPdLviY', 1, 1, '1', '2', '2025-08-13 18:23:06', '2025-08-13 18:31:03'),
(176, 6, 'INV-1755088051ZZAk3GmC', 'Md. Moshiur', 'Rahman', 'Male', '1973-11-30', NULL, '01712021308', 'info@mtscorporation.net', 'h 73, f2b, asa nibash, east rajabaxar', 'XL – chest 44', NULL, NULL, '', '', 999.00, 'Bkash', '01861010103', 'chapol', '', '-1755088051oTmnGqiYuc9HfP5Wgju5', 1, 1, '1', '2', '2025-08-13 18:27:31', '2025-08-13 18:30:59');

-- --------------------------------------------------------

--
-- Table structure for table `partners`
--

CREATE TABLE `partners` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `status` int(11) NOT NULL DEFAULT 2 COMMENT '0 = Draft',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Super Admin', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(2, 'Admin', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(3, 'Editor', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(4, 'Manager ', '2025-07-03 05:17:46', '2025-07-03 05:17:46');

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `desc` text NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `status` int(11) NOT NULL DEFAULT 0,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('895brDKQAl8BtZomcowy5uA8lpt0iht8TfAM0K9n', 1, '103.58.73.129', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoieEtsZjFyT0J0VTV6NlRlWVlxaDIzZ283ZWlSaXlUUzhjWXlKOXUxTSI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjk6Il9wcmV2aW91cyI7YToxOntzOjM6InVybCI7czo3MToiaHR0cHM6Ly92ZWxvY2l0aWJkLmNvbS9hZG1pbi9vcmRlci9zaG93Ly0xNzU0NzIxMTY2VjZWQ0w4cGxKUTczWDFzOUxEN3EiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1755099000),
('a4PXuWPpSKP6Muzu5jAesgZULC4KlF3sVKCcOc3w', 1, '103.76.44.201', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiemlyWGNEOGZBcmdCbm5NNUx2STAycEtGWUhRRkFVaHVkNzJxWExzTyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjI6Imh0dHBzOi8vdmVsb2NpdGliZC5jb20iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjM6InVybCI7YTowOnt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTt9', 1755092340),
('Hd1aYIn92kLTho4YylDtKIDnMNotnbVS6Rpq2ktS', NULL, '173.252.83.112', 'facebookexternalhit/1.1 (+http://www.facebook.com/externalhit_uatext.php)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia2h3NWxjenF6TjNWMktoVkVpTHFmRlEwT0lsU25aYzk0cWxBTFluRSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjI6Imh0dHBzOi8vdmVsb2NpdGliZC5jb20iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1755097629),
('HNHDQYpE2txxaXSNf8PjJ1DP188BPSI8vUWgaAnn', NULL, '37.111.213.143', 'Mozilla/5.0 (iPhone; CPU iPhone OS 26_0_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) CriOS/139.0.7258.76 Mobile/15E148 Safari/604.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZUZ5M3JxM1FIdDkwSGVBQjZMM044cTJ0THFpQmUwU2VFQ0xTTTFKbyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjAwOiJodHRwczovL3ZlbG9jaXRpYmQuY29tL2NoZWNrb3V0L2dlbmVyYWwtNzVrbS0xNzUxNTczNjMxMlpSZWozZlBHZTJTMWFtdHdxeTA/ZmJjbGlkPUl3UTB4RFN3TUc2YUZsZUhSdUEyRmxiUUl4TUFBQkhoanhmQ0FTYTEtWEQyMC1SLWJFQlQ2aVV5MWZPX1duUFhjTXBqSkRwc1lhZVBxckxWSHlxekI5WGthbV9hZW1fUFBtRmQ5MTRRVkwwbFdqc2ViX01qUSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1755097767),
('MI6rsZiLsvby7x0dRYyiTJhLmI7CBWmh1Kho5s9C', 1, '103.30.188.234', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiUGxXTGNsUWN3Um5BckVwaHRNNWpjbHNnalpiWE94RnJ1Y2lHdTEwYSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjk6Il9wcmV2aW91cyI7YToxOntzOjM6InVybCI7czo0MToiaHR0cHM6Ly92ZWxvY2l0aWJkLmNvbS9hZG1pbi9Db21wYW55LWluZm8iO319', 1755100120),
('myHDfIobjwUEYnlR3nd6le9G6rHybKDZBvOzxAEV', NULL, '40.77.167.42', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; bingbot/2.0; +http://www.bing.com/bingbot.htm) Chrome/116.0.1938.76 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVFJjRzg5Y2h5MmJxZ09oN1VRYjZDTXIwQ2NHMExNZk9Ka2t6RHl2YyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NzU6Imh0dHBzOi8vdmVsb2NpdGliZC5jb20vY2hlY2tvdXQvZ2VuZXJhbC03NWttLTE3NTE1NzM2MzEyWlJlajNmUEdlMlMxYW10d3F5MCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1755097462),
('QY5dhLDzjCjED91NcJrzCE1mo65GajOpYytHSlav', 1, '103.58.73.129', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiQXVmMmhYOEp4Qk1MTjRvOERLbkwxRHRKcmVWUER0cnM3b3p5MFRDdiI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjk6Il9wcmV2aW91cyI7YToxOntzOjM6InVybCI7czo3MToiaHR0cHM6Ly92ZWxvY2l0aWJkLmNvbS9hZG1pbi9vcmRlci9zaG93Ly0xNzU0NzIxMTY2VjZWQ0w4cGxKUTczWDFzOUxEN3EiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1755099474),
('WgKYTqK67WYwgqA8UWr9dreZbN7d36H8GdPGrkHj', NULL, '173.252.83.112', 'facebookexternalhit/1.1 (+http://www.facebook.com/externalhit_uatext.php)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSnV6SGFXQTZlOW5zTnk5ZWk1Tk5UY0hadjZZSERHTGxLaEg4cXo0ZSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjI6Imh0dHBzOi8vdmVsb2NpdGliZC5jb20iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1755097631);

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(200) NOT NULL,
  `title` varchar(255) NOT NULL,
  `sub_title` varchar(255) DEFAULT NULL,
  `desc` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `status` int(11) NOT NULL DEFAULT 0,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sliders`
--

CREATE TABLE `sliders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `image` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `sub_title` varchar(255) NOT NULL,
  `desc` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `social_media`
--

CREATE TABLE `social_media` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `url` varchar(255) NOT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `status` int(11) NOT NULL DEFAULT 0,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `social_media`
--

INSERT INTO `social_media` (`id`, `name`, `url`, `icon`, `is_active`, `status`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 'facebook', 'https://www.facebook.com/velocitibangladesh', NULL, 1, 0, 1, 1, '2025-07-04 01:32:59', '2025-07-04 01:32:59');

-- --------------------------------------------------------

--
-- Table structure for table `sub_categories`
--

CREATE TABLE `sub_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `status` varchar(255) NOT NULL DEFAULT '1',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `teams`
--

CREATE TABLE `teams` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `designation` varchar(255) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `email` varchar(255) NOT NULL,
  `fca_year` varchar(255) DEFAULT NULL,
  `ICAB_membership_no` varchar(255) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `image` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `status` int(11) NOT NULL DEFAULT 2 COMMENT '0 = Draft',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `terms_conditions`
--

CREATE TABLE `terms_conditions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `desc` text NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `status` int(11) NOT NULL DEFAULT 0,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

CREATE TABLE `testimonials` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `profession` varchar(200) NOT NULL,
  `service_type` varchar(255) NOT NULL,
  `rating_star` int(11) NOT NULL,
  `content` text NOT NULL,
  `image` varchar(200) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `status` int(11) NOT NULL DEFAULT 0 COMMENT '0 = Draft',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `thanas`
--

CREATE TABLE `thanas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `district_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `postoffice` varchar(255) NOT NULL,
  `postcode` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `thanas`
--

INSERT INTO `thanas` (`id`, `district_id`, `name`, `postoffice`, `postcode`, `created_at`, `updated_at`) VALUES
(1, 47, 'Demra', 'Demra', '1360', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(2, 47, 'Demra', 'Matuail', '1362', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(3, 47, 'Demra', 'Sarulia', '1361', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(4, 47, 'Dhaka Cantt.', 'Dhaka CantonmentTSO', '1206', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(5, 47, 'Dhamrai', 'Dhamrai', '1350', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(6, 47, 'Dhamrai', 'Kamalpur', '1351', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(7, 47, 'Dhanmondi', 'Jigatala TSO', '1209', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(8, 47, 'Gulshan', 'Banani TSO', '1213', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(9, 47, 'Gulshan', 'Gulshan Model Town', '1212', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(10, 47, 'Jatrabari', 'Dhania TSO', '1232', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(11, 47, 'Joypara', 'Joypara', '1330', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(12, 47, 'Joypara', 'Narisha', '1332', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(13, 47, 'Joypara', 'Palamganj', '1331', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(14, 47, 'Keraniganj', 'Ati', '1312', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(15, 47, 'Keraniganj', 'Dhaka Jute Mills', '1311', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(16, 47, 'Keraniganj', 'Kalatia', '1313', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(17, 47, 'Keraniganj', 'Keraniganj', '1310', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(18, 47, 'Khilgaon', 'KhilgaonTSO', '1219', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(19, 47, 'Khilkhet', 'KhilkhetTSO', '1229', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(20, 47, 'Lalbag', 'Posta TSO', '1211', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(21, 47, 'Mirpur', 'Mirpur TSO', '1216', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(22, 47, 'Mohammadpur', 'Mohammadpur Housing', '1207', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(23, 47, 'Mohammadpur', 'Sangsad BhabanTSO', '1225', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(24, 47, 'Motijheel', 'BangabhabanTSO', '1222', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(25, 47, 'Motijheel', 'DilkushaTSO', '1223', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(26, 47, 'Nawabganj', 'Agla', '1323', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(27, 47, 'Nawabganj', 'Churain', '1325', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(28, 47, 'Nawabganj', 'Daudpur', '1322', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(29, 47, 'Nawabganj', 'Hasnabad', '1321', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(30, 47, 'Nawabganj', 'Khalpar', '1324', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(31, 47, 'Nawabganj', 'Nawabganj', '1320', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(32, 47, 'New market', 'New Market TSO', '1205', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(33, 47, 'Palton', 'Dhaka GPO', '1000', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(34, 47, 'Ramna', 'Shantinagr TSO', '1217', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(35, 47, 'Sabujbag', 'Basabo TSO', '1214', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(36, 47, 'Savar', 'Amin Bazar', '1348', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(37, 47, 'Savar', 'Dairy Farm', '1341', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(38, 47, 'Savar', 'EPZ', '1349', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(39, 47, 'Savar', 'Jahangirnagar Univer', '1342', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(40, 47, 'Savar', 'Kashem Cotton Mills', '1346', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(41, 47, 'Savar', 'Rajphulbaria', '1347', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(42, 47, 'Savar', 'Savar', '1340', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(43, 47, 'Savar', 'Savar Canttonment', '1344', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(44, 47, 'Savar', 'Saver P.A.T.C', '1343', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(45, 47, 'Savar', 'Shimulia', '1345', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(46, 47, 'Sutrapur', 'Dhaka Sadar HO', '1100', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(47, 47, 'Sutrapur', 'Gendaria TSO', '1204', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(48, 47, 'Sutrapur', 'Wari TSO', '1203', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(49, 47, 'Tejgaon', 'Tejgaon TSO', '1215', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(50, 47, 'Tejgaon Industrial Area', 'Dhaka Politechnic', '1208', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(51, 47, 'Uttara', 'Uttara Model TwonTSO', '1230', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(52, 52, 'Alfadanga', 'Alfadanga', '7870', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(53, 52, 'Bhanga', 'Bhanga', '7830', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(54, 52, 'Boalmari', 'Boalmari', '7860', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(55, 52, 'Boalmari', 'Rupatpat', '7861', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(56, 52, 'Charbhadrasan', 'Charbadrashan', '7810', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(57, 52, 'Faridpur Sadar', 'Ambikapur', '7802', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(58, 52, 'Faridpur Sadar', 'Baitulaman Politecni', '7803', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(59, 52, 'Faridpur Sadar', 'Faridpursadar', '7800', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(60, 52, 'Faridpur Sadar', 'Kanaipur', '7801', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(61, 52, 'Madukhali', 'Kamarkali', '7851', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(62, 52, 'Madukhali', 'Madukhali', '7850', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(63, 52, 'Nagarkanda', 'Nagarkanda', '7840', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(64, 52, 'Nagarkanda', 'Talma', '7841', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(65, 52, 'Sadarpur', 'Bishwa jaker Manjil', '7822', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(66, 52, 'Sadarpur', 'Hat Krishapur', '7821', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(67, 52, 'Sadarpur', 'Sadarpur', '7820', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(68, 52, 'Shriangan', 'Shriangan', '7804', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(69, 41, 'Gazipur Sadar', 'B.O.F', '1703', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(70, 41, 'Gazipur Sadar', 'B.R.R', '1701', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(71, 41, 'Gazipur Sadar', 'Chandna', '1702', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(72, 41, 'Gazipur Sadar', 'Gazipur Sadar', '1700', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(73, 41, 'Gazipur Sadar', 'National University', '1704', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(74, 41, 'Kaliakaar', 'Kaliakaar', '1750', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(75, 41, 'Kaliakaar', 'Safipur', '1751', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(76, 41, 'Kaliganj', 'Kaliganj', '1720', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(77, 41, 'Kaliganj', 'Pubail', '1721', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(78, 41, 'Kaliganj', 'Santanpara', '1722', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(79, 41, 'Kaliganj', 'Vaoal Jamalpur', '1723', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(80, 41, 'Kapashia', 'kapashia', '1730', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(81, 41, 'Monnunagar', 'Ershad Nagar', '1712', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(82, 41, 'Monnunagar', 'Monnunagar', '1710', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(83, 41, 'Monnunagar', 'Nishat Nagar', '1711', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(84, 41, 'Sreepur', 'Barmi', '1743', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(85, 41, 'Sreepur', 'Bashamur', '1747', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(86, 41, 'Sreepur', 'Boubi', '1748', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(87, 41, 'Sreepur', 'Kawraid', '1745', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(88, 41, 'Sreepur', 'Satkhamair', '1744', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(89, 41, 'Sreepur', 'Sreepur', '1740', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(90, 41, 'Sripur', 'Rajendrapur', '1741', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(91, 41, 'Sripur', 'Rajendrapur Canttome', '1742', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(92, 51, 'Gopalganj Sadar', 'Barfa', '8102', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(93, 51, 'Gopalganj Sadar', 'Chandradighalia', '8013', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(94, 51, 'Gopalganj Sadar', 'Gopalganj Sadar', '8100', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(95, 51, 'Gopalganj Sadar', 'Ulpur', '8101', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(96, 51, 'Kashiani', 'Jonapur', '8133', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(97, 51, 'Kashiani', 'Kashiani', '8130', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(98, 51, 'Kashiani', 'Ramdia College', '8131', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(99, 51, 'Kashiani', 'Ratoil', '8132', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(100, 51, 'Kotalipara', 'Kotalipara', '8110', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(101, 51, 'Maksudpur', 'Batkiamari', '8141', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(102, 51, 'Maksudpur', 'Khandarpara', '8142', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(103, 51, 'Maksudpur', 'Maksudpur', '8140', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(104, 51, 'Tungipara', 'Patgati', '8121', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(105, 51, 'Tungipara', 'Tungipara', '8120', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(106, 63, 'Dewangonj', 'Dewangonj', '2030', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(107, 63, 'Dewangonj', 'Dewangonj S. Mills', '2031', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(108, 63, 'Islampur', 'Durmoot', '2021', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(109, 63, 'Islampur', 'Gilabari', '2022', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(110, 63, 'Islampur', 'Islampur', '2020', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(111, 63, 'Jamalpur', 'Jamalpur', '2000', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(112, 63, 'Jamalpur', 'Nandina', '2001', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(113, 63, 'Jamalpur', 'Narundi', '2002', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(114, 63, 'Malandah', 'Jamalpur', '2011', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(115, 63, 'Malandah', 'Mahmoodpur', '2013', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(116, 63, 'Malandah', 'Malancha', '2012', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(117, 63, 'Malandah', 'Malandah', '2010', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(118, 63, 'Mathargonj', 'Balijhuri', '2041', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(119, 63, 'Mathargonj', 'Mathargonj', '2040', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(120, 63, 'Shorishabari', 'Bausee', '2052', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(121, 63, 'Shorishabari', 'Gunerbari', '2051', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(122, 63, 'Shorishabari', 'Jagannath Ghat', '2053', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(123, 63, 'Shorishabari', 'Jamuna Sar Karkhana', '2055', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(124, 63, 'Shorishabari', 'Pingna', '2054', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(125, 63, 'Shorishabari', 'Shorishabari', '2050', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(126, 45, 'Bajitpur', 'Bajitpur', '2336', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(127, 45, 'Bajitpur', 'Laksmipur', '2338', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(128, 45, 'Bajitpur', 'Sararchar', '2337', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(129, 45, 'Bhairob', 'Bhairab', '2350', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(130, 45, 'Hossenpur', 'Hossenpur', '2320', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(131, 45, 'Itna', 'Itna', '2390', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(132, 45, 'Karimganj', 'Karimganj', '2310', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(133, 45, 'Katiadi', 'Gochhihata', '2331', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(134, 45, 'Katiadi', 'Katiadi', '2330', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(135, 45, 'Kishoreganj Sadar', 'Kishoreganj S.Mills', '2301', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(136, 45, 'Kishoreganj Sadar', 'Kishoreganj Sadar', '2300', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(137, 45, 'Kishoreganj Sadar', 'Maizhati', '2302', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(138, 45, 'Kishoreganj Sadar', 'Nilganj', '2303', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(139, 45, 'Kuliarchar', 'Chhoysuti', '2341', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(140, 45, 'Kuliarchar', 'Kuliarchar', '2340', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(141, 45, 'Mithamoin', 'Abdullahpur', '2371', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(142, 45, 'Mithamoin', 'MIthamoin', '2370', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(143, 45, 'Nikli', 'Nikli', '2360', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(144, 45, 'Ostagram', 'Ostagram', '2380', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(145, 45, 'Pakundia', 'Pakundia', '2326', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(146, 45, 'Tarial', 'Tarial', '2316', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(147, 50, 'Barhamganj', 'Bahadurpur', '7932', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(148, 50, 'Barhamganj', 'Barhamganj', '7930', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(149, 50, 'Barhamganj', 'Nilaksmibandar', '7931', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(150, 50, 'Barhamganj', 'Umedpur', '7933', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(151, 50, 'kalkini', 'Kalkini', '7920', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(152, 50, 'kalkini', 'Sahabrampur', '7921', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(153, 50, 'Madaripur Sadar', 'Charmugria', '7901', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(154, 50, 'Madaripur Sadar', 'Habiganj', '7903', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(155, 50, 'Madaripur Sadar', 'Kulpaddi', '7902', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(156, 50, 'Madaripur Sadar', 'Madaripur Sadar', '7900', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(157, 50, 'Madaripur Sadar', 'Mustafapur', '7904', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(158, 50, 'Rajoir', 'Khalia', '7911', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(159, 50, 'Rajoir', 'Rajoir', '7910', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(160, 46, 'Doulatpur', 'Doulatpur', '1860', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(161, 46, 'Gheor', 'Gheor', '1840', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(162, 46, 'Lechhraganj', 'Jhitka', '1831', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(163, 46, 'Lechhraganj', 'Lechhraganj', '1830', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(164, 46, 'Manikganj Sadar', 'Barangail', '1804', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(165, 46, 'Manikganj Sadar', 'Gorpara', '1802', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(166, 46, 'Manikganj Sadar', 'Mahadebpur', '1803', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(167, 46, 'Manikganj Sadar', 'Manikganj Bazar', '1801', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(168, 46, 'Manikganj Sadar', 'Manikganj Sadar', '1800', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(169, 46, 'Saturia', 'Baliati', '1811', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(170, 46, 'Saturia', 'Saturia', '1810', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(171, 46, 'Shibloya', 'Aricha', '1851', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(172, 46, 'Shibloya', 'Shibaloy', '1850', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(173, 46, 'Shibloya', 'Tewta', '1852', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(174, 46, 'Shibloya', 'Uthli', '1853', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(175, 46, 'Singari', 'Baira', '1821', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(176, 46, 'Singari', 'joymantop', '1822', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(177, 46, 'Singari', 'Singair', '1820', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(178, 48, 'Gajaria', 'Gajaria', '1510', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(179, 48, 'Gajaria', 'Hossendi', '1511', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(180, 48, 'Gajaria', 'Rasulpur', '1512', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(181, 48, 'Lohajong', 'Gouragonj', '1334', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(182, 48, 'Lohajong', 'Gouragonj', '1534', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(183, 48, 'Lohajong', 'Haldia SO', '1532', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(184, 48, 'Lohajong', 'Haridia', '1333', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(185, 48, 'Lohajong', 'Haridia DESO', '1533', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(186, 48, 'Lohajong', 'Korhati', '1531', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(187, 48, 'Lohajong', 'Lohajang', '1530', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(188, 48, 'Lohajong', 'Madini Mandal', '1335', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(189, 48, 'Lohajong', 'Medini Mandal EDSO', '1535', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(190, 48, 'Munshiganj Sadar', 'Kathakhali', '1503', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(191, 48, '48 Sadar', 'Mirkadim', '1502', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(192, 48, 'Munshiganj Sadar', 'Munshiganj Sadar', '1500', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(193, 48, 'Munshiganj Sadar', 'Rikabibazar', '1501', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(194, 48, 'Sirajdikhan', 'Ichapur', '1542', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(195, 48, 'Sirajdikhan', 'Kola', '1541', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(196, 48, 'Sirajdikhan', 'Malkha Nagar', '1543', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(197, 48, 'Sirajdikhan', 'Shekher Nagar', '1544', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(198, 48, 'Sirajdikhan', 'Sirajdikhan', '1540', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(199, 48, 'Srinagar', 'Baghra', '1557', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(200, 48, 'Srinagar', 'Barikhal', '1551', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(201, 48, 'Srinagar', 'Bhaggyakul', '1558', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(202, 48, 'Srinagar', 'Hashara', '1553', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(203, 48, 'Srinagar', 'Kolapara', '1554', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(204, 48, 'Srinagar', 'Kumarbhog', '1555', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(205, 48, 'Srinagar', 'Mazpara', '1552', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(206, 48, 'Srinagar', 'Srinagar', '1550', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(207, 48, 'Srinagar', 'Vaggyakul SO', '1556', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(208, 48, 'Tangibari', 'Bajrajugini', '1523', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(209, 48, 'Tangibari', 'Baligao', '1522', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(210, 48, 'Tangibari', 'Betkahat', '1521', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(211, 48, 'Tangibari', 'Dighirpar', '1525', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(212, 48, 'Tangibari', 'Hasail', '1524', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(213, 48, 'Tangibari', 'Pura', '1527', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(214, 48, 'Tangibari', 'Pura EDSO', '1526', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(215, 48, 'Tangibari', 'Tangibari', '1520', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(216, 62, 'Bhaluka', 'Bhaluka', '2240', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(217, 62, 'Fulbaria', 'Fulbaria', '2216', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(218, 62, 'Gaforgaon', 'Duttarbazar', '2234', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(219, 62, 'Gaforgaon', 'Gaforgaon', '2230', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(220, 62, 'Gaforgaon', 'Kandipara', '2233', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(221, 62, 'Gaforgaon', 'Shibganj', '2231', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(222, 62, 'Gaforgaon', 'Usti', '2232', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(223, 62, 'Gouripur', 'Gouripur', '2270', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(224, 62, 'Gouripur', 'Ramgopalpur', '2271', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(225, 62, 'Haluaghat', 'Dhara', '2261', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(226, 62, 'Haluaghat', 'Haluaghat', '2260', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(227, 62, 'Haluaghat', 'Munshirhat', '2262', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(228, 62, 'Isshwargonj', 'Atharabari', '2282', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(229, 62, 'Isshwargonj', 'Isshwargonj', '2280', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(230, 62, 'Isshwargonj', 'Sohagi', '2281', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(231, 62, 'Muktagachha', 'Muktagachha', '2210', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(232, 62, 'Mymensingh Sadar', 'Agriculture Universi', '2202', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(233, 62, 'Mymensingh Sadar', 'Biddyaganj', '2204', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(234, 62, 'Mymensingh Sadar', 'Kawatkhali', '2201', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(235, 62, 'Mymensingh Sadar', 'Mymensingh Sadar', '2200', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(236, 62, 'Mymensingh Sadar', 'Pearpur', '2205', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(237, 62, 'Mymensingh Sadar', 'Shombhuganj', '2203', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(238, 62, 'Nandail', 'Gangail', '2291', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(239, 62, 'Nandail', 'Nandail', '2290', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(240, 62, 'Phulpur', 'Beltia', '2251', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(241, 62, 'Phulpur', 'Phulpur', '2250', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(242, 62, 'Phulpur', 'Tarakanda', '2252', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(243, 62, 'Trishal', 'Ahmadbad', '2221', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(244, 62, 'Trishal', 'Dhala', '2223', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(245, 62, 'Trishal', 'Ram Amritaganj', '2222', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(246, 62, 'Trishal', 'Trishal', '2220', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(247, 43, 'Araihazar', 'Araihazar', '1450', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(248, 43, 'Araihazar', 'Gopaldi', '1451', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(249, 43, 'Baidder Bazar', 'Baidder Bazar', '1440', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(250, 43, 'Baidder Bazar', 'Bara Nagar', '1441', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(251, 43, 'Baidder Bazar', 'Barodi', '1442', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(252, 43, 'Bandar', 'Bandar', '1410', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(253, 43, 'Bandar', 'BIDS', '1413', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(254, 43, 'Bandar', 'D.C Mills', '1411', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(255, 43, 'Bandar', 'Madanganj', '1414', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(256, 43, 'Bandar', 'Nabiganj', '1412', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(257, 43, 'Fatullah', 'Fatulla Bazar', '1421', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(258, 43, 'Fatullah', 'Fatullah', '1420', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(259, 43, 'Narayanganj Sadar', 'Narayanganj Sadar', '1400', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(260, 43, 'Rupganj', 'Bhulta', '1462', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(261, 43, 'Rupganj', 'Kanchan', '1461', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(262, 43, 'Rupganj', 'Murapara', '1464', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(263, 43, 'Rupganj', 'Nagri', '1463', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(264, 43, 'Rupganj', 'Rupganj', '1460', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(265, 43, 'Siddirganj', 'Adamjeenagar', '1431', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(266, 43, 'Siddirganj', 'LN Mills', '1432', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(267, 43, 'Siddirganj', 'Siddirganj', '1430', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(268, 40, 'Belabo', 'Belabo', '1640', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(269, 40, 'Monohordi', 'Hatirdia', '1651', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(270, 40, 'Monohordi', 'Katabaria', '1652', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(271, 40, 'Monohordi', 'Monohordi', '1650', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(272, 40, 'Narshingdi Sadar', 'Karimpur', '1605', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(273, 40, 'Narshingdi Sadar', 'Madhabdi', '1604', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(274, 40, 'Narshingdi Sadar', 'Narshingdi College', '1602', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(275, 40, 'Narshingdi Sadar', 'Narshingdi Sadar', '1600', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(276, 40, 'Narshingdi Sadar', 'Panchdona', '1603', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(277, 40, 'Narshingdi Sadar', 'UMC Jute Mills', '1601', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(278, 40, 'Palash', 'Char Sindhur', '1612', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(279, 40, 'Palash', 'Ghorashal', '1613', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(280, 40, 'Palash', 'Ghorashal Urea Facto', '1611', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(281, 40, 'Palash', 'Palash', '1610', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(282, 40, 'Raypura', 'Bazar Hasnabad', '1631', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(283, 40, 'Raypura', 'Radhaganj bazar', '1632', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(284, 40, 'Raypura', 'Raypura', '1630', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(285, 40, 'Shibpur', 'Shibpur', '1620', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(286, 64, 'Susung Durgapur', 'Susnng Durgapur', '2420', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(287, 64, 'Atpara', 'Atpara', '2470', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(288, 64, 'Barhatta', 'Barhatta', '2440', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(289, 64, 'Dharmapasha', 'Dharampasha', '2450', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(290, 64, 'Dhobaura', 'Dhobaura', '2416', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(291, 64, 'Dhobaura', 'Sakoai', '2417', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(292, 64, 'Kalmakanda', 'Kalmakanda', '2430', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(293, 64, 'Kendua', 'Kendua', '2480', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(294, 64, 'Khaliajuri', 'Khaliajhri', '2460', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(295, 64, 'Khaliajuri', 'Shaldigha', '2462', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(296, 64, 'Madan', 'Madan', '2490', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(297, 64, 'Moddhynagar', 'Moddoynagar', '2456', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(298, 64, 'Mohanganj', 'Mohanganj', '2446', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(299, 64, 'Netrakona Sadar', 'Baikherhati', '2401', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(300, 64, 'Netrakona Sadar', 'Netrakona Sadar', '2400', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(301, 64, 'Purbadhola', 'Jaria Jhanjhail', '2412', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(302, 64, 'Purbadhola', 'Purbadhola', '2410', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(303, 64, 'Purbadhola', 'Shamgonj', '2411', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(304, 49, 'Baliakandi', 'Baliakandi', '7730', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(305, 49, 'Baliakandi', 'Nalia', '7731', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(306, 49, 'Pangsha', 'Mrigibazar', '7723', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(307, 49, 'Pangsha', 'Pangsha', '7720', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(308, 49, 'Pangsha', 'Ramkol', '7721', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(309, 49, 'Pangsha', 'Ratandia', '7722', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(310, 49, 'Rajbari Sadar', 'Goalanda', '7710', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(311, 49, 'Rajbari Sadar', 'Khankhanapur', '7711', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(312, 49, 'Rajbari Sadar', 'Rajbari Sadar', '7700', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(313, 42, 'Bhedorganj', 'Bhedorganj', '8030', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(314, 42, 'Damudhya', 'Damudhya', '8040', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(315, 42, 'Gosairhat', 'Gosairhat', '8050', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(316, 42, 'Jajira', 'Jajira', '8010', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(317, 42, 'Naria', 'Bhozeshwar', '8021', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(318, 42, 'Naria', 'Gharisar', '8022', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(319, 42, 'Naria', 'Kartikpur', '8024', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(320, 42, 'Naria', 'Naria', '8020', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(321, 42, 'Naria', 'Upshi', '8023', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(322, 42, 'Shariatpur Sadar', 'Angaria', '8001', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(323, 42, 'Shariatpur Sadar', 'Chikandi', '8002', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(324, 42, 'Shariatpur Sadar', 'Shariatpur Sadar', '8000', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(325, 61, 'Bakshigonj', 'Bakshigonj', '2140', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(326, 61, 'Jhinaigati', 'Jhinaigati', '2120', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(327, 61, 'Nakla', 'Gonopaddi', '2151', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(328, 61, 'Nakla', 'Nakla', '2150', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(329, 61, 'Nalitabari', 'Hatibandha', '2111', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(330, 61, 'Nalitabari', 'Nalitabari', '2110', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(331, 61, 'Sherpur Shadar', 'Sherpur Shadar', '2100', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(332, 61, 'Shribardi', 'Shribardi', '2130', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(333, 44, 'Basail', 'Basail', '1920', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(334, 44, 'Bhuapur', 'Bhuapur', '1960', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(335, 44, 'Delduar', 'Delduar', '1910', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(336, 44, 'Delduar', 'Elasin', '1913', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(337, 44, 'Delduar', 'Hinga Nagar', '1914', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(338, 44, 'Delduar', 'Jangalia', '1911', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(339, 44, 'Delduar', 'Lowhati', '1915', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(340, 44, 'Delduar', 'Patharail', '1912', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(341, 44, 'Ghatail', 'D. Pakutia', '1982', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(342, 44, 'Ghatail', 'Dhalapara', '1983', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(343, 44, 'Ghatail', 'Ghatial', '1980', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(344, 44, 'Ghatail', 'Lohani', '1984', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(345, 44, 'Ghatail', 'Zahidganj', '1981', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(346, 44, 'Gopalpur', 'Gopalpur', '1990', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(347, 44, 'Gopalpur', 'Hemnagar', '1992', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(348, 44, 'Gopalpur', 'Jhowail', '1991', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(349, 44, 'Kalihati', 'Ballabazar', '1973', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(350, 44, 'Kalihati', 'Elinga', '1974', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(351, 44, 'Kalihati', 'Kalihati', '1970', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(352, 44, 'Kalihati', 'Nagarbari', '1977', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(353, 44, 'Kalihati', 'Nagarbari SO', '1976', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(354, 44, 'Kalihati', 'Nagbari', '1972', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(355, 44, 'Kalihati', 'Palisha', '1975', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(356, 44, 'Kalihati', 'Rajafair', '1971', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(357, 44, 'Kashkaolia', 'Kashkawlia', '1930', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(358, 44, 'Madhupur', 'Dhobari', '1997', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(359, 44, 'Madhupur', 'Madhupur', '1996', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(360, 44, 'Mirzapur', 'Gorai', '1941', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(361, 44, 'Mirzapur', 'Jarmuki', '1944', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(362, 44, 'Mirzapur', 'M.C. College', '1942', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(363, 44, 'Mirzapur', 'Mirzapur', '1940', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(364, 44, 'Mirzapur', 'Mohera', '1945', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(365, 44, 'Mirzapur', 'Warri paikpara', '1943', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(366, 44, 'Nagarpur', 'Dhuburia', '1937', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(367, 44, 'Nagarpur', 'Nagarpur', '1936', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(368, 44, 'Nagarpur', 'Salimabad', '1938', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(369, 44, 'Sakhipur', 'Kochua', '1951', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(370, 44, 'Sakhipur', 'Sakhipur', '1950', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(371, 44, 'Tangail Sadar', 'Kagmari', '1901', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(372, 44, 'Tangail Sadar', 'Korotia', '1903', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(373, 44, 'Tangail Sadar', 'Purabari', '1904', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(374, 44, 'Tangail Sadar', 'Santosh', '1902', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(375, 44, 'Tangail Sadar', 'Tangail Sadar', '1900', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(376, 11, 'Alikadam', 'Alikadam', '4650', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(377, 11, 'Bandarban Sadar', 'Bandarban Sadar', '4600', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(378, 11, 'Naikhong', 'Naikhong', '4660', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(379, 11, 'Roanchhari', 'Roanchhari', '4610', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(380, 11, 'Ruma', 'Ruma', '4620', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(381, 11, 'Thanchi', 'Lama', '4641', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(382, 11, 'Thanchi', 'Thanchi', '4630', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(383, 3, 'Akhaura', 'Akhaura', '3450', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(384, 3, 'Akhaura', 'Azampur', '3451', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(385, 3, 'Akhaura', 'Gangasagar', '3452', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(386, 3, 'Banchharampur', 'Banchharampur', '3420', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(387, 3, 'Brahamanbaria Sadar', 'Ashuganj', '3402', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(388, 3, 'Brahamanbaria Sadar', 'Ashuganj Share', '3403', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(389, 3, 'Brahamanbaria Sadar', 'Brahamanbaria Sadar', '3400', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(390, 3, 'Brahamanbaria Sadar', 'Poun', '3404', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(391, 3, 'Brahamanbaria Sadar', 'Talshahar', '3401', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(392, 3, 'Kasba', 'Chandidar', '3462', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(393, 3, 'Kasba', 'Chargachh', '3463', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(394, 3, 'Kasba', 'Gopinathpur', '3464', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(395, 3, 'Kasba', 'Kasba', '3460', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(396, 3, 'Kasba', 'Kuti', '3461', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(397, 3, 'Nabinagar', 'Jibanganj', '3419', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(398, 3, 'Nabinagar', 'Kaitala', '3417', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(399, 3, 'Nabinagar', 'Laubfatehpur', '3411', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(400, 3, 'Nabinagar', 'Nabinagar', '3410', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(401, 3, 'Nabinagar', 'Rasullabad', '3412', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(402, 3, 'Nabinagar', 'Ratanpur', '3414', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(403, 3, 'Nabinagar', 'Salimganj', '3418', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(404, 3, 'Nabinagar', 'Shahapur', '3415', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(405, 3, 'Nabinagar', 'Shamgram', '3413', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(406, 3, 'Nasirnagar', 'Fandauk', '3441', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(407, 3, 'Nasirnagar', 'Nasirnagar', '3440', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(408, 3, 'Sarail', 'Chandura', '3432', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(409, 3, 'Sarail', 'Sarial', '3430', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(410, 3, 'Sarail', 'Shahbajpur', '3431', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(411, 6, 'Chandpur Sadar', 'Baburhat', '3602', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(412, 6, 'Chandpur Sadar', 'Chandpur Sadar', '3600', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(413, 6, 'Chandpur Sadar', 'Puranbazar', '3601', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(414, 6, 'Chandpur Sadar', 'Sahatali', '3603', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(415, 6, 'Faridganj', 'Chandra', '3651', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(416, 6, 'Faridganj', 'Faridganj', '3650', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(417, 6, 'Faridganj', 'Gridkaliandia', '3653', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(418, 6, 'Faridganj', 'Islampur Shah Isain', '3655', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(419, 6, 'Faridganj', 'Rampurbazar', '3654', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(420, 6, 'Faridganj', 'Rupsha', '3652', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(421, 6, 'Hajiganj', 'Bolakhal', '3611', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(422, 6, 'Hajiganj', 'Hajiganj', '3610', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(423, 6, 'Hayemchar', 'Gandamara', '3661', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(424, 6, 'Hayemchar', 'Hayemchar', '3660', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(425, 6, 'Kachua', 'Kachua', '3630', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(426, 6, 'Kachua', 'Pak Shrirampur', '3631', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(427, 6, 'Kachua', 'Rahima Nagar', '3632', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(428, 6, 'Kachua', 'Shachar', '3633', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(429, 6, 'Matlobganj', 'Kalipur', '3642', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(430, 6, 'Matlobganj', 'Matlobganj', '3640', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(431, 6, 'Matlobganj', 'Mohanpur', '3641', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(432, 6, 'Shahrasti', 'Chotoshi', '3623', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(433, 6, 'Shahrasti', 'Islamia Madrasha', '3624', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(434, 6, 'Shahrasti', 'Khilabazar', '3621', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(435, 6, 'Shahrasti', 'Pashchim Kherihar Al', '3622', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(436, 6, 'Shahrasti', 'Shahrasti', '3620', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(437, 8, 'Anawara', 'Anowara', '4376', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(438, 8, 'Anawara', 'Battali', '4378', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(439, 8, 'Anawara', 'Paroikora', '4377', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(440, 8, 'Boalkhali', 'Boalkhali', '4366', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(441, 8, 'Boalkhali', 'Charandwip', '4369', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(442, 8, 'Boalkhali', 'Iqbal Park', '4365', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(443, 8, 'Boalkhali', 'Kadurkhal', '4368', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(444, 8, 'Boalkhali', 'Kanungopara', '4363', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(445, 8, 'Boalkhali', 'Sakpura', '4367', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(446, 8, 'Boalkhali', 'Saroatoli', '4364', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(447, 8, 'Chittagong Sadar', 'Al- Amin Baria Madra', '4221', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(448, 8, 'Chittagong Sadar', 'Amin Jute Mills', '4211', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(449, 8, 'Chittagong Sadar', 'Anandabazar', '4215', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(450, 8, 'Chittagong Sadar', 'Bayezid Bostami', '4210', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(451, 8, 'Chittagong Sadar', 'Chandgaon', '4212', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(452, 8, 'Chittagong Sadar', 'Chawkbazar', '4203', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(453, 8, 'Chittagong Sadar', 'Chitt. Cantonment', '4220', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(454, 8, 'Chittagong Sadar', 'Chitt. Customs Acca', '4219', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(455, 8, 'Chittagong Sadar', 'Chitt. Politechnic In', '4209', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(456, 8, 'Chittagong Sadar', 'Chitt. Sailers Colon', '4218', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(457, 8, 'Chittagong Sadar', 'Chittagong Airport', '4205', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(458, 8, 'Chittagong Sadar', 'Chittagong Bandar', '4100', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(459, 8, 'Chittagong Sadar', 'Chittagong GPO', '4000', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(460, 8, 'Chittagong Sadar', 'Export Processing', '4223', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(461, 8, 'Chittagong Sadar', 'Firozshah', '4207', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(462, 8, 'Chittagong Sadar', 'Halishahar', '4216', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(463, 8, 'Chittagong Sadar', 'Halishshar', '4225', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(464, 8, 'Chittagong Sadar', 'Jalalabad', '4214', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(465, 8, 'Chittagong Sadar', 'Jaldia Merine Accade', '4206', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(466, 8, 'Chittagong Sadar', 'Middle Patenga', '4222', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(467, 8, 'Chittagong Sadar', 'Mohard', '4208', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(468, 8, 'Chittagong Sadar', 'North Halishahar', '4226', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(469, 8, 'Chittagong Sadar', 'North Katuli', '4217', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(470, 8, 'Chittagong Sadar', 'Pahartoli', '4202', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(471, 8, 'Chittagong Sadar', 'Patenga', '4204', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(472, 8, 'Chittagong Sadar', 'Rampura TSO', '4224', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(473, 8, 'Chittagong Sadar', 'Wazedia', '4213', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(474, 8, 'East Joara', 'Barma', '4383', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(475, 8, 'East Joara', 'Dohazari', '4382', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(476, 8, 'East Joara', 'East Joara', '4380', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(477, 8, 'East Joara', 'Gachbaria', '4381', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(478, 8, 'Fatikchhari', 'Bhandar Sharif', '4352', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(479, 8, 'Fatikchhari', 'Fatikchhari', '4350', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(480, 8, 'Fatikchhari', 'Harualchhari', '4354', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(481, 8, 'Fatikchhari', 'Najirhat', '4353', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(482, 8, 'Fatikchhari', 'Nanupur', '4351', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(483, 8, 'Fatikchhari', 'Narayanhat', '4355', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(484, 8, 'Hathazari', 'Chitt.University', '4331', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(485, 8, 'Hathazari', 'Fatahabad', '4335', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(486, 8, 'Hathazari', 'Gorduara', '4332', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(487, 8, 'Hathazari', 'Hathazari', '4330', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(488, 8, 'Hathazari', 'Katirhat', '4333', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(489, 8, 'Hathazari', 'Madrasa', '4339', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(490, 8, 'Hathazari', 'Mirzapur', '4334', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(491, 8, 'Hathazari', 'Nuralibari', '4337', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(492, 8, 'Hathazari', 'Yunus Nagar', '4338', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(493, 8, 'Jaldi', 'Banigram', '4393', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(494, 8, 'Jaldi', 'Gunagari', '4392', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(495, 8, 'Jaldi', 'Jaldi', '4390', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(496, 8, 'Jaldi', 'Khan Bahadur', '4391', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(497, 8, 'Lohagara', 'Chunti', '4398', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(498, 8, 'Lohagara', 'Lohagara', '4396', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(499, 8, 'Lohagara', 'Padua', '4397', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(500, 8, 'Mirsharai', 'Abutorab', '4321', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(501, 8, 'Mirsharai', 'Azampur', '4325', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(502, 8, 'Mirsharai', 'Bharawazhat', '4323', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(503, 8, 'Mirsharai', 'Darrogahat', '4322', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(504, 8, 'Mirsharai', 'Joarganj', '4324', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(505, 8, 'Mirsharai', 'Korerhat', '4327', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(506, 8, 'Mirsharai', 'Mirsharai', '4320', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(507, 8, 'Mirsharai', 'Mohazanhat', '4328', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(508, 8, 'Patia Head Office', 'Budhpara', '4371', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(509, 8, 'Patia Head Office', 'Patia Head Office', '4370', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(510, 8, 'Rangunia', 'Dhamair', '4361', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(511, 8, 'Rangunia', 'Rangunia', '4360', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(512, 8, 'Rouzan', 'B.I.T Post Office', '4349', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(513, 8, 'Rouzan', 'Beenajuri', '4341', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(514, 8, 'Rouzan', 'Dewanpur', '4347', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(515, 8, 'Rouzan', 'Fatepur', '4345', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(516, 8, 'Rouzan', 'Gahira', '4343', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(517, 8, 'Rouzan', 'Guzra Noapara', '4346', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(518, 8, 'Rouzan', 'jagannath Hat', '4344', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(519, 8, 'Rouzan', 'Kundeshwari', '4342', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(520, 8, 'Rouzan', 'Mohamuni', '4348', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(521, 8, 'Rouzan', 'Rouzan', '4340', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(522, 8, 'Sandwip', 'Sandwip', '4300', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(523, 8, 'Sandwip', 'Shiberhat', '4301', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(524, 8, 'Sandwip', 'Urirchar', '4302', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(525, 8, 'Satkania', 'Baitul Ijjat', '4387', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(526, 8, 'Satkania', 'Bazalia', '4388', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(527, 8, 'Satkania', 'Satkania', '4386', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(528, 8, 'Sitakunda', 'Barabkunda', '4312', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(529, 8, 'Sitakunda', 'Baroidhala', '4311', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(530, 8, 'Sitakunda', 'Bawashbaria', '4313', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(531, 8, 'Sitakunda', 'Bhatiari', '4315', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(532, 8, 'Sitakunda', 'Fouzdarhat', '4316', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(533, 8, 'Sitakunda', 'Jafrabad', '4317', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(534, 8, 'Sitakunda', 'Kumira', '4314', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(535, 8, 'Sitakunda', 'Sitakunda', '4310', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(536, 1, 'Barura', 'Barura', '3560', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(537, 1, 'Barura', 'Murdafarganj', '3562', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(538, 1, 'Barura', 'Poyalgachha', '3561', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(539, 1, 'Brahmanpara', 'Brahmanpara', '3526', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(540, 1, 'Burichang', 'Burichang', '3520', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(541, 1, 'Burichang', 'Maynamoti bazar', '3521', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(542, 1, 'Chandina', 'Chandia', '3510', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(543, 1, 'Chandina', 'Madhaiabazar', '3511', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(544, 1, 'Chouddagram', 'Batisa', '3551', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(545, 1, 'Chouddagram', 'Chiora', '3552', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(546, 1, 'Chouddagram', 'Chouddagram', '3550', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(547, 1, 'Comilla Sadar', 'Comilla Contoment', '3501', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(548, 1, 'Comilla Sadar', 'Comilla Sadar', '3500', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(549, 1, 'Comilla Sadar', 'Courtbari', '3503', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(550, 1, 'Comilla Sadar', 'Halimanagar', '3502', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(551, 1, 'Comilla Sadar', 'Suaganj', '3504', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(552, 1, 'Daudkandi', 'Dashpara', '3518', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(553, 1, 'Daudkandi', 'Daudkandi', '3516', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(554, 1, 'Daudkandi', 'Eliotganj', '3519', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(555, 1, 'Daudkandi', 'Gouripur', '3517', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(556, 1, 'Davidhar', 'Barashalghar', '3532', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(557, 1, 'Davidhar', 'Davidhar', '3530', '2025-07-03 05:17:45', '2025-07-03 05:17:45');
INSERT INTO `thanas` (`id`, `district_id`, `name`, `postoffice`, `postcode`, `created_at`, `updated_at`) VALUES
(558, 1, 'Davidhar', 'Dhamtee', '3533', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(559, 1, 'Davidhar', 'Gangamandal', '3531', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(560, 1, 'Homna', 'Homna', '3546', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(561, 1, 'Laksam', 'Bipulasar', '3572', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(562, 1, 'Laksam', 'Laksam', '3570', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(563, 1, 'Laksam', 'Lakshamanpur', '3571', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(564, 1, 'Langalkot', 'Chhariabazar', '3582', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(565, 1, 'Langalkot', 'Dhalua', '3581', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(566, 1, 'Langalkot', 'Gunabati', '3583', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(567, 1, 'Langalkot', 'Langalkot', '3580', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(568, 1, 'Muradnagar', 'Bangra', '3543', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(569, 1, 'Muradnagar', 'Companyganj', '3542', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(570, 1, 'Muradnagar', 'Muradnagar', '3540', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(571, 1, 'Muradnagar', 'Pantibazar', '3545', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(572, 1, 'Muradnagar', 'Ramchandarpur', '3541', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(573, 1, 'Muradnagar', 'Sonakanda', '3544', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(574, 9, 'Chiringga', 'Badarkali', '4742', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(575, 9, 'Chiringga', 'Chiringga', '4740', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(576, 9, 'Chiringga', 'Chiringga S.O', '4741', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(577, 9, 'Chiringga', 'Malumghat', '4743', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(578, 9, 'Coxs Bazar Sadar', 'Coxs Bazar Sadar', '4700', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(579, 9, 'Coxs Bazar Sadar', 'Eidga', '4702', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(580, 9, 'Coxs Bazar Sadar', 'Zhilanja', '4701', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(581, 9, 'Gorakghat', 'Gorakghat', '4710', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(582, 9, 'Kutubdia', 'Kutubdia', '4720', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(583, 9, 'Ramu', 'Ramu', '4730', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(584, 9, 'Teknaf', 'Hnila', '4761', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(585, 9, 'Teknaf', 'St.Martin', '4762', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(586, 9, 'Teknaf', 'Teknaf', '4760', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(587, 9, 'Ukhia', 'Ukhia', '4750', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(588, 2, 'Chhagalnaia', 'Chhagalnaia', '3910', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(589, 2, 'Chhagalnaia', 'Daraga Hat', '3912', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(590, 2, 'Chhagalnaia', 'Maharajganj', '3911', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(591, 2, 'Chhagalnaia', 'Puabashimulia', '3913', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(592, 2, 'Dagonbhuia', 'Chhilonia', '3922', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(593, 2, 'Dagonbhuia', 'Dagondhuia', '3920', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(594, 2, 'Dagonbhuia', 'Dudmukha', '3921', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(595, 2, 'Dagonbhuia', 'Rajapur', '3923', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(596, 2, 'Feni Sadar', 'Fazilpur', '3901', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(597, 2, 'Feni Sadar', 'Feni Sadar', '3900', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(598, 2, 'Feni Sadar', 'Laskarhat', '3903', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(599, 2, 'Feni Sadar', 'Sharshadie', '3902', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(600, 2, 'Pashurampur', 'Fulgazi', '3942', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(601, 2, 'Pashurampur', 'Munshirhat', '3943', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(602, 2, 'Pashurampur', 'Pashurampur', '3940', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(603, 2, 'Pashurampur', 'Shuarbazar', '3941', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(604, 2, 'Sonagazi', 'Ahmadpur', '3932', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(605, 2, 'Sonagazi', 'Kazirhat', '3933', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(606, 2, 'Sonagazi', 'Motiganj', '3931', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(607, 2, 'Sonagazi', 'Sonagazi', '3930', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(608, 10, 'Diginala', 'Diginala', '4420', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(609, 10, 'Khagrachari Sadar', 'Khagrachari Sadar', '4400', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(610, 10, 'Laxmichhari', 'Laxmichhari', '4470', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(611, 10, 'Mahalchhari', 'Mahalchhari', '4430', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(612, 10, 'Manikchhari', 'Manikchhari', '4460', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(613, 10, 'Matiranga', 'Matiranga', '4450', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(614, 10, 'Panchhari', 'Panchhari', '4410', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(615, 10, 'Ramghar Head Office', 'Ramghar Head Office', '4440', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(616, 7, 'Char Alexgander', 'Char Alexgander', '3730', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(617, 7, 'Char Alexgander', 'Hajirghat', '3731', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(618, 7, 'Char Alexgander', 'Ramgatirhat', '3732', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(619, 7, 'Lakshimpur Sadar', 'Amani Lakshimpur', '3709', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(620, 7, 'Lakshimpur Sadar', 'Bhabaniganj', '3702', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(621, 7, 'Lakshimpur Sadar', 'Chandraganj', '3708', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(622, 7, 'Lakshimpur Sadar', 'Choupalli', '3707', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(623, 7, 'Lakshimpur Sadar', 'Dalal Bazar', '3701', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(624, 7, 'Lakshimpur Sadar', 'Duttapara', '3706', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(625, 7, 'Lakshimpur Sadar', 'Keramatganj', '3704', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(626, 7, 'Lakshimpur Sadar', 'Lakshimpur Sadar', '3700', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(627, 7, 'Lakshimpur Sadar', 'Mandari', '3703', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(628, 7, 'Lakshimpur Sadar', 'Rupchara', '3705', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(629, 7, 'Ramganj', 'Alipur', '3721', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(630, 7, 'Ramganj', 'Dolta', '3725', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(631, 7, 'Ramganj', 'Kanchanpur', '3723', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(632, 7, 'Ramganj', 'Naagmud', '3724', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(633, 7, 'Ramganj', 'Panpara', '3722', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(634, 7, 'Ramganj', 'Ramganj', '3720', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(635, 7, 'Raypur', 'Bhuabari', '3714', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(636, 7, 'Raypur', 'Haydarganj', '3713', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(637, 7, 'Raypur', 'Nagerdighirpar', '3712', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(638, 7, 'Raypur', 'Rakhallia', '3711', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(639, 7, 'Raypur', 'Raypur', '3710', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(640, 5, 'Basurhat', 'Basur Hat', '3850', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(641, 5, 'Basurhat', 'Charhajari', '3851', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(642, 5, 'Begumganj', 'Alaiarpur', '3831', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(643, 5, 'Begumganj', 'Amisha Para', '3847', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(644, 5, 'Begumganj', 'Banglabazar', '3822', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(645, 5, 'Begumganj', 'Bazra', '3824', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(646, 5, 'Begumganj', 'Begumganj', '3820', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(647, 5, 'Begumganj', 'Bhabani Jibanpur', '3837', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(648, 5, 'Begumganj', 'Choumohani', '3821', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(649, 5, 'Begumganj', 'Dauti', '3843', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(650, 5, 'Begumganj', 'Durgapur', '3848', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(651, 5, 'Begumganj', 'Gopalpur', '3828', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(652, 5, 'Begumganj', 'Jamidar Hat', '3825', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(653, 5, 'Begumganj', 'Joyag', '3844', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(654, 5, 'Begumganj', 'Joynarayanpur', '3829', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(655, 5, 'Begumganj', 'Khalafat Bazar', '3833', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(656, 5, 'Begumganj', 'Khalishpur', '3842', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(657, 5, 'Begumganj', 'Maheshganj', '3838', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(658, 5, 'Begumganj', 'Mir Owarishpur', '3823', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(659, 5, 'Begumganj', 'Nadona', '3839', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(660, 5, 'Begumganj', 'Nandiapara', '3841', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(661, 5, 'Begumganj', 'Oachhekpur', '3835', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(662, 5, 'Begumganj', 'Rajganj', '3834', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(663, 5, 'Begumganj', 'Sonaimuri', '3827', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(664, 5, 'Begumganj', 'Tangirpar', '3832', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(665, 5, 'Begumganj', 'namer Hat', '3845', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(666, 5, 'Chatkhil', 'Bansa Bazar', '3879', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(667, 5, 'Chatkhil', 'Bodalcourt', '3873', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(668, 5, 'Chatkhil', 'Chatkhil', '3870', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(669, 5, 'Chatkhil', 'Dosh Gharia', '3878', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(670, 5, 'Chatkhil', 'Karihati', '3877', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(671, 5, 'Chatkhil', 'Khilpara', '3872', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(672, 5, 'Chatkhil', 'Palla', '3871', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(673, 5, 'Chatkhil', 'Rezzakpur', '3874', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(674, 5, 'Chatkhil', 'Sahapur', '3881', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(675, 5, 'Chatkhil', 'Sampara', '3882', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(676, 5, 'Chatkhil', 'Shingbahura', '3883', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(677, 5, 'Chatkhil', 'Solla', '3875', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(678, 5, 'Hatiya', 'Afazia', '3891', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(679, 5, 'Hatiya', 'Hatiya', '3890', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(680, 5, 'Hatiya', 'Tamoraddi', '3892', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(681, 5, 'Noakhali Sadar', 'Chaprashir Hat', '3811', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(682, 5, 'Noakhali Sadar', 'Char Jabbar', '3812', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(683, 5, 'Noakhali Sadar', 'Charam Tua', '3809', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(684, 5, 'Noakhali Sadar', 'Din Monir Hat', '3803', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(685, 5, 'Noakhali Sadar', 'Kabirhat', '3807', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(686, 5, 'Noakhali Sadar', 'Khalifar Hat', '3808', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(687, 5, 'Noakhali Sadar', 'Mriddarhat', '3806', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(688, 5, 'Noakhali Sadar', 'Noakhali College', '3801', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(689, 5, 'Noakhali Sadar', 'Noakhali Sadar', '3800', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(690, 5, 'Noakhali Sadar', 'Pak Kishoreganj', '3804', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(691, 5, 'Noakhali Sadar', 'Sonapur', '3802', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(692, 5, 'Senbag', 'Beezbag', '3862', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(693, 5, 'Senbag', 'Chatarpaia', '3864', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(694, 5, 'Senbag', 'Kallyandi', '3861', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(695, 5, 'Senbag', 'Kankirhat', '3863', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(696, 5, 'Senbag', 'Senbag', '3860', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(697, 5, 'Senbag', 'T.P. Lamua', '3865', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(698, 4, 'Barakal', 'Barakal', '4570', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(699, 4, 'Bilaichhari', 'Bilaichhari', '4550', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(700, 4, 'Jarachhari', 'Jarachhari', '4560', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(701, 4, 'Kalampati', 'Betbunia', '4511', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(702, 4, 'Kalampati', 'Kalampati', '4510', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(703, 4, 'kaptai', 'Chandraghona', '4531', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(704, 4, 'kaptai', 'Kaptai', '4530', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(705, 4, 'kaptai', 'Kaptai Nuton Bazar', '4533', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(706, 4, 'kaptai', 'Kaptai Project', '4532', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(707, 4, 'Longachh', 'Longachh', '4580', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(708, 4, 'Marishya', 'Marishya', '4590', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(709, 4, 'Naniachhar', 'Nanichhar', '4520', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(710, 4, 'Rajsthali', 'Rajsthali', '4540', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(711, 4, 'Rangamati Sadar', 'Rangamati Sadar', '4500', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(712, 28, 'Bagerhat Sadar', 'Bagerhat Sadar', '9300', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(713, 28, 'Bagerhat Sadar', 'P.C College', '9301', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(714, 28, 'Bagerhat Sadar', 'Rangdia', '9302', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(715, 28, 'Chalna Ankorage', 'Chalna Ankorage', '9350', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(716, 28, 'Chalna Ankorage', 'Mongla Port', '9351', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(717, 28, 'Chitalmari', 'Barabaria', '9361', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(718, 28, 'Chitalmari', 'Chitalmari', '9360', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(719, 28, 'Fakirhat', 'Bhanganpar Bazar', '9372', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(720, 28, 'Fakirhat', 'Fakirhat', '9370', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(721, 28, 'Fakirhat', 'Mansa', '9371', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(722, 28, 'Kachua UPO', 'Kachua', '9310', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(723, 28, 'Kachua UPO', 'Sonarkola', '9311', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(724, 28, 'Mollahat', 'Charkulia', '9383', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(725, 28, 'Mollahat', 'Dariala', '9382', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(726, 28, 'Mollahat', 'Kahalpur', '9381', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(727, 28, 'Mollahat', 'Mollahat', '9380', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(728, 28, 'Mollahat', 'Nagarkandi', '9384', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(729, 28, 'Mollahat', 'Pak Gangni', '9385', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(730, 28, 'Morelganj', 'Morelganj', '9320', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(731, 28, 'Morelganj', 'Sannasi Bazar', '9321', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(732, 28, 'Morelganj', 'Telisatee', '9322', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(733, 28, 'Rampal', 'Foylahat', '9341', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(734, 28, 'Rampal', 'Gourambha', '9343', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(735, 28, 'Rampal', 'Rampal', '9340', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(736, 28, 'Rampal', 'Sonatunia', '9342', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(737, 28, 'Rayenda', 'Rayenda', '9330', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(738, 24, 'Alamdanga', 'Alamdanga', '7210', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(739, 24, 'Alamdanga', 'Hardi', '7211', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(740, 24, 'Chuadanga Sadar', 'Chuadanga Sadar', '7200', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(741, 24, 'Chuadanga Sadar', 'Munshiganj', '7201', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(742, 24, 'Damurhuda', 'Andulbaria', '7222', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(743, 24, 'Damurhuda', 'Damurhuda', '7220', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(744, 24, 'Damurhuda', 'Darshana', '7221', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(745, 24, 'Doulatganj', 'Doulatganj', '7230', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(746, 20, 'Bagharpara', 'Bagharpara', '7470', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(747, 20, 'Bagharpara', 'Gouranagar', '7471', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(748, 20, 'Chaugachha', 'Chougachha', '7410', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(749, 20, 'Jessore Sadar', 'Basundia', '7406', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(750, 20, 'Jessore Sadar', 'Chanchra', '7402', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(751, 20, 'Jessore Sadar', 'Churamankathi', '7407', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(752, 20, 'Jessore Sadar', 'Jessore Airbach', '7404', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(753, 20, 'Jessore Sadar', 'Jessore canttonment', '7403', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(754, 20, 'Jessore Sadar', 'Jessore Sadar', '7400', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(755, 20, 'Jessore Sadar', 'Jessore Upa-Shahar', '7401', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(756, 20, 'Jessore Sadar', 'Rupdia', '7405', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(757, 20, 'Jhikargachha', 'Jhikargachha', '7420', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(758, 20, 'Keshabpur', 'Keshobpur', '7450', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(759, 20, 'Monirampur', 'Monirampur', '7440', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(760, 20, 'Noapara', 'Bhugilhat', '7462', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(761, 20, 'Noapara', 'Noapara', '7460', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(762, 20, 'Noapara', 'Rajghat', '7461', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(763, 20, 'Sarsa', 'Bag Achra', '7433', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(764, 20, 'Sarsa', 'Benapole', '7431', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(765, 20, 'Sarsa', 'Jadabpur', '7432', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(766, 20, 'Sarsa', 'Sarsa', '7430', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(767, 29, 'Harinakundu', 'Harinakundu', '7310', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(768, 29, 'Jinaidaha Sadar', 'Jinaidaha Cadet College', '7301', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(769, 29, 'Jinaidaha Sadar', 'Jinaidaha Sadar', '7300', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(770, 29, 'Kotchandpur', 'Kotchandpur', '7330', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(771, 29, 'Maheshpur', 'Maheshpur', '7340', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(772, 29, 'Naldanga', 'Hatbar Bazar', '7351', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(773, 29, 'Naldanga', 'Naldanga', '7350', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(774, 29, 'Shailakupa', 'Kumiradaha', '7321', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(775, 29, 'Shailakupa', 'Shailakupa', '7320', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(776, 27, 'Alaipur', 'Alaipur', '9240', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(777, 27, 'Alaipur', 'Belphulia', '9242', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(778, 27, 'Alaipur', 'Rupsha', '9241', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(779, 27, 'Batiaghat', 'Batiaghat', '9260', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(780, 27, 'Batiaghat', 'Surkalee', '9261', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(781, 27, 'Chalna Bazar', 'Bajua', '9272', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(782, 27, 'Chalna Bazar', 'Chalna Bazar', '9270', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(783, 27, 'Chalna Bazar', 'Dakup', '9271', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(784, 27, 'Chalna Bazar', 'Nalian', '9273', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(785, 27, 'Digalia', 'Chandni Mahal', '9221', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(786, 27, 'Digalia', 'Digalia', '9220', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(787, 27, 'Digalia', 'Gazirhat', '9224', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(788, 27, 'Digalia', 'Ghoshghati', '9223', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(789, 27, 'Digalia', 'Senhati', '9222', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(790, 27, 'Khulna Sadar', 'Atra Shilpa Area', '9207', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(791, 27, 'Khulna Sadar', 'BIT Khulna', '9203', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(792, 27, 'Khulna Sadar', 'Doulatpur', '9202', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(793, 27, 'Khulna Sadar', 'Jahanabad Canttonmen', '9205', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(794, 27, 'Khulna Sadar', 'Khula Sadar', '9100', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(795, 27, 'Khulna Sadar', 'Khulna G.P.O', '9000', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(796, 27, 'Khulna Sadar', 'Khulna Shipyard', '9201', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(797, 27, 'Khulna Sadar', 'Khulna University', '9208', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(798, 27, 'Khulna Sadar', 'Siramani', '9204', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(799, 27, 'Khulna Sadar', 'Sonali Jute Mills', '9206', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(800, 27, 'Madinabad', 'Amadee', '9291', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(801, 27, 'Madinabad', 'Madinabad', '9290', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(802, 27, 'Paikgachha', 'Chandkhali', '9284', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(803, 27, 'Paikgachha', 'Garaikhali', '9285', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(804, 27, 'Paikgachha', 'Godaipur', '9281', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(805, 27, 'Paikgachha', 'Kapilmoni', '9282', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(806, 27, 'Paikgachha', 'Katipara', '9283', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(807, 27, 'Paikgachha', 'Paikgachha', '9280', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(808, 27, 'Phultala', 'Phultala', '9210', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(809, 27, 'Sajiara', 'Chuknagar', '9252', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(810, 27, 'Sajiara', 'Ghonabanda', '9251', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(811, 27, 'Sajiara', 'Sajiara', '9250', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(812, 27, 'Sajiara', 'Shahapur', '9253', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(813, 27, 'Terakhada', 'Pak Barasat', '9231', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(814, 27, 'Terakhada', 'Terakhada', '9230', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(815, 25, 'Bheramara', 'Allardarga', '7042', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(816, 25, 'Bheramara', 'Bheramara', '7040', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(817, 25, 'Bheramara', 'Ganges Bheramara', '7041', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(818, 25, 'Janipur', 'Janipur', '7020', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(819, 25, 'Janipur', 'Khoksa', '7021', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(820, 25, 'Kumarkhali', 'Kumarkhali', '7010', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(821, 25, 'Kumarkhali', 'Panti', '7011', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(822, 25, 'Kustia Sadar', 'Islami University', '7003', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(823, 25, 'Kustia Sadar', 'Jagati', '7002', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(824, 25, 'Kustia Sadar', 'Kushtia Mohini', '7001', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(825, 25, 'Kustia Sadar', 'Kustia Sadar', '7000', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(826, 25, 'Mirpur', 'Amla Sadarpur', '7032', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(827, 25, 'Mirpur', 'Mirpur', '7030', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(828, 25, 'Mirpur', 'Poradaha', '7031', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(829, 25, 'Rafayetpur', 'Khasmathurapur', '7052', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(830, 25, 'Rafayetpur', 'Rafayetpur', '7050', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(831, 25, 'Rafayetpur', 'Taragunia', '7051', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(832, 26, 'Arpara', 'Arpara', '7620', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(833, 26, 'Magura Sadar', 'Magura Sadar', '7600', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(834, 26, 'Mohammadpur', 'Binodpur', '7631', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(835, 26, 'Mohammadpur', 'Mohammadpur', '7630', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(836, 26, 'Mohammadpur', 'Nahata', '7632', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(837, 26, 'Shripur', 'Langalbadh', '7611', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(838, 26, 'Shripur', 'Nachol', '7612', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(839, 26, 'Shripur', 'Shripur', '7610', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(840, 22, 'Gangni', 'Gangni', '7110', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(841, 22, 'Meherpur Sadar', 'Amjhupi', '7101', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(842, 22, 'Meherpur Sadar', 'Amjhupi', '7152', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(843, 22, 'Meherpur Sadar', 'Meherpur Sadar', '7100', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(844, 22, 'Meherpur Sadar', 'Mujib Nagar Complex', '7102', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(845, 23, 'Kalia', 'Kalia', '7520', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(846, 23, 'Laxmipasha', 'Baradia', '7514', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(847, 23, 'Laxmipasha', 'Itna', '7512', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(848, 23, 'Laxmipasha', 'Laxmipasha', '7510', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(849, 23, 'Laxmipasha', 'Lohagora', '7511', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(850, 23, 'Laxmipasha', 'Naldi', '7513', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(851, 23, 'Mohajan', 'Mohajan', '7521', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(852, 23, 'Narail Sadar', 'Narail Sadar', '7500', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(853, 23, 'Narail Sadar', 'Ratanganj', '7501', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(854, 21, 'Ashashuni', 'Ashashuni', '9460', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(855, 21, 'Ashashuni', 'Baradal', '9461', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(856, 21, 'Debbhata', 'Debbhata', '9430', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(857, 21, 'Debbhata', 'Gurugram', '9431', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(858, 21, 'kalaroa', 'Chandanpur', '9415', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(859, 21, 'kalaroa', 'Hamidpur', '9413', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(860, 21, 'kalaroa', 'Jhaudanga', '9412', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(861, 21, 'kalaroa', 'kalaroa', '9410', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(862, 21, 'kalaroa', 'Khordo', '9414', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(863, 21, 'kalaroa', 'Murarikati', '9411', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(864, 21, 'Kaliganj UPO', 'Kaliganj UPO', '9440', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(865, 21, 'Kaliganj UPO', 'Nalta Mubaroknagar', '9441', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(866, 21, 'Kaliganj UPO', 'Ratanpur', '9442', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(867, 21, 'Nakipur', 'Buri Goalini', '9453', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(868, 21, 'Nakipur', 'Gabura', '9454', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(869, 21, 'Nakipur', 'Habinagar', '9455', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(870, 21, 'Nakipur', 'Nakipur', '9450', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(871, 21, 'Nakipur', 'Naobeki', '9452', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(872, 21, 'Nakipur', 'Noornagar', '9451', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(873, 21, 'Satkhira Sadar', 'Budhhat', '9403', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(874, 21, 'Satkhira Sadar', 'Gunakar kati', '9402', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(875, 21, 'Satkhira Sadar', 'Satkhira Islamia Acc', '9401', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(876, 21, 'Satkhira Sadar', 'Satkhira Sadar', '9400', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(877, 21, 'Taala', 'Patkelghata', '9421', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(878, 21, 'Taala', 'Taala', '9420', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(879, 38, 'Azmireeganj', 'Azmireeganj', '3360', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(880, 38, 'Bahubal', 'Bahubal', '3310', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(881, 38, 'Baniachang', 'Baniachang', '3350', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(882, 38, 'Baniachang', 'Jatrapasha', '3351', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(883, 38, 'Baniachang', 'Kadirganj', '3352', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(884, 38, 'Chunarughat', 'Chandpurbagan', '3321', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(885, 38, 'Chunarughat', 'Chunarughat', '3320', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(886, 38, 'Chunarughat', 'Narapati', '3322', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(887, 38, 'Hobiganj Sadar', 'Gopaya', '3302', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(888, 38, 'Hobiganj Sadar', 'Hobiganj Sadar', '3300', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(889, 38, 'Hobiganj Sadar', 'Shaestaganj', '3301', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(890, 38, 'Kalauk', 'Kalauk', '3340', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(891, 38, 'Kalauk', 'Lakhai', '3341', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(892, 38, 'Madhabpur', 'Itakhola', '3331', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(893, 38, 'Madhabpur', 'Madhabpur', '3330', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(894, 38, 'Madhabpur', 'Saihamnagar', '3333', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(895, 38, 'Madhabpur', 'Shahajibazar', '3332', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(896, 38, 'Nabiganj', 'Digalbak', '3373', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(897, 38, 'Nabiganj', 'Golduba', '3372', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(898, 38, 'Nabiganj', 'Goplarbazar', '3371', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(899, 38, 'Nabiganj', 'Inathganj', '3374', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(900, 38, 'Nabiganj', 'Nabiganj', '3370', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(901, 37, 'Baralekha', 'Baralekha', '3250', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(902, 37, 'Baralekha', 'Dhakkhinbag', '3252', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(903, 37, 'Baralekha', 'Juri', '3251', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(904, 37, 'Baralekha', 'Purbashahabajpur', '3253', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(905, 37, 'Kamalganj', 'Kamalganj', '3220', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(906, 37, 'Kamalganj', 'Keramatnaga', '3221', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(907, 37, 'Kamalganj', 'Munshibazar', '3224', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(908, 37, 'Kamalganj', 'Patrakhola', '3222', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(909, 37, 'Kamalganj', 'Shamsher Nagar', '3223', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(910, 37, 'Kulaura', 'Baramchal', '3237', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(911, 37, 'Kulaura', 'Kajaldhara', '3234', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(912, 37, 'Kulaura', 'Karimpur', '3235', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(913, 37, 'Kulaura', 'Kulaura', '3230', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(914, 37, 'Kulaura', 'Langla', '3232', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(915, 37, 'Kulaura', 'Prithimpasha', '3233', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(916, 37, 'Kulaura', 'Tillagaon', '3231', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(917, 37, 'Moulvibazar Sadar', 'Afrozganj', '3203', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(918, 37, 'Moulvibazar Sadar', 'Barakapan', '3201', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(919, 37, 'Moulvibazar Sadar', 'Monumukh', '3202', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(920, 37, 'Moulvibazar Sadar', 'Moulvibazar Sadar', '3200', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(921, 37, 'Rajnagar', 'Rajnagar', '3240', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(922, 37, 'Srimangal', 'Kalighat', '3212', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(923, 37, 'Srimangal', 'Khejurichhara', '3213', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(924, 37, 'Srimangal', 'Narain Chora', '3211', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(925, 37, 'Srimangal', 'Satgaon', '3214', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(926, 37, 'Srimangal', 'Srimangal', '3210', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(927, 39, 'Bishamsarpur', 'Bishamsapur', '3010', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(928, 39, 'Chhatak', 'Chhatak', '3080', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(929, 39, 'Chhatak', 'Chhatak Cement Facto', '3081', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(930, 39, 'Chhatak', 'Chhatak Paper Mills', '3082', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(931, 39, 'Chhatak', 'Chourangi Bazar', '3893', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(932, 39, 'Chhatak', 'Gabindaganj', '3083', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(933, 39, 'Chhatak', 'Gabindaganj Natun Ba', '3084', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(934, 39, 'Chhatak', 'Islamabad', '3088', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(935, 39, 'Chhatak', 'jahidpur', '3087', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(936, 39, 'Chhatak', 'Khurma', '3085', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(937, 39, 'Chhatak', 'Moinpur', '3086', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(938, 39, 'Dhirai Chandpur', 'Dhirai Chandpur', '3040', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(939, 39, 'Dhirai Chandpur', 'Jagdal', '3041', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(940, 39, 'Duara bazar', 'Duara bazar', '3070', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(941, 39, 'Ghungiar', 'Ghungiar', '3050', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(942, 39, 'Jagnnathpur', 'Atuajan', '3062', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(943, 39, 'Jagnnathpur', 'Hasan Fatemapur', '3063', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(944, 39, 'Jagnnathpur', 'Jagnnathpur', '3060', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(945, 39, 'Jagnnathpur', 'Rasulganj', '3064', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(946, 39, 'Jagnnathpur', 'Shiramsi', '3065', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(947, 39, 'Jagnnathpur', 'Syedpur', '3061', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(948, 39, 'Sachna', 'Sachna', '3020', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(949, 39, 'Sunamganj Sadar', 'Pagla', '3001', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(950, 39, 'Sunamganj Sadar', 'Patharia', '3002', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(951, 39, 'Sunamganj Sadar', 'Sunamganj Sadar', '3000', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(952, 39, 'Tahirpur', 'Tahirpur', '3030', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(953, 36, 'Balaganj', 'Balaganj', '3120', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(954, 36, 'Balaganj', 'Begumpur', '3125', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(955, 36, 'Balaganj', 'Brahman Shashon', '3122', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(956, 36, 'Balaganj', 'Gaharpur', '3128', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(957, 36, 'Balaganj', 'Goala Bazar', '3124', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(958, 36, 'Balaganj', 'Karua', '3121', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(959, 36, 'Balaganj', 'Kathal Khair', '3127', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(960, 36, 'Balaganj', 'Natun Bazar', '3129', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(961, 36, 'Balaganj', 'Omarpur', '3126', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(962, 36, 'Balaganj', 'Tajpur', '3123', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(963, 36, 'Bianibazar', 'Bianibazar', '3170', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(964, 36, 'Bianibazar', 'Churkai', '3175', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(965, 36, 'Bianibazar', 'jaldup', '3171', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(966, 36, 'Bianibazar', 'Kurar bazar', '3173', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(967, 36, 'Bianibazar', 'Mathiura', '3172', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(968, 36, 'Bianibazar', 'Salia bazar', '3174', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(969, 36, 'Bishwanath', 'Bishwanath', '3130', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(970, 36, 'Bishwanath', 'Dashghar', '3131', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(971, 36, 'Bishwanath', 'Deokalas', '3133', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(972, 36, 'Bishwanath', 'Doulathpur', '3132', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(973, 36, 'Bishwanath', 'Singer kanch', '3134', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(974, 36, 'Fenchuganj', 'Fenchuganj', '3116', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(975, 36, 'Fenchuganj', 'Fenchuganj SareKarkh', '3117', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(976, 36, 'Goainhat', 'Chiknagul', '3152', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(977, 36, 'Goainhat', 'Goainhat', '3150', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(978, 36, 'Goainhat', 'Jaflong', '3151', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(979, 36, 'Gopalganj', 'banigram', '3164', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(980, 36, 'Gopalganj', 'Chandanpur', '3165', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(981, 36, 'Gopalganj', 'Dakkhin Bhadashore', '3162', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(982, 36, 'Gopalganj', 'Dhaka Dakkhin', '3161', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(983, 36, 'Gopalganj', 'Gopalgannj', '3160', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(984, 36, 'Gopalganj', 'Ranaping', '3163', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(985, 36, 'Jaintapur', 'Jainthapur', '3156', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(986, 36, 'Jakiganj', 'Ichhamati', '3191', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(987, 36, 'Jakiganj', 'Jakiganj', '3190', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(988, 36, 'Kanaighat', 'Chatulbazar', '3181', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(989, 36, 'Kanaighat', 'Gachbari', '3183', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(990, 36, 'Kanaighat', 'Kanaighat', '3180', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(991, 36, 'Kanaighat', 'Manikganj', '3182', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(992, 36, 'Kompanyganj', 'Kompanyganj', '3140', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(993, 36, 'Sylhet Sadar', 'Birahimpur', '3106', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(994, 36, 'Sylhet Sadar', 'Jalalabad', '3107', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(995, 36, 'Sylhet Sadar', 'Jalalabad Cantoment', '3104', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(996, 36, 'Sylhet Sadar', 'Kadamtali', '3111', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(997, 36, 'Sylhet Sadar', 'Kamalbazer', '3112', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(998, 36, 'Sylhet Sadar', 'Khadimnagar', '3103', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(999, 36, 'Sylhet Sadar', 'Lalbazar', '3113', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1000, 36, 'Sylhet Sadar', 'Mogla', '3108', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1001, 36, 'Sylhet Sadar', 'Ranga Hajiganj', '3109', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1002, 36, 'Sylhet Sadar', 'Shahajalal Science &', '3114', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1003, 36, 'Sylhet Sadar', 'Silam', '3105', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1004, 36, 'Sylhet Sadar', 'Sylhe Sadar', '3100', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1005, 36, 'Sylhet Sadar', 'Sylhet Biman Bondar', '3102', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1006, 36, 'Sylhet Sadar', 'Sylhet Cadet Col', '3101', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1007, 35, 'Amtali', 'Amtali', '8710', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1008, 35, 'Bamna', 'Bamna', '8730', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1009, 35, 'Barguna Sadar', 'Barguna Sadar', '8700', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1010, 35, 'Barguna Sadar', 'Nali Bandar', '8701', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1011, 35, 'Betagi', 'Betagi', '8740', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1012, 35, 'Betagi', 'Darul Ulam', '8741', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1013, 35, 'Patharghata', 'Kakchira', '8721', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1014, 35, 'Patharghata', 'Patharghata', '8720', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1015, 33, 'Agailzhara', 'Agailzhara', '8240', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1016, 33, 'Agailzhara', 'Gaila', '8241', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1017, 33, 'Agailzhara', 'Paisarhat', '8242', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1018, 33, 'Babuganj', 'Babuganj', '8210', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1019, 33, 'Babuganj', '33 Cadet', '8216', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1020, 33, 'Babuganj', 'Chandpasha', '8212', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1021, 33, 'Babuganj', 'Madhabpasha', '8213', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1022, 33, 'Babuganj', 'Nizamuddin College', '8215', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1023, 33, 'Babuganj', 'Rahamatpur', '8211', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1024, 33, 'Babuganj', 'Thakur Mallik', '8214', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1025, 33, 'Barajalia', 'Barajalia', '8260', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1026, 33, 'Barajalia', 'Osman Manjil', '8261', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1027, 33, 'Barishal Sadar', 'Barishal Sadar', '8200', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1028, 33, 'Barishal Sadar', 'Bukhainagar', '8201', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1029, 33, 'Barishal Sadar', 'Jaguarhat', '8206', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1030, 33, 'Barishal Sadar', 'Kashipur', '8205', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1031, 33, 'Barishal Sadar', 'Patang', '8204', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1032, 33, 'Barishal Sadar', 'Saheberhat', '8202', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1033, 33, 'Barishal Sadar', 'Sugandia', '8203', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1034, 33, 'Gouranadi', 'Batajor', '8233', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1035, 33, 'Gouranadi', 'Gouranadi', '8230', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1036, 33, 'Gouranadi', 'Kashemabad', '8232', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1037, 33, 'Gouranadi', 'Tarki Bandar', '8231', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1038, 33, 'Mahendiganj', 'Langutia', '8274', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1039, 33, 'Mahendiganj', 'Laskarpur', '8271', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1040, 33, 'Mahendiganj', 'Mahendiganj', '8270', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1041, 33, 'Mahendiganj', 'Nalgora', '8273', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1042, 33, 'Mahendiganj', 'Ulania', '8272', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1043, 33, 'Muladi', 'Charkalekhan', '8252', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1044, 33, 'Muladi', 'Kazirchar', '8251', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1045, 33, 'Muladi', 'Muladi', '8250', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1046, 33, 'Sahebganj', 'Charamandi', '8281', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1047, 33, 'Sahebganj', 'kalaskati', '8284', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1048, 33, 'Sahebganj', 'Padri Shibpur', '8282', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1049, 33, 'Sahebganj', 'Sahebganj', '8280', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1050, 33, 'Sahebganj', 'Shialguni', '8283', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1051, 33, 'Uzirpur', 'Dakuarhat', '8223', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1052, 33, 'Uzirpur', 'Dhamura', '8221', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1053, 33, 'Uzirpur', 'Jugirkanda', '8222', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1054, 33, 'Uzirpur', 'Shikarpur', '8224', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1055, 33, 'Uzirpur', 'Uzirpur', '8220', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1056, 34, 'Bhola Sadar', 'Bhola Sadar', '8300', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1057, 34, 'Bhola Sadar', 'Joynagar', '8301', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1058, 34, 'Borhanuddin UPO', 'Borhanuddin UPO', '8320', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1059, 34, 'Borhanuddin UPO', 'Mirzakalu', '8321', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1060, 34, 'Charfashion', 'Charfashion', '8340', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1061, 34, 'Charfashion', 'Dularhat', '8341', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1062, 34, 'Charfashion', 'Keramatganj', '8342', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1063, 34, 'Doulatkhan', 'Doulatkhan', '8310', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1064, 34, 'Doulatkhan', 'Hajipur', '8311', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1065, 34, 'Hajirhat', 'Hajirhat', '8360', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1066, 34, 'Hatshoshiganj', 'Hatshoshiganj', '8350', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1067, 34, 'Lalmohan UPO', 'Daurihat', '8331', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1068, 34, 'Lalmohan UPO', 'Gazaria', '8332', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1069, 34, 'Lalmohan UPO', 'Lalmohan UPO', '8330', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1070, 30, 'Jhalokathi Sadar', 'Baukathi', '8402', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1071, 30, 'Jhalokathi Sadar', 'Gabha', '8403', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1072, 30, 'Jhalokathi Sadar', 'Jhalokathi Sadar', '8400', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1073, 30, 'Jhalokathi Sadar', 'Nabagram', '8401', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1074, 30, 'Jhalokathi Sadar', 'Shekherhat', '8404', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1075, 30, 'Kathalia', 'Amua', '8431', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1076, 30, 'Kathalia', 'Kathalia', '8430', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1077, 30, 'Kathalia', 'Niamatee', '8432', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1078, 30, 'Kathalia', 'Shoulajalia', '8433', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1079, 30, 'Nalchhiti', 'Beerkathi', '8421', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1080, 30, 'Nalchhiti', 'Nalchhiti', '8420', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1081, 30, 'Rajapur', 'Rajapur', '8410', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1082, 31, 'Bauphal', 'Bagabandar', '8621', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1083, 31, 'Bauphal', 'Bauphal', '8620', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1084, 31, 'Bauphal', 'Birpasha', '8622', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1085, 31, 'Bauphal', 'Kalaia', '8624', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1086, 31, 'Bauphal', 'Kalishari', '8623', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1087, 31, 'Dashmina', 'Dashmina', '8630', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1088, 31, 'Galachipa', 'Galachipa', '8640', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1089, 31, 'Galachipa', 'Gazipur Bandar', '8641', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1090, 31, 'Khepupara', 'Khepupara', '8650', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1091, 31, 'Khepupara', 'Mahipur', '8651', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1092, 31, 'Patuakhali Sadar', 'Dumkee', '8602', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1093, 31, 'Patuakhali Sadar', 'Moukaran', '8601', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1094, 31, 'Patuakhali Sadar', 'Patuakhali Sadar', '8600', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1095, 31, 'Patuakhali Sadar', 'Rahimabad', '8603', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1096, 31, 'Subidkhali', 'Subidkhali', '8610', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1097, 32, 'Banaripara', 'Banaripara', '8530', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1098, 32, 'Banaripara', 'Chakhar', '8531', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1099, 32, 'Bhandaria', 'Bhandaria', '8550', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1100, 32, 'Bhandaria', 'Dhaoa', '8552', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1101, 32, 'Bhandaria', 'Kanudashkathi', '8551', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1102, 32, 'kaukhali', 'Jolagati', '8513', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1103, 32, 'kaukhali', 'Joykul', '8512', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1104, 32, 'kaukhali', 'Kaukhali', '8510', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1105, 32, 'kaukhali', 'Keundia', '8511', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1106, 32, 'Mathbaria', 'Betmor Natun Hat', '8565', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1107, 32, 'Mathbaria', 'Gulishakhali', '8563', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1108, 32, 'Mathbaria', 'Halta', '8562', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1109, 32, 'Mathbaria', 'Mathbaria', '8560', '2025-07-03 05:17:45', '2025-07-03 05:17:45');
INSERT INTO `thanas` (`id`, `district_id`, `name`, `postoffice`, `postcode`, `created_at`, `updated_at`) VALUES
(1110, 32, 'Mathbaria', 'Shilarganj', '8566', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1111, 32, 'Mathbaria', 'Tiarkhali', '8564', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1112, 32, 'Mathbaria', 'Tushkhali', '8561', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1113, 32, 'Nazirpur', 'Nazirpur', '8540', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1114, 32, 'Nazirpur', 'Sriramkathi', '8541', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1115, 32, 'Pirojpur Sadar', 'Hularhat', '8501', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1116, 32, 'Pirojpur Sadar', 'Parerhat', '8502', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1117, 32, 'Pirojpur Sadar', 'Pirojpur Sadar', '8500', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1118, 32, 'Swarupkathi', 'Darus Sunnat', '8521', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1119, 32, 'Swarupkathi', 'Jalabari', '8523', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1120, 32, 'Swarupkathi', 'Kaurikhara', '8522', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1121, 32, 'Swarupkathi', 'Swarupkathi', '8520', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1122, 14, 'Alamdighi', 'Adamdighi', '5890', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1123, 14, 'Alamdighi', 'Nasharatpur', '5892', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1124, 14, 'Alamdighi', 'Santahar', '5891', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1125, 14, 'Bogra Sadar', 'Bogra Canttonment', '5801', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1126, 14, 'Bogra Sadar', 'Bogra Sadar', '5800', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1127, 14, 'Dhunat', 'Dhunat', '5850', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1128, 14, 'Dhunat', 'Gosaibari', '5851', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1129, 14, 'Dupchachia', 'Dupchachia', '5880', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1130, 14, 'Dupchachia', 'Talora', '5881', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1131, 14, 'Gabtoli', 'Gabtoli', '5820', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1132, 14, 'Gabtoli', 'Sukhanpukur', '5821', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1133, 14, 'Kahalu', 'Kahalu', '5870', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1134, 14, 'Nandigram', 'Nandigram', '5860', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1135, 14, 'Sariakandi', 'Chandan Baisha', '5831', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1136, 14, 'Sariakandi', 'Sariakandi', '5830', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1137, 14, 'Sherpur', 'Chandaikona', '5841', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1138, 14, 'Sherpur', 'Palli Unnyan Accadem', '5842', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1139, 14, 'Sherpur', 'Sherpur', '5840', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1140, 14, 'Shibganj', 'Shibganj', '5810', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1141, 14, 'Sonatola', 'Sonatola', '5826', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1142, 18, 'Bholahat', 'Bholahat', '6330', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1143, 18, 'Chapinawabganj Sadar', 'Amnura', '6303', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1144, 18, 'Chapinawabganj Sadar', 'Chapinawbganj Sadar', '6300', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1145, 18, 'Chapinawabganj Sadar', 'Rajarampur', '6301', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1146, 18, 'Chapinawabganj Sadar', 'Ramchandrapur', '6302', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1147, 18, 'Nachol', 'Mandumala', '6311', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1148, 18, 'Nachol', 'Nachol', '6310', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1149, 18, 'Rohanpur', 'Gomashtapur', '6321', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1150, 18, 'Rohanpur', 'Rohanpur', '6320', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1151, 18, 'Shibganj U.P.O', 'Kansart', '6341', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1152, 18, 'Shibganj U.P.O', 'Manaksha', '6342', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1153, 18, 'Shibganj U.P.O', 'Shibganj U.P.O', '6340', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1154, 17, 'Akkelpur', 'Akklepur', '5940', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1155, 17, 'Akkelpur', 'jamalganj', '5941', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1156, 17, 'Akkelpur', 'Tilakpur', '5942', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1157, 17, 'Joypurhat Sadar', 'Joypurhat Sadar', '5900', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1158, 17, 'kalai', 'kalai', '5930', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1159, 17, 'Khetlal', 'Khetlal', '5920', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1160, 17, 'panchbibi', 'Panchbibi', '5910', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1161, 19, 'Ahsanganj', 'Ahsanganj', '6596', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1162, 19, 'Ahsanganj', 'Bandai', '6597', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1163, 19, 'Badalgachhi', 'Badalgachhi', '6570', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1164, 19, 'Dhamuirhat', 'Dhamuirhat', '6580', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1165, 19, 'Mahadebpur', 'Mahadebpur', '6530', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1166, 19, 'Naogaon Sadar', 'Naogaon Sadar', '6500', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1167, 19, 'Niamatpur', 'Niamatpur', '6520', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1168, 19, 'Nitpur', 'Nitpur', '6550', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1169, 19, 'Nitpur', 'Panguria', '6552', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1170, 19, 'Nitpur', 'Porsa', '6551', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1171, 19, 'Patnitala', 'Patnitala', '6540', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1172, 19, 'Prasadpur', 'Balihar', '6512', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1173, 19, 'Prasadpur', 'Manda', '6511', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1174, 19, 'Prasadpur', 'Prasadpur', '6510', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1175, 19, 'Raninagar', 'Kashimpur', '6591', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1176, 19, 'Raninagar', 'Raninagar', '6590', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1177, 19, 'Sapahar', 'Moduhil', '6561', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1178, 19, 'Sapahar', 'Sapahar', '6560', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1179, 16, 'Gopalpur UPO', 'Abdulpur', '6422', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1180, 16, 'Gopalpur UPO', 'Gopalpur U.P.O', '6420', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1181, 16, 'Gopalpur UPO', 'Lalpur S.O', '6421', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1182, 16, 'Harua', 'Baraigram', '6432', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1183, 16, 'Harua', 'Dayarampur', '6431', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1184, 16, 'Harua', 'Harua', '6430', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1185, 16, 'Hatgurudaspur', 'Hatgurudaspur', '6440', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1186, 16, 'Laxman', 'Laxman', '6410', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1187, 16, 'Natore Sadar', 'Baiddyabal Gharia', '6402', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1188, 16, 'Natore Sadar', 'Digapatia', '6401', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1189, 16, 'Natore Sadar', 'Madhnagar', '6403', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1190, 16, 'Natore Sadar', 'Natore Sadar', '6400', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1191, 16, 'Singra', 'Singra', '6450', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1192, 13, 'Banwarinagar', 'Banwarinagar', '6650', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1193, 13, 'Bera', 'Bera', '6680', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1194, 13, 'Bera', 'Kashinathpur', '6682', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1195, 13, 'Bera', 'Nakalia', '6681', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1196, 13, 'Bera', 'Puran Bharenga', '6683', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1197, 13, 'Bhangura', 'Bhangura', '6640', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1198, 13, 'Chatmohar', 'Chatmohar', '6630', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1199, 13, 'Debottar', 'Debottar', '6610', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1200, 13, 'Ishwardi', 'Dhapari', '6621', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1201, 13, 'Ishwardi', 'Ishwardi', '6620', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1202, 13, 'Ishwardi', 'Pakshi', '6622', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1203, 13, 'Ishwardi', 'Rajapur', '6623', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1204, 13, 'Pabna Sadar', 'Hamayetpur', '6602', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1205, 13, 'Pabna Sadar', 'Kaliko Cotton Mills', '6601', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1206, 13, 'Pabna Sadar', 'Pabna Sadar', '6600', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1207, 13, 'Sathia', 'Sathia', '6670', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1208, 13, 'Sujanagar', 'Sagarkandi', '6661', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1209, 13, 'Sujanagar', 'Sujanagar', '6660', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1210, 15, 'Bagha', 'Arani', '6281', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1211, 15, 'Bagha', 'Bagha', '6280', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1212, 15, 'Bhabaniganj', 'Bhabaniganj', '6250', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1213, 15, 'Bhabaniganj', 'Taharpur', '6251', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1214, 15, 'Charghat', 'Charghat', '6270', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1215, 15, 'Charghat', 'Sarda', '6271', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1216, 15, 'Durgapur', 'Durgapur', '6240', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1217, 15, 'Godagari', 'Godagari', '6290', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1218, 15, 'Godagari', 'Premtoli', '6291', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1219, 15, 'Khod Mohanpur', 'Khodmohanpur', '6220', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1220, 15, 'Lalitganj', 'Lalitganj', '6210', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1221, 15, 'Lalitganj', 'Rajshahi Sugar Mills', '6211', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1222, 15, 'Lalitganj', 'Shyampur', '6212', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1223, 15, 'Putia', 'Putia', '6260', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1224, 15, 'Rajshahi Sadar', 'Binodpur Bazar', '6206', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1225, 15, 'Rajshahi Sadar', 'Ghuramara', '6100', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1226, 15, 'Rajshahi Sadar', 'Kazla', '6204', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1227, 15, 'Rajshahi Sadar', 'Rajshahi Canttonment', '6202', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1228, 15, 'Rajshahi Sadar', 'Rajshahi Court', '6201', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1229, 15, 'Rajshahi Sadar', 'Rajshahi Sadar', '6000', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1230, 15, 'Rajshahi Sadar', 'Rajshahi University', '6205', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1231, 15, 'Rajshahi Sadar', 'Sapura', '6203', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1232, 15, 'Tanor', 'Tanor', '6230', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1233, 12, 'Baiddya Jam Toil', 'Baiddya Jam Toil', '6730', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1234, 12, 'Belkuchi', 'Belkuchi', '6740', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1235, 12, 'Belkuchi', 'Enayetpur', '6751', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1236, 12, 'Belkuchi', 'Rajapur', '6742', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1237, 54, 'Bangla Hili', 'Bangla Hili', '5270', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1238, 54, 'Biral', 'Biral', '5210', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1239, 54, 'Birampur', 'Birampur', '5266', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1240, 54, 'Birganj', 'Birganj', '5220', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1241, 54, 'Chrirbandar', 'Chrirbandar', '5240', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1242, 54, 'Chrirbandar', 'Ranirbandar', '5241', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1243, 54, 'Dinajpur Sadar', 'Dinajpur Rajbari', '5201', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1244, 54, 'Dinajpur Sadar', 'Dinajpur Sadar', '5200', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1245, 54, 'Khansama', 'Khansama', '5230', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1246, 54, 'Khansama', 'Pakarhat', '5231', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1247, 54, 'Maharajganj', 'Maharajganj', '5226', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1248, 54, 'Nababganj', 'Daudpur', '5281', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1249, 54, 'Nababganj', 'Gopalpur', '5282', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1250, 54, 'Nababganj', 'Nababganj', '5280', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1251, 54, 'Osmanpur', 'Ghoraghat', '5291', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1252, 54, 'Osmanpur', 'Osmanpur', '5290', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1253, 54, 'Parbatipur', 'Parbatipur', '5250', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1254, 54, 'Phulbari', 'Phulbari', '5260', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1255, 54, 'Setabganj', 'Setabganj', '5216', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1256, 57, 'Bonarpara', 'Bonarpara', '5750', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1257, 57, 'Bonarpara', 'saghata', '5751', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1258, 57, 'Gaibandha Sadar', 'Gaibandha Sadar', '5700', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1259, 57, 'Gobindaganj', 'Gobindhaganj', '5740', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1260, 57, 'Gobindaganj', 'Mahimaganj', '5741', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1261, 57, 'Palashbari', 'Palashbari', '5730', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1262, 57, 'Phulchhari', 'Bharatkhali', '5761', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1263, 57, 'Phulchhari', 'Phulchhari', '5760', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1264, 57, 'Saadullapur', 'Naldanga', '5711', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1265, 57, 'Saadullapur', 'Saadullapur', '5710', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1266, 57, 'Sundarganj', 'Bamandanga', '5721', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1267, 57, 'Sundarganj', 'Sundarganj', '5720', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1268, 60, 'Bhurungamari', 'Bhurungamari', '5670', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1269, 60, 'Chilmari', 'Chilmari', '5630', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1270, 60, 'Chilmari', 'Jorgachh', '5631', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1271, 60, 'Kurigram Sadar', 'Kurigram Sadar', '5600', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1272, 60, 'Kurigram Sadar', 'Pandul', '5601', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1273, 60, 'Kurigram Sadar', 'Phulbari', '5680', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1274, 60, 'Nageshwar', 'Nageshwar', '5660', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1275, 60, 'Rajarhat', 'Nazimkhan', '5611', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1276, 60, 'Rajarhat', 'Rajarhat', '5610', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1277, 60, 'Rajibpur', 'Rajibpur', '5650', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1278, 60, 'Roumari', 'Roumari', '5640', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1279, 60, 'Ulipur', 'Bazarhat', '5621', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1280, 60, 'Ulipur', 'Ulipur', '5620', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1281, 55, 'Aditmari', 'Aditmari', '5510', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1282, 55, 'Hatibandha', 'Hatibandha', '5530', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1283, 55, 'Lalmonirhat Sadar', 'Kulaghat SO', '5502', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1284, 55, 'Lalmonirhat Sadar', 'Lalmonirhat Sadar', '5500', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1285, 55, 'Lalmonirhat Sadar', 'Moghalhat', '5501', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1286, 55, 'Patgram', 'Baura', '5541', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1287, 55, 'Patgram', 'Burimari', '5542', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1288, 55, 'Patgram', 'Patgram', '5540', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1289, 55, 'Tushbhandar', 'Tushbhandar', '5520', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1290, 56, 'Dimla', 'Dimla', '5350', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1291, 56, 'Dimla', 'Ghaga Kharibari', '5351', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1292, 56, 'Domar', 'Chilahati', '5341', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1293, 56, 'Domar', 'Domar', '5340', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1294, 56, 'Jaldhaka', 'Jaldhaka', '5330', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1295, 56, 'Kishoriganj', 'Kishoriganj', '5320', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1296, 56, 'Nilphamari Sadar', 'Nilphamari Sadar', '5300', '2025-07-03 05:17:45', '2025-07-03 05:17:45'),
(1297, 56, 'Nilphamari Sadar', 'Nilphamari Sugar Mil', '5301', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1298, 56, 'Syedpur', 'Syedpur', '5310', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1299, 56, 'Syedpur', 'Syedpur Upashahar', '5311', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1300, 53, 'Boda', 'Boda', '5010', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1301, 53, 'Chotto Dab', 'Chotto Dab', '5040', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1302, 53, 'Chotto Dab', 'Mirjapur', '5041', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1303, 53, 'Dabiganj', 'Dabiganj', '5020', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1304, 53, 'Panchagra Sadar', 'Panchagar Sadar', '5000', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1305, 53, 'Tetulia', 'Tetulia', '5030', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1306, 59, 'Badarganj', 'Badarganj', '5430', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1307, 59, 'Badarganj', 'Shyampur', '5431', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1308, 59, 'Gangachara', 'Gangachara', '5410', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1309, 59, 'Kaunia', 'Haragachh', '5441', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1310, 59, 'Kaunia', 'Kaunia', '5440', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1311, 59, 'Mithapukur', 'Mithapukur', '5460', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1312, 59, 'Pirgachha', 'Pirgachha', '5450', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1313, 59, 'Rangpur Sadar', 'Alamnagar', '5402', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1314, 59, 'Rangpur Sadar', 'Mahiganj', '5403', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1315, 59, 'Rangpur Sadar', 'Rangpur Cadet Colleg', '5404', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1316, 59, 'Rangpur Sadar', 'Rangpur Carmiecal Col', '5405', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1317, 59, 'Rangpur Sadar', 'Rangpur Sadar', '5400', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1318, 59, 'Rangpur Sadar', 'Rangpur Upa-Shahar', '5401', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1319, 59, 'Taraganj', 'Taraganj', '5420', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1320, 58, 'Baliadangi', 'Baliadangi', '5140', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1321, 58, 'Baliadangi', 'Lahiri', '5141', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1322, 58, 'Jibanpur', 'Jibanpur', '5130', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1323, 58, 'Pirganj', 'Pirganj', '5110', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1324, 58, 'Pirganj', 'Pirganj', '5470', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1325, 58, 'Rani Sankail', 'Nekmarad', '5121', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1326, 58, 'Rani Sankail', 'Rani Sankail', '5120', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1327, 58, 'Thakurgaon Sadar', 'Ruhia', '5103', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1328, 58, 'Thakurgaon Sadar', 'Shibganj', '5102', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1329, 58, 'Thakurgaon Sadar', 'Thakurgaon Road', '5101', '2025-07-03 05:17:46', '2025-07-03 05:17:46'),
(1330, 58, 'Thakurgaon Sadar', 'Thakurgaon Sadar', '5100', '2025-07-03 05:17:46', '2025-07-03 05:17:46');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `role_name` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `district` varchar(255) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'inactive',
  `create_by` bigint(20) UNSIGNED DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `company_id`, `name`, `role_id`, `role_name`, `phone`, `email`, `email_verified_at`, `password`, `address`, `district`, `image`, `status`, `create_by`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 1, 'super admin', 1, 'super_admin', '0124578451', 'test@example.com', NULL, '$2y$12$sRnr69HzMpCuRmWUhqJP.eUdU9n/irQIId.Nv0M67VmrnitkVC7KO', 'test@example.com', 'Dhaka', NULL, 'inactive', NULL, 'Ono00WX08ZD0m1YAYxNpcPajDEccYjwnCnxWv4Dku4sKfVacvt6Q4PjTtDqD', '2025-07-03 05:17:45', '2025-07-03 05:17:45');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `abouts`
--
ALTER TABLE `abouts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `abouts_created_by_foreign` (`created_by`),
  ADD KEY `abouts_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id`),
  ADD KEY `banners_created_by_foreign` (`created_by`),
  ADD KEY `banners_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blogs_slug_unique` (`slug`),
  ADD KEY `blogs_created_by_foreign` (`created_by`),
  ADD KEY `blogs_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `careers`
--
ALTER TABLE `careers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `careers_created_by_foreign` (`created_by`),
  ADD KEY `careers_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_name_unique` (`name`),
  ADD UNIQUE KEY `categories_slug_unique` (`slug`),
  ADD KEY `categories_created_by_foreign` (`created_by`),
  ADD KEY `categories_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `companies`
--
ALTER TABLE `companies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `districts`
--
ALTER TABLE `districts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `events_slug_unique` (`slug`),
  ADD KEY `events_category_id_foreign` (`category_id`),
  ADD KEY `events_created_by_foreign` (`created_by`),
  ADD KEY `events_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `f_a_q_s`
--
ALTER TABLE `f_a_q_s`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `orders_slug_unique` (`slug`),
  ADD KEY `orders_event_id_foreign` (`event_id`);

--
-- Indexes for table `partners`
--
ALTER TABLE `partners`
  ADD PRIMARY KEY (`id`),
  ADD KEY `partners_created_by_foreign` (`created_by`),
  ADD KEY `partners_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_unique` (`name`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `services_slug_unique` (`slug`),
  ADD KEY `services_created_by_foreign` (`created_by`),
  ADD KEY `services_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `settings_created_by_foreign` (`created_by`),
  ADD KEY `settings_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `sliders`
--
ALTER TABLE `sliders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sliders_created_by_foreign` (`created_by`),
  ADD KEY `sliders_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `social_media`
--
ALTER TABLE `social_media`
  ADD PRIMARY KEY (`id`),
  ADD KEY `social_media_created_by_foreign` (`created_by`),
  ADD KEY `social_media_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `sub_categories`
--
ALTER TABLE `sub_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sub_categories_name_unique` (`name`),
  ADD UNIQUE KEY `sub_categories_slug_unique` (`slug`),
  ADD KEY `sub_categories_category_id_foreign` (`category_id`),
  ADD KEY `sub_categories_created_by_foreign` (`created_by`),
  ADD KEY `sub_categories_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `teams`
--
ALTER TABLE `teams`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `teams_phone_unique` (`phone`),
  ADD UNIQUE KEY `teams_email_unique` (`email`),
  ADD KEY `teams_created_by_foreign` (`created_by`),
  ADD KEY `teams_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `terms_conditions`
--
ALTER TABLE `terms_conditions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `terms_conditions_created_by_foreign` (`created_by`),
  ADD KEY `terms_conditions_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`id`),
  ADD KEY `testimonials_created_by_foreign` (`created_by`),
  ADD KEY `testimonials_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `thanas`
--
ALTER TABLE `thanas`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_phone_unique` (`phone`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_company_id_index` (`company_id`),
  ADD KEY `users_role_id_index` (`role_id`),
  ADD KEY `users_role_name_index` (`role_name`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `abouts`
--
ALTER TABLE `abouts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `banners`
--
ALTER TABLE `banners`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `careers`
--
ALTER TABLE `careers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `companies`
--
ALTER TABLE `companies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `districts`
--
ALTER TABLE `districts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `f_a_q_s`
--
ALTER TABLE `f_a_q_s`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=177;

--
-- AUTO_INCREMENT for table `partners`
--
ALTER TABLE `partners`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sliders`
--
ALTER TABLE `sliders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `social_media`
--
ALTER TABLE `social_media`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `sub_categories`
--
ALTER TABLE `sub_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `teams`
--
ALTER TABLE `teams`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `terms_conditions`
--
ALTER TABLE `terms_conditions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `thanas`
--
ALTER TABLE `thanas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1331;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `abouts`
--
ALTER TABLE `abouts`
  ADD CONSTRAINT `abouts_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `abouts_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `banners`
--
ALTER TABLE `banners`
  ADD CONSTRAINT `banners_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `banners_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `blogs`
--
ALTER TABLE `blogs`
  ADD CONSTRAINT `blogs_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `blogs_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `careers`
--
ALTER TABLE `careers`
  ADD CONSTRAINT `careers_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `careers_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `categories_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `categories_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `events`
--
ALTER TABLE `events`
  ADD CONSTRAINT `events_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `events_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `events_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_event_id_foreign` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`);

--
-- Constraints for table `partners`
--
ALTER TABLE `partners`
  ADD CONSTRAINT `partners_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `partners_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `services`
--
ALTER TABLE `services`
  ADD CONSTRAINT `services_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `services_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `settings`
--
ALTER TABLE `settings`
  ADD CONSTRAINT `settings_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `settings_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `sliders`
--
ALTER TABLE `sliders`
  ADD CONSTRAINT `sliders_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `sliders_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `social_media`
--
ALTER TABLE `social_media`
  ADD CONSTRAINT `social_media_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `social_media_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `sub_categories`
--
ALTER TABLE `sub_categories`
  ADD CONSTRAINT `sub_categories_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sub_categories_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `sub_categories_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `teams`
--
ALTER TABLE `teams`
  ADD CONSTRAINT `teams_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `teams_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `terms_conditions`
--
ALTER TABLE `terms_conditions`
  ADD CONSTRAINT `terms_conditions_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `terms_conditions_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD CONSTRAINT `testimonials_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `testimonials_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
