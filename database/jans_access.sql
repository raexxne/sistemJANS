-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Data demo permohonan telah dibuang; akaun login role sahaja disertakan.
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
-- Database: `jans_access`
--

-- --------------------------------------------------------

--
-- Table structure for table `applications`
--

CREATE TABLE `applications` (
  `id` bigint(20) NOT NULL,
  `application_no` varchar(255) DEFAULT NULL,
  `email_wakil` varchar(255) DEFAULT NULL,
  `phone_office` varchar(255) DEFAULT NULL,
  `application_date` date DEFAULT NULL,
  `organisation` varchar(255) DEFAULT NULL,
  `visit_date` date NOT NULL,
  `visit_time` time NOT NULL,
  `location_type` enum('LOJI','INTAKE') NOT NULL,
  `location_name` varchar(255) DEFAULT NULL,
  `purpose` text NOT NULL,
  `status` enum('DIHANTAR','SEMAKAN_STAFF','MENUNGGU_PENGARAH','DILULUSKAN','DITOLAK','PAS_DIKELUARKAN','SELESAI') NOT NULL,
  `staff_note` text DEFAULT NULL,
  `director_note` text DEFAULT NULL,
  `penyelia_note` text DEFAULT NULL,
  `cgso_note` text DEFAULT NULL,
  `kpp_note` text DEFAULT NULL,
  `reviewed_by` bigint(20) DEFAULT NULL,
  `decided_by` bigint(20) DEFAULT NULL,
  `completed_by` bigint(20) DEFAULT NULL,
  `decision_at` datetime DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `pass_token` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `applications`
--


-- --------------------------------------------------------

--
-- Table structure for table `application_visitors`
--

CREATE TABLE `application_visitors` (
  `id` bigint(20) NOT NULL,
  `application_id` bigint(20) NOT NULL,
  `nama_penuh` varchar(255) NOT NULL,
  `no_kad_pengenalan` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `no_telefon_bimbit` varchar(255) NOT NULL,
  `jawatan` varchar(255) NOT NULL,
  `no_pendaftaran_kenderaan` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `application_visitors`
--


-- --------------------------------------------------------

--
-- Table structure for table `flyway_schema_history`
--

CREATE TABLE `flyway_schema_history` (
  `installed_rank` int(11) NOT NULL,
  `version` varchar(50) DEFAULT NULL,
  `description` varchar(200) NOT NULL,
  `type` varchar(20) NOT NULL,
  `script` varchar(1000) NOT NULL,
  `checksum` int(11) DEFAULT NULL,
  `installed_by` varchar(100) NOT NULL,
  `installed_on` timestamp NOT NULL DEFAULT current_timestamp(),
  `execution_time` int(11) NOT NULL,
  `success` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `flyway_schema_history`
--


-- --------------------------------------------------------

--
-- Table structure for table `lokasi`
--

CREATE TABLE `lokasi` (
  `id` bigint(20) NOT NULL,
  `type` varchar(20) NOT NULL,
  `name` varchar(255) NOT NULL,
  `daerah` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `lokasi`
--


-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `user_id` bigint(20) NOT NULL,
  `code_hash` varchar(255) NOT NULL,
  `expires_at` timestamp(6) NOT NULL DEFAULT current_timestamp(6),
  `created_at` timestamp(6) NOT NULL DEFAULT current_timestamp(6),
  `failed_attempts` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `penyelia_loji`
--

CREATE TABLE `penyelia_loji` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `penyelia_loji`
--


-- --------------------------------------------------------

--
-- Table structure for table `penyelia_loji_daerah`
--

CREATE TABLE `penyelia_loji_daerah` (
  `penyelia_loji_id` bigint(20) NOT NULL,
  `daerah` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `penyelia_loji_daerah`
--


-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `role` enum('STAFF','PENGARAH','ADMIN','PENYELIA_LOJI','CGSO','KPP_CAWANGAN_PENGELUARAN') NOT NULL,
  `enabled` tinyint(1) NOT NULL DEFAULT 1,
  `phone` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `profile_picture` longblob DEFAULT NULL,
  `profile_picture_type` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk akaun login role sahaja.
-- Data demo pembangunan. Tukar kata laluan sebelum digunakan di production.
-- Staff: staff@jans.gov.my / Staff123!
-- Pengarah: pengarah@jans.gov.my / Pengarah123!
-- Admin: admin@jans.gov.my / Admin123!
-- Penyelia Loji: penyelia@jans.gov.my / Penyelia123!
-- CGSO: cgso@jans.gov.my / Cgso123!
-- KPP Cawangan Pengeluaran: kpp@jans.gov.my / Kpp123!

INSERT INTO `users` (`id`, `name`, `email`, `password_hash`, `role`, `enabled`, `phone`, `address`, `profile_picture`, `profile_picture_type`) VALUES
(1, 'Staff JAS', 'staff@jans.gov.my', '$2b$10$H54Orj554UGOw8ZbvoP8iuaCBBfYd/WmZLAVM8sf088Tdq50WTUii', 'STAFF', 1, NULL, NULL, NULL, NULL),
(2, 'Pengarah JAS', 'pengarah@jans.gov.my', '$2b$10$y/K4uS2TzPZmwreKc/HJXOaGUGVJrJZsZfh/9QifEYG4pYM6T4zcy', 'PENGARAH', 1, NULL, NULL, NULL, NULL),
(3, 'Admin JAS', 'admin@jans.gov.my', '$2b$10$F3wbrfrAXZjTBLr6I5UxhuthpBQEiNaQ7SPdBOjU1dpLKXbjK.DXi', 'ADMIN', 1, NULL, NULL, NULL, NULL),
(4, 'Penyelia Loji JAS', 'penyelia@jans.gov.my', '$2b$10$M8f8JtdExrJ3zS2VdhdXXOf2ci4oVdRKFfpQn/zLHJKDvg8A09UMm', 'PENYELIA_LOJI', 1, NULL, NULL, NULL, NULL),
(5, 'CGSO JAS', 'cgso@jans.gov.my', '$2b$10$IoMmR6hPYfrVEfCjFw9O6eklSHT8oInULb1DdZHZY3.n4zb6k/hNm', 'CGSO', 1, NULL, NULL, NULL, NULL),
(6, 'KPP Cawangan Pengeluaran JAS', 'kpp@jans.gov.my', '$2b$10$0Z7q8pKvWDeY2Dn/tSZXDe8nca3Du72bBkYW1JA87D3pWBIg9RtpG', 'KPP_CAWANGAN_PENGELUARAN', 1, NULL, NULL, NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `applications`
--
ALTER TABLE `applications`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `application_no` (`application_no`),
  ADD UNIQUE KEY `pass_token` (`pass_token`),
  ADD KEY `fk_reviewed_by` (`reviewed_by`),
  ADD KEY `fk_decided_by` (`decided_by`),
  ADD KEY `fk_completed_by` (`completed_by`);

--
-- Indexes for table `application_visitors`
--
ALTER TABLE `application_visitors`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_visitor_application` (`application_id`);

--
-- Indexes for table `flyway_schema_history`
--
ALTER TABLE `flyway_schema_history`
  ADD PRIMARY KEY (`installed_rank`),
  ADD KEY `flyway_schema_history_s_idx` (`success`);

--
-- Indexes for table `lokasi`
--
ALTER TABLE `lokasi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_lokasi_type` (`type`),
  ADD KEY `idx_lokasi_name` (`name`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `penyelia_loji`
--
ALTER TABLE `penyelia_loji`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_penyelia_loji_user` (`user_id`);

--
-- Indexes for table `penyelia_loji_daerah`
--
ALTER TABLE `penyelia_loji_daerah`
  ADD KEY `fk_penyelia_loji_daerah` (`penyelia_loji_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `applications`
--
ALTER TABLE `applications`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=91;

--
-- AUTO_INCREMENT for table `application_visitors`
--
ALTER TABLE `application_visitors`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=111;

--
-- AUTO_INCREMENT for table `lokasi`
--
ALTER TABLE `lokasi`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `penyelia_loji`
--
ALTER TABLE `penyelia_loji`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `applications`
--
ALTER TABLE `applications`
  ADD CONSTRAINT `fk_applications_completed_by` FOREIGN KEY (`completed_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_decided_by` FOREIGN KEY (`decided_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_reviewed_by` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `application_visitors`
--
ALTER TABLE `application_visitors`
  ADD CONSTRAINT `fk_visitor_application` FOREIGN KEY (`application_id`) REFERENCES `applications` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD CONSTRAINT `fk_password_reset_tokens_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `penyelia_loji`
--
ALTER TABLE `penyelia_loji`
  ADD CONSTRAINT `fk_penyelia_loji_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `penyelia_loji_daerah`
--
ALTER TABLE `penyelia_loji_daerah`
  ADD CONSTRAINT `fk_penyelia_loji_daerah` FOREIGN KEY (`penyelia_loji_id`) REFERENCES `penyelia_loji` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
