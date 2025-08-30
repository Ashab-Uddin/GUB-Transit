-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:4306
-- Generation Time: Aug 23, 2025 at 08:34 AM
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
-- Database: `gub transport`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_staff`
--

CREATE TABLE `admin_staff` (
  `admin_id` int(11) NOT NULL,
  `id_number` varchar(50) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `email` varchar(120) NOT NULL,
  `section` varchar(100) DEFAULT NULL,
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active'
) ;

--
-- Dumping data for table `admin_staff`
--

INSERT INTO `admin_staff` (`admin_id`, `id_number`, `full_name`, `phone`, `email`, `section`, `status`) VALUES
(1, '0001', 'Rana', '01610000001', 'rana@gub.edu', 'Registrar', 'Active'),
(2, '0002', 'Rafa', '01610000002', 'rafa@gub.edu', 'Accounts', 'Active'),
(3, '0003', 'Larin', '01610000003', 'larin@gub.edu', 'HR', 'Active'),
(4, '0004', 'Arin', '01610000004', 'arin@gub.edu', 'Transport', 'Active'),
(5, '0005', 'Badal', '01610000005', 'badal@gub.edu', 'Exam', 'Active'),
(6, '0006', 'Babul', '01610000006', 'babul@gub.edu', 'IT', 'Active'),
(7, '0007', 'Koila', '01610000007', 'koila@gub.edu', 'Library', 'Active'),
(8, '0008', 'Kosmas', '01610000008', 'kosmas@gub.edu', 'Store', 'Active'),
(9, '0009', 'Tania', '01610000009', 'tania@gub.edu', 'Medical', 'Active'),
(10, '0010', 'Amin', '01610000010', 'amin@gub.edu', 'Maintenance', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `drivers`
--

CREATE TABLE `drivers` (
  `driver_id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `license_number` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `drivers`
--

INSERT INTO `drivers` (`driver_id`, `full_name`, `phone`, `license_number`) VALUES
(1, 'Rohim', '01300100001', 'LIC-DRV-0001'),
(2, 'Korim', '01300100002', 'LIC-DRV-0002'),
(3, 'Abrar', '01300100003', 'LIC-DRV-0003'),
(4, 'Jashim', '01300100004', 'LIC-DRV-0004'),
(5, 'Sohel', '01300100005', 'LIC-DRV-0005'),
(6, 'Topu', '01300100006', 'LIC-DRV-0006'),
(7, 'Imran', '01300100007', 'LIC-DRV-0007'),
(8, 'Tarikul', '01300100008', 'LIC-DRV-0008'),
(9, 'Modabbir', '01300100009', 'LIC-DRV-0009'),
(10, 'Jashim', '01300100010', 'LIC-DRV-0010');

-- --------------------------------------------------------

--
-- Table structure for table `faculty`
--

CREATE TABLE `faculty` (
  `faculty_id` int(11) NOT NULL,
  `id_number` varchar(50) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `email` varchar(120) NOT NULL,
  `department` varchar(100) NOT NULL,
  `designation` varchar(100) DEFAULT NULL,
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active'
) ;

--
-- Dumping data for table `faculty`
--

