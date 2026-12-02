-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 02, 2026 at 05:07 AM
-- Server version: 10.11.19-MariaDB
-- PHP Version: 8.5.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `hotel_management`
--

-- --------------------------------------------------------

--
-- Table structure for table `bill`
--

CREATE TABLE `bill` (
  `Bill_ID` int(11) NOT NULL,
  `Reservation_ID` int(11) NOT NULL,
  `Total_Amount` decimal(10,2) NOT NULL,
  `Taxes` decimal(10,2) NOT NULL DEFAULT 0.00,
  `Discount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `Final_Amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `Payment_Method` enum('Cash','Card','Mobile Banking','Bank Transfer') NOT NULL,
  `Payment_Status` enum('Pending','Partial','Paid','Refunded') NOT NULL DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bill`
--

INSERT INTO `bill` (`Bill_ID`, `Reservation_ID`, `Total_Amount`, `Taxes`, `Discount`, `Final_Amount`, `Payment_Method`, `Payment_Status`) VALUES
(1, 1, 20000.00, 3000.00, 500.00, 22500.00, 'Cash', 'Paid'),
(2, 2, 14000.00, 2100.00, 0.00, 16100.00, 'Card', 'Paid'),
(3, 3, 16000.00, 2400.00, 500.00, 17900.00, 'Mobile Banking', 'Pending'),
(4, 4, 200000.00, 30000.00, 5000.00, 225000.00, 'Bank Transfer', 'Partial'),
(5, 5, 20000.00, 3000.00, 1000.00, 22000.00, 'Card', 'Paid'),
(6, 6, 14000.00, 2100.00, 0.00, 16100.00, 'Mobile Banking', 'Pending');

--
-- Triggers `bill`
--
DELIMITER $$
CREATE TRIGGER `trg_bill_calculate_before_insert` BEFORE INSERT ON `bill` FOR EACH ROW BEGIN
 IF NEW.`Total_Amount` < 0 OR NEW.`Taxes` < 0 OR NEW.`Discount` < 0
    OR NEW.`Discount` > (NEW.`Total_Amount` + NEW.`Taxes`) THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Invalid bill amounts';
 END IF;
 SET NEW.`Final_Amount`=NEW.`Total_Amount`+NEW.`Taxes`-NEW.`Discount`;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_bill_calculate_before_update` BEFORE UPDATE ON `bill` FOR EACH ROW BEGIN
 IF NEW.`Total_Amount` < 0 OR NEW.`Taxes` < 0 OR NEW.`Discount` < 0
    OR NEW.`Discount` > (NEW.`Total_Amount` + NEW.`Taxes`) THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Invalid bill amounts';
 END IF;
 SET NEW.`Final_Amount`=NEW.`Total_Amount`+NEW.`Taxes`-NEW.`Discount`;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `employee`
--

CREATE TABLE `employee` (
  `employeeID` varchar(5) NOT NULL,
  `fullName` varchar(100) NOT NULL,
  `designation` varchar(50) NOT NULL,
  `salary` decimal(10,2) NOT NULL,
  `joiningDate` date NOT NULL,
  `employeeStatus` enum('Active','Inactive','Retired','Resigned') NOT NULL,
  `Hotel_ID` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employee`
--

INSERT INTO `employee` (`employeeID`, `fullName`, `designation`, `salary`, `joiningDate`, `employeeStatus`, `Hotel_ID`) VALUES
('E01', 'Hasan Ali', 'Manager', 50000.00, '2020-01-15', 'Active', 'H100'),
('E02', 'Nabila Islam', 'Receptionist', 30000.00, '2021-02-10', 'Active', 'H101'),
('E03', 'Imran Hossain', 'Chef', 35000.00, '2022-03-12', 'Inactive', 'H102'),
('E04', 'Tania Akter', 'Housekeeper', 25000.00, '2021-05-20', 'Active', 'H103'),
('E05', 'Shakil Ahmed', 'Manager', 45000.00, '2021-06-15', 'Retired', 'H104'),
('E06', 'Rakib Hasan', 'Receptionist', 28000.00, '2023-01-10', 'Resigned', 'H105');

-- --------------------------------------------------------

--
-- Table structure for table `guest`
--

CREATE TABLE `guest` (
  `guestID` varchar(5) NOT NULL,
  `fullName` varchar(100) NOT NULL,
  `phoneNumber` int(11) NOT NULL,
  `email` varchar(150) NOT NULL,
  `address` varchar(250) NOT NULL,
  `nationality` varchar(50) NOT NULL,
  `identificationNumber` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `guest`
--

INSERT INTO `guest` (`guestID`, `fullName`, `phoneNumber`, `email`, `address`, `nationality`, `identificationNumber`) VALUES
('G001', 'Rahim Ahmed', 1726378301, 'rahim@example.com', 'Banani, Dhaka', 'Bangladeshi', 'NID100001'),
('G002', 'Karim Hasan', 1788844402, 'karim@example.com', 'Gulshan, Dhaka', 'Bangladeshi', 'NID100002'),
('G003', 'Nila Sultana', 1766778703, 'nila@example.com', 'Dhanmondi, Dhaka', 'Bangladeshi', 'NID100003'),
('G004', 'Arif Khan', 1954256604, 'arif@example.com', 'Coxs Bazar', 'Bangladeshi', 'NID100004'),
('G005', 'Nusrat Jahan', 1747387405, 'nusrat@example.com', 'Bandarban', 'Bangladeshi', 'NID100005'),
('G006', 'Fahim Hossain', 1812345606, 'fahim@example.com', 'Sylhet', 'Bangladeshi', 'NID100006');

-- --------------------------------------------------------

--
-- Table structure for table `hotel`
--

CREATE TABLE `hotel` (
  `Hotel_ID` varchar(10) NOT NULL,
  `Hotel_Name` varchar(120) NOT NULL,
  `Address` varchar(250) NOT NULL,
  `City` varchar(50) NOT NULL,
  `Contact_Number` int(11) NOT NULL,
  `Star_Rating` enum('3','4','5','') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hotel`
--

INSERT INTO `hotel` (`Hotel_ID`, `Hotel_Name`, `Address`, `City`, `Contact_Number`, `Star_Rating`) VALUES
('H100', 'Grand Hotel', 'Banani-1213', 'Dhaka', 1726378367, '4'),
('H101', 'Crown Hotel', 'Gulshan-1200', 'Dhaka', 1788844437, '5'),
('H102', 'City Inn', 'Mohakhali-16/5', 'Dhaka', 1766778774, '4'),
('H103', 'Sea View Hotel', 'Dolphin Mor ', 'Cox\'s Bazar', 1954256678, '3'),
('H104', 'Hill View', 'Meghla Road', 'Bandarban', 1747387455, '5'),
('H105', 'Rose Garden', 'ZindaBazar', 'Sylhet', 1812345679, '3');

-- --------------------------------------------------------

--
-- Table structure for table `reservation`
--

CREATE TABLE `reservation` (
  `Reservation_ID` int(11) NOT NULL,
  `Booking_Date` date NOT NULL,
  `Check_In_Date` date NOT NULL,
  `Check_Out_Date` date NOT NULL,
  `Number_Of_Guests` int(11) NOT NULL,
  `Reservation_Status` enum('Pending','Confirmed','Checked-In','Checked-Out','Cancelled') NOT NULL DEFAULT 'Pending',
  `guestID` varchar(5) NOT NULL,
  `Room_ID` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reservation`
--

INSERT INTO `reservation` (`Reservation_ID`, `Booking_Date`, `Check_In_Date`, `Check_Out_Date`, `Number_Of_Guests`, `Reservation_Status`, `guestID`, `Room_ID`) VALUES
(1, '2026-12-01', '2026-12-05', '2026-12-07', 2, 'Confirmed', 'G001', 'R101'),
(2, '2026-12-01', '2026-12-06', '2026-12-08', 2, 'Confirmed', 'G002', 'R102'),
(3, '2026-12-01', '2026-12-07', '2026-12-09', 3, 'Pending', 'G003', 'R105'),
(4, '2026-12-01', '2026-12-08', '2026-12-10', 2, 'Confirmed', 'G004', 'R106'),
(5, '2026-12-02', '2026-12-11', '2026-12-13', 2, 'Confirmed', 'G005', 'R101'),
(6, '2026-12-02', '2026-12-12', '2026-12-14', 1, 'Pending', 'G006', 'R102');

--
-- Triggers `reservation`
--
DELIMITER $$
CREATE TRIGGER `trg_reservation_check_room` BEFORE INSERT ON `reservation` FOR EACH ROW BEGIN
 IF NEW.`Check_Out_Date` <= NEW.`Check_In_Date` THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Check-out date must be after check-in date';
 END IF;
 IF NEW.`Number_Of_Guests` <= 0 THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Number of guests must be greater than zero';
 END IF;
 IF NEW.`Reservation_Status` <> 'Cancelled' AND EXISTS (
  SELECT 1 FROM `reservation` R
  WHERE R.`Room_ID`=NEW.`Room_ID`
    AND R.`Reservation_Status` <> 'Cancelled'
    AND NEW.`Check_In_Date` < R.`Check_Out_Date`
    AND NEW.`Check_Out_Date` > R.`Check_In_Date`
 ) THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Room is already reserved for the selected dates';
 END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_reservation_check_room_update` BEFORE UPDATE ON `reservation` FOR EACH ROW BEGIN
 IF NEW.`Check_Out_Date` <= NEW.`Check_In_Date` THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Check-out date must be after check-in date';
 END IF;
 IF NEW.`Number_Of_Guests` <= 0 THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Number of guests must be greater than zero';
 END IF;
 IF NEW.`Reservation_Status` <> 'Cancelled' AND EXISTS (
  SELECT 1 FROM `reservation` R
  WHERE R.`Room_ID`=NEW.`Room_ID`
    AND R.`Reservation_ID` <> OLD.`Reservation_ID`
    AND R.`Reservation_Status` <> 'Cancelled'
    AND NEW.`Check_In_Date` < R.`Check_Out_Date`
    AND NEW.`Check_Out_Date` > R.`Check_In_Date`
 ) THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Room is already reserved for the selected dates';
 END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_reservation_delete_log` BEFORE DELETE ON `reservation` FOR EACH ROW BEGIN
 INSERT INTO `reservation_delete_log` (`Reservation_ID`,`guestID`,`Room_ID`)
 VALUES (OLD.`Reservation_ID`,OLD.`guestID`,OLD.`Room_ID`);
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `reservation_delete_log`
--

CREATE TABLE `reservation_delete_log` (
  `Log_ID` int(11) NOT NULL,
  `Reservation_ID` int(11) NOT NULL,
  `guestID` varchar(5) NOT NULL,
  `Room_ID` varchar(10) NOT NULL,
  `Deleted_At` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `room`
--

CREATE TABLE `room` (
  `Room_ID` varchar(10) NOT NULL,
  `Room_Number` varchar(5) NOT NULL,
  `Room_Type` enum('Standard','Double','Twin','Single','Deluxe','Suit') NOT NULL,
  `Floor_Number` int(2) NOT NULL,
  `Capacity` enum('1','2','3','4') NOT NULL,
  `Nightly_Rate` decimal(10,2) NOT NULL,
  `Availability_Status` enum('Available','Not Available','Booked','') NOT NULL,
  `Hotel_ID` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `room`
--

INSERT INTO `room` (`Room_ID`, `Room_Number`, `Room_Type`, `Floor_Number`, `Capacity`, `Nightly_Rate`, `Availability_Status`, `Hotel_ID`) VALUES
('R101', '1001', 'Deluxe', 1, '2', 10000.00, 'Available', 'H100'),
('R102', '1002', 'Standard', 1, '2', 7000.00, 'Available', 'H101'),
('R103', '2003', 'Suit', 2, '4', 20000.00, 'Booked', 'H102'),
('R104', '2004', 'Single', 2, '1', 5000.00, 'Not Available', 'H103'),
('R105', '3005', 'Double', 3, '3', 8000.00, 'Available', 'H104'),
('R106', '3006', 'Twin', 3, '2', 100000.00, 'Available', 'H105');

-- --------------------------------------------------------

--
-- Table structure for table `service`
--

CREATE TABLE `service` (
  `Service_ID` int(11) NOT NULL,
  `Bill_ID` int(11) NOT NULL,
  `Service_Type` enum('Laundry','Transportation','Spa','Room Service') NOT NULL,
  `Quantity` int(11) NOT NULL DEFAULT 1,
  `Charge` decimal(10,2) NOT NULL,
  `Service_Date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `service`
--

INSERT INTO `service` (`Service_ID`, `Bill_ID`, `Service_Type`, `Quantity`, `Charge`, `Service_Date`) VALUES
(1, 1, 'Laundry', 2, 500.00, '2026-12-06'),
(2, 1, 'Room Service', 1, 800.00, '2026-12-06'),
(3, 2, 'Transportation', 1, 1200.00, '2026-12-07'),
(4, 2, 'Laundry', 1, 300.00, '2026-12-07'),
(5, 3, 'Spa', 2, 1500.00, '2026-12-08'),
(6, 4, 'Room Service', 2, 600.00, '2026-12-09'),
(7, 5, 'Laundry', 3, 750.00, '2026-12-12'),
(8, 5, 'Transportation', 1, 1000.00, '2026-12-12'),
(9, 6, 'Room Service', 2, 900.00, '2026-12-13');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bill`
--
ALTER TABLE `bill`
  ADD PRIMARY KEY (`Bill_ID`),
  ADD UNIQUE KEY `uq_bill_reservation` (`Reservation_ID`);

--
-- Indexes for table `employee`
--
ALTER TABLE `employee`
  ADD PRIMARY KEY (`employeeID`),
  ADD KEY `foreignKey` (`Hotel_ID`);

--
-- Indexes for table `guest`
--
ALTER TABLE `guest`
  ADD PRIMARY KEY (`guestID`);

--
-- Indexes for table `hotel`
--
ALTER TABLE `hotel`
  ADD PRIMARY KEY (`Hotel_ID`),
  ADD UNIQUE KEY `Contact_Number` (`Contact_Number`);

--
-- Indexes for table `reservation`
--
ALTER TABLE `reservation`
  ADD PRIMARY KEY (`Reservation_ID`),
  ADD KEY `idx_reservation_guest` (`guestID`),
  ADD KEY `idx_reservation_room` (`Room_ID`);

--
-- Indexes for table `reservation_delete_log`
--
ALTER TABLE `reservation_delete_log`
  ADD PRIMARY KEY (`Log_ID`);

--
-- Indexes for table `room`
--
ALTER TABLE `room`
  ADD PRIMARY KEY (`Room_ID`),
  ADD KEY `FOREIGN KEY` (`Hotel_ID`);

--
-- Indexes for table `service`
--
ALTER TABLE `service`
  ADD PRIMARY KEY (`Service_ID`),
  ADD KEY `idx_service_bill` (`Bill_ID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bill`
--
ALTER TABLE `bill`
  MODIFY `Bill_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `reservation`
--
ALTER TABLE `reservation`
  MODIFY `Reservation_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `reservation_delete_log`
--
ALTER TABLE `reservation_delete_log`
  MODIFY `Log_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `service`
--
ALTER TABLE `service`
  MODIFY `Service_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bill`
--
ALTER TABLE `bill`
  ADD CONSTRAINT `fk_bill_reservation` FOREIGN KEY (`Reservation_ID`) REFERENCES `reservation` (`Reservation_ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `employee`
--
ALTER TABLE `employee`
  ADD CONSTRAINT `foreignKey` FOREIGN KEY (`Hotel_ID`) REFERENCES `hotel` (`Hotel_ID`);

--
-- Constraints for table `reservation`
--
ALTER TABLE `reservation`
  ADD CONSTRAINT `fk_reservation_guest` FOREIGN KEY (`guestID`) REFERENCES `guest` (`guestID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_reservation_room` FOREIGN KEY (`Room_ID`) REFERENCES `room` (`Room_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `room`
--
ALTER TABLE `room`
  ADD CONSTRAINT `FOREIGN KEY` FOREIGN KEY (`Hotel_ID`) REFERENCES `hotel` (`Hotel_ID`);

--
-- Constraints for table `service`
--
ALTER TABLE `service`
  ADD CONSTRAINT `fk_service_bill` FOREIGN KEY (`Bill_ID`) REFERENCES `bill` (`Bill_ID`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
