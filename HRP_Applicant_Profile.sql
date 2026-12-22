-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: database
-- Generation Time: Dec 22, 2026 at 07:00 AM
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
-- Table structure for table `HRP_Applicant_Profile`
--

CREATE TABLE IF NOT EXISTS `HRP_Applicant_Profile` (
  `applicantId` int(11) NOT NULL AUTO_INCREMENT,
  `firstName` varchar(100) NOT NULL,
  `lastName` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phoneNumber` varchar(30) DEFAULT NULL,
  `university` varchar(150) DEFAULT NULL,
  `degreeLevel` varchar(50) DEFAULT NULL,
  `yearInProgram` varchar(50) DEFAULT NULL,
  `major` varchar(100) DEFAULT NULL,
  `isHispanicOrLatino` varchar(30) DEFAULT NULL,
  `race` varchar(100) DEFAULT NULL,
  `gender` varchar(50) DEFAULT NULL,
  `folderId` int(11) DEFAULT NULL,
  `createdOn` datetime DEFAULT current_timestamp(),
  `modifiedOn` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `GRADUATIONDATE` date DEFAULT NULL,
  PRIMARY KEY (`applicantId`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `HRP_Applicant_Profile`
--

INSERT INTO `HRP_Applicant_Profile` (`applicantId`, `firstName`, `lastName`, `email`, `phoneNumber`, `university`, `degreeLevel`, `yearInProgram`, `major`, `isHispanicOrLatino`, `race`, `gender`, `folderId`, `createdOn`, `modifiedOn`, `GRADUATIONDATE`) VALUES
(1, 'John', 'Doe', 'john.doe@gmail.com', '123-456-7890', 'CUNY City College', 'Undergraduate', 'Sophomore', 'Economics', 'No', 'White', 'Male', NULL, '2026-12-11 05:58:12', '2026-12-11 05:58:12', '2026-12-24'),
(2, 'Sarah', 'Jenkins', 'sarah.jenkins@gmail.com', '123-456-7890', 'CUNY Queens College', 'Undergraduate', 'Junior', 'Accounting', 'No', 'White', 'Female', NULL, '2026-12-11 05:59:37', '2026-12-11 05:59:37', '2026-12-23'),
(3, 'Emily', 'Chen', 'emily.chen@gmail.com', '123-456-7890', 'CUNY City College', 'Graduate', 'Master Year 2', 'Computer Science', 'No', 'Asian', 'Female', NULL, '2026-12-11 06:00:40', '2026-12-11 06:00:40', '2027-01-09'),
(4, 'Maya', 'Patel', 'maya.patel@gmail.com', '123-546-7829', 'CUNY City College', 'Graduate', 'Master Year 2', 'Information Technology', 'No', 'Asian', 'Female', NULL, '2026-12-11 06:01:38', '2026-12-11 06:01:38', '2027-01-02'),
(5, 'Claire', 'Reynolds', 'claire.reynolds@gmail.com', '123-456-7890', 'CUNY Baruch College', 'Undergraduate', 'Freshman', 'Computer Science', 'No', 'White', 'Female', NULL, '2026-12-11 06:02:28', '2026-12-11 06:02:28', '2027-01-01'),
(6, 'Emily', 'Chen', 'echen@gmail.com', '123-457-7246', 'CUNY City College', 'Undergraduate', 'Junior', 'Economics', 'Decline to state', 'Decline to state', 'Decline to state', NULL, '2026-12-11 06:04:22', '2026-12-11 06:04:22', '2027-01-01'),
(7, 'John', 'Doe', 'jdoe@gmail.com', '123-456-7890', 'CUNY City College', 'Undergraduate', 'Junior', 'Computer Science', 'No', 'White', 'Male', NULL, '2026-12-11 06:15:46', '2026-12-11 06:15:46', '2026-12-25');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
