-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 14, 2025 at 04:42 PM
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
-- Database: `profile_backend`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add contact message', 7, 'add_contactmessage'),
(26, 'Can change contact message', 7, 'change_contactmessage'),
(27, 'Can delete contact message', 7, 'delete_contactmessage'),
(28, 'Can view contact message', 7, 'view_contactmessage'),
(29, 'Can add contact messages', 7, 'add_contactmessages'),
(30, 'Can change contact messages', 7, 'change_contactmessages'),
(31, 'Can delete contact messages', 7, 'delete_contactmessages'),
(32, 'Can view contact messages', 7, 'view_contactmessages'),
(33, 'Can add footer social networks', 8, 'add_footersocialnetworks'),
(34, 'Can change footer social networks', 8, 'change_footersocialnetworks'),
(35, 'Can delete footer social networks', 8, 'delete_footersocialnetworks'),
(36, 'Can view footer social networks', 8, 'view_footersocialnetworks'),
(37, 'Can add page element', 9, 'add_pageelement'),
(38, 'Can change page element', 9, 'change_pageelement'),
(39, 'Can delete page element', 9, 'delete_pageelement'),
(40, 'Can view page element', 9, 'view_pageelement'),
(41, 'Can add projects', 10, 'add_projects'),
(42, 'Can change projects', 10, 'change_projects'),
(43, 'Can delete projects', 10, 'delete_projects'),
(44, 'Can view projects', 10, 'view_projects'),
(45, 'Can add skills', 11, 'add_skills'),
(46, 'Can change skills', 11, 'change_skills'),
(47, 'Can delete skills', 11, 'delete_skills'),
(48, 'Can view skills', 11, 'view_skills'),
(49, 'Can add social networks', 12, 'add_socialnetworks'),
(50, 'Can change social networks', 12, 'change_socialnetworks'),
(51, 'Can delete social networks', 12, 'delete_socialnetworks'),
(52, 'Can view social networks', 12, 'view_socialnetworks'),
(53, 'Can add resume link', 13, 'add_resumelink'),
(54, 'Can change resume link', 13, 'change_resumelink'),
(55, 'Can delete resume link', 13, 'delete_resumelink'),
(56, 'Can view resume link', 13, 'view_resumelink');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$600000$eAH7cGhw1yyjEsfEGIxd7N$aEdOMIrUhDWtRqHwQLDEYVhugDYMxfMHuArGLODeF6Y=', '2025-09-13 10:10:09.519548', 1, 'admin', '', '', 'amiraliabooei@gmail.com', 1, 1, '2025-09-13 10:07:42.088812');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `core_contactmessages`
--

