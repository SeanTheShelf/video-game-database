-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: mariadb:3306
-- Generation Time: Apr 10, 2025 at 05:27 PM
-- Server version: 10.6.20-MariaDB-log
-- PHP Version: 8.2.27

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `seconway_2425_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `AvailableIn`
--

CREATE TABLE `AvailableIn` (
  `GameID` int(11) NOT NULL,
  `AvailableIn` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `AvailableIn`
--

INSERT INTO `AvailableIn` (`GameID`, `AvailableIn`) VALUES
(1, 'Europe'),
(1, 'America'),
(1, 'Asia'),
(1, 'Oceania'),
(2, 'Europe'),
(2, 'America'),
(2, 'Asia'),
(2, 'Oceania'),
(3, 'Europe'),
(3, 'America'),
(3, 'Asia'),
(3, 'Oceania'),
(4, 'Europe'),
(4, 'America'),
(4, 'Asia'),
(5, 'America'),
(6, 'Europe'),
(6, 'America'),
(7, 'Europe');

-- --------------------------------------------------------

--
-- Table structure for table `Company`
--

CREATE TABLE `Company` (
  `CompanyID` int(11) NOT NULL,
  `Name` varchar(255) NOT NULL,
  `Location` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Company`
--

INSERT INTO `Company` (`CompanyID`, `Name`, `Location`) VALUES
(1, 'Nintendo', 'Japan'),
(2, 'Konami', 'Japan'),
(3, 'Sony', 'Japan'),
(4, 'Microsoft', 'America'),
(5, 'SEGA', 'Japan');

-- --------------------------------------------------------

--
-- Table structure for table `Contract`
--

