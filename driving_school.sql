-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 14, 2026 at 01:38 PM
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
-- Database: `driving_school`
--

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `user_type` varchar(255) NOT NULL,
  `action` varchar(255) NOT NULL,
  `details` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `user_id`, `user_type`, `action`, `details`, `created_at`, `updated_at`) VALUES
(1, 1, 'admin', 'login', 'User logged in successfully', '2026-01-12 07:27:26', '2026-01-12 07:27:26'),
(2, 1, 'admin', 'Created User', 'Created staff account (staff@gmail.com)', '2026-01-12 07:28:37', '2026-01-12 07:28:37'),
(3, 1, 'admin', 'Created User', 'Created instructor account (tj@gmail.com)', '2026-01-12 07:30:20', '2026-01-12 07:30:20'),
(4, 1, 'admin', 'logout', 'User logout', '2026-01-12 07:30:36', '2026-01-12 07:30:36'),
(5, 3, 'instructor', 'login', 'User logged in successfully', '2026-01-12 07:30:48', '2026-01-12 07:30:48'),
(6, 3, 'instructor', 'logout', 'User logout', '2026-01-12 07:31:43', '2026-01-12 07:31:43'),
(7, 1, 'admin', 'login', 'User logged in successfully', '2026-01-12 07:31:50', '2026-01-12 07:31:50'),
(8, 1, 'admin', 'Created User', 'Created instructor account (alfe@gmail.com)', '2026-01-12 07:34:37', '2026-01-12 07:34:37'),
(9, 1, 'admin', 'Booking Enrollment Approved', 'Booking enrollment (labadanjhondominic@gmail.com) approved', '2026-01-12 07:37:29', '2026-01-12 07:37:29'),
(10, 1, 'admin', 'Online Enrollment Approved', 'Approved enrollment (labadan.jhondominic@gmail.com)', '2026-01-12 07:38:46', '2026-01-12 07:38:46'),
(11, 1, 'admin', 'logout', 'User logout', '2026-01-12 07:39:00', '2026-01-12 07:39:00'),
(12, 3, 'instructor', 'login', 'User logged in successfully', '2026-01-12 07:39:13', '2026-01-12 07:39:13'),
(13, 3, 'instructor', 'logout', 'User logout', '2026-01-12 07:40:10', '2026-01-12 07:40:10'),
(14, 1, 'admin', 'login', 'User logged in successfully', '2026-01-12 07:40:16', '2026-01-12 07:40:16'),
(15, 4, 'instructor', 'login', 'User logged in successfully', '2026-01-12 07:42:44', '2026-01-12 07:42:44'),
(16, 4, 'instructor', 'logout', 'User logout', '2026-01-12 07:45:03', '2026-01-12 07:45:03'),
(17, 1, 'admin', 'Online Enrollment Approved', 'Approved enrollment (loverfinal7@gmail.com)', '2026-01-12 07:46:21', '2026-01-12 07:46:21'),
(18, 1, 'admin', 'logout', 'User logout', '2026-01-12 07:46:24', '2026-01-12 07:46:24'),
(19, 3, 'instructor', 'login', 'User logged in successfully', '2026-01-12 07:46:35', '2026-01-12 07:46:35'),
(20, 3, 'instructor', 'logout', 'User logout', '2026-01-12 07:48:13', '2026-01-12 07:48:13'),
(21, 3, 'instructor', 'login', 'User logged in successfully', '2026-01-12 07:48:27', '2026-01-12 07:48:27'),
(22, 1, 'admin', 'login', 'User logged in successfully', '2026-01-12 07:49:40', '2026-01-12 07:49:40'),
(23, 3, 'instructor', 'logout', 'User logout', '2026-01-12 07:50:20', '2026-01-12 07:50:20'),
(24, 1, 'admin', 'Online Enrollment Approved', 'Approved enrollment (labadan.jhondominic@gmail.com)', '2026-01-12 07:52:27', '2026-01-12 07:52:27'),
(25, 3, 'instructor', 'login', 'User logged in successfully', '2026-01-12 07:53:16', '2026-01-12 07:53:16'),
(26, 3, 'instructor', 'logout', 'User logout', '2026-01-12 07:53:33', '2026-01-12 07:53:33'),
(27, 4, 'instructor', 'login', 'User logged in successfully', '2026-01-12 07:54:04', '2026-01-12 07:54:04'),
(28, 4, 'instructor', 'logout', 'User logout', '2026-01-12 08:01:33', '2026-01-12 08:01:33'),
(29, 1, 'admin', 'Online Enrollment Approved', 'Approved enrollment (loverfinal7@gmail.com)', '2026-01-12 08:03:58', '2026-01-12 08:03:58'),
(30, 4, 'instructor', 'login', 'User logged in successfully', '2026-01-12 08:04:19', '2026-01-12 08:04:19'),
(31, 4, 'instructor', 'logout', 'User logout', '2026-01-12 08:06:14', '2026-01-12 08:06:14'),
(32, 1, 'admin', 'logout', 'User logout', '2026-01-12 08:06:16', '2026-01-12 08:06:16'),
(33, 1, 'admin', 'login', 'User logged in successfully', '2026-01-12 08:07:17', '2026-01-12 08:07:17'),
(34, 4, 'instructor', 'login', 'User logged in successfully', '2026-01-12 08:07:57', '2026-01-12 08:07:57'),
(35, 1, 'admin', 'logout', 'User logout', '2026-01-12 08:12:00', '2026-01-12 08:12:00'),
(36, 4, 'instructor', 'logout', 'User logout', '2026-01-12 08:13:44', '2026-01-12 08:13:44'),
(37, 1, 'admin', 'login', 'User logged in successfully', '2026-01-12 22:49:29', '2026-01-12 22:49:29'),
(38, 1, 'admin', 'login', 'User logged in successfully', '2026-01-12 23:08:29', '2026-01-12 23:08:29'),
(39, 1, 'admin', 'logout', 'User logout', '2026-01-12 23:11:32', '2026-01-12 23:11:32'),
(40, 1, 'admin', 'login', 'User logged in successfully', '2026-01-12 23:11:44', '2026-01-12 23:11:44'),
(41, 1, 'admin', 'Created User', 'Created instructor account (renato@gmail.com)', '2026-01-12 23:13:00', '2026-01-12 23:13:00'),
(42, 1, 'admin', 'logout', 'User logout', '2026-01-12 23:13:36', '2026-01-12 23:13:36'),
(43, 1, 'admin', 'Online Enrollment Approved', 'Approved enrollment (labadanjhondominic@gmail.com)', '2026-01-12 23:17:46', '2026-01-12 23:17:46'),
(44, 9, 'instructor', 'login', 'User logged in successfully', '2026-01-12 23:19:05', '2026-01-12 23:19:05'),
(45, 9, 'instructor', 'logout', 'User logout', '2026-01-12 23:20:17', '2026-01-12 23:20:17'),
(46, 4, 'instructor', 'login', 'User logged in successfully', '2026-01-12 23:20:27', '2026-01-12 23:20:27'),
(47, 4, 'instructor', 'logout', 'User logout', '2026-01-12 23:20:37', '2026-01-12 23:20:37'),
(48, 3, 'instructor', 'login', 'User logged in successfully', '2026-01-12 23:20:52', '2026-01-12 23:20:52'),
(49, 1, 'admin', 'Deleted User', 'Deleted user account (labadan.jhondominic@gmail.com)', '2026-01-12 23:21:27', '2026-01-12 23:21:27'),
(50, 3, 'instructor', 'logout', 'User logout', '2026-01-12 23:21:59', '2026-01-12 23:21:59'),
(51, 4, 'instructor', 'login', 'User logged in successfully', '2026-01-12 23:23:17', '2026-01-12 23:23:17'),
(52, 1, 'admin', 'Booking Enrollment Approved', 'Booking enrollment (labadan.jhondominic@gmail.com) approved', '2026-01-12 23:23:47', '2026-01-12 23:23:47'),
(53, 4, 'instructor', 'logout', 'User logout', '2026-01-12 23:35:37', '2026-01-12 23:35:37'),
(54, 1, 'admin', 'login', 'User logged in successfully', '2026-01-14 03:23:53', '2026-01-14 03:23:53'),
(55, 1, 'admin', 'login', 'User logged in successfully', '2026-01-14 04:22:35', '2026-01-14 04:22:35');

