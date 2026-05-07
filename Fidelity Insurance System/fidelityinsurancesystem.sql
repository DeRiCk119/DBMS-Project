-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 07, 2026 at 12:40 AM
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
-- Database: `fidelityinsurancesystem`
--

-- --------------------------------------------------------

--
-- Table structure for table `agents`
--

CREATE TABLE `agents` (
  `Agent_Id` int(11) NOT NULL,
  `Licence_No` int(11) DEFAULT NULL,
  `AgencyAffiliation` enum('Captive','Independent') DEFAULT NULL,
  `Commission_Rate` smallint(6) DEFAULT NULL,
  `Hire_Date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `agents`
--

INSERT INTO `agents` (`Agent_Id`, `Licence_No`, `AgencyAffiliation`, `Commission_Rate`, `Hire_Date`) VALUES
(1, 88201, 'Independent', 10, '2023-01-15'),
(2, 88205, 'Captive', 8, '2023-05-20'),
(3, 12345, 'Independent', 10, '2023-01-10'),
(4, 67890, 'Captive', 8, '2023-05-15');

-- --------------------------------------------------------

--
-- Table structure for table `claims`
--

CREATE TABLE `claims` (
  `ClaimId` int(11) NOT NULL,
  `PolicyId` int(11) NOT NULL,
  `EmployeeId` int(11) NOT NULL,
  `Claim_Details` varchar(300) DEFAULT NULL,
  `Amount_Claimed` decimal(15,0) NOT NULL,
  `Date_Of_Incident` date NOT NULL,
  `PoliceCaseNo` int(11) NOT NULL,
  `Claim_Status` enum('Pending','Approved','Cancelled') DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `clients`
--

CREATE TABLE `clients` (
  `ClientId` int(11) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `BusinessNature` varchar(100) NOT NULL,
  `Tax_Id` int(11) NOT NULL,
  `Address` varchar(150) NOT NULL,
  `ContactInfo` varchar(150) DEFAULT NULL,
  `RiskType` enum('Low','Medium','High') DEFAULT 'Low',
  `AnualTurnover` decimal(15,0) DEFAULT NULL,
  `EmployeeNumber` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `clients`
--

INSERT INTO `clients` (`ClientId`, `Name`, `BusinessNature`, `Tax_Id`, `Address`, `ContactInfo`, `RiskType`, `AnualTurnover`, `EmployeeNumber`) VALUES
(1, 'Mbarara Farmers Coop', 'Agriculture', 10029384, 'High Street, Mbarara', NULL, 'Low', 500000000, 45),
(2, 'Delta Tech Solutions', 'IT Services', 20038475, 'Plot 12, Kampala Rd', NULL, 'Medium', 1200000000, 120),
(5, 'Mbarara Agri-Coop', 'Agriculture', 1001122, 'Mbarara City North', '0770123456', 'Low', 500000000, 50),
(6, 'Kampala Tech Hub', 'IT Services', 2002233, 'Plot 10, Jinja Rd', '0700987654', 'Medium', 1200000000, 120);

-- --------------------------------------------------------

--
-- Table structure for table `clients_employees`
--

CREATE TABLE `clients_employees` (
  `EmployeeId` int(11) NOT NULL,
  `PolicyId` int(11) NOT NULL,
  `Emp_Name` varchar(100) NOT NULL,
  `E_Mail` varchar(100) DEFAULT NULL,
  `Tel_No` char(10) NOT NULL,
  `Duties` varchar(200) NOT NULL,
  `EHire_Date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `clients_employees`
--

INSERT INTO `clients_employees` (`EmployeeId`, `PolicyId`, `Emp_Name`, `E_Mail`, `Tel_No`, `Duties`, `EHire_Date`) VALUES
(3, 1, 'John Kato', 'kato.j@mbarara.org', '0772111222', 'Cashier', '2022-06-01'),
(4, 2, 'Sarah Namuli', 's.namuli@kptech.com', '0701333444', 'IT Administrator', '2021-03-10');

-- --------------------------------------------------------

--
-- Table structure for table `coverage_type`
--

CREATE TABLE `coverage_type` (
  `CoverageId` int(11) NOT NULL,
  `Category` enum('Individual','Collective','Blanket','Floater') DEFAULT 'Blanket',
  `Coverage_Limit` decimal(15,0) DEFAULT 50000000,
  `Deductible` decimal(15,0) DEFAULT 0,
  `Risk` set('Theft','Forgery','Fraud','Cyber') DEFAULT 'Theft',
  `Details` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `coverage_type`
--

INSERT INTO `coverage_type` (`CoverageId`, `Category`, `Coverage_Limit`, `Deductible`, `Risk`, `Details`) VALUES
(1, 'Blanket', 100000000, 500000, 'Theft,Fraud', 'Covers all staff for large scale embezzlement'),
(2, 'Individual', 50000000, 200000, 'Forgery', 'Specific cover for the Chief Accountant'),
(3, 'Collective', 75000000, 100000, 'Theft,Cyber', 'Covers the entire IT and Finance departments'),
(4, 'Blanket', 100000000, 500000, 'Theft,Fraud', 'Full organization-wide coverage'),
(5, 'Individual', 50000000, 250000, 'Forgery', 'Specific coverage for high-level officials'),
(6, 'Collective', 75000000, 150000, 'Theft,Cyber', 'Group coverage for the finance department');

-- --------------------------------------------------------

--
-- Table structure for table `policy`
--

CREATE TABLE `policy` (
  `PolicyId` int(11) NOT NULL,
  `CoverageId` int(11) DEFAULT NULL,
  `ClientId` int(11) DEFAULT NULL,
  `Agent_Id` int(11) DEFAULT NULL,
  `PolicyName` varchar(100) NOT NULL,
  `ApplicationDate` datetime NOT NULL DEFAULT current_timestamp(),
  `PolicyStatus` enum('Pending','Active','Cancelled') NOT NULL DEFAULT 'Active',
  `ExpiryDate` datetime NOT NULL DEFAULT (current_timestamp() + interval 2 year)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `policy`
--

INSERT INTO `policy` (`PolicyId`, `CoverageId`, `ClientId`, `Agent_Id`, `PolicyName`, `ApplicationDate`, `PolicyStatus`, `ExpiryDate`) VALUES
(1, 1, 1, 1, 'Standard Farmers Blanket Bond', '2026-05-06 18:19:48', 'Active', '2028-05-06 18:19:48'),
(2, 3, 2, 2, 'Tech Team Collective Cover', '2026-05-06 18:19:48', 'Active', '2028-05-06 18:19:48'),
(3, 1, 1, 1, 'Agri-Fidelity Blanket Bond', '2026-05-06 18:44:50', 'Active', '2028-05-06 18:44:50'),
(4, 3, 2, 2, 'Tech Team Collective Cover', '2026-05-06 18:44:50', 'Active', '2028-05-06 18:44:50');

-- --------------------------------------------------------

--
-- Table structure for table `premium`
--

CREATE TABLE `premium` (
  `PaytID` int(11) NOT NULL,
  `PolicyId` int(11) NOT NULL,
  `Amount_Paid` decimal(15,0) DEFAULT NULL,
  `Transaction_Type` enum('Premium','Claim Payout') DEFAULT NULL,
  `Payment_Method` enum('Cash','Mobile Money','Bank Transfer','Cheque','Credit Card') DEFAULT 'Cash',
  `Payment_Date` date NOT NULL,
  `Payment_Status` enum('Pending','Approved','Rejected') DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `premium`
--

INSERT INTO `premium` (`PaytID`, `PolicyId`, `Amount_Paid`, `Transaction_Type`, `Payment_Method`, `Payment_Date`, `Payment_Status`) VALUES
(3, 1, 2000000, 'Premium', 'Bank Transfer', '2024-02-01', 'Approved'),
(4, 2, 3500000, 'Premium', 'Mobile Money', '2024-02-05', 'Approved');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `agents`
--
ALTER TABLE `agents`
  ADD PRIMARY KEY (`Agent_Id`);

--
-- Indexes for table `claims`
--
ALTER TABLE `claims`
  ADD PRIMARY KEY (`ClaimId`),
  ADD KEY `PolicyId` (`PolicyId`),
  ADD KEY `EmployeeId` (`EmployeeId`);

--
-- Indexes for table `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`ClientId`),
  ADD UNIQUE KEY `Tax_Id` (`Tax_Id`);

--
-- Indexes for table `clients_employees`
--
ALTER TABLE `clients_employees`
  ADD PRIMARY KEY (`EmployeeId`),
  ADD KEY `PolicyId` (`PolicyId`);

--
-- Indexes for table `coverage_type`
--
ALTER TABLE `coverage_type`
  ADD PRIMARY KEY (`CoverageId`);

--
-- Indexes for table `policy`
--
ALTER TABLE `policy`
  ADD PRIMARY KEY (`PolicyId`),
  ADD KEY `CoverageId` (`CoverageId`),
  ADD KEY `ClientId` (`ClientId`),
  ADD KEY `Agent_Id` (`Agent_Id`);

--
-- Indexes for table `premium`
--
ALTER TABLE `premium`
  ADD PRIMARY KEY (`PaytID`),
  ADD KEY `PolicyId` (`PolicyId`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `agents`
--
ALTER TABLE `agents`
  MODIFY `Agent_Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `claims`
--
ALTER TABLE `claims`
  MODIFY `ClaimId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `clients`
--
ALTER TABLE `clients`
  MODIFY `ClientId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `clients_employees`
--
ALTER TABLE `clients_employees`
  MODIFY `EmployeeId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `coverage_type`
--
ALTER TABLE `coverage_type`
  MODIFY `CoverageId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `policy`
--
ALTER TABLE `policy`
  MODIFY `PolicyId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `premium`
--
ALTER TABLE `premium`
  MODIFY `PaytID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `claims`
--
ALTER TABLE `claims`
  ADD CONSTRAINT `claims_ibfk_1` FOREIGN KEY (`PolicyId`) REFERENCES `policy` (`PolicyId`) ON DELETE CASCADE,
  ADD CONSTRAINT `claims_ibfk_2` FOREIGN KEY (`EmployeeId`) REFERENCES `clients_employees` (`EmployeeId`) ON DELETE CASCADE;

--
-- Constraints for table `clients_employees`
--
ALTER TABLE `clients_employees`
  ADD CONSTRAINT `clients_employees_ibfk_1` FOREIGN KEY (`PolicyId`) REFERENCES `policy` (`PolicyId`) ON DELETE CASCADE;

--
-- Constraints for table `policy`
--
ALTER TABLE `policy`
  ADD CONSTRAINT `policy_ibfk_1` FOREIGN KEY (`CoverageId`) REFERENCES `coverage_type` (`CoverageId`) ON DELETE CASCADE,
  ADD CONSTRAINT `policy_ibfk_2` FOREIGN KEY (`ClientId`) REFERENCES `clients` (`ClientId`) ON DELETE CASCADE,
  ADD CONSTRAINT `policy_ibfk_3` FOREIGN KEY (`Agent_Id`) REFERENCES `agents` (`Agent_Id`) ON DELETE CASCADE;

--
-- Constraints for table `premium`
--
ALTER TABLE `premium`
  ADD CONSTRAINT `premium_ibfk_1` FOREIGN KEY (`PolicyId`) REFERENCES `policy` (`PolicyId`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
