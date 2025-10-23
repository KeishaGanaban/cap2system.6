-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 23, 2025 at 01:45 AM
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
-- Database: `hmisphp`
--

-- --------------------------------------------------------

--
-- Table structure for table `his_accounts`
--

CREATE TABLE `his_accounts` (
  `acc_id` int(200) NOT NULL,
  `acc_name` varchar(200) DEFAULT NULL,
  `acc_desc` text DEFAULT NULL,
  `acc_type` varchar(200) DEFAULT NULL,
  `acc_number` varchar(200) DEFAULT NULL,
  `acc_amount` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `his_accounts`
--

INSERT INTO `his_accounts` (`acc_id`, `acc_name`, `acc_desc`, `acc_type`, `acc_number`, `acc_amount`) VALUES
(1, 'Individual Retirement Account', '<p>IRA&rsquo;s are simply an account where you stash your money for retirement. The concept is pretty simple, your account balance is not taxed UNTIL you withdraw, at which point you pay the taxes there. This allows you to grow your account with interest without taxes taking away from the balance. The net result is you earn more money.</p>', 'Payable Account', '518703294', '25000'),
(2, 'Equity Bank', '<p>Find <em>bank account</em> stock <em>images</em> in HD and millions of other royalty-free stock photos, illustrations and vectors in the Shutterstock collection. Thousands of new</p>', 'Receivable Account', '753680912', '12566'),
(3, 'Test Account Name', '<p>This is a demo test</p>', 'Payable Account', '620157843', '1100');

-- --------------------------------------------------------

--
-- Table structure for table `his_admin`
--

CREATE TABLE `his_admin` (
  `ad_id` int(20) NOT NULL,
  `ad_fname` varchar(200) DEFAULT NULL,
  `ad_lname` varchar(200) DEFAULT NULL,
  `ad_email` varchar(200) DEFAULT NULL,
  `ad_pwd` varchar(200) DEFAULT NULL,
  `ad_dpic` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `his_admin`
--

INSERT INTO `his_admin` (`ad_id`, `ad_fname`, `ad_lname`, `ad_email`, `ad_pwd`, `ad_dpic`) VALUES
(1, 'System', 'Administrator', 'admin@mail.com', '4c7f5919e957f354d57243d37f223cf31e9e7181', 'doc-icon.png');

-- --------------------------------------------------------

--
-- Table structure for table `his_assets`
--

CREATE TABLE `his_assets` (
  `asst_id` int(20) NOT NULL,
  `asst_name` varchar(200) DEFAULT NULL,
  `asst_desc` longtext DEFAULT NULL,
  `asst_vendor` varchar(200) DEFAULT NULL,
  `asst_status` varchar(200) DEFAULT NULL,
  `asst_dept` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `his_checkup`
--

CREATE TABLE `his_checkup` (
  `check_id` int(20) NOT NULL,
  `check_number` varchar(200) DEFAULT NULL,
  `check_pat_number` varchar(200) DEFAULT NULL,
  `cons` varchar(500) DEFAULT NULL,
  `symptoms` varchar(500) DEFAULT NULL,
  `symptom_duration` varchar(500) DEFAULT NULL,
  `diagnosed_allergies` varchar(500) DEFAULT NULL,
  `check_rd` date DEFAULT NULL,
  `check_daterec` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `his_checkup`
--

INSERT INTO `his_checkup` (`check_id`, `check_number`, `check_pat_number`, `cons`, `symptoms`, `symptom_duration`, `diagnosed_allergies`, `check_rd`, `check_daterec`) VALUES
(1, '1KB9V', 'G4P9X', 'Migraine', 'Headache', '3', 'None', '2022-10-18', '2022-10-18 17:10:16'),
(2, 'ELYOM', 'T1M8R', 'Hypertension', 'Nausea', '2', 'None', '2022-10-18', '2022-10-18 01:49:55'),
(3, '4ZGRQ', 'EUK9O', 'Hypertension', 'Headache, Fatigue', '4', 'None', '2025-10-23', '2025-10-22 22:14:27');

-- --------------------------------------------------------

--
-- Table structure for table `his_civillians`
--

CREATE TABLE `his_civillians` (
  `civ_id` int(20) NOT NULL,
  `civ_fname` varchar(200) DEFAULT NULL,
  `civ_lname` varchar(200) DEFAULT NULL,
  `civ_dob` date DEFAULT NULL,
  `civ_age` int(11) DEFAULT NULL,
  `civ_phone` varchar(50) DEFAULT NULL,
  `civ_type` varchar(50) DEFAULT NULL,
  `civ_location` varchar(100) DEFAULT NULL,
  `civ_symptoms` varchar(200) DEFAULT NULL,
  `civ_conditions` varchar(200) DEFAULT NULL,
  `civ_allergies` varchar(200) DEFAULT NULL,
  `civ_number` varchar(200) DEFAULT NULL,
  `civ_date_joined` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `civ_diagnosis` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `his_civillians`
--

INSERT INTO `his_civillians` (`civ_id`, `civ_fname`, `civ_lname`, `civ_dob`, `civ_age`, `civ_phone`, `civ_type`, `civ_location`, `civ_symptoms`, `civ_conditions`, `civ_allergies`, `civ_number`, `civ_date_joined`, `civ_diagnosis`) VALUES
(1, 'Random', 'Three', '1990-05-10', 35, '2468103579', 'Male', 'Benguet', 'Stomach Ache', 'Asthma', 'None', 'G7X2B', '2025-10-22 21:25:18', 'Flu'),
(2, 'Random', 'Four', '1990-05-10', 35, '3579246810', 'Female', 'Apayao', 'Stomach Ache', 'Asthma', 'None', 'T9M4Q', '2025-10-22 21:25:18', 'Flu');

-- --------------------------------------------------------

--
-- Table structure for table `his_docs`
--

CREATE TABLE `his_docs` (
  `doc_id` int(20) NOT NULL,
  `doc_fname` varchar(200) DEFAULT NULL,
  `doc_lname` varchar(200) DEFAULT NULL,
  `doc_role` varchar(200) DEFAULT NULL,
  `doc_email` varchar(200) DEFAULT NULL,
  `doc_pwd` varchar(200) DEFAULT NULL,
  `doc_number` varchar(200) DEFAULT NULL,
  `doc_dpic` varchar(200) DEFAULT 'defaultimg.jpg',
  `doc_date_joined` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `his_docs`
--

INSERT INTO `his_docs` (`doc_id`, `doc_fname`, `doc_lname`, `doc_role`, `doc_email`, `doc_pwd`, `doc_number`, `doc_dpic`, `doc_date_joined`) VALUES
(5, 'Aletha', 'White', 'SHU', 'aletha@mail.com', 'dce0b27ba675df41e9cc07af80ec59c475810824', 'BKTWQ', 'defaultimg.jpg', '2025-10-22 21:25:16'),
(6, 'Felipe', 'Sab-it', 'Regional Doctor', 'bryan@mail.com', '55c3b5386c486feb662a0785f340938f518d547f', 'YDS7L', 'user-default-2-min.png', '2025-10-22 21:25:16'),
(12, 'Jessica', 'Spencer', 'SHU', 'jessica@mail.com', 'dce0b27ba675df41e9cc07af80ec59c475810824', '5VIFT', 'usric.png', '2025-10-22 21:25:16'),
(13, 'Test', '103', 'SHU', 'emp3@gmail.com', '63982e54a7aeb0d89910475ba6dbd3ca6dd4e5a1', 'CQT1U', 'defaultimg.jpg', '2025-10-22 21:26:34');

-- --------------------------------------------------------

--
-- Table structure for table `his_equipments`
--

CREATE TABLE `his_equipments` (
  `eqp_id` int(20) NOT NULL,
  `eqp_code` varchar(200) DEFAULT NULL,
  `eqp_name` varchar(200) DEFAULT NULL,
  `eqp_vendor` varchar(200) DEFAULT NULL,
  `eqp_desc` longtext DEFAULT NULL,
  `eqp_dept` varchar(200) DEFAULT NULL,
  `eqp_status` varchar(200) DEFAULT NULL,
  `eqp_qty` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `his_equipments`
--

INSERT INTO `his_equipments` (`eqp_id`, `eqp_code`, `eqp_name`, `eqp_vendor`, `eqp_desc`, `eqp_dept`, `eqp_status`, `eqp_qty`) VALUES
(2, '178640239', 'TestTubes', 'Casio', '<p>Testtubes are used to perform lab tests--</p>', 'Laboratory', 'Functioning', '700000'),
(3, '052367981', 'Surgical Robot', 'Nexus', '<p>Surgical Robots aid in surgey process.</p>', 'Surgical | Theatre', 'Functioning', '100');

-- --------------------------------------------------------

--
-- Table structure for table `his_laboratory`
--

CREATE TABLE `his_laboratory` (
  `lab_id` int(20) NOT NULL,
  `lab_pat_name` varchar(200) DEFAULT NULL,
  `lab_pat_condition` varchar(200) DEFAULT NULL,
  `lab_pat_number` varchar(200) DEFAULT NULL,
  `lab_pat_tests` longtext DEFAULT NULL,
  `lab_pat_results` longtext DEFAULT NULL,
  `lab_number` varchar(200) DEFAULT NULL,
  `lab_date_rec` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `his_laboratory`
--

INSERT INTO `his_laboratory` (`lab_id`, `lab_pat_name`, `lab_pat_condition`, `lab_pat_number`, `lab_pat_tests`, `lab_pat_results`, `lab_number`, `lab_date_rec`) VALUES
(1, 'Lorem Ipsum ', 'Flu', '7EW0L', '<ul><li><a href=\"https://www.medicalnewstoday.com/articles/179211.php\">Non-steroidal anti-inflammatory drugs</a> (NSAIDs) such as <a href=\"https://www.medicalnewstoday.com/articles/161255.php\">aspirin</a> or ibuprofen can help bring a fever down. These are available to purchase over-the-counter or <a target=\"_blank\" href=\"https://amzn.to/2qp3d0b\">online</a>. However, a mild fever may be helping combat the bacterium or virus that is causing the infection. It may not be ideal to bring it down.</li><li>If the fever has been caused by a bacterial infection, the doctor may prescribe an <a href=\"https://www.medicalnewstoday.com/articles/10278.php\">antibiotic</a>.</li><li>If a fever has been caused by a cold, which is caused by a viral infection, NSAIDs may be used to relieve uncomfortable symptoms. Antibiotics have no effect against viruses and will not be prescribed by your doctor for a viral infection.</li></ul>', '<ul><li>If the fever has been caused by a bacterial infection, the doctor may prescribe an <a href=\"https://www.medicalnewstoday.com/articles/10278.php\">antibiotic</a>.</li><li>If a fever has been caused by a cold, which is caused by a viral infection, NSAIDs may be used to relieve uncomfortable symptoms. Antibiotics have no effect against viruses and will not be prescribed by your doctor for a viral infection.</li></ul>', 'K67PL', '2020-01-12 13:32:07'),
(2, 'Mart Developers', 'Fever', '6P8HJ', '<ul><li>Body temperature</li><li>Blood</li><li>Stool</li><li>Urine</li></ul>', '<ul><li>Body Temperature 67 Degree Celcious(Abnormal)</li><li>Blood - Malaria Bacterial Tested Postive</li><li>Stool - Mucus tested postive</li><li>Urine -Urea Level were 20% higher than normal</li></ul><p><strong>Fever Tested Positive</strong></p>', '9DMN5', '2020-01-12 13:41:07'),
(3, 'John Doe', 'Malaria', 'RAV6C', '<p><strong>Pain areas: </strong>in the abdomen or muscles</p><p><strong>Whole body: </strong>chills, fatigue, fever, night sweats, shivering, or sweating</p><p><strong>Gastrointestinal: </strong>diarrhoea, nausea, or vomiting</p><p><strong>Also common: </strong>fast heart rate, headache, mental confusion, or pallor</p>', '<p><strong>Pain areas: </strong>in the abdomen or muscles -Tested Positive</p><p><strong>Whole body: </strong>chills, fatigue, fever, night sweats, shivering, or sweating - Tested Positive</p><p><strong>Gastrointestinal: </strong>diarrhoea, nausea, or vomiting - Tested Positive</p><p>&nbsp;</p>', '90ZNX', '2020-01-13 12:31:48'),
(4, 'Cynthia Connolly', 'Demo Test', '3Z14K', '<p>demo demo demo demo</p>', '<p>54545</p>', 'G0VZU', '2022-10-20 17:48:05'),
(5, 'Christine Moore', 'Demo Test', '4TLG0', '<ol><li>Test One</li><li>Test Two</li><li>Test Three</li><li>Test Four</li><li>Test Five</li></ol>', '<ol><li>Result One</li><li>Result Two</li><li>Result Three</li></ol>', 'RA4UM', '2022-10-22 11:01:11'),
(6, NULL, NULL, 'EUK9O', 'file_68f9577ba24ff4.39218319.png', NULL, 'KU8EC', '2025-10-22 22:15:23'),
(7, NULL, NULL, 'WKIJR', 'file_68f9683ded7f40.10740096.png', NULL, 'Q2RID', '2025-10-22 23:26:53'),
(8, NULL, NULL, 'WKIJR', 'file_68f968772da185.18674295.png', NULL, 'SA04C', '2025-10-22 23:27:51'),
(9, NULL, NULL, 'ZNDMP', 'file_68f968fcac8a35.74295729.png', NULL, '6WJPO', '2025-10-22 23:30:04');

-- --------------------------------------------------------

--
-- Table structure for table `his_medical_records`
--

CREATE TABLE `his_medical_records` (
  `mdr_id` int(20) NOT NULL,
  `mdr_number` varchar(200) DEFAULT NULL,
  `mdr_pat_name` varchar(200) DEFAULT NULL,
  `mdr_pat_adr` varchar(200) DEFAULT NULL,
  `mdr_pat_age` varchar(200) DEFAULT NULL,
  `mdr_pat_diagnosis` varchar(200) DEFAULT NULL,
  `mdr_pat_number` varchar(200) DEFAULT NULL,
  `mdr_pat_prescr` longtext DEFAULT NULL,
  `mdr_date_rec` timestamp(4) NOT NULL DEFAULT current_timestamp(4) ON UPDATE current_timestamp(4)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `his_patients`
--

CREATE TABLE `his_patients` (
  `pat_id` int(20) NOT NULL,
  `pat_fname` varchar(200) DEFAULT NULL,
  `pat_lname` varchar(200) DEFAULT NULL,
  `pat_dob` date DEFAULT NULL,
  `pat_age` int(11) DEFAULT NULL,
  `pat_addr` varchar(255) DEFAULT NULL,
  `pat_position` varchar(255) DEFAULT NULL,
  `pat_phone` varchar(50) DEFAULT NULL,
  `pat_type` varchar(50) DEFAULT NULL,
  `pat_location` varchar(100) DEFAULT NULL,
  `pat_number` varchar(100) DEFAULT NULL,
  `pat_email` varchar(200) DEFAULT NULL,
  `pat_pwd` varchar(200) DEFAULT NULL,
  `pat_dpic` varchar(200) DEFAULT 'defaultimg.jpg',
  `pat_discharge_status` varchar(200) DEFAULT NULL,
  `pat_date_joined` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `pat_diagnosis` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `his_patients`
--

INSERT INTO `his_patients` (`pat_id`, `pat_fname`, `pat_lname`, `pat_dob`, `pat_age`, `pat_addr`, `pat_position`, `pat_phone`, `pat_type`, `pat_location`, `pat_number`, `pat_email`, `pat_pwd`, `pat_dpic`, `pat_discharge_status`, `pat_date_joined`, `pat_diagnosis`) VALUES
(1, 'Random', 'One', '1990-05-10', 35, '123 Main St', 'Patrolman / Patrolwoman (Pat)', '9876543210', 'Male', 'Benguet', 'G4P9X', 'rando1@gmail.com', '1234', 'defaultimg.jpg', 'Diagnosed', '2025-10-22 21:25:18', 'Flu'),
(2, 'Random', 'Two', '1990-05-10', 35, '456 Main St', 'Police Corporal (PCpl)', '0123456789', 'Female', 'Mountain Province', 'T1M8R', 'rando2@gmail.com', '1234', 'defaultimg.jpg', 'Diagnosed', '2025-10-22 21:25:18', 'Food Poisoning'),
(13, 'Police', '5', '2025-10-15', 32, 'adsfbngshgd', 'Police Executive Master Sergeant (PEMS)', '9934950718', 'Female', 'Apayao', 'ZNDMP', 'popo5@gmail.com', '$2y$10$m3I1NIfACkHX9CiGD21DpuM/24B072.JkkBOZrJifdyDhKbhtcRRS', 'defaultimg.jpg', NULL, '2025-10-22 21:27:09', NULL),
(14, 'Police', '4', '2025-10-15', 34, 'sgrhtdjf', 'Police Lieutenant (PLT)', '9934950718', 'Female', 'Benguet', 'WKIJR', 'popo4@gmail.com', '$2y$10$B/jnXOCO3hTP4P.uKR4ZM.ON5ZrBOEDysgwAb4H3DLDgtrqzYVtlC', 'defaultimg.jpg', NULL, '2025-10-22 21:38:17', NULL),
(15, 'Police', '3', '2025-10-15', 56, 'sgrhtdjf', 'Police General (PGEN)', '9934950718', 'Male', 'Baguio City', 'EUK9O', 'popo3@gmail.com', '$2y$10$Q2/mvaPU9SCIVzMzScAwiuOeaIO9gezB22wccACEctPTJek1ZyM1i', 'defaultimg.jpg', NULL, '2025-10-22 21:44:17', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `his_prescriptions`
--

CREATE TABLE `his_prescriptions` (
  `pres_id` int(200) NOT NULL,
  `pres_pat_name` varchar(200) DEFAULT NULL,
  `pres_pat_age` varchar(200) DEFAULT NULL,
  `pres_pat_number` varchar(200) DEFAULT NULL,
  `pres_number` varchar(200) DEFAULT NULL,
  `pres_pat_addr` varchar(200) DEFAULT NULL,
  `pres_pat_type` varchar(200) DEFAULT NULL,
  `pres_pat_condition` varchar(200) DEFAULT NULL,
  `pres_date` timestamp(4) NOT NULL DEFAULT current_timestamp(4) ON UPDATE current_timestamp(4),
  `pres_pat_diagnosis` varchar(200) DEFAULT NULL,
  `pres_ins` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `his_pwdresets`
--

CREATE TABLE `his_pwdresets` (
  `id` int(20) NOT NULL,
  `email` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `his_vitals`
--

CREATE TABLE `his_vitals` (
  `vit_id` int(20) NOT NULL,
  `vit_number` varchar(200) DEFAULT NULL,
  `vit_pat_number` varchar(200) DEFAULT NULL,
  `vit_bodytemp` varchar(200) DEFAULT NULL,
  `vit_heartpulse` varchar(200) DEFAULT NULL,
  `vit_resprate` varchar(200) DEFAULT NULL,
  `vit_bloodpress` varchar(200) DEFAULT NULL,
  `vit_daterec` timestamp(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `his_vitals`
--

INSERT INTO `his_vitals` (`vit_id`, `vit_number`, `vit_pat_number`, `vit_bodytemp`, `vit_heartpulse`, `vit_resprate`, `vit_bloodpress`, `vit_daterec`) VALUES
(1, '7X1DG', 'EUK9O', '36', '100', '81', '120', '2025-10-22 22:15:42.818235'),
(2, 'V90F6', 'ZNDMP', '36', '100', '81', '120', '2025-10-22 23:43:46.492841');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `his_accounts`
--
ALTER TABLE `his_accounts`
  ADD PRIMARY KEY (`acc_id`);

--
-- Indexes for table `his_admin`
--
ALTER TABLE `his_admin`
  ADD PRIMARY KEY (`ad_id`);

--
-- Indexes for table `his_assets`
--
ALTER TABLE `his_assets`
  ADD PRIMARY KEY (`asst_id`);

--
-- Indexes for table `his_checkup`
--
ALTER TABLE `his_checkup`
  ADD PRIMARY KEY (`check_id`);

--
-- Indexes for table `his_civillians`
--
ALTER TABLE `his_civillians`
  ADD PRIMARY KEY (`civ_id`);

--
-- Indexes for table `his_docs`
--
ALTER TABLE `his_docs`
  ADD PRIMARY KEY (`doc_id`),
  ADD UNIQUE KEY `doc_email_unique` (`doc_email`);

--
-- Indexes for table `his_equipments`
--
ALTER TABLE `his_equipments`
  ADD PRIMARY KEY (`eqp_id`);

--
-- Indexes for table `his_laboratory`
--
ALTER TABLE `his_laboratory`
  ADD PRIMARY KEY (`lab_id`);

--
-- Indexes for table `his_medical_records`
--
ALTER TABLE `his_medical_records`
  ADD PRIMARY KEY (`mdr_id`);

--
-- Indexes for table `his_patients`
--
ALTER TABLE `his_patients`
  ADD PRIMARY KEY (`pat_id`),
  ADD UNIQUE KEY `pat_email_unique` (`pat_email`);

--
-- Indexes for table `his_prescriptions`
--
ALTER TABLE `his_prescriptions`
  ADD PRIMARY KEY (`pres_id`);

--
-- Indexes for table `his_pwdresets`
--
ALTER TABLE `his_pwdresets`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `his_vitals`
--
ALTER TABLE `his_vitals`
  ADD PRIMARY KEY (`vit_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `his_accounts`
--
ALTER TABLE `his_accounts`
  MODIFY `acc_id` int(200) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `his_admin`
--
ALTER TABLE `his_admin`
  MODIFY `ad_id` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `his_assets`
--
ALTER TABLE `his_assets`
  MODIFY `asst_id` int(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `his_checkup`
--
ALTER TABLE `his_checkup`
  MODIFY `check_id` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `his_civillians`
--
ALTER TABLE `his_civillians`
  MODIFY `civ_id` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `his_docs`
--
ALTER TABLE `his_docs`
  MODIFY `doc_id` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `his_equipments`
--
ALTER TABLE `his_equipments`
  MODIFY `eqp_id` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `his_laboratory`
--
ALTER TABLE `his_laboratory`
  MODIFY `lab_id` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `his_medical_records`
--
ALTER TABLE `his_medical_records`
  MODIFY `mdr_id` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `his_patients`
--
ALTER TABLE `his_patients`
  MODIFY `pat_id` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `his_vitals`
--
ALTER TABLE `his_vitals`
  MODIFY `vit_id` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