-- --------------------------------------------------------

--
-- Table structure for table `booking_enrollments`
--

CREATE TABLE `booking_enrollments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `firstname` varchar(255) NOT NULL,
  `lastname` varchar(255) NOT NULL,
  `middlename` varchar(255) DEFAULT NULL,
  `address` varchar(255) NOT NULL,
  `cellphone` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `document_path` varchar(255) DEFAULT NULL,
  `business_name` varchar(255) DEFAULT NULL,
  `business_email` varchar(255) DEFAULT NULL,
  `citizenship` varchar(255) DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `gender` varchar(255) DEFAULT NULL,
  `birthday` date NOT NULL,
  `height` int(11) DEFAULT NULL,
  `weight` int(11) DEFAULT NULL,
  `civil_status` varchar(255) DEFAULT NULL,
  `hair` varchar(255) DEFAULT NULL,
  `build` varchar(255) DEFAULT NULL,
  `complexion` varchar(255) DEFAULT NULL,
  `education_attainment` varchar(255) DEFAULT NULL,
  `school_name` varchar(255) DEFAULT NULL,
  `school_address` varchar(255) DEFAULT NULL,
  `spouse_name` varchar(255) DEFAULT NULL,
  `father_name` varchar(255) DEFAULT NULL,
  `mother_name` varchar(255) DEFAULT NULL,
  `employer_name` varchar(255) DEFAULT NULL,
  `employer_tel` varchar(255) DEFAULT NULL,
  `employer_address` varchar(255) DEFAULT NULL,
  `date_booked` date NOT NULL,
  `date_booked_end` date DEFAULT NULL,
  `schedule_type` varchar(255) DEFAULT NULL,
  `session_name` varchar(255) DEFAULT NULL,
  `instructor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `time_booked` varchar(255) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `proof_image` varchar(255) NOT NULL,
  `course_enrolled` bigint(20) UNSIGNED NOT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `booking_enrollments`
