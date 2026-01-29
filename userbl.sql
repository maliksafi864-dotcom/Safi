-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 29, 2026 at 03:05 PM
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
-- Database: `malik_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `userbl`
--

CREATE TABLE `userbl` (
  `Id` int(11) NOT NULL,
  `Name` varchar(50) DEFAULT NULL,
  `Email` varchar(50) DEFAULT NULL,
  `Password` varchar(50) DEFAULT NULL,
  `Contact` varchar(50) DEFAULT NULL,
  `Gender` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `userbl`
--

INSERT INTO `userbl` (`Id`, `Name`, `Email`, `Password`, `Contact`, `Gender`) VALUES
(1, 'Tony Stark', 'tony.stark@starkindustries.com', 'iamironman', '09124628256', 'Male'),
(2, 'Natasha Romanoff', 'black.widow@shield.gov', 'redroom2023', '09124628555', 'Female'),
(3, 'Steve Rogers', 'captain.america@avengers.org', 'shield1945', '09124628243', 'Male'),
(4, 'Wanda Maximoff', 'scarlet.witch@avengers.org', 'chaosmagic', '09124628111', 'Female'),
(5, 'Peter Parker', 'spidey@dailybugle.com', 'withgreatpower', '09124628122', 'Male');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `userbl`
--
ALTER TABLE `userbl`
  ADD PRIMARY KEY (`Id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `userbl`
--
ALTER TABLE `userbl`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