CREATE TABLE `Contract` (
  `RoleID` int(11) NOT NULL,
  `RoleTitle` varchar(255) NOT NULL,
  `WeeklyHours` int(11) NOT NULL,
  `Salary` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Contract`
--

INSERT INTO `Contract` (`RoleID`, `RoleTitle`, `WeeklyHours`, `Salary`) VALUES
(1, 'Director', 35, 50000),
(2, 'Developer', 45, 40000),
(3, 'Social Media Manager', 20, 18000),
(4, 'CEO', 20, 180000),
(5, 'Playtester', 35, 30000);

-- --------------------------------------------------------

--
-- Table structure for table `Customer`
--

CREATE TABLE `Customer` (
  `CustomerID` int(11) NOT NULL,
  `Name` varchar(255) DEFAULT NULL,
  `Location` varchar(255) NOT NULL,
  `Age` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Customer`
--

INSERT INTO `Customer` (`CustomerID`, `Name`, `Location`, `Age`) VALUES
(1, 'Seán Conway', 'Europe', 21),
(2, 'Little Timmy', 'America', 7),
(3, 'Robert Chase', 'Oceania', 30),
(4, 'Kamala Khan', 'Asia', 15),
(5, 'Barack Obama', 'America', 63);

-- --------------------------------------------------------

--
-- Table structure for table `Employee`
--

CREATE TABLE `Employee` (
  `EmployeeID` int(11) NOT NULL,
  `Name` varchar(255) NOT NULL,
  `RoleID` int(11) NOT NULL,
  `CompanyID` int(11) NOT NULL,
  `HireDate` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Employee`
--

INSERT INTO `Employee` (`EmployeeID`, `Name`, `RoleID`, `CompanyID`, `HireDate`) VALUES
(1, 'Hideo Kojima', 1, 2, '1986-04-30'),
(2, 'Kenji Takahashi', 1, 1, '1998-10-08'),
(3, 'Satoru Iwata', 4, 1, '2000-12-25'),
(4, 'Justin Wiebe', 1, 4, '2001-04-05'),
(5, 'John Gamer', 5, 5, '2003-11-04'),
(6, 'Eiji Aonuma', 1, 1, '1988-01-17');

-- --------------------------------------------------------

--
-- Table structure for table `Game`
--

CREATE TABLE `Game` (
  `GameID` int(11) NOT NULL,
  `Name` varchar(255) NOT NULL,
  `Genre` varchar(255) DEFAULT NULL,
  `PublisherID` int(11) NOT NULL,
  `Price` float DEFAULT NULL,
  `PlatformID` int(11) NOT NULL,
  `SizeMB` int(11) DEFAULT NULL,
  `DirectorID` int(11) NOT NULL,
  `AgeRating` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Game`
--

INSERT INTO `Game` (`GameID`, `Name`, `Genre`, `PublisherID`, `Price`, `PlatformID`, `SizeMB`, `DirectorID`, `AgeRating`) VALUES
(1, 'PokéPark Wii: Pikachu\'s Adventure', 'Action-Adventure', 1, 24.99, 1, 2000, 2, 3),
(2, 'Metal Gear Solid 2: Sons of Liberty', 'Stealth', 2, 14.99, 2, 1400, 1, 18),
(3, 'The Legend of Zelda: Breath of the Wild', 'RPG', 1, 59.99, 4, 14400, 6, 12),
(4, 'Metal Gear Solid 3: Snake Eater', 'Stealth', 2, 19.99, 2, 3400, 1, 18),
(5, 'Plants vs. Zombies: Garden Warfare', 'Third Person Shooter', 4, 14.99, 5, 6000, 4, 7),
(6, 'Metal Gear Solid 4: Guns of the Patriots', 'Stealth', 2, 14.99, 3, 50000, 1, 18),
(7, 'Katana Zero DLC', 'Action', 1, NULL, 4, 450, 1, 15);

-- --------------------------------------------------------

--
-- Stand-in structure for view `MetalGearSolidGames`
-- (See below for the actual view)
--
CREATE TABLE `MetalGearSolidGames` (
`Name` varchar(255)
,`Price` float
);

-- --------------------------------------------------------

--
-- Table structure for table `Platform`
--

CREATE TABLE `Platform` (
  `PlatformID` int(11) NOT NULL,
  `Name` varchar(255) NOT NULL,
  `StorageSpaceMB` int(11) DEFAULT NULL,
  `TechnicalSpecifications` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Platform`
--

INSERT INTO `Platform` (`PlatformID`, `Name`, `StorageSpaceMB`, `TechnicalSpecifications`) VALUES
(1, 'Nintendo Wii', 32512, 'IBM PowerPC Broadway'),
(2, 'Playstation 2', 40000, 'Emotion Engine @ ~300 MHz'),
(3, 'Playstation 3', 500000, 'Cell Broadband Engine'),
(4, 'Nintendo Switch', 45000, 'Quad-core ARM Cortex-A57 @ 1.02 GHz'),
(5, 'XBox 360', 50000, 'triple-core IBM PowerPC-based CPU, Xenon');

-- --------------------------------------------------------

--
-- Table structure for table `PurchasedGames`
--

CREATE TABLE `PurchasedGames` (
  `CustomerID` int(11) NOT NULL,
  `GameID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `PurchasedGames`
--

INSERT INTO `PurchasedGames` (`CustomerID`, `GameID`) VALUES
(1, 2),
(1, 1),
(1, 3),
(1, 4),
(1, 6),
(2, 5),
(3, 2),
(3, 3),
(4, 3),
(5, 2),
(5, 4),
(5, 6),
(1, 7);

--
-- Triggers `PurchasedGames`
--
DELIMITER $$
CREATE TRIGGER `age_rating_check` BEFORE INSERT ON `PurchasedGames` FOR EACH ROW BEGIN
	DECLARE ageRating INT;
    DECLARE age INT;
    
    SELECT AgeRating INTO ageRating
    FROM Game
    WHERE GameID = NEW.GameID;
    
    SELECT Age INTO age
    FROM Customer
    WHERE CustomerID = NEW.CustomerID;
    
    IF (age < ageRating) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Purchase rejected: not old enough for this game.';
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `check_storage_before_insert` BEFORE INSERT ON `PurchasedGames` FOR EACH ROW BEGIN
	DECLARE gamePlatform INT;
    DECLARE newGameSize INT;
    DECLARE totalStorageUsed INT DEFAULT 0;
    DECLARE platformLimit INT;
    
    SELECT PlatformID, SizeMB INTO gamePlatform, newGameSize
    FROM Game
    WHERE GameID = NEW.GameID;
    
    SELECT COALESCE(SUM(g.SizeMB), 0) INTO totalStorageUsed
    FROM PurchasedGames pg
    JOIN Game g ON pg.GameID = g.GameID
    WHERE pg.CustomerID = NEW.CustomerID AND g.PlatformID = gamePlatform;
    
    SELECT StorageSpaceMB INTO platformLimit
    FROM Platform
    WHERE PlatformID = gamePlatform;
    
    IF (totalStorageUsed + newGameSize > platformLimit) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Purchase rejected: not enough platform storage available for this game.';
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `region_lock_check` BEFORE INSERT ON `PurchasedGames` FOR EACH ROW BEGIN
	DECLARE customerLocation varchar(255);
    DECLARE isAvailable INT;
    
    SELECT Location INTO customerLocation
    FROM Customer
    WHERE CustomerID = NEW.CustomerID;
    
    SELECT COUNT(*) INTO isAvailable
    FROM AvailableIn
    WHERE gameID = NEW.gameID AND AvailableIn = customerLocation;
    
    IF isAvailable = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Purchase rejected: Game is not available in your region.';
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Structure for view `MetalGearSolidGames`
--
DROP TABLE IF EXISTS `MetalGearSolidGames`;

CREATE ALGORITHM=UNDEFINED DEFINER=`seconway`@`172.%` SQL SECURITY DEFINER VIEW `MetalGearSolidGames`  AS SELECT `Game`.`Name` AS `Name`, `Game`.`Price` AS `Price` FROM `Game` WHERE `Game`.`Name` like 'Metal Gear Solid%' ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `AvailableIn`
--
ALTER TABLE `AvailableIn`
  ADD KEY `GameID` (`GameID`);

--
-- Indexes for table `Company`
--
ALTER TABLE `Company`
  ADD PRIMARY KEY (`CompanyID`);

--
-- Indexes for table `Contract`
--
ALTER TABLE `Contract`
  ADD PRIMARY KEY (`RoleID`);

--
-- Indexes for table `Customer`
--
ALTER TABLE `Customer`
  ADD PRIMARY KEY (`CustomerID`);

--
-- Indexes for table `Employee`
--
ALTER TABLE `Employee`
  ADD PRIMARY KEY (`EmployeeID`),
  ADD KEY `CompanyID` (`CompanyID`),
  ADD KEY `RoleID` (`RoleID`);

--
-- Indexes for table `Game`
--
ALTER TABLE `Game`
  ADD PRIMARY KEY (`GameID`),
  ADD KEY `PlatformID` (`PlatformID`),
  ADD KEY `PublisherID` (`PublisherID`),
  ADD KEY `DirectorID` (`DirectorID`);

--
-- Indexes for table `Platform`
--
ALTER TABLE `Platform`
  ADD PRIMARY KEY (`PlatformID`);

--
-- Indexes for table `PurchasedGames`
--
ALTER TABLE `PurchasedGames`
  ADD KEY `CustomerID` (`CustomerID`),
  ADD KEY `GameID` (`GameID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `AvailableIn`
--
ALTER TABLE `AvailableIn`
  ADD CONSTRAINT `AvailableIn_ibfk_1` FOREIGN KEY (`GameID`) REFERENCES `Game` (`GameID`);

--
-- Constraints for table `Employee`
--
ALTER TABLE `Employee`
  ADD CONSTRAINT `Employee_ibfk_1` FOREIGN KEY (`CompanyID`) REFERENCES `Company` (`CompanyID`),
  ADD CONSTRAINT `Employee_ibfk_2` FOREIGN KEY (`RoleID`) REFERENCES `Contract` (`RoleID`);

--
-- Constraints for table `Game`
--
ALTER TABLE `Game`
  ADD CONSTRAINT `Game_ibfk_1` FOREIGN KEY (`PlatformID`) REFERENCES `Platform` (`PlatformID`),
  ADD CONSTRAINT `Game_ibfk_2` FOREIGN KEY (`PublisherID`) REFERENCES `Company` (`CompanyID`),
  ADD CONSTRAINT `Game_ibfk_3` FOREIGN KEY (`DirectorID`) REFERENCES `Employee` (`EmployeeID`);

--
-- Constraints for table `PurchasedGames`
--
ALTER TABLE `PurchasedGames`
  ADD CONSTRAINT `PurchasedGames_ibfk_1` FOREIGN KEY (`CustomerID`) REFERENCES `Customer` (`CustomerID`),
  ADD CONSTRAINT `PurchasedGames_ibfk_2` FOREIGN KEY (`GameID`) REFERENCES `Game` (`GameID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