--

INSERT INTO `booking_enrollments` (`id`, `firstname`, `lastname`, `middlename`, `address`, `cellphone`, `email`, `document_path`, `business_name`, `business_email`, `citizenship`, `age`, `gender`, `birthday`, `height`, `weight`, `civil_status`, `hair`, `build`, `complexion`, `education_attainment`, `school_name`, `school_address`, `spouse_name`, `father_name`, `mother_name`, `employer_name`, `employer_tel`, `employer_address`, `date_booked`, `date_booked_end`, `schedule_type`, `session_name`, `instructor_id`, `time_booked`, `amount`, `proof_image`, `course_enrolled`, `status`, `created_at`, `updated_at`) VALUES
(2, 'Raja', 'Erica Riley', 'Jade Nunez', 'Ea duis corrupti pr', '+1 (989) 931-6808', 'labadan.jhondominic@gmail.com', 'booking_documents/Z8rnC9YS4d3FsckqnyKtojWovS0FpjfK7XYs8Bjm.jpg', 'Meghan Lawrence', 'cygad@mailinator.com', 'Aut quaerat soluta e', 20, 'male', '2020-08-15', 38, 24, 'single', 'brown', 'light', 'dark', 'Modi id officia vol', 'Alden Sherman', 'Dolorum quis autem n', 'Miranda Koch', 'Wallace Massey', 'Elliott Martinez', 'Jaden Beach', 'Sit accusantium obca', 'Nobis dolore sit ex', '2026-01-13', '2026-01-14', NULL, 'afternoon', 4, 'Afternoon Session', 6000.00, 'payment_proofs/yxsbmCqtNy9dXuxWLZNEV4a830XiaGVQNDAQQAvR.jpg', 1, 'approved', '2026-01-12 23:23:01', '2026-01-12 23:23:42');

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE `courses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(8,2) NOT NULL DEFAULT 0.00,
  `session` int(11) NOT NULL DEFAULT 0,
  `duration` varchar(255) NOT NULL DEFAULT '5 hours',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`id`, `category`, `title`, `description`, `price`, `session`, `duration`, `created_at`, `updated_at`) VALUES
(1, 'TDC', 'Defensive Driving Techniques', 'Teaches drivers how to anticipate hazards, avoid accidents, and respond safely to unexpected road conditions.', 6000.00, 2, '2 days', '2026-01-12 07:32:19', '2026-01-12 22:56:59'),
(2, 'PDC', 'Manual Transmission Practical Driving', 'Provides hands-on training in clutch control, gear shifting, hill starts, and smooth manual vehicle operation.', 9000.00, 2, '2', '2026-01-12 07:32:45', '2026-01-12 22:56:40'),
(3, 'TDC', 'Beginner’s Driving Fundamentals', 'Designed for first-time drivers, covering basic vehicle operation, steering, braking, and starting and stopping safely.', 6000.00, 2, '2 days', '2026-01-12 22:52:20', '2026-01-12 22:52:20'),
(4, 'TDC', 'Road Safety and Traffic Laws', 'Focuses on national traffic laws, road signs, signals, and proper road behavior to ensure legal and responsible driving.', 5000.00, 2, '2 days', '2026-01-12 22:55:12', '2026-01-12 22:55:12'),
(5, 'PDC', 'Basic Practical Driving (PDC Level 1)', 'Introduces basic vehicle controls, steering, braking, parking, and safe starting and stopping under instructor supervision.', 8000.00, 2, '2', '2026-01-12 22:55:42', '2026-01-12 22:56:16'),
(6, 'PDC', 'Parking and Maneuvering Skills', 'Develops skills in parallel parking, reverse parking, three-point turns, and tight-space maneuvering.', 5000.00, 2, '2', '2026-01-12 22:57:45', '2026-01-12 22:57:45'),
(7, 'MDC', 'Basic Motorcycle Driving Course (MDC Level 1)', 'Introduces basic motorcycle operation, balance, throttle control, braking, and proper riding posture.', 7000.00, 2, '2 days', '2026-01-12 22:59:28', '2026-01-12 22:59:28'),
(8, 'MDC', 'Advanced Motorcycle Riding Course (MDC Level 3)', 'Covers high-speed riding, evasive maneuvers, emergency braking, and hazard avoidance techniques.', 7000.00, 2, '2 days', '2026-01-12 23:00:05', '2026-01-12 23:00:05'),
(9, 'MDC', 'City Motorcycle Riding Practical Course', 'Prepares riders for urban environments, including traffic filtering, intersections, and pedestrian awareness.', 7000.00, 2, '2 days', '2026-01-12 23:00:51', '2026-01-12 23:00:51'),
(10, 'Refresher', 'Driving Skills Refresher Course', 'Reviews essential driving skills, traffic rules, and safe driving practices for licensed drivers.', 6000.00, 2, '2 days', '2026-01-12 23:05:01', '2026-01-12 23:05:01'),
(11, 'Refresher', 'Practical Driving Refresher Training', 'Focuses on improving vehicle control, parking, and on-road confidence through hands-on practice.', 6000.00, 2, '2 days', '2026-01-12 23:05:41', '2026-01-12 23:05:41'),
(12, 'Refresher', 'Manual Transmission Refresher Course', 'Helps drivers improve clutch control, gear shifting, and smooth driving for manual vehicles.', 8000.00, 2, '2 days', '2026-01-12 23:06:15', '2026-01-12 23:06:15');

-- --------------------------------------------------------

--
-- Table structure for table `enrollments`
--

CREATE TABLE `enrollments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `firstname` varchar(255) NOT NULL,
  `lastname` varchar(255) NOT NULL,
  `middlename` varchar(255) DEFAULT NULL,
  `address` varchar(255) NOT NULL,
  `cellphone` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `document_path` varchar(255) DEFAULT NULL,
  `business_name` varchar(255) DEFAULT NULL,
  `business_email` varchar(255) DEFAULT NULL,
  `citizenship` varchar(255) DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `gender` varchar(255) DEFAULT NULL,
  `birthday` date NOT NULL,
  `height` int(11) DEFAULT NULL,
  `weight` int(11) DEFAULT NULL,
  `civil_status` varchar(255) DEFAULT NULL,
  `hair` varchar(255) DEFAULT NULL,
  `build` varchar(255) DEFAULT NULL,
  `complexion` varchar(255) DEFAULT NULL,
  `education_attainment` varchar(255) DEFAULT NULL,
  `school_name` varchar(255) DEFAULT NULL,
  `school_address` varchar(255) DEFAULT NULL,
  `spouse_name` varchar(255) DEFAULT NULL,
  `father_name` varchar(255) DEFAULT NULL,
  `mother_name` varchar(255) DEFAULT NULL,
  `employer_name` varchar(255) DEFAULT NULL,
  `employer_tel` varchar(255) DEFAULT NULL,
  `employer_address` varchar(255) DEFAULT NULL,
  `scheduled_date` date DEFAULT NULL,
  `session_name` varchar(255) DEFAULT NULL,
  `instructor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `proof_image` varchar(255) NOT NULL,
  `course_enrolled` bigint(20) UNSIGNED NOT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `enrollments`
--

INSERT INTO `enrollments` (`id`, `firstname`, `lastname`, `middlename`, `address`, `cellphone`, `email`, `document_path`, `business_name`, `business_email`, `citizenship`, `age`, `gender`, `birthday`, `height`, `weight`, `civil_status`, `hair`, `build`, `complexion`, `education_attainment`, `school_name`, `school_address`, `spouse_name`, `father_name`, `mother_name`, `employer_name`, `employer_tel`, `employer_address`, `scheduled_date`, `session_name`, `instructor_id`, `amount`, `proof_image`, `course_enrolled`, `status`, `created_at`, `updated_at`) VALUES
(4, 'Lani', 'Germane Garner', 'Emerson Chaney', 'Quia consectetur et', '+1 (216) 324-3869', 'loverfinal7@gmail.com', 'documents/1768233812_LEARNER DFD.jpg', 'Logan Higgins', 'wibiv@mailinator.com', 'Ea quam sit sint rei', 43, 'male', '1985-12-14', 84, 52, 'single', 'black', 'heavy', 'dark', 'Ipsa mollitia Nam s', 'Joy Wilson', 'Commodo pariatur Ut', 'Destiny Wilder', 'Todd Mason', 'Simone Villarreal', 'Nayda Bradford', 'Adipisicing aut maxi', 'Aspernatur voluptate', '2026-01-16', 'morning', 4, 6000.00, 'payment_proofs/1768233812_LEARNER DFD.jpg', 1, 'approved', '2026-01-12 08:03:32', '2026-01-12 08:03:52'),
(5, 'Griffin', 'Galena Ewing', 'Quentin Newton', 'Proident ipsum dis', '+1 (642) 649-4585', 'labadanjhondominic@gmail.com', 'documents/1768288638_ADMIN DFD DIAGRAM.jpg', 'Aspen Roy', 'maluwu@mailinator.com', 'Error odit in suscip', 61, 'male', '1974-03-23', 54, 24, 'married', 'gray', 'heavy', 'dark', 'Commodo minim in des', 'Jordan Gonzales', 'Deserunt est ut recu', 'Mara Freeman', 'Basia Lindsey', 'Brenda Odom', 'Cade Todd', 'Provident a ea et a', 'Do ut qui sed explic', '2026-01-23', 'morning', 9, 5000.00, 'payment_proofs/1768288640_LEARNER DFD.jpg', 4, 'approved', '2026-01-12 23:17:20', '2026-01-12 23:17:31');

-- --------------------------------------------------------

--
-- Table structure for table `feedbacks`
--

CREATE TABLE `feedbacks` (
  `feedback_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `feedback_title` varchar(255) NOT NULL,
  `feedback_description` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `enrollment_id` bigint(20) UNSIGNED DEFAULT NULL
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
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(4, '2024_10_27_045538_create_courses_table', 1),
(5, '2024_10_27_054532_create_enrollments_table', 1),
(6, '2024_11_11_014901_create_booking_enrollments_table', 1),
(7, '2025_01_22_190055_create_session_statuses_table', 1),
(8, '2025_01_22_190105_create_session_scores_table', 1),
(9, '2025_08_31_101623_create_audit_logs_table', 1),
(10, '2025_10_04_124257_create_feedbacks_table', 1),
(11, '2026_01_02_000000_create_practical_session_instructors_table', 1),
(12, '2026_01_02_000001_add_schedule_fields_to_booking_enrollments_table', 1),
(13, '2026_01_02_000002_add_date_booked_end_to_booking_enrollments_table', 1),
(14, '2026_01_02_000002_add_session_instructor_to_enrollments_table', 1),
(15, '2026_01_02_000003_add_scheduled_date_to_enrollments_table', 1),
(16, '2026_01_02_000003_create_tdc_session_instructors_table', 1),
(17, '2026_01_02_000004_create_tdc_video_progress_table', 1),
(18, '2026_01_02_000004_make_feedback_enrollment_nullable', 1);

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
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 1, 'auth-token', '35ae3d4dc25c4f156978b2a8b59ba7bf8cdceebe0958b7274e5c8eff3c312274', '[\"*\"]', NULL, NULL, '2026-01-12 07:27:26', '2026-01-12 07:27:26'),
(2, 'App\\Models\\User', 3, 'auth-token', '0babf7a8a50f42831ef244a7001f279d5b5a0d8fdbacccda444a7157ef78e83e', '[\"*\"]', NULL, NULL, '2026-01-12 07:30:48', '2026-01-12 07:30:48'),
(3, 'App\\Models\\User', 1, 'auth-token', '0b35119f82887690fa18ff67a671271f017a4610c2442e918e410d6975bf97cd', '[\"*\"]', NULL, NULL, '2026-01-12 07:31:50', '2026-01-12 07:31:50'),
(4, 'App\\Models\\User', 3, 'auth-token', '8a74c6fca17fe97d13dd31593f227bc188e2bee1093d194abb21f1f3f28e5ccf', '[\"*\"]', NULL, NULL, '2026-01-12 07:39:13', '2026-01-12 07:39:13'),
(5, 'App\\Models\\User', 1, 'auth-token', 'aa7cfa1dc110494d4c659c59ae8c94e4aeab43ba537e94427a92609d67bb55ad', '[\"*\"]', NULL, NULL, '2026-01-12 07:40:16', '2026-01-12 07:40:16'),
(6, 'App\\Models\\User', 4, 'auth-token', 'c24585ff636cbcf0191b99b98c845f65b769885f9ee8e6b0c0b1bf3dcd202daf', '[\"*\"]', NULL, NULL, '2026-01-12 07:42:44', '2026-01-12 07:42:44'),
(7, 'App\\Models\\User', 3, 'auth-token', 'b0b1dcac39d56cf29e2a60295b02718d4bdbd325b70a75aa6c0bcbcd9d1aeebb', '[\"*\"]', NULL, NULL, '2026-01-12 07:46:35', '2026-01-12 07:46:35'),
(8, 'App\\Models\\User', 3, 'auth-token', '9ff60213e7de334e5d8ab99d4301bb24d6eb336aaf7413aef434198432b84a71', '[\"*\"]', NULL, NULL, '2026-01-12 07:48:27', '2026-01-12 07:48:27'),
(9, 'App\\Models\\User', 6, 'auth-token', 'c0b9991895b42a208a59579fa420d9abc47ccffdf9f99d885a747d7cf7972427', '[\"*\"]', NULL, NULL, '2026-01-12 07:49:00', '2026-01-12 07:49:00'),
(10, 'App\\Models\\User', 1, 'auth-token', 'b21d2543430b31a9ccf89f81e5e2e3dc38d406c15b4ba9ceb98dc60e041cd791', '[\"*\"]', NULL, NULL, '2026-01-12 07:49:40', '2026-01-12 07:49:40'),
(11, 'App\\Models\\User', 3, 'auth-token', '0dbf619e0ea6928a72a00ff4e6e5ffb0988b174f6aa80b773db518343ebded27', '[\"*\"]', NULL, NULL, '2026-01-12 07:53:16', '2026-01-12 07:53:16'),
(12, 'App\\Models\\User', 4, 'auth-token', 'd32ec0b15338d4117ec680cd0fab45e1f44f64229e43853ef68a06d69d23e600', '[\"*\"]', NULL, NULL, '2026-01-12 07:54:04', '2026-01-12 07:54:04'),
(13, 'App\\Models\\User', 4, 'auth-token', '1138500891faea52aef265355862d98e747b870066a277cf1208b17ae45f8f1f', '[\"*\"]', NULL, NULL, '2026-01-12 08:04:19', '2026-01-12 08:04:19'),
(14, 'App\\Models\\User', 1, 'auth-token', '92c67a5209f956097fb692e574dacb5766b8f035de78ac7b7128bfc9e1b7e553', '[\"*\"]', NULL, NULL, '2026-01-12 08:07:17', '2026-01-12 08:07:17'),
(15, 'App\\Models\\User', 4, 'auth-token', 'b1373ccd9e2f726ac6596e10cab50650ecd2784332b5f6be93df432e4c186fa4', '[\"*\"]', NULL, NULL, '2026-01-12 08:07:57', '2026-01-12 08:07:57'),
(16, 'App\\Models\\User', 8, 'auth-token', '2c8f2fd66e860d6463f1209f45bd0c0694dd7efd713d35f848fc433294d6a0e9', '[\"*\"]', NULL, NULL, '2026-01-12 19:27:33', '2026-01-12 19:27:33'),
(17, 'App\\Models\\User', 1, 'auth-token', 'c923d37cc72172a97e91e067a2b77aa78242aca33e14d18ef97d52e27e846da4', '[\"*\"]', NULL, NULL, '2026-01-12 22:49:29', '2026-01-12 22:49:29'),
(18, 'App\\Models\\User', 1, 'auth-token', '5e4e580e503ce8e0f807513363754c727782a26b4971da8a75326e6dd2cef0bc', '[\"*\"]', NULL, NULL, '2026-01-12 23:08:29', '2026-01-12 23:08:29'),
(19, 'App\\Models\\User', 1, 'auth-token', '1c230dbc5c924508ceea0fa1a96fcee53e546d9f6ae746d3a41a1f0c701b54e4', '[\"*\"]', NULL, NULL, '2026-01-12 23:11:44', '2026-01-12 23:11:44'),
(20, 'App\\Models\\User', 9, 'auth-token', '2ffb6327855d1425bd07303afd23825893c3e1a8658ca1a1dfa45e87c7cb37be', '[\"*\"]', NULL, NULL, '2026-01-12 23:19:05', '2026-01-12 23:19:05'),
(21, 'App\\Models\\User', 4, 'auth-token', '3f5a324a72b2f551f0bfa6c2ca2ad26855f221160bee1258274408657e441199', '[\"*\"]', NULL, NULL, '2026-01-12 23:20:27', '2026-01-12 23:20:27'),
(22, 'App\\Models\\User', 3, 'auth-token', 'f6bd150b1f9acfef0547cd6edbcb2575d0ceff4ced27fe77d8f07e8c765962cc', '[\"*\"]', NULL, NULL, '2026-01-12 23:20:52', '2026-01-12 23:20:52'),
(23, 'App\\Models\\User', 4, 'auth-token', '5dacedb3ba3e726618ba7a89d33ed5cede6b9c01e45fff97ee4f8da22fa0eb4a', '[\"*\"]', NULL, NULL, '2026-01-12 23:23:17', '2026-01-12 23:23:17'),
(24, 'App\\Models\\User', 10, 'auth-token', '23677471218e815145ab1b6930a9b29d66dc0a2e52bc0c6bdb9412bf6374c99c', '[\"*\"]', NULL, NULL, '2026-01-12 23:36:10', '2026-01-12 23:36:10'),
(25, 'App\\Models\\User', 8, 'auth-token', '217e04a5815f9b1e63c578fee2be0ea6d55d51bd5a46513be141046db51f66dc', '[\"*\"]', NULL, NULL, '2026-01-14 02:33:35', '2026-01-14 02:33:35'),
(26, 'App\\Models\\User', 8, 'auth-token', '3aba4e952baba72cc9adca0f580a2bf242c97bae7b8d4c0fc0aca540dd7bad51', '[\"*\"]', NULL, NULL, '2026-01-14 03:05:42', '2026-01-14 03:05:42'),
(27, 'App\\Models\\User', 1, 'auth-token', 'd56ce586457c12f93c930160b853da4f8a60b764cbf3bf20eecf5d484665af4d', '[\"*\"]', NULL, NULL, '2026-01-14 03:23:53', '2026-01-14 03:23:53'),
(28, 'App\\Models\\User', 8, 'auth-token', 'c317d38eec0dc5ae6aa2d6630774deeb06ccb8b11ec3d1546867cdf6ba740adc', '[\"*\"]', NULL, NULL, '2026-01-14 03:27:19', '2026-01-14 03:27:19'),
(29, 'App\\Models\\User', 1, 'auth-token', 'c93be36f60b100243810b96e69ea8f557c91cfb5a93fd4a9aeea55114cdf0850', '[\"*\"]', '2026-01-14 04:27:50', NULL, '2026-01-14 04:22:35', '2026-01-14 04:27:50');