CREATE TABLE `core_contactmessages` (
  `id` bigint(20) NOT NULL,
  `name` varchar(225) NOT NULL,
  `email` varchar(254) NOT NULL,
  `phone` varchar(225) NOT NULL,
  `message` longtext NOT NULL,
  `date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `core_contactmessages`
--

INSERT INTO `core_contactmessages` (`id`, `name`, `email`, `phone`, `message`, `date`) VALUES
(1, 'امیرعلی ابویی', 'amiraliabooei@gmail.com', '09912162483', 'سلام', '2025-09-10 14:38:20.697488'),
(2, 'امیرعلی ابویی', 'amiraliabooei@gmail.com', '09912162483', 'سلام', '2025-09-10 14:45:55.872351'),
(3, 'امیرعلی ابوئی', 'amiraliabooei@gmail.com', '03566699981', 'sfaf', '2025-09-10 14:51:40.486747'),
(4, 'dfsd', 'amiraliabooei@gmail.com', 'dfsdf', 'bfbf', '2025-09-10 14:52:06.623605'),
(5, 'ثلثل', 'amiraliabooei@gmail.com', '09912162483', 'ثث', '2025-09-10 14:54:06.946786'),
(6, 'امیرعلی ابویی', 'amiraliabooei@gmail.com', '09912162483', 'لاتب', '2025-09-10 14:54:30.852185'),
(7, 'امیرعلی ابوئی', 'amiraliabooei@gmail.com', '03566699981', 'gg', '2025-09-12 09:11:52.389233'),
(8, 'امیرعلی ابویی', 'amiraliabooei@gmail.com', '09912162483', 'gfj', '2025-09-12 10:51:30.961337'),
(9, 'امیرعلی ابویی', 'amiraliabooei@gmail.com', '09912162483', 'hhjj', '2025-09-13 10:14:17.549688'),
(10, 'امیرعلی ابوئی', 'amiraliabooei@gmail.com', '03566699981', 'gghh', '2025-09-14 13:30:04.928027');

-- --------------------------------------------------------

--
-- Table structure for table `core_footersocialnetworks`
--

CREATE TABLE `core_footersocialnetworks` (
  `id` bigint(20) NOT NULL,
  `name` varchar(225) NOT NULL,
  `Icon` longtext NOT NULL,
  `link` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `core_footersocialnetworks`
--

INSERT INTO `core_footersocialnetworks` (`id`, `name`, `Icon`, `link`) VALUES
(1, 'Email', '<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"16\" height=\"16\"\r\n                                             fill=\"currentColor\" className=\"bi bi-envelope\" viewBox=\"0 0 16 16\">\r\n                                            <path\r\n                                                d=\"M0 4a2 2 0 0 1 2-2h12a2 2 0 0 1 2 2v8a2 2 0 0 1-2 2H2a2 2 0 0 1-2-2zm2-1a1 1 0 0 0-1 1v.217l7 4.2 7-4.2V4a1 1 0 0 0-1-1zm13 2.383-4.708 2.825L15 11.105zm-.034 6.876-5.64-3.471L8 9.583l-1.326-.795-5.64 3.47A1 1 0 0 0 2 13h12a1 1 0 0 0 .966-.741M1 11.105l4.708-2.897L1 5.383z\"/>\r\n                                        </svg>', 'mailto:amiraliabooei@gmail.com'),
(2, 'Phone', '<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"16\" height=\"16\"\r\n                                             fill=\"currentColor\" className=\"bi bi-telephone\" viewBox=\"0 0 16 16\">\r\n                                            <path\r\n                                                d=\"M3.654 1.328a.678.678 0 0 0-1.015-.063L1.605 2.3c-.483.484-.661 1.169-.45 1.77a17.6 17.6 0 0 0 4.168 6.608 17.6 17.6 0 0 0 6.608 4.168c.601.211 1.286.033 1.77-.45l1.034-1.034a.678.678 0 0 0-.063-1.015l-2.307-1.794a.68.68 0 0 0-.58-.122l-2.19.547a1.75 1.75 0 0 1-1.657-.459L5.482 8.062a1.75 1.75 0 0 1-.46-1.657l.548-2.19a.68.68 0 0 0-.122-.58zM1.884.511a1.745 1.745 0 0 1 2.612.163L6.29 2.98c.329.423.445.974.315 1.494l-.547 2.19a.68.68 0 0 0 .178.643l2.457 2.457a.68.68 0 0 0 .644.178l2.189-.547a1.75 1.75 0 0 1 1.494.315l2.306 1.794c.829.645.905 1.87.163 2.611l-1.034 1.034c-.74.74-1.846 1.065-2.877.702a18.6 18.6 0 0 1-7.01-4.42 18.6 18.6 0 0 1-4.42-7.009c-.362-1.03-.037-2.137.703-2.877z\"/>\r\n                                        </svg>', 'tel:+989912162483'),
(3, 'Linkedin', '<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"16\" height=\"16\"\r\n                                             fill=\"currentColor\" className=\"bi bi-linkedin\" viewBox=\"0 0 16 16\">\r\n                                            <path\r\n                                                d=\"M0 1.146C0 .513.526 0 1.175 0h13.65C15.474 0 16 .513 16 1.146v13.708c0 .633-.526 1.146-1.175 1.146H1.175C.526 16 0 15.487 0 14.854zm4.943 12.248V6.169H2.542v7.225zm-1.2-8.212c.837 0 1.358-.554 1.358-1.248-.015-.709-.52-1.248-1.342-1.248S2.4 3.226 2.4 3.934c0 .694.521 1.248 1.327 1.248zm4.908 8.212V9.359c0-.216.016-.432.08-.586.173-.431.568-.878 1.232-.878.869 0 1.216.662 1.216 1.634v3.865h2.401V9.25c0-2.22-1.184-3.252-2.764-3.252-1.274 0-1.845.7-2.165 1.193v.025h-.016l.016-.025V6.169h-2.4c.03.678 0 7.225 0 7.225z\"/>\r\n                                        </svg>', 'https://www.linkedin.com/in/amiraliabooei/'),
(4, 'Instagram', '<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"16\" height=\"16\"\r\n                                             fill=\"currentColor\" className=\"bi bi-instagram\" viewBox=\"0 0 16 16\">\r\n                                            <path\r\n                                                d=\"M8 0C5.829 0 5.556.01 4.703.048 3.85.088 3.269.222 2.76.42a3.9 3.9 0 0 0-1.417.923A3.9 3.9 0 0 0 .42 2.76C.222 3.268.087 3.85.048 4.7.01 5.555 0 5.827 0 8.001c0 2.172.01 2.444.048 3.297.04.852.174 1.433.372 1.942.205.526.478.972.923 1.417.444.445.89.719 1.416.923.51.198 1.09.333 1.942.372C5.555 15.99 5.827 16 8 16s2.444-.01 3.298-.048c.851-.04 1.434-.174 1.943-.372a3.9 3.9 0 0 0 1.416-.923c.445-.445.718-.891.923-1.417.197-.509.332-1.09.372-1.942C15.99 10.445 16 10.173 16 8s-.01-2.445-.048-3.299c-.04-.851-.175-1.433-.372-1.941a3.9 3.9 0 0 0-.923-1.417A3.9 3.9 0 0 0 13.24.42c-.51-.198-1.092-.333-1.943-.372C10.443.01 10.172 0 7.998 0zm-.717 1.442h.718c2.136 0 2.389.007 3.232.046.78.035 1.204.166 1.486.275.373.145.64.319.92.599s.453.546.598.92c.11.281.24.705.275 1.485.039.843.047 1.096.047 3.231s-.008 2.389-.047 3.232c-.035.78-.166 1.203-.275 1.485a2.5 2.5 0 0 1-.599.919c-.28.28-.546.453-.92.598-.28.11-.704.24-1.485.276-.843.038-1.096.047-3.232.047s-2.39-.009-3.233-.047c-.78-.036-1.203-.166-1.485-.276a2.5 2.5 0 0 1-.92-.598 2.5 2.5 0 0 1-.6-.92c-.109-.281-.24-.705-.275-1.485-.038-.843-.046-1.096-.046-3.233s.008-2.388.046-3.231c.036-.78.166-1.204.276-1.486.145-.373.319-.64.599-.92s.546-.453.92-.598c.282-.11.705-.24 1.485-.276.738-.034 1.024-.044 2.515-.045zm4.988 1.328a.96.96 0 1 0 0 1.92.96.96 0 0 0 0-1.92m-4.27 1.122a4.109 4.109 0 1 0 0 8.217 4.109 4.109 0 0 0 0-8.217m0 1.441a2.667 2.667 0 1 1 0 5.334 2.667 2.667 0 0 1 0-5.334\"/>\r\n                                        </svg>', 'https://www.instagram.com/amirali.abooei?igsh=ZWV6Zmg0dmp6bXJr'),
(5, 'Youtube', '<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"16\" height=\"16\"\r\n                                             fill=\"currentColor\" className=\"bi bi-youtube\" viewBox=\"0 0 16 16\">\r\n                                            <path\r\n                                                d=\"M8.051 1.999h.089c.822.003 4.987.033 6.11.335a2.01 2.01 0 0 1 1.415 1.42c.101.38.172.883.22 1.402l.01.104.022.26.008.104c.065.914.073 1.77.074 1.957v.075c-.001.194-.01 1.108-.082 2.06l-.008.105-.009.104c-.05.572-.124 1.14-.235 1.558a2.01 2.01 0 0 1-1.415 1.42c-1.16.312-5.569.334-6.18.335h-.142c-.309 0-1.587-.006-2.927-.052l-.17-.006-.087-.004-.171-.007-.171-.007c-1.11-.049-2.167-.128-2.654-.26a2.01 2.01 0 0 1-1.415-1.419c-.111-.417-.185-.986-.235-1.558L.09 9.82l-.008-.104A31 31 0 0 1 0 7.68v-.123c.002-.215.01-.958.064-1.778l.007-.103.003-.052.008-.104.022-.26.01-.104c.048-.519.119-1.023.22-1.402a2.01 2.01 0 0 1 1.415-1.42c.487-.13 1.544-.21 2.654-.26l.17-.007.172-.006.086-.003.171-.007A100 100 0 0 1 7.858 2zM6.4 5.209v4.818l4.157-2.408z\"/>\r\n                                        </svg>', 'https://www.youtube.com/@ProgrammingWithAmirali?sub_confirmation=1');

-- --------------------------------------------------------

--
-- Table structure for table `core_pageelement`
--

CREATE TABLE `core_pageelement` (
  `id` bigint(20) NOT NULL,
  `name` varchar(225) NOT NULL,
  `headerNameLable` varchar(225) NOT NULL,
  `heroLable` varchar(225) NOT NULL,
  `heroCityLable` varchar(225) NOT NULL,
  `heroCity` varchar(225) NOT NULL,
  `heroStyles` varchar(225) NOT NULL,
  `heroField1` varchar(225) NOT NULL,
  `heroField2` varchar(225) NOT NULL,
  `heroText` longtext NOT NULL,
  `Email` varchar(225) NOT NULL,
  `Phone` varchar(225) NOT NULL,
  `imageUrl` varchar(225) NOT NULL,
  `aboutText` longtext NOT NULL,
  `aboutLocation` varchar(225) NOT NULL,
  `aboutExperience` varchar(225) NOT NULL,
  `socialNetworks` longtext NOT NULL,
  `certificates` varchar(225) NOT NULL,
  `contactText` varchar(225) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `core_pageelement`
--

INSERT INTO `core_pageelement` (`id`, `name`, `headerNameLable`, `heroLable`, `heroCityLable`, `heroCity`, `heroStyles`, `heroField1`, `heroField2`, `heroText`, `Email`, `Phone`, `imageUrl`, `aboutText`, `aboutLocation`, `aboutExperience`, `socialNetworks`, `certificates`, `contactText`) VALUES
(1, 'ب', 'بل', 'لبز', 'رر', 'رر', 'رر', 'رر', 'رر', 'رر', 'amiraliabooei@gmail.com', '09912162483', 'رر', 'رر', 'رر', 'رر', 'رر', 'رر', 'رر'),
(2, 'ب', 'بل', 'لبز', 'رر', 'رر', 'رر', 'رر', 'رر', 'رر', 'amiraliabogfgfgoei@gmail.com', '09912162483', 'رر', 'رر', 'رر', 'رر', 'رر', 'رر', 'رر'),
(3, 'Amirali Abooei', 'Software Developer & Full-Stack Developer', 'Full-Stack & Software Developer', 'Freelancer', 'YAZD', 'modern', 'Web apps', 'software products', 'Web developer, Software Developer and freelancer. Experienced with Django, React, Bootstrap and modern tooling — I turn ideas into fast, polished products.', 'amiraliabooei@gmail.com', '09912162483', '.', 'I\'m a web and software developer and UI/UX designer from Yazd. I started programming in 2018 and went professional in 2020. I work as a freelancer building web apps and designs — if you have a project, let\'s talk.', 'Yazd, Iran', 'Since 2018', '.', 'Hamarh Aval, Khwarazmi awards and others.', 'Tell me about your idea. I handle design, development and deployment.'),
(4, 'Amirali Abooei', 'Software Developer & Full-Stack Developer', 'Full-Stack & Software Developer', 'Freelancer', 'YAZD', 'modern', 'Web apps', 'software products', 'Web developer, Software Developer and freelancer. Experienced with Django, React, Bootstrap and modern tooling — I turn ideas into fast, polished products.', 'amiraliabooei@gmail.com', '09912162483', 'https://s34.picofile.com/file/8486890784/Image.png', 'I\'m a web and software developer and UI/UX designer from Yazd. I started programming in 2018 and went professional in 2020. I work as a freelancer building web apps and designs — if you have a project, let\'s talk.', 'Yazd, Iran', 'Since 2020', '.', 'Hamarh Aval, Khwarazmi awards and others.', 'Tell me about your idea. I handle design, development and deployment.');

-- --------------------------------------------------------

--
-- Table structure for table `core_projects`
--

CREATE TABLE `core_projects` (
  `id` bigint(20) NOT NULL,
  `projectIcon` varchar(225) NOT NULL,
  `projectName` varchar(225) NOT NULL,
  `projectTools` varchar(225) NOT NULL,
  `projectText` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `core_projects`
--

INSERT INTO `core_projects` (`id`, `projectIcon`, `projectName`, `projectTools`, `projectText`) VALUES
(1, 'NFC', 'NFC Cards with Custom Designs', 'Design • Frontend • Marketing', 'A small product landing + admin panel for managing NFC designs and orders.'),
(2, 'Site', 'Personal Portfolio', 'Branding • Performance', 'Fast, accessible portfolio with CMS integration and resume download.');

-- --------------------------------------------------------

--
-- Table structure for table `core_resumelink`
--

CREATE TABLE `core_resumelink` (
  `id` bigint(20) NOT NULL,
  `Link` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `core_resumelink`
--

INSERT INTO `core_resumelink` (`id`, `Link`) VALUES
(1, 'https://www.abooei.ir');

-- --------------------------------------------------------

--
-- Table structure for table `core_skills`
--

CREATE TABLE `core_skills` (
  `id` bigint(20) NOT NULL,
  `slillName` varchar(225) NOT NULL,
  `skillLevel` varchar(225) NOT NULL,
  `skillTopStatus` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `core_skills`
--

INSERT INTO `core_skills` (`id`, `slillName`, `skillLevel`, `skillTopStatus`) VALUES
(1, 'HTML', 'Advanced', 1),
(2, 'CSS', 'Advanced', 1),
(3, 'JavaScript', 'Advanced', 1),
(4, 'Python', 'Advanced', 1),
(5, 'Django', 'Proficient', 1),
(6, 'React', 'Proficient', 1),
(7, 'Bootstrap', 'Proficient', 0),
(8, 'UI/UX', 'Proficient', 0);

-- --------------------------------------------------------

--
-- Table structure for table `core_socialnetworks`
--

CREATE TABLE `core_socialnetworks` (
  `id` bigint(20) NOT NULL,
  `name` varchar(225) NOT NULL,
  `Link` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `core_socialnetworks`
--

INSERT INTO `core_socialnetworks` (`id`, `name`, `Link`) VALUES
(1, 'Youtube', 'https://www.youtube.com/@ProgrammingWithAmirali?sub_confirmation=1'),
(2, 'Telegram', 'https://t.me/ProgrammingWithAmirali'),
(3, 'LinkedIn', 'https://www.linkedin.com/in/amiraliabooei/'),
(4, 'Instagram', 'https://www.instagram.com/amirali.abooei?igsh=ZWV6Zmg0dmp6bXJr');

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_admin_log`
--

INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(1, '2025-09-13 10:10:47.072437', '4', 'PageElement object (4)', 2, '[{\"changed\": {\"fields\": [\"Phone\"]}}]', 9, 1),
(2, '2025-09-13 10:10:58.621102', '4', 'PageElement object (4)', 2, '[{\"changed\": {\"fields\": [\"Phone\"]}}]', 9, 1),
(3, '2025-09-13 10:17:55.159361', '4', 'PageElement object (4)', 2, '[{\"changed\": {\"fields\": [\"AboutExperience\"]}}]', 9, 1),
(4, '2025-09-13 10:28:46.185968', '1', 'SocialNetworks object (1)', 1, '[{\"added\": {}}]', 12, 1),
(5, '2025-09-13 10:29:25.104940', '2', 'SocialNetworks object (2)', 1, '[{\"added\": {}}]', 12, 1),
(6, '2025-09-13 10:40:16.393662', '3', 'SocialNetworks object (3)', 1, '[{\"added\": {}}]', 12, 1),
(7, '2025-09-13 10:41:21.072412', '4', 'SocialNetworks object (4)', 1, '[{\"added\": {}}]', 12, 1),
(8, '2025-09-13 11:20:18.020317', '5', 'SocialNetworks object (5)', 1, '[{\"added\": {}}]', 12, 1),
(9, '2025-09-13 11:20:33.974240', '5', 'SocialNetworks object (5)', 3, '', 12, 1),
(10, '2025-09-13 11:22:45.292910', '1', 'Skills object (1)', 1, '[{\"added\": {}}]', 11, 1),
(11, '2025-09-13 11:22:55.341836', '1', 'Skills object (1)', 2, '[{\"changed\": {\"fields\": [\"SkillTopStatus\"]}}]', 11, 1),
(12, '2025-09-13 11:23:15.874936', '2', 'Skills object (2)', 1, '[{\"added\": {}}]', 11, 1),
(13, '2025-09-13 11:23:26.352943', '3', 'Skills object (3)', 1, '[{\"added\": {}}]', 11, 1),
(14, '2025-09-13 11:23:38.710611', '4', 'Skills object (4)', 1, '[{\"added\": {}}]', 11, 1),
(15, '2025-09-13 11:23:45.441358', '4', 'Skills object (4)', 2, '[{\"changed\": {\"fields\": [\"SkillTopStatus\"]}}]', 11, 1),
(16, '2025-09-13 11:23:57.821958', '5', 'Skills object (5)', 1, '[{\"added\": {}}]', 11, 1),
(17, '2025-09-13 11:24:09.533091', '6', 'Skills object (6)', 1, '[{\"added\": {}}]', 11, 1),
(18, '2025-09-13 11:24:30.452505', '7', 'Skills object (7)', 1, '[{\"added\": {}}]', 11, 1),
(19, '2025-09-13 11:24:42.705407', '8', 'Skills object (8)', 1, '[{\"added\": {}}]', 11, 1),
(20, '2025-09-13 11:32:35.514505', '8', 'Skills object (8)', 2, '[{\"changed\": {\"fields\": [\"SkillTopStatus\"]}}]', 11, 1),
(21, '2025-09-13 11:32:45.502480', '8', 'Skills object (8)', 2, '[{\"changed\": {\"fields\": [\"SkillTopStatus\"]}}]', 11, 1),
(22, '2025-09-13 11:39:22.660563', '8', 'Skills object (8)', 2, '[{\"changed\": {\"fields\": [\"SkillLevel\"]}}]', 11, 1),
(23, '2025-09-13 11:39:38.365367', '8', 'Skills object (8)', 2, '[{\"changed\": {\"fields\": [\"SkillLevel\"]}}]', 11, 1),
(24, '2025-09-13 19:25:33.386331', '1', 'Projects object (1)', 1, '[{\"added\": {}}]', 10, 1),
(25, '2025-09-13 19:25:59.857213', '2', 'Projects object (2)', 1, '[{\"added\": {}}]', 10, 1),
(26, '2025-09-13 19:29:31.791076', '1', 'Projects object (1)', 2, '[{\"changed\": {\"fields\": [\"ProjectIcon\"]}}]', 10, 1),
(27, '2025-09-13 19:29:42.701591', '1', 'Projects object (1)', 2, '[{\"changed\": {\"fields\": [\"ProjectIcon\"]}}]', 10, 1),
(28, '2025-09-13 19:36:10.593351', '1', 'FooterSocialNetworks object (1)', 1, '[{\"added\": {}}]', 8, 1),
(29, '2025-09-13 19:36:32.782236', '2', 'FooterSocialNetworks object (2)', 1, '[{\"added\": {}}]', 8, 1),
(30, '2025-09-13 19:36:57.202644', '3', 'FooterSocialNetworks object (3)', 1, '[{\"added\": {}}]', 8, 1),
(31, '2025-09-13 19:37:22.227981', '4', 'FooterSocialNetworks object (4)', 1, '[{\"added\": {}}]', 8, 1),
(32, '2025-09-13 19:38:15.200194', '5', 'FooterSocialNetworks object (5)', 1, '[{\"added\": {}}]', 8, 1);

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(7, 'core', 'contactmessages'),
(8, 'core', 'footersocialnetworks'),
(9, 'core', 'pageelement'),
(10, 'core', 'projects'),
(13, 'core', 'resumelink'),
(11, 'core', 'skills'),
(12, 'core', 'socialnetworks'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2025-09-10 14:30:58.041868'),
(2, 'auth', '0001_initial', '2025-09-10 14:30:58.499070'),
(3, 'admin', '0001_initial', '2025-09-10 14:30:58.605385'),
(4, 'admin', '0002_logentry_remove_auto_add', '2025-09-10 14:30:58.615694'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2025-09-10 14:30:58.625628'),
(6, 'contenttypes', '0002_remove_content_type_name', '2025-09-10 14:30:58.685646'),
(7, 'auth', '0002_alter_permission_name_max_length', '2025-09-10 14:30:58.738983'),
(8, 'auth', '0003_alter_user_email_max_length', '2025-09-10 14:30:58.755616'),
(9, 'auth', '0004_alter_user_username_opts', '2025-09-10 14:30:58.768126'),
(10, 'auth', '0005_alter_user_last_login_null', '2025-09-10 14:30:58.810406'),
(11, 'auth', '0006_require_contenttypes_0002', '2025-09-10 14:30:58.814359'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2025-09-10 14:30:58.859586'),
(13, 'auth', '0008_alter_user_username_max_length', '2025-09-10 14:30:58.896473'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2025-09-10 14:30:58.926147'),
(15, 'auth', '0010_alter_group_name_max_length', '2025-09-10 14:30:58.944373'),
(16, 'auth', '0011_update_proxy_permissions', '2025-09-10 14:30:58.955626'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2025-09-10 14:30:58.973563'),
(18, 'core', '0001_initial', '2025-09-10 14:30:58.989956'),
(19, 'sessions', '0001_initial', '2025-09-10 14:30:59.019980'),
(20, 'core', '0002_rename_contactmessage_contactmessages', '2025-09-10 14:31:51.854684'),
(21, 'core', '0003_footersocialnetworks_pageelement_projects_skills', '2025-09-12 10:06:44.586550'),
(22, 'core', '0004_socialnetworks', '2025-09-13 10:24:06.444336'),
(23, 'core', '0005_resumelink', '2025-09-14 12:58:58.232057');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('paj97awrzpsq7bnde1vavrbt1wjrlhbd', '.eJxVjDsOwyAQBe9CHaFlAX9SpvcZEAtLcBKBZOwqyt1jSy6S9s3MewvntzW7rfHi5iiuQonL70Y-PLkcID58uVcZalmXmeShyJM2OdXIr9vp_h1k3_JeG50CasUamBWDsh0mwEgDBbTIoKFXBjobE7LBoHfVex6IqSce9Sg-X9RIN90:1uxNCr:dw894gAATJkeivkbVwQ5qQKGXCV3bYmHlGru1y2LlOA', '2025-09-27 10:10:09.525877');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indexes for table `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indexes for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `core_contactmessages`
--
ALTER TABLE `core_contactmessages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `core_footersocialnetworks`
--
ALTER TABLE `core_footersocialnetworks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `core_pageelement`
--
ALTER TABLE `core_pageelement`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `core_projects`
--
ALTER TABLE `core_projects`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `core_resumelink`
--
ALTER TABLE `core_resumelink`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `core_skills`
--
ALTER TABLE `core_skills`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `core_socialnetworks`
--
ALTER TABLE `core_socialnetworks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indexes for table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indexes for table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `core_contactmessages`
--
ALTER TABLE `core_contactmessages`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `core_footersocialnetworks`
--
ALTER TABLE `core_footersocialnetworks`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `core_pageelement`
--
ALTER TABLE `core_pageelement`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `core_projects`
--
ALTER TABLE `core_projects`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `core_resumelink`
--
ALTER TABLE `core_resumelink`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `core_skills`
--
ALTER TABLE `core_skills`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `core_socialnetworks`
--
ALTER TABLE `core_socialnetworks`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
