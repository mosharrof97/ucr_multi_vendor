-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 19, 2026 at 07:03 AM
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
-- Database: `uce_db`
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
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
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
  `info` text DEFAULT NULL,
  `map` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `name`, `slogan`, `phone`, `email`, `address`, `thana`, `district`, `logo`, `favicon`, `info`, `map`, `created_at`, `updated_at`) VALUES
(1, 'UCR', NULL, '01478451250', 'admin@gmail.com', 'New Eskaton', NULL, NULL, 'assets/upload/logo/logo_1770438919-714521.png', 'assets/upload/favicon/favicon_1770438919-582591.png', 'Company', NULL, '2026-02-06 19:48:53', '2026-02-07 04:35:19');

-- --------------------------------------------------------

--
-- Table structure for table `admin_password_reset_tokens`
--

CREATE TABLE `admin_password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `admin_sessions`
--

CREATE TABLE `admin_sessions` (
  `id` varchar(255) NOT NULL,
  `admin_user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `admin_users`
--

CREATE TABLE `admin_users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `admin_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `role_name` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'inactive',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_users`
--

INSERT INTO `admin_users` (`id`, `admin_id`, `name`, `role_id`, `role_name`, `phone`, `email`, `email_verified_at`, `password`, `image`, `status`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 1, 'UCR', 1, 'super_admin', '0124578451', 'test@example.com', NULL, '$2y$12$xuXeaZ8bn6n0aj.B8BKTsO2xvzivqaj.lko92UUYt.h8lIBwmB.Ni', NULL, 'inactive', '3Cxt3AfYZUpENbLv7C5ScxYdW9gOU3N6c37P1b7WCXygoGPzGHS3OHdA818Z', '2026-02-06 19:48:54', '2026-02-06 19:48:54');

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
  `company_id` bigint(20) UNSIGNED NOT NULL,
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

--
-- Dumping data for table `blogs`
--

INSERT INTO `blogs` (`id`, `company_id`, `title`, `desc`, `image`, `slug`, `is_active`, `status`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 'Packly Presents Bangladesh Winter Run 2026 ok', 'Packly Presents Bangladesh Winter Run 2026\r\nThe entire planning and on-ground support of this event was proudly managed by Team UCR — including UCR RACE CREW, UCR Logistics, on-ground management, runner kit distribution, as well as the T-shirt and medal design. Every detail was handled with responsibility and dedication by the UCR Team.\r\nFor us, the most important thing is your experience.\r\nDear Runners,\r\nHow did you like the event? If you faced any issues with kit collection, race management, T-shirt, or medal, please let us know. Your feedback will help us organize even better events in the future.\r\nUCR regularly manages corporate events, sports events, and all kinds of on-ground support in a smooth and professional manner.\r\nYour love and trust are our biggest strength.\r\nThank you for being with us.\r\nTeam UCR 💙🏃‍♂️', 'assets/upload/company/blog/blog_1770433348-5614134.jpg', 'packly-presents-bangladesh-winter-run-2026-1770433348xNgNOpSo4iCMfvfVirfw', 1, 2, 1, 1, '2026-02-07 03:02:28', '2026-02-07 03:07:44', NULL);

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
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `company_id`, `name`, `slug`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, 'Student', 'student-1770433676Uo3HVx4LlI751CwkJGtL', 1, '2026-02-07 03:07:56', '2026-02-07 03:07:56'),
(3, 4, 'Student 15KM', 'student-15km-1770497273B4wCpUm7jSuiJBiOvxs7', 1, '2026-02-07 20:47:53', '2026-02-07 20:47:53');

-- --------------------------------------------------------

--
-- Table structure for table `companies`
--

CREATE TABLE `companies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `email` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `thana` varchar(255) DEFAULT NULL,
  `district` varchar(255) DEFAULT NULL,
  `logo` varchar(255) NOT NULL,
  `favicon` varchar(255) DEFAULT NULL,
  `info` text DEFAULT NULL,
  `map` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `companies`
--

INSERT INTO `companies` (`id`, `name`, `username`, `phone`, `email`, `address`, `thana`, `district`, `logo`, `favicon`, `info`, `map`, `created_at`, `updated_at`) VALUES
(1, 'UCR', 'ucr', '01478451250', 'ucr@gmail.com', 'New Eskaton', NULL, NULL, 'assets/upload/logo/logo_1770435116-790512.png', 'assets/upload/favicon/favicon_1770435037-884285.png', 'Company', NULL, '2026-02-06 19:48:54', '2026-02-07 10:42:59'),
(2, 'Velociti', 'velociti', '01478451250', 'mhosain673@gmail.com', 'Kalabagan, Dhaka', NULL, NULL, 'assets/upload/logo/logo_1770461412-774321.png', 'assets/upload/favicon/favicon_1770461413-848959.png', 'Velociti', NULL, '2026-02-07 10:50:13', '2026-02-07 10:50:13'),
(3, 'Velocity', 'velocity', '01778451266', 'velocity@gmail.com', 'Kalabagan, Dhaka', NULL, NULL, 'assets/upload/logo/logo_1770461495-546516.png', 'assets/upload/favicon/favicon_1770461495-124849.png', 'velocity', NULL, '2026-02-07 10:51:35', '2026-02-07 10:51:35'),
(4, 'Dhaka Run', 'dhakarun', '01339410531', 'dhakarun@gmail.com', 'Sonir AKhra, Jatrabari', NULL, NULL, 'assets/upload/logo/logo_1770461909-795639.png', 'assets/upload/favicon/favicon_1770461909-621070.png', 'Dhaka run', NULL, '2026-02-07 10:58:29', '2026-02-07 10:58:29');

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `email` varchar(150) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `status` int(11) NOT NULL DEFAULT 0,
  `is_seen` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `coupons`
--

CREATE TABLE `coupons` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `code` varchar(255) NOT NULL,
  `discount_type` enum('0','1') NOT NULL COMMENT '0 = flat, 1 = percentage',
  `discount` decimal(8,2) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `coupons`
--

INSERT INTO `coupons` (`id`, `company_id`, `name`, `code`, `discount_type`, `discount`, `slug`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, 'Student 50', 'Student50', '0', 50.00, 'student-50-1770434431IC4khVKfTaAkgB4vR5ls', 1, '2026-02-07 03:20:31', '2026-02-07 03:20:31'),
(2, 4, 'Student', 'student60', '0', 60.00, 'student-1770585268SHajAtNqFS35g17pGa6Q', 1, '2026-02-08 21:14:28', '2026-02-08 21:14:28');

-- --------------------------------------------------------

--
-- Table structure for table `distances`
--

CREATE TABLE `distances` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `title_key` varchar(255) NOT NULL,
  `km` int(11) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `distances`
--