-- --------------------------------------------------------

--
-- Table structure for table `practical_session_instructors`
--

CREATE TABLE `practical_session_instructors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `session` varchar(255) NOT NULL,
  `instructor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `practical_session_instructors`
--

INSERT INTO `practical_session_instructors` (`id`, `session`, `instructor_id`, `created_at`, `updated_at`) VALUES
(1, 'morning', 4, '2026-01-12 07:34:58', '2026-01-12 07:34:58');

-- --------------------------------------------------------

--
-- Table structure for table `session_scores`
--

CREATE TABLE `session_scores` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `session_name` varchar(255) NOT NULL,
  `score` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `session_scores`
--

INSERT INTO `session_scores` (`id`, `user_id`, `session_name`, `score`, `created_at`, `updated_at`) VALUES
(1, 8, 'session_one', '8', '2026-01-12 19:55:43', '2026-01-12 19:55:43'),
(2, 10, 'session_one', '8', '2026-01-12 23:38:29', '2026-01-12 23:38:29'),
(3, 8, 'session_two', '6', '2026-01-14 03:28:48', '2026-01-14 03:28:48');

-- --------------------------------------------------------

--
-- Table structure for table `session_statuses`
--

CREATE TABLE `session_statuses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `session_name` varchar(255) NOT NULL,
  `status` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `session_statuses`
--

INSERT INTO `session_statuses` (`id`, `user_id`, `session_name`, `status`, `created_at`, `updated_at`) VALUES
(1, 8, 'session_one', 'Finished', '2026-01-12 19:55:46', '2026-01-12 19:55:46'),
(2, 10, 'session_one', 'Finished', '2026-01-12 23:38:33', '2026-01-12 23:38:33'),
(3, 8, 'session_two', 'Finished', '2026-01-14 03:28:52', '2026-01-14 03:28:52');

-- --------------------------------------------------------

--
-- Table structure for table `tdc_session_instructors`
--

CREATE TABLE `tdc_session_instructors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `session` varchar(255) NOT NULL,
  `instructor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tdc_session_instructors`
