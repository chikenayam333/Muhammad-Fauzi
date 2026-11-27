-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 27, 2026 at 04:53 AM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.4.27

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `pengguna`
--
CREATE DATABASE IF NOT EXISTS `pengguna` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `pengguna`;

-- --------------------------------------------------------

--
-- Table structure for table `login`
--

CREATE TABLE `login` (
  `id` int(11) NOT NULL,
  `username` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `login`
--

INSERT INTO `login` (`id`, `username`, `password`, `role`) VALUES
(1, 'admin', 'admin123', 'user'),
(2, 'fauzi', 'fauzi1', 'user'),
(3, 'riza', 'riza1', 'user'),
(4, 'fauzi1', 'fauzi123', 'user'),
(5, 'test', 'test1', 'user'),
(6, 'rjlmarmut', 'admin123', 'admin'),
(7, 'oji', 'admin123', 'user');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `estimasi_hari` int(11) DEFAULT NULL,
  `gambar_path` varchar(255) DEFAULT NULL,
  `jumlah` int(11) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `tanggal_order` datetime(6) DEFAULT NULL,
  `total_harga` double DEFAULT NULL,
  `stiker_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `estimasi_hari`, `gambar_path`, `jumlah`, `status`, `tanggal_order`, `total_harga`, `stiker_id`, `user_id`) VALUES
(1, 3, NULL, 6, 'Diproses', '2026-11-20 11:20:27.000000', 30000, 1, 1),
(2, NULL, NULL, 2, 'Menunggu', '2026-11-27 10:17:01.000000', 12000, 2, 1),
(3, 2, NULL, 3, 'Diproses', '2026-11-27 10:30:12.000000', 90000, 2, 2);

-- --------------------------------------------------------

--
-- Table structure for table `stiker`
--

CREATE TABLE `stiker` (
  `id` int(11) NOT NULL,
  `harga` double DEFAULT NULL,
  `jenis` varchar(255) DEFAULT NULL,
  `stok` int(11) DEFAULT NULL,
  `ukuran` int(11) DEFAULT NULL,
  `warna` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stiker`
--

INSERT INTO `stiker` (`id`, `harga`, `jenis`, `stok`, `ukuran`, `warna`) VALUES
(1, 5000, 'vinly', 14, 5, 'merah'),
(2, 6000, 'chromo', 15, 5, 'biru');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `login`
--
ALTER TABLE `login`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKehnfdbkl3lq53cm0xf6h05w20` (`stiker_id`),
  ADD KEY `FKisnh83w18nxlo2w5yoopey8oq` (`user_id`);

--
-- Indexes for table `stiker`
--
ALTER TABLE `stiker`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `login`
--
ALTER TABLE `login`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `stiker`
--
ALTER TABLE `stiker`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `FKehnfdbkl3lq53cm0xf6h05w20` FOREIGN KEY (`stiker_id`) REFERENCES `stiker` (`id`),
  ADD CONSTRAINT `FKisnh83w18nxlo2w5yoopey8oq` FOREIGN KEY (`user_id`) REFERENCES `login` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