INSERT INTO `faculty` (`faculty_id`, `id_number`, `full_name`, `phone`, `email`, `department`, `designation`, `status`) VALUES
(1, '0001', 'Faruk', '01910000001', 'faruk@gub.edu', 'CSE', 'Professor', 'Active'),
(2, '0002', 'Jomir', '01910000002', 'jomir@gub.edu', 'EEE', 'Associate Prof', 'Active'),
(3, '0003', 'Mashuk', '01910000003', 'mashuk@gub.edu', 'BBA', 'Assistant Prof', 'Active'),
(4, '0004', 'Moztafa', '01910000004', 'moztafa@gub.edu', 'ENG', 'Lecturer', 'Active'),
(5, '0005', 'Tabassum', '01910000005', 'tabassum@gub.edu', 'CSE', 'Professor', 'Active'),
(6, '0006', 'Tasfia', '01910000006', 'tasfia@gub.edu', 'EEE', 'Associate Prof', 'Active'),
(7, '0007', 'Taifee', '01910000007', 'taifee@gub.edu', 'LAW', 'Assistant Prof', 'Active'),
(8, '0008', 'Talha', '01910000008', 'talha@gub.edu', 'BBA', 'Lecturer', 'Active'),
(9, '0009', 'Nazma', '01910000009', 'nazma@gub.edu', 'ENG', 'Lecturer', 'Active'),
(10, '0010', 'Naimul hasan', '01910000010', 'naimulhasan@gub.edu', 'CSE', 'Professor', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `fuel_consumptions`
--

CREATE TABLE `fuel_consumptions` (
  `consumption_id` int(11) NOT NULL,
  `trip_id` int(11) NOT NULL,
  `vehicle_id` int(11) NOT NULL,
  `fuel_type` enum('Diesel','Petrol','Electric') NOT NULL,
  `log_dt` datetime NOT NULL,
  `liters_used` decimal(10,2) NOT NULL CHECK (`liters_used` > 0),
  `note` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fuel_consumptions`
--

INSERT INTO `fuel_consumptions` (`consumption_id`, `trip_id`, `vehicle_id`, `fuel_type`, `log_dt`, `liters_used`, `note`) VALUES
(31, 1, 1, 'Diesel', '2025-07-12 13:00:00', 8.50, 'Run AM'),
(32, 1, 1, 'Diesel', '2025-07-12 17:00:00', 12.00, 'Return'),
(33, 2, 2, 'Diesel', '2025-07-12 13:10:00', 9.00, 'Run AM'),
(34, 2, 2, 'Diesel', '2025-07-12 17:10:00', 11.00, 'Return'),
(35, 3, 3, 'Electric', '2025-07-12 13:20:00', 28.00, 'AM'),
(36, 3, 3, 'Electric', '2025-07-12 17:20:00', 32.00, 'PM'),
(37, 4, 4, 'Petrol', '2025-07-12 12:50:00', 6.00, 'AM'),
(38, 5, 5, 'Diesel', '2025-07-12 13:40:00', 7.50, 'AM'),
(39, 6, 6, 'Diesel', '2025-07-12 13:50:00', 8.00, 'AM'),
(40, 7, 7, 'Diesel', '2025-07-12 14:00:00', 8.00, 'AM');

--
-- Triggers `fuel_consumptions`
--
DELIMITER $$
CREATE TRIGGER `trg_inventory_after_consumption` AFTER INSERT ON `fuel_consumptions` FOR EACH ROW BEGIN

  IF NEW.liters_used IS NULL OR NEW.liters_used <= 0 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Consumed liters must be a positive number';
  END IF;

 
  UPDATE fuel_inventory
     SET liters_on_hand = liters_on_hand - NEW.liters_used
   WHERE vehicle_id     = NEW.vehicle_id
     AND fuel_type      = NEW.fuel_type
     AND liters_on_hand >= NEW.liters_used;


  IF ROW_COUNT() = 0 THEN
    IF EXISTS (
         SELECT 1
           FROM fuel_inventory
          WHERE vehicle_id = NEW.vehicle_id
            AND fuel_type  = NEW.fuel_type
       ) THEN
      SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient fuel inventory for this vehicle/fuel_type';
    ELSE
      SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Fuel inventory row missing for this vehicle/fuel_type';
    END IF;
  END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `fuel_inventory`
--

CREATE TABLE `fuel_inventory` (
  `vehicle_id` int(11) NOT NULL,
  `fuel_type` enum('Diesel','Petrol','Electric') NOT NULL,
  `liters_on_hand` decimal(12,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fuel_inventory`
--

INSERT INTO `fuel_inventory` (`vehicle_id`, `fuel_type`, `liters_on_hand`) VALUES
(6, 'Diesel', 20.00),
(6, 'Petrol', 0.00),
(7, 'Diesel', 0.00),
(7, 'Petrol', 0.00),
(8, 'Diesel', 0.00),
(8, 'Petrol', 0.00),
(9, 'Diesel', 0.00),
(9, 'Petrol', 0.00),
(10, 'Diesel', 0.00),
(10, 'Petrol', 0.00);

-- --------------------------------------------------------

--
-- Table structure for table `fuel_purchases`
--

CREATE TABLE `fuel_purchases` (
  `purchase_id` int(11) NOT NULL,
  `vehicle_id` int(11) NOT NULL,
  `purchase_dt` datetime NOT NULL,
  `fuel_type` enum('Diesel','Petrol','Electric') NOT NULL,
  `liters` decimal(10,2) NOT NULL CHECK (`liters` > 0),
  `total_cost` decimal(10,2) NOT NULL CHECK (`total_cost` > 0),
  `supplier` varchar(120) DEFAULT NULL,
  `invoice_no` varchar(60) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fuel_purchases`
--

INSERT INTO `fuel_purchases` (`purchase_id`, `vehicle_id`, `purchase_dt`, `fuel_type`, `liters`, `total_cost`, `supplier`, `invoice_no`) VALUES
(1, 1, '2025-07-10 09:00:00', 'Diesel', 120.00, 14400.00, 'FuelCo', 'INV-1001'),
(2, 1, '2025-07-11 18:00:00', 'Diesel', 80.00, 9600.00, 'FuelCo', 'INV-1002'),
(3, 2, '2025-07-10 09:30:00', 'Diesel', 100.00, 12000.00, 'FuelCo', 'INV-2001'),
(4, 2, '2025-07-11 19:00:00', 'Diesel', 50.00, 6000.00, 'FuelCo', 'INV-2002'),
(5, 3, '2025-07-10 08:00:00', 'Electric', 200.00, 5000.00, 'Grid', 'E-3001'),
(6, 3, '2025-07-11 20:00:00', 'Electric', 100.00, 2500.00, 'Grid', 'E-3002'),
(7, 4, '2025-07-10 10:00:00', 'Petrol', 60.00, 7800.00, 'FuelCo', 'INV-4001'),
(8, 4, '2025-07-11 21:00:00', 'Petrol', 40.00, 5200.00, 'FuelCo', 'INV-4002'),
(9, 5, '2025-07-10 11:00:00', 'Diesel', 90.00, 10800.00, 'FuelCo', 'INV-5001'),
(10, 5, '2025-07-11 22:00:00', 'Diesel', 10.00, 1200.00, 'FuelCo', 'INV-5002'),
(11, 1, '2025-07-10 09:00:00', 'Diesel', 120.00, 14400.00, 'FuelCo', 'INV-1001'),
(12, 1, '2025-07-11 18:00:00', 'Diesel', 80.00, 9600.00, 'FuelCo', 'INV-1002'),
(13, 2, '2025-07-10 09:30:00', 'Diesel', 100.00, 12000.00, 'FuelCo', 'INV-2001'),
(14, 2, '2025-07-11 19:00:00', 'Diesel', 50.00, 6000.00, 'FuelCo', 'INV-2002'),
(15, 3, '2025-07-10 08:00:00', 'Electric', 200.00, 5000.00, 'Grid', 'E-3001'),
(16, 3, '2025-07-11 20:00:00', 'Electric', 100.00, 2500.00, 'Grid', 'E-3002'),
(17, 4, '2025-07-10 10:00:00', 'Petrol', 60.00, 7800.00, 'FuelCo', 'INV-4001'),
(18, 4, '2025-07-11 21:00:00', 'Petrol', 40.00, 5200.00, 'FuelCo', 'INV-4002'),
(19, 5, '2025-07-10 11:00:00', 'Diesel', 90.00, 10800.00, 'FuelCo', 'INV-5001'),
(20, 5, '2025-07-11 22:00:00', 'Diesel', 10.00, 1200.00, 'FuelCo', 'INV-5002'),
(21, 6, '2025-07-13 09:00:00', 'Diesel', 20.00, 2400.00, 'FuelCo', 'TEST-PUR-0001');

--
-- Triggers `fuel_purchases`
--
DELIMITER $$
CREATE TRIGGER `trg_inventory_after_purchase` AFTER INSERT ON `fuel_purchases` FOR EACH ROW BEGIN
  IF NEW.liters IS NULL OR NEW.liters <= 0 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Purchase liters must be a positive number';
  END IF;

INSERT INTO fuel_inventory (vehicle_id, fuel_type, liters_on_hand)
VALUES (NEW.vehicle_id, NEW.fuel_type, NEW.liters)
ON DUPLICATE KEY UPDATE liters_on_hand = liters_on_hand + NEW.liters;

END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `helpers`
--

CREATE TABLE `helpers` (
  `helper_id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `helpers`
--

INSERT INTO `helpers` (`helper_id`, `full_name`, `phone`) VALUES
(1, 'Adbullah', '01700100001'),
(2, 'Ibrahim', '01700100002'),
(3, 'Mobarok', '01700100003'),
(4, 'Rahanul', '01700100004'),
(5, 'Raju', '01700100005'),
(6, 'Ramjan', '01700100006'),
(7, 'Rafiq', '01700100007'),
(8, 'Reduan', '01700100008'),
(9, 'Rahmot', '01700100009'),
(10, 'Rostom ali', '01700100010');

-- --------------------------------------------------------

--
-- Table structure for table `mls_staff`
--

CREATE TABLE `mls_staff` (
  `mls_id` int(11) NOT NULL,
  `id_number` varchar(50) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `email` varchar(120) NOT NULL,
  `section` varchar(100) DEFAULT NULL,
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active'
) ;

--
-- Dumping data for table `mls_staff`
--

INSERT INTO `mls_staff` (`mls_id`, `id_number`, `full_name`, `phone`, `email`, `section`, `status`) VALUES
(1, '0001', 'MLS A', '01510000001', 'm0001@gub.edu', 'Admin-1', 'Active'),
(2, '0002', 'MLS B', '01510000002', 'm0002@gub.edu', 'Admin-2', 'Active'),
(3, '0003', 'MLS C', '01510000003', 'm0003@gub.edu', 'Admin-3', 'Active'),
(4, '0004', 'MLS D', '01510000004', 'm0004@gub.edu', 'Admin-4', 'Active'),
(5, '0005', 'MLS E', '01510000005', 'm0005@gub.edu', 'Admin-5', 'Active'),
(6, '0006', 'MLS F', '01510000006', 'm0006@gub.edu', 'Admin-6', 'Active'),
(7, '0007', 'MLS G', '01510000007', 'm0007@gub.edu', 'Admin-7', 'Active'),
(8, '0008', 'MLS H', '01510000008', 'm0008@gub.edu', 'Admin-8', 'Active'),
(9, '0009', 'MLS I', '01510000009', 'm0009@gub.edu', 'Admin-9', 'Active'),
(10, '0010', 'MLS J', '01510000010', 'm0010@gub.edu', 'Admin-10', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `passenger_registry`
--

CREATE TABLE `passenger_registry` (
  `registry_id` int(11) NOT NULL,
  `category` enum('Student','Faculty','AdminStaff','MLSStaff') NOT NULL,
  `ref_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `passenger_registry`
--

INSERT INTO `passenger_registry` (`registry_id`, `category`, `ref_id`) VALUES
(1, 'Student', 1),
(2, 'Student', 2),
(3, 'Student', 3),
(4, 'Student', 4),
(5, 'Student', 5),
(6, 'Student', 6),
(7, 'Faculty', 1),
(8, 'Faculty', 2),
(9, 'Faculty', 3),
(10, 'Faculty', 4);

--
-- Triggers `passenger_registry`
--
DELIMITER $$
CREATE TRIGGER `trg_registry_check_ins` BEFORE INSERT ON `passenger_registry` FOR EACH ROW BEGIN
  CASE NEW.category
    WHEN 'Student' THEN
      IF NOT EXISTS (SELECT 1 FROM students WHERE student_id = NEW.ref_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid Student ref_id';
      END IF;

    WHEN 'Faculty' THEN
      IF NOT EXISTS (SELECT 1 FROM faculty WHERE faculty_id = NEW.ref_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid Faculty ref_id';
      END IF;

    WHEN 'AdminStaff' THEN
      IF NOT EXISTS (SELECT 1 FROM admin_staff WHERE admin_id = NEW.ref_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid AdminStaff ref_id';
      END IF;

    WHEN 'MLSStaff' THEN
      IF NOT EXISTS (SELECT 1 FROM mls_staff WHERE mls_id = NEW.ref_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid MLSStaff ref_id';
      END IF;

    ELSE
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Unknown category in passenger_registry';
  END CASE;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_registry_check_upd` BEFORE UPDATE ON `passenger_registry` FOR EACH ROW BEGIN
  CASE NEW.category
    WHEN 'Student' THEN
      IF NOT EXISTS (SELECT 1 FROM students WHERE student_id = NEW.ref_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid Student ref_id';
      END IF;

    WHEN 'Faculty' THEN
      IF NOT EXISTS (SELECT 1 FROM faculty WHERE faculty_id = NEW.ref_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid Faculty ref_id';
      END IF;

    WHEN 'AdminStaff' THEN
      IF NOT EXISTS (SELECT 1 FROM admin_staff WHERE admin_id = NEW.ref_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid AdminStaff ref_id';
      END IF;

    WHEN 'MLSStaff' THEN
      IF NOT EXISTS (SELECT 1 FROM mls_staff WHERE mls_id = NEW.ref_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid MLSStaff ref_id';
      END IF;

    ELSE
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Unknown category in passenger_registry';
  END CASE;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `pickup_points`
--

CREATE TABLE `pickup_points` (
  `pickup_id` int(11) NOT NULL,
  `route_id` int(11) NOT NULL,
  `point_name` varchar(120) NOT NULL,
  `seq_no` int(11) NOT NULL,
  `pickup_time` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pickup_points`
--

INSERT INTO `pickup_points` (`pickup_id`, `route_id`, `point_name`, `seq_no`, `pickup_time`) VALUES
(1, 1, 'Stop 1 -Shewrapara-GUB City Info Center', 1, '07:00:00'),
(2, 1, 'Stop 2 - Mirpur-10 - Metro Rail Stoppage', 2, '07:20:00'),
(3, 1, 'Stop 3 - Mirpur-12 - Mirpur Ceramic Gate', 3, '07:40:00'),
(4, 1, 'Stop 4 - Kalshi - Jatri Chawni (Kalsi Mor)', 4, '08:00:00'),
(5, 1, 'Stop 5 - Kuril - BRTC Bus Stoppage ', 5, '08:10:00'),
(6, 1, 'Stop 6 - GUB Campus', 6, '08:25:00');

-- --------------------------------------------------------

--
-- Table structure for table `routes`
--

CREATE TABLE `routes` (
  `route_id` int(11) NOT NULL,
  `route_name` varchar(100) NOT NULL,
  `is_campus` tinyint(1) NOT NULL DEFAULT 0,
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `routes`
--

INSERT INTO `routes` (`route_id`, `route_name`, `is_campus`, `status`) VALUES
(1, 'Route – 1', 0, 'Active'),
(2, 'Route – 2', 0, 'Active'),
(3, 'Route – 3', 0, 'Active'),
(4, 'Route – 4', 0, 'Active'),
(5, 'Route – 5', 0, 'Active'),
(6, 'Route – 6', 0, 'Active'),
(7, 'Route – 7', 0, 'Active'),
(8, 'Route – 8', 0, 'Active'),
(9, 'Route – 9', 0, 'Active'),
(10, 'Route – 10', 0, 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `student_id` int(11) NOT NULL,
  `id_number` varchar(50) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `email` varchar(120) NOT NULL,
  `department` varchar(100) NOT NULL,
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active'
) ;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`student_id`, `id_number`, `full_name`, `phone`, `email`, `department`, `status`) VALUES
(1, '0001', 'Ashab Uddin', '01810000001', 'ashab@gub.edu', 'CSE', 'Active'),
(2, '0002', 'Ashraf Mahmoud', '01810000002', 'ashraf@gub.edu', 'EEE', 'Active'),
(3, '0003', 'Rahanul', '01810000003', 'rahanul@gub.edu', 'BBA', 'Active'),
(4, '0004', 'Rafi Sha', '01810000004', 'rafisha@gub.edu', 'CSE', 'Active'),
(5, '0005', 'Sishir', '01810000005', 'sishir@gub.edu', 'LAW', 'Active'),
(6, '0006', 'Tasrif', '01810000006', 'tasrif@gub.edu', 'ENG', 'Active'),
(7, '0007', 'Topu', '01810000007', 'topu@gub.edu', 'CSE', 'Active'),
(8, '0008', 'Mansur', '01810000008', 'mansur@gub.edu', 'EEE', 'Active'),
(9, '0009', 'Mona', '01810000009', 'mona@gub.edu', 'BBA', 'Active'),
(10, '0010', 'Mofiz', '01810000010', 'mofiz@gub.edu', 'CSE', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `trips`
--

CREATE TABLE `trips` (
  `trip_id` int(11) NOT NULL,
  `route_id` int(11) NOT NULL,
  `vehicle_id` int(11) NOT NULL,
  `service_date` date NOT NULL,
  `start_time` time NOT NULL,
  `campus_return` time NOT NULL,
  `remarks` varchar(255) DEFAULT NULL
) ;

--
-- Dumping data for table `trips`
--

INSERT INTO `trips` (`trip_id`, `route_id`, `vehicle_id`, `service_date`, `start_time`, `campus_return`, `remarks`) VALUES
(1, 1, 1, '2025-07-12', '07:00:00', '04:45:00', 'Regular AM'),
(2, 2, 2, '2025-07-12', '07:05:00', '04:45:00', 'Regular AM'),
(3, 3, 3, '2025-07-12', '07:10:00', '04:45:00', 'Electric'),
(4, 4, 4, '2025-07-12', '07:15:00', '04:45:00', 'Microbus'),
(5, 5, 5, '2025-07-12', '07:20:00', '04:45:00', 'Regular AM'),
(6, 6, 6, '2025-07-12', '07:25:00', '04:45:00', 'Regular AM'),
(7, 7, 7, '2025-07-12', '07:30:00', '04:45:00', 'Regular AM'),
(8, 8, 8, '2025-07-12', '07:35:00', '04:45:00', 'Microbus'),
(9, 9, 9, '2025-07-12', '07:40:00', '04:45:00', 'Regular AM'),
(10, 10, 10, '2025-07-12', '07:45:00', '04:45:00', 'Regular AM');

-- --------------------------------------------------------

--
-- Table structure for table `trip_pickups`
--

CREATE TABLE `trip_pickups` (
  `trip_pickup_id` int(11) NOT NULL,
  `trip_id` int(11) NOT NULL,
  `pickup_id` int(11) NOT NULL,
  `seq_no` int(11) NOT NULL,
  `pickup_time` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `trip_pickups`
--

INSERT INTO `trip_pickups` (`trip_pickup_id`, `trip_id`, `pickup_id`, `seq_no`, `pickup_time`) VALUES
(7, 1, 1, 1, '07:00:00'),
(8, 1, 2, 2, '07:20:00'),
(9, 1, 3, 3, '07:40:00'),
(10, 1, 4, 4, '08:00:00'),
(11, 1, 5, 5, '08:10:00'),
(12, 1, 6, 6, '08:25:00');

--
-- Triggers `trip_pickups`
--
DELIMITER $$
CREATE TRIGGER `trip_pickups_time_order` BEFORE INSERT ON `trip_pickups` FOR EACH ROW BEGIN
  DECLARE v_prev TIME;

  -- new pickup_time is not NULL 
  IF NEW.pickup_time IS NOT NULL THEN
    -- find the latest or biggest time for this trip_id
    SELECT MAX(pickup_time)
      INTO v_prev
      FROM trip_pickups
     WHERE trip_id = NEW.trip_id;

    -- if v_prev time > new time hole create a error
    IF v_prev IS NOT NULL AND NEW.pickup_time < v_prev THEN
      SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'pickup_time must be non-decreasing within a trip';
    END IF;
  END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trip_pickups_validate` BEFORE INSERT ON `trip_pickups` FOR EACH ROW BEGIN

  -- trip id and pickup_id must be same as route
  IF NOT EXISTS (
      SELECT 1
      FROM trips t
      JOIN pickup_points p ON p.route_id = t.route_id
      WHERE t.trip_id = NEW.trip_id
        AND p.pickup_id = NEW.pickup_id
  ) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Pickup point does not belong to the trip route (trip_id/pickup_id mismatch)';
  END IF;

    -- seq_no must positive
    
  IF NEW.seq_no IS NULL OR NEW.seq_no < 1 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'seq_no must be a positive integer';
  END IF;

  -- no duplicate sequence
  IF EXISTS (
      SELECT 1
      FROM trip_pickups tp
      WHERE tp.trip_id = NEW.trip_id
        AND tp.seq_no  = NEW.seq_no
      LIMIT 1
  ) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Duplicate seq_no for this trip';
  END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `vehicles`
--

CREATE TABLE `vehicles` (
  `vehicle_id` int(11) NOT NULL,
  `vehicle_number` varchar(40) NOT NULL,
  `license_plate` varchar(40) NOT NULL,
  `vehicle_type` enum('Bus','Microbus','Electric Bus') NOT NULL,
  `capacity` int(11) NOT NULL CHECK (`capacity` > 0),
  `driver_id` int(11) NOT NULL,
  `helper_id` int(11) DEFAULT NULL,
  `is_in_campus` tinyint(1) NOT NULL DEFAULT 0,
  `status` enum('Active','Inactive','Maintenance') NOT NULL DEFAULT 'Active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vehicles`
--

INSERT INTO `vehicles` (`vehicle_id`, `vehicle_number`, `license_plate`, `vehicle_type`, `capacity`, `driver_id`, `helper_id`, `is_in_campus`, `status`) VALUES
(1, 'BUS-001', 'DM-0001', 'Bus', 50, 1, 1, 0, 'Active'),
(2, 'BUS-002', 'DM-0002', 'Bus', 50, 2, 2, 0, 'Active'),
(3, 'ELEC-003', 'DM-0003', 'Electric Bus', 40, 3, 3, 0, 'Active'),
(4, 'MB-004', 'DM-0004', 'Microbus', 20, 4, 4, 0, 'Active'),
(5, 'BUS-005', 'DM-0005', 'Bus', 50, 5, 5, 0, 'Active'),
(6, 'BUS-006', 'DM-0006', 'Bus', 50, 6, 6, 0, 'Active'),
(7, 'BUS-007', 'DM-0007', 'Bus', 50, 7, 7, 0, 'Active'),
(8, 'MB-008', 'DM-0008', 'Microbus', 22, 8, 8, 0, 'Active'),
(9, 'BUS-009', 'DM-0009', 'Bus', 48, 9, 9, 0, 'Active'),
(10, 'BUS-010', 'DM-0010', 'Bus', 52, 10, 10, 0, 'Active');

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_registered_members`
-- (See below for the actual view)
--
CREATE TABLE `v_registered_members` (
`registry_id` int(11)
,`category` enum('Student','Faculty','AdminStaff','MLSStaff')
,`ref_id` int(11)
,`id_number` varchar(50)
,`full_name` varchar(100)
,`email` varchar(120)
,`phone` varchar(20)
,`unit` varchar(100)
,`member_status` varchar(8)
);

-- --------------------------------------------------------

--
-- Structure for view `v_registered_members`
--
DROP TABLE IF EXISTS `v_registered_members`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_registered_members`  AS SELECT `pr`.`registry_id` AS `registry_id`, `pr`.`category` AS `category`, `pr`.`ref_id` AS `ref_id`, coalesce(`s`.`id_number`,`f`.`id_number`,`a`.`id_number`,`m`.`id_number`) AS `id_number`, coalesce(`s`.`full_name`,`f`.`full_name`,`a`.`full_name`,`m`.`full_name`) AS `full_name`, coalesce(`s`.`email`,`f`.`email`,`a`.`email`,`m`.`email`) AS `email`, coalesce(`s`.`phone`,`f`.`phone`,`a`.`phone`,`m`.`phone`) AS `phone`, coalesce(`s`.`department`,`f`.`department`,`a`.`section`,`m`.`section`) AS `unit`, CASE WHEN `pr`.`category` = 'Student' THEN `s`.`status` WHEN `pr`.`category` = 'Faculty' THEN `f`.`status` WHEN `pr`.`category` = 'AdminStaff' THEN `a`.`status` WHEN `pr`.`category` = 'MLSStaff' THEN `m`.`status` END AS `member_status` FROM ((((`passenger_registry` `pr` left join `students` `s` on(`pr`.`category` = 'Student' and `s`.`student_id` = `pr`.`ref_id`)) left join `faculty` `f` on(`pr`.`category` = 'Faculty' and `f`.`faculty_id` = `pr`.`ref_id`)) left join `admin_staff` `a` on(`pr`.`category` = 'AdminStaff' and `a`.`admin_id` = `pr`.`ref_id`)) left join `mls_staff` `m` on(`pr`.`category` = 'MLSStaff' and `m`.`mls_id` = `pr`.`ref_id`)) ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_staff`
--
ALTER TABLE `admin_staff`
  ADD PRIMARY KEY (`admin_id`),
  ADD UNIQUE KEY `id_number` (`id_number`);

--
-- Indexes for table `drivers`
--
ALTER TABLE `drivers`
  ADD PRIMARY KEY (`driver_id`),
  ADD UNIQUE KEY `uq_driver_license` (`license_number`);

--
-- Indexes for table `faculty`
--
ALTER TABLE `faculty`
  ADD PRIMARY KEY (`faculty_id`),
  ADD UNIQUE KEY `id_number` (`id_number`);

--
-- Indexes for table `fuel_consumptions`
--
ALTER TABLE `fuel_consumptions`
  ADD PRIMARY KEY (`consumption_id`),
  ADD KEY `idx_cons_trip_dt` (`trip_id`,`log_dt`),
  ADD KEY `fk_cons_vehicle` (`vehicle_id`);

--
-- Indexes for table `fuel_inventory`
--
ALTER TABLE `fuel_inventory`
  ADD PRIMARY KEY (`vehicle_id`,`fuel_type`),
  ADD UNIQUE KEY `uq_vehicle_fuel` (`vehicle_id`,`fuel_type`);

--
-- Indexes for table `fuel_purchases`
--
ALTER TABLE `fuel_purchases`
  ADD PRIMARY KEY (`purchase_id`),
  ADD KEY `idx_purchase_vehicle_dt` (`vehicle_id`,`purchase_dt`);

--
-- Indexes for table `helpers`
--
ALTER TABLE `helpers`
  ADD PRIMARY KEY (`helper_id`);

--
-- Indexes for table `mls_staff`
--
ALTER TABLE `mls_staff`
  ADD PRIMARY KEY (`mls_id`),
  ADD UNIQUE KEY `id_number` (`id_number`);

--
-- Indexes for table `passenger_registry`
--
ALTER TABLE `passenger_registry`
  ADD PRIMARY KEY (`registry_id`),
  ADD UNIQUE KEY `uq_category_ref` (`category`,`ref_id`),
  ADD KEY `idx_registry_category` (`category`);

--
-- Indexes for table `pickup_points`
--
ALTER TABLE `pickup_points`
  ADD PRIMARY KEY (`pickup_id`),
  ADD UNIQUE KEY `uq_route_point` (`route_id`,`point_name`),
  ADD UNIQUE KEY `uq_route_seq` (`route_id`,`seq_no`);

--
-- Indexes for table `routes`
--
ALTER TABLE `routes`
  ADD PRIMARY KEY (`route_id`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`student_id`),
  ADD UNIQUE KEY `id_number` (`id_number`);

--
-- Indexes for table `trips`
--
ALTER TABLE `trips`
  ADD PRIMARY KEY (`trip_id`),
  ADD UNIQUE KEY `uq_trip` (`route_id`,`vehicle_id`,`service_date`,`start_time`),
  ADD KEY `idx_trip_route_date` (`route_id`,`service_date`),
  ADD KEY `idx_trip_vehicle_date` (`vehicle_id`,`service_date`);

--
-- Indexes for table `trip_pickups`
--
ALTER TABLE `trip_pickups`
  ADD PRIMARY KEY (`trip_pickup_id`),
  ADD UNIQUE KEY `uq_trip_seq` (`trip_id`,`seq_no`),
  ADD UNIQUE KEY `uq_trip_stop` (`trip_id`,`pickup_id`),
  ADD KEY `fk_tp_pickup` (`pickup_id`);

--
-- Indexes for table `vehicles`
--
ALTER TABLE `vehicles`
  ADD PRIMARY KEY (`vehicle_id`),
  ADD UNIQUE KEY `license_plate` (`license_plate`),
  ADD UNIQUE KEY `uq_vehicle_number` (`vehicle_number`),
  ADD UNIQUE KEY `uq_driver_one_vehicle` (`driver_id`),
  ADD UNIQUE KEY `uq_helper_one_vehicle` (`helper_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_staff`
--
ALTER TABLE `admin_staff`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `drivers`
--
ALTER TABLE `drivers`
  MODIFY `driver_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `faculty`
--
ALTER TABLE `faculty`
  MODIFY `faculty_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fuel_consumptions`
--
ALTER TABLE `fuel_consumptions`
  MODIFY `consumption_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `fuel_purchases`
--
ALTER TABLE `fuel_purchases`
  MODIFY `purchase_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `helpers`
--
ALTER TABLE `helpers`
  MODIFY `helper_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `mls_staff`
--
ALTER TABLE `mls_staff`
  MODIFY `mls_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `passenger_registry`
--
ALTER TABLE `passenger_registry`
  MODIFY `registry_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `pickup_points`
--
ALTER TABLE `pickup_points`
  MODIFY `pickup_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `routes`
--
ALTER TABLE `routes`
  MODIFY `route_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `student_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `trips`
--
ALTER TABLE `trips`
  MODIFY `trip_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `trip_pickups`
--
ALTER TABLE `trip_pickups`
  MODIFY `trip_pickup_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `vehicles`
--
ALTER TABLE `vehicles`
  MODIFY `vehicle_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `fuel_consumptions`
--
ALTER TABLE `fuel_consumptions`
  ADD CONSTRAINT `fk_cons_trip` FOREIGN KEY (`trip_id`) REFERENCES `trips` (`trip_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_cons_vehicle` FOREIGN KEY (`vehicle_id`) REFERENCES `vehicles` (`vehicle_id`) ON UPDATE CASCADE;

--
-- Constraints for table `fuel_inventory`
--
ALTER TABLE `fuel_inventory`
  ADD CONSTRAINT `fk_inventory_vehicle` FOREIGN KEY (`vehicle_id`) REFERENCES `vehicles` (`vehicle_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `fuel_purchases`
--
ALTER TABLE `fuel_purchases`
  ADD CONSTRAINT `fk_purchase_vehicle` FOREIGN KEY (`vehicle_id`) REFERENCES `vehicles` (`vehicle_id`) ON UPDATE CASCADE;

--
-- Constraints for table `pickup_points`
--
ALTER TABLE `pickup_points`
  ADD CONSTRAINT `fk_pickup_route` FOREIGN KEY (`route_id`) REFERENCES `routes` (`route_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `trips`
--
ALTER TABLE `trips`
  ADD CONSTRAINT `fk_trip_route` FOREIGN KEY (`route_id`) REFERENCES `routes` (`route_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_trip_vehicle` FOREIGN KEY (`vehicle_id`) REFERENCES `vehicles` (`vehicle_id`) ON UPDATE CASCADE;

--
-- Constraints for table `trip_pickups`
--
ALTER TABLE `trip_pickups`
  ADD CONSTRAINT `fk_tp_pickup` FOREIGN KEY (`pickup_id`) REFERENCES `pickup_points` (`pickup_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_tp_trip` FOREIGN KEY (`trip_id`) REFERENCES `trips` (`trip_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `vehicles`
--
ALTER TABLE `vehicles`
  ADD CONSTRAINT `fk_vehicle_driver` FOREIGN KEY (`driver_id`) REFERENCES `drivers` (`driver_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_vehicle_helper` FOREIGN KEY (`helper_id`) REFERENCES `helpers` (`helper_id`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