--

INSERT INTO `tdc_session_instructors` (`id`, `session`, `instructor_id`, `created_at`, `updated_at`) VALUES
(1, 'morning', 9, '2026-01-12 07:33:49', '2026-01-12 23:13:17'),
(2, 'afternoon', 4, '2026-01-12 07:51:10', '2026-01-12 07:51:10');

-- --------------------------------------------------------

--
-- Table structure for table `tdc_video_progress`
--

CREATE TABLE `tdc_video_progress` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `session_name` varchar(255) NOT NULL,
  `selected_video_id` int(10) UNSIGNED NOT NULL,
  `current_time` decimal(10,2) NOT NULL DEFAULT 0.00,
  `completed_videos` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`completed_videos`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tdc_video_progress`
--

INSERT INTO `tdc_video_progress` (`id`, `user_id`, `session_name`, `selected_video_id`, `current_time`, `completed_videos`, `created_at`, `updated_at`) VALUES
(2, 8, 'session_one', 2, 0.00, '[1,2,3]', '2026-01-12 19:27:56', '2026-01-12 19:33:22'),
(3, 8, 'session_two', 1, 0.00, '[1,2]', '2026-01-12 19:55:56', '2026-01-14 03:12:53'),
(4, 10, 'session_one', 3, 158.11, '[1,2,3]', '2026-01-12 23:36:30', '2026-01-12 23:37:45'),
(5, 10, 'session_two', 1, 0.00, '[]', '2026-01-12 23:38:47', '2026-01-12 23:38:47');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `role` enum('student','admin','staff','instructor') NOT NULL DEFAULT 'student',
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `status`, `role`, `password`, `created_at`, `updated_at`) VALUES
(1, 'Admin User', 'admin@example.com', 'Admin', 'admin', '$2y$10$xvV5vdQIk6mAGWzOkk.ELuX2ufe7mJabFQkViXU4UHCUvAjh9vk9e', '2026-01-12 07:25:54', '2026-01-12 07:25:54'),
(2, 'Staff', 'staff@gmail.com', 'active', 'staff', '$2y$10$ugGnGh3wspr.QfBBUVBeaObfSERTubfHJzD/ZkJNZRehTDfIctsTK', '2026-01-12 07:28:37', '2026-01-12 07:28:37'),
(3, 'TJ', 'tj@gmail.com', 'active', 'instructor', '$2y$10$eSZk6SYdnqfaXTNROdAQTOdVl7OgKlc1G9llpz22tbo8J.XqkoUxe', '2026-01-12 07:30:20', '2026-01-12 07:30:20'),
(4, 'Alfe', 'alfe@gmail.com', 'active', 'instructor', '$2y$10$vJp3zIAu85rC8OsasozBZeXLeb9z19rM4ZZfarNX3dYdM/ml0nrfC', '2026-01-12 07:34:37', '2026-01-12 07:34:37'),
(8, 'Lani Germane Garner', 'loverfinal7@gmail.com', 'finished', 'student', '$2y$10$Kge/3m108QEpCYdfrybrn.KGYbCwYIx7kclzQCjVF3FUVE4AacV2m', '2026-01-12 08:03:51', '2026-01-14 03:28:52'),
(9, 'renato', 'renato@gmail.com', 'active', 'instructor', '$2y$10$PsxdEWdPxdllkb6CpXJ.8.on9ia3EewbU2xzhRPKEWYVMTYImPYVS', '2026-01-12 23:13:00', '2026-01-12 23:13:00'),
(10, 'Griffin Galena Ewing', 'labadanjhondominic@gmail.com', 'on-going', 'student', '$2y$10$NW68NGulIYSL454HhX4M7uAo8W2p71hsvrf3UpIt05jQWq4DnJ9/2', '2026-01-12 23:17:31', '2026-01-12 23:36:15');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `audit_logs_user_id_foreign` (`user_id`);

--
-- Indexes for table `booking_enrollments`
--
ALTER TABLE `booking_enrollments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `booking_enrollments_email_unique` (`email`),
  ADD KEY `booking_enrollments_course_enrolled_foreign` (`course_enrolled`),
  ADD KEY `booking_enrollments_instructor_id_foreign` (`instructor_id`);

