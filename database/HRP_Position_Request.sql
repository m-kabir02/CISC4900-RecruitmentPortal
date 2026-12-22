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
-- Table structure for table `HRP_Position_Request`
--

CREATE TABLE IF NOT EXISTS `HRP_Position_Request` (
  `positionId` int(11) NOT NULL AUTO_INCREMENT,
  `jobTitle` varchar(150) NOT NULL,
  `status` varchar(50) DEFAULT 'Pending Review',
  `primaryReviewer` varchar(100) DEFAULT NULL,
  `secondaryReviewer` varchar(100) DEFAULT NULL,
  `preferredInternLevel` varchar(50) DEFAULT NULL,
  `firstName` varchar(100) DEFAULT NULL,
  `lastName` varchar(100) DEFAULT NULL,
  `hiringManagerEmail` varchar(150) DEFAULT NULL,
  `taskforce` varchar(100) DEFAULT NULL,
  `unit` varchar(100) DEFAULT NULL,
  `internSupervisor` varchar(100) DEFAULT NULL,
  `unitDescription` text DEFAULT NULL,
  `projectDescription` text DEFAULT NULL,
  `skills` text DEFAULT NULL,
  `applicationPosted` date DEFAULT NULL,
  `applicationDeadline` date DEFAULT NULL,
  `postingLocation` varchar(100) DEFAULT NULL,
  `cubicle` varchar(50) DEFAULT NULL,
  `pmaComments` text DEFAULT NULL,
  `comments` text DEFAULT NULL,
  `folderId` int(11) DEFAULT NULL,
  `createdBy` varchar(100) DEFAULT NULL,
  `createdOn` datetime DEFAULT current_timestamp(),
  `modifiedBy` varchar(100) DEFAULT NULL,
  `modifiedOn` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`positionId`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `HRP_Position_Request`
--

INSERT INTO `HRP_Position_Request` (`positionId`, `jobTitle`, `status`, `primaryReviewer`, `secondaryReviewer`, `preferredInternLevel`, `firstName`, `lastName`, `hiringManagerEmail`, `taskforce`, `unit`, `internSupervisor`, `unitDescription`, `projectDescription`, `skills`, `applicationPosted`, `applicationDeadline`, `postingLocation`, `cubicle`, `pmaComments`, `comments`, `folderId`, `createdBy`, `createdOn`, `modifiedBy`, `modifiedOn`) VALUES
(1, 'Tax Policy Intern', 'Active', NULL, NULL, 'Graduate', NULL, NULL, NULL, 'Tax Policy, Forecasting and Economic Analysis Task Force', 'Income', NULL, 'The Tax Policy arm of the Task Force is charged with forecasting the City\'s tax revenue on a quarterly basis and evaluating tax expenditure programs.', 'Centralize collections and liability datasets using Python, R, or SQL to model economic impact and assist with Data Science Huddle workshops.', 'Python, R, or SQL; Economics coursework; strong quantitative analysis and attention to detail.', NULL, '2027-01-08', '255 Greenwich Street, New York, NY', NULL, NULL, NULL, 2722542, NULL, '2026-12-08 04:04:37', NULL, '2026-12-11 05:50:59'),
(2, 'Summer College Intern', 'Active', NULL, NULL, 'Undergraduate', NULL, NULL, NULL, 'Budget Analysis', 'Budget', NULL, 'Budget review and municipal allocation oversight unit.', 'Assist senior analysts in quarterly expenditure tracking and fiscal modeling.', 'Familiarity with MS Office suite, data organization, and analytical modeling.', NULL, '2027-01-09', '255 Greenwich Street, New York, NY', NULL, NULL, NULL, 2722545, NULL, '2026-12-08 04:04:37', NULL, '2026-12-11 05:51:31'),
(3, 'App Dev Intern', 'Active', NULL, NULL, 'Undergraduate', NULL, NULL, NULL, 'Information Systems', 'Security, Infrastructure, and DevOps', NULL, 'DevOps and enterprise low-code portal engineering team.', 'Build and maintain internal recruitment intake applications in Appian SAIL with relational data fabric sync.', 'Appian SAIL, relational SQL databases, and REST API integrations.', NULL, '2026-08-30', '255 Greenwich Street, New York, NY', NULL, NULL, NULL, 2722546, NULL, '2026-12-08 04:04:37', NULL, '2026-12-11 05:51:37'),
(4, 'IT Help Desk Intern', 'Active', NULL, NULL, 'Undergraduate', NULL, NULL, NULL, 'IT Operations', 'Security', NULL, 'At the NYC Department of Buildings, we are responsible for ensuring the safe and lawful use of buildings and properties by enforcing the NYC Construction Codes, Energy Code, and Zoning Resolution. We facilitate compliant development with integrity, efficiency, and professionalism. As an Agency, we are committed to remaining a premier municipal building organization, dedicated to enhancing the quality of life for all New Yorkers and making our city safer. As an employer, we are committed to improving our performance and developing procedures that are streamlined, understandable, and transparent.\n\nThe IT Operations Help Desk is the primary intake for all IT requests, notification of systems issues, and general inquiries. As new systems are developed or business units are added to existing systems, the number of requests increase weekly. The Help Desk receives several hundred requests a week, including password resets, Outlook issues, and general outages. The intern will assist with PC configuration and set up as well as work on PC related issues. Additional duties include assessing and responding to individual issues submitted to IT (ticketing), software resolution, and hardware resolution.', 'Under the direction and supervision of the Deputy Director, Help Desk, the intern will:\n- Work in or manage a service desk environment\n- Work on system projects\n- Work with ticket system, SERVICENOW, OTI.\n- Create tickets for the DOB staff as requests are submitted\n- Handle IT tasks such as: reset user password, moving PCs, basic Excel spreadsheet reviews, and Pivot Table creation', '- Team focused, desire to support and help a team succeed - Strong Office 365 skills (Teams, Excel, Word, Bookings, etc.) - Strong customer service and communication skills, ability to identify VIP clients and handle customer complaints - Extremely organized and able to prioritize/triage issues knowledgeably ensuring that Service Level Agreements are met, and emergency issues are handled timely - Strong troubleshooting, diagnostic, and problem-solving abilities - Strong organization skills including detailed time entry and documentation - Familiar with Windows 10 and with Microsoft Office applications 2010 - Familiar with applications AutoCAD, Visio, etc. - Familiar with General Network knowledge (DNS, TCPIP, Printer configuration, etc.) - PC knowledge for basic connections and system replacements - Be able to move 50 lbs. - Must be able to work well independently, with a team, and across departments - Willing to travel to other offices for critical projects - Willing to participate in on-call rotation for off-hours coverage when needed (nights & weekends) - Punctual and reliable - Always demonstrates professionalism - Strong customer service and communication skills', NULL, '2026-12-31', '255 Greenwich Street, New York, NY', NULL, NULL, NULL, 2722547, NULL, '2026-12-10 22:26:03', NULL, '2026-12-11 05:51:42'),
(5, 'Help Desk Intern', 'Active', NULL, NULL, 'Undergraduate', NULL, NULL, NULL, 'Security', 'IT', NULL, 'At the NYC Department of Buildings, we are responsible for ensuring the safe and lawful use of buildings and properties by enforcing the NYC Construction Codes, Energy Code, and Zoning Resolution. We facilitate compliant development with integrity, efficiency, and professionalism. As an Agency, we are committed to remaining a premier municipal building organization, dedicated to enhancing the quality of life for all New Yorkers and making our city safer. As an employer, we are committed to improving our performance and developing procedures that are streamlined, understandable, and transparent.\n\nThe IT Operations Help Desk is the primary intake for all IT requests, notification of systems issues, and general inquiries. As new systems are developed or business units are added to existing systems, the number of requests increase weekly. The Help Desk receives several hundred requests a week, including password resets, Outlook issues, and general outages. The intern will assist with PC configuration and set up as well as work on PC related issues. Additional duties include assessing and responding to individual issues submitted to IT (ticketing), software resolution, and hardware resolution.', 'Under the direction and supervision of the Deputy Director, Help Desk, the intern will:\n- Work in or manage a service desk environment\n- Work on system projects\n- Work with ticket system, SERVICENOW, OTI.\n- Create tickets for the DOB staff as requests are submitted\n- Handle IT tasks such as: reset user password, moving PCs, basic Excel spreadsheet reviews, and Pivot Table creation\n', '- Team focused, desire to support and help a team succeed - Strong Office 365 skills (Teams, Excel, Word, Bookings, etc.) - Strong customer service and communication skills, ability to identify VIP clients and handle customer complaints - Extremely organized and able to prioritize/triage issues knowledgeably ensuring that Service Level Agreements are met, and emergency issues are handled timely - Strong troubleshooting, diagnostic, and problem-solving abilities - Strong organization skills including detailed time entry and documentation - Familiar with Windows 10 and with Microsoft Office applications 2010 - Familiar with applications AutoCAD, Visio, etc. - Familiar with General Network knowledge (DNS, TCPIP, Printer configuration, etc.) - PC knowledge for basic connections and system replacements - Be able to move 50 lbs. - Must be able to work well independently, with a team, and across departments - Willing to travel to other offices for critical projects - Willing to participate in on-call rotation for off-hours coverage when needed (nights & weekends) - Punctual and reliable - Always demonstrates professionalism - Strong customer service and communication skills. ', NULL, '2026-12-31', '255 Greenwich Street, New York, NY', NULL, NULL, 'Would like to interview first.', 2722550, NULL, '2026-12-10 22:59:07', NULL, '2026-12-11 06:19:13'),
(6, 'Environmental Engineering Intern', 'Closed', NULL, NULL, 'Graduate', NULL, NULL, NULL, 'Collection Systems', 'Investigation', NULL, 'Collection Systems Investigation\'s role in the Bureau is to manage investigation projects for the inspection, design, and expansion of the City’s sewer system. The Environmental Engineering Intern will conduct investigations to determine the scope of a required sewer cleaning and television inspection. Supervises contractor’s work during sewer cleaning or television inspection to ensure compliance with regulations and Contract requirements. Management of projects’ data: complaints, surveys, break sheets, dye tests, video records, reports, etc.\n', 'Job Description included:\n- Prepare and issue written updates, maps, etc. for supervisors, and address issues as they arise in a timely manner and consistent with Agency policy.\n- Perform simple engineering calculations for sewer investigations, actual sewer flow and design capacity, and quantity takeoffs.\n- Track and update schedule for ordered work based on field conditions.\n- Communicate effectively with superiors and report on status of work, unanticipated conditions and possible problems.\n- Responds expeditiously to inquiries from supervisors and management personnel.\n- Write comprehensive reports pertaining to the work or contract and other events such as: bid item analysis, job meeting minutes, delays in construction, accidents, complaints, etc.\n- Maintain awareness of status of assigned projects.\n- Establish and maintain lines of communication with relevant persons, agencies and contractors.\n- Conducts and tracks in-office and field investigations to determine the causes of sewer failures and malfunctions.\n- Receive, review, create uploads and submit records generated from investigation and reconstruction work to assure that they accurately represent and document contract activities.', '- A valid New York State driver’s license is required. - Comfortable with entering sheeted trenches, manholes and underground chambers for inspections under all weather conditions. - Comfortable with on call status. - Strong oral and written communication. - Proficient in Microsoft Office suite. - Knowledge of water and sewer construction, and field experience on water and sewer jobs. - Research capabilities.', NULL, '2026-12-17', '255 Greenwich Street, New York, NY', NULL, 'The IT Operations unit has a critical product deadline so candidate has been selected for that role.', NULL, 2722553, NULL, '2026-12-11 03:04:49', NULL, '2026-12-11 06:29:42'),
(7, 'Civil Engineering Intern', 'Active', NULL, NULL, 'Undergraduate', NULL, NULL, NULL, 'Architecture & Planning', 'Audit', NULL, 'The Audit unit independently audits and certifies all approved contract and contract change (change order) payments requested for work performed for construction, equipment, and related consultant services by DDC contractors and consultants prior to payments by the City of New York. ', 'The responsibilities of undergraduate interns include, but are not limited to, the following:\n\n- Assist with the review of construction payment requisitions and change orders by examining supporting documentation and backup materials under supervision.\n- Assist with the review of contract documents, including construction drawings, technical specifications, and consultant agreements, to support audit activities.\n- Support prevailing wage and labor compliance reviews by assisting with the review of certified payroll records and related documentation.\n- Participate in field visits with Engineering Auditors to active construction sites to observe work in progress and gain exposure to public construction projects.\n- Perform general administrative and analytical support tasks, including organizing files, tracking review comments, and assisting with data entry and documentation.', 'Preference will be given to candidates who are pursuing an undergraduate degree in Civil Engineering.\n', NULL, '2027-01-01', '255 Greenwich Street, New York, NY', NULL, NULL, NULL, 2722616, NULL, '2026-12-11 06:24:10', NULL, '2026-12-11 06:30:29');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
