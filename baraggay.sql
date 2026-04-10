-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 10, 2026 at 07:21 AM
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
-- Database: `baraggay`
--

-- --------------------------------------------------------

--
-- Table structure for table `citizens`
--

CREATE TABLE `citizens` (
  `citizen_id` int(20) NOT NULL,
  `U_Id` int(20) DEFAULT NULL,
  `registration_date` datetime DEFAULT current_timestamp(),
  `approved_by` int(20) DEFAULT NULL,
  `status` varchar(20) NOT NULL,
  `photo` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `citizens`
--

INSERT INTO `citizens` (`citizen_id`, `U_Id`, `registration_date`, `approved_by`, `status`, `photo`) VALUES
(1, 7, '2026-04-08 15:51:44', NULL, 'Active', 'src/userimages/admin-logo.png'),
(2, 6, '2026-04-08 23:06:12', NULL, 'Active', 'src/userimages/admin-logo.png'),
(3, 18, '2026-04-09 15:38:27', NULL, 'Active', 'src/userimages/admin-logo.png'),
(4, 19, '2026-04-09 15:41:46', NULL, 'Active', 'src/userimages/admin-logo.png'),
(6, 28, '2026-04-10 12:25:19', NULL, 'Active', '');

-- --------------------------------------------------------

--
-- Table structure for table `documents`
--

CREATE TABLE `documents` (
  `doc_id` int(20) NOT NULL,
  `doc_type` varchar(50) NOT NULL,
  `doc_description` text DEFAULT NULL,
  `created_by` int(20) DEFAULT NULL,
  `date_created` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `documents`
--

INSERT INTO `documents` (`doc_id`, `doc_type`, `doc_description`, `created_by`, `date_created`) VALUES
(8, 'Barangay Clearance', 'A certification that a person is a resident of the barangay and has no criminal or derogatory records.', 6, '2026-04-08 13:00:50'),
(9, 'Barangay Certificate of Residency', 'Certifies that an individual has been residing within the barangay for a specified period.', 6, '2026-04-08 13:01:06'),
(10, 'Barangay Indigency Certificate', 'Issued to residents classified as low-income or indigent.', 6, '2026-04-08 13:01:20');

-- --------------------------------------------------------

--
-- Table structure for table `logs`
--

CREATE TABLE `logs` (
  `log_id` int(20) NOT NULL,
  `user_id` int(20) DEFAULT NULL,
  `action` varchar(255) NOT NULL,
  `timestamp` datetime DEFAULT current_timestamp(),
  `log_level` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `logs`
--

INSERT INTO `logs` (`log_id`, `user_id`, `action`, `timestamp`, `log_level`) VALUES
(132, 28, 'User logged in', '2026-04-10 11:01:36', 'INFO'),
(133, 6, 'User logged in', '2026-04-10 11:05:12', 'INFO'),
(134, 6, 'User logged in', '2026-04-10 11:06:57', 'INFO'),
(135, 28, 'User logged in', '2026-04-10 11:10:57', 'INFO'),
(136, 28, 'User logged in', '2026-04-10 12:00:53', 'INFO'),
(137, 28, 'User logged in', '2026-04-10 12:02:26', 'INFO'),
(138, 28, 'User logged in', '2026-04-10 12:07:41', 'INFO'),
(139, 28, 'User logged in', '2026-04-10 12:14:07', 'INFO'),
(140, 28, 'User logged in', '2026-04-10 12:14:27', 'INFO'),
(141, 28, 'User logged in', '2026-04-10 12:16:02', 'INFO'),
(142, 28, 'User logged in', '2026-04-10 12:18:06', 'INFO'),
(143, 28, 'User logged in', '2026-04-10 12:22:12', 'INFO'),
(144, 28, 'User logged in', '2026-04-10 12:23:58', 'INFO'),
(145, 28, 'User logged in', '2026-04-10 12:25:04', 'INFO'),
(146, 28, 'User logged in', '2026-04-10 12:25:35', 'INFO'),
(147, 28, 'User logged in', '2026-04-10 12:26:24', 'INFO'),
(148, 28, 'Document Request: 8 - Barangay Clearance', '2026-04-10 12:26:55', 'INFO'),
(149, 6, 'User logged in', '2026-04-10 12:27:41', 'INFO'),
(150, 28, 'User logged in', '2026-04-10 12:30:10', 'INFO'),
(151, 19, 'User logged in', '2026-04-10 12:31:48', 'INFO'),
(152, 29, 'User logged in', '2026-04-10 12:33:31', 'INFO'),
(153, 29, 'User logged in', '2026-04-10 12:34:12', 'INFO'),
(154, 29, 'User logged in', '2026-04-10 12:35:34', 'INFO'),
(155, 6, 'User logged in', '2026-04-10 12:38:02', 'INFO'),
(156, 6, 'User logged in', '2026-04-10 12:39:00', 'INFO');

-- --------------------------------------------------------

--
-- Table structure for table `requests`
--

CREATE TABLE `requests` (
  `req_id` int(20) NOT NULL,
  `citizen_id` int(20) DEFAULT NULL,
  `doc_id` int(20) DEFAULT NULL,
  `request_date` datetime DEFAULT current_timestamp(),
  `status` varchar(20) NOT NULL,
  `approved_by` int(20) DEFAULT NULL,
  `approval_date` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `requests`
--

INSERT INTO `requests` (`req_id`, `citizen_id`, `doc_id`, `request_date`, `status`, `approved_by`, `approval_date`) VALUES
(24, 6, 8, '2026-04-10 12:26:55', 'Approved', 6, '2026-04-10 12:27:55');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `U_Id` int(20) NOT NULL,
  `fname` varchar(50) NOT NULL,
  `lname` varchar(50) NOT NULL,
  `address` varchar(50) NOT NULL,
  `account_type` varchar(20) NOT NULL,
  `email` varchar(50) NOT NULL,
  `contact` varchar(20) NOT NULL,
  `uname` varchar(50) NOT NULL,
  `pname` varchar(100) NOT NULL,
  `status` varchar(20) NOT NULL,
  `security_question` varchar(255) NOT NULL,
  `security_answer` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`U_Id`, `fname`, `lname`, `address`, `account_type`, `email`, `contact`, `uname`, `pname`, `status`, `security_question`, `security_answer`) VALUES
(6, 'admin', 'admin', 'admin', 'Admin', 'admin@gmail.com', 'admin', 'admin', '73l8gRjwLftklgfdXT+MdiMEjJwGPVMsyVxe16iYpk8=', 'Active', 'what is your favorite color?', 'admin'),
(7, 'User', 'Citizen', 'Purok 1, Ward 4', 'Citizen', 'user@gmail.com', '9876534671', 'user', 'LINbqJZtkCEg+0UEA3+tNO/6S5Rh6YjkxNoHOtUNroI=', 'Active', 'What is your favorite food?', 'boar'),
(18, 'angie', 'santos', 'tunghaan', 'citizen', 'angie@example.com', '12345678', 'angie', 'gxwjeSjmISvtqkRRpRSs4xdFYvZ2H2oVei/lCCs24vs=', 'active', 'What is your favorite color?', 'Blue'),
(19, 'Adrian', 'Jurilla', 'Pakigni', 'citizen', 'adrian@gmail.com', '123', 'adrian', 'ky88G1YlfOhTmsJp16q0JVDaz4gY0HXwvfGZBWKq4+8=', 'active', 'Where were you born?', 'Manila'),
(28, 'joshua', 'desuyo', 'labien', 'citizen', 'joshua@gmail.com', '123', 'joshua', '8NXUBbqEUiLFdRqRXzAvDEpx9y7BItfwFkpKLVGow+o=', 'active', 'What is your favorite color?', 'blue'),
(29, 'user', 'user', 'user', 'User', 'test@gmail.com', 'user', 'test', 'JFvJfsjZ1wwKjCxgSOav6lOWXwgKhum/G0Ewvzt69DI=', 'active', 'What is your favorite color?', 'blue');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `citizens`
--
ALTER TABLE `citizens`
  ADD PRIMARY KEY (`citizen_id`),
  ADD KEY `U_Id` (`U_Id`),
  ADD KEY `approved_by` (`approved_by`);

--
-- Indexes for table `documents`
--
ALTER TABLE `documents`
  ADD PRIMARY KEY (`doc_id`),
  ADD KEY `documents_ibfk_1` (`created_by`);

--
-- Indexes for table `logs`
--
ALTER TABLE `logs`
  ADD PRIMARY KEY (`log_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `requests`
--
ALTER TABLE `requests`
  ADD PRIMARY KEY (`req_id`),
  ADD KEY `citizen_id` (`citizen_id`),
  ADD KEY `doc_id` (`doc_id`),
  ADD KEY `approved_by` (`approved_by`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`U_Id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `citizens`
--
ALTER TABLE `citizens`
  MODIFY `citizen_id` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `documents`
--
ALTER TABLE `documents`
  MODIFY `doc_id` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `logs`
--
ALTER TABLE `logs`
  MODIFY `log_id` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=157;

--
-- AUTO_INCREMENT for table `requests`
--
ALTER TABLE `requests`
  MODIFY `req_id` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `U_Id` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `citizens`
--
ALTER TABLE `citizens`
  ADD CONSTRAINT `citizens_ibfk_1` FOREIGN KEY (`U_Id`) REFERENCES `users` (`U_Id`),
  ADD CONSTRAINT `citizens_ibfk_2` FOREIGN KEY (`approved_by`) REFERENCES `users` (`U_Id`);

--
-- Constraints for table `documents`
--
ALTER TABLE `documents`
  ADD CONSTRAINT `documents_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`U_Id`) ON UPDATE NO ACTION;

--
-- Constraints for table `logs`
--
ALTER TABLE `logs`
  ADD CONSTRAINT `logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`U_Id`);

--
-- Constraints for table `requests`
--
ALTER TABLE `requests`
  ADD CONSTRAINT `requests_ibfk_1` FOREIGN KEY (`citizen_id`) REFERENCES `citizens` (`citizen_id`),
  ADD CONSTRAINT `requests_ibfk_2` FOREIGN KEY (`doc_id`) REFERENCES `documents` (`doc_id`),
  ADD CONSTRAINT `requests_ibfk_3` FOREIGN KEY (`approved_by`) REFERENCES `users` (`U_Id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