--
-- Indexes for table `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `enrollments`
--
ALTER TABLE `enrollments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `enrollments_email_unique` (`email`),
  ADD KEY `enrollments_course_enrolled_foreign` (`course_enrolled`),
  ADD KEY `enrollments_instructor_id_foreign` (`instructor_id`);

--
-- Indexes for table `feedbacks`
--
ALTER TABLE `feedbacks`
  ADD PRIMARY KEY (`feedback_id`),
  ADD KEY `feedbacks_user_id_foreign` (`user_id`),
  ADD KEY `feedbacks_enrollment_id_foreign` (`enrollment_id`);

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
-- Indexes for table `practical_session_instructors`
--
ALTER TABLE `practical_session_instructors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `practical_session_instructors_session_unique` (`session`),
  ADD KEY `practical_session_instructors_instructor_id_foreign` (`instructor_id`);

--
-- Indexes for table `session_scores`
--
ALTER TABLE `session_scores`
  ADD PRIMARY KEY (`id`),
  ADD KEY `session_scores_user_id_foreign` (`user_id`);

--
-- Indexes for table `session_statuses`
--
ALTER TABLE `session_statuses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `session_statuses_user_id_foreign` (`user_id`);

--
-- Indexes for table `tdc_session_instructors`
--
ALTER TABLE `tdc_session_instructors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tdc_session_instructors_session_unique` (`session`),
  ADD KEY `tdc_session_instructors_instructor_id_foreign` (`instructor_id`);

