-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: database
-- Generation Time: Dec 22, 2026 at 06:59 AM
-- Server version: 11.8.9-MariaDB-log
-- PHP Version: 8.3.38

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `W0025`
--

-- --------------------------------------------------------

--
-- Table structure for table `HRP_Application_Submission`
--

CREATE TABLE IF NOT EXISTS `HRP_Application_Submission` (
  `submissionId` int(11) NOT NULL AUTO_INCREMENT,
  `positionId` int(11) NOT NULL,
  `applicantId` int(11) NOT NULL,
  `firstName` varchar(100) NOT NULL,
  `lastName` varchar(100) NOT NULL,
  `resumeID` int(11) DEFAULT NULL,
  `coverLetterID` int(11) DEFAULT NULL,
  `applicationStatus` varchar(50) DEFAULT 'Pending Review',
  `jobTitle` varchar(150) DEFAULT NULL,
  `createdBy` varchar(100) DEFAULT NULL,
  `createdOn` datetime DEFAULT current_timestamp(),
  `modifiedBy` varchar(100) DEFAULT NULL,
  `modifiedOn` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `isActive` tinyint(1) DEFAULT 1,
  `TASKFORCERECOMMENDATION` varchar(255) DEFAULT NULL,
  `REVIEWERNOTES` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`submissionId`),
  KEY `fk_hrp_sub_position` (`positionId`),
  KEY `fk_hrp_sub_applicant` (`applicantId`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `HRP_Application_Submission`
--

INSERT INTO `HRP_Application_Submission` (`submissionId`, `positionId`, `applicantId`, `firstName`, `lastName`, `resumeID`, `coverLetterID`, `applicationStatus`, `jobTitle`, `createdBy`, `createdOn`, `modifiedBy`, `modifiedOn`, `isActive`, `TASKFORCERECOMMENDATION`, `REVIEWERNOTES`) VALUES
(1, 2, 1, 'John', 'Doe', 2722561, 2722562, 'Pending Review', 'Summer College Intern', NULL, '2026-12-11 05:58:24', NULL, '2026-12-11 05:58:24', 1, NULL, NULL),
(2, 1, 2, 'Sarah', 'Jenkins', 2722564, 2722565, 'Recommended for Hire', 'Tax Policy Intern', NULL, '2026-12-11 05:59:58', NULL, '2026-12-11 06:19:35', 1, NULL, NULL),
(3, 3, 3, 'Emily', 'Chen', 2722568, 2722569, 'Under Consideration', 'App Dev Intern', NULL, '2026-12-11 06:00:52', NULL, '2026-12-11 06:19:34', 1, NULL, NULL),
(4, 4, 4, 'Maya', 'Patel', 2722571, 2722572, 'Selected', 'IT Help Desk Intern', NULL, '2026-12-11 06:01:50', NULL, '2026-12-11 06:27:35', 1, NULL, NULL),
(5, 5, 5, 'Claire', 'Reynolds', 2722576, 2722581, 'Pending Review', 'Help Desk Intern', NULL, '2026-12-11 06:02:41', NULL, '2026-12-11 06:02:41', 1, NULL, NULL),
(6, 6, 4, 'Maya', 'Patel', 2722583, 2722584, 'Rejected', 'Environmental Engineering Intern', NULL, '2026-12-11 06:03:28', NULL, '2026-12-11 06:27:11', 1, NULL, NULL),
(7, 2, 6, 'Emily', 'Chen', 2722587, 2722588, 'Pending Review', 'Summer College Intern', NULL, '2026-12-11 06:04:34', NULL, '2026-12-11 06:04:34', 1, NULL, NULL),
(8, 5, 7, 'John', 'Doe', 2722596, 2722597, 'Under Consideration', 'Help Desk Intern', NULL, '2026-12-11 06:16:06', NULL, '2026-12-11 06:19:15', 1, NULL, NULL);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `HRP_Application_Submission`
--
ALTER TABLE `HRP_Application_Submission`
  ADD CONSTRAINT `fk_hrp_sub_applicant` FOREIGN KEY (`applicantId`) REFERENCES `HRP_Applicant_Profile` (`applicantId`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_hrp_sub_position` FOREIGN KEY (`positionId`) REFERENCES `HRP_Position_Request` (`positionId`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