INSERT INTO `distances` (`id`, `company_id`, `title`, `title_key`, `km`, `slug`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 4, '5 KM', '5km', 5, '-1770525717OMq5LsJk8rBOrPvttRtZ', 1, '2026-02-08 04:41:57', '2026-02-08 04:41:57');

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
(1, 'Comilla', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(2, 'Feni', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(3, 'Brahmanbaria', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(4, 'Rangamati', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(5, 'Noakhali', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(6, 'Chandpur', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(7, 'Lakshmipur', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(8, 'Chattogram', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(9, 'Coxsbazar', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(10, 'Khagrachhari', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(11, 'Bandarban', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(12, 'Sirajganj', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(13, 'Pabna', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(14, 'Bogura', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(15, 'Rajshahi', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(16, 'Natore', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(17, 'Joypurhat', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(18, 'Chapainawabganj', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(19, 'Naogaon', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(20, 'Jashore', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(21, 'Satkhira', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(22, 'Meherpur', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(23, 'Narail', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(24, 'Chuadanga', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(25, 'Kushtia', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(26, 'Magura', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(27, 'Khulna', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(28, 'Bagerhat', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(29, 'Jhenaidah', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(30, 'Jhalakathi', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(31, 'Patuakhali', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(32, 'Pirojpur', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(33, 'Barisal', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(34, 'Bhola', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(35, 'Barguna', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(36, 'Sylhet', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(37, 'Moulvibazar', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(38, 'Habiganj', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(39, 'Sunamganj', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(40, 'Narsingdi', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(41, 'Gazipur', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(42, 'Shariatpur', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(43, 'Narayanganj', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(44, 'Tangail', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(45, 'Kishoreganj', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(46, 'Manikganj', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(47, 'Dhaka', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(48, 'Munshiganj', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(49, 'Rajbari', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(50, 'Madaripur', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(51, 'Gopalganj', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(52, 'Faridpur', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(53, 'Panchagarh', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(54, 'Dinajpur', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(55, 'Lalmonirhat', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(56, 'Nilphamari', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(57, 'Gaibandha', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(58, 'Thakurgaon', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(59, 'Rangpur', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(60, 'Kurigram', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(61, 'Sherpur', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(62, 'Mymensingh', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(63, 'Jamalpur', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(64, 'Netrokona', '2026-02-06 19:48:54', '2026-02-06 19:48:54');

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `uniqueid` varchar(50) NOT NULL,
  `date` date NOT NULL,
  `location` varchar(255) NOT NULL,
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

INSERT INTO `events` (`id`, `company_id`, `name`, `uniqueid`, `date`, `location`, `desc`, `image`, `slug`, `is_active`, `status`, `created_by`, `updated_by`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'Student 15KM', '1254', '2026-02-21', 'Dhaka', 'Mojibur ভাই ও Prabal দাদা সফলভাবে আর্জেন্টিনার Mt. Bonete (৫,১০০ মিটার) শৃঙ্গে সামিট সম্পন্ন করেছেন।\r\nস্থানীয় সময় অনুযায়ী ১৮ জানুয়ারি ২০২৬, দুপুর ২টা ৪৮ মিনিটে তাঁরা এই দুর্দান্ত সাফল্য অর্জন করেন।\r\nএই অসাধারণ অর্জনের জন্য UCR পরিবারের পক্ষ থেকে আপনাদের জানাই আন্তরিক অভিনন্দন ও শুভেচ্ছা।\r\nবর্তমানে তাঁরা বিশ্বের অন্যতম উচ্চ শৃঙ্গ আকোনকাগুয়া সামিটের লক্ষ্যে অগ্রসর হচ্ছেন, এই চ্যালেঞ্জিং অভিযানে আমরা তাঁদের সর্বোচ্চ সাফল্য, নিরাপদ যাত্রা ও শক্তি কামনা করি।\r\nআপনাদের এই সাহসিকতা ও দৃঢ়তা আমাদের সবার জন্য অনুপ্রেরণা।', 'assets/upload/event/event-1770433761-274880440497.jpg', 'student-15km-1770433761lt7FLa5ikbXRHC4pDmL0', 1, '2', 1, 1, NULL, '2026-02-07 03:09:21', '2026-02-07 03:15:51'),
(2, 4, 'Student 15KM', 'FMAcefzLKiak', '2026-02-18', 'Dhaka', 'Mojibur ভাই ও Prabal দাদা সফলভাবে আর্জেন্টিনার Mt. Bonete (৫,১০০ মিটার) শৃঙ্গে সামিট সম্পন্ন করেছেন। স্থানীয় সময় অনুযায়ী ১৮ জানুয়ারি ২০২৬, দুপুর ২টা\r\nMojibur ভাই ও Prabal দাদা সফলভাবে আর্জেন্টিনার Mt. Bonete (৫,১০০ মিটার) শৃঙ্গে সামিট সম্পন্ন করেছেন। স্থানীয় সময় অনুযায়ী ১৮ জানুয়ারি ২০২৬, দুপুর ২টা\r\nMojibur ভাই ও Prabal দাদা সফলভাবে আর্জেন্টিনার Mt. Bonete (৫,১০০ মিটার) শৃঙ্গে সামিট সম্পন্ন করেছেন। স্থানীয় সময় অনুযায়ী ১৮ জানুয়ারি ২০২৬, দুপুর ২টা', 'assets/upload/event/event-1770497453-657016327722.jpg', 'student-15km-1770497453yZtyF8AfEte2RC1DmCDq', 1, '2', 4, 4, NULL, '2026-02-07 20:50:53', '2026-02-07 20:50:53'),
(4, 4, 'Student 15KM', 'jkAFLjaj8peF', '2026-02-17', 'Dhaka', 'Mojibur ভাই ও Prabal দাদা সফলভাবে আর্জেন্টিনার Mt. Bonete (৫,১০০ মিটার) শৃঙ্গে সামিট সম্পন্ন করেছেন। স্থানীয় সময় অনুযায়ী ১৮ জানুয়ারি ২০২৬, দুপুর ২টা... Mojibur ভাই ও Prabal দাদা সফলভাবে আর্জেন্টিনার Mt. Bonete (৫,১০০ মিটার) শৃঙ্গে সামিট সম্পন্ন করেছেন। স্থানীয় সময় অনুযায়ী ১৮ জানুয়ারি ২০২৬, দুপুর ২টা...\r\nMojibur ভাই ও Prabal দাদা সফলভাবে আর্জেন্টিনার Mt. Bonete (৫,১০০ মিটার) শৃঙ্গে সামিট সম্পন্ন করেছেন। স্থানীয় সময় অনুযায়ী ১৮ জানুয়ারি ২০২৬, দুপুর ২টা...\r\nMojibur ভাই ও Prabal দাদা সফলভাবে আর্জেন্টিনার Mt. Bonete (৫,১০০ মিটার) শৃঙ্গে সামিট সম্পন্ন করেছেন। স্থানীয় সময় অনুযায়ী ১৮ জানুয়ারি ২০২৬, দুপুর ২টা...', 'assets/upload/event/event-1770532177-383865396687.jpg', 'student-15km-1770532177l2XOSOkQVRhcIEngmolt', 1, '2', 4, 4, NULL, '2026-02-08 06:29:37', '2026-02-08 06:29:37');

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
(7, '2025_02_04_044637_create_settings_table', 1),
(8, '2025_02_04_044710_create_social_media_table', 1),
(9, '2025_02_04_044733_create_abouts_table', 1),
(10, '2025_02_04_044757_create_blogs_table', 1),
(11, '2025_02_04_044923_create_contacts_table', 1),
(12, '2025_02_04_045354_create_banners_table', 1),
(13, '2025_02_10_104056_create_terms_conditions_table', 1),
(14, '2025_03_22_021105_create_f_a_q_s_table', 1),
(15, '2025_03_26_045952_create_roles_table', 1),
(16, '2025_05_06_024656_create_categories_table', 1),
(17, '2025_05_07_185122_create_teams_table', 1),
(18, '2025_06_30_011040_create_events_table', 1),
(19, '2025_06_30_184056_create_coupons_table', 1),
(21, '2026_02_03_104940_create_admins_table', 1),
(22, '2026_02_06_192722_create_admin_users_table', 1),
(24, '2026_02_08_093648_create_distances_table', 2),
(27, '2026_02_08_104310_create_tickets_table', 3),
(32, '2026_02_08_194056_create_orders_table', 4),
(33, '2026_02_09_105337_create_payments_table', 4),
(34, '2026_02_09_105630_create_payment_infos_table', 4);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `event_id` bigint(20) UNSIGNED NOT NULL,
  `ticket_id` bigint(20) UNSIGNED NOT NULL,
  `coupon_id` bigint(20) UNSIGNED DEFAULT NULL,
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
  `price` decimal(15,2) NOT NULL,
  `discount` decimal(15,2) DEFAULT NULL,
  `coupon` decimal(15,2) DEFAULT NULL,
  `amount` decimal(15,2) NOT NULL,
  `bib` varchar(255) DEFAULT NULL,
  `slug` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `is_seen` tinyint(1) NOT NULL DEFAULT 1,
  `status` varchar(255) NOT NULL DEFAULT '1',
  `payment_status` enum('0','1','2','3','4') NOT NULL DEFAULT '0' COMMENT '0 = No Payment, 1 = Pending, 2 = Complete, 3 = Incomplete, 4 = Failed',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `company_id`, `event_id`, `ticket_id`, `coupon_id`, `invoice`, `firstName`, `lastName`, `gender`, `date_of_birth`, `nid`, `phone`, `email`, `address`, `tshirt`, `institute`, `image`, `studentId`, `uploadNID`, `price`, `discount`, `coupon`, `amount`, `bib`, `slug`, `is_active`, `is_seen`, `status`, `payment_status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 4, 4, 1, NULL, 'trnx-177109642088CCVRG9nkIspbW49Dzs', 'MD.Mosharrof', 'Hosain', 'Male', '2026-02-01', NULL, '01892309361', 'mhosain673@gmail.com', 'Escaton, dhaka', 'M – chest 40\", length 27\"', 'Dhaka college', NULL, 'assets/upload/checkout/studentId/studentId-1771096420-589658912405.jpg', '', 10.50, 0.50, 0.00, 10.00, NULL, 'mdmosharrof-1771096420kXR0i5b9MAygra78ruEa', 1, 1, '1', '0', '2026-02-14 19:13:40', '2026-02-14 19:13:40', NULL),
(2, 4, 4, 1, NULL, 'trnx-1771096493ETxmSBGJh0LxeOsykjeH', 'MD.Mosharrof', 'Hosain', 'Male', '2026-02-01', NULL, '01892309361', 'mhosain673@gmail.com', 'Escaton, dhaka', 'M – chest 40\", length 27\"', 'Dhaka college', NULL, 'assets/upload/checkout/studentId/studentId-1771096493-905698639997.jpg', '', 10.50, 0.50, 0.00, 10.00, NULL, 'mdmosharrof-1771096493pbW5B7EEA8kd1DtCyuEU', 1, 1, 'cancelled', '0', '2026-02-14 19:14:53', '2026-02-14 19:23:45', NULL);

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
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `event_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ticket_id` bigint(20) UNSIGNED DEFAULT NULL,
  `trnx_id` varchar(255) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `currency` varchar(255) NOT NULL DEFAULT 'BDT',
  `gateway` varchar(255) NOT NULL DEFAULT 'sslcommerz',
  `status` tinyint(4) NOT NULL DEFAULT 0,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`payload`)),
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `order_id`, `company_id`, `event_id`, `ticket_id`, `trnx_id`, `amount`, `currency`, `gateway`, `status`, `payload`, `slug`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 2, 4, 4, 1, 'trnx-1771096493ETxmSBGJh0LxeOsykjeH', 10.00, 'BDT', 'sslcommerz', 1, '{\"status\":\"SUCCESS\",\"failedreason\":\"\",\"amount\":\"10.00\",\"currency\":\"BDT\",\"sessionkey\":\"7B2A2A0BDE48630DC833D877B7BABBE9\",\"gw\":{\"visa\":\"ucbl_visa,ebl_visa,visacard\",\"master\":\"ucbl_master,ebl_master,mastercard\",\"amex\":\"\",\"othercards\":\"dbbl_nexus\",\"internetbanking\":\"bankasia,ibbl,mtbl,upay,abdirect,ipay,fsibl,unet\",\"mobilebanking\":\"dbblmobilebanking,bkash,m_ibbl,mobilemoney,okwalletgw,nagad,alarafahbank,pathaopay\"},\"redirectGatewayURL\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/gw.php?Q=REDIRECT&SESSIONKEY=7B2A2A0BDE48630DC833D877B7BABBE9&cardname=\",\"GatewayPageURL\":\"https:\\/\\/epay-gw.sslcommerz.com\\/c0f0c377eb860191de4a6c149b858061e07b1c9e\",\"directPaymentURL\":\"https:\\/\\/epay-gw.sslcommerz.com\\/c0f0c377eb860191de4a6c149b858061e07b1c9e\",\"design\":{\"main_bk_img\":\"\",\"main_bk_color\":\"D5D8DC\",\"main_font_color\":\"1C2833\",\"title_bk_color\":\"1C2833\",\"title_font_color\":\"1C2833\",\"btn_yes_bk_color\":\"D5D8DC\",\"btn_yes_font_color\":\"1C2833\",\"btn_no_bk_color\":\"D5D8DC\",\"btn_no_font_color\":\"1C2833\"},\"storeBanner\":\"\",\"storeLogo\":\"https:\\/\\/securepay.sslcommerz.com\\/stores\\/logos\\/logo_SCZ100_207097.png?v=6990ca3b76149\",\"token\":\"c0f0c377eb860191de4a6c149b858061e07b1c9e\",\"desc\":[{\"name\":\"VISA\",\"type\":\"visa\",\"logo\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/image\\/gw\\/visa.png\",\"gw\":\"visacard\",\"transAmt\":\"10.00\",\"payableAmt\":\"10.00\",\"charge\":0,\"r_flag\":\"0\",\"redirectGatewayURL\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/gw.php?Q=REDIRECT&SESSIONKEY=7B2A2A0BDE48630DC833D877B7BABBE9&cardname=visacard\"},{\"name\":\"MASTER\",\"type\":\"master\",\"logo\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/image\\/gw\\/master.png\",\"gw\":\"mastercard\",\"transAmt\":\"10.00\",\"payableAmt\":\"10.00\",\"charge\":0,\"r_flag\":\"0\",\"redirectGatewayURL\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/gw.php?Q=REDIRECT&SESSIONKEY=7B2A2A0BDE48630DC833D877B7BABBE9&cardname=mastercard\"},{\"name\":\"NEXUS\",\"type\":\"othercards\",\"logo\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/image\\/gw\\/dbblnexus.png\",\"gw\":\"dbbl_nexus\",\"transAmt\":\"10.00\",\"payableAmt\":\"10.00\",\"charge\":0,\"r_flag\":\"1\",\"redirectGatewayURL\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/gw.php?Q=REDIRECT&SESSIONKEY=7B2A2A0BDE48630DC833D877B7BABBE9&cardname=dbbl_nexus\"},{\"name\":\"bKash\",\"type\":\"mobilebanking\",\"logo\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/image\\/gw\\/bkash.png\",\"gw\":\"bkash\",\"transAmt\":\"10.00\",\"payableAmt\":\"10.00\",\"charge\":0,\"r_flag\":\"1\",\"redirectGatewayURL\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/gw.php?Q=REDIRECT&SESSIONKEY=7B2A2A0BDE48630DC833D877B7BABBE9&cardname=bkash\"},{\"name\":\"DBBL Mobile Banking\",\"type\":\"mobilebanking\",\"logo\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/image\\/gw\\/dbblmobilebank.png\",\"gw\":\"dbblmobilebanking\",\"transAmt\":\"10.00\",\"payableAmt\":\"10.00\",\"charge\":0,\"r_flag\":\"1\",\"redirectGatewayURL\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/gw.php?Q=REDIRECT&SESSIONKEY=7B2A2A0BDE48630DC833D877B7BABBE9&cardname=dbblmobilebanking\"},{\"name\":\"Nagad\",\"type\":\"mobilebanking\",\"logo\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/image\\/gw\\/nagad.png\",\"gw\":\"nagad\",\"transAmt\":\"10.00\",\"payableAmt\":\"10.00\",\"charge\":\"0.00\",\"r_flag\":\"1\",\"autoselect\":\"0\",\"redirectGatewayURL\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/gw.php?Q=REDIRECT&SESSIONKEY=7B2A2A0BDE48630DC833D877B7BABBE9&cardname=nagad\"},{\"name\":\"IBBL Mobile Banking\",\"type\":\"mobilebanking\",\"logo\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/image\\/gw\\/ibblmobile.png\",\"gw\":\"m_ibbl\",\"transAmt\":\"10.00\",\"payableAmt\":\"10.00\",\"charge\":0,\"r_flag\":\"1\",\"redirectGatewayURL\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/gw.php?Q=REDIRECT&SESSIONKEY=7B2A2A0BDE48630DC833D877B7BABBE9&cardname=m_ibbl\"},{\"name\":\"AB Direct\",\"type\":\"internetbanking\",\"logo\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/image\\/gw\\/abbank.png\",\"gw\":\"abdirect\",\"transAmt\":\"10.00\",\"payableAmt\":\"10.00\",\"charge\":0,\"r_flag\":\"1\",\"redirectGatewayURL\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/gw.php?Q=REDIRECT&SESSIONKEY=7B2A2A0BDE48630DC833D877B7BABBE9&cardname=abdirect\"},{\"name\":\"IBBL\",\"type\":\"internetbanking\",\"logo\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/image\\/gw\\/ibbl.png\",\"gw\":\"ibbl\",\"transAmt\":\"10.00\",\"payableAmt\":\"10.00\",\"charge\":0,\"r_flag\":\"1\",\"redirectGatewayURL\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/gw.php?Q=REDIRECT&SESSIONKEY=7B2A2A0BDE48630DC833D877B7BABBE9&cardname=ibbl\"},{\"name\":\"MTBL\",\"type\":\"internetbanking\",\"logo\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/image\\/gw\\/mtbl.png\",\"gw\":\"mtbl\",\"transAmt\":\"10.00\",\"payableAmt\":\"10.00\",\"charge\":0,\"r_flag\":\"1\",\"redirectGatewayURL\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/gw.php?Q=REDIRECT&SESSIONKEY=7B2A2A0BDE48630DC833D877B7BABBE9&cardname=mtbl\"},{\"name\":\"Bank Asia\",\"type\":\"internetbanking\",\"logo\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/image\\/gw\\/bankasia.png\",\"gw\":\"bankasia\",\"transAmt\":\"10.00\",\"payableAmt\":\"10.00\",\"charge\":0,\"r_flag\":\"1\",\"redirectGatewayURL\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/gw.php?Q=REDIRECT&SESSIONKEY=7B2A2A0BDE48630DC833D877B7BABBE9&cardname=bankasia\"},{\"name\":\"MobileMoney-Trust Bank Limited\",\"type\":\"mobilebanking\",\"logo\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/image\\/gw\\/mobilemoney.png\",\"gw\":\"mobilemoney\",\"transAmt\":\"10.00\",\"payableAmt\":\"10.00\",\"charge\":0,\"r_flag\":\"1\",\"redirectGatewayURL\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/gw.php?Q=REDIRECT&SESSIONKEY=7B2A2A0BDE48630DC833D877B7BABBE9&cardname=mobilemoney\"},{\"name\":\"UPay-United Commercial Bank\",\"type\":\"internetbanking\",\"logo\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/image\\/gw\\/upay.png\",\"gw\":\"upay\",\"transAmt\":\"10.00\",\"payableAmt\":\"10.00\",\"charge\":0,\"r_flag\":\"1\",\"redirectGatewayURL\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/gw.php?Q=REDIRECT&SESSIONKEY=7B2A2A0BDE48630DC833D877B7BABBE9&cardname=upay\"},{\"name\":\"OKWallet-One Bank Limited\",\"type\":\"mobilebanking\",\"logo\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/image\\/gw\\/okwallet.png\",\"gw\":\"okwalletgw\",\"transAmt\":\"10.00\",\"payableAmt\":\"10.00\",\"charge\":0,\"r_flag\":\"1\",\"redirectGatewayURL\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/gw.php?Q=REDIRECT&SESSIONKEY=7B2A2A0BDE48630DC833D877B7BABBE9&cardname=okwalletgw\"},{\"name\":\"iPay\",\"type\":\"internetbanking\",\"logo\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/image\\/gw\\/ipay.png\",\"gw\":\"ipay\",\"transAmt\":\"10.00\",\"payableAmt\":\"10.00\",\"charge\":0,\"r_flag\":\"1\",\"redirectGatewayURL\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/gw.php?Q=REDIRECT&SESSIONKEY=7B2A2A0BDE48630DC833D877B7BABBE9&cardname=ipay\"},{\"name\":\"FSIBL\",\"type\":\"internetbanking\",\"logo\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/image\\/gw\\/FsiblCloudLogo.jpg\",\"gw\":\"fsibl\",\"transAmt\":\"10.00\",\"payableAmt\":\"10.00\",\"charge\":0,\"r_flag\":\"1\",\"redirectGatewayURL\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/gw.php?Q=REDIRECT&SESSIONKEY=7B2A2A0BDE48630DC833D877B7BABBE9&cardname=fsibl\"},{\"name\":\"alarafahbank\",\"type\":\"mobilebanking\",\"logo\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/image\\/gw\\/alarafahbank.png\",\"gw\":\"alarafahbank\",\"transAmt\":\"10.00\",\"payableAmt\":\"10.00\",\"charge\":0,\"r_flag\":\"1\",\"redirectGatewayURL\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/gw.php?Q=REDIRECT&SESSIONKEY=7B2A2A0BDE48630DC833D877B7BABBE9&cardname=alarafahbank\"},{\"name\":\"Pathaopay\",\"type\":\"mobilebanking\",\"logo\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/image\\/gw\\/pathaopay-logo.svg\",\"gw\":\"pathaopay\",\"transAmt\":\"10.00\",\"payableAmt\":\"10.00\",\"charge\":0,\"r_flag\":\"1\",\"redirectGatewayURL\":\"https:\\/\\/securepay.sslcommerz.com\\/gwprocess\\/v4\\/gw.php?Q=REDIRECT&SESSIONKEY=7B2A2A0BDE48630DC833D877B7BABBE9&cardname=pathaopay\"}],\"tran_id\":\"trnx-1771096493ETxmSBGJh0LxeOsykjeH\",\"is_multi_attempt\":\"1\",\"is_direct_pay_enable\":\"1\",\"payByNewCardURL\":\"https:\\/\\/nook.sslcommerz.com\\/api\\/process_external_card\\/c0f0c377eb860191de4a6c149b858061e07b1c9e\",\"emi_status\":0,\"offer_status\":0}', 'payment-1771096635YW2XOqMR7n5cpbMfUrus', '2026-02-14 19:17:15', '2026-02-14 19:23:45', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `payment_infos`
--

CREATE TABLE `payment_infos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `payment_id` bigint(20) UNSIGNED NOT NULL,
  `tran_id` varchar(255) DEFAULT NULL,
  `bank_tran_id` varchar(255) DEFAULT NULL,
  `val_id` varchar(255) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `store_amount` decimal(10,2) DEFAULT NULL,
  `currency` varchar(255) DEFAULT NULL,
  `cus_name` varchar(255) DEFAULT NULL,
  `cus_email` varchar(255) DEFAULT NULL,
  `cus_phone` varchar(255) DEFAULT NULL,
  `cus_add1` text DEFAULT NULL,
  `card_type` varchar(255) DEFAULT NULL,
  `card_brand` varchar(255) DEFAULT NULL,
  `card_issuer` varchar(255) DEFAULT NULL,
  `card_issuer_country` varchar(255) DEFAULT NULL,
  `card_no` varchar(255) DEFAULT NULL,
  `risk_level` varchar(255) DEFAULT NULL,
  `risk_title` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `status_message` varchar(255) DEFAULT NULL,
  `validated_at` timestamp NULL DEFAULT NULL,
  `raw` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`raw`)),
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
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
(1, 'Super Admin', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(2, 'Admin', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(3, 'Editor', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(4, 'Manager ', '2026-02-06 19:49:00', '2026-02-06 19:49:00');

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
('02dUB6gW53e24uxvlucyEdo30gxFNAPRbr2vcEhk', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU3NIdWthSmxvZnNrTU1XQlo0QlVDYWc2TzBZeWQ4ZlRoUXF3T1RhSCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094925),
('0YmRaX8e9PBj64EP7Q54PbAR2MMkjluDCfsHR5HC', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieWtaSVNJM0pHSVM1NjhNNUJZemtNR3lSVnplbWpwWFo1c2xBT2ttOSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771095369),
('2103RPzDV5HTHPyWCeCYb6wqb2EEqP7SucohBHCv', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSlhnU05CVnVCZVk0NE1EREdDR3RmSXJXaXFZN3R0UVJoUlFMUEM0UiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094180),
('2EtEHG552dULprAs2TdTlgWdrdiMmCRf4P4o6kiB', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMmh6bURPZnp4NVl3ekF4ZFZ5TzJQRXkxYjlLRDBPUUU2VmFaNkN3QyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094970),
('2lHLcSxpUR6wUxSgZnrmfGAquna110KQ2TjThD3r', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU2R0ak1GdGVjZm91bWR2S2dQMTZxT29VWExiNGNsRGlGTlpFbEdrTiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771095404),
('3BpC0xN3JKrBE9uvGnRDTaWLh5NgWQMYoCywO7Mz', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibkdISXM0Q29uR2ZxdnkzeEN3blVkcFRKVGlJSEE2YUtqT1p1TW5FcSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094387),
('5NlE0BDn5DixvStLECxlU7f1BUB2T9douQFXt5c5', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRFlQZUV6RjNSRmRLSHRIdnhLd2ZaWE5tYXUyOVlRdXlkaTlQcGU5YyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771096758),
('5o6JnOzTdh2nIU5JHXI1qU1PYHdLLWSTO1uIRpNT', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaWozMDlFR2xJanNzSzJHbGpudUNFUllJZWhUQVhvendsY3Fkd0kyYyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771095536),
('6B43B4MA9zaauBbAXLQ8IyIWoTRsiN8NMHSaU7mj', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUmMyVjQ0VjlVTGlqdUF3cmZoZFRPQ2xsd2RzZ25qRkF0TDBTUEJBbyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094799),
('6CRsKLm4XvBZo5FYeQDjNQK9SDB5V905KUEHFICj', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibHhLa0FyaWxVUXQycWtjSHVQS2E1VEVEa2ROeENJSDBPRHllcmZFWCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094906),
('6IDe3UwBXXDoKLJiU92VqVjGDNwumi4j5JuOsARY', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMVY1RWZzaFBqcDRPb1JuZlM1VUd1ZkpvNUZIMTlHZ3pYQWJpUFh5QyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094933),
('6TC838TLCH3K3WE7JukUoh0kg8SzXPDPaKjD81UR', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN2dOT2VxUzJnUGtRRGU5VjJ3RENnTzZuRWRiWk14UDUxUU9rU3dSSyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771103974),
('7o0R9WjqCPvmY6amBmpZ9o61hp2OsyuSiSLPDSq7', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib2lMaVlBV3doaTl6N0oyWjUyNXZmUlVYVWEweDBwQkdvWXhuUGNlYyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771099190),
('88Nx0HD20jFhXDZ8HLmZGQj0g8g4SxhIC2FhFhkN', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMFRnUlJEajBpTHZaQTQ0U2s4aGNmU1BydmVvWkpyeXpYVk1ZMmxNaCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771093726),
('8amNu72Y4OG581owyoPMjlZJNSCfZYnC8TSbJgO5', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidWNNTUZLdU1tN3oyZDI5NTZQb05tUVkyQzhtWmlROGZhYmRienZTeSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094853),
('8ILE136B8yZTFwAaqz3gs3bIHVMpimkwiQ59BnNQ', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVzJUZ2gyODJHUUVEdjhoM0duNk8ya09OU01UVmdRVlZuUm5RaW1zZCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094271),
('90J3ODVeWjWYfrhgar7FQdbJ9HRO4fmOEJhpqa7U', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiampNYzU3RkhlY1JUclRvdTJYanNWQVhxVlNWRWhEdFZhNzJCWDVLTSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094877),
('9y6p39l5qM9aLVTH9OSo69xywUvSzDgvvf6SN9kF', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidWNqQU4xSGEzU3NOU2REZkNvNE5hMmFRbnlSV1R6QXVyRmx3WnJrUiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771099891),
('aizHnhtOlHPgFRjK9KhkKXpvBPxqVA0ruoK7WCic', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiblJ4RmhXVjJEUzRSelVwUGNZQTZZRkNXek5JT0o0MkNFUHAwV3d3dCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771096095),
('aRtMoWDwLheyl5YKYElzFWgzyI4szHrEdQn2Ya74', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSTFVb0twNEhoYjA4Z2pOWGdFM0FqbnZOems3OGVkcndkMW1BUW8zdiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771095352),
('b1GNbDr8tQDS01viQVUC0krZkTkgfc6wQ1YzLSRo', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ2M5WlNDU0VMcWdGWDlwSlpHYlBBNDFDaDRTVnBsREVFY0YwVVBIeCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094183),
('bSpRXMpLfEZP3dFpa0XTHkBgrYsrofwVuOGBLfTi', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidUNlOWUwV2d0akgwd1JEeVpOTlB6N1ZxUWc4M2I1eFR2WGVEQWVMZSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771092968),
('BXhsxyv4tfYYk1AzY2v2MLzHQ38JTxkWPLV8NgRw', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM2ZOVVduNFBZanhWQklZZG0xc2ZZVjZNVnNDcGxoNFd2NFlxRjRhUSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094733),
('C23nroxCLNBeApSUBTdwq5nJDmdiHmarrlnegMTT', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVk5WUnc2Z2tzTWllMFR2YTRvZHBXNFhjSU5taEpwRUV5TVRFc0tqaCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771099014),
('c9Nmw9Za62goqZyv5grvvJwJkByk8NlrYCgwGna6', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYVNxNGprNGFOOU1saFVSUTlseXZQdUFWdVE1YVc0azJrc015cDYyeCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771100194),
('Ckq7OCRHfpQNEdAn26SZ4Gf5akE7QEjxd0x5efU1', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNlhmNUp3RUdTWGg1UWlyczR1eWJJTHBkb2c0aUI2b1BualFtZXJGZyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094886),
('cYNjEabY6taKyXkuAkd8u3Qv6jOSBmpxEB0b4O5U', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib2tTTElva3pQeW5jWkFGYkJ0Z3A4TklZQlJrcFVtWUxMVXFKWGRZYiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094944),
('D9kGind9C64IpbWVjHNoGFQtlc87mPu6QNkN5Hr2', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMXAzZ0ZuTXlKTnNrN0dFd0FZczZqUFRzYXBEOGpVdUlzdkRXR0V1eCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771099024),
('daTFXaTuguYr6b5zXxuUjxM6HSFCSLrHuFxYPOIG', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTThRV0M1dXM1ZmpjY3lndTZxZDVnd3Z3T216RWxmUmhVZnlQOHRXaSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094213),
('dY0ilSqphIcuoLwGXQXtBZRraKAFJimvE1XakE44', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiMWViRnk4dWMxY3JsRHdTb1BjTElrY1c3YW9BT2Zwd2VQWWFPWk9LUSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NzQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9jaGVja291dC9zdHVkZW50LTE1a20tMTc3MDUzMjE3N2wyWE9TT2tRVlJoY0lFbmdtb2x0Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo0OiJjYXJ0IjthOjEwOntzOjg6ImV2ZW50X2lkIjtpOjQ7czoxMDoiZXZlbnRfc2x1ZyI7czo0Mzoic3R1ZGVudC0xNWttLTE3NzA1MzIxNzdsMlhPU09rUVZSaGNJRW5nbW9sdCI7czo5OiJ0aWNrZXRfaWQiO2k6MTtzOjExOiJ0aWNrZXRfc2x1ZyI7czoyMToiNC0zLTEtMTc3MDU0MTE0MS03NjI5IjtzOjEwOiJldmVudF9uYW1lIjtzOjEyOiJTdHVkZW50IDE1S00iO3M6ODoiY2F0ZWdvcnkiO3M6MTI6IlN0dWRlbnQgMTVLTSI7czo4OiJkaXN0YW5jZSI7czo0OiI1IEtNIjtzOjU6InByaWNlIjtzOjU6IjEwLjUwIjtzOjg6ImRpc2NvdW50IjtzOjQ6IjAuNTAiO3M6NToidG90YWwiO2Q6MTA7fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE7fQ==', 1771096635),
('E9rLkIVP8NOxdhzWaQR8c3HgusLzhOpRmxOJoX8u', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOEo4cTRPYjI5YXFJUks1b0p2dmlGVldVVmFiUDgzd2pOT0paNHBBUiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094960),
('eHovp7tXAL16sQ6MbdvSd5ABNwFgE8bf1LFs8hWU', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibUhiYmZxa0g0N05HbFFncnN6YkVINEphQ0FkN1U1amxXVERFMlRmUCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094260),
('EHVKzorOGk6L9EEP3HSlpJZxSl9cHYzJNpAmrqgY', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWlNOeGl2dGZVRWZTWHIyWXViS1NJdnFIUWFlSjVQcTlUbEdxUHdoVCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094725),
('eLVwS3z8ld19rhD5eFZxLdVwhyKDI0MzucEGwD3p', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV3ZTRVluMU5lY2JjdDc4TmFkN2RBcTdKREVid0JoZTNTbGZ3OEg1ZiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771099181),
('emS4nUoyuJx9Z39F52arrEMMorA7COdYd1TIvue4', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiblZIektPOW1icFp3R004UnB4MFNqc2VDTk1VZHR4ZEZDYmpCOFRCUCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771100190),
('FWxOWqHO6WsE7TfWBr6Q6Onl6FfkIdupf5nGwJKb', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaFIyMjhIVExoU01UM0dma2lxdlJJV2ttbnoxdHEwMUpkQ090UlQ0aiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771099099),
('g0Ouf4f4xYqRNaGrPXX9d4KpglNfkTf2ETObkJuy', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUms2aWhMRFlOSXdJWWM3RlBMdXlyVVBFOTJsUW5zN1FyTVBRdEVhYyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771100187),
('GFd4PLTfWJzm41A8KLnPtYYHT7nB9mIbb3zhO0K8', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTjdIeE84N21NbEZWc1U1NGRYVGtmOFU2YjFJT1VKWVJ6SUgwNk9OVCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094956),
('GfKASZcyNO9vaeXNPcLTWpLHWwkmzBN3lA2KctCL', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicUl6RDFCZUpIdWt6VVRkWjRtTlltRHlRSHRCMlZrcjBsR3p4dGN3cSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094892),
('GhVWfM1IrKQhahNplyMnctOnc2sHO1UEMMu2ZWG8', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTW1lcVppcWZSSGh2Z2xONmR2UjczODNkRTBUSk93RDQ5MmVWdUdhdSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094197),
('HDbYVmbCM7ui3unBbrrvAqFJmCzc4WsOR53qjs5t', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWlZSblRQbmpQMUR4dDhJdUdNUDIwMHc3SUM5dGFGWERzM3VDdFdzciI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771099877),
('hqJ9DFohfA5yotLVuU2M2BCiJVQD0RlpDXNkogj6', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMW5TdHhjWkVVN1NNZGNzOVlMb1dLUWlpNFJndGM1aFZtQmw3MlRwRCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771099030),
('HrwfffxafcWezy8YYyzvSjFk4y0K1Z1eUNTFraYz', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMmVqc0tQeVROa1RZcThSTzRzbndaM2IxZmF2YWNPb25mbTEyZTF1bCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094912),
('I9feDCavHoNjkVKnQwO55aEtxvrwC5fRKGUAtuO0', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYzJVOWV0dFZiQ08yMHM1M3VVNGxVS3JPT3JjTVNqUE1uQ1BpUWF2USI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094713),
('IF8E1H6KFDGWQSLzMtDzure1mjYw8uV5XUTZp8J9', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUmdKNlpqRGlBa2hyZzNaRERvVlFCcExQMXB4ak9vcGJINURTRHJJciI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771099873),
('iNU4Ke3d38YeAHAehBNfMWYhWFBj4G557HqS6KyT', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTld6eXdYVTFHbng2M3hJRFFpQW1pMWhjQjRzb1dXZzFSY25sR2l3cyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094372),
('iOiCExa9I2cAMdqeC6lDFqqPvbGyuAeY9UY731Jw', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidmxiQms3ckx6ellHSmZMQ2RIQ1RiNFRSQ2lTN0l5YW1XQUdhSWM0YSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771099866),
('iTUaQLNefA8HVGFkJJwAl8nMIpDWFNSYFzrKNBjq', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS1lOaFNVV1lyaHliMk9tRXQ2bEdQd3VFWnoyTzBIcmtxbGlldmU5VCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771095357),
('iXe6oWe6PUGoWKuj98K58GXJSAdQ4NyFMvuf6mr8', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMHh0UDVQS0NybTlQRWtDY1VQbFAwbVVhbEN1dVA1Y2ZkQmVKRXkyciI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094947),
('j8gOYHf3hLKO05PX3gV8SVdUhrMlG8efNJcRMoH3', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRVR6NnZ6YVNqbERQOHRUR1Y1d2tGZ3M0ZDRCeHgwRVlHT3k3SVFkVyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094731),
('jDdZLS9SAEcNgxUmtNkL3Kmu5tD5jz0Uqjlwua30', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicXBneTBjY2F6SGZ3dVBlY09jSUJlYXdpS3N1djFIOG5OSGxVTkI2biI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771099896),
('jEsxAsFCpPfTjr5G8ffqwtUEQZurcOmMGzv2ehZv', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaWpLTWhhNmZhV1dvV0paMnUzSUpWRkM5bHJWT21iWFo1TER5TUNjZSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094707),
('JFeT4fjEHsrx91XuDEfnGzpZbATAo5WBCXa0VezM', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidGRjMDl1ZGpXREQ2U0dXT1ZCWDQ5SVc2ek1QbThLaUFjRGh0VkRFUSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9jYXJ0L3N0dWRlbnQtMTVrbS0xNzcwNTMyMTc3bDJYT1NPa1FWUmhjSUVuZ21vbHQiO319', 1771097026),
('jFoPLhHOPrxnnbdOVQAPYE6OkGPt5UZNCjs83XhP', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNU9uRk5sbFFNcjdKRDNPNDB0bmJvbUJ1SVZGbmpBcWlVVWpiWlBvMCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771096088),
('jmGfBTSDyZMeSwFzzw1q490fHGYBT42sggejcJcK', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZHgyUWRQSk1Yd0ZUYmJjVnRQb0NCcmc2TnZOeDVrSEY4eHRoRkVDdiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771097025),
('Jv6r7NRBCwdPFoarm3VHtEoGUcYbSXo3Oe7Gadzu', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNGV3cmRzOHVMUDR1bjg1T0E4ZWo3dnRvY3NPVXB1VVU2R2VJZHl5ZyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771099177),
('keBaxuthy5Y996OVEvy8XoD5b2N3AbTM2c5eQteE', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUkZoVFBmSXNuTE9vZmM5VzZmamVCWUM0ZnRXendJemFRZE4xd1V1WCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771096148),
('KXYwHwZxDPEtuWjG7BzOw7PXDHaKtAyexdgx4vNR', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTFduaklnbkVxNUtuc2tGYkhqVndvUXgzdWlZNDVlTUhYV1NIVXlVbyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771099887),
('KyFsHXnopAo8uZqTVkflr4yBESuA4xpF69uV2yCF', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWWp4TmJCUGVrRjZFRHhuNVdseTRjb2hmc2pDMm5DakJwOTRRNW9CNSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771095409),
('ljD5y9XGLj7uoeccvU9zOltuzSt52CuItdKyXFm4', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiRDNTRDMyTHlHQWtzN2s3NW1TWEJpYmJZZkwzZzNIQ1RZVjRmZGpzSSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1771096714),
('lpSbO5YgN41RxWKtd7vIBKuBXY5pe2vj9wmCYvyR', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiSFRhUERPbW50Y3lzSVJ4N0ZmZ0RWb3VSVXpoT3FEMENLN2F4V1Z1aSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1771096772),
('m26SxSd4qshbC0mlKzqnqYFtgq4nw4hw051RGNcU', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUXZ2VG42M0FOa09rUjNUY0g1amFIUVlCYUJ0SEZ3VWdIU2tIWGRHYiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094859),
('m6968RsL7VkZNxuYN9gLFFqP4Wrry1fRkvHCLKxr', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaWFUVE54dHBOZGpPeWlYa1E1Tm4wRXhJaDJNSm5HZThRcUNCT0xmUiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771100048),
('m9UwkwWI3xMGR3dvICMhsDDj0y9HUWIazgf0rH4F', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNmJpU2I2VEtqV0U3ZzVvWk1FdlhFQ3BEYjlFTWVNV0ZlN3BEUmg0RyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094202),
('MkSDXdQYkTttZiZ98SC2xHmgsxsMyUEXhJS1yQhG', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidDRFOE8wOVZTdDZhR3FBbzIyb3FqdHc4OUxNYXZjZUlLNFh4elhCaCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771095538),
('MqtwGz4pCVh2WYD0amGgT7zD44UYyjQZp1fFG6rx', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVWlXT085b0JHTDUzMGY0cWpUN1ZrelNTYUoxMmhkZ2hNTlBUcmkzdCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771095363),
('mZbCgbyimTBgkaE6g0YptoOBnuza821JqeQwqw3a', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQjV1MjQwd3ZmaTVBdmNuNW1VRkNPMmZhNDVXc1B5S0VmMkFxc0V3ZSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771096770),
('nHhyARyiOtsUy7UJXGXdqf6hL8AXgMuzFY7PYAmT', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicFBienp2ellPM3RhMDJRZm41czRkeTEzenF3cU9wTXd4dWZIUVd1ViI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771100052),
('oAZAJBp3Dk0qIntrkHyoCvTFEMXU8ILkVxZDHNGo', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSUozbHRCSUV1YWNmVHJwandMQkJlQzdGQThtRTVYNjJRalVmSGNIWCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771099905),
('obwZ3nMhRVfMJpve92WpYlWFVOYkvNGcHzxjdG1Q', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVEc5VG9sZ2t5ZHNwdEpNSXBJVU5helVFNzJScTdsY25GWGtLV3U0aiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771100064),
('OZHGmMfMXCMLSN5Yvrq6R6F1qJXKvEUUgIfPI4I8', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSEVtUWlBaHZyWlFYblFsTXpuR21XaHFvNGNRbExONGZrcGV3d1lwOSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771095341),
('PD28jdYLZNgVpCcNwHViluRkftSLcoYF2wCO1ND0', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV3pmQ0NFWEp3OFhuaXpYb2lTbTZ1SWp0REZQT2tIck9mMlBoV04xdSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094965),
('PE4L2aan30KCRMdZEeA8wrK4huNMnRyddh9WDACx', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUzRTYmdnZ3pIc1NUUHloUkxzYThJczkzNGlIdTJiVG82a2dBMjdDbiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094974),
('pjTbWpp1i52S8LOcWv5fURcqfIOD9Kacgz7GkqhY', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTVpwQm5aYURyRUpaNW01dEthRU95bTJtSmFpVnFTSUxIaUhLMFcxSiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771098908),
('PO8eizzJjPQSjbOvt6TWtqJFled6aNNELjHheAA1', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibUM1ekN2eFJGeGtLZDl6WmpvNTNsWVJVQzZpT284M3plaVVnNDBUTCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771100197),
('pr5NWYGuCuZhhEQXwil79NCRAKGODdyfNHIil5Ng', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY2JucDNOOE1zN2FKdHpHdjQ1UzVLamp2TFc5TVhBR0Fkb0FDTE44TCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771101348),
('PxO22tgAFelgRe6hEJ7OJFztzYy3qDsIlKk25ubA', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSGE0dzFWQ3NaNFc0YVVVUk1pbzBvbFRLdlF0amxzNkJMZlJScE12NCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771095511),
('q8qaWOwuXPcdpoX6FyDeLdahPqkuOzorqczIOKd6', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid2hzeWlMY2c0MDdYNjBwbHB4N0RRMVNyak0xMEpCVVhwOW0xQWxmTyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771103977),
('qkHvMcOXWoLBqVBN1oxmNvtFH4G25DHTsaVR3uAN', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZEU4T0RxdWoxSDFMZFF4UXFzTkZ3RlBDdUY0bkl6MW05VWc1RkFvYSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771100061),
('QvtGgniVTWELAqBkDIC5yMdQUK1AWTsdNfz8sQc5', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia1gxOFQxUVlPRFRNMjZ6elYwUXJGSmhXclV0OG14ME05T1RkMjJ6cSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094153),
('r5i1yPAeeehkicdBrizBfFF9nBoUwBDdEzVco3y9', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaG9BS3NxZ0I3SlpSNENEZnJySzBublA1R1kxbUxpcmxpZkpoSXRKRyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771095236),
('Rf4dvupvtrOOjINP1LwAr3Xkm14AQ9ATJPPF7KmO', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoielQ0emg0SWJORERhbU1HbGtoVENpR3ZHanNSc0Ewc3BpUXpDVWViTCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094850),
('RhiA1FYXm8ToFcw4UhhzRSLMEGUSOXlB2gfsEfFS', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUzNZTnd3bFg1MEFoZXdacHNWS2pYaDc5a1lKdXk5bDBMUVRZcFlWVyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771103969),
('RP6vCGU6pxQhLdQEcacWuYNgF158A9Vexms52PKZ', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiekFMakp6SkZzcElYRnlmUmh4Ym1UYkdjMlltNWdNem51Q3RJejMyaSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094205),
('Rv93arUDCIm6uTuOjvu8JKBl5pW3c09uiQgYJ4Do', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRDdvZWl2OExia0pIeXUxbGpUSlE2RWdEeW56bDNqaHN6Zkx4Q3pPWiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771096763),
('RweUVTytggZC4ntrktU5boGKDgIiNZdvuunsiuV6', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid29NWVRQdFEyNDljMDNUdUZyMXFybjBVd0RLVmJDNUg1alFtZ2dKRiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771092972),
('sajCoOjtfGLW6S6jOBZos44LwvcWS3FTJCkGO3xF', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRDc0eWJvS3hwdVVySWpFM3lRYVNIZklLSEF6dTR0Sm5zZ3BsWEtNMyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771093722),
('t4cJaGbLWNmh22OIGJLPbszsAOMeVqAxJts8j8oZ', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWkdqWFB6bEliSHBmb0pYeXdxdVV2Tk9kWFpzZjNsdlpncnNjZURGZyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094193),
('TfPpOfcYzaAjfOA3Nr1NJrQg8JDCqwXfSDkPuR8X', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibjZhVmlpYnlUSG14TERWbVl1WHhSano2TTVYRW9WRHB0T1pZdDFJeiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094930),
('TsL8gvCI8wOSEpFDew4zLz7DPQXPugs2iOkCHArh', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSE04TFA2TWxaMlV2ckREOGlseWV3bXJmaXJGaFdMVjljZzRTSEdYSSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094383),
('ueEb3aamkARiNDL2OJqIPiwlg3wTFErtZ29PfoLC', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSkkyZjNmOGM3NXBlWWhzM0E4VmIwUXVja1VFTTd6YURCdGMyd3NuVCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771100045),
('uRhsXJZO1ZBiC7hhkj2P1bf5X3rt7etuUSMs34JS', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibFA1bHdFbFljZkxKbHUydGNKZ2M5TnRWamdmbTBsbUpHdkozY05aWiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094189),
('UuROjEu7SXxjsiGtWXwTdGG1oJvBK9DNr3KD6BT0', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSnZrSU9EQ3NacURPT2l3b1dHcXBuR1pwT3VkY0tKWlNrUXQ3MmtBNiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094871),
('vCtME3xr9TrMAKJwMq7VMvBHIIDlulqfxVrik9xA', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSTM1b2hCOVFyREg0RnFpSUZjSVQydjQ4MGtzQ1BIeDhudG54MGREcCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771099018),
('vYl5TvfhnxFIO9pqzoarQEsLgoJ4v8SUeOvU5oLJ', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUVJwUEE5cnpDb3lKcVV0ZkY5c0dYbEhiUEowcndLRnd4ZTVtNmlqMSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771095164),
('wN74t1VKbIeDmrCdo7VW2P9ODUmeURrbFKPDvLDQ', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYnZyajRuUkxYS3pucXhYT3VSYjVlRVRrSEJRdlFCQ3NPREZobUpSTiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094177),
('XfT2bStILQ7R0JRuyJZHjlI3wsS55ocyTEaDk3yM', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYUFYRFlOMDVtemFXWDlUSnY0Qzg0T3h1SXBvVlhBSlU1MmQyVzFMRyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771480755),
('XI2xq4h99DP4bf42NYgwaYsEp2ZS5EPpb8Lh2bZ8', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWHRJSnhqQlRQNFQzQWhJZ0tTRmtVN0pqZ0tmbzRkSUtLNFFpcHNhRyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771099882),
('xji3TGJa6POchdXBmoO23VBrRqJu3cnKgHcJOKbR', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoianZaeFE2T3plb3JYbnRhWjV5djMxOFBVNW5pVGhvRGhkaXlKSUVNUiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094186),
('XtautjlfomrkdeHIEDJUC5a5Zw6hFGoOsqwCZTLC', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicjNDdGVSMWZHNHhGVjdYYmd5SEZPUTkwa0tCSnA2S2NybDRBSUZiZSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771099869),
('XZmctEVn1LmQ7Ibwngh9n1mW4GjhfRC0ubqmRlhy', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOWJGSFRiblYycnBSQzJpa21aaVVzOFZtRnp3eVZBallmUHVqZ3M1TCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094874),
('Z7UuoVBZ9tQB3mY3rBZuavgBSo1wyxw8TwvJXCAE', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibFkzWlNuOEUyR2pPQ0hmVXdhMUFVMTdGZlJndjBPcE1TNFlQQ2ZxMyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094898),
('zI7mclh0tnkffkDgnbNKM9jeXWklSlzX3DEEee7D', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUnkyQUpLaGx0ZUd3bTNjaXpIQzVmVGR6b3MxMkFuVHZWZHNzUWNRbyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094389),
('Zrm3bNo8x23AsX3qowmGHlRKiP9nv03Y7xBLFn8H', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOXlKQ2E5aWJIM2ROTVVqVHppSjJQS0puOU5VTHhvUnJUcVBKb1pYMSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771096767),
('ZvJVPQSCF20RRgQSjBvM4mp3UY2FPrRNdnoruKTG', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoielhNS0hwRmNDUDJMd1ZNMkRHdmRqMzdiQlVhWHVkQkJxSnRXanRLcCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094363),
('ZYtgyVPNvhM2qwdizyWBdjfPbpFYhao3ytVBGCem', NULL, NULL, '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNkNDbDRiZ0c5WjFyMkVmZXNHcXBKV3RjMnJCQnhITTNsamZ4UmZoayI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6ODoiaHR0cDovLzoiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771094861);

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
(1, 'facebook', 'https://www.facbook.com/in/mosharrof-hosain-a43a1216b', NULL, 1, 0, 1, 1, '2026-02-07 12:19:52', '2026-02-07 12:19:52'),
(2, 'linkedin', 'https://www.linkedin.com/in/mosharrof-hosain-a43a1216b', NULL, 1, 0, 1, 1, '2026-02-07 12:20:16', '2026-02-07 12:20:16'),
(3, 'twitter', 'https://www.twitter.com/watch?v=n8cJfb9hSe0', NULL, 1, 0, 1, 1, '2026-02-07 12:20:24', '2026-02-07 12:20:24'),
(4, 'youtube', 'http://www.youtube.com/watch?v=n8cJfb9hSe0', NULL, 1, 0, 1, 1, '2026-02-07 12:20:33', '2026-02-07 12:20:33');

-- --------------------------------------------------------

--
-- Table structure for table `teams`
--

CREATE TABLE `teams` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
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
(1, 47, 'Demra', 'Demra', '1360', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(2, 47, 'Demra', 'Matuail', '1362', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(3, 47, 'Demra', 'Sarulia', '1361', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(4, 47, 'Dhaka Cantt.', 'Dhaka CantonmentTSO', '1206', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(5, 47, 'Dhamrai', 'Dhamrai', '1350', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(6, 47, 'Dhamrai', 'Kamalpur', '1351', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(7, 47, 'Dhanmondi', 'Jigatala TSO', '1209', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(8, 47, 'Gulshan', 'Banani TSO', '1213', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(9, 47, 'Gulshan', 'Gulshan Model Town', '1212', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(10, 47, 'Jatrabari', 'Dhania TSO', '1232', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(11, 47, 'Joypara', 'Joypara', '1330', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(12, 47, 'Joypara', 'Narisha', '1332', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(13, 47, 'Joypara', 'Palamganj', '1331', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(14, 47, 'Keraniganj', 'Ati', '1312', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(15, 47, 'Keraniganj', 'Dhaka Jute Mills', '1311', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(16, 47, 'Keraniganj', 'Kalatia', '1313', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(17, 47, 'Keraniganj', 'Keraniganj', '1310', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(18, 47, 'Khilgaon', 'KhilgaonTSO', '1219', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(19, 47, 'Khilkhet', 'KhilkhetTSO', '1229', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(20, 47, 'Lalbag', 'Posta TSO', '1211', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(21, 47, 'Mirpur', 'Mirpur TSO', '1216', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(22, 47, 'Mohammadpur', 'Mohammadpur Housing', '1207', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(23, 47, 'Mohammadpur', 'Sangsad BhabanTSO', '1225', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(24, 47, 'Motijheel', 'BangabhabanTSO', '1222', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(25, 47, 'Motijheel', 'DilkushaTSO', '1223', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(26, 47, 'Nawabganj', 'Agla', '1323', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(27, 47, 'Nawabganj', 'Churain', '1325', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(28, 47, 'Nawabganj', 'Daudpur', '1322', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(29, 47, 'Nawabganj', 'Hasnabad', '1321', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(30, 47, 'Nawabganj', 'Khalpar', '1324', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(31, 47, 'Nawabganj', 'Nawabganj', '1320', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(32, 47, 'New market', 'New Market TSO', '1205', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(33, 47, 'Palton', 'Dhaka GPO', '1000', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(34, 47, 'Ramna', 'Shantinagr TSO', '1217', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(35, 47, 'Sabujbag', 'Basabo TSO', '1214', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(36, 47, 'Savar', 'Amin Bazar', '1348', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(37, 47, 'Savar', 'Dairy Farm', '1341', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(38, 47, 'Savar', 'EPZ', '1349', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(39, 47, 'Savar', 'Jahangirnagar Univer', '1342', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(40, 47, 'Savar', 'Kashem Cotton Mills', '1346', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(41, 47, 'Savar', 'Rajphulbaria', '1347', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(42, 47, 'Savar', 'Savar', '1340', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(43, 47, 'Savar', 'Savar Canttonment', '1344', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(44, 47, 'Savar', 'Saver P.A.T.C', '1343', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(45, 47, 'Savar', 'Shimulia', '1345', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(46, 47, 'Sutrapur', 'Dhaka Sadar HO', '1100', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(47, 47, 'Sutrapur', 'Gendaria TSO', '1204', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(48, 47, 'Sutrapur', 'Wari TSO', '1203', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(49, 47, 'Tejgaon', 'Tejgaon TSO', '1215', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(50, 47, 'Tejgaon Industrial Area', 'Dhaka Politechnic', '1208', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(51, 47, 'Uttara', 'Uttara Model TwonTSO', '1230', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(52, 52, 'Alfadanga', 'Alfadanga', '7870', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(53, 52, 'Bhanga', 'Bhanga', '7830', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(54, 52, 'Boalmari', 'Boalmari', '7860', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(55, 52, 'Boalmari', 'Rupatpat', '7861', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(56, 52, 'Charbhadrasan', 'Charbadrashan', '7810', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(57, 52, 'Faridpur Sadar', 'Ambikapur', '7802', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(58, 52, 'Faridpur Sadar', 'Baitulaman Politecni', '7803', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(59, 52, 'Faridpur Sadar', 'Faridpursadar', '7800', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(60, 52, 'Faridpur Sadar', 'Kanaipur', '7801', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(61, 52, 'Madukhali', 'Kamarkali', '7851', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(62, 52, 'Madukhali', 'Madukhali', '7850', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(63, 52, 'Nagarkanda', 'Nagarkanda', '7840', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(64, 52, 'Nagarkanda', 'Talma', '7841', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(65, 52, 'Sadarpur', 'Bishwa jaker Manjil', '7822', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(66, 52, 'Sadarpur', 'Hat Krishapur', '7821', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(67, 52, 'Sadarpur', 'Sadarpur', '7820', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(68, 52, 'Shriangan', 'Shriangan', '7804', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(69, 41, 'Gazipur Sadar', 'B.O.F', '1703', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(70, 41, 'Gazipur Sadar', 'B.R.R', '1701', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(71, 41, 'Gazipur Sadar', 'Chandna', '1702', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(72, 41, 'Gazipur Sadar', 'Gazipur Sadar', '1700', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(73, 41, 'Gazipur Sadar', 'National University', '1704', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(74, 41, 'Kaliakaar', 'Kaliakaar', '1750', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(75, 41, 'Kaliakaar', 'Safipur', '1751', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(76, 41, 'Kaliganj', 'Kaliganj', '1720', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(77, 41, 'Kaliganj', 'Pubail', '1721', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(78, 41, 'Kaliganj', 'Santanpara', '1722', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(79, 41, 'Kaliganj', 'Vaoal Jamalpur', '1723', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(80, 41, 'Kapashia', 'kapashia', '1730', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(81, 41, 'Monnunagar', 'Ershad Nagar', '1712', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(82, 41, 'Monnunagar', 'Monnunagar', '1710', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(83, 41, 'Monnunagar', 'Nishat Nagar', '1711', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(84, 41, 'Sreepur', 'Barmi', '1743', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(85, 41, 'Sreepur', 'Bashamur', '1747', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(86, 41, 'Sreepur', 'Boubi', '1748', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(87, 41, 'Sreepur', 'Kawraid', '1745', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(88, 41, 'Sreepur', 'Satkhamair', '1744', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(89, 41, 'Sreepur', 'Sreepur', '1740', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(90, 41, 'Sripur', 'Rajendrapur', '1741', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(91, 41, 'Sripur', 'Rajendrapur Canttome', '1742', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(92, 51, 'Gopalganj Sadar', 'Barfa', '8102', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(93, 51, 'Gopalganj Sadar', 'Chandradighalia', '8013', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(94, 51, 'Gopalganj Sadar', 'Gopalganj Sadar', '8100', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(95, 51, 'Gopalganj Sadar', 'Ulpur', '8101', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(96, 51, 'Kashiani', 'Jonapur', '8133', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(97, 51, 'Kashiani', 'Kashiani', '8130', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(98, 51, 'Kashiani', 'Ramdia College', '8131', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(99, 51, 'Kashiani', 'Ratoil', '8132', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(100, 51, 'Kotalipara', 'Kotalipara', '8110', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(101, 51, 'Maksudpur', 'Batkiamari', '8141', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(102, 51, 'Maksudpur', 'Khandarpara', '8142', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(103, 51, 'Maksudpur', 'Maksudpur', '8140', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(104, 51, 'Tungipara', 'Patgati', '8121', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(105, 51, 'Tungipara', 'Tungipara', '8120', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(106, 63, 'Dewangonj', 'Dewangonj', '2030', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(107, 63, 'Dewangonj', 'Dewangonj S. Mills', '2031', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(108, 63, 'Islampur', 'Durmoot', '2021', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(109, 63, 'Islampur', 'Gilabari', '2022', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(110, 63, 'Islampur', 'Islampur', '2020', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(111, 63, 'Jamalpur', 'Jamalpur', '2000', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(112, 63, 'Jamalpur', 'Nandina', '2001', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(113, 63, 'Jamalpur', 'Narundi', '2002', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(114, 63, 'Malandah', 'Jamalpur', '2011', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(115, 63, 'Malandah', 'Mahmoodpur', '2013', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(116, 63, 'Malandah', 'Malancha', '2012', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(117, 63, 'Malandah', 'Malandah', '2010', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(118, 63, 'Mathargonj', 'Balijhuri', '2041', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(119, 63, 'Mathargonj', 'Mathargonj', '2040', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(120, 63, 'Shorishabari', 'Bausee', '2052', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(121, 63, 'Shorishabari', 'Gunerbari', '2051', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(122, 63, 'Shorishabari', 'Jagannath Ghat', '2053', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(123, 63, 'Shorishabari', 'Jamuna Sar Karkhana', '2055', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(124, 63, 'Shorishabari', 'Pingna', '2054', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(125, 63, 'Shorishabari', 'Shorishabari', '2050', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(126, 45, 'Bajitpur', 'Bajitpur', '2336', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(127, 45, 'Bajitpur', 'Laksmipur', '2338', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(128, 45, 'Bajitpur', 'Sararchar', '2337', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(129, 45, 'Bhairob', 'Bhairab', '2350', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(130, 45, 'Hossenpur', 'Hossenpur', '2320', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(131, 45, 'Itna', 'Itna', '2390', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(132, 45, 'Karimganj', 'Karimganj', '2310', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(133, 45, 'Katiadi', 'Gochhihata', '2331', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(134, 45, 'Katiadi', 'Katiadi', '2330', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(135, 45, 'Kishoreganj Sadar', 'Kishoreganj S.Mills', '2301', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(136, 45, 'Kishoreganj Sadar', 'Kishoreganj Sadar', '2300', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(137, 45, 'Kishoreganj Sadar', 'Maizhati', '2302', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(138, 45, 'Kishoreganj Sadar', 'Nilganj', '2303', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(139, 45, 'Kuliarchar', 'Chhoysuti', '2341', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(140, 45, 'Kuliarchar', 'Kuliarchar', '2340', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(141, 45, 'Mithamoin', 'Abdullahpur', '2371', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(142, 45, 'Mithamoin', 'MIthamoin', '2370', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(143, 45, 'Nikli', 'Nikli', '2360', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(144, 45, 'Ostagram', 'Ostagram', '2380', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(145, 45, 'Pakundia', 'Pakundia', '2326', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(146, 45, 'Tarial', 'Tarial', '2316', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(147, 50, 'Barhamganj', 'Bahadurpur', '7932', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(148, 50, 'Barhamganj', 'Barhamganj', '7930', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(149, 50, 'Barhamganj', 'Nilaksmibandar', '7931', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(150, 50, 'Barhamganj', 'Umedpur', '7933', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(151, 50, 'kalkini', 'Kalkini', '7920', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(152, 50, 'kalkini', 'Sahabrampur', '7921', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(153, 50, 'Madaripur Sadar', 'Charmugria', '7901', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(154, 50, 'Madaripur Sadar', 'Habiganj', '7903', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(155, 50, 'Madaripur Sadar', 'Kulpaddi', '7902', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(156, 50, 'Madaripur Sadar', 'Madaripur Sadar', '7900', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(157, 50, 'Madaripur Sadar', 'Mustafapur', '7904', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(158, 50, 'Rajoir', 'Khalia', '7911', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(159, 50, 'Rajoir', 'Rajoir', '7910', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(160, 46, 'Doulatpur', 'Doulatpur', '1860', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(161, 46, 'Gheor', 'Gheor', '1840', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(162, 46, 'Lechhraganj', 'Jhitka', '1831', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(163, 46, 'Lechhraganj', 'Lechhraganj', '1830', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(164, 46, 'Manikganj Sadar', 'Barangail', '1804', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(165, 46, 'Manikganj Sadar', 'Gorpara', '1802', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(166, 46, 'Manikganj Sadar', 'Mahadebpur', '1803', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(167, 46, 'Manikganj Sadar', 'Manikganj Bazar', '1801', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(168, 46, 'Manikganj Sadar', 'Manikganj Sadar', '1800', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(169, 46, 'Saturia', 'Baliati', '1811', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(170, 46, 'Saturia', 'Saturia', '1810', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(171, 46, 'Shibloya', 'Aricha', '1851', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(172, 46, 'Shibloya', 'Shibaloy', '1850', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(173, 46, 'Shibloya', 'Tewta', '1852', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(174, 46, 'Shibloya', 'Uthli', '1853', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(175, 46, 'Singari', 'Baira', '1821', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(176, 46, 'Singari', 'joymantop', '1822', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(177, 46, 'Singari', 'Singair', '1820', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(178, 48, 'Gajaria', 'Gajaria', '1510', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(179, 48, 'Gajaria', 'Hossendi', '1511', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(180, 48, 'Gajaria', 'Rasulpur', '1512', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(181, 48, 'Lohajong', 'Gouragonj', '1334', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(182, 48, 'Lohajong', 'Gouragonj', '1534', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(183, 48, 'Lohajong', 'Haldia SO', '1532', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(184, 48, 'Lohajong', 'Haridia', '1333', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(185, 48, 'Lohajong', 'Haridia DESO', '1533', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(186, 48, 'Lohajong', 'Korhati', '1531', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(187, 48, 'Lohajong', 'Lohajang', '1530', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(188, 48, 'Lohajong', 'Madini Mandal', '1335', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(189, 48, 'Lohajong', 'Medini Mandal EDSO', '1535', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(190, 48, 'Munshiganj Sadar', 'Kathakhali', '1503', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(191, 48, '48 Sadar', 'Mirkadim', '1502', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(192, 48, 'Munshiganj Sadar', 'Munshiganj Sadar', '1500', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(193, 48, 'Munshiganj Sadar', 'Rikabibazar', '1501', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(194, 48, 'Sirajdikhan', 'Ichapur', '1542', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(195, 48, 'Sirajdikhan', 'Kola', '1541', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(196, 48, 'Sirajdikhan', 'Malkha Nagar', '1543', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(197, 48, 'Sirajdikhan', 'Shekher Nagar', '1544', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(198, 48, 'Sirajdikhan', 'Sirajdikhan', '1540', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(199, 48, 'Srinagar', 'Baghra', '1557', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(200, 48, 'Srinagar', 'Barikhal', '1551', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(201, 48, 'Srinagar', 'Bhaggyakul', '1558', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(202, 48, 'Srinagar', 'Hashara', '1553', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(203, 48, 'Srinagar', 'Kolapara', '1554', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(204, 48, 'Srinagar', 'Kumarbhog', '1555', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(205, 48, 'Srinagar', 'Mazpara', '1552', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(206, 48, 'Srinagar', 'Srinagar', '1550', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(207, 48, 'Srinagar', 'Vaggyakul SO', '1556', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(208, 48, 'Tangibari', 'Bajrajugini', '1523', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(209, 48, 'Tangibari', 'Baligao', '1522', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(210, 48, 'Tangibari', 'Betkahat', '1521', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(211, 48, 'Tangibari', 'Dighirpar', '1525', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(212, 48, 'Tangibari', 'Hasail', '1524', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(213, 48, 'Tangibari', 'Pura', '1527', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(214, 48, 'Tangibari', 'Pura EDSO', '1526', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(215, 48, 'Tangibari', 'Tangibari', '1520', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(216, 62, 'Bhaluka', 'Bhaluka', '2240', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(217, 62, 'Fulbaria', 'Fulbaria', '2216', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(218, 62, 'Gaforgaon', 'Duttarbazar', '2234', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(219, 62, 'Gaforgaon', 'Gaforgaon', '2230', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(220, 62, 'Gaforgaon', 'Kandipara', '2233', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(221, 62, 'Gaforgaon', 'Shibganj', '2231', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(222, 62, 'Gaforgaon', 'Usti', '2232', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(223, 62, 'Gouripur', 'Gouripur', '2270', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(224, 62, 'Gouripur', 'Ramgopalpur', '2271', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(225, 62, 'Haluaghat', 'Dhara', '2261', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(226, 62, 'Haluaghat', 'Haluaghat', '2260', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(227, 62, 'Haluaghat', 'Munshirhat', '2262', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(228, 62, 'Isshwargonj', 'Atharabari', '2282', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(229, 62, 'Isshwargonj', 'Isshwargonj', '2280', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(230, 62, 'Isshwargonj', 'Sohagi', '2281', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(231, 62, 'Muktagachha', 'Muktagachha', '2210', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(232, 62, 'Mymensingh Sadar', 'Agriculture Universi', '2202', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(233, 62, 'Mymensingh Sadar', 'Biddyaganj', '2204', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(234, 62, 'Mymensingh Sadar', 'Kawatkhali', '2201', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(235, 62, 'Mymensingh Sadar', 'Mymensingh Sadar', '2200', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(236, 62, 'Mymensingh Sadar', 'Pearpur', '2205', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(237, 62, 'Mymensingh Sadar', 'Shombhuganj', '2203', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(238, 62, 'Nandail', 'Gangail', '2291', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(239, 62, 'Nandail', 'Nandail', '2290', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(240, 62, 'Phulpur', 'Beltia', '2251', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(241, 62, 'Phulpur', 'Phulpur', '2250', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(242, 62, 'Phulpur', 'Tarakanda', '2252', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(243, 62, 'Trishal', 'Ahmadbad', '2221', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(244, 62, 'Trishal', 'Dhala', '2223', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(245, 62, 'Trishal', 'Ram Amritaganj', '2222', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(246, 62, 'Trishal', 'Trishal', '2220', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(247, 43, 'Araihazar', 'Araihazar', '1450', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(248, 43, 'Araihazar', 'Gopaldi', '1451', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(249, 43, 'Baidder Bazar', 'Baidder Bazar', '1440', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(250, 43, 'Baidder Bazar', 'Bara Nagar', '1441', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(251, 43, 'Baidder Bazar', 'Barodi', '1442', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(252, 43, 'Bandar', 'Bandar', '1410', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(253, 43, 'Bandar', 'BIDS', '1413', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(254, 43, 'Bandar', 'D.C Mills', '1411', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(255, 43, 'Bandar', 'Madanganj', '1414', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(256, 43, 'Bandar', 'Nabiganj', '1412', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(257, 43, 'Fatullah', 'Fatulla Bazar', '1421', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(258, 43, 'Fatullah', 'Fatullah', '1420', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(259, 43, 'Narayanganj Sadar', 'Narayanganj Sadar', '1400', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(260, 43, 'Rupganj', 'Bhulta', '1462', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(261, 43, 'Rupganj', 'Kanchan', '1461', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(262, 43, 'Rupganj', 'Murapara', '1464', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(263, 43, 'Rupganj', 'Nagri', '1463', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(264, 43, 'Rupganj', 'Rupganj', '1460', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(265, 43, 'Siddirganj', 'Adamjeenagar', '1431', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(266, 43, 'Siddirganj', 'LN Mills', '1432', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(267, 43, 'Siddirganj', 'Siddirganj', '1430', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(268, 40, 'Belabo', 'Belabo', '1640', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(269, 40, 'Monohordi', 'Hatirdia', '1651', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(270, 40, 'Monohordi', 'Katabaria', '1652', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(271, 40, 'Monohordi', 'Monohordi', '1650', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(272, 40, 'Narshingdi Sadar', 'Karimpur', '1605', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(273, 40, 'Narshingdi Sadar', 'Madhabdi', '1604', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(274, 40, 'Narshingdi Sadar', 'Narshingdi College', '1602', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(275, 40, 'Narshingdi Sadar', 'Narshingdi Sadar', '1600', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(276, 40, 'Narshingdi Sadar', 'Panchdona', '1603', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(277, 40, 'Narshingdi Sadar', 'UMC Jute Mills', '1601', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(278, 40, 'Palash', 'Char Sindhur', '1612', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(279, 40, 'Palash', 'Ghorashal', '1613', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(280, 40, 'Palash', 'Ghorashal Urea Facto', '1611', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(281, 40, 'Palash', 'Palash', '1610', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(282, 40, 'Raypura', 'Bazar Hasnabad', '1631', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(283, 40, 'Raypura', 'Radhaganj bazar', '1632', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(284, 40, 'Raypura', 'Raypura', '1630', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(285, 40, 'Shibpur', 'Shibpur', '1620', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(286, 64, 'Susung Durgapur', 'Susnng Durgapur', '2420', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(287, 64, 'Atpara', 'Atpara', '2470', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(288, 64, 'Barhatta', 'Barhatta', '2440', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(289, 64, 'Dharmapasha', 'Dharampasha', '2450', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(290, 64, 'Dhobaura', 'Dhobaura', '2416', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(291, 64, 'Dhobaura', 'Sakoai', '2417', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(292, 64, 'Kalmakanda', 'Kalmakanda', '2430', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(293, 64, 'Kendua', 'Kendua', '2480', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(294, 64, 'Khaliajuri', 'Khaliajhri', '2460', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(295, 64, 'Khaliajuri', 'Shaldigha', '2462', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(296, 64, 'Madan', 'Madan', '2490', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(297, 64, 'Moddhynagar', 'Moddoynagar', '2456', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(298, 64, 'Mohanganj', 'Mohanganj', '2446', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(299, 64, 'Netrakona Sadar', 'Baikherhati', '2401', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(300, 64, 'Netrakona Sadar', 'Netrakona Sadar', '2400', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(301, 64, 'Purbadhola', 'Jaria Jhanjhail', '2412', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(302, 64, 'Purbadhola', 'Purbadhola', '2410', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(303, 64, 'Purbadhola', 'Shamgonj', '2411', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(304, 49, 'Baliakandi', 'Baliakandi', '7730', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(305, 49, 'Baliakandi', 'Nalia', '7731', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(306, 49, 'Pangsha', 'Mrigibazar', '7723', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(307, 49, 'Pangsha', 'Pangsha', '7720', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(308, 49, 'Pangsha', 'Ramkol', '7721', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(309, 49, 'Pangsha', 'Ratandia', '7722', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(310, 49, 'Rajbari Sadar', 'Goalanda', '7710', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(311, 49, 'Rajbari Sadar', 'Khankhanapur', '7711', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(312, 49, 'Rajbari Sadar', 'Rajbari Sadar', '7700', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(313, 42, 'Bhedorganj', 'Bhedorganj', '8030', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(314, 42, 'Damudhya', 'Damudhya', '8040', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(315, 42, 'Gosairhat', 'Gosairhat', '8050', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(316, 42, 'Jajira', 'Jajira', '8010', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(317, 42, 'Naria', 'Bhozeshwar', '8021', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(318, 42, 'Naria', 'Gharisar', '8022', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(319, 42, 'Naria', 'Kartikpur', '8024', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(320, 42, 'Naria', 'Naria', '8020', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(321, 42, 'Naria', 'Upshi', '8023', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(322, 42, 'Shariatpur Sadar', 'Angaria', '8001', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(323, 42, 'Shariatpur Sadar', 'Chikandi', '8002', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(324, 42, 'Shariatpur Sadar', 'Shariatpur Sadar', '8000', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(325, 61, 'Bakshigonj', 'Bakshigonj', '2140', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(326, 61, 'Jhinaigati', 'Jhinaigati', '2120', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(327, 61, 'Nakla', 'Gonopaddi', '2151', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(328, 61, 'Nakla', 'Nakla', '2150', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(329, 61, 'Nalitabari', 'Hatibandha', '2111', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(330, 61, 'Nalitabari', 'Nalitabari', '2110', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(331, 61, 'Sherpur Shadar', 'Sherpur Shadar', '2100', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(332, 61, 'Shribardi', 'Shribardi', '2130', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(333, 44, 'Basail', 'Basail', '1920', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(334, 44, 'Bhuapur', 'Bhuapur', '1960', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(335, 44, 'Delduar', 'Delduar', '1910', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(336, 44, 'Delduar', 'Elasin', '1913', '2026-02-06 19:48:55', '2026-02-06 19:48:55'),
(337, 44, 'Delduar', 'Hinga Nagar', '1914', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(338, 44, 'Delduar', 'Jangalia', '1911', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(339, 44, 'Delduar', 'Lowhati', '1915', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(340, 44, 'Delduar', 'Patharail', '1912', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(341, 44, 'Ghatail', 'D. Pakutia', '1982', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(342, 44, 'Ghatail', 'Dhalapara', '1983', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(343, 44, 'Ghatail', 'Ghatial', '1980', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(344, 44, 'Ghatail', 'Lohani', '1984', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(345, 44, 'Ghatail', 'Zahidganj', '1981', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(346, 44, 'Gopalpur', 'Gopalpur', '1990', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(347, 44, 'Gopalpur', 'Hemnagar', '1992', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(348, 44, 'Gopalpur', 'Jhowail', '1991', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(349, 44, 'Kalihati', 'Ballabazar', '1973', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(350, 44, 'Kalihati', 'Elinga', '1974', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(351, 44, 'Kalihati', 'Kalihati', '1970', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(352, 44, 'Kalihati', 'Nagarbari', '1977', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(353, 44, 'Kalihati', 'Nagarbari SO', '1976', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(354, 44, 'Kalihati', 'Nagbari', '1972', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(355, 44, 'Kalihati', 'Palisha', '1975', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(356, 44, 'Kalihati', 'Rajafair', '1971', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(357, 44, 'Kashkaolia', 'Kashkawlia', '1930', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(358, 44, 'Madhupur', 'Dhobari', '1997', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(359, 44, 'Madhupur', 'Madhupur', '1996', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(360, 44, 'Mirzapur', 'Gorai', '1941', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(361, 44, 'Mirzapur', 'Jarmuki', '1944', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(362, 44, 'Mirzapur', 'M.C. College', '1942', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(363, 44, 'Mirzapur', 'Mirzapur', '1940', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(364, 44, 'Mirzapur', 'Mohera', '1945', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(365, 44, 'Mirzapur', 'Warri paikpara', '1943', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(366, 44, 'Nagarpur', 'Dhuburia', '1937', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(367, 44, 'Nagarpur', 'Nagarpur', '1936', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(368, 44, 'Nagarpur', 'Salimabad', '1938', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(369, 44, 'Sakhipur', 'Kochua', '1951', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(370, 44, 'Sakhipur', 'Sakhipur', '1950', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(371, 44, 'Tangail Sadar', 'Kagmari', '1901', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(372, 44, 'Tangail Sadar', 'Korotia', '1903', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(373, 44, 'Tangail Sadar', 'Purabari', '1904', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(374, 44, 'Tangail Sadar', 'Santosh', '1902', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(375, 44, 'Tangail Sadar', 'Tangail Sadar', '1900', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(376, 11, 'Alikadam', 'Alikadam', '4650', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(377, 11, 'Bandarban Sadar', 'Bandarban Sadar', '4600', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(378, 11, 'Naikhong', 'Naikhong', '4660', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(379, 11, 'Roanchhari', 'Roanchhari', '4610', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(380, 11, 'Ruma', 'Ruma', '4620', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(381, 11, 'Thanchi', 'Lama', '4641', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(382, 11, 'Thanchi', 'Thanchi', '4630', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(383, 3, 'Akhaura', 'Akhaura', '3450', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(384, 3, 'Akhaura', 'Azampur', '3451', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(385, 3, 'Akhaura', 'Gangasagar', '3452', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(386, 3, 'Banchharampur', 'Banchharampur', '3420', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(387, 3, 'Brahamanbaria Sadar', 'Ashuganj', '3402', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(388, 3, 'Brahamanbaria Sadar', 'Ashuganj Share', '3403', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(389, 3, 'Brahamanbaria Sadar', 'Brahamanbaria Sadar', '3400', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(390, 3, 'Brahamanbaria Sadar', 'Poun', '3404', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(391, 3, 'Brahamanbaria Sadar', 'Talshahar', '3401', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(392, 3, 'Kasba', 'Chandidar', '3462', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(393, 3, 'Kasba', 'Chargachh', '3463', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(394, 3, 'Kasba', 'Gopinathpur', '3464', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(395, 3, 'Kasba', 'Kasba', '3460', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(396, 3, 'Kasba', 'Kuti', '3461', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(397, 3, 'Nabinagar', 'Jibanganj', '3419', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(398, 3, 'Nabinagar', 'Kaitala', '3417', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(399, 3, 'Nabinagar', 'Laubfatehpur', '3411', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(400, 3, 'Nabinagar', 'Nabinagar', '3410', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(401, 3, 'Nabinagar', 'Rasullabad', '3412', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(402, 3, 'Nabinagar', 'Ratanpur', '3414', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(403, 3, 'Nabinagar', 'Salimganj', '3418', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(404, 3, 'Nabinagar', 'Shahapur', '3415', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(405, 3, 'Nabinagar', 'Shamgram', '3413', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(406, 3, 'Nasirnagar', 'Fandauk', '3441', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(407, 3, 'Nasirnagar', 'Nasirnagar', '3440', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(408, 3, 'Sarail', 'Chandura', '3432', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(409, 3, 'Sarail', 'Sarial', '3430', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(410, 3, 'Sarail', 'Shahbajpur', '3431', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(411, 6, 'Chandpur Sadar', 'Baburhat', '3602', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(412, 6, 'Chandpur Sadar', 'Chandpur Sadar', '3600', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(413, 6, 'Chandpur Sadar', 'Puranbazar', '3601', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(414, 6, 'Chandpur Sadar', 'Sahatali', '3603', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(415, 6, 'Faridganj', 'Chandra', '3651', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(416, 6, 'Faridganj', 'Faridganj', '3650', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(417, 6, 'Faridganj', 'Gridkaliandia', '3653', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(418, 6, 'Faridganj', 'Islampur Shah Isain', '3655', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(419, 6, 'Faridganj', 'Rampurbazar', '3654', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(420, 6, 'Faridganj', 'Rupsha', '3652', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(421, 6, 'Hajiganj', 'Bolakhal', '3611', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(422, 6, 'Hajiganj', 'Hajiganj', '3610', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(423, 6, 'Hayemchar', 'Gandamara', '3661', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(424, 6, 'Hayemchar', 'Hayemchar', '3660', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(425, 6, 'Kachua', 'Kachua', '3630', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(426, 6, 'Kachua', 'Pak Shrirampur', '3631', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(427, 6, 'Kachua', 'Rahima Nagar', '3632', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(428, 6, 'Kachua', 'Shachar', '3633', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(429, 6, 'Matlobganj', 'Kalipur', '3642', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(430, 6, 'Matlobganj', 'Matlobganj', '3640', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(431, 6, 'Matlobganj', 'Mohanpur', '3641', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(432, 6, 'Shahrasti', 'Chotoshi', '3623', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(433, 6, 'Shahrasti', 'Islamia Madrasha', '3624', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(434, 6, 'Shahrasti', 'Khilabazar', '3621', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(435, 6, 'Shahrasti', 'Pashchim Kherihar Al', '3622', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(436, 6, 'Shahrasti', 'Shahrasti', '3620', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(437, 8, 'Anawara', 'Anowara', '4376', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(438, 8, 'Anawara', 'Battali', '4378', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(439, 8, 'Anawara', 'Paroikora', '4377', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(440, 8, 'Boalkhali', 'Boalkhali', '4366', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(441, 8, 'Boalkhali', 'Charandwip', '4369', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(442, 8, 'Boalkhali', 'Iqbal Park', '4365', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(443, 8, 'Boalkhali', 'Kadurkhal', '4368', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(444, 8, 'Boalkhali', 'Kanungopara', '4363', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(445, 8, 'Boalkhali', 'Sakpura', '4367', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(446, 8, 'Boalkhali', 'Saroatoli', '4364', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(447, 8, 'Chittagong Sadar', 'Al- Amin Baria Madra', '4221', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(448, 8, 'Chittagong Sadar', 'Amin Jute Mills', '4211', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(449, 8, 'Chittagong Sadar', 'Anandabazar', '4215', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(450, 8, 'Chittagong Sadar', 'Bayezid Bostami', '4210', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(451, 8, 'Chittagong Sadar', 'Chandgaon', '4212', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(452, 8, 'Chittagong Sadar', 'Chawkbazar', '4203', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(453, 8, 'Chittagong Sadar', 'Chitt. Cantonment', '4220', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(454, 8, 'Chittagong Sadar', 'Chitt. Customs Acca', '4219', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(455, 8, 'Chittagong Sadar', 'Chitt. Politechnic In', '4209', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(456, 8, 'Chittagong Sadar', 'Chitt. Sailers Colon', '4218', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(457, 8, 'Chittagong Sadar', 'Chittagong Airport', '4205', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(458, 8, 'Chittagong Sadar', 'Chittagong Bandar', '4100', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(459, 8, 'Chittagong Sadar', 'Chittagong GPO', '4000', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(460, 8, 'Chittagong Sadar', 'Export Processing', '4223', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(461, 8, 'Chittagong Sadar', 'Firozshah', '4207', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(462, 8, 'Chittagong Sadar', 'Halishahar', '4216', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(463, 8, 'Chittagong Sadar', 'Halishshar', '4225', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(464, 8, 'Chittagong Sadar', 'Jalalabad', '4214', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(465, 8, 'Chittagong Sadar', 'Jaldia Merine Accade', '4206', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(466, 8, 'Chittagong Sadar', 'Middle Patenga', '4222', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(467, 8, 'Chittagong Sadar', 'Mohard', '4208', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(468, 8, 'Chittagong Sadar', 'North Halishahar', '4226', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(469, 8, 'Chittagong Sadar', 'North Katuli', '4217', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(470, 8, 'Chittagong Sadar', 'Pahartoli', '4202', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(471, 8, 'Chittagong Sadar', 'Patenga', '4204', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(472, 8, 'Chittagong Sadar', 'Rampura TSO', '4224', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(473, 8, 'Chittagong Sadar', 'Wazedia', '4213', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(474, 8, 'East Joara', 'Barma', '4383', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(475, 8, 'East Joara', 'Dohazari', '4382', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(476, 8, 'East Joara', 'East Joara', '4380', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(477, 8, 'East Joara', 'Gachbaria', '4381', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(478, 8, 'Fatikchhari', 'Bhandar Sharif', '4352', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(479, 8, 'Fatikchhari', 'Fatikchhari', '4350', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(480, 8, 'Fatikchhari', 'Harualchhari', '4354', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(481, 8, 'Fatikchhari', 'Najirhat', '4353', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(482, 8, 'Fatikchhari', 'Nanupur', '4351', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(483, 8, 'Fatikchhari', 'Narayanhat', '4355', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(484, 8, 'Hathazari', 'Chitt.University', '4331', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(485, 8, 'Hathazari', 'Fatahabad', '4335', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(486, 8, 'Hathazari', 'Gorduara', '4332', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(487, 8, 'Hathazari', 'Hathazari', '4330', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(488, 8, 'Hathazari', 'Katirhat', '4333', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(489, 8, 'Hathazari', 'Madrasa', '4339', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(490, 8, 'Hathazari', 'Mirzapur', '4334', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(491, 8, 'Hathazari', 'Nuralibari', '4337', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(492, 8, 'Hathazari', 'Yunus Nagar', '4338', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(493, 8, 'Jaldi', 'Banigram', '4393', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(494, 8, 'Jaldi', 'Gunagari', '4392', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(495, 8, 'Jaldi', 'Jaldi', '4390', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(496, 8, 'Jaldi', 'Khan Bahadur', '4391', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(497, 8, 'Lohagara', 'Chunti', '4398', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(498, 8, 'Lohagara', 'Lohagara', '4396', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(499, 8, 'Lohagara', 'Padua', '4397', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(500, 8, 'Mirsharai', 'Abutorab', '4321', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(501, 8, 'Mirsharai', 'Azampur', '4325', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(502, 8, 'Mirsharai', 'Bharawazhat', '4323', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(503, 8, 'Mirsharai', 'Darrogahat', '4322', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(504, 8, 'Mirsharai', 'Joarganj', '4324', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(505, 8, 'Mirsharai', 'Korerhat', '4327', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(506, 8, 'Mirsharai', 'Mirsharai', '4320', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(507, 8, 'Mirsharai', 'Mohazanhat', '4328', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(508, 8, 'Patia Head Office', 'Budhpara', '4371', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(509, 8, 'Patia Head Office', 'Patia Head Office', '4370', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(510, 8, 'Rangunia', 'Dhamair', '4361', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(511, 8, 'Rangunia', 'Rangunia', '4360', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(512, 8, 'Rouzan', 'B.I.T Post Office', '4349', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(513, 8, 'Rouzan', 'Beenajuri', '4341', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(514, 8, 'Rouzan', 'Dewanpur', '4347', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(515, 8, 'Rouzan', 'Fatepur', '4345', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(516, 8, 'Rouzan', 'Gahira', '4343', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(517, 8, 'Rouzan', 'Guzra Noapara', '4346', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(518, 8, 'Rouzan', 'jagannath Hat', '4344', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(519, 8, 'Rouzan', 'Kundeshwari', '4342', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(520, 8, 'Rouzan', 'Mohamuni', '4348', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(521, 8, 'Rouzan', 'Rouzan', '4340', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(522, 8, 'Sandwip', 'Sandwip', '4300', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(523, 8, 'Sandwip', 'Shiberhat', '4301', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(524, 8, 'Sandwip', 'Urirchar', '4302', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(525, 8, 'Satkania', 'Baitul Ijjat', '4387', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(526, 8, 'Satkania', 'Bazalia', '4388', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(527, 8, 'Satkania', 'Satkania', '4386', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(528, 8, 'Sitakunda', 'Barabkunda', '4312', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(529, 8, 'Sitakunda', 'Baroidhala', '4311', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(530, 8, 'Sitakunda', 'Bawashbaria', '4313', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(531, 8, 'Sitakunda', 'Bhatiari', '4315', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(532, 8, 'Sitakunda', 'Fouzdarhat', '4316', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(533, 8, 'Sitakunda', 'Jafrabad', '4317', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(534, 8, 'Sitakunda', 'Kumira', '4314', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(535, 8, 'Sitakunda', 'Sitakunda', '4310', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(536, 1, 'Barura', 'Barura', '3560', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(537, 1, 'Barura', 'Murdafarganj', '3562', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(538, 1, 'Barura', 'Poyalgachha', '3561', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(539, 1, 'Brahmanpara', 'Brahmanpara', '3526', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(540, 1, 'Burichang', 'Burichang', '3520', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(541, 1, 'Burichang', 'Maynamoti bazar', '3521', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(542, 1, 'Chandina', 'Chandia', '3510', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(543, 1, 'Chandina', 'Madhaiabazar', '3511', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(544, 1, 'Chouddagram', 'Batisa', '3551', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(545, 1, 'Chouddagram', 'Chiora', '3552', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(546, 1, 'Chouddagram', 'Chouddagram', '3550', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(547, 1, 'Comilla Sadar', 'Comilla Contoment', '3501', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(548, 1, 'Comilla Sadar', 'Comilla Sadar', '3500', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(549, 1, 'Comilla Sadar', 'Courtbari', '3503', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(550, 1, 'Comilla Sadar', 'Halimanagar', '3502', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(551, 1, 'Comilla Sadar', 'Suaganj', '3504', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(552, 1, 'Daudkandi', 'Dashpara', '3518', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(553, 1, 'Daudkandi', 'Daudkandi', '3516', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(554, 1, 'Daudkandi', 'Eliotganj', '3519', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(555, 1, 'Daudkandi', 'Gouripur', '3517', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(556, 1, 'Davidhar', 'Barashalghar', '3532', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(557, 1, 'Davidhar', 'Davidhar', '3530', '2026-02-06 19:48:56', '2026-02-06 19:48:56');
INSERT INTO `thanas` (`id`, `district_id`, `name`, `postoffice`, `postcode`, `created_at`, `updated_at`) VALUES
(558, 1, 'Davidhar', 'Dhamtee', '3533', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(559, 1, 'Davidhar', 'Gangamandal', '3531', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(560, 1, 'Homna', 'Homna', '3546', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(561, 1, 'Laksam', 'Bipulasar', '3572', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(562, 1, 'Laksam', 'Laksam', '3570', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(563, 1, 'Laksam', 'Lakshamanpur', '3571', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(564, 1, 'Langalkot', 'Chhariabazar', '3582', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(565, 1, 'Langalkot', 'Dhalua', '3581', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(566, 1, 'Langalkot', 'Gunabati', '3583', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(567, 1, 'Langalkot', 'Langalkot', '3580', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(568, 1, 'Muradnagar', 'Bangra', '3543', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(569, 1, 'Muradnagar', 'Companyganj', '3542', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(570, 1, 'Muradnagar', 'Muradnagar', '3540', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(571, 1, 'Muradnagar', 'Pantibazar', '3545', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(572, 1, 'Muradnagar', 'Ramchandarpur', '3541', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(573, 1, 'Muradnagar', 'Sonakanda', '3544', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(574, 9, 'Chiringga', 'Badarkali', '4742', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(575, 9, 'Chiringga', 'Chiringga', '4740', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(576, 9, 'Chiringga', 'Chiringga S.O', '4741', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(577, 9, 'Chiringga', 'Malumghat', '4743', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(578, 9, 'Coxs Bazar Sadar', 'Coxs Bazar Sadar', '4700', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(579, 9, 'Coxs Bazar Sadar', 'Eidga', '4702', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(580, 9, 'Coxs Bazar Sadar', 'Zhilanja', '4701', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(581, 9, 'Gorakghat', 'Gorakghat', '4710', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(582, 9, 'Kutubdia', 'Kutubdia', '4720', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(583, 9, 'Ramu', 'Ramu', '4730', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(584, 9, 'Teknaf', 'Hnila', '4761', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(585, 9, 'Teknaf', 'St.Martin', '4762', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(586, 9, 'Teknaf', 'Teknaf', '4760', '2026-02-06 19:48:56', '2026-02-06 19:48:56'),
(587, 9, 'Ukhia', 'Ukhia', '4750', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(588, 2, 'Chhagalnaia', 'Chhagalnaia', '3910', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(589, 2, 'Chhagalnaia', 'Daraga Hat', '3912', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(590, 2, 'Chhagalnaia', 'Maharajganj', '3911', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(591, 2, 'Chhagalnaia', 'Puabashimulia', '3913', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(592, 2, 'Dagonbhuia', 'Chhilonia', '3922', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(593, 2, 'Dagonbhuia', 'Dagondhuia', '3920', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(594, 2, 'Dagonbhuia', 'Dudmukha', '3921', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(595, 2, 'Dagonbhuia', 'Rajapur', '3923', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(596, 2, 'Feni Sadar', 'Fazilpur', '3901', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(597, 2, 'Feni Sadar', 'Feni Sadar', '3900', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(598, 2, 'Feni Sadar', 'Laskarhat', '3903', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(599, 2, 'Feni Sadar', 'Sharshadie', '3902', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(600, 2, 'Pashurampur', 'Fulgazi', '3942', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(601, 2, 'Pashurampur', 'Munshirhat', '3943', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(602, 2, 'Pashurampur', 'Pashurampur', '3940', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(603, 2, 'Pashurampur', 'Shuarbazar', '3941', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(604, 2, 'Sonagazi', 'Ahmadpur', '3932', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(605, 2, 'Sonagazi', 'Kazirhat', '3933', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(606, 2, 'Sonagazi', 'Motiganj', '3931', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(607, 2, 'Sonagazi', 'Sonagazi', '3930', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(608, 10, 'Diginala', 'Diginala', '4420', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(609, 10, 'Khagrachari Sadar', 'Khagrachari Sadar', '4400', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(610, 10, 'Laxmichhari', 'Laxmichhari', '4470', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(611, 10, 'Mahalchhari', 'Mahalchhari', '4430', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(612, 10, 'Manikchhari', 'Manikchhari', '4460', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(613, 10, 'Matiranga', 'Matiranga', '4450', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(614, 10, 'Panchhari', 'Panchhari', '4410', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(615, 10, 'Ramghar Head Office', 'Ramghar Head Office', '4440', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(616, 7, 'Char Alexgander', 'Char Alexgander', '3730', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(617, 7, 'Char Alexgander', 'Hajirghat', '3731', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(618, 7, 'Char Alexgander', 'Ramgatirhat', '3732', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(619, 7, 'Lakshimpur Sadar', 'Amani Lakshimpur', '3709', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(620, 7, 'Lakshimpur Sadar', 'Bhabaniganj', '3702', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(621, 7, 'Lakshimpur Sadar', 'Chandraganj', '3708', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(622, 7, 'Lakshimpur Sadar', 'Choupalli', '3707', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(623, 7, 'Lakshimpur Sadar', 'Dalal Bazar', '3701', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(624, 7, 'Lakshimpur Sadar', 'Duttapara', '3706', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(625, 7, 'Lakshimpur Sadar', 'Keramatganj', '3704', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(626, 7, 'Lakshimpur Sadar', 'Lakshimpur Sadar', '3700', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(627, 7, 'Lakshimpur Sadar', 'Mandari', '3703', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(628, 7, 'Lakshimpur Sadar', 'Rupchara', '3705', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(629, 7, 'Ramganj', 'Alipur', '3721', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(630, 7, 'Ramganj', 'Dolta', '3725', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(631, 7, 'Ramganj', 'Kanchanpur', '3723', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(632, 7, 'Ramganj', 'Naagmud', '3724', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(633, 7, 'Ramganj', 'Panpara', '3722', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(634, 7, 'Ramganj', 'Ramganj', '3720', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(635, 7, 'Raypur', 'Bhuabari', '3714', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(636, 7, 'Raypur', 'Haydarganj', '3713', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(637, 7, 'Raypur', 'Nagerdighirpar', '3712', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(638, 7, 'Raypur', 'Rakhallia', '3711', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(639, 7, 'Raypur', 'Raypur', '3710', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(640, 5, 'Basurhat', 'Basur Hat', '3850', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(641, 5, 'Basurhat', 'Charhajari', '3851', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(642, 5, 'Begumganj', 'Alaiarpur', '3831', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(643, 5, 'Begumganj', 'Amisha Para', '3847', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(644, 5, 'Begumganj', 'Banglabazar', '3822', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(645, 5, 'Begumganj', 'Bazra', '3824', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(646, 5, 'Begumganj', 'Begumganj', '3820', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(647, 5, 'Begumganj', 'Bhabani Jibanpur', '3837', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(648, 5, 'Begumganj', 'Choumohani', '3821', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(649, 5, 'Begumganj', 'Dauti', '3843', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(650, 5, 'Begumganj', 'Durgapur', '3848', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(651, 5, 'Begumganj', 'Gopalpur', '3828', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(652, 5, 'Begumganj', 'Jamidar Hat', '3825', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(653, 5, 'Begumganj', 'Joyag', '3844', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(654, 5, 'Begumganj', 'Joynarayanpur', '3829', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(655, 5, 'Begumganj', 'Khalafat Bazar', '3833', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(656, 5, 'Begumganj', 'Khalishpur', '3842', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(657, 5, 'Begumganj', 'Maheshganj', '3838', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(658, 5, 'Begumganj', 'Mir Owarishpur', '3823', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(659, 5, 'Begumganj', 'Nadona', '3839', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(660, 5, 'Begumganj', 'Nandiapara', '3841', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(661, 5, 'Begumganj', 'Oachhekpur', '3835', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(662, 5, 'Begumganj', 'Rajganj', '3834', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(663, 5, 'Begumganj', 'Sonaimuri', '3827', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(664, 5, 'Begumganj', 'Tangirpar', '3832', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(665, 5, 'Begumganj', 'namer Hat', '3845', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(666, 5, 'Chatkhil', 'Bansa Bazar', '3879', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(667, 5, 'Chatkhil', 'Bodalcourt', '3873', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(668, 5, 'Chatkhil', 'Chatkhil', '3870', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(669, 5, 'Chatkhil', 'Dosh Gharia', '3878', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(670, 5, 'Chatkhil', 'Karihati', '3877', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(671, 5, 'Chatkhil', 'Khilpara', '3872', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(672, 5, 'Chatkhil', 'Palla', '3871', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(673, 5, 'Chatkhil', 'Rezzakpur', '3874', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(674, 5, 'Chatkhil', 'Sahapur', '3881', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(675, 5, 'Chatkhil', 'Sampara', '3882', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(676, 5, 'Chatkhil', 'Shingbahura', '3883', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(677, 5, 'Chatkhil', 'Solla', '3875', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(678, 5, 'Hatiya', 'Afazia', '3891', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(679, 5, 'Hatiya', 'Hatiya', '3890', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(680, 5, 'Hatiya', 'Tamoraddi', '3892', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(681, 5, 'Noakhali Sadar', 'Chaprashir Hat', '3811', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(682, 5, 'Noakhali Sadar', 'Char Jabbar', '3812', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(683, 5, 'Noakhali Sadar', 'Charam Tua', '3809', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(684, 5, 'Noakhali Sadar', 'Din Monir Hat', '3803', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(685, 5, 'Noakhali Sadar', 'Kabirhat', '3807', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(686, 5, 'Noakhali Sadar', 'Khalifar Hat', '3808', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(687, 5, 'Noakhali Sadar', 'Mriddarhat', '3806', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(688, 5, 'Noakhali Sadar', 'Noakhali College', '3801', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(689, 5, 'Noakhali Sadar', 'Noakhali Sadar', '3800', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(690, 5, 'Noakhali Sadar', 'Pak Kishoreganj', '3804', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(691, 5, 'Noakhali Sadar', 'Sonapur', '3802', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(692, 5, 'Senbag', 'Beezbag', '3862', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(693, 5, 'Senbag', 'Chatarpaia', '3864', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(694, 5, 'Senbag', 'Kallyandi', '3861', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(695, 5, 'Senbag', 'Kankirhat', '3863', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(696, 5, 'Senbag', 'Senbag', '3860', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(697, 5, 'Senbag', 'T.P. Lamua', '3865', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(698, 4, 'Barakal', 'Barakal', '4570', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(699, 4, 'Bilaichhari', 'Bilaichhari', '4550', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(700, 4, 'Jarachhari', 'Jarachhari', '4560', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(701, 4, 'Kalampati', 'Betbunia', '4511', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(702, 4, 'Kalampati', 'Kalampati', '4510', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(703, 4, 'kaptai', 'Chandraghona', '4531', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(704, 4, 'kaptai', 'Kaptai', '4530', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(705, 4, 'kaptai', 'Kaptai Nuton Bazar', '4533', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(706, 4, 'kaptai', 'Kaptai Project', '4532', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(707, 4, 'Longachh', 'Longachh', '4580', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(708, 4, 'Marishya', 'Marishya', '4590', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(709, 4, 'Naniachhar', 'Nanichhar', '4520', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(710, 4, 'Rajsthali', 'Rajsthali', '4540', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(711, 4, 'Rangamati Sadar', 'Rangamati Sadar', '4500', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(712, 28, 'Bagerhat Sadar', 'Bagerhat Sadar', '9300', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(713, 28, 'Bagerhat Sadar', 'P.C College', '9301', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(714, 28, 'Bagerhat Sadar', 'Rangdia', '9302', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(715, 28, 'Chalna Ankorage', 'Chalna Ankorage', '9350', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(716, 28, 'Chalna Ankorage', 'Mongla Port', '9351', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(717, 28, 'Chitalmari', 'Barabaria', '9361', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(718, 28, 'Chitalmari', 'Chitalmari', '9360', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(719, 28, 'Fakirhat', 'Bhanganpar Bazar', '9372', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(720, 28, 'Fakirhat', 'Fakirhat', '9370', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(721, 28, 'Fakirhat', 'Mansa', '9371', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(722, 28, 'Kachua UPO', 'Kachua', '9310', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(723, 28, 'Kachua UPO', 'Sonarkola', '9311', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(724, 28, 'Mollahat', 'Charkulia', '9383', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(725, 28, 'Mollahat', 'Dariala', '9382', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(726, 28, 'Mollahat', 'Kahalpur', '9381', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(727, 28, 'Mollahat', 'Mollahat', '9380', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(728, 28, 'Mollahat', 'Nagarkandi', '9384', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(729, 28, 'Mollahat', 'Pak Gangni', '9385', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(730, 28, 'Morelganj', 'Morelganj', '9320', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(731, 28, 'Morelganj', 'Sannasi Bazar', '9321', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(732, 28, 'Morelganj', 'Telisatee', '9322', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(733, 28, 'Rampal', 'Foylahat', '9341', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(734, 28, 'Rampal', 'Gourambha', '9343', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(735, 28, 'Rampal', 'Rampal', '9340', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(736, 28, 'Rampal', 'Sonatunia', '9342', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(737, 28, 'Rayenda', 'Rayenda', '9330', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(738, 24, 'Alamdanga', 'Alamdanga', '7210', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(739, 24, 'Alamdanga', 'Hardi', '7211', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(740, 24, 'Chuadanga Sadar', 'Chuadanga Sadar', '7200', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(741, 24, 'Chuadanga Sadar', 'Munshiganj', '7201', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(742, 24, 'Damurhuda', 'Andulbaria', '7222', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(743, 24, 'Damurhuda', 'Damurhuda', '7220', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(744, 24, 'Damurhuda', 'Darshana', '7221', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(745, 24, 'Doulatganj', 'Doulatganj', '7230', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(746, 20, 'Bagharpara', 'Bagharpara', '7470', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(747, 20, 'Bagharpara', 'Gouranagar', '7471', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(748, 20, 'Chaugachha', 'Chougachha', '7410', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(749, 20, 'Jessore Sadar', 'Basundia', '7406', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(750, 20, 'Jessore Sadar', 'Chanchra', '7402', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(751, 20, 'Jessore Sadar', 'Churamankathi', '7407', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(752, 20, 'Jessore Sadar', 'Jessore Airbach', '7404', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(753, 20, 'Jessore Sadar', 'Jessore canttonment', '7403', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(754, 20, 'Jessore Sadar', 'Jessore Sadar', '7400', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(755, 20, 'Jessore Sadar', 'Jessore Upa-Shahar', '7401', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(756, 20, 'Jessore Sadar', 'Rupdia', '7405', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(757, 20, 'Jhikargachha', 'Jhikargachha', '7420', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(758, 20, 'Keshabpur', 'Keshobpur', '7450', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(759, 20, 'Monirampur', 'Monirampur', '7440', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(760, 20, 'Noapara', 'Bhugilhat', '7462', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(761, 20, 'Noapara', 'Noapara', '7460', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(762, 20, 'Noapara', 'Rajghat', '7461', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(763, 20, 'Sarsa', 'Bag Achra', '7433', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(764, 20, 'Sarsa', 'Benapole', '7431', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(765, 20, 'Sarsa', 'Jadabpur', '7432', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(766, 20, 'Sarsa', 'Sarsa', '7430', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(767, 29, 'Harinakundu', 'Harinakundu', '7310', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(768, 29, 'Jinaidaha Sadar', 'Jinaidaha Cadet College', '7301', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(769, 29, 'Jinaidaha Sadar', 'Jinaidaha Sadar', '7300', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(770, 29, 'Kotchandpur', 'Kotchandpur', '7330', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(771, 29, 'Maheshpur', 'Maheshpur', '7340', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(772, 29, 'Naldanga', 'Hatbar Bazar', '7351', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(773, 29, 'Naldanga', 'Naldanga', '7350', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(774, 29, 'Shailakupa', 'Kumiradaha', '7321', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(775, 29, 'Shailakupa', 'Shailakupa', '7320', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(776, 27, 'Alaipur', 'Alaipur', '9240', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(777, 27, 'Alaipur', 'Belphulia', '9242', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(778, 27, 'Alaipur', 'Rupsha', '9241', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(779, 27, 'Batiaghat', 'Batiaghat', '9260', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(780, 27, 'Batiaghat', 'Surkalee', '9261', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(781, 27, 'Chalna Bazar', 'Bajua', '9272', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(782, 27, 'Chalna Bazar', 'Chalna Bazar', '9270', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(783, 27, 'Chalna Bazar', 'Dakup', '9271', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(784, 27, 'Chalna Bazar', 'Nalian', '9273', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(785, 27, 'Digalia', 'Chandni Mahal', '9221', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(786, 27, 'Digalia', 'Digalia', '9220', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(787, 27, 'Digalia', 'Gazirhat', '9224', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(788, 27, 'Digalia', 'Ghoshghati', '9223', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(789, 27, 'Digalia', 'Senhati', '9222', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(790, 27, 'Khulna Sadar', 'Atra Shilpa Area', '9207', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(791, 27, 'Khulna Sadar', 'BIT Khulna', '9203', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(792, 27, 'Khulna Sadar', 'Doulatpur', '9202', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(793, 27, 'Khulna Sadar', 'Jahanabad Canttonmen', '9205', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(794, 27, 'Khulna Sadar', 'Khula Sadar', '9100', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(795, 27, 'Khulna Sadar', 'Khulna G.P.O', '9000', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(796, 27, 'Khulna Sadar', 'Khulna Shipyard', '9201', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(797, 27, 'Khulna Sadar', 'Khulna University', '9208', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(798, 27, 'Khulna Sadar', 'Siramani', '9204', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(799, 27, 'Khulna Sadar', 'Sonali Jute Mills', '9206', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(800, 27, 'Madinabad', 'Amadee', '9291', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(801, 27, 'Madinabad', 'Madinabad', '9290', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(802, 27, 'Paikgachha', 'Chandkhali', '9284', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(803, 27, 'Paikgachha', 'Garaikhali', '9285', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(804, 27, 'Paikgachha', 'Godaipur', '9281', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(805, 27, 'Paikgachha', 'Kapilmoni', '9282', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(806, 27, 'Paikgachha', 'Katipara', '9283', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(807, 27, 'Paikgachha', 'Paikgachha', '9280', '2026-02-06 19:48:57', '2026-02-06 19:48:57'),
(808, 27, 'Phultala', 'Phultala', '9210', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(809, 27, 'Sajiara', 'Chuknagar', '9252', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(810, 27, 'Sajiara', 'Ghonabanda', '9251', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(811, 27, 'Sajiara', 'Sajiara', '9250', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(812, 27, 'Sajiara', 'Shahapur', '9253', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(813, 27, 'Terakhada', 'Pak Barasat', '9231', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(814, 27, 'Terakhada', 'Terakhada', '9230', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(815, 25, 'Bheramara', 'Allardarga', '7042', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(816, 25, 'Bheramara', 'Bheramara', '7040', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(817, 25, 'Bheramara', 'Ganges Bheramara', '7041', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(818, 25, 'Janipur', 'Janipur', '7020', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(819, 25, 'Janipur', 'Khoksa', '7021', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(820, 25, 'Kumarkhali', 'Kumarkhali', '7010', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(821, 25, 'Kumarkhali', 'Panti', '7011', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(822, 25, 'Kustia Sadar', 'Islami University', '7003', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(823, 25, 'Kustia Sadar', 'Jagati', '7002', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(824, 25, 'Kustia Sadar', 'Kushtia Mohini', '7001', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(825, 25, 'Kustia Sadar', 'Kustia Sadar', '7000', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(826, 25, 'Mirpur', 'Amla Sadarpur', '7032', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(827, 25, 'Mirpur', 'Mirpur', '7030', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(828, 25, 'Mirpur', 'Poradaha', '7031', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(829, 25, 'Rafayetpur', 'Khasmathurapur', '7052', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(830, 25, 'Rafayetpur', 'Rafayetpur', '7050', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(831, 25, 'Rafayetpur', 'Taragunia', '7051', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(832, 26, 'Arpara', 'Arpara', '7620', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(833, 26, 'Magura Sadar', 'Magura Sadar', '7600', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(834, 26, 'Mohammadpur', 'Binodpur', '7631', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(835, 26, 'Mohammadpur', 'Mohammadpur', '7630', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(836, 26, 'Mohammadpur', 'Nahata', '7632', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(837, 26, 'Shripur', 'Langalbadh', '7611', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(838, 26, 'Shripur', 'Nachol', '7612', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(839, 26, 'Shripur', 'Shripur', '7610', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(840, 22, 'Gangni', 'Gangni', '7110', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(841, 22, 'Meherpur Sadar', 'Amjhupi', '7101', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(842, 22, 'Meherpur Sadar', 'Amjhupi', '7152', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(843, 22, 'Meherpur Sadar', 'Meherpur Sadar', '7100', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(844, 22, 'Meherpur Sadar', 'Mujib Nagar Complex', '7102', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(845, 23, 'Kalia', 'Kalia', '7520', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(846, 23, 'Laxmipasha', 'Baradia', '7514', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(847, 23, 'Laxmipasha', 'Itna', '7512', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(848, 23, 'Laxmipasha', 'Laxmipasha', '7510', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(849, 23, 'Laxmipasha', 'Lohagora', '7511', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(850, 23, 'Laxmipasha', 'Naldi', '7513', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(851, 23, 'Mohajan', 'Mohajan', '7521', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(852, 23, 'Narail Sadar', 'Narail Sadar', '7500', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(853, 23, 'Narail Sadar', 'Ratanganj', '7501', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(854, 21, 'Ashashuni', 'Ashashuni', '9460', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(855, 21, 'Ashashuni', 'Baradal', '9461', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(856, 21, 'Debbhata', 'Debbhata', '9430', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(857, 21, 'Debbhata', 'Gurugram', '9431', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(858, 21, 'kalaroa', 'Chandanpur', '9415', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(859, 21, 'kalaroa', 'Hamidpur', '9413', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(860, 21, 'kalaroa', 'Jhaudanga', '9412', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(861, 21, 'kalaroa', 'kalaroa', '9410', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(862, 21, 'kalaroa', 'Khordo', '9414', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(863, 21, 'kalaroa', 'Murarikati', '9411', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(864, 21, 'Kaliganj UPO', 'Kaliganj UPO', '9440', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(865, 21, 'Kaliganj UPO', 'Nalta Mubaroknagar', '9441', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(866, 21, 'Kaliganj UPO', 'Ratanpur', '9442', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(867, 21, 'Nakipur', 'Buri Goalini', '9453', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(868, 21, 'Nakipur', 'Gabura', '9454', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(869, 21, 'Nakipur', 'Habinagar', '9455', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(870, 21, 'Nakipur', 'Nakipur', '9450', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(871, 21, 'Nakipur', 'Naobeki', '9452', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(872, 21, 'Nakipur', 'Noornagar', '9451', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(873, 21, 'Satkhira Sadar', 'Budhhat', '9403', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(874, 21, 'Satkhira Sadar', 'Gunakar kati', '9402', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(875, 21, 'Satkhira Sadar', 'Satkhira Islamia Acc', '9401', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(876, 21, 'Satkhira Sadar', 'Satkhira Sadar', '9400', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(877, 21, 'Taala', 'Patkelghata', '9421', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(878, 21, 'Taala', 'Taala', '9420', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(879, 38, 'Azmireeganj', 'Azmireeganj', '3360', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(880, 38, 'Bahubal', 'Bahubal', '3310', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(881, 38, 'Baniachang', 'Baniachang', '3350', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(882, 38, 'Baniachang', 'Jatrapasha', '3351', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(883, 38, 'Baniachang', 'Kadirganj', '3352', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(884, 38, 'Chunarughat', 'Chandpurbagan', '3321', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(885, 38, 'Chunarughat', 'Chunarughat', '3320', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(886, 38, 'Chunarughat', 'Narapati', '3322', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(887, 38, 'Hobiganj Sadar', 'Gopaya', '3302', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(888, 38, 'Hobiganj Sadar', 'Hobiganj Sadar', '3300', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(889, 38, 'Hobiganj Sadar', 'Shaestaganj', '3301', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(890, 38, 'Kalauk', 'Kalauk', '3340', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(891, 38, 'Kalauk', 'Lakhai', '3341', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(892, 38, 'Madhabpur', 'Itakhola', '3331', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(893, 38, 'Madhabpur', 'Madhabpur', '3330', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(894, 38, 'Madhabpur', 'Saihamnagar', '3333', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(895, 38, 'Madhabpur', 'Shahajibazar', '3332', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(896, 38, 'Nabiganj', 'Digalbak', '3373', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(897, 38, 'Nabiganj', 'Golduba', '3372', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(898, 38, 'Nabiganj', 'Goplarbazar', '3371', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(899, 38, 'Nabiganj', 'Inathganj', '3374', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(900, 38, 'Nabiganj', 'Nabiganj', '3370', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(901, 37, 'Baralekha', 'Baralekha', '3250', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(902, 37, 'Baralekha', 'Dhakkhinbag', '3252', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(903, 37, 'Baralekha', 'Juri', '3251', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(904, 37, 'Baralekha', 'Purbashahabajpur', '3253', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(905, 37, 'Kamalganj', 'Kamalganj', '3220', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(906, 37, 'Kamalganj', 'Keramatnaga', '3221', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(907, 37, 'Kamalganj', 'Munshibazar', '3224', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(908, 37, 'Kamalganj', 'Patrakhola', '3222', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(909, 37, 'Kamalganj', 'Shamsher Nagar', '3223', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(910, 37, 'Kulaura', 'Baramchal', '3237', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(911, 37, 'Kulaura', 'Kajaldhara', '3234', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(912, 37, 'Kulaura', 'Karimpur', '3235', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(913, 37, 'Kulaura', 'Kulaura', '3230', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(914, 37, 'Kulaura', 'Langla', '3232', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(915, 37, 'Kulaura', 'Prithimpasha', '3233', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(916, 37, 'Kulaura', 'Tillagaon', '3231', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(917, 37, 'Moulvibazar Sadar', 'Afrozganj', '3203', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(918, 37, 'Moulvibazar Sadar', 'Barakapan', '3201', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(919, 37, 'Moulvibazar Sadar', 'Monumukh', '3202', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(920, 37, 'Moulvibazar Sadar', 'Moulvibazar Sadar', '3200', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(921, 37, 'Rajnagar', 'Rajnagar', '3240', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(922, 37, 'Srimangal', 'Kalighat', '3212', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(923, 37, 'Srimangal', 'Khejurichhara', '3213', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(924, 37, 'Srimangal', 'Narain Chora', '3211', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(925, 37, 'Srimangal', 'Satgaon', '3214', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(926, 37, 'Srimangal', 'Srimangal', '3210', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(927, 39, 'Bishamsarpur', 'Bishamsapur', '3010', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(928, 39, 'Chhatak', 'Chhatak', '3080', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(929, 39, 'Chhatak', 'Chhatak Cement Facto', '3081', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(930, 39, 'Chhatak', 'Chhatak Paper Mills', '3082', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(931, 39, 'Chhatak', 'Chourangi Bazar', '3893', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(932, 39, 'Chhatak', 'Gabindaganj', '3083', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(933, 39, 'Chhatak', 'Gabindaganj Natun Ba', '3084', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(934, 39, 'Chhatak', 'Islamabad', '3088', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(935, 39, 'Chhatak', 'jahidpur', '3087', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(936, 39, 'Chhatak', 'Khurma', '3085', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(937, 39, 'Chhatak', 'Moinpur', '3086', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(938, 39, 'Dhirai Chandpur', 'Dhirai Chandpur', '3040', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(939, 39, 'Dhirai Chandpur', 'Jagdal', '3041', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(940, 39, 'Duara bazar', 'Duara bazar', '3070', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(941, 39, 'Ghungiar', 'Ghungiar', '3050', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(942, 39, 'Jagnnathpur', 'Atuajan', '3062', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(943, 39, 'Jagnnathpur', 'Hasan Fatemapur', '3063', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(944, 39, 'Jagnnathpur', 'Jagnnathpur', '3060', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(945, 39, 'Jagnnathpur', 'Rasulganj', '3064', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(946, 39, 'Jagnnathpur', 'Shiramsi', '3065', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(947, 39, 'Jagnnathpur', 'Syedpur', '3061', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(948, 39, 'Sachna', 'Sachna', '3020', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(949, 39, 'Sunamganj Sadar', 'Pagla', '3001', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(950, 39, 'Sunamganj Sadar', 'Patharia', '3002', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(951, 39, 'Sunamganj Sadar', 'Sunamganj Sadar', '3000', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(952, 39, 'Tahirpur', 'Tahirpur', '3030', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(953, 36, 'Balaganj', 'Balaganj', '3120', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(954, 36, 'Balaganj', 'Begumpur', '3125', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(955, 36, 'Balaganj', 'Brahman Shashon', '3122', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(956, 36, 'Balaganj', 'Gaharpur', '3128', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(957, 36, 'Balaganj', 'Goala Bazar', '3124', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(958, 36, 'Balaganj', 'Karua', '3121', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(959, 36, 'Balaganj', 'Kathal Khair', '3127', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(960, 36, 'Balaganj', 'Natun Bazar', '3129', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(961, 36, 'Balaganj', 'Omarpur', '3126', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(962, 36, 'Balaganj', 'Tajpur', '3123', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(963, 36, 'Bianibazar', 'Bianibazar', '3170', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(964, 36, 'Bianibazar', 'Churkai', '3175', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(965, 36, 'Bianibazar', 'jaldup', '3171', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(966, 36, 'Bianibazar', 'Kurar bazar', '3173', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(967, 36, 'Bianibazar', 'Mathiura', '3172', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(968, 36, 'Bianibazar', 'Salia bazar', '3174', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(969, 36, 'Bishwanath', 'Bishwanath', '3130', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(970, 36, 'Bishwanath', 'Dashghar', '3131', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(971, 36, 'Bishwanath', 'Deokalas', '3133', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(972, 36, 'Bishwanath', 'Doulathpur', '3132', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(973, 36, 'Bishwanath', 'Singer kanch', '3134', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(974, 36, 'Fenchuganj', 'Fenchuganj', '3116', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(975, 36, 'Fenchuganj', 'Fenchuganj SareKarkh', '3117', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(976, 36, 'Goainhat', 'Chiknagul', '3152', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(977, 36, 'Goainhat', 'Goainhat', '3150', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(978, 36, 'Goainhat', 'Jaflong', '3151', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(979, 36, 'Gopalganj', 'banigram', '3164', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(980, 36, 'Gopalganj', 'Chandanpur', '3165', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(981, 36, 'Gopalganj', 'Dakkhin Bhadashore', '3162', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(982, 36, 'Gopalganj', 'Dhaka Dakkhin', '3161', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(983, 36, 'Gopalganj', 'Gopalgannj', '3160', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(984, 36, 'Gopalganj', 'Ranaping', '3163', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(985, 36, 'Jaintapur', 'Jainthapur', '3156', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(986, 36, 'Jakiganj', 'Ichhamati', '3191', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(987, 36, 'Jakiganj', 'Jakiganj', '3190', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(988, 36, 'Kanaighat', 'Chatulbazar', '3181', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(989, 36, 'Kanaighat', 'Gachbari', '3183', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(990, 36, 'Kanaighat', 'Kanaighat', '3180', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(991, 36, 'Kanaighat', 'Manikganj', '3182', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(992, 36, 'Kompanyganj', 'Kompanyganj', '3140', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(993, 36, 'Sylhet Sadar', 'Birahimpur', '3106', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(994, 36, 'Sylhet Sadar', 'Jalalabad', '3107', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(995, 36, 'Sylhet Sadar', 'Jalalabad Cantoment', '3104', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(996, 36, 'Sylhet Sadar', 'Kadamtali', '3111', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(997, 36, 'Sylhet Sadar', 'Kamalbazer', '3112', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(998, 36, 'Sylhet Sadar', 'Khadimnagar', '3103', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(999, 36, 'Sylhet Sadar', 'Lalbazar', '3113', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1000, 36, 'Sylhet Sadar', 'Mogla', '3108', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1001, 36, 'Sylhet Sadar', 'Ranga Hajiganj', '3109', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1002, 36, 'Sylhet Sadar', 'Shahajalal Science &', '3114', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1003, 36, 'Sylhet Sadar', 'Silam', '3105', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1004, 36, 'Sylhet Sadar', 'Sylhe Sadar', '3100', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1005, 36, 'Sylhet Sadar', 'Sylhet Biman Bondar', '3102', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1006, 36, 'Sylhet Sadar', 'Sylhet Cadet Col', '3101', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1007, 35, 'Amtali', 'Amtali', '8710', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1008, 35, 'Bamna', 'Bamna', '8730', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1009, 35, 'Barguna Sadar', 'Barguna Sadar', '8700', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1010, 35, 'Barguna Sadar', 'Nali Bandar', '8701', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1011, 35, 'Betagi', 'Betagi', '8740', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1012, 35, 'Betagi', 'Darul Ulam', '8741', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1013, 35, 'Patharghata', 'Kakchira', '8721', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1014, 35, 'Patharghata', 'Patharghata', '8720', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1015, 33, 'Agailzhara', 'Agailzhara', '8240', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1016, 33, 'Agailzhara', 'Gaila', '8241', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1017, 33, 'Agailzhara', 'Paisarhat', '8242', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1018, 33, 'Babuganj', 'Babuganj', '8210', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1019, 33, 'Babuganj', '33 Cadet', '8216', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1020, 33, 'Babuganj', 'Chandpasha', '8212', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1021, 33, 'Babuganj', 'Madhabpasha', '8213', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1022, 33, 'Babuganj', 'Nizamuddin College', '8215', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1023, 33, 'Babuganj', 'Rahamatpur', '8211', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1024, 33, 'Babuganj', 'Thakur Mallik', '8214', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1025, 33, 'Barajalia', 'Barajalia', '8260', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1026, 33, 'Barajalia', 'Osman Manjil', '8261', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1027, 33, 'Barishal Sadar', 'Barishal Sadar', '8200', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1028, 33, 'Barishal Sadar', 'Bukhainagar', '8201', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1029, 33, 'Barishal Sadar', 'Jaguarhat', '8206', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1030, 33, 'Barishal Sadar', 'Kashipur', '8205', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1031, 33, 'Barishal Sadar', 'Patang', '8204', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1032, 33, 'Barishal Sadar', 'Saheberhat', '8202', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1033, 33, 'Barishal Sadar', 'Sugandia', '8203', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1034, 33, 'Gouranadi', 'Batajor', '8233', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1035, 33, 'Gouranadi', 'Gouranadi', '8230', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1036, 33, 'Gouranadi', 'Kashemabad', '8232', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1037, 33, 'Gouranadi', 'Tarki Bandar', '8231', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1038, 33, 'Mahendiganj', 'Langutia', '8274', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1039, 33, 'Mahendiganj', 'Laskarpur', '8271', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1040, 33, 'Mahendiganj', 'Mahendiganj', '8270', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1041, 33, 'Mahendiganj', 'Nalgora', '8273', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1042, 33, 'Mahendiganj', 'Ulania', '8272', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1043, 33, 'Muladi', 'Charkalekhan', '8252', '2026-02-06 19:48:58', '2026-02-06 19:48:58'),
(1044, 33, 'Muladi', 'Kazirchar', '8251', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1045, 33, 'Muladi', 'Muladi', '8250', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1046, 33, 'Sahebganj', 'Charamandi', '8281', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1047, 33, 'Sahebganj', 'kalaskati', '8284', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1048, 33, 'Sahebganj', 'Padri Shibpur', '8282', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1049, 33, 'Sahebganj', 'Sahebganj', '8280', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1050, 33, 'Sahebganj', 'Shialguni', '8283', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1051, 33, 'Uzirpur', 'Dakuarhat', '8223', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1052, 33, 'Uzirpur', 'Dhamura', '8221', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1053, 33, 'Uzirpur', 'Jugirkanda', '8222', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1054, 33, 'Uzirpur', 'Shikarpur', '8224', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1055, 33, 'Uzirpur', 'Uzirpur', '8220', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1056, 34, 'Bhola Sadar', 'Bhola Sadar', '8300', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1057, 34, 'Bhola Sadar', 'Joynagar', '8301', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1058, 34, 'Borhanuddin UPO', 'Borhanuddin UPO', '8320', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1059, 34, 'Borhanuddin UPO', 'Mirzakalu', '8321', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1060, 34, 'Charfashion', 'Charfashion', '8340', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1061, 34, 'Charfashion', 'Dularhat', '8341', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1062, 34, 'Charfashion', 'Keramatganj', '8342', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1063, 34, 'Doulatkhan', 'Doulatkhan', '8310', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1064, 34, 'Doulatkhan', 'Hajipur', '8311', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1065, 34, 'Hajirhat', 'Hajirhat', '8360', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1066, 34, 'Hatshoshiganj', 'Hatshoshiganj', '8350', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1067, 34, 'Lalmohan UPO', 'Daurihat', '8331', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1068, 34, 'Lalmohan UPO', 'Gazaria', '8332', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1069, 34, 'Lalmohan UPO', 'Lalmohan UPO', '8330', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1070, 30, 'Jhalokathi Sadar', 'Baukathi', '8402', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1071, 30, 'Jhalokathi Sadar', 'Gabha', '8403', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1072, 30, 'Jhalokathi Sadar', 'Jhalokathi Sadar', '8400', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1073, 30, 'Jhalokathi Sadar', 'Nabagram', '8401', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1074, 30, 'Jhalokathi Sadar', 'Shekherhat', '8404', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1075, 30, 'Kathalia', 'Amua', '8431', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1076, 30, 'Kathalia', 'Kathalia', '8430', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1077, 30, 'Kathalia', 'Niamatee', '8432', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1078, 30, 'Kathalia', 'Shoulajalia', '8433', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1079, 30, 'Nalchhiti', 'Beerkathi', '8421', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1080, 30, 'Nalchhiti', 'Nalchhiti', '8420', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1081, 30, 'Rajapur', 'Rajapur', '8410', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1082, 31, 'Bauphal', 'Bagabandar', '8621', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1083, 31, 'Bauphal', 'Bauphal', '8620', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1084, 31, 'Bauphal', 'Birpasha', '8622', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1085, 31, 'Bauphal', 'Kalaia', '8624', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1086, 31, 'Bauphal', 'Kalishari', '8623', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1087, 31, 'Dashmina', 'Dashmina', '8630', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1088, 31, 'Galachipa', 'Galachipa', '8640', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1089, 31, 'Galachipa', 'Gazipur Bandar', '8641', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1090, 31, 'Khepupara', 'Khepupara', '8650', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1091, 31, 'Khepupara', 'Mahipur', '8651', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1092, 31, 'Patuakhali Sadar', 'Dumkee', '8602', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1093, 31, 'Patuakhali Sadar', 'Moukaran', '8601', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1094, 31, 'Patuakhali Sadar', 'Patuakhali Sadar', '8600', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1095, 31, 'Patuakhali Sadar', 'Rahimabad', '8603', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1096, 31, 'Subidkhali', 'Subidkhali', '8610', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1097, 32, 'Banaripara', 'Banaripara', '8530', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1098, 32, 'Banaripara', 'Chakhar', '8531', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1099, 32, 'Bhandaria', 'Bhandaria', '8550', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1100, 32, 'Bhandaria', 'Dhaoa', '8552', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1101, 32, 'Bhandaria', 'Kanudashkathi', '8551', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1102, 32, 'kaukhali', 'Jolagati', '8513', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1103, 32, 'kaukhali', 'Joykul', '8512', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1104, 32, 'kaukhali', 'Kaukhali', '8510', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1105, 32, 'kaukhali', 'Keundia', '8511', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1106, 32, 'Mathbaria', 'Betmor Natun Hat', '8565', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1107, 32, 'Mathbaria', 'Gulishakhali', '8563', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1108, 32, 'Mathbaria', 'Halta', '8562', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1109, 32, 'Mathbaria', 'Mathbaria', '8560', '2026-02-06 19:48:59', '2026-02-06 19:48:59');
INSERT INTO `thanas` (`id`, `district_id`, `name`, `postoffice`, `postcode`, `created_at`, `updated_at`) VALUES
(1110, 32, 'Mathbaria', 'Shilarganj', '8566', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1111, 32, 'Mathbaria', 'Tiarkhali', '8564', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1112, 32, 'Mathbaria', 'Tushkhali', '8561', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1113, 32, 'Nazirpur', 'Nazirpur', '8540', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1114, 32, 'Nazirpur', 'Sriramkathi', '8541', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1115, 32, 'Pirojpur Sadar', 'Hularhat', '8501', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1116, 32, 'Pirojpur Sadar', 'Parerhat', '8502', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1117, 32, 'Pirojpur Sadar', 'Pirojpur Sadar', '8500', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1118, 32, 'Swarupkathi', 'Darus Sunnat', '8521', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1119, 32, 'Swarupkathi', 'Jalabari', '8523', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1120, 32, 'Swarupkathi', 'Kaurikhara', '8522', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1121, 32, 'Swarupkathi', 'Swarupkathi', '8520', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1122, 14, 'Alamdighi', 'Adamdighi', '5890', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1123, 14, 'Alamdighi', 'Nasharatpur', '5892', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1124, 14, 'Alamdighi', 'Santahar', '5891', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1125, 14, 'Bogra Sadar', 'Bogra Canttonment', '5801', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1126, 14, 'Bogra Sadar', 'Bogra Sadar', '5800', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1127, 14, 'Dhunat', 'Dhunat', '5850', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1128, 14, 'Dhunat', 'Gosaibari', '5851', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1129, 14, 'Dupchachia', 'Dupchachia', '5880', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1130, 14, 'Dupchachia', 'Talora', '5881', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1131, 14, 'Gabtoli', 'Gabtoli', '5820', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1132, 14, 'Gabtoli', 'Sukhanpukur', '5821', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1133, 14, 'Kahalu', 'Kahalu', '5870', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1134, 14, 'Nandigram', 'Nandigram', '5860', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1135, 14, 'Sariakandi', 'Chandan Baisha', '5831', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1136, 14, 'Sariakandi', 'Sariakandi', '5830', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1137, 14, 'Sherpur', 'Chandaikona', '5841', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1138, 14, 'Sherpur', 'Palli Unnyan Accadem', '5842', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1139, 14, 'Sherpur', 'Sherpur', '5840', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1140, 14, 'Shibganj', 'Shibganj', '5810', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1141, 14, 'Sonatola', 'Sonatola', '5826', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1142, 18, 'Bholahat', 'Bholahat', '6330', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1143, 18, 'Chapinawabganj Sadar', 'Amnura', '6303', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1144, 18, 'Chapinawabganj Sadar', 'Chapinawbganj Sadar', '6300', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1145, 18, 'Chapinawabganj Sadar', 'Rajarampur', '6301', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1146, 18, 'Chapinawabganj Sadar', 'Ramchandrapur', '6302', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1147, 18, 'Nachol', 'Mandumala', '6311', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1148, 18, 'Nachol', 'Nachol', '6310', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1149, 18, 'Rohanpur', 'Gomashtapur', '6321', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1150, 18, 'Rohanpur', 'Rohanpur', '6320', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1151, 18, 'Shibganj U.P.O', 'Kansart', '6341', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1152, 18, 'Shibganj U.P.O', 'Manaksha', '6342', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1153, 18, 'Shibganj U.P.O', 'Shibganj U.P.O', '6340', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1154, 17, 'Akkelpur', 'Akklepur', '5940', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1155, 17, 'Akkelpur', 'jamalganj', '5941', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1156, 17, 'Akkelpur', 'Tilakpur', '5942', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1157, 17, 'Joypurhat Sadar', 'Joypurhat Sadar', '5900', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1158, 17, 'kalai', 'kalai', '5930', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1159, 17, 'Khetlal', 'Khetlal', '5920', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1160, 17, 'panchbibi', 'Panchbibi', '5910', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1161, 19, 'Ahsanganj', 'Ahsanganj', '6596', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1162, 19, 'Ahsanganj', 'Bandai', '6597', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1163, 19, 'Badalgachhi', 'Badalgachhi', '6570', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1164, 19, 'Dhamuirhat', 'Dhamuirhat', '6580', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1165, 19, 'Mahadebpur', 'Mahadebpur', '6530', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1166, 19, 'Naogaon Sadar', 'Naogaon Sadar', '6500', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1167, 19, 'Niamatpur', 'Niamatpur', '6520', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1168, 19, 'Nitpur', 'Nitpur', '6550', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1169, 19, 'Nitpur', 'Panguria', '6552', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1170, 19, 'Nitpur', 'Porsa', '6551', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1171, 19, 'Patnitala', 'Patnitala', '6540', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1172, 19, 'Prasadpur', 'Balihar', '6512', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1173, 19, 'Prasadpur', 'Manda', '6511', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1174, 19, 'Prasadpur', 'Prasadpur', '6510', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1175, 19, 'Raninagar', 'Kashimpur', '6591', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1176, 19, 'Raninagar', 'Raninagar', '6590', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1177, 19, 'Sapahar', 'Moduhil', '6561', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1178, 19, 'Sapahar', 'Sapahar', '6560', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1179, 16, 'Gopalpur UPO', 'Abdulpur', '6422', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1180, 16, 'Gopalpur UPO', 'Gopalpur U.P.O', '6420', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1181, 16, 'Gopalpur UPO', 'Lalpur S.O', '6421', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1182, 16, 'Harua', 'Baraigram', '6432', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1183, 16, 'Harua', 'Dayarampur', '6431', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1184, 16, 'Harua', 'Harua', '6430', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1185, 16, 'Hatgurudaspur', 'Hatgurudaspur', '6440', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1186, 16, 'Laxman', 'Laxman', '6410', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1187, 16, 'Natore Sadar', 'Baiddyabal Gharia', '6402', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1188, 16, 'Natore Sadar', 'Digapatia', '6401', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1189, 16, 'Natore Sadar', 'Madhnagar', '6403', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1190, 16, 'Natore Sadar', 'Natore Sadar', '6400', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1191, 16, 'Singra', 'Singra', '6450', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1192, 13, 'Banwarinagar', 'Banwarinagar', '6650', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1193, 13, 'Bera', 'Bera', '6680', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1194, 13, 'Bera', 'Kashinathpur', '6682', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1195, 13, 'Bera', 'Nakalia', '6681', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1196, 13, 'Bera', 'Puran Bharenga', '6683', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1197, 13, 'Bhangura', 'Bhangura', '6640', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1198, 13, 'Chatmohar', 'Chatmohar', '6630', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1199, 13, 'Debottar', 'Debottar', '6610', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1200, 13, 'Ishwardi', 'Dhapari', '6621', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1201, 13, 'Ishwardi', 'Ishwardi', '6620', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1202, 13, 'Ishwardi', 'Pakshi', '6622', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1203, 13, 'Ishwardi', 'Rajapur', '6623', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1204, 13, 'Pabna Sadar', 'Hamayetpur', '6602', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1205, 13, 'Pabna Sadar', 'Kaliko Cotton Mills', '6601', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1206, 13, 'Pabna Sadar', 'Pabna Sadar', '6600', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1207, 13, 'Sathia', 'Sathia', '6670', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1208, 13, 'Sujanagar', 'Sagarkandi', '6661', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1209, 13, 'Sujanagar', 'Sujanagar', '6660', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1210, 15, 'Bagha', 'Arani', '6281', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1211, 15, 'Bagha', 'Bagha', '6280', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1212, 15, 'Bhabaniganj', 'Bhabaniganj', '6250', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1213, 15, 'Bhabaniganj', 'Taharpur', '6251', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1214, 15, 'Charghat', 'Charghat', '6270', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1215, 15, 'Charghat', 'Sarda', '6271', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1216, 15, 'Durgapur', 'Durgapur', '6240', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1217, 15, 'Godagari', 'Godagari', '6290', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1218, 15, 'Godagari', 'Premtoli', '6291', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1219, 15, 'Khod Mohanpur', 'Khodmohanpur', '6220', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1220, 15, 'Lalitganj', 'Lalitganj', '6210', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1221, 15, 'Lalitganj', 'Rajshahi Sugar Mills', '6211', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1222, 15, 'Lalitganj', 'Shyampur', '6212', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1223, 15, 'Putia', 'Putia', '6260', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1224, 15, 'Rajshahi Sadar', 'Binodpur Bazar', '6206', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1225, 15, 'Rajshahi Sadar', 'Ghuramara', '6100', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1226, 15, 'Rajshahi Sadar', 'Kazla', '6204', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1227, 15, 'Rajshahi Sadar', 'Rajshahi Canttonment', '6202', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1228, 15, 'Rajshahi Sadar', 'Rajshahi Court', '6201', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1229, 15, 'Rajshahi Sadar', 'Rajshahi Sadar', '6000', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1230, 15, 'Rajshahi Sadar', 'Rajshahi University', '6205', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1231, 15, 'Rajshahi Sadar', 'Sapura', '6203', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1232, 15, 'Tanor', 'Tanor', '6230', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1233, 12, 'Baiddya Jam Toil', 'Baiddya Jam Toil', '6730', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1234, 12, 'Belkuchi', 'Belkuchi', '6740', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1235, 12, 'Belkuchi', 'Enayetpur', '6751', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1236, 12, 'Belkuchi', 'Rajapur', '6742', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1237, 54, 'Bangla Hili', 'Bangla Hili', '5270', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1238, 54, 'Biral', 'Biral', '5210', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1239, 54, 'Birampur', 'Birampur', '5266', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1240, 54, 'Birganj', 'Birganj', '5220', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1241, 54, 'Chrirbandar', 'Chrirbandar', '5240', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1242, 54, 'Chrirbandar', 'Ranirbandar', '5241', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1243, 54, 'Dinajpur Sadar', 'Dinajpur Rajbari', '5201', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1244, 54, 'Dinajpur Sadar', 'Dinajpur Sadar', '5200', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1245, 54, 'Khansama', 'Khansama', '5230', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1246, 54, 'Khansama', 'Pakarhat', '5231', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1247, 54, 'Maharajganj', 'Maharajganj', '5226', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1248, 54, 'Nababganj', 'Daudpur', '5281', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1249, 54, 'Nababganj', 'Gopalpur', '5282', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1250, 54, 'Nababganj', 'Nababganj', '5280', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1251, 54, 'Osmanpur', 'Ghoraghat', '5291', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1252, 54, 'Osmanpur', 'Osmanpur', '5290', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1253, 54, 'Parbatipur', 'Parbatipur', '5250', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1254, 54, 'Phulbari', 'Phulbari', '5260', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1255, 54, 'Setabganj', 'Setabganj', '5216', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1256, 57, 'Bonarpara', 'Bonarpara', '5750', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1257, 57, 'Bonarpara', 'saghata', '5751', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1258, 57, 'Gaibandha Sadar', 'Gaibandha Sadar', '5700', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1259, 57, 'Gobindaganj', 'Gobindhaganj', '5740', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1260, 57, 'Gobindaganj', 'Mahimaganj', '5741', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1261, 57, 'Palashbari', 'Palashbari', '5730', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1262, 57, 'Phulchhari', 'Bharatkhali', '5761', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1263, 57, 'Phulchhari', 'Phulchhari', '5760', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1264, 57, 'Saadullapur', 'Naldanga', '5711', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1265, 57, 'Saadullapur', 'Saadullapur', '5710', '2026-02-06 19:48:59', '2026-02-06 19:48:59'),
(1266, 57, 'Sundarganj', 'Bamandanga', '5721', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1267, 57, 'Sundarganj', 'Sundarganj', '5720', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1268, 60, 'Bhurungamari', 'Bhurungamari', '5670', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1269, 60, 'Chilmari', 'Chilmari', '5630', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1270, 60, 'Chilmari', 'Jorgachh', '5631', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1271, 60, 'Kurigram Sadar', 'Kurigram Sadar', '5600', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1272, 60, 'Kurigram Sadar', 'Pandul', '5601', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1273, 60, 'Kurigram Sadar', 'Phulbari', '5680', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1274, 60, 'Nageshwar', 'Nageshwar', '5660', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1275, 60, 'Rajarhat', 'Nazimkhan', '5611', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1276, 60, 'Rajarhat', 'Rajarhat', '5610', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1277, 60, 'Rajibpur', 'Rajibpur', '5650', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1278, 60, 'Roumari', 'Roumari', '5640', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1279, 60, 'Ulipur', 'Bazarhat', '5621', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1280, 60, 'Ulipur', 'Ulipur', '5620', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1281, 55, 'Aditmari', 'Aditmari', '5510', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1282, 55, 'Hatibandha', 'Hatibandha', '5530', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1283, 55, 'Lalmonirhat Sadar', 'Kulaghat SO', '5502', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1284, 55, 'Lalmonirhat Sadar', 'Lalmonirhat Sadar', '5500', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1285, 55, 'Lalmonirhat Sadar', 'Moghalhat', '5501', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1286, 55, 'Patgram', 'Baura', '5541', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1287, 55, 'Patgram', 'Burimari', '5542', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1288, 55, 'Patgram', 'Patgram', '5540', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1289, 55, 'Tushbhandar', 'Tushbhandar', '5520', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1290, 56, 'Dimla', 'Dimla', '5350', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1291, 56, 'Dimla', 'Ghaga Kharibari', '5351', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1292, 56, 'Domar', 'Chilahati', '5341', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1293, 56, 'Domar', 'Domar', '5340', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1294, 56, 'Jaldhaka', 'Jaldhaka', '5330', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1295, 56, 'Kishoriganj', 'Kishoriganj', '5320', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1296, 56, 'Nilphamari Sadar', 'Nilphamari Sadar', '5300', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1297, 56, 'Nilphamari Sadar', 'Nilphamari Sugar Mil', '5301', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1298, 56, 'Syedpur', 'Syedpur', '5310', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1299, 56, 'Syedpur', 'Syedpur Upashahar', '5311', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1300, 53, 'Boda', 'Boda', '5010', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1301, 53, 'Chotto Dab', 'Chotto Dab', '5040', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1302, 53, 'Chotto Dab', 'Mirjapur', '5041', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1303, 53, 'Dabiganj', 'Dabiganj', '5020', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1304, 53, 'Panchagra Sadar', 'Panchagar Sadar', '5000', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1305, 53, 'Tetulia', 'Tetulia', '5030', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1306, 59, 'Badarganj', 'Badarganj', '5430', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1307, 59, 'Badarganj', 'Shyampur', '5431', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1308, 59, 'Gangachara', 'Gangachara', '5410', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1309, 59, 'Kaunia', 'Haragachh', '5441', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1310, 59, 'Kaunia', 'Kaunia', '5440', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1311, 59, 'Mithapukur', 'Mithapukur', '5460', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1312, 59, 'Pirgachha', 'Pirgachha', '5450', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1313, 59, 'Rangpur Sadar', 'Alamnagar', '5402', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1314, 59, 'Rangpur Sadar', 'Mahiganj', '5403', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1315, 59, 'Rangpur Sadar', 'Rangpur Cadet Colleg', '5404', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1316, 59, 'Rangpur Sadar', 'Rangpur Carmiecal Col', '5405', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1317, 59, 'Rangpur Sadar', 'Rangpur Sadar', '5400', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1318, 59, 'Rangpur Sadar', 'Rangpur Upa-Shahar', '5401', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1319, 59, 'Taraganj', 'Taraganj', '5420', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1320, 58, 'Baliadangi', 'Baliadangi', '5140', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1321, 58, 'Baliadangi', 'Lahiri', '5141', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1322, 58, 'Jibanpur', 'Jibanpur', '5130', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1323, 58, 'Pirganj', 'Pirganj', '5110', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1324, 58, 'Pirganj', 'Pirganj', '5470', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1325, 58, 'Rani Sankail', 'Nekmarad', '5121', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1326, 58, 'Rani Sankail', 'Rani Sankail', '5120', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1327, 58, 'Thakurgaon Sadar', 'Ruhia', '5103', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1328, 58, 'Thakurgaon Sadar', 'Shibganj', '5102', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1329, 58, 'Thakurgaon Sadar', 'Thakurgaon Road', '5101', '2026-02-06 19:49:00', '2026-02-06 19:49:00'),
(1330, 58, 'Thakurgaon Sadar', 'Thakurgaon Sadar', '5100', '2026-02-06 19:49:00', '2026-02-06 19:49:00');

-- --------------------------------------------------------

--
-- Table structure for table `tickets`
--

CREATE TABLE `tickets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `event_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `distance_id` bigint(20) UNSIGNED NOT NULL,
  `price` decimal(15,2) NOT NULL DEFAULT 0.00,
  `discount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `slug` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tickets`
--

INSERT INTO `tickets` (`id`, `company_id`, `event_id`, `category_id`, `distance_id`, `price`, `discount`, `slug`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 4, 4, 3, 1, 10.50, 0.50, '4-3-1-1770541141-7629', 1, '2026-02-08 08:59:02', '2026-02-08 08:59:02', NULL),
(3, 4, 4, 3, 1, 10.50, 0.50, '4-3-1-1770541234-3171', 1, '2026-02-08 09:00:34', '2026-02-08 09:00:34', NULL),
(4, 4, 4, 3, 1, 10.50, 0.50, '4-3-1-1770541235-5649', 1, '2026-02-08 09:00:35', '2026-02-08 09:00:35', NULL),
(6, 4, 2, 3, 1, 10.50, 0.50, 'ticket-1770549504Z5FZunp1aacYpRVFXtv2', 1, '2026-02-08 11:18:24', '2026-02-08 11:18:37', NULL);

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
  `district` varchar(255) DEFAULT NULL,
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
(1, 1, 'super admin', 1, 'super_admin', '0124578451', 'test@example.com', NULL, '$2y$12$ObLosnYiRYC1MH7H9Fl3YeFuuHq2VSCHqnOVwdRbUzkZO8qV8c7ua', 'test@example.com', 'Dhaka', NULL, 'inactive', NULL, 'L9p2VdIeRdQxDO71to7dkQhudyUsjQgCSIWzfwLSecbw7NlsDYwe527XzAna', '2026-02-06 19:48:54', '2026-02-06 19:48:54'),
(2, 2, 'Mi Shatil', 1, 'super_admin', '01711958845', 'mishatil@gmail.com', NULL, '$2y$12$tWXkFVlarJDslJ7HUl.D8eOpzRPVrpZPRRXsXgL0WBJcKyEPwFK46', 'Kalabagan, Dhaka', 'Dhaka', 'assets/upload/user/Mi Shatil1770434765-3558653.jpg', 'active', NULL, NULL, '2026-02-07 03:26:05', '2026-02-07 03:26:28'),
(3, 3, 'Velocity', 1, 'super_admin', '01778451266', 'velocity@gmail.com', NULL, '$2y$12$tWXkFVlarJDslJ7HUl.D8eOpzRPVrpZPRRXsXgL0WBJcKyEPwFK46', 'Kalabagan, Dhaka', NULL, NULL, 'inactive', NULL, NULL, '2026-02-07 10:51:36', '2026-02-07 10:51:36'),
(4, 4, 'Dhaka Run', 1, 'super_admin', '01339410531', 'dhakarun@gmail.com', NULL, '$2y$12$ON/yzKMRpAqBkX3wqt9D4O1FOh1BzeRbbu9JC6B6E3XmtmtTDzHim', 'Sonir AKhra, Jatrabari', NULL, NULL, 'inactive', NULL, 'NS4TLViYVuVP0lXjPLQZjoU6eOtJfvENZVKgFTY4OsVkdLWrWGSrOsmThUKW', '2026-02-07 10:58:29', '2026-02-07 10:58:29');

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
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `admin_password_reset_tokens`
--
ALTER TABLE `admin_password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `admin_sessions`
--
ALTER TABLE `admin_sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `admin_sessions_admin_user_id_index` (`admin_user_id`),
  ADD KEY `admin_sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `admin_users`
--
ALTER TABLE `admin_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admin_users_phone_unique` (`phone`),
  ADD UNIQUE KEY `admin_users_email_unique` (`email`),
  ADD KEY `admin_users_admin_id_index` (`admin_id`),
  ADD KEY `admin_users_role_id_index` (`role_id`),
  ADD KEY `admin_users_role_name_index` (`role_name`);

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
  ADD KEY `blogs_company_id_foreign` (`company_id`),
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
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_name_unique` (`name`),
  ADD UNIQUE KEY `categories_slug_unique` (`slug`),
  ADD KEY `categories_company_id_foreign` (`company_id`);

--
-- Indexes for table `companies`
--
ALTER TABLE `companies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `contacts_company_id_foreign` (`company_id`);

--
-- Indexes for table `coupons`
--
ALTER TABLE `coupons`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `coupons_name_unique` (`name`),
  ADD UNIQUE KEY `coupons_code_unique` (`code`),
  ADD UNIQUE KEY `coupons_slug_unique` (`slug`),
  ADD KEY `coupons_company_id_foreign` (`company_id`);

--
-- Indexes for table `distances`
--
ALTER TABLE `distances`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `distances_slug_unique` (`slug`),
  ADD KEY `distances_company_id_foreign` (`company_id`);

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
  ADD KEY `events_company_id_foreign` (`company_id`),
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
  ADD KEY `orders_company_id_foreign` (`company_id`),
  ADD KEY `orders_event_id_foreign` (`event_id`),
  ADD KEY `orders_ticket_id_foreign` (`ticket_id`),
  ADD KEY `orders_coupon_id_foreign` (`coupon_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `payments_trnx_id_unique` (`trnx_id`),
  ADD UNIQUE KEY `payments_slug_unique` (`slug`),
  ADD KEY `payments_order_id_foreign` (`order_id`);

--
-- Indexes for table `payment_infos`
--
ALTER TABLE `payment_infos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `payment_infos_slug_unique` (`slug`),
  ADD KEY `payment_infos_payment_id_foreign` (`payment_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_unique` (`name`);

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
-- Indexes for table `social_media`
--
ALTER TABLE `social_media`
  ADD PRIMARY KEY (`id`),
  ADD KEY `social_media_created_by_foreign` (`created_by`),
  ADD KEY `social_media_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `teams`
--
ALTER TABLE `teams`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `teams_phone_unique` (`phone`),
  ADD UNIQUE KEY `teams_email_unique` (`email`),
  ADD KEY `teams_company_id_foreign` (`company_id`),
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
-- Indexes for table `thanas`
--
ALTER TABLE `thanas`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tickets`
--
ALTER TABLE `tickets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tickets_slug_unique` (`slug`),
  ADD KEY `tickets_company_id_foreign` (`company_id`),
  ADD KEY `tickets_event_id_foreign` (`event_id`),
  ADD KEY `tickets_category_id_foreign` (`category_id`),
  ADD KEY `tickets_distance_id_foreign` (`distance_id`);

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
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `admin_users`
--
ALTER TABLE `admin_users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `banners`
--
ALTER TABLE `banners`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `companies`
--
ALTER TABLE `companies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `coupons`
--
ALTER TABLE `coupons`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `distances`
--
ALTER TABLE `distances`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `districts`
--
ALTER TABLE `districts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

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
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `payment_infos`
--
ALTER TABLE `payment_infos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `social_media`
--
ALTER TABLE `social_media`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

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
-- AUTO_INCREMENT for table `thanas`
--
ALTER TABLE `thanas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1331;

--
-- AUTO_INCREMENT for table `tickets`
--
ALTER TABLE `tickets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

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
  ADD CONSTRAINT `blogs_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `blogs_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `blogs_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `categories_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `contacts`
--
ALTER TABLE `contacts`
  ADD CONSTRAINT `contacts_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `coupons`
--
ALTER TABLE `coupons`
  ADD CONSTRAINT `coupons_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `distances`
--
ALTER TABLE `distances`
  ADD CONSTRAINT `distances_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `events`
--
ALTER TABLE `events`
  ADD CONSTRAINT `events_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `events_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `events_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `orders_coupon_id_foreign` FOREIGN KEY (`coupon_id`) REFERENCES `coupons` (`id`),
  ADD CONSTRAINT `orders_event_id_foreign` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`),
  ADD CONSTRAINT `orders_ticket_id_foreign` FOREIGN KEY (`ticket_id`) REFERENCES `tickets` (`id`);

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payment_infos`
--
ALTER TABLE `payment_infos`
  ADD CONSTRAINT `payment_infos_payment_id_foreign` FOREIGN KEY (`payment_id`) REFERENCES `payments` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `settings`
--
ALTER TABLE `settings`
  ADD CONSTRAINT `settings_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `settings_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `social_media`
--
ALTER TABLE `social_media`
  ADD CONSTRAINT `social_media_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `social_media_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `teams`
--
ALTER TABLE `teams`
  ADD CONSTRAINT `teams_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `teams_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `teams_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `terms_conditions`
--
ALTER TABLE `terms_conditions`
  ADD CONSTRAINT `terms_conditions_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `terms_conditions_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `tickets`
--
ALTER TABLE `tickets`
  ADD CONSTRAINT `tickets_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `tickets_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `tickets_distance_id_foreign` FOREIGN KEY (`distance_id`) REFERENCES `distances` (`id`),
  ADD CONSTRAINT `tickets_event_id_foreign` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