--
-- Indexes for table `tdc_video_progress`
--
ALTER TABLE `tdc_video_progress`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tdc_video_progress_user_id_session_name_unique` (`user_id`,`session_name`);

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
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=56;

--
-- AUTO_INCREMENT for table `booking_enrollments`
--
ALTER TABLE `booking_enrollments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `enrollments`
--
ALTER TABLE `enrollments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `feedbacks`
--
ALTER TABLE `feedbacks`
  MODIFY `feedback_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `practical_session_instructors`
--
ALTER TABLE `practical_session_instructors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `session_scores`
--
ALTER TABLE `session_scores`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `session_statuses`
--
ALTER TABLE `session_statuses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tdc_session_instructors`
--
ALTER TABLE `tdc_session_instructors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tdc_video_progress`
--
ALTER TABLE `tdc_video_progress`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `audit_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `booking_enrollments`
--
ALTER TABLE `booking_enrollments`
  ADD CONSTRAINT `booking_enrollments_course_enrolled_foreign` FOREIGN KEY (`course_enrolled`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `booking_enrollments_instructor_id_foreign` FOREIGN KEY (`instructor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `enrollments`
--
ALTER TABLE `enrollments`
  ADD CONSTRAINT `enrollments_course_enrolled_foreign` FOREIGN KEY (`course_enrolled`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `enrollments_instructor_id_foreign` FOREIGN KEY (`instructor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `feedbacks`
--
ALTER TABLE `feedbacks`
  ADD CONSTRAINT `feedbacks_enrollment_id_foreign` FOREIGN KEY (`enrollment_id`) REFERENCES `enrollments` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `feedbacks_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `practical_session_instructors`
--
ALTER TABLE `practical_session_instructors`
  ADD CONSTRAINT `practical_session_instructors_instructor_id_foreign` FOREIGN KEY (`instructor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `session_scores`
--
ALTER TABLE `session_scores`
  ADD CONSTRAINT `session_scores_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `session_statuses`
--
ALTER TABLE `session_statuses`
  ADD CONSTRAINT `session_statuses_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tdc_session_instructors`
--
ALTER TABLE `tdc_session_instructors`
  ADD CONSTRAINT `tdc_session_instructors_instructor_id_foreign` FOREIGN KEY (`instructor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `tdc_video_progress`
--
ALTER TABLE `tdc_video_progress`
  ADD CONSTRAINT `tdc_video_progress_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
