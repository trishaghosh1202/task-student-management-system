-- phpMyAdmin SQL Dump
-- version 5.1.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 19, 2026 at 10:45 AM
-- Server version: 5.7.24
-- PHP Version: 8.3.1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `student-management`
--

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `course` varchar(100) NOT NULL,
  `admission_date` date NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `name`, `email`, `phone`, `course`, `admission_date`, `created_at`) VALUES
(2, 'Trisha Ghosh', 'trishaghosh2103@gmail.com', '8967113487', 'Graduation', '2026-06-19', '2026-06-19 05:47:10'),
(3, 'Aritra Chatterjee', 'aritra@gmail.com', '5874154780', 'MCA', '2026-06-18', '2026-06-19 05:50:50'),
(4, 'Soumyajit Das', 'soumyajit@gmail.com', '1236587490', 'B.Tech', '2026-06-19', '2026-06-19 05:51:38'),
(5, 'Anirban Sen', 'anirban@gmail.com', '5874154789', 'BBA', '2026-06-18', '2026-06-19 05:52:25'),
(6, 'Nilanjan Banerjee', 'nilanjan@gmail.com', '4563217890', 'B.Tech', '2026-06-17', '2026-06-19 05:53:15'),
(7, 'Arindam Ghosh', 'arindam@gmail.com', '5874154789', 'MBA', '2026-06-18', '2026-06-19 05:53:53'),
(8, 'Oindrila Roy', 'oindrila@gmail.com', '4563217890', 'MBA', '2026-06-18', '2026-06-19 05:54:41'),
(9, 'Sharmishtha Dutta', 'sharmishtha@gmail.com', '5874154789', 'BCA', '2026-06-19', '2026-06-19 05:55:17'),
(10, 'Debolina Biswas', 'debolina@gmail.com', '4563217890', 'MCA', '2026-06-18', '2026-06-19 05:56:02'),
(11, 'Snigdha Chatterjee', 'snigdha@gmail.com', '5874154780', 'B.Tech', '2026-06-18', '2026-06-19 05:56:51'),
(12, 'Poulomi Pal', 'poulomi@gmail.com', '4563217890', 'BBA', '2026-06-17', '2026-06-19 05:57:34'),
(13, 'Ria Debnath', 'ria@gmail.com', '8967113487', 'MBA', '2026-06-18', '2026-06-19 05:58:47'),
(14, 'Asmita Debnath', 'asmita@gmail.com', '5874154789', 'BCA', '2026-06-16', '2026-06-19 06:00:40'),
(15, 'Tania Datta', 'tania@gmail.com', '1236587490', 'BCA', '2026-06-17', '2026-06-19 06:01:40'),
(16, 'Dipannita Roy Chowdhury', 'dipannita@gmail.com', '5874154789', 'B.Tech', '2026-06-16', '2026-06-19 06:02:50'),
(17, 'Priyanka Das', 'priyanka@gmail.com', '4563217890', 'Graduation', '2026-06-18', '2026-06-19 06:03:51'),
(18, 'Ritu Biswas', 'ritu@gmail.com', '5874154780', 'B.Tech', '2026-06-12', '2026-06-19 06:05:50'),
(19, 'Megna Dey', 'megna@gmail.com', '5874154789', 'BBA', '2026-06-12', '2026-06-19 06:06:28'),
(20, 'Ankita Bhowmik', 'ankita@gmail.com', '8967113487', 'MBA', '2026-06-15', '2026-06-19 06:07:16'),
(21, 'Rituparna Bhowal', 'rituparna@gmail.com', '5874154780', 'MCA', '2026-06-14', '2026-06-19 06:07:59'),
(22, 'Nabanita Chakraborty', 'nabanita@gmail.com', '1236587490', 'BCA', '2026-06-11', '2026-06-19 06:08:49'),
(23, 'Tanushree Ghosh', 'tanushree@gmail.com', '5874154780', 'BBA', '2026-06-09', '2026-06-19 06:09:34'),
(24, 'Rahul Chakraborty', 'rahul@gmail.com', '5874154789', 'B.Tech', '2026-06-10', '2026-06-19 06:11:22'),
(25, 'Gargi Chakraborty', 'gargi@gmail.com', '8967113487', 'MBA', '2026-06-08', '2026-06-19 06:13:02'),
(26, 'Poushali Dey', 'poushali@gmail.com', '4563217890', 'BCA', '2026-06-02', '2026-06-19 06:13:47'),
(27, 'Sagarika Paul', 'sagarika@gmail.com', '5874154780', 'B.Tech', '2026-06-13', '2026-06-19 06:14:34'),
(28, 'Tamali Paul', 'tamali@gmail.com', '1236587490', 'BBA', '2026-06-18', '2026-06-19 06:15:10'),
(29, 'Chayanika Sharma', 'chayanika@gmail.com', '5874154780', 'MBA', '2026-06-11', '2026-06-19 06:16:02'),
(30, 'Sakshi Deb', 'sakshi@gmail.com', '8967113487', 'B.Tech', '2026-06-08', '2026-06-19 06:17:03'),
(31, 'Suravi Saha', 'suravi@gmail.com', '5874154780', 'Graduation', '2026-06-12', '2026-06-19 06:18:27'),
(32, 'Snigdhajit Sen', 'snigdhajit@gmail.com', '4563217890', 'B.Tech', '2026-06-11', '2026-06-19 06:19:17'),
(33, 'Tantumita Paul', 'tantumita@gmail.com', '5874154780', 'BCA', '2026-06-18', '2026-06-19 06:20:32'),
(34, 'Sabyasachi Pandit', 'sabya@gmail.com', '5874154780', 'B.Tech', '2019-06-07', '2026-06-19 10:11:57');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
