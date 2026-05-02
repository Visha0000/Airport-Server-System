-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 16, 2025 at 05:28 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `airport_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `audit_log`
--

CREATE TABLE `audit_log` (
  `log_id` bigint(20) NOT NULL,
  `entity_type` enum('SEAT','BAGGAGE','PASSENGER','FLIGHT') NOT NULL,
  `entity_id` int(11) NOT NULL,
  `operation` varchar(50) NOT NULL,
  `payload` text DEFAULT NULL,
  `performed_by` varchar(50) NOT NULL,
  `performed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `kiosk_id` varchar(50) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `audit_log`
--

INSERT INTO `audit_log` (`log_id`, `entity_type`, `entity_id`, `operation`, `payload`, `performed_by`, `performed_at`, `kiosk_id`, `ip_address`) VALUES
(5, 'SEAT', 1, 'RESERVE', 'seat:5E,passenger:1001', 'KIOSK', '2025-11-16 15:04:57', NULL, NULL),
(6, 'SEAT', 1, 'RESERVE', 'seat:5D,passenger:1002', 'KIOSK', '2025-11-16 15:05:20', NULL, NULL),
(7, 'BAGGAGE', 1, 'ADD', 'tag:AA123_1001_30728', 'SYSTEM', '2025-11-16 15:05:34', NULL, NULL),
(8, 'BAGGAGE', 2, 'ADD', 'tag:UA456_1003_54632', 'SYSTEM', '2025-11-16 15:35:57', NULL, NULL),
(9, 'SEAT', 2, 'RESERVE', 'seat:1D,passenger:1003', 'KIOSK', '2025-11-16 15:36:00', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `baggage`
--

CREATE TABLE `baggage` (
  `baggage_id` int(11) NOT NULL,
  `flight_id` int(11) NOT NULL,
  `passenger_id` int(11) NOT NULL,
  `tag_number` varchar(50) NOT NULL,
  `status` enum('CHECKED_IN','LOADED','IN_TRANSIT','ARRIVED','DELIVERED') DEFAULT 'CHECKED_IN',
  `check_in_time` datetime DEFAULT current_timestamp(),
  `version` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `baggage`
--

INSERT INTO `baggage` (`baggage_id`, `flight_id`, `passenger_id`, `tag_number`, `status`, `check_in_time`, `version`) VALUES
(1, 1, 1001, 'AA123_1001_22691', 'CHECKED_IN', '2025-11-16 22:45:24', 0),
(2, 1, 1001, 'AA123_1001_30728', 'CHECKED_IN', '2025-11-16 23:05:34', 0),
(3, 2, 1003, 'UA456_1003_54632', 'CHECKED_IN', '2025-11-16 23:35:57', 0);

-- --------------------------------------------------------

--
-- Table structure for table `flight`
--

CREATE TABLE `flight` (
  `flight_id` int(11) NOT NULL,
  `flight_number` varchar(10) NOT NULL,
  `from_airport` varchar(3) NOT NULL,
  `to_airport` varchar(3) NOT NULL,
  `gate` varchar(10) DEFAULT NULL,
  `departure_time` datetime NOT NULL,
  `arrival_time` datetime NOT NULL,
  `status` enum('SCHEDULED','BOARDING','DEPARTED','ARRIVED','CANCELLED') DEFAULT 'SCHEDULED',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `version` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `flight`
--

INSERT INTO `flight` (`flight_id`, `flight_number`, `from_airport`, `to_airport`, `gate`, `departure_time`, `arrival_time`, `status`, `created_at`, `updated_at`, `version`) VALUES
(1, 'AA123', 'JFK', 'LAX', 'A12', '2024-01-15 08:00:00', '2024-01-15 11:00:00', 'SCHEDULED', '2025-11-16 13:47:16', '2025-11-16 14:37:10', 0),
(2, 'UA456', 'LAX', 'ORD', 'B05', '2024-01-15 14:30:00', '2024-01-15 20:00:00', 'SCHEDULED', '2025-11-16 13:47:16', '2025-11-16 14:37:10', 0),
(3, 'DL789', 'ATL', 'MIA', 'C18', '2024-01-15 09:15:00', '2024-01-15 11:45:00', 'SCHEDULED', '2025-11-16 13:47:16', '2025-11-16 14:37:10', 0);

-- --------------------------------------------------------

--
-- Table structure for table `passenger`
--

CREATE TABLE `passenger` (
  `passenger_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `pnr` varchar(10) DEFAULT NULL,
  `passport` varchar(10) NOT NULL,
  `flight_id` int(11) NOT NULL,
  `check_in_status` enum('NOT_CHECKED_IN','CHECKED_IN','BOARDED') DEFAULT 'NOT_CHECKED_IN',
  `check_in_time` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `version` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `passenger`
--

INSERT INTO `passenger` (`passenger_id`, `name`, `pnr`, `passport`, `flight_id`, `check_in_status`, `check_in_time`, `created_at`, `version`) VALUES
(1001, 'John Smith', 'ABC123', 'ABC123', 1, 'CHECKED_IN', '2025-11-17 00:25:37', '2025-11-16 13:48:59', 0),
(1002, 'Maria Garcia', 'DEF456', 'DEF456', 1, 'CHECKED_IN', '2025-11-17 00:26:14', '2025-11-16 13:48:59', 0),
(1003, 'David Johnson', 'GHI789', 'GHI789', 2, 'CHECKED_IN', '2025-11-17 00:26:23', '2025-11-16 13:48:59', 0),
(1004, 'Sarah Johnson', 'JKL012', 'JKL012', 1, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:01', 0),
(1005, 'Michael Brown', 'MNO345', 'MNO345', 1, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:01', 0),
(1006, 'Emily Davis', 'PQR678', 'PQR678', 1, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:01', 0),
(1007, 'Robert Wilson', 'STU901', 'STU901', 1, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:01', 0),
(1008, 'Jennifer Miller', 'VWX234', 'VWX234', 1, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:01', 0),
(1009, 'William Taylor', 'YZA567', 'YZA567', 1, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:01', 0),
(1010, 'Lisa Anderson', 'BCD890', 'BCD890', 1, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:01', 0),
(1011, 'Christopher Thomas', 'EFG123', 'EFG123', 1, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:01', 0),
(1012, 'Amanda Jackson', 'HIJ456', 'HIJ456', 1, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:01', 0),
(1013, 'Daniel White', 'KLM789', 'KLM789', 1, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:01', 0),
(1014, 'Michelle Harris', 'NOP012', 'NOP012', 2, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:01', 0),
(1015, 'Kevin Martin', 'QRS345', 'QRS345', 2, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:01', 0),
(1016, 'Jessica Thompson', 'TUV678', 'TUV678', 2, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:01', 0),
(1017, 'Brian Garcia', 'WXY901', 'WXY901', 2, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:01', 0),
(1018, 'Nicole Martinez', 'ZAB234', 'ZAB234', 2, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:01', 0),
(1019, 'Steven Robinson', 'CDE567', 'CDE567', 2, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:01', 0),
(1020, 'Rebecca Clark', 'FGH890', 'FGH890', 2, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:01', 0),
(1021, 'Jason Rodriguez', 'IJK123', 'IJK123', 2, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:01', 0),
(1022, 'Melissa Lewis', 'LMN456', 'LMN456', 3, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:01', 0),
(1023, 'Matthew Lee', 'OPQ789', 'OPQ789', 3, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:01', 0),
(1024, 'Stephanie Walker', 'RST012', 'RST012', 3, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:01', 0),
(1025, 'Timothy Hall', 'UVW345', 'UVW345', 3, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:01', 0),
(1026, 'Lauren Allen', 'XYZ678', 'XYZ678', 3, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:01', 0),
(1027, 'Jeffrey Young', 'ABC901', 'ABC901', 3, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:01', 0),
(1028, 'Samantha King', 'DEF234', 'DEF234', 3, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:01', 0),
(1029, 'Andrew Scott', 'GHI567', 'GHI567', 1, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:17', 0),
(1030, 'Olivia Green', 'JKL890', 'JKL890', 1, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:17', 0),
(1031, 'James Adams', 'MNO123', 'MNO123', 1, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:17', 0),
(1032, 'Sophia Nelson', 'PQR456', 'PQR456', 1, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:17', 0),
(1033, 'Benjamin Carter', 'STU789', 'STU789', 1, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:17', 0),
(1034, 'Chloe Mitchell', 'VWX012', 'VWX012', 2, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:17', 0),
(1035, 'Ethan Perez', 'YZA345', 'YZA345', 2, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:17', 0),
(1036, 'Ava Roberts', 'BCD678', 'BCD678', 2, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:17', 0),
(1037, 'Noah Turner', 'EFG901', 'EFG901', 3, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:17', 0),
(1038, 'Isabella Phillips', 'HIJ234', 'HIJ234', 3, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:17', 0),
(1039, 'Liam Campbell', 'KLM567', 'KLM567', 3, 'NOT_CHECKED_IN', NULL, '2025-11-16 15:47:17', 0);

-- --------------------------------------------------------

--
-- Table structure for table `seat`
--

CREATE TABLE `seat` (
  `seat_id` int(11) NOT NULL,
  `flight_id` int(11) NOT NULL,
  `seat_label` varchar(5) NOT NULL,
  `status` enum('FREE','OCCUPIED','BLOCKED','MAINTENANCE') DEFAULT 'FREE',
  `passenger_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `version` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `seat`
--

INSERT INTO `seat` (`seat_id`, `flight_id`, `seat_label`, `status`, `passenger_id`, `created_at`, `updated_at`, `version`) VALUES
(22, 1, '1A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(23, 1, '1B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(24, 1, '1C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(25, 1, '1D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(26, 1, '1E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(27, 1, '1F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(28, 1, '2A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(29, 1, '2B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(30, 1, '2C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(31, 1, '2D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(32, 1, '2E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(33, 1, '2F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(34, 1, '3A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(35, 1, '3B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(36, 1, '3C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(37, 1, '3D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(38, 1, '3E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(39, 1, '3F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(40, 1, '4A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(41, 1, '4B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(42, 1, '4C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(43, 1, '4D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(44, 1, '4E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(45, 1, '4F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(46, 1, '5A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(47, 1, '5B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(48, 1, '5C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(49, 1, '5D', 'OCCUPIED', 1002, '2025-11-16 15:03:36', '2025-11-16 15:05:20', 1),
(50, 1, '5E', 'OCCUPIED', 1001, '2025-11-16 15:03:36', '2025-11-16 15:04:57', 1),
(51, 1, '5F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(52, 1, '6A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(53, 1, '6B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(54, 1, '6C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(55, 1, '6D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(56, 1, '6E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(57, 1, '6F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(58, 1, '7A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(59, 1, '7B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(60, 1, '7C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(61, 1, '7D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(62, 1, '7E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(63, 1, '7F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(64, 1, '8A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(65, 1, '8B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(66, 1, '8C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(67, 1, '8D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(68, 1, '8E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(69, 1, '8F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(70, 1, '9A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(71, 1, '9B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(72, 1, '9C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(73, 1, '9D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(74, 1, '9E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(75, 1, '9F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(76, 1, '10A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(77, 1, '10B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(78, 1, '10C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(79, 1, '10D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(80, 1, '10E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(81, 1, '10F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(82, 1, '11A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(83, 1, '11B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(84, 1, '11C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(85, 1, '11D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(86, 1, '11E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(87, 1, '11F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(88, 2, '1A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(89, 2, '1B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(90, 2, '1C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(91, 2, '1D', 'OCCUPIED', 1003, '2025-11-16 15:03:36', '2025-11-16 15:36:00', 1),
(92, 2, '1E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(93, 2, '1F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(94, 2, '2A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(95, 2, '2B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(96, 2, '2C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(97, 2, '2D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(98, 2, '2E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(99, 2, '2F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(100, 2, '3A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(101, 2, '3B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(102, 2, '3C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(103, 2, '3D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(104, 2, '3E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(105, 2, '3F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(106, 2, '4A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(107, 2, '4B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(108, 2, '4C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(109, 2, '4D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(110, 2, '4E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(111, 2, '4F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(112, 2, '5A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(113, 2, '5B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(114, 2, '5C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(115, 2, '5D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(116, 2, '5E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(117, 2, '5F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(118, 2, '6A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(119, 2, '6B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(120, 2, '6C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(121, 2, '6D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(122, 2, '6E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(123, 2, '6F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(124, 2, '7A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(125, 2, '7B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(126, 2, '7C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(127, 2, '7D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(128, 2, '7E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(129, 2, '7F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(130, 2, '8A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(131, 2, '8B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(132, 2, '8C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(133, 2, '8D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(134, 2, '8E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(135, 2, '8F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(136, 2, '9A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(137, 2, '9B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(138, 2, '9C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(139, 2, '9D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(140, 2, '9E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(141, 2, '9F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(142, 2, '10A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(143, 2, '10B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(144, 2, '10C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(145, 2, '10D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(146, 2, '10E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(147, 2, '10F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(148, 2, '11A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(149, 2, '11B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(150, 2, '11C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(151, 2, '11D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(152, 2, '11E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(153, 2, '11F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(154, 3, '1A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(155, 3, '1B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(156, 3, '1C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(157, 3, '1D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(158, 3, '1E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(159, 3, '1F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(160, 3, '2A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(161, 3, '2B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(162, 3, '2C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(163, 3, '2D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(164, 3, '2E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(165, 3, '2F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(166, 3, '3A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(167, 3, '3B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(168, 3, '3C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(169, 3, '3D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(170, 3, '3E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(171, 3, '3F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(172, 3, '4A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(173, 3, '4B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(174, 3, '4C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(175, 3, '4D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(176, 3, '4E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(177, 3, '4F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(178, 3, '5A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(179, 3, '5B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(180, 3, '5C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(181, 3, '5D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(182, 3, '5E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(183, 3, '5F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(184, 3, '6A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(185, 3, '6B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(186, 3, '6C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(187, 3, '6D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(188, 3, '6E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(189, 3, '6F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(190, 3, '7A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(191, 3, '7B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(192, 3, '7C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(193, 3, '7D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(194, 3, '7E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(195, 3, '7F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(196, 3, '8A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(197, 3, '8B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(198, 3, '8C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(199, 3, '8D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(200, 3, '8E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(201, 3, '8F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(202, 3, '9A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(203, 3, '9B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(204, 3, '9C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(205, 3, '9D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(206, 3, '9E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(207, 3, '9F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(208, 3, '10A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(209, 3, '10B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(210, 3, '10C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(211, 3, '10D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(212, 3, '10E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(213, 3, '10F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(214, 3, '11A', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(215, 3, '11B', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(216, 3, '11C', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(217, 3, '11D', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(218, 3, '11E', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0),
(219, 3, '11F', 'FREE', NULL, '2025-11-16 15:03:36', '2025-11-16 15:03:36', 0);

-- --------------------------------------------------------

--
-- Table structure for table `transaction_log`
--

CREATE TABLE `transaction_log` (
  `transaction_id` bigint(20) NOT NULL,
  `transaction_type` varchar(50) NOT NULL,
  `passenger_id` int(11) DEFAULT NULL,
  `flight_id` int(11) DEFAULT NULL,
  `seat_label` varchar(5) DEFAULT NULL,
  `baggage_tag` varchar(50) DEFAULT NULL,
  `status` enum('PENDING','COMPLETED','FAILED','ROLLED_BACK') DEFAULT 'PENDING',
  `started_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `completed_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `audit_log`
--
ALTER TABLE `audit_log`
  ADD PRIMARY KEY (`log_id`),
  ADD KEY `idx_entity` (`entity_type`,`entity_id`),
  ADD KEY `idx_operation` (`operation`),
  ADD KEY `idx_timestamp` (`performed_at`);

--
-- Indexes for table `baggage`
--
ALTER TABLE `baggage`
  ADD PRIMARY KEY (`baggage_id`),
  ADD UNIQUE KEY `tag_number` (`tag_number`),
  ADD KEY `passenger_id` (`passenger_id`),
  ADD KEY `idx_tag` (`tag_number`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_flight_passenger` (`flight_id`,`passenger_id`);

--
-- Indexes for table `flight`
--
ALTER TABLE `flight`
  ADD PRIMARY KEY (`flight_id`),
  ADD UNIQUE KEY `flight_number` (`flight_number`);

--
-- Indexes for table `passenger`
--
ALTER TABLE `passenger`
  ADD PRIMARY KEY (`passenger_id`),
  ADD KEY `idx_pnr` (`passport`),
  ADD KEY `idx_flight` (`flight_id`);

--
-- Indexes for table `seat`
--
ALTER TABLE `seat`
  ADD PRIMARY KEY (`seat_id`),
  ADD UNIQUE KEY `unique_seat_per_flight` (`flight_id`,`seat_label`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_passenger` (`passenger_id`);

--
-- Indexes for table `transaction_log`
--
ALTER TABLE `transaction_log`
  ADD PRIMARY KEY (`transaction_id`),
  ADD KEY `idx_timestamp ` (`started_at`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `audit_log`
--
ALTER TABLE `audit_log`
  MODIFY `log_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `baggage`
--
ALTER TABLE `baggage`
  MODIFY `baggage_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `flight`
--
ALTER TABLE `flight`
  MODIFY `flight_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `seat`
--
ALTER TABLE `seat`
  MODIFY `seat_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=286;

--
-- AUTO_INCREMENT for table `transaction_log`
--
ALTER TABLE `transaction_log`
  MODIFY `transaction_id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `baggage`
--
ALTER TABLE `baggage`
  ADD CONSTRAINT `baggage_ibfk_1` FOREIGN KEY (`flight_id`) REFERENCES `flight` (`flight_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `baggage_ibfk_2` FOREIGN KEY (`passenger_id`) REFERENCES `passenger` (`passenger_id`) ON DELETE CASCADE;

--
-- Constraints for table `passenger`
--
ALTER TABLE `passenger`
  ADD CONSTRAINT `passenger_ibfk_1` FOREIGN KEY (`flight_id`) REFERENCES `flight` (`flight_id`) ON DELETE CASCADE;

--
-- Constraints for table `seat`
--
ALTER TABLE `seat`
  ADD CONSTRAINT `seat_ibfk_1` FOREIGN KEY (`flight_id`) REFERENCES `flight` (`flight_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `seat_ibfk_2` FOREIGN KEY (`passenger_id`) REFERENCES `passenger` (`passenger_id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
