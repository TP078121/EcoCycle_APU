-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 26, 2026 at 08:09 AM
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
-- Database: `ecocycle_apu`
--

-- --------------------------------------------------------

--
-- Table structure for table `badges`
--

CREATE TABLE `badges` (
  `badge_id` int(11) NOT NULL,
  `badge_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `required_points` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `badges`
--

INSERT INTO `badges` (`badge_id`, `badge_name`, `description`, `required_points`) VALUES
(1, 'Beginner Recycler', 'Awarded after earning 50 Eco Points.', 50),
(2, 'Eco Warrior', 'Awarded after earning 150 Eco Points.', 150),
(3, 'Green Champion', 'Awarded after earning 300 Eco Points.', 300),
(4, 'Recycling Master', 'Awarded after earning 500 Eco Points.', 500);

-- --------------------------------------------------------

--
-- Table structure for table `challenges`
--

CREATE TABLE `challenges` (
  `challenge_id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `points_reward` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `challenges`
--

INSERT INTO `challenges` (`challenge_id`, `title`, `description`, `start_date`, `end_date`, `points_reward`) VALUES
(1, 'Plastic Bottle Challenge', 'Recycle at least 10 plastic bottles.', '2026-07-01', '2026-07-31', 30),
(2, 'Paper Recycling Week', 'Recycle paper products during the challenge period.', '2026-07-14', '2026-07-28', 50),
(3, 'Bring Your Own Bottle', 'Use a reusable bottle instead of disposable bottles.', '2026-07-10', '2026-07-25', 20);

-- --------------------------------------------------------

--
-- Table structure for table `challenge_participants`
--

CREATE TABLE `challenge_participants` (
  `participant_id` int(11) NOT NULL,
  `challenge_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `status` enum('Joined','In Progress','Completed') DEFAULT 'Joined',
  `joined_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `challenge_participants`
--

INSERT INTO `challenge_participants` (`participant_id`, `challenge_id`, `user_id`, `status`, `joined_date`) VALUES
(1, 1, 4, 'Completed', '2026-07-02 00:15:00'),
(2, 1, 5, 'Completed', '2026-07-02 01:20:00'),
(3, 2, 6, 'Joined', '2026-07-14 00:10:00'),
(4, 3, 7, 'In Progress', '2026-07-10 00:20:00'),
(5, 1, 4, 'Completed', '2026-07-03 02:05:00'),
(6, 1, 5, 'Completed', '2026-07-03 03:10:00'),
(7, 1, 6, 'Completed', '2026-07-05 00:40:00'),
(8, 1, 7, 'Completed', '2026-07-06 01:55:00'),
(9, 1, 8, 'Completed', '2026-07-08 02:30:00'),
(10, 1, 9, 'In Progress', '2026-07-09 03:45:00'),
(11, 1, 10, 'Completed', '2026-07-11 00:20:00'),
(12, 1, 11, 'Joined', '2026-07-12 01:35:00'),
(13, 1, 12, 'Completed', '2026-07-14 02:50:00'),
(14, 1, 13, 'In Progress', '2026-07-16 03:15:00'),
(15, 1, 14, 'Completed', '2026-07-18 00:05:00'),
(16, 1, 15, 'Joined', '2026-07-19 01:40:00'),
(17, 2, 8, 'Completed', '2026-07-15 01:25:00'),
(18, 2, 9, 'Completed', '2026-07-16 02:40:00'),
(19, 2, 10, 'Completed', '2026-07-17 03:55:00'),
(20, 2, 11, 'In Progress', '2026-07-18 00:30:00'),
(21, 2, 12, 'Completed', '2026-07-19 01:45:00'),
(22, 2, 13, 'Completed', '2026-07-20 03:00:00'),
(23, 2, 14, 'Joined', '2026-07-21 00:15:00'),
(24, 2, 15, 'Completed', '2026-07-22 01:30:00'),
(25, 2, 16, 'In Progress', '2026-07-23 02:45:00'),
(26, 2, 17, 'Joined', '2026-07-24 04:00:00'),
(27, 3, 16, 'Completed', '2026-07-11 01:35:00'),
(28, 3, 17, 'Completed', '2026-07-12 02:50:00'),
(29, 3, 18, 'Completed', '2026-07-14 00:05:00'),
(30, 3, 19, 'In Progress', '2026-07-16 01:20:00'),
(31, 3, 20, 'Completed', '2026-07-18 02:35:00'),
(32, 3, 21, 'Joined', '2026-07-20 03:50:00'),
(33, 3, 22, 'Completed', '2026-07-22 00:10:00'),
(34, 3, 23, 'Joined', '2026-07-24 01:25:00'),
(35, 1, 24, 'Completed', '2026-07-15 00:50:00'),
(36, 2, 25, 'In Progress', '2026-07-16 02:55:00'),
(37, 3, 26, 'Completed', '2026-07-12 06:30:00'),
(38, 1, 27, 'Joined', '2026-07-20 00:45:00'),
(39, 2, 28, 'Completed', '2026-07-15 08:20:00'),
(40, 3, 29, 'In Progress', '2026-07-14 02:05:00'),
(41, 1, 30, 'Completed', '2026-07-18 05:15:00'),
(42, 2, 31, 'Joined', '2026-07-21 00:55:00'),
(43, 3, 32, 'Completed', '2026-07-13 07:40:00'),
(44, 1, 33, 'In Progress', '2026-07-21 10:35:00'),
(45, 1, 34, 'Completed', '2026-07-02 00:00:00'),
(46, 2, 35, 'In Progress', '2026-07-18 01:13:00'),
(47, 3, 36, 'Joined', '2026-07-17 02:26:00'),
(48, 1, 37, 'Completed', '2026-07-11 03:39:00'),
(49, 2, 38, 'Completed', '2026-07-27 04:52:00'),
(50, 3, 39, 'In Progress', '2026-07-12 05:05:00'),
(51, 1, 40, 'Joined', '2026-07-20 06:18:00'),
(52, 2, 41, 'Completed', '2026-07-23 07:31:00'),
(53, 3, 42, 'Completed', '2026-07-21 08:44:00'),
(54, 1, 43, 'In Progress', '2026-07-29 09:57:00'),
(55, 2, 44, 'Joined', '2026-07-19 00:10:00'),
(56, 3, 45, 'Completed', '2026-07-16 01:23:00'),
(57, 1, 46, 'Completed', '2026-07-09 02:36:00'),
(58, 2, 47, 'In Progress', '2026-07-15 03:49:00'),
(59, 3, 48, 'Joined', '2026-07-11 04:02:00'),
(60, 1, 49, 'Completed', '2026-07-18 05:15:00'),
(61, 2, 50, 'Completed', '2026-07-24 06:28:00'),
(62, 3, 51, 'In Progress', '2026-07-20 07:41:00'),
(63, 1, 52, 'Joined', '2026-07-27 08:54:00'),
(64, 2, 53, 'Completed', '2026-07-20 09:07:00');

-- --------------------------------------------------------

--
-- Table structure for table `eco_points`
--

CREATE TABLE `eco_points` (
  `point_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `activity` varchar(100) DEFAULT NULL,
  `points` int(11) NOT NULL,
  `earned_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `eco_points`
--

INSERT INTO `eco_points` (`point_id`, `user_id`, `activity`, `points`, `earned_date`) VALUES
(1, 4, 'Plastic Bottle Challenge', 50, '2026-01-07 09:00:00'),
(2, 4, 'Recycling Submission', 30, '2026-01-21 09:00:00'),
(3, 5, 'DIY Project', 40, '2026-02-04 09:00:00'),
(4, 6, 'Paper Recycling', 20, '2026-01-10 01:30:00'),
(5, 4, 'Recycling Submission', 95, '2026-04-02 08:00:00'),
(6, 4, 'DIY Upcycling Project', 90, '2026-06-20 04:00:00'),
(7, 4, 'Challenge Completion', 100, '2026-07-03 02:30:00'),
(8, 5, 'Recycling Submission', 85, '2026-04-20 07:30:00'),
(9, 5, 'DIY Upcycling Project', 80, '2026-06-22 04:00:00'),
(10, 5, 'Challenge Completion', 90, '2026-07-03 03:40:00'),
(11, 6, 'Recycling Submission', 80, '2026-01-22 06:00:00'),
(12, 6, 'DIY Upcycling Project', 70, '2026-06-24 04:00:00'),
(13, 6, 'Challenge Completion', 80, '2026-07-14 00:40:00'),
(14, 7, 'Recycling Submission', 70, '2026-01-29 07:00:00'),
(15, 7, 'DIY Upcycling Project', 65, '2026-06-25 04:00:00'),
(16, 7, 'Challenge Completion', 75, '2026-07-10 00:50:00'),
(17, 8, 'Recycling Submission', 65, '2026-02-05 08:15:00'),
(18, 8, 'DIY Upcycling Project', 60, '2026-06-27 04:00:00'),
(19, 8, 'Challenge Completion', 70, '2026-07-15 01:55:00'),
(20, 9, 'Recycling Submission', 60, '2026-02-13 06:35:00'),
(21, 9, 'DIY Upcycling Project', 55, '2026-06-29 04:00:00'),
(22, 9, 'Challenge Completion', 65, '2026-07-16 03:10:00'),
(23, 10, 'Recycling Submission', 60, '2026-02-21 05:05:00'),
(24, 10, 'DIY Upcycling Project', 50, '2026-07-01 04:00:00'),
(25, 10, 'Challenge Completion', 60, '2026-07-17 04:25:00'),
(26, 11, 'Recycling Submission', 55, '2026-02-28 07:10:00'),
(27, 11, 'DIY Upcycling Project', 50, '2026-07-02 04:00:00'),
(28, 11, 'Challenge Completion', 55, '2026-07-18 01:00:00'),
(29, 12, 'Recycling Submission', 50, '2026-03-08 08:20:00'),
(30, 12, 'DIY Upcycling Project', 45, '2026-07-04 04:00:00'),
(31, 12, 'Challenge Completion', 55, '2026-07-19 02:15:00'),
(32, 13, 'Recycling Submission', 45, '2026-03-16 06:00:00'),
(33, 13, 'DIY Upcycling Project', 45, '2026-07-05 04:00:00'),
(34, 13, 'Challenge Completion', 50, '2026-07-20 03:30:00'),
(35, 14, 'Recycling Submission', 40, '2026-03-24 05:25:00'),
(36, 14, 'DIY Upcycling Project', 40, '2026-07-07 04:00:00'),
(37, 14, 'Challenge Completion', 45, '2026-07-21 00:45:00'),
(38, 15, 'Recycling Submission', 35, '2026-03-31 07:00:00'),
(39, 15, 'DIY Upcycling Project', 40, '2026-07-08 04:00:00'),
(40, 15, 'Challenge Completion', 40, '2026-07-22 02:00:00'),
(41, 16, 'Recycling Submission', 30, '2026-04-08 08:00:00'),
(42, 16, 'DIY Upcycling Project', 35, '2026-07-10 04:00:00'),
(43, 16, 'Challenge Completion', 35, '2026-07-23 03:15:00'),
(44, 17, 'Recycling Submission', 30, '2026-04-16 06:30:00'),
(45, 17, 'DIY Upcycling Project', 30, '2026-07-10 05:00:00'),
(46, 17, 'Challenge Completion', 30, '2026-07-24 04:30:00'),
(47, 18, 'Recycling Submission', 25, '2026-04-24 05:45:00'),
(48, 18, 'DIY Upcycling Project', 25, '2026-07-13 04:00:00'),
(49, 18, 'Challenge Completion', 30, '2026-07-14 00:35:00'),
(50, 19, 'Recycling Submission', 20, '2026-05-02 07:05:00'),
(51, 19, 'DIY Upcycling Project', 25, '2026-07-14 05:00:00'),
(52, 19, 'Challenge Completion', 25, '2026-07-16 01:50:00'),
(53, 20, 'Recycling Submission', 20, '2026-05-11 06:20:00'),
(54, 20, 'DIY Upcycling Project', 20, '2026-07-16 04:30:00'),
(55, 20, 'Challenge Completion', 20, '2026-07-18 03:05:00'),
(56, 21, 'Recycling Submission', 15, '2026-05-22 07:30:00'),
(57, 21, 'DIY Upcycling Project', 15, '2026-06-02 05:00:00'),
(58, 21, 'Challenge Completion', 15, '2026-07-20 04:15:00'),
(59, 22, 'Recycling Submission', 10, '2026-06-09 06:00:00'),
(60, 22, 'DIY Upcycling Project', 10, '2026-06-18 05:00:00'),
(61, 22, 'Challenge Completion', 10, '2026-07-22 00:25:00'),
(62, 23, 'Recycling Submission', 5, '2026-07-08 07:30:00'),
(63, 23, 'DIY Upcycling Project', 5, '2026-07-20 05:00:00'),
(64, 23, 'Challenge Completion', 5, '2026-07-24 01:40:00'),
(65, 24, 'Recycling Submission', 40, '2026-07-15 01:25:00'),
(66, 24, 'DIY Upcycling Project', 35, '2026-06-10 02:15:00'),
(67, 24, 'Challenge Completion', 45, '2026-07-15 01:40:00'),
(68, 25, 'Recycling Submission', 30, '2026-07-16 03:10:00'),
(69, 25, 'DIY Upcycling Project', 25, '2026-06-14 07:50:00'),
(70, 26, 'Recycling Submission', 35, '2026-07-12 06:45:00'),
(71, 26, 'DIY Upcycling Project', 30, '2026-06-18 01:40:00'),
(72, 26, 'Challenge Completion', 40, '2026-07-12 07:00:00'),
(73, 27, 'Recycling Submission', 20, '2026-07-20 01:00:00'),
(74, 27, 'DIY Upcycling Project', 20, '2026-06-22 05:25:00'),
(75, 28, 'Recycling Submission', 25, '2026-07-15 08:35:00'),
(76, 28, 'DIY Upcycling Project', 20, '2026-06-26 03:10:00'),
(77, 28, 'Challenge Completion', 35, '2026-07-15 08:50:00'),
(78, 29, 'Recycling Submission', 20, '2026-07-14 02:20:00'),
(79, 29, 'DIY Upcycling Project', 15, '2026-06-30 08:45:00'),
(80, 30, 'Recycling Submission', 30, '2026-07-18 05:27:00'),
(81, 30, 'DIY Upcycling Project', 25, '2026-07-04 01:05:00'),
(82, 30, 'Challenge Completion', 30, '2026-07-18 05:40:00'),
(83, 31, 'Recycling Submission', 15, '2026-07-21 01:05:00'),
(84, 31, 'DIY Upcycling Project', 15, '2026-07-08 06:20:00'),
(85, 32, 'Recycling Submission', 25, '2026-07-13 07:52:00'),
(86, 32, 'DIY Upcycling Project', 20, '2026-07-12 02:32:00'),
(87, 32, 'Challenge Completion', 30, '2026-07-13 08:05:00'),
(88, 33, 'Recycling Submission', 20, '2026-07-21 09:15:00'),
(89, 33, 'DIY Upcycling Project', 15, '2026-07-16 09:08:00'),
(90, 34, 'Recycling Submission', 40, '2026-01-15 02:15:00'),
(91, 34, 'DIY Upcycling Project', 30, '2026-02-10 04:00:00'),
(92, 34, 'Challenge Completion', 35, '2026-07-02 01:00:00'),
(93, 35, 'Recycling Submission', 25, '2026-01-24 03:22:00'),
(94, 35, 'DIY Upcycling Project', 20, '2026-02-18 07:17:00'),
(95, 36, 'Recycling Submission', 15, '2026-02-02 04:29:00'),
(96, 36, 'DIY Upcycling Project', 18, '2026-02-26 10:34:00'),
(97, 37, 'Recycling Submission', 10, '2026-02-11 05:36:00'),
(98, 37, 'DIY Upcycling Project', 12, '2026-03-06 04:51:00'),
(99, 37, 'Challenge Completion', 20, '2026-07-11 04:39:00'),
(100, 38, 'Recycling Submission', 35, '2026-02-20 06:43:00'),
(101, 38, 'DIY Upcycling Project', 28, '2026-03-14 07:08:00'),
(102, 38, 'Challenge Completion', 40, '2026-07-27 05:52:00'),
(103, 39, 'Recycling Submission', 45, '2026-03-01 02:50:00'),
(104, 39, 'DIY Upcycling Project', 35, '2026-03-22 10:25:00'),
(105, 40, 'Recycling Submission', 20, '2026-03-10 03:57:00'),
(106, 40, 'DIY Upcycling Project', 15, '2026-03-30 04:42:00'),
(107, 41, 'Recycling Submission', 30, '2026-03-19 05:04:00'),
(108, 41, 'DIY Upcycling Project', 22, '2026-04-07 07:59:00'),
(109, 41, 'Challenge Completion', 30, '2026-07-23 08:31:00'),
(110, 42, 'Recycling Submission', 38, '2026-03-28 06:11:00'),
(111, 42, 'DIY Upcycling Project', 32, '2026-04-15 10:16:00'),
(112, 42, 'Challenge Completion', 38, '2026-07-21 09:44:00'),
(113, 43, 'Recycling Submission', 22, '2026-04-06 06:18:00'),
(114, 43, 'DIY Upcycling Project', 18, '2026-04-23 04:33:00'),
(115, 44, 'Recycling Submission', 18, '2026-04-15 02:25:00'),
(116, 44, 'DIY Upcycling Project', 14, '2026-05-01 07:50:00'),
(117, 45, 'Recycling Submission', 42, '2026-04-24 03:32:00'),
(118, 45, 'DIY Upcycling Project', 34, '2026-05-09 10:07:00'),
(119, 45, 'Challenge Completion', 40, '2026-07-16 02:23:00'),
(120, 46, 'Recycling Submission', 48, '2026-05-03 04:39:00'),
(121, 46, 'DIY Upcycling Project', 38, '2026-05-17 04:24:00'),
(122, 46, 'Challenge Completion', 44, '2026-07-09 03:36:00'),
(123, 47, 'Recycling Submission', 16, '2026-05-12 05:46:00'),
(124, 47, 'DIY Upcycling Project', 14, '2026-05-25 07:41:00'),
(125, 48, 'Recycling Submission', 12, '2026-05-21 06:53:00'),
(126, 48, 'DIY Upcycling Project', 10, '2026-06-02 10:58:00'),
(127, 49, 'Recycling Submission', 28, '2026-05-30 03:00:00'),
(128, 49, 'DIY Upcycling Project', 24, '2026-06-10 04:15:00'),
(129, 49, 'Challenge Completion', 26, '2026-07-18 06:15:00'),
(130, 50, 'Recycling Submission', 44, '2026-06-08 04:07:00'),
(131, 50, 'DIY Upcycling Project', 36, '2026-06-18 07:32:00'),
(132, 50, 'Challenge Completion', 42, '2026-07-24 07:28:00'),
(133, 51, 'Recycling Submission', 26, '2026-06-17 05:14:00'),
(134, 51, 'DIY Upcycling Project', 20, '2026-06-26 10:49:00'),
(135, 52, 'Recycling Submission', 20, '2026-06-26 05:21:00'),
(136, 52, 'DIY Upcycling Project', 16, '2026-07-04 04:06:00'),
(137, 53, 'Recycling Submission', 32, '2026-07-05 06:28:00'),
(138, 53, 'DIY Upcycling Project', 26, '2026-07-12 07:23:00'),
(139, 53, 'Challenge Completion', 30, '2026-07-20 10:07:00');

-- --------------------------------------------------------

--
-- Table structure for table `recycling_records`
--

CREATE TABLE `recycling_records` (
  `record_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `material_type` varchar(50) NOT NULL,
  `quantity` decimal(8,2) NOT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `submission_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('Pending','Approved','Rejected') DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `recycling_records`
--

INSERT INTO `recycling_records` (`record_id`, `user_id`, `material_type`, `quantity`, `description`, `image`, `submission_date`, `status`) VALUES
(1, 4, 'Plastic Bottles', 5.20, 'Collected plastic bottles from hostel.', 'uploads/recycling/plastic01.jpg', '2026-01-07 16:00:00', 'Approved'),
(2, 4, 'Paper', 2.50, 'Recycled lecture notes and worksheets.', 'uploads/recycling/paper01.jpg', '2026-01-21 16:00:00', 'Pending'),
(3, 5, 'Aluminium Cans', 3.80, 'Collected aluminium cans after campus event.', 'uploads/recycling/can01.jpg', '2026-02-04 16:00:00', 'Approved'),
(4, 5, 'Glass Bottles', 4.10, 'Glass bottles collected from home.', 'uploads/recycling/glass01.jpg', '2026-02-17 16:00:00', 'Approved'),
(5, 4, 'Plastic Bottles', 5.20, 'Collected plastic bottles from hostel.', 'uploads/recycling/plastic15.jpg', '2026-03-05 02:30:00', 'Approved'),
(6, 4, 'Paper', 2.50, 'Recycled old lecture notes.', 'uploads/recycling/paper14.jpg', '2026-04-02 07:10:00', 'Pending'),
(7, 5, 'Aluminium Cans', 3.80, 'Collected drink cans after an event.', 'uploads/recycling/can14.jpg', '2026-03-10 01:15:00', 'Approved'),
(8, 5, 'Glass Bottles', 4.00, 'Glass bottles collected from home.', 'uploads/recycling/glass10.jpg', '2026-04-20 06:45:00', 'Approved'),
(9, 6, 'Cardboard', 6.50, 'Recycled cardboard boxes.', 'uploads/recycling/cardboard01.jpg', '2026-01-10 00:20:00', 'Rejected'),
(10, 6, 'Plastic Bottles', 2.00, 'Plastic bottles from cafeteria.', 'uploads/recycling/plastic02.jpg', '2026-01-22 05:05:00', 'Pending'),
(11, 7, 'Paper', 4.30, 'Old newspapers and magazines.', 'uploads/recycling/paper02.jpg', '2026-01-18 01:40:00', 'Approved'),
(12, 7, 'Electronic Waste', 1.20, 'Old mouse and keyboard.', 'uploads/recycling/ewaste01.jpg', '2026-01-29 06:15:00', 'Approved'),
(13, 8, 'Glass Bottles', 3.60, 'Glass bottles collected after event.', 'uploads/recycling/glass02.jpg', '2026-01-25 02:55:00', 'Approved'),
(14, 8, 'Used Batteries', 0.80, 'Household batteries.', 'uploads/recycling/battery01.jpg', '2026-02-05 07:30:00', 'Pending'),
(15, 9, 'Plastic Bottles', 7.10, 'Collected PET bottles.', 'uploads/recycling/plastic03.jpg', '2026-02-02 01:05:00', 'Approved'),
(16, 9, 'Food Cans', 2.30, 'Tin cans from home.', 'uploads/recycling/can02.jpg', '2026-02-13 05:50:00', 'Approved'),
(17, 10, 'Paper', 5.50, 'Used assignment papers.', 'uploads/recycling/paper03.jpg', '2026-02-10 00:45:00', 'Approved'),
(18, 10, 'Cardboard', 3.20, 'Delivery packaging boxes.', 'uploads/recycling/cardboard02.jpg', '2026-02-21 04:20:00', 'Rejected'),
(19, 11, 'Aluminium Cans', 4.10, 'Soft drink cans.', 'uploads/recycling/can03.jpg', '2026-02-17 01:35:00', 'Approved'),
(20, 11, 'Plastic Bottles', 2.80, 'Mineral water bottles.', 'uploads/recycling/plastic04.jpg', '2026-02-28 06:00:00', 'Pending'),
(21, 12, 'Glass Bottles', 5.00, 'Glass drink bottles.', 'uploads/recycling/glass03.jpg', '2026-02-25 02:10:00', 'Approved'),
(22, 12, 'Paper', 2.60, 'Lecture handouts.', 'uploads/recycling/paper04.jpg', '2026-03-08 07:25:00', 'Approved'),
(23, 13, 'Electronic Waste', 1.50, 'Broken charger and earphones.', 'uploads/recycling/ewaste02.jpg', '2026-03-04 01:50:00', 'Rejected'),
(24, 13, 'Plastic Bottles', 4.70, 'Plastic beverage bottles.', 'uploads/recycling/plastic05.jpg', '2026-03-16 05:15:00', 'Approved'),
(25, 14, 'Food Cans', 2.20, 'Food cans collected from kitchen.', 'uploads/recycling/can04.jpg', '2026-03-12 00:55:00', 'Approved'),
(26, 14, 'Used Batteries', 0.70, 'AA batteries.', 'uploads/recycling/battery02.jpg', '2026-03-24 04:40:00', 'Pending'),
(27, 15, 'Cardboard', 5.90, 'Packaging materials.', 'uploads/recycling/cardboard03.jpg', '2026-03-19 01:20:00', 'Approved'),
(28, 15, 'Paper', 3.10, 'Old books and notes.', 'uploads/recycling/paper05.jpg', '2026-03-31 06:05:00', 'Approved'),
(29, 16, 'Plastic Bottles', 6.20, 'Collected during campus event.', 'uploads/recycling/plastic06.jpg', '2026-03-27 02:30:00', 'Approved'),
(30, 16, 'Glass Bottles', 2.40, 'Glass beverage bottles.', 'uploads/recycling/glass04.jpg', '2026-04-08 07:15:00', 'Pending'),
(31, 17, 'Paper', 4.80, 'Lecture materials.', 'uploads/recycling/paper06.jpg', '2026-04-04 01:45:00', 'Approved'),
(32, 17, 'Electronic Waste', 1.10, 'Old USB devices.', 'uploads/recycling/ewaste03.jpg', '2026-04-16 05:30:00', 'Approved'),
(33, 18, 'Plastic Bottles', 5.00, 'Collected around hostel.', 'uploads/recycling/plastic07.jpg', '2026-04-12 00:15:00', 'Rejected'),
(34, 18, 'Food Cans', 2.90, 'Recycled canned food containers.', 'uploads/recycling/can05.jpg', '2026-04-24 04:50:00', 'Approved'),
(35, 19, 'Cardboard', 7.30, 'Moving boxes.', 'uploads/recycling/cardboard04.jpg', '2026-04-20 01:25:00', 'Approved'),
(36, 19, 'Paper', 2.10, 'Old printed documents.', 'uploads/recycling/paper07.jpg', '2026-05-02 06:10:00', 'Pending'),
(37, 20, 'Glass Bottles', 3.50, 'Glass jars and bottles.', 'uploads/recycling/glass05.jpg', '2026-04-29 02:05:00', 'Approved'),
(38, 20, 'Plastic Bottles', 4.90, 'Plastic containers.', 'uploads/recycling/plastic08.jpg', '2026-05-11 05:40:00', 'Approved'),
(39, 21, 'Used Batteries', 0.60, 'Used rechargeable batteries.', 'uploads/recycling/battery03.jpg', '2026-05-10 01:15:00', 'Pending'),
(40, 21, 'Aluminium Cans', 3.70, 'Collected beverage cans.', 'uploads/recycling/can06.jpg', '2026-05-22 06:20:00', 'Approved'),
(41, 22, 'Paper', 5.60, 'Magazines and newspapers.', 'uploads/recycling/paper08.jpg', '2026-05-28 00:50:00', 'Approved'),
(42, 22, 'Cardboard', 6.10, 'Old cartons.', 'uploads/recycling/cardboard05.jpg', '2026-06-09 05:05:00', 'Approved'),
(43, 23, 'Electronic Waste', 2.30, 'Old cables and charger.', 'uploads/recycling/ewaste04.jpg', '2026-06-25 01:30:00', 'Rejected'),
(44, 23, 'Plastic Bottles', 5.40, 'Collected from campus bins.', 'uploads/recycling/plastic09.jpg', '2026-07-08 06:45:00', 'Pending'),
(45, 24, 'Plastic Bottles', 4.50, 'PET bottles collected around campus.', 'uploads/recycling/plastic10.jpg', '2026-07-15 01:20:00', 'Approved'),
(46, 25, 'Paper', 3.20, 'Used lecture handouts and notes.', 'uploads/recycling/paper09.jpg', '2026-07-16 03:05:00', 'Pending'),
(47, 26, 'Aluminium Cans', 2.80, 'Soft drink cans from a campus event.', 'uploads/recycling/can07.jpg', '2026-07-12 06:40:00', 'Approved'),
(48, 27, 'Glass Bottles', 3.90, 'Glass bottles collected from hostel.', 'uploads/recycling/glass06.jpg', '2026-07-20 00:55:00', 'Approved'),
(49, 28, 'Cardboard', 5.10, 'Delivery boxes from online orders.', 'uploads/recycling/cardboard06.jpg', '2026-07-15 08:30:00', 'Rejected'),
(50, 29, 'Electronic Waste', 1.40, 'Broken earphones and an old charger.', 'uploads/recycling/ewaste05.jpg', '2026-07-14 02:15:00', 'Approved'),
(51, 30, 'Used Batteries', 0.90, 'Household AA and AAA batteries.', 'uploads/recycling/battery04.jpg', '2026-07-18 05:22:00', 'Pending'),
(52, 31, 'Plastic Bottles', 6.00, 'Mineral water bottles from a sports event.', 'uploads/recycling/plastic11.jpg', '2026-07-21 01:00:00', 'Approved'),
(53, 32, 'Food Cans', 2.60, 'Tin cans collected from the kitchen.', 'uploads/recycling/can08.jpg', '2026-07-13 07:47:00', 'Approved'),
(54, 33, 'Paper', 4.00, 'Old assignment printouts.', 'uploads/recycling/paper10.jpg', '2026-07-21 09:10:00', 'Pending'),
(55, 34, 'Plastic Bottles', 4.20, 'Bottles collected from the campus cafeteria.', 'uploads/recycling/plastic12.jpg', '2026-01-15 01:00:00', 'Approved'),
(56, 35, 'Paper', 3.50, 'Old lecture notes and worksheets.', 'uploads/recycling/paper11.jpg', '2026-01-24 02:07:00', 'Approved'),
(57, 36, 'Aluminium Cans', 2.90, 'Drink cans gathered after a sports event.', 'uploads/recycling/can09.jpg', '2026-02-02 03:14:00', 'Pending'),
(58, 37, 'Glass Bottles', 4.80, 'Glass bottles collected from the hostel.', 'uploads/recycling/glass07.jpg', '2026-02-11 04:21:00', 'Rejected'),
(59, 38, 'Cardboard', 5.50, 'Cardboard boxes from online deliveries.', 'uploads/recycling/cardboard07.jpg', '2026-02-20 05:28:00', 'Approved'),
(60, 39, 'Electronic Waste', 1.30, 'A broken keyboard and old cables.', 'uploads/recycling/ewaste06.jpg', '2026-03-01 01:35:00', 'Approved'),
(61, 40, 'Used Batteries', 0.85, 'Household AA batteries collected over the month.', 'uploads/recycling/battery05.jpg', '2026-03-10 02:42:00', 'Pending'),
(62, 41, 'Food Cans', 2.70, 'Food cans from the kitchen.', 'uploads/recycling/can10.jpg', '2026-03-19 03:49:00', 'Rejected'),
(63, 42, 'Plastic Bottles', 5.10, 'PET bottles collected around the library.', 'uploads/recycling/plastic13.jpg', '2026-03-28 04:56:00', 'Approved'),
(64, 43, 'Paper', 3.90, 'Assignment printouts and handouts.', 'uploads/recycling/paper12.jpg', '2026-04-06 05:03:00', 'Approved'),
(65, 44, 'Aluminium Cans', 3.10, 'Soft drink cans from a class gathering.', 'uploads/recycling/can11.jpg', '2026-04-15 01:10:00', 'Pending'),
(66, 45, 'Glass Bottles', 4.40, 'Glass jars collected from home.', 'uploads/recycling/glass08.jpg', '2026-04-24 02:17:00', 'Rejected'),
(67, 46, 'Cardboard', 6.00, 'Packaging boxes from a house move.', 'uploads/recycling/cardboard08.jpg', '2026-05-03 03:24:00', 'Approved'),
(68, 47, 'Electronic Waste', 1.60, 'An old phone charger and earphones.', 'uploads/recycling/ewaste07.jpg', '2026-05-12 04:31:00', 'Approved'),
(69, 48, 'Used Batteries', 0.95, 'Rechargeable batteries no longer in use.', 'uploads/recycling/battery06.jpg', '2026-05-21 05:38:00', 'Pending'),
(70, 49, 'Food Cans', 2.50, 'Tin cans from a family dinner.', 'uploads/recycling/can12.jpg', '2026-05-30 01:45:00', 'Rejected'),
(71, 50, 'Plastic Bottles', 6.30, 'Mineral water bottles from a hiking trip.', 'uploads/recycling/plastic14.jpg', '2026-06-08 02:52:00', 'Approved'),
(72, 51, 'Paper', 4.00, 'Old magazines and newspapers.', 'uploads/recycling/paper13.jpg', '2026-06-17 03:59:00', 'Approved'),
(73, 52, 'Aluminium Cans', 3.30, 'Beverage cans collected at a picnic.', 'uploads/recycling/can13.jpg', '2026-06-26 04:06:00', 'Pending'),
(74, 53, 'Glass Bottles', 3.80, 'Glass bottles from a recycling drive.', 'uploads/recycling/glass09.jpg', '2026-07-05 05:13:00', 'Rejected');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `role_id` int(11) NOT NULL,
  `role_name` varchar(30) NOT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`role_id`, `role_name`, `description`) VALUES
(1, 'Student', 'Student who participates in recycling activities'),
(2, 'Moderator', 'Moderator who verifies submissions and manages challenges'),
(3, 'Administrator', 'Administrator who manages users and system settings');

-- --------------------------------------------------------

--
-- Table structure for table `submission_verifications`
--

CREATE TABLE `submission_verifications` (
  `verification_id` int(11) NOT NULL,
  `record_id` int(11) NOT NULL,
  `moderator_id` int(11) NOT NULL,
  `status` enum('Approved','Rejected') NOT NULL,
  `remarks` text DEFAULT NULL,
  `verification_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `submission_verifications`
--

INSERT INTO `submission_verifications` (`verification_id`, `record_id`, `moderator_id`, `status`, `remarks`, `verification_date`) VALUES
(1, 6, 2, 'Approved', 'Paper submission verified.', '2026-01-25 02:15:00'),
(2, 10, 3, 'Rejected', 'Quantity could not be verified.', '2026-02-12 06:30:00'),
(3, 26, 2, 'Approved', 'Battery disposal verified.', '2026-04-18 01:45:00'),
(4, 5, 2, 'Approved', 'Verified successfully.', '2026-03-08 03:00:00'),
(5, 7, 3, 'Approved', 'Quantity and material verified.', '2026-03-13 02:30:00'),
(6, 8, 2, 'Approved', 'Submission approved after review.', '2026-04-23 01:45:00'),
(7, 9, 3, 'Rejected', 'Photo is unclear. Please resubmit.', '2026-01-13 04:15:00'),
(8, 11, 2, 'Approved', 'Paper recycling verified.', '2026-01-21 02:50:00'),
(9, 12, 3, 'Approved', 'Electronic waste accepted.', '2026-02-01 06:05:00'),
(10, 13, 2, 'Approved', 'Glass bottles verified.', '2026-01-28 01:30:00'),
(11, 15, 3, 'Approved', 'Plastic bottles verified.', '2026-02-05 03:20:00'),
(12, 16, 2, 'Approved', 'Food cans counted correctly.', '2026-02-16 05:40:00'),
(13, 17, 3, 'Approved', 'Paper materials verified.', '2026-02-13 02:10:00'),
(14, 18, 2, 'Rejected', 'Quantity does not match uploaded image.', '2026-02-24 07:00:00'),
(15, 19, 3, 'Approved', 'Aluminium cans verified.', '2026-02-20 01:55:00'),
(16, 21, 2, 'Approved', 'Glass bottles approved.', '2026-02-28 04:30:00'),
(17, 22, 3, 'Approved', 'Paper submission accepted.', '2026-03-11 06:45:00'),
(18, 23, 2, 'Rejected', 'Electronic waste image is incomplete.', '2026-03-07 02:20:00'),
(19, 24, 3, 'Approved', 'Plastic bottles verified.', '2026-03-19 05:10:00'),
(20, 25, 2, 'Approved', 'Food cans approved.', '2026-03-15 01:05:00'),
(21, 27, 3, 'Approved', 'Cardboard quantity verified.', '2026-03-22 03:35:00'),
(22, 28, 2, 'Approved', 'Paper recycling approved.', '2026-04-03 06:25:00'),
(23, 29, 3, 'Approved', 'Plastic collection verified.', '2026-03-30 02:00:00'),
(24, 31, 2, 'Approved', 'Paper submission verified.', '2026-04-07 04:50:00'),
(25, 32, 3, 'Approved', 'Electronic waste approved.', '2026-04-19 01:15:00'),
(26, 33, 2, 'Rejected', 'Image quality is too blurry.', '2026-04-15 05:20:00'),
(27, 34, 3, 'Approved', 'Food cans verified.', '2026-04-27 02:40:00'),
(28, 35, 2, 'Approved', 'Cardboard recycling accepted.', '2026-04-23 07:05:00'),
(29, 37, 3, 'Approved', 'Glass bottles verified.', '2026-05-02 03:15:00'),
(30, 38, 2, 'Approved', 'Plastic bottles approved.', '2026-05-14 01:50:00'),
(31, 40, 3, 'Approved', 'Aluminium cans verified.', '2026-05-25 05:30:00'),
(32, 41, 2, 'Approved', 'Paper materials accepted.', '2026-05-31 02:25:00'),
(33, 43, 3, 'Rejected', 'Electronic waste does not meet submission requirements.', '2026-06-28 04:05:00'),
(34, 45, 2, 'Approved', 'Plastic bottles verified.', '2026-07-15 04:00:00'),
(35, 47, 3, 'Approved', 'Aluminium cans verified.', '2026-07-12 10:00:00'),
(36, 48, 2, 'Approved', 'Glass bottles verified.', '2026-07-20 05:10:00'),
(37, 49, 3, 'Rejected', 'Cardboard quantity does not match photo.', '2026-07-16 01:45:00'),
(38, 50, 2, 'Approved', 'Electronic waste accepted.', '2026-07-14 09:30:00'),
(39, 52, 3, 'Approved', 'Plastic bottles verified.', '2026-07-21 06:20:00'),
(40, 53, 2, 'Approved', 'Food cans counted correctly.', '2026-07-13 12:05:00'),
(41, 55, 2, 'Approved', 'Verified successfully.', '2026-01-18 02:00:00'),
(42, 56, 3, 'Approved', 'Verified successfully.', '2026-01-27 04:18:00'),
(43, 58, 2, 'Rejected', 'Does not meet submission requirements.', '2026-02-14 08:54:00'),
(44, 59, 3, 'Approved', 'Verified successfully.', '2026-02-23 07:12:00'),
(45, 60, 2, 'Approved', 'Verified successfully.', '2026-03-04 04:30:00'),
(46, 62, 3, 'Rejected', 'Does not meet submission requirements.', '2026-03-22 08:06:00'),
(47, 63, 2, 'Approved', 'Verified successfully.', '2026-03-31 06:24:00'),
(48, 64, 3, 'Approved', 'Verified successfully.', '2026-04-09 07:42:00'),
(49, 66, 2, 'Rejected', 'Does not meet submission requirements.', '2026-04-27 06:18:00'),
(50, 67, 3, 'Approved', 'Verified successfully.', '2026-05-06 04:36:00'),
(51, 68, 2, 'Approved', 'Verified successfully.', '2026-05-15 06:54:00'),
(52, 70, 3, 'Rejected', 'Does not meet submission requirements.', '2026-06-02 06:30:00'),
(53, 71, 2, 'Approved', 'Verified successfully.', '2026-06-11 04:48:00'),
(54, 72, 3, 'Approved', 'Verified successfully.', '2026-06-20 06:06:00'),
(55, 74, 2, 'Rejected', 'Does not meet submission requirements.', '2026-07-08 09:42:00');

-- --------------------------------------------------------

--
-- Table structure for table `upcycling_projects`
--

CREATE TABLE `upcycling_projects` (
  `project_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `upload_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `upcycling_projects`
--

INSERT INTO `upcycling_projects` (`project_id`, `user_id`, `title`, `description`, `image`, `upload_date`) VALUES
(1, 21, 'Plastic Bottle Hanging Planter', 'Created a hanging planter using recycled plastic bottles for small indoor plants.', 'uploads/upcycling/project21.jpg', '2026-06-02 03:30:00'),
(2, 22, 'Cardboard Phone Stand', 'Built a foldable phone stand using recycled cardboard packaging.', 'uploads/upcycling/project22.jpg', '2026-06-18 07:20:00'),
(3, 4, 'Plastic Bottle Flower Pot', 'Turned used plastic bottles into decorative flower pots for small plants.', 'uploads/upcycling/project01.jpg', '2026-06-20 01:12:47'),
(4, 5, 'Cardboard Desk Organizer', 'Created a desk organizer using recycled cardboard boxes.', 'uploads/upcycling/project02.jpg', '2026-06-22 06:35:10'),
(5, 6, 'Glass Bottle Lamp', 'Converted an empty glass bottle into a decorative table lamp.', 'uploads/upcycling/project03.jpg', '2026-06-24 02:05:22'),
(6, 7, 'Tin Can Pencil Holder', 'Made a colorful pencil holder from used food cans.', 'uploads/upcycling/project04.jpg', '2026-06-25 08:48:03'),
(7, 8, 'Newspaper Storage Basket', 'Wove old newspapers into a reusable storage basket.', 'uploads/upcycling/project05.jpg', '2026-06-27 03:20:55'),
(8, 9, 'Plastic Spoon Wall Clock', 'Designed a wall clock using recycled plastic spoons.', 'uploads/upcycling/project06.jpg', '2026-06-29 01:03:41'),
(9, 10, 'Bottle Bird Feeder', 'Built a bird feeder using recycled plastic bottles.', 'uploads/upcycling/project07.jpg', '2026-07-01 05:27:18'),
(10, 11, 'Egg Carton Seed Tray', 'Used egg cartons as biodegradable seed trays for gardening.', 'uploads/upcycling/project08.jpg', '2026-07-02 10:44:59'),
(11, 12, 'Cardboard Laptop Stand', 'Constructed a lightweight laptop stand from cardboard.', 'uploads/upcycling/project09.jpg', '2026-07-04 00:16:33'),
(12, 13, 'Denim Tote Bag', 'Repurposed old jeans into a reusable shopping bag.', 'uploads/upcycling/project10.jpg', '2026-07-05 07:52:07'),
(13, 14, 'Bottle Cap Photo Frame', 'Created a photo frame decorated with colorful bottle caps.', 'uploads/upcycling/project11.jpg', '2026-07-07 02:38:21'),
(14, 15, 'Glass Jar Candle Holder', 'Turned empty glass jars into decorative candle holders.', 'uploads/upcycling/project12.png', '2026-07-08 11:05:44'),
(15, 16, 'Magazine Gift Box', 'Made a gift box using old magazines and recycled paper.', 'uploads/upcycling/project13.jpg', '2026-07-10 04:14:56'),
(16, 17, 'Wooden Pallet Bookshelf', 'Built a compact bookshelf using recycled wooden pallets.', 'uploads/upcycling/project14.jpg', '2026-07-10 23:47:29'),
(17, 18, 'Plastic Bottle Vertical Garden', 'Designed a vertical garden using stacked plastic bottles.', 'uploads/upcycling/project15.jpg', '2026-07-13 08:23:12'),
(18, 19, 'CD Mosaic Wall Art', 'Created decorative wall art using old compact discs.', 'uploads/upcycling/project16.jpg', '2026-07-14 03:09:38'),
(19, 20, 'Paper Roll Cable Organizer', 'Used toilet paper rolls to organize charging cables neatly.', 'uploads/upcycling/project17.jpg', '2026-07-16 12:31:04'),
(20, 21, 'Bottle Cap Coaster', 'Made drink coasters from recycled bottle caps.', 'uploads/upcycling/project18.jpg', '2026-07-17 01:56:17'),
(21, 22, 'Tin Can Mini Planter', 'Painted recycled cans and turned them into mini planters.', 'uploads/upcycling/project19.jpg', '2026-07-19 06:42:50'),
(22, 23, 'Recycled Paper Notebook', 'Bound recycled paper into a handmade notebook for daily use.', 'uploads/upcycling/project20.jpg', '2026-07-20 13:18:09'),
(23, 24, 'Bottle Cap Mosaic Art', 'Made a mosaic artwork using colourful recycled bottle caps.', 'uploads/upcycling/project23.jpeg', '2026-06-10 02:12:00'),
(24, 25, 'Plastic Bag Woven Mat', 'Wove used plastic bags into a durable floor mat.', 'uploads/upcycling/project24.jpg', '2026-06-14 07:47:00'),
(25, 26, 'Tin Can Wind Chime', 'Turned empty tin cans into a decorative wind chime.', 'uploads/upcycling/project25.jpg', '2026-06-18 01:33:00'),
(26, 27, 'Cardboard Storage Box', 'Built a stackable storage box from recycled cardboard.', 'uploads/upcycling/project26.jpg', '2026-06-22 05:20:00'),
(27, 28, 'Glass Jar Herb Garden', 'Repurposed glass jars into a small indoor herb garden.', 'uploads/upcycling/project27.jpg', '2026-06-26 03:05:00'),
(28, 29, 'Newspaper Gift Wrap', 'Used old newspapers as eco-friendly gift wrapping paper.', 'uploads/upcycling/project28.jpg', '2026-06-30 08:40:00'),
(29, 30, 'Denim Pencil Case', 'Sewed a pencil case from an old pair of jeans.', 'uploads/upcycling/project29.jpg', '2026-07-04 00:58:00'),
(30, 31, 'Bottle Cap Fridge Magnet', 'Crafted fridge magnets from painted bottle caps.', 'uploads/upcycling/project30.jpg', '2026-07-08 06:15:00'),
(31, 32, 'Egg Carton Flower Craft', 'Made decorative flowers from recycled egg cartons.', 'uploads/upcycling/project31.jpg', '2026-07-12 02:27:00'),
(32, 33, 'Paper Roll Wall Art', 'Created geometric wall art from toilet paper rolls.', 'uploads/upcycling/project32.jpg', '2026-07-16 09:03:00'),
(33, 34, 'Bottle Cap Keychain', 'Made colourful keychains from used bottle caps.', 'uploads/upcycling/project33.jpg', '2026-02-10 02:00:00'),
(34, 35, 'Newspaper Basket', 'Wove old newspapers into a small storage basket.', 'uploads/upcycling/project34.jpg', '2026-02-18 05:17:00'),
(35, 36, 'Can Pen Holder', 'Turned aluminium cans into a desk pen holder.', 'uploads/upcycling/project35.jpg', '2026-02-26 08:34:00'),
(36, 37, 'Glass Jar Candle', 'Repurposed a glass jar into a scented candle holder.', 'uploads/upcycling/project36.jpg', '2026-03-06 02:51:00'),
(37, 38, 'Cardboard Bookshelf', 'Built a mini bookshelf using layered cardboard.', 'uploads/upcycling/project37.jpg', '2026-03-14 05:08:00'),
(38, 39, 'E-waste Robot Toy', 'Assembled a toy robot from old electronic parts.', 'uploads/upcycling/project38.jpg', '2026-03-22 08:25:00'),
(39, 40, 'Battery Casing Art', 'Created wall art using empty battery casings.', 'uploads/upcycling/project39.jpg', '2026-03-30 02:42:00'),
(40, 41, 'Tin Can Planter', 'Painted tin cans and turned them into small planters.', 'uploads/upcycling/project40.jpg', '2026-04-07 05:59:00'),
(41, 42, 'Bottle Wind Spinner', 'Made a garden wind spinner from plastic bottles.', 'uploads/upcycling/project41.jpg', '2026-04-15 08:16:00'),
(42, 43, 'Paper Bead Bracelet', 'Rolled old paper into beads for a handmade bracelet.', 'uploads/upcycling/project42.jpg', '2026-04-23 02:33:00'),
(43, 44, 'Can Wall Organizer', 'Mounted cans on wood to hold stationery.', 'uploads/upcycling/project43.jpg', '2026-05-01 05:50:00'),
(44, 45, 'Jar Herb Planter', 'Grew herbs in repurposed glass jars.', 'uploads/upcycling/project44.jpg', '2026-05-09 08:07:00'),
(45, 46, 'Cardboard Puzzle Toy', 'Cut cardboard into a puzzle toy for kids.', 'uploads/upcycling/project45.jpg', '2026-05-17 02:24:00'),
(46, 47, 'Cable Wall Art', 'Arranged old cables into geometric wall art.', 'uploads/upcycling/project46.jpg', '2026-05-25 05:41:00'),
(47, 48, 'Battery-Powered Nightlight', 'Built a small nightlight using salvaged parts.', 'uploads/upcycling/project47.jpg', '2026-06-02 08:58:00'),
(48, 49, 'Can Lantern', 'Punched a can into a decorative lantern.', 'uploads/upcycling/project48.jpg', '2026-06-10 02:15:00'),
(49, 50, 'Bottle Cap Table Mat', 'Arranged bottle caps into a heat-resistant mat.', 'uploads/upcycling/project49.jpg', '2026-06-18 05:32:00'),
(50, 51, 'Magazine Collage', 'Made a collage artwork from old magazine pages.', 'uploads/upcycling/project50.jpg', '2026-06-26 08:49:00'),
(51, 52, 'Can Mini Speaker Stand', 'Built a phone speaker stand from cans.', 'uploads/upcycling/project51.jpg', '2026-07-04 02:06:00'),
(52, 53, 'Bottle Terrarium', 'Turned a glass bottle into a mini terrarium.', 'uploads/upcycling/project52.jpg', '2026-07-12 05:23:00');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `student_id` varchar(20) DEFAULT NULL,
  `username` varchar(50) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `profile_picture` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `role_id`, `student_id`, `username`, `full_name`, `email`, `password`, `profile_picture`, `created_at`) VALUES
(1, 3, NULL, 'admin', 'System Administrator', 'admin@apu.edu.my', 'admin123', NULL, '2025-11-01 00:00:00'),
(2, 2, NULL, 'nurhidayah', 'Nur Hidayah Binti Ahmad', 'nurhidayah@apu.edu.my', 'Mod@Hidayah25', NULL, '2025-11-03 01:15:00'),
(3, 2, NULL, 'muhammadfaiz', 'Muhammad Faiz Bin Ismail', 'mfaiz@apu.edu.my', 'Mod@Faiz88', NULL, '2025-11-03 02:05:00'),
(4, 1, 'TP076001', 'amirhakim', 'Amir Hakim Bin Rahman', 'TP076001@mail.apu.edu.my', 'Amir@2401', NULL, '2025-11-10 06:22:00'),
(5, 1, 'TP076002', 'nuraisyah', 'Nur Aisyah Binti Hassan', 'TP076002@mail.apu.edu.my', 'Aisyah#2402', NULL, '2025-11-11 01:47:00'),
(6, 1, 'TP076003', 'danieltan', 'Daniel Tan Wei Jie', 'TP076003@mail.apu.edu.my', 'Daniel@2403', NULL, '2025-11-12 08:03:00'),
(7, 1, 'TP076004', 'limjunhao', 'Lim Jun Hao', 'TP076004@mail.apu.edu.my', 'JunHao#2404', NULL, '2025-11-13 03:28:00'),
(8, 1, 'TP076005', 'sitiaminah', 'Siti Aminah Binti Ali', 'TP076005@mail.apu.edu.my', 'Aminah@2405', NULL, '2025-11-14 00:55:00'),
(9, 1, 'TP076006', 'ongweikiat', 'Ong Wei Kiat', 'TP076006@mail.apu.edu.my', 'WeiKiat#2406', NULL, '2025-11-15 05:40:00'),
(10, 1, 'TP076007', 'norfarah', 'Nor Farah Binti Ibrahim', 'TP076007@mail.apu.edu.my', 'Farah@2407', NULL, '2025-11-17 02:12:00'),
(11, 1, 'TP076008', 'chongkaiming', 'Chong Kai Ming', 'TP076008@mail.apu.edu.my', 'KaiMing#2408', NULL, '2025-11-18 07:33:00'),
(12, 1, 'TP076009', 'hafizuddin', 'Hafizuddin Bin Yusof', 'TP076009@mail.apu.edu.my', 'Hafiz@2409', NULL, '2025-11-19 01:08:00'),
(13, 1, 'TP076010', 'teocheeyong', 'Teo Chee Yong', 'TP076010@mail.apu.edu.my', 'CheeYong#2410', NULL, '2025-11-20 06:50:00'),
(14, 1, 'TP076011', 'aisyahzulaikha', 'Aisyah Zulaikha Binti Hamzah', 'TP076011@mail.apu.edu.my', 'Zulaikha@2411', NULL, '2025-11-21 03:15:00'),
(15, 1, 'TP076012', 'gohjianhong', 'Goh Jian Hong', 'TP076012@mail.apu.edu.my', 'JianHong#2412', NULL, '2025-11-24 00:37:00'),
(16, 1, 'TP076013', 'nurizzati', 'Nur Izzati Binti Osman', 'TP076013@mail.apu.edu.my', 'Izzati@2413', NULL, '2025-11-25 08:22:00'),
(17, 1, 'TP076014', 'leechunkeat', 'Lee Chun Keat', 'TP076014@mail.apu.edu.my', 'ChunKeat#2414', NULL, '2025-11-26 02:44:00'),
(18, 1, 'TP076015', 'muhammadarif', 'Muhammad Arif Bin Salleh', 'TP076015@mail.apu.edu.my', 'Arif@2415', NULL, '2025-11-27 05:19:00'),
(19, 1, 'TP076016', 'wongyikming', 'Wong Yik Ming', 'TP076016@mail.apu.edu.my', 'YikMing#2416', NULL, '2025-11-28 01:56:00'),
(20, 1, 'TP076017', 'nursyafiqah', 'Nur Syafiqah Binti Razak', 'TP076017@mail.apu.edu.my', 'Syafiqah@2417', NULL, '2025-12-01 07:08:00'),
(21, 1, 'TP076018', 'kokjunsheng', 'Kok Jun Sheng', 'TP076018@mail.apu.edu.my', 'JunSheng#2418', NULL, '2025-12-02 03:41:00'),
(22, 1, 'TP076019', 'farhanakmal', 'Farhan Akmal Bin Zainal', 'TP076019@mail.apu.edu.my', 'Farhan@2419', NULL, '2025-12-03 00:29:00'),
(23, 1, 'TP076020', 'ngziyi', 'Ng Zi Yi', 'TP076020@mail.apu.edu.my', 'ZiYi#2420', NULL, '2025-12-04 06:12:00'),
(24, 1, 'TP076021', 'nursyahmi', 'Nur Syahmi Binti Rosli', 'TP076021@mail.apu.edu.my', 'Syahmi@2421', NULL, '2026-01-12 01:15:22'),
(25, 1, 'TP076022', 'tanweiliang', 'Tan Wei Liang', 'TP076022@mail.apu.edu.my', 'WeiLiang#2422', NULL, '2026-01-20 06:02:10'),
(26, 1, 'TP076023', 'nabilahazman', 'Nabilah Binti Azman', 'TP076023@mail.apu.edu.my', 'Nabilah@2423', NULL, '2026-02-03 00:47:55'),
(27, 1, 'TP076024', 'yapjunwei', 'Yap Jun Wei', 'TP076024@mail.apu.edu.my', 'JunWei#2424', NULL, '2026-02-18 08:20:33'),
(28, 1, 'TP076025', 'aminahyusof', 'Aminah Binti Yusof', 'TP076025@mail.apu.edu.my', 'Aminah@2425', NULL, '2026-03-05 02:11:47'),
(29, 1, 'TP076026', 'looksinyee', 'Loo Sin Yee', 'TP076026@mail.apu.edu.my', 'SinYee#2426', NULL, '2026-03-22 05:58:04'),
(30, 1, 'TP076027', 'razifahmad', 'Razif Bin Ahmad', 'TP076027@mail.apu.edu.my', 'Razif@2427', NULL, '2026-04-10 01:33:19'),
(31, 1, 'TP076028', 'chuayenling', 'Chua Yen Ling', 'TP076028@mail.apu.edu.my', 'YenLing#2428', NULL, '2026-04-28 07:44:52'),
(32, 1, 'TP076029', 'syafiqrizal', 'Syafiq Rizal Bin Kamal', 'TP076029@mail.apu.edu.my', 'Syafiq@2429', NULL, '2026-05-15 03:26:38'),
(33, 1, 'TP076030', 'limmeiqi', 'Lim Mei Qi', 'TP076030@mail.apu.edu.my', 'MeiQi#2430', NULL, '2026-06-02 09:09:14'),
(34, 1, 'TP076031', 'farizabdullah', 'Fariz Bin Abdullah', 'TP076031@mail.apu.edu.my', 'Fariz@2431', NULL, '2025-12-05 01:12:00'),
(35, 1, 'TP076032', 'leehuiying', 'Lee Hui Ying', 'TP076032@mail.apu.edu.my', 'HuiYing#2432', NULL, '2025-12-06 05:47:00'),
(36, 1, 'TP076033', 'nurulhuda', 'Nurul Huda Binti Salleh', 'TP076033@mail.apu.edu.my', 'Huda@2433', NULL, '2025-12-08 02:05:00'),
(37, 1, 'TP076034', 'tanjiaxin', 'Tan Jia Xin', 'TP076034@mail.apu.edu.my', 'JiaXin#2434', NULL, '2025-12-09 07:33:00'),
(38, 1, 'TP076035', 'hafizulizwan', 'Hafizul Izwan Bin Rahim', 'TP076035@mail.apu.edu.my', 'Hafizul@2435', NULL, '2025-12-10 00:58:00'),
(39, 1, 'TP076036', 'chewpeiling', 'Chew Pei Ling', 'TP076036@mail.apu.edu.my', 'PeiLing#2436', NULL, '2025-12-11 06:20:00'),
(40, 1, 'TP076037', 'amirulhakim', 'Amirul Hakim Bin Zainuddin', 'TP076037@mail.apu.edu.my', 'Amirul@2437', NULL, '2025-12-12 03:15:00'),
(41, 1, 'TP076038', 'ongshuting', 'Ong Shu Ting', 'TP076038@mail.apu.edu.my', 'ShuTing#2438', NULL, '2025-12-15 01:40:00'),
(42, 1, 'TP076039', 'zulkiflirahman', 'Zulkifli Bin Rahman', 'TP076039@mail.apu.edu.my', 'Zulkifli@2439', NULL, '2025-12-16 08:05:00'),
(43, 1, 'TP076040', 'wongkarwai', 'Wong Kar Wai', 'TP076040@mail.apu.edu.my', 'KarWai#2440', NULL, '2025-12-17 02:50:00'),
(44, 1, 'TP076041', 'sitinurhaliza', 'Siti Nurhaliza Binti Kamal', 'TP076041@mail.apu.edu.my', 'Nurhaliza@2441', NULL, '2025-12-18 05:25:00'),
(45, 1, 'TP076042', 'mohdaidil', 'Mohd Aidil Bin Hassan', 'TP076042@mail.apu.edu.my', 'Aidil@2442', NULL, '2025-12-19 01:33:00'),
(46, 1, 'TP076043', 'tehboonhui', 'Teh Boon Hui', 'TP076043@mail.apu.edu.my', 'BoonHui#2443', NULL, '2025-12-22 07:12:00'),
(47, 1, 'TP076044', 'nurhanani', 'Nur Hanani Binti Rosman', 'TP076044@mail.apu.edu.my', 'Hanani@2444', NULL, '2025-12-23 03:48:00'),
(48, 1, 'TP076045', 'leongweiheng', 'Leong Wei Heng', 'TP076045@mail.apu.edu.my', 'WeiHeng#2445', NULL, '2025-12-24 00:20:00'),
(49, 1, 'TP076046', 'azlanshah', 'Azlan Shah Bin Ibrahim', 'TP076046@mail.apu.edu.my', 'Azlan@2446', NULL, '2025-12-29 06:55:00'),
(50, 1, 'TP076047', 'chinmeiling', 'Chin Mei Ling', 'TP076047@mail.apu.edu.my', 'MeiLing#2447', NULL, '2025-12-30 02:10:00'),
(51, 1, 'TP076048', 'fahmirizal', 'Fahmi Rizal Bin Osman', 'TP076048@mail.apu.edu.my', 'Fahmi@2448', NULL, '2026-01-02 08:30:00'),
(52, 1, 'TP076049', 'gohziying', 'Goh Zi Ying', 'TP076049@mail.apu.edu.my', 'ZiYing#2449', NULL, '2026-01-03 01:05:00'),
(53, 1, 'TP076050', 'nurulain', 'Nurul Ain Binti Mahmud', 'TP076050@mail.apu.edu.my', 'Ain@2450', NULL, '2026-01-05 05:40:00');

-- --------------------------------------------------------

--
-- Table structure for table `user_badges`
--

CREATE TABLE `user_badges` (
  `user_badge_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `badge_id` int(11) NOT NULL,
  `earned_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_badges`
--

INSERT INTO `user_badges` (`user_badge_id`, `user_id`, `badge_id`, `earned_date`) VALUES
(1, 4, 1, '2026-07-21 03:00:46'),
(2, 4, 2, '2026-07-21 03:00:46'),
(3, 5, 1, '2026-07-21 03:00:46'),
(4, 8, 1, '2026-07-21 03:00:46'),
(5, 4, 1, '2026-01-15 01:30:00'),
(6, 4, 2, '2026-06-28 06:20:00'),
(7, 5, 1, '2026-01-22 03:10:00'),
(8, 5, 2, '2026-06-20 08:45:00'),
(9, 6, 1, '2026-02-03 02:25:00'),
(10, 6, 2, '2026-06-15 05:50:00'),
(11, 7, 1, '2026-02-10 07:40:00'),
(12, 7, 2, '2026-06-08 01:20:00'),
(13, 8, 1, '2026-02-18 00:55:00'),
(14, 8, 2, '2026-05-30 09:15:00'),
(15, 9, 1, '2026-02-26 06:10:00'),
(16, 9, 2, '2026-05-22 04:30:00'),
(17, 10, 1, '2026-03-05 01:45:00'),
(18, 10, 2, '2026-05-15 10:00:00'),
(19, 11, 1, '2026-03-12 03:20:00'),
(20, 11, 2, '2026-05-08 07:10:00'),
(21, 12, 1, '2026-03-20 05:35:00'),
(22, 12, 2, '2026-05-01 02:45:00'),
(23, 13, 1, '2026-03-28 08:00:00'),
(24, 14, 1, '2026-04-05 02:15:00'),
(25, 15, 1, '2026-04-12 01:40:00'),
(26, 16, 1, '2026-04-20 06:25:00'),
(27, 17, 1, '2026-04-28 04:50:00'),
(28, 18, 1, '2026-05-06 03:35:00'),
(29, 19, 1, '2026-05-14 07:20:00'),
(30, 20, 1, '2026-05-25 01:55:00'),
(31, 24, 1, '2026-07-15 01:45:00'),
(32, 25, 1, '2026-07-16 03:15:00'),
(33, 26, 1, '2026-07-12 07:05:00'),
(34, 28, 1, '2026-07-15 08:55:00'),
(35, 30, 1, '2026-07-18 05:45:00'),
(36, 32, 1, '2026-07-13 08:10:00'),
(37, 34, 1, '2026-02-10 05:00:00'),
(38, 38, 1, '2026-03-14 08:08:00'),
(39, 39, 1, '2026-03-22 11:25:00'),
(40, 41, 1, '2026-04-07 08:59:00'),
(41, 42, 1, '2026-04-15 11:16:00'),
(42, 45, 1, '2026-05-09 11:07:00'),
(43, 46, 1, '2026-05-17 05:24:00'),
(44, 49, 1, '2026-06-10 05:15:00'),
(45, 50, 1, '2026-06-18 08:32:00'),
(46, 53, 1, '2026-07-12 08:23:00');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `badges`
--
ALTER TABLE `badges`
  ADD PRIMARY KEY (`badge_id`);

--
-- Indexes for table `challenges`
--
ALTER TABLE `challenges`
  ADD PRIMARY KEY (`challenge_id`);

--
-- Indexes for table `challenge_participants`
--
ALTER TABLE `challenge_participants`
  ADD PRIMARY KEY (`participant_id`),
  ADD KEY `challenge_id` (`challenge_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `eco_points`
--
ALTER TABLE `eco_points`
  ADD PRIMARY KEY (`point_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `recycling_records`
--
ALTER TABLE `recycling_records`
  ADD PRIMARY KEY (`record_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`role_id`),
  ADD UNIQUE KEY `role_name` (`role_name`);

--
-- Indexes for table `submission_verifications`
--
ALTER TABLE `submission_verifications`
  ADD PRIMARY KEY (`verification_id`),
  ADD KEY `record_id` (`record_id`),
  ADD KEY `moderator_id` (`moderator_id`);

--
-- Indexes for table `upcycling_projects`
--
ALTER TABLE `upcycling_projects`
  ADD PRIMARY KEY (`project_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `student_id` (`student_id`),
  ADD KEY `role_id` (`role_id`);

--
-- Indexes for table `user_badges`
--
ALTER TABLE `user_badges`
  ADD PRIMARY KEY (`user_badge_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `badge_id` (`badge_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `badges`
--
ALTER TABLE `badges`
  MODIFY `badge_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `challenges`
--
ALTER TABLE `challenges`
  MODIFY `challenge_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `challenge_participants`
--
ALTER TABLE `challenge_participants`
  MODIFY `participant_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT for table `eco_points`
--
ALTER TABLE `eco_points`
  MODIFY `point_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=140;

--
-- AUTO_INCREMENT for table `recycling_records`
--
ALTER TABLE `recycling_records`
  MODIFY `record_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=75;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `role_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `submission_verifications`
--
ALTER TABLE `submission_verifications`
  MODIFY `verification_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=56;

--
-- AUTO_INCREMENT for table `upcycling_projects`
--
ALTER TABLE `upcycling_projects`
  MODIFY `project_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT for table `user_badges`
--
ALTER TABLE `user_badges`
  MODIFY `user_badge_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `challenge_participants`
--
ALTER TABLE `challenge_participants`
  ADD CONSTRAINT `challenge_participants_ibfk_1` FOREIGN KEY (`challenge_id`) REFERENCES `challenges` (`challenge_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `challenge_participants_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `eco_points`
--
ALTER TABLE `eco_points`
  ADD CONSTRAINT `eco_points_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `recycling_records`
--
ALTER TABLE `recycling_records`
  ADD CONSTRAINT `recycling_records_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `submission_verifications`
--
ALTER TABLE `submission_verifications`
  ADD CONSTRAINT `submission_verifications_ibfk_1` FOREIGN KEY (`record_id`) REFERENCES `recycling_records` (`record_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `submission_verifications_ibfk_2` FOREIGN KEY (`moderator_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `upcycling_projects`
--
ALTER TABLE `upcycling_projects`
  ADD CONSTRAINT `upcycling_projects_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`) ON UPDATE CASCADE;

--
-- Constraints for table `user_badges`
--
ALTER TABLE `user_badges`
  ADD CONSTRAINT `user_badges_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_badges_ibfk_2` FOREIGN KEY (`badge_id`) REFERENCES `badges` (`badge_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
