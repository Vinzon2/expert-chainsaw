-- ============================================================================
-- Shared Capstone Database Backup (EvaTrack / SafeTrack / ResQperation)
-- Database : `shared_db`
-- Exported : 2026-12-15 06:50:20 UTC
-- Generator: export_shared_db.php (Pure PHP PDO)
-- ============================================================================

SET NAMES utf8mb4;
SET TIME_ZONE = '+08:00';
SET FOREIGN_KEY_CHECKS = 0;
SET SQL_MODE = 'NO_AUTO_VALUE_ON_ZERO';
SET UNIQUE_CHECKS = 0;

-- ----------------------------------------------------------------------------
-- Table structure for `_archive_orphan_household_disasters`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `_archive_orphan_household_disasters`;
CREATE TABLE `_archive_orphan_household_disasters` (
  `household_disaster_id` int NOT NULL,
  `household_id` varchar(255) DEFAULT NULL,
  `disaster_id` varchar(255) DEFAULT NULL,
  `initial_status_id` int DEFAULT NULL,
  `current_status_id` int DEFAULT NULL,
  `last_status_source` varchar(50) DEFAULT NULL,
  `last_status_notes` text,
  `last_reported_by_user_id` varchar(255) DEFAULT NULL,
  `last_responder_id` int DEFAULT NULL,
  `last_device_token_id` bigint DEFAULT NULL,
  `last_latitude` decimal(10,7) DEFAULT NULL,
  `last_longitude` decimal(10,7) DEFAULT NULL,
  `last_battery_level` int DEFAULT NULL,
  `last_reported_at` datetime DEFAULT NULL,
  `priority_level` varchar(30) DEFAULT NULL,
  `needs_dispatch` tinyint(1) NOT NULL DEFAULT '0',
  `updated_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`household_disaster_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `_archive_orphan_household_status_logs`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `_archive_orphan_household_status_logs`;
CREATE TABLE `_archive_orphan_household_status_logs` (
  `status_log_id` int NOT NULL DEFAULT '0',
  `disaster_id` varchar(255) DEFAULT NULL,
  `household_id` varchar(255) NOT NULL,
  `status_id` int NOT NULL,
  `source` varchar(50) NOT NULL,
  `submitted_by_user_id` varchar(255) DEFAULT NULL,
  `responder_id` int DEFAULT NULL,
  `device_token_id` bigint DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `location_label` varchar(255) DEFAULT NULL,
  `location_accuracy_m` decimal(8,2) DEFAULT NULL,
  `battery_level` int DEFAULT NULL,
  `signal_strength` int DEFAULT NULL,
  `notes` text,
  `submitted_at` datetime DEFAULT NULL,
  `reviewed_by_user_id` varchar(255) DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`status_log_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `accommodation_types`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `accommodation_types`;
CREATE TABLE `accommodation_types` (
  `type_id` int NOT NULL AUTO_INCREMENT,
  `type_key` varchar(50) NOT NULL,
  `type_label` varchar(100) NOT NULL,
  PRIMARY KEY (`type_id`),
  UNIQUE KEY `uk_accommodation_types_key` (`type_key`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `accommodation_types` (6 rows)
INSERT INTO `accommodation_types` (`type_id`, `type_key`, `type_label`) VALUES
(1, 'family_room', 'Family Room'),
(2, 'dormitory', 'Dormitory'),
(3, 'tent', 'Tent'),
(4, 'classroom', 'Classroom'),
(5, 'gymnasium', 'Gymnasium'),
(6, 'covered_court', 'Covered Court');

-- ----------------------------------------------------------------------------
-- Table structure for `accommodation_units`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `accommodation_units`;
CREATE TABLE `accommodation_units` (
  `unit_id` int NOT NULL AUTO_INCREMENT,
  `center_id` varchar(255) NOT NULL,
  `name` varchar(100) NOT NULL,
  `type_id` int DEFAULT NULL,
  `max_capacity` int NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`unit_id`),
  KEY `idx_accomm_units_center_deleted` (`center_id`,`deleted_at`),
  KEY `idx_accomm_units_type` (`type_id`),
  CONSTRAINT `fk_accomm_units_center` FOREIGN KEY (`center_id`) REFERENCES `evacuation_centers` (`evacuation_center_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_accomm_units_type` FOREIGN KEY (`type_id`) REFERENCES `accommodation_types` (`type_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `accommodation_units` (50 rows)
INSERT INTO `accommodation_units` (`unit_id`, `center_id`, `name`, `type_id`, `max_capacity`, `created_at`, `deleted_at`) VALUES
(1, 'EC-2026-9M2PAG', 'Tent 1', 3, 5, '2026-11-07 17:53:41', '2026-11-08 02:46:23'),
(2, 'EC-2026-9M2PAG', 'Tent 1', 3, 5, '2026-11-08 02:23:58', '2026-11-08 02:43:21'),
(3, 'EC-2026-BDAARS', 'Room A', 1, 10, '2026-11-08 02:35:00', '2026-11-08 04:18:56'),
(4, 'EC-2026-G7LY71', 'Tent 1', 3, 7, '2026-11-08 02:35:43', NULL),
(5, 'EC-2026-KOR6F7', 'Room A', 2, 8, '2026-11-08 02:36:22', NULL),
(6, 'EC-2026-ZMYOKS', 'Tent 1', 3, 5, '2026-11-08 02:38:26', '2026-11-08 02:39:30'),
(7, 'EC-2026-ZMYOKS', 'Covered Court', 6, 300, '2026-11-08 02:39:20', NULL),
(8, 'EC-2026-ZMYOKS', 'Room A', 4, 50, '2026-11-08 02:40:18', '2026-11-08 02:40:37'),
(9, 'EC-2026-ZMYOKS', 'Room A', 4, 25, '2026-11-08 02:41:00', NULL),
(10, 'EC-2026-9M2PAG', 'Room 1', 4, 20, '2026-11-08 02:45:10', '2026-11-08 02:45:32'),
(11, 'EC-2026-9M2PAG', 'Room 1', 4, 3, '2026-11-08 02:45:47', NULL),
(12, 'EC-2026-9M2PAG', 'Room 2', 4, 25, '2026-11-08 02:47:04', NULL),
(13, 'EC-2026-BDAARS', 'Tent 1', 3, 5, '2026-11-08 04:18:43', NULL),
(14, 'EC-2026-BDAARS', 'Tent 2', 3, 6, '2026-11-08 04:19:15', NULL),
(15, 'EC-2026-BDAARS', 'Tent 3', 3, 5, '2026-11-08 04:19:33', NULL),
(16, 'EC-2026-KOR6F7', 'Room B', 1, 5, '2026-11-08 11:42:47', NULL),
(17, 'EC-2026-9M2PAG', 'Room 3', 4, 20, '2026-11-09 14:44:20', NULL),
(18, 'EC-2026-9M2PAG', 'Room 4', 4, 30, '2026-11-09 14:44:37', NULL),
(19, 'EC-2026-9M2PAG', 'Room 5', 4, 20, '2026-11-09 14:44:54', NULL),
(20, 'EC-2026-9M2PAG', 'Room 6', 4, 20, '2026-11-09 14:45:15', NULL),
(21, 'EC-2026-9M2PAG', 'Room 7', 4, 15, '2026-11-09 14:46:11', NULL),
(22, 'EC-2026-BDAARS', 'Tent 4', 3, 10, '2026-11-09 14:47:09', NULL),
(23, 'EC-2026-BDAARS', 'Tent 5', 3, 8, '2026-11-09 14:47:58', NULL),
(24, 'EC-2026-BDAARS', 'Tent 6', 1, 10, '2026-11-09 14:48:33', '2026-11-09 14:48:41'),
(25, 'EC-2026-BDAARS', 'Tent 6', 3, 20, '2026-11-09 14:49:00', NULL),
(26, 'EC-2026-BDAARS', 'Tent 6', 3, 77, '2026-11-09 14:49:21', '2026-11-09 14:49:30'),
(27, 'EC-2026-BDAARS', 'Tent 7', 3, 20, '2026-11-09 14:52:47', NULL),
(28, 'EC-2026-BDAARS', 'Tent 8', 3, 15, '2026-11-09 14:53:06', NULL),
(29, 'EC-2026-BDAARS', 'Tent 9', 3, 15, '2026-11-09 14:53:22', NULL),
(30, 'EC-2026-BDAARS', 'Tent 10', 3, 10, '2026-11-09 14:53:41', NULL),
(31, 'EC-2026-BDAARS', 'Tent 11', 3, 15, '2026-11-09 14:53:55', NULL),
(32, 'EC-2026-BDAARS', 'Tent 12', 3, 10, '2026-11-09 14:54:11', NULL),
(33, 'EC-2026-BDAARS', 'Tent 13', 3, 10, '2026-11-09 14:54:29', NULL),
(34, 'EC-2026-BDAARS', 'Tent 14', 3, 20, '2026-11-09 14:54:50', NULL),
(35, 'EC-2026-BDAARS', 'Tent 15', 3, 10, '2026-11-09 14:55:10', NULL),
(36, 'EC-2026-BDAARS', 'Tent 16', 3, 10, '2026-11-09 14:55:27', '2026-11-09 14:57:02'),
(37, 'EC-2026-BDAARS', 'Tent 16', 3, 15, '2026-11-09 14:55:48', '2026-11-09 14:57:10'),
(38, 'EC-2026-BDAARS', 'Tent 16', 3, 15, '2026-11-09 14:56:21', NULL),
(39, 'EC-2026-BDAARS', 'Tent 17', 3, 20, '2026-11-09 14:56:39', NULL),
(40, 'EC-2026-BDAARS', 'Tent 18', 3, 10, '2026-11-09 14:57:28', NULL),
(41, 'EC-2026-BDAARS', 'Tent 19', 3, 20, '2026-11-09 14:57:48', NULL),
(42, 'EC-2026-BDAARS', 'Tent 20', 3, 20, '2026-11-09 14:58:04', NULL),
(43, 'EC-2026-BDAARS', 'Tent 21', 3, 25, '2026-11-09 14:58:28', NULL),
(44, 'EC-2026-BDAARS', 'Tent 22', 3, 20, '2026-11-09 14:58:51', NULL),
(45, 'EC-2026-BDAARS', 'Tent 23', 3, 20, '2026-11-09 14:59:13', NULL),
(46, 'EC-2026-BDAARS', 'Tent 24', 3, 20, '2026-11-09 14:59:47', NULL),
(47, 'EC-2026-BDAARS', 'Tent 25', 3, 20, '2026-11-09 15:00:19', NULL),
(48, 'EC-2026-BDAARS', 'Tent 26', 3, 20, '2026-11-09 15:00:38', NULL),
(49, 'EC-2026-BDAARS', 'Tent 27', 3, 11, '2026-11-09 15:01:13', NULL),
(50, 'EC-2026-KOR6F7', 'Room C', 4, 30, '2026-11-11 16:15:39', NULL);

-- ----------------------------------------------------------------------------
-- Table structure for `addresses`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `addresses`;
CREATE TABLE `addresses` (
  `address_id` int NOT NULL AUTO_INCREMENT,
  `street` varchar(255) DEFAULT NULL,
  `barangay_id` int DEFAULT NULL,
  `sitio_id` int DEFAULT NULL,
  `house_number` varchar(255) DEFAULT NULL,
  `purok_id` int DEFAULT NULL,
  `zipcode_id` int DEFAULT NULL,
  `created_at` timestamp NOT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `is_apartment` tinyint(1) DEFAULT NULL,
  `building_name` varchar(120) DEFAULT NULL,
  `floor_number` varchar(30) DEFAULT NULL,
  `unit_number` varchar(80) DEFAULT NULL,
  `room_number` varchar(80) DEFAULT NULL,
  `landmark` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`address_id`),
  KEY `idx_addresses_barangay` (`barangay_id`),
  KEY `idx_addresses_sitio` (`sitio_id`),
  KEY `idx_addresses_purok` (`purok_id`),
  KEY `idx_addresses_zipcode` (`zipcode_id`),
  KEY `idx_addresses_barangay_deleted` (`barangay_id`,`deleted_at`),
  CONSTRAINT `fk_addresses_barangay` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`barangay_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_addresses_purok` FOREIGN KEY (`purok_id`) REFERENCES `puroks` (`purok_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_addresses_sitio` FOREIGN KEY (`sitio_id`) REFERENCES `sitios` (`sitio_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_addresses_zipcode` FOREIGN KEY (`zipcode_id`) REFERENCES `zipcodes` (`zipcode_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=196 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `addresses` (13 rows)
INSERT INTO `addresses` (`address_id`, `street`, `barangay_id`, `sitio_id`, `house_number`, `purok_id`, `zipcode_id`, `created_at`, `updated_at`, `deleted_at`, `is_apartment`, `building_name`, `floor_number`, `unit_number`, `room_number`, `landmark`) VALUES
(183, '101 Camansi St', 396, 1, NULL, 1, NULL, '2026-12-14 09:50:08', '2026-12-14 18:51:16', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(184, '204 Club Road', 396, 2, NULL, 5, NULL, '2026-12-14 09:50:08', '2026-12-14 19:20:30', NULL, 0, NULL, NULL, NULL, NULL, NULL),
(185, '308 Kawayan Lane', 396, 3, NULL, 10, NULL, '2026-12-14 09:50:08', '2026-12-14 18:51:16', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(186, '412 Kolo Highway', 396, 4, NULL, 11, NULL, '2026-12-14 09:50:09', '2026-12-14 18:51:16', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(187, '518 Larima Path', 396, 14, NULL, 49, NULL, '2026-12-14 09:50:09', '2026-12-14 18:51:16', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(188, '605 Lawis Coastal Rd', 396, 5, NULL, 18, NULL, '2026-12-14 09:50:09', '2026-12-14 18:51:16', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(189, '702 Manga Central', 396, 6, NULL, 21, NULL, '2026-12-14 09:50:10', '2026-12-14 18:51:16', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(190, '810 Manggasan Alley', 396, 7, NULL, 26, NULL, '2026-12-14 09:50:10', '2026-12-14 18:51:16', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(191, '915 Paglaum Ave', 396, 8, NULL, 27, NULL, '2026-12-14 09:50:10', '2026-12-14 18:51:16', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(192, '1105 Tromar Blvd', 396, 10, NULL, 36, NULL, '2026-12-14 09:50:11', '2026-12-14 18:51:16', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(193, '1204 Tupas Interior', 396, 11, NULL, 38, NULL, '2026-12-14 09:50:11', '2026-12-14 19:14:09', NULL, 0, NULL, NULL, NULL, NULL, NULL),
(194, '1320 Viking Compound', 396, 12, NULL, 42, NULL, '2026-12-14 09:50:11', '2026-12-14 18:51:16', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(195, '1403 Ybanez Extension', 396, 13, NULL, 47, NULL, '2026-12-14 09:50:12', '2026-12-14 18:51:16', NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- ----------------------------------------------------------------------------
-- Table structure for `affected_areas`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `affected_areas`;
CREATE TABLE `affected_areas` (
  `affected_area_id` int NOT NULL AUTO_INCREMENT,
  `disaster_id` varchar(255) DEFAULT NULL,
  `confirmed_by_admin_id` varchar(255) DEFAULT NULL,
  `severity_id` int DEFAULT NULL,
  `purok_id` int DEFAULT NULL,
  `sitio_id` int DEFAULT NULL,
  `barangay_id` int DEFAULT NULL,
  `confirmed_by_hq` tinyint(1) DEFAULT NULL,
  `confirmed_at` datetime DEFAULT NULL,
  PRIMARY KEY (`affected_area_id`),
  KEY `idx_affected_areas_disaster` (`disaster_id`),
  KEY `idx_affected_areas_purok` (`purok_id`),
  KEY `idx_affected_areas_sitio` (`sitio_id`),
  KEY `idx_affected_areas_barangay` (`barangay_id`),
  KEY `idx_affected_areas_severity` (`severity_id`),
  KEY `resq_060e64d606d09f13_idx` (`disaster_id`,`purok_id`),
  CONSTRAINT `fk_affected_areas_barangay` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`barangay_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_affected_areas_disaster` FOREIGN KEY (`disaster_id`) REFERENCES `disaster_events` (`event_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_affected_areas_purok` FOREIGN KEY (`purok_id`) REFERENCES `puroks` (`purok_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_affected_areas_severity` FOREIGN KEY (`severity_id`) REFERENCES `severity_levels` (`severity_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_affected_areas_sitio` FOREIGN KEY (`sitio_id`) REFERENCES `sitios` (`sitio_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `analytics`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `analytics`;
CREATE TABLE `analytics` (
  `analytic_id` varchar(255) NOT NULL,
  `evacuation_event_id` varchar(255) DEFAULT NULL,
  `evacuation_center_id` varchar(255) DEFAULT NULL,
  `barangay_id` int DEFAULT NULL,
  `purok_sitio` varchar(150) DEFAULT NULL,
  `record_period` date DEFAULT NULL,
  `total_households` int unsigned NOT NULL DEFAULT '0',
  `snapshot_type` varchar(50) DEFAULT NULL,
  `total_population` int DEFAULT NULL,
  `total_males` int unsigned NOT NULL DEFAULT '0',
  `total_females` int unsigned NOT NULL DEFAULT '0',
  `total_pwd` int unsigned NOT NULL DEFAULT '0',
  `total_seniors` int unsigned NOT NULL DEFAULT '0',
  `total_children` int unsigned NOT NULL DEFAULT '0',
  `total_adults` int unsigned NOT NULL DEFAULT '0',
  `total_pregnant` int unsigned NOT NULL DEFAULT '0',
  `total_evacuees` int unsigned NOT NULL DEFAULT '0',
  `recorded_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`analytic_id`),
  KEY `idx_analytics_event_center_period` (`evacuation_event_id`,`evacuation_center_id`,`record_period`),
  KEY `idx_analytics_barangay` (`barangay_id`),
  KEY `fk_analytics_center` (`evacuation_center_id`),
  CONSTRAINT `fk_analytics_barangay` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`barangay_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_analytics_center` FOREIGN KEY (`evacuation_center_id`) REFERENCES `evacuation_centers` (`evacuation_center_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_analytics_event` FOREIGN KEY (`evacuation_event_id`) REFERENCES `disaster_events` (`event_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `analytics_job_logs`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `analytics_job_logs`;
CREATE TABLE `analytics_job_logs` (
  `job_id` int NOT NULL AUTO_INCREMENT,
  `status_id` int NOT NULL,
  `started_at` datetime DEFAULT NULL,
  `finished_at` datetime DEFAULT NULL,
  `message` text,
  PRIMARY KEY (`job_id`),
  KEY `idx_analytics_job_logs_status` (`status_id`,`started_at`),
  CONSTRAINT `fk_analytics_job_logs_status` FOREIGN KEY (`status_id`) REFERENCES `analytics_job_status` (`status_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `analytics_job_status`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `analytics_job_status`;
CREATE TABLE `analytics_job_status` (
  `status_id` int NOT NULL,
  `status_key` varchar(50) DEFAULT NULL,
  `status_label` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`status_id`),
  UNIQUE KEY `uk_analytics_job_status_key` (`status_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `audit_logs`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `audit_logs`;
CREATE TABLE `audit_logs` (
  `audit_log_id` int NOT NULL AUTO_INCREMENT,
  `user_id` varchar(255) DEFAULT NULL,
  `role_key` varchar(50) DEFAULT NULL,
  `module` varchar(80) NOT NULL,
  `action` varchar(80) NOT NULL,
  `reference_table` varchar(80) DEFAULT NULL,
  `reference_id` varchar(255) DEFAULT NULL,
  `old_values` json DEFAULT NULL,
  `new_values` json DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`audit_log_id`),
  KEY `idx_audit_logs_created` (`created_at`),
  KEY `idx_audit_logs_user_created` (`user_id`,`created_at`),
  KEY `idx_audit_logs_module_action` (`module`,`action`),
  KEY `idx_audit_logs_reference` (`reference_table`,`reference_id`),
  CONSTRAINT `resq_7e9e267e7c9af499_fk` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `audit_logs` (44 rows)
INSERT INTO `audit_logs` (`audit_log_id`, `user_id`, `role_key`, `module`, `action`, `reference_table`, `reference_id`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`) VALUES
(1, NULL, 'household_resident', 'household_mobile', 'mobile_household_setup', 'households', 'HH-2026-0012', NULL, '{\"landmark\": null, \"latitude\": 10.281826239436215, \"longitude\": 123.88165532614188, \"accuracy_m\": null, \"house_number\": null, \"is_apartment\": false, \"address_label\": \"10.281826239436, 123.88165532614\"}', '127.0.0.1', 'okhttp/4.12.0', '2026-11-07 15:00:29'),
(2, NULL, 'household_resident', 'household_mobile', 'mobile_household_setup', 'households', 'HH-2026-0009', NULL, '{\"landmark\": \"Sm seaside\", \"latitude\": 10.286807467823657, \"longitude\": 123.8760018766626, \"accuracy_m\": null, \"house_number\": \"5\", \"is_apartment\": false, \"address_label\": \"10.286807467824, 123.87600187666\"}', '127.0.0.1', 'okhttp/4.12.0', '2026-11-07 15:02:46'),
(3, NULL, 'household_resident', 'household_mobile', 'mobile_trusted_household_added', 'trusted_households', 'TH-20261107-IPTH2', NULL, '{\"relationshipID\": \"close_friend_household\", \"relationshipLabel\": \"Close Friend\'s Household\", \"household_identifier\": \"hh-2026-0012\", \"trusted_household_id\": \"HH-2026-0012\", \"resolved_trusted_household_id\": \"HH-2026-0012\"}', '127.0.0.1', 'okhttp/4.12.0', '2026-11-07 15:04:30'),
(4, NULL, 'household_resident', 'household_mobile', 'mobile_trusted_household_accept', 'trusted_households', 'TH-20261107-IPTH2', NULL, '{\"decision\": \"accept\", \"validation_status\": \"validated\", \"trusted_household_id\": \"HH-2026-0012\"}', '127.0.0.1', 'okhttp/4.12.0', '2026-11-07 15:05:14'),
(5, 'USR-CHAIR-0001', 'super_admin', 'disaster_broadcasting', 'close_active_event', 'disaster_events', 'EVT-20261107-7701', '{\"ended_at\": null}', '{\"ended_at\": \"2026-11-08 08:45:52\", \"archive_note\": \"Closed active event \\\"BAGYONG ANNA\\\". Summary: 0/14 households reported; safe total 0; evacuated 0; unsafe 0; status logs 0; dispatch assignments 0; resource requests 0; weather snapshots 1; broadcasts 2; situation reports 0.\", \"closure_sitrep_id\": 1, \"closed_assignments\": 0, \"released_evacuation_centers\": 1}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '2026-11-08 08:45:52'),
(6, 'USR-CHAIR-0001', 'super_admin', 'notifications', 'mark_read', 'notifications', 'hq-view', NULL, '{\"selected_ids\": [\"request-REQ-2026-O97OD9\"]}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '2026-11-08 08:46:55'),
(7, 'EAD-2026-ADMIN1', 'evac_admin', 'evacuation_centers', 'disable_center', 'evacuation_centers', 'EC-2026-W8M4DR', '{\"status\": \"active\"}', '{\"status\": \"inactive\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', '2026-11-26 12:45:33'),
(8, 'USR-OPS-0001', 'operations_admin', 'resources_requests', 'validate', 'resource_requests', 'REQ-2026-EWMZ9Q', '\"{\\\"request_id\\\":\\\"REQ-2026-EWMZ9Q\\\",\\\"request_source\\\":{\\\"key\\\":\\\"shared_db\\\",\\\"label\\\":\\\"EvaTrack request\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"resource_type_id\\\":9,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Medical Team (Doctors / Nurses)\\\",\\\"item_name\\\":null,\\\"quantity\\\":6,\\\"unit\\\":null,\\\"quantity_text\\\":\\\"6\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Elementary School\\\",\\\"meta\\\":\\\"Mambaling Flyover, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-9M2PAG\\\",\\\"event\\\":{\\\"event_id\\\":null,\\\"name\\\":null,\\\"status\\\":\\\"none\\\"}},\\\"requested_by\\\":\\\"EPE-2026-JKSM7O\\\",\\\"requestor_name\\\":\\\"EPE-2026-JKSM7O\\\",\\\"handled_by\\\":null,\\\"description\\\":\\\"Need medical team\\\",\\\"validation\\\":{\\\"key\\\":\\\"needs_validation\\\",\\\"label\\\":\\\"Pending\\\",\\\"tone\\\":\\\"amber\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Not forwarded\\\",\\\"tone\\\":\\\"gray\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":null,\\\"meta\\\":null},\\\"monitoring_status\\\":{\\\"key\\\":\\\"pending\\\",\\\"label\\\":\\\"Pending\\\",\\\"tone\\\":\\\"amber\\\"},\\\"status\\\":{\\\"key\\\":\\\"pending\\\",\\\"label\\\":\\\"Pending\\\"},\\\"validation_notes\\\":null,\\\"validated_by_user_id\\\":null,\\\"validated_at\\\":null,\\\"created_at\\\":\\\"Nov 12, 2026 12:20 PM\\\",\\\"updated_at\\\":\\\"Nov 12, 2026 12:20 PM\\\",\\\"created_time\\\":\\\"12:20 PM\\\",\\\"released_for_tracking_at\\\":null,\\\"tracking_reference\\\":null,\\\"validation_history\\\":[]}\"', '\"{\\\"request_id\\\":\\\"REQ-2026-EWMZ9Q\\\",\\\"request_source\\\":{\\\"key\\\":\\\"shared_db\\\",\\\"label\\\":\\\"EvaTrack request\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"resource_type_id\\\":9,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Medical Team (Doctors / Nurses)\\\",\\\"item_name\\\":null,\\\"quantity\\\":6,\\\"unit\\\":null,\\\"quantity_text\\\":\\\"6\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Elementary School\\\",\\\"meta\\\":\\\"Mambaling Flyover, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-9M2PAG\\\",\\\"event\\\":{\\\"event_id\\\":null,\\\"name\\\":null,\\\"status\\\":\\\"none\\\"}},\\\"requested_by\\\":\\\"EPE-2026-JKSM7O\\\",\\\"requestor_name\\\":\\\"EPE-2026-JKSM7O\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":\\\"Need medical team\\\",\\\"validation\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":null,\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"approved\\\",\\\"label\\\":\\\"Approved\\\",\\\"tone\\\":\\\"green\\\"},\\\"status\\\":{\\\"key\\\":\\\"approved\\\",\\\"label\\\":\\\"Approved\\\"},\\\"validation_notes\\\":\\\"Verified via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 06, 2026 5:43 PM\\\",\\\"created_at\\\":\\\"Nov 12, 2026 12:20 PM\\\",\\\"updated_at\\\":\\\"Dec 06, 2026 5:43 PM\\\",\\\"created_time\\\":\\\"12:20 PM\\\",\\\"released_for_tracking_at\\\":null,\\\"tracking_reference\\\":null,\\\"validation_history\\\":[{\\\"validation_id\\\":1,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Verified via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 06, 2026 5:43 PM\\\"}]}\"', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', '2026-12-06 17:43:48'),
(9, 'USR-OPS-0001', 'operations_admin', 'resources_requests', 'forward', 'resource_requests', 'REQ-2026-EWMZ9Q', '\"{\\\"request_id\\\":\\\"REQ-2026-EWMZ9Q\\\",\\\"request_source\\\":{\\\"key\\\":\\\"shared_db\\\",\\\"label\\\":\\\"EvaTrack request\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"resource_type_id\\\":9,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Medical Team (Doctors / Nurses)\\\",\\\"item_name\\\":null,\\\"quantity\\\":6,\\\"unit\\\":null,\\\"quantity_text\\\":\\\"6\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Elementary School\\\",\\\"meta\\\":\\\"Mambaling Flyover, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-9M2PAG\\\",\\\"event\\\":{\\\"event_id\\\":null,\\\"name\\\":null,\\\"status\\\":\\\"none\\\"}},\\\"requested_by\\\":\\\"EPE-2026-JKSM7O\\\",\\\"requestor_name\\\":\\\"EPE-2026-JKSM7O\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":\\\"Need medical team\\\",\\\"validation\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":null,\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"approved\\\",\\\"label\\\":\\\"Approved\\\",\\\"tone\\\":\\\"green\\\"},\\\"status\\\":{\\\"key\\\":\\\"approved\\\",\\\"label\\\":\\\"Approved\\\"},\\\"validation_notes\\\":\\\"Verified via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 06, 2026 5:43 PM\\\",\\\"created_at\\\":\\\"Nov 12, 2026 12:20 PM\\\",\\\"updated_at\\\":\\\"Dec 06, 2026 5:43 PM\\\",\\\"created_time\\\":\\\"12:20 PM\\\",\\\"released_for_tracking_at\\\":null,\\\"tracking_reference\\\":null,\\\"validation_history\\\":[{\\\"validation_id\\\":1,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Verified via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 06, 2026 5:43 PM\\\"}]}\"', '\"{\\\"request_id\\\":\\\"REQ-2026-EWMZ9Q\\\",\\\"request_source\\\":{\\\"key\\\":\\\"shared_db\\\",\\\"label\\\":\\\"EvaTrack request\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"resource_type_id\\\":9,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Medical Team (Doctors / Nurses)\\\",\\\"item_name\\\":null,\\\"quantity\\\":6,\\\"unit\\\":null,\\\"quantity_text\\\":\\\"6\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Elementary School\\\",\\\"meta\\\":\\\"Mambaling Flyover, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-9M2PAG\\\",\\\"event\\\":{\\\"event_id\\\":null,\\\"name\\\":null,\\\"status\\\":\\\"none\\\"}},\\\"requested_by\\\":\\\"EPE-2026-JKSM7O\\\",\\\"requestor_name\\\":\\\"EPE-2026-JKSM7O\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":\\\"Need medical team\\\",\\\"validation\\\":{\\\"key\\\":\\\"forwarded\\\",\\\"label\\\":\\\"In Progress\\\",\\\"tone\\\":\\\"blue\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":\\\"TA-20261206-001\\\",\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\",\\\"tone\\\":\\\"blue\\\"},\\\"status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\"},\\\"validation_notes\\\":\\\"Verified via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 06, 2026 5:43 PM\\\",\\\"created_at\\\":\\\"Nov 12, 2026 12:20 PM\\\",\\\"updated_at\\\":\\\"Dec 06, 2026 5:43 PM\\\",\\\"created_time\\\":\\\"12:20 PM\\\",\\\"released_for_tracking_at\\\":\\\"Dec 06, 2026 5:43 PM\\\",\\\"tracking_reference\\\":\\\"TA-20261206-001\\\",\\\"validation_history\\\":[{\\\"validation_id\\\":2,\\\"validation_status\\\":{\\\"key\\\":\\\"forwarded\\\",\\\"label\\\":\\\"In Progress\\\",\\\"tone\\\":\\\"blue\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Verified via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 06, 2026 5:43 PM\\\"},{\\\"validation_id\\\":1,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Verified via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 06, 2026 5:43 PM\\\"}]}\"', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', '2026-12-06 17:43:51'),
(10, 'USR-OPS-0001', 'operations_admin', 'resources_requests', 'validate', 'resource_requests', 'REQ-2026-RWFJYG', '\"{\\\"request_id\\\":\\\"REQ-2026-RWFJYG\\\",\\\"request_source\\\":{\\\"key\\\":\\\"shared_db\\\",\\\"label\\\":\\\"EvaTrack request\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"resource_type_id\\\":9,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Medical Team (Doctors / Nurses)\\\",\\\"item_name\\\":null,\\\"quantity\\\":5,\\\"unit\\\":null,\\\"quantity_text\\\":\\\"5\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Alaska Elementary School\\\",\\\"meta\\\":\\\"Basketball Court, Tabada Street, Alumnos, Basak San Nicolas, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-KOR6F7\\\",\\\"event\\\":{\\\"event_id\\\":null,\\\"name\\\":null,\\\"status\\\":\\\"none\\\"}},\\\"requested_by\\\":\\\"EPE-2026-A7ZGO8\\\",\\\"requestor_name\\\":\\\"EPE-2026-A7ZGO8\\\",\\\"handled_by\\\":null,\\\"description\\\":\\\"Need 2 nurses and 3 BHWs to conduct health screening and manage the isolation area.\\\",\\\"validation\\\":{\\\"key\\\":\\\"needs_validation\\\",\\\"label\\\":\\\"Pending\\\",\\\"tone\\\":\\\"amber\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Not forwarded\\\",\\\"tone\\\":\\\"gray\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":null,\\\"meta\\\":null},\\\"monitoring_status\\\":{\\\"key\\\":\\\"pending\\\",\\\"label\\\":\\\"Pending\\\",\\\"tone\\\":\\\"amber\\\"},\\\"status\\\":{\\\"key\\\":\\\"pending\\\",\\\"label\\\":\\\"Pending\\\"},\\\"validation_notes\\\":null,\\\"validated_by_user_id\\\":null,\\\"validated_at\\\":null,\\\"created_at\\\":\\\"Nov 11, 2026 8:49 AM\\\",\\\"updated_at\\\":\\\"Nov 11, 2026 8:49 AM\\\",\\\"created_time\\\":\\\"8:49 AM\\\",\\\"released_for_tracking_at\\\":null,\\\"tracking_reference\\\":null,\\\"validation_history\\\":[]}\"', '\"{\\\"request_id\\\":\\\"REQ-2026-RWFJYG\\\",\\\"request_source\\\":{\\\"key\\\":\\\"shared_db\\\",\\\"label\\\":\\\"EvaTrack request\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"resource_type_id\\\":9,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Medical Team (Doctors / Nurses)\\\",\\\"item_name\\\":null,\\\"quantity\\\":5,\\\"unit\\\":null,\\\"quantity_text\\\":\\\"5\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Alaska Elementary School\\\",\\\"meta\\\":\\\"Basketball Court, Tabada Street, Alumnos, Basak San Nicolas, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-KOR6F7\\\",\\\"event\\\":{\\\"event_id\\\":null,\\\"name\\\":null,\\\"status\\\":\\\"none\\\"}},\\\"requested_by\\\":\\\"EPE-2026-A7ZGO8\\\",\\\"requestor_name\\\":\\\"EPE-2026-A7ZGO8\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":\\\"Need 2 nurses and 3 BHWs to conduct health screening and manage the isolation area.\\\",\\\"validation\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":null,\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"approved\\\",\\\"label\\\":\\\"Approved\\\",\\\"tone\\\":\\\"green\\\"},\\\"status\\\":{\\\"key\\\":\\\"approved\\\",\\\"label\\\":\\\"Approved\\\"},\\\"validation_notes\\\":\\\"Verified via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 06, 2026 5:44 PM\\\",\\\"created_at\\\":\\\"Nov 11, 2026 8:49 AM\\\",\\\"updated_at\\\":\\\"Dec 06, 2026 5:44 PM\\\",\\\"created_time\\\":\\\"8:49 AM\\\",\\\"released_for_tracking_at\\\":null,\\\"tracking_reference\\\":null,\\\"validation_history\\\":[{\\\"validation_id\\\":3,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Verified via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 06, 2026 5:44 PM\\\"}]}\"', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', '2026-12-06 17:44:29'),
(11, 'USR-OPS-0001', 'operations_admin', 'resources_requests', 'forward', 'resource_requests', 'REQ-2026-RWFJYG', '\"{\\\"request_id\\\":\\\"REQ-2026-RWFJYG\\\",\\\"request_source\\\":{\\\"key\\\":\\\"shared_db\\\",\\\"label\\\":\\\"EvaTrack request\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"resource_type_id\\\":9,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Medical Team (Doctors / Nurses)\\\",\\\"item_name\\\":null,\\\"quantity\\\":5,\\\"unit\\\":null,\\\"quantity_text\\\":\\\"5\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Alaska Elementary School\\\",\\\"meta\\\":\\\"Basketball Court, Tabada Street, Alumnos, Basak San Nicolas, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-KOR6F7\\\",\\\"event\\\":{\\\"event_id\\\":null,\\\"name\\\":null,\\\"status\\\":\\\"none\\\"}},\\\"requested_by\\\":\\\"EPE-2026-A7ZGO8\\\",\\\"requestor_name\\\":\\\"EPE-2026-A7ZGO8\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":\\\"Need 2 nurses and 3 BHWs to conduct health screening and manage the isolation area.\\\",\\\"validation\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":null,\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"approved\\\",\\\"label\\\":\\\"Approved\\\",\\\"tone\\\":\\\"green\\\"},\\\"status\\\":{\\\"key\\\":\\\"approved\\\",\\\"label\\\":\\\"Approved\\\"},\\\"validation_notes\\\":\\\"Verified via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 06, 2026 5:44 PM\\\",\\\"created_at\\\":\\\"Nov 11, 2026 8:49 AM\\\",\\\"updated_at\\\":\\\"Dec 06, 2026 5:44 PM\\\",\\\"created_time\\\":\\\"8:49 AM\\\",\\\"released_for_tracking_at\\\":null,\\\"tracking_reference\\\":null,\\\"validation_history\\\":[{\\\"validation_id\\\":3,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Verified via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 06, 2026 5:44 PM\\\"}]}\"', '\"{\\\"request_id\\\":\\\"REQ-2026-RWFJYG\\\",\\\"request_source\\\":{\\\"key\\\":\\\"shared_db\\\",\\\"label\\\":\\\"EvaTrack request\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"resource_type_id\\\":9,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Medical Team (Doctors / Nurses)\\\",\\\"item_name\\\":null,\\\"quantity\\\":5,\\\"unit\\\":null,\\\"quantity_text\\\":\\\"5\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Alaska Elementary School\\\",\\\"meta\\\":\\\"Basketball Court, Tabada Street, Alumnos, Basak San Nicolas, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-KOR6F7\\\",\\\"event\\\":{\\\"event_id\\\":null,\\\"name\\\":null,\\\"status\\\":\\\"none\\\"}},\\\"requested_by\\\":\\\"EPE-2026-A7ZGO8\\\",\\\"requestor_name\\\":\\\"EPE-2026-A7ZGO8\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":\\\"Need 2 nurses and 3 BHWs to conduct health screening and manage the isolation area.\\\",\\\"validation\\\":{\\\"key\\\":\\\"forwarded\\\",\\\"label\\\":\\\"In Progress\\\",\\\"tone\\\":\\\"blue\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":\\\"TA-20261206-002\\\",\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\",\\\"tone\\\":\\\"blue\\\"},\\\"status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\"},\\\"validation_notes\\\":\\\"Verified via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 06, 2026 5:44 PM\\\",\\\"created_at\\\":\\\"Nov 11, 2026 8:49 AM\\\",\\\"updated_at\\\":\\\"Dec 06, 2026 5:44 PM\\\",\\\"created_time\\\":\\\"8:49 AM\\\",\\\"released_for_tracking_at\\\":\\\"Dec 06, 2026 5:44 PM\\\",\\\"tracking_reference\\\":\\\"TA-20261206-002\\\",\\\"validation_history\\\":[{\\\"validation_id\\\":4,\\\"validation_status\\\":{\\\"key\\\":\\\"forwarded\\\",\\\"label\\\":\\\"In Progress\\\",\\\"tone\\\":\\\"blue\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Verified via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 06, 2026 5:44 PM\\\"},{\\\"validation_id\\\":3,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Verified via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 06, 2026 5:44 PM\\\"}]}\"', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', '2026-12-06 17:44:31'),
(12, 'USR-OPS-0001', 'operations_admin', 'rescue_dispatch', 'create_dispatch', 'responder_assignments', '1', NULL, '\"{\\\"team_id\\\":2,\\\"sitio_id\\\":1,\\\"purok_id\\\":1,\\\"household_id\\\":null,\\\"assigned_area\\\":\\\"Purok 1, Camansi\\\",\\\"households_to_cover\\\":1,\\\"responder_count\\\":1,\\\"dispatch_type\\\":\\\"rescue\\\",\\\"priority_level\\\":\\\"high\\\",\\\"status\\\":\\\"dispatched\\\",\\\"dispatch_notes\\\":null,\\\"household_ids\\\":[\\\"HH-2026-0001\\\"],\\\"household_groups\\\":[[\\\"HH-2026-0001\\\"]],\\\"selected_responder_ids\\\":[2000006]}\"', '127.0.0.1', 'Symfony', '2026-12-14 16:34:48'),
(13, 'USR-OPS-0001', 'operations_admin', 'resources_requests', 'validate', 'resource_requests', 'REQ-2026-VOSEUX', '\"{\\\"request_id\\\":\\\"REQ-2026-VOSEUX\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"resource_type_id\\\":1,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Food Packs / Relief Goods\\\",\\\"item_name\\\":null,\\\"quantity\\\":67,\\\"unit\\\":\\\"units\\\",\\\"quantity_text\\\":\\\"67 units\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Elementary School\\\",\\\"meta\\\":\\\"Mambaling Flyover, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-9M2PAG\\\",\\\"event\\\":{\\\"event_id\\\":\\\"EVT-20261213-PP4G2E\\\",\\\"name\\\":\\\"Typhoon Clara\\\",\\\"status\\\":\\\"active\\\"}},\\\"requested_by\\\":\\\"EAD-2026-ADMIN1\\\",\\\"requestor_name\\\":\\\"EAD-2026-ADMIN1\\\",\\\"handled_by\\\":null,\\\"description\\\":\\\"test only by kat\\\",\\\"validation\\\":{\\\"key\\\":\\\"needs_validation\\\",\\\"label\\\":\\\"Pending\\\",\\\"tone\\\":\\\"amber\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Not forwarded\\\",\\\"tone\\\":\\\"gray\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":null,\\\"meta\\\":null},\\\"monitoring_status\\\":{\\\"key\\\":\\\"pending\\\",\\\"label\\\":\\\"Pending\\\",\\\"tone\\\":\\\"amber\\\"},\\\"status\\\":{\\\"key\\\":\\\"pending\\\",\\\"label\\\":\\\"Pending\\\"},\\\"validation_notes\\\":null,\\\"validated_by_user_id\\\":null,\\\"validated_at\\\":null,\\\"created_at\\\":\\\"Dec 14, 2026 8:43 AM\\\",\\\"updated_at\\\":\\\"Dec 14, 2026 8:43 AM\\\",\\\"created_time\\\":\\\"8:43 AM\\\",\\\"released_for_tracking_at\\\":null,\\\"tracking_reference\\\":null,\\\"validation_history\\\":[]}\"', '\"{\\\"request_id\\\":\\\"REQ-2026-VOSEUX\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"resource_type_id\\\":1,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Food Packs / Relief Goods\\\",\\\"item_name\\\":null,\\\"quantity\\\":67,\\\"unit\\\":\\\"units\\\",\\\"quantity_text\\\":\\\"67 units\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Elementary School\\\",\\\"meta\\\":\\\"Mambaling Flyover, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-9M2PAG\\\",\\\"event\\\":{\\\"event_id\\\":\\\"EVT-20261213-PP4G2E\\\",\\\"name\\\":\\\"Typhoon Clara\\\",\\\"status\\\":\\\"active\\\"}},\\\"requested_by\\\":\\\"EAD-2026-ADMIN1\\\",\\\"requestor_name\\\":\\\"EAD-2026-ADMIN1\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":\\\"test only by kat\\\",\\\"validation\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":null,\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\",\\\"tone\\\":\\\"blue\\\"},\\\"status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\"},\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 14, 2026 4:44 PM\\\",\\\"created_at\\\":\\\"Dec 14, 2026 8:43 AM\\\",\\\"updated_at\\\":\\\"Dec 14, 2026 4:44 PM\\\",\\\"created_time\\\":\\\"8:43 AM\\\",\\\"released_for_tracking_at\\\":null,\\\"tracking_reference\\\":null,\\\"validation_history\\\":[{\\\"validation_id\\\":5,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:44 PM\\\"}]}\"', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36 Edg/159.0.0.0', '2026-12-14 16:44:24'),
(14, 'USR-OPS-0001', 'operations_admin', 'resources_requests', 'forward', 'resource_requests', 'REQ-2026-VOSEUX', '\"{\\\"request_id\\\":\\\"REQ-2026-VOSEUX\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"resource_type_id\\\":1,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Food Packs / Relief Goods\\\",\\\"item_name\\\":null,\\\"quantity\\\":67,\\\"unit\\\":\\\"units\\\",\\\"quantity_text\\\":\\\"67 units\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Elementary School\\\",\\\"meta\\\":\\\"Mambaling Flyover, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-9M2PAG\\\",\\\"event\\\":{\\\"event_id\\\":\\\"EVT-20261213-PP4G2E\\\",\\\"name\\\":\\\"Typhoon Clara\\\",\\\"status\\\":\\\"active\\\"}},\\\"requested_by\\\":\\\"EAD-2026-ADMIN1\\\",\\\"requestor_name\\\":\\\"EAD-2026-ADMIN1\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":\\\"test only by kat\\\",\\\"validation\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":null,\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\",\\\"tone\\\":\\\"blue\\\"},\\\"status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\"},\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 14, 2026 4:44 PM\\\",\\\"created_at\\\":\\\"Dec 14, 2026 8:43 AM\\\",\\\"updated_at\\\":\\\"Dec 14, 2026 4:44 PM\\\",\\\"created_time\\\":\\\"8:43 AM\\\",\\\"released_for_tracking_at\\\":null,\\\"tracking_reference\\\":null,\\\"validation_history\\\":[{\\\"validation_id\\\":5,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:44 PM\\\"}]}\"', '\"{\\\"request_id\\\":\\\"REQ-2026-VOSEUX\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"resource_type_id\\\":1,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Food Packs / Relief Goods\\\",\\\"item_name\\\":null,\\\"quantity\\\":67,\\\"unit\\\":\\\"units\\\",\\\"quantity_text\\\":\\\"67 units\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Elementary School\\\",\\\"meta\\\":\\\"Mambaling Flyover, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-9M2PAG\\\",\\\"event\\\":{\\\"event_id\\\":\\\"EVT-20261213-PP4G2E\\\",\\\"name\\\":\\\"Typhoon Clara\\\",\\\"status\\\":\\\"active\\\"}},\\\"requested_by\\\":\\\"EAD-2026-ADMIN1\\\",\\\"requestor_name\\\":\\\"EAD-2026-ADMIN1\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":\\\"test only by kat\\\",\\\"validation\\\":{\\\"key\\\":\\\"forwarded\\\",\\\"label\\\":\\\"In Progress\\\",\\\"tone\\\":\\\"blue\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":\\\"TA-20261214-001\\\",\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\",\\\"tone\\\":\\\"blue\\\"},\\\"status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\"},\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 14, 2026 4:44 PM\\\",\\\"created_at\\\":\\\"Dec 14, 2026 8:43 AM\\\",\\\"updated_at\\\":\\\"Dec 14, 2026 4:44 PM\\\",\\\"created_time\\\":\\\"8:43 AM\\\",\\\"released_for_tracking_at\\\":\\\"Dec 14, 2026 4:44 PM\\\",\\\"tracking_reference\\\":\\\"TA-20261214-001\\\",\\\"validation_history\\\":[{\\\"validation_id\\\":6,\\\"validation_status\\\":{\\\"key\\\":\\\"forwarded\\\",\\\"label\\\":\\\"In Progress\\\",\\\"tone\\\":\\\"blue\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:44 PM\\\"},{\\\"validation_id\\\":5,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:44 PM\\\"}]}\"', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36 Edg/159.0.0.0', '2026-12-14 16:44:27'),
(15, 'USR-OPS-0001', 'operations_admin', 'resources_requests', 'validate', 'resource_requests', 'REQ-2026-L9YIPG', '\"{\\\"request_id\\\":\\\"REQ-2026-L9YIPG\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"resource_type_id\\\":9,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Medical Team (Doctors / Nurses)\\\",\\\"item_name\\\":null,\\\"quantity\\\":6,\\\"unit\\\":\\\"personnel\\\",\\\"quantity_text\\\":\\\"6 personnel\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Barangay Gymnasium / Covered Court\\\",\\\"meta\\\":\\\"Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-BDAARS\\\",\\\"event\\\":{\\\"event_id\\\":\\\"EVT-20261213-PP4G2E\\\",\\\"name\\\":\\\"Typhoon Clara\\\",\\\"status\\\":\\\"active\\\"}},\\\"requested_by\\\":\\\"EAD-2026-ADMIN1\\\",\\\"requestor_name\\\":\\\"EAD-2026-ADMIN1\\\",\\\"handled_by\\\":null,\\\"description\\\":\\\"Need Doctor\\\",\\\"validation\\\":{\\\"key\\\":\\\"needs_validation\\\",\\\"label\\\":\\\"Pending\\\",\\\"tone\\\":\\\"amber\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Not forwarded\\\",\\\"tone\\\":\\\"gray\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":null,\\\"meta\\\":null},\\\"monitoring_status\\\":{\\\"key\\\":\\\"pending\\\",\\\"label\\\":\\\"Pending\\\",\\\"tone\\\":\\\"amber\\\"},\\\"status\\\":{\\\"key\\\":\\\"pending\\\",\\\"label\\\":\\\"Pending\\\"},\\\"validation_notes\\\":null,\\\"validated_by_user_id\\\":null,\\\"validated_at\\\":null,\\\"created_at\\\":\\\"Dec 13, 2026 2:25 PM\\\",\\\"updated_at\\\":\\\"Dec 13, 2026 2:25 PM\\\",\\\"created_time\\\":\\\"2:25 PM\\\",\\\"released_for_tracking_at\\\":null,\\\"tracking_reference\\\":null,\\\"validation_history\\\":[]}\"', '\"{\\\"request_id\\\":\\\"REQ-2026-L9YIPG\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"resource_type_id\\\":9,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Medical Team (Doctors / Nurses)\\\",\\\"item_name\\\":null,\\\"quantity\\\":6,\\\"unit\\\":\\\"personnel\\\",\\\"quantity_text\\\":\\\"6 personnel\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Barangay Gymnasium / Covered Court\\\",\\\"meta\\\":\\\"Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-BDAARS\\\",\\\"event\\\":{\\\"event_id\\\":\\\"EVT-20261213-PP4G2E\\\",\\\"name\\\":\\\"Typhoon Clara\\\",\\\"status\\\":\\\"active\\\"}},\\\"requested_by\\\":\\\"EAD-2026-ADMIN1\\\",\\\"requestor_name\\\":\\\"EAD-2026-ADMIN1\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":\\\"Need Doctor\\\",\\\"validation\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":null,\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\",\\\"tone\\\":\\\"blue\\\"},\\\"status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\"},\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 14, 2026 4:44 PM\\\",\\\"created_at\\\":\\\"Dec 13, 2026 2:25 PM\\\",\\\"updated_at\\\":\\\"Dec 14, 2026 4:44 PM\\\",\\\"created_time\\\":\\\"2:25 PM\\\",\\\"released_for_tracking_at\\\":null,\\\"tracking_reference\\\":null,\\\"validation_history\\\":[{\\\"validation_id\\\":7,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:44 PM\\\"}]}\"', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36 Edg/159.0.0.0', '2026-12-14 16:44:58'),
(16, 'USR-OPS-0001', 'operations_admin', 'resources_requests', 'forward', 'resource_requests', 'REQ-2026-L9YIPG', '\"{\\\"request_id\\\":\\\"REQ-2026-L9YIPG\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"resource_type_id\\\":9,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Medical Team (Doctors / Nurses)\\\",\\\"item_name\\\":null,\\\"quantity\\\":6,\\\"unit\\\":\\\"personnel\\\",\\\"quantity_text\\\":\\\"6 personnel\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Barangay Gymnasium / Covered Court\\\",\\\"meta\\\":\\\"Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-BDAARS\\\",\\\"event\\\":{\\\"event_id\\\":\\\"EVT-20261213-PP4G2E\\\",\\\"name\\\":\\\"Typhoon Clara\\\",\\\"status\\\":\\\"active\\\"}},\\\"requested_by\\\":\\\"EAD-2026-ADMIN1\\\",\\\"requestor_name\\\":\\\"EAD-2026-ADMIN1\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":\\\"Need Doctor\\\",\\\"validation\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":null,\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\",\\\"tone\\\":\\\"blue\\\"},\\\"status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\"},\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 14, 2026 4:44 PM\\\",\\\"created_at\\\":\\\"Dec 13, 2026 2:25 PM\\\",\\\"updated_at\\\":\\\"Dec 14, 2026 4:44 PM\\\",\\\"created_time\\\":\\\"2:25 PM\\\",\\\"released_for_tracking_at\\\":null,\\\"tracking_reference\\\":null,\\\"validation_history\\\":[{\\\"validation_id\\\":7,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:44 PM\\\"}]}\"', '\"{\\\"request_id\\\":\\\"REQ-2026-L9YIPG\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"resource_type_id\\\":9,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Medical Team (Doctors / Nurses)\\\",\\\"item_name\\\":null,\\\"quantity\\\":6,\\\"unit\\\":\\\"personnel\\\",\\\"quantity_text\\\":\\\"6 personnel\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Barangay Gymnasium / Covered Court\\\",\\\"meta\\\":\\\"Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-BDAARS\\\",\\\"event\\\":{\\\"event_id\\\":\\\"EVT-20261213-PP4G2E\\\",\\\"name\\\":\\\"Typhoon Clara\\\",\\\"status\\\":\\\"active\\\"}},\\\"requested_by\\\":\\\"EAD-2026-ADMIN1\\\",\\\"requestor_name\\\":\\\"EAD-2026-ADMIN1\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":\\\"Need Doctor\\\",\\\"validation\\\":{\\\"key\\\":\\\"forwarded\\\",\\\"label\\\":\\\"In Progress\\\",\\\"tone\\\":\\\"blue\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":\\\"TA-20261214-002\\\",\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\",\\\"tone\\\":\\\"blue\\\"},\\\"status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\"},\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 14, 2026 4:45 PM\\\",\\\"created_at\\\":\\\"Dec 13, 2026 2:25 PM\\\",\\\"updated_at\\\":\\\"Dec 14, 2026 4:45 PM\\\",\\\"created_time\\\":\\\"2:25 PM\\\",\\\"released_for_tracking_at\\\":\\\"Dec 14, 2026 4:45 PM\\\",\\\"tracking_reference\\\":\\\"TA-20261214-002\\\",\\\"validation_history\\\":[{\\\"validation_id\\\":8,\\\"validation_status\\\":{\\\"key\\\":\\\"forwarded\\\",\\\"label\\\":\\\"In Progress\\\",\\\"tone\\\":\\\"blue\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:45 PM\\\"},{\\\"validation_id\\\":7,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:44 PM\\\"}]}\"', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36 Edg/159.0.0.0', '2026-12-14 16:45:00'),
(17, 'USR-OPS-0001', 'operations_admin', 'resources_requests', 'validate', 'resource_requests', 'REQ-2026-L9YIPG', '\"{\\\"request_id\\\":\\\"REQ-2026-L9YIPG\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"resource_type_id\\\":9,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Medical Team (Doctors / Nurses)\\\",\\\"item_name\\\":null,\\\"quantity\\\":6,\\\"unit\\\":\\\"personnel\\\",\\\"quantity_text\\\":\\\"6 personnel\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Barangay Gymnasium / Covered Court\\\",\\\"meta\\\":\\\"Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-BDAARS\\\",\\\"event\\\":{\\\"event_id\\\":\\\"EVT-20261213-PP4G2E\\\",\\\"name\\\":\\\"Typhoon Clara\\\",\\\"status\\\":\\\"active\\\"}},\\\"requested_by\\\":\\\"EAD-2026-ADMIN1\\\",\\\"requestor_name\\\":\\\"EAD-2026-ADMIN1\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":\\\"Need Doctor\\\",\\\"validation\\\":{\\\"key\\\":\\\"forwarded\\\",\\\"label\\\":\\\"In Progress\\\",\\\"tone\\\":\\\"blue\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":\\\"TA-20261214-002\\\",\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\",\\\"tone\\\":\\\"blue\\\"},\\\"status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\"},\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 14, 2026 4:45 PM\\\",\\\"created_at\\\":\\\"Dec 13, 2026 2:25 PM\\\",\\\"updated_at\\\":\\\"Dec 14, 2026 4:45 PM\\\",\\\"created_time\\\":\\\"2:25 PM\\\",\\\"released_for_tracking_at\\\":\\\"Dec 14, 2026 4:45 PM\\\",\\\"tracking_reference\\\":\\\"TA-20261214-002\\\",\\\"validation_history\\\":[{\\\"validation_id\\\":8,\\\"validation_status\\\":{\\\"key\\\":\\\"forwarded\\\",\\\"label\\\":\\\"In Progress\\\",\\\"tone\\\":\\\"blue\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:45 PM\\\"},{\\\"validation_id\\\":7,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:44 PM\\\"}]}\"', '\"{\\\"request_id\\\":\\\"REQ-2026-L9YIPG\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"resource_type_id\\\":9,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Medical Team (Doctors / Nurses)\\\",\\\"item_name\\\":null,\\\"quantity\\\":6,\\\"unit\\\":\\\"personnel\\\",\\\"quantity_text\\\":\\\"6 personnel\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Barangay Gymnasium / Covered Court\\\",\\\"meta\\\":\\\"Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-BDAARS\\\",\\\"event\\\":{\\\"event_id\\\":\\\"EVT-20261213-PP4G2E\\\",\\\"name\\\":\\\"Typhoon Clara\\\",\\\"status\\\":\\\"active\\\"}},\\\"requested_by\\\":\\\"EAD-2026-ADMIN1\\\",\\\"requestor_name\\\":\\\"EAD-2026-ADMIN1\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":\\\"Need Doctor\\\",\\\"validation\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":\\\"TA-20261214-002\\\",\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\",\\\"tone\\\":\\\"blue\\\"},\\\"status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\"},\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 14, 2026 4:46 PM\\\",\\\"created_at\\\":\\\"Dec 13, 2026 2:25 PM\\\",\\\"updated_at\\\":\\\"Dec 14, 2026 4:46 PM\\\",\\\"created_time\\\":\\\"2:25 PM\\\",\\\"released_for_tracking_at\\\":\\\"Dec 14, 2026 4:45 PM\\\",\\\"tracking_reference\\\":\\\"TA-20261214-002\\\",\\\"validation_history\\\":[{\\\"validation_id\\\":9,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:46 PM\\\"},{\\\"validation_id\\\":8,\\\"validation_status\\\":{\\\"key\\\":\\\"forwarded\\\",\\\"label\\\":\\\"In Progress\\\",\\\"tone\\\":\\\"blue\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:45 PM\\\"},{\\\"validation_id\\\":7,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:44 PM\\\"}]}\"', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36 Edg/159.0.0.0', '2026-12-14 16:46:03'),
(18, 'USR-OPS-0001', 'operations_admin', 'resources_requests', 'forward', 'resource_requests', 'REQ-2026-L9YIPG', '\"{\\\"request_id\\\":\\\"REQ-2026-L9YIPG\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"resource_type_id\\\":9,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Medical Team (Doctors / Nurses)\\\",\\\"item_name\\\":null,\\\"quantity\\\":6,\\\"unit\\\":\\\"personnel\\\",\\\"quantity_text\\\":\\\"6 personnel\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Barangay Gymnasium / Covered Court\\\",\\\"meta\\\":\\\"Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-BDAARS\\\",\\\"event\\\":{\\\"event_id\\\":\\\"EVT-20261213-PP4G2E\\\",\\\"name\\\":\\\"Typhoon Clara\\\",\\\"status\\\":\\\"active\\\"}},\\\"requested_by\\\":\\\"EAD-2026-ADMIN1\\\",\\\"requestor_name\\\":\\\"EAD-2026-ADMIN1\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":\\\"Need Doctor\\\",\\\"validation\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":\\\"TA-20261214-002\\\",\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\",\\\"tone\\\":\\\"blue\\\"},\\\"status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\"},\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 14, 2026 4:46 PM\\\",\\\"created_at\\\":\\\"Dec 13, 2026 2:25 PM\\\",\\\"updated_at\\\":\\\"Dec 14, 2026 4:46 PM\\\",\\\"created_time\\\":\\\"2:25 PM\\\",\\\"released_for_tracking_at\\\":\\\"Dec 14, 2026 4:45 PM\\\",\\\"tracking_reference\\\":\\\"TA-20261214-002\\\",\\\"validation_history\\\":[{\\\"validation_id\\\":9,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:46 PM\\\"},{\\\"validation_id\\\":8,\\\"validation_status\\\":{\\\"key\\\":\\\"forwarded\\\",\\\"label\\\":\\\"In Progress\\\",\\\"tone\\\":\\\"blue\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:45 PM\\\"},{\\\"validation_id\\\":7,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:44 PM\\\"}]}\"', '\"{\\\"request_id\\\":\\\"REQ-2026-L9YIPG\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"resource_type_id\\\":9,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Medical Team (Doctors / Nurses)\\\",\\\"item_name\\\":null,\\\"quantity\\\":6,\\\"unit\\\":\\\"personnel\\\",\\\"quantity_text\\\":\\\"6 personnel\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Barangay Gymnasium / Covered Court\\\",\\\"meta\\\":\\\"Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-BDAARS\\\",\\\"event\\\":{\\\"event_id\\\":\\\"EVT-20261213-PP4G2E\\\",\\\"name\\\":\\\"Typhoon Clara\\\",\\\"status\\\":\\\"active\\\"}},\\\"requested_by\\\":\\\"EAD-2026-ADMIN1\\\",\\\"requestor_name\\\":\\\"EAD-2026-ADMIN1\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":\\\"Need Doctor\\\",\\\"validation\\\":{\\\"key\\\":\\\"forwarded\\\",\\\"label\\\":\\\"In Progress\\\",\\\"tone\\\":\\\"blue\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":\\\"TA-20261214-002\\\",\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\",\\\"tone\\\":\\\"blue\\\"},\\\"status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\"},\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 14, 2026 4:46 PM\\\",\\\"created_at\\\":\\\"Dec 13, 2026 2:25 PM\\\",\\\"updated_at\\\":\\\"Dec 14, 2026 4:46 PM\\\",\\\"created_time\\\":\\\"2:25 PM\\\",\\\"released_for_tracking_at\\\":\\\"Dec 14, 2026 4:45 PM\\\",\\\"tracking_reference\\\":\\\"TA-20261214-002\\\",\\\"validation_history\\\":[{\\\"validation_id\\\":10,\\\"validation_status\\\":{\\\"key\\\":\\\"forwarded\\\",\\\"label\\\":\\\"In Progress\\\",\\\"tone\\\":\\\"blue\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:46 PM\\\"},{\\\"validation_id\\\":9,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:46 PM\\\"},{\\\"validation_id\\\":8,\\\"validation_status\\\":{\\\"key\\\":\\\"forwarded\\\",\\\"label\\\":\\\"In Progress\\\",\\\"tone\\\":\\\"blue\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:45 PM\\\"},{\\\"validation_id\\\":7,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:44 PM\\\"}]}\"', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36 Edg/159.0.0.0', '2026-12-14 16:46:04'),
(19, 'USR-OPS-0001', 'operations_admin', 'resources_requests', 'validate', 'resource_requests', 'REQ-2026-XAAGND', '\"{\\\"request_id\\\":\\\"REQ-2026-XAAGND\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"resource_type_id\\\":2,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Drinking Water\\\",\\\"item_name\\\":null,\\\"quantity\\\":1000,\\\"unit\\\":\\\"units\\\",\\\"quantity_text\\\":\\\"1000 units\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Elementary School\\\",\\\"meta\\\":\\\"Mambaling Flyover, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-9M2PAG\\\",\\\"event\\\":{\\\"event_id\\\":\\\"EVT-20261213-PP4G2E\\\",\\\"name\\\":\\\"Typhoon Clara\\\",\\\"status\\\":\\\"active\\\"}},\\\"requested_by\\\":\\\"EAD-2026-ADMIN1\\\",\\\"requestor_name\\\":\\\"EAD-2026-ADMIN1\\\",\\\"handled_by\\\":null,\\\"description\\\":\\\"NEED DRINKING WATER ASAP\\\",\\\"validation\\\":{\\\"key\\\":\\\"needs_validation\\\",\\\"label\\\":\\\"Pending\\\",\\\"tone\\\":\\\"amber\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Not forwarded\\\",\\\"tone\\\":\\\"gray\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":null,\\\"meta\\\":null},\\\"monitoring_status\\\":{\\\"key\\\":\\\"pending\\\",\\\"label\\\":\\\"Pending\\\",\\\"tone\\\":\\\"amber\\\"},\\\"status\\\":{\\\"key\\\":\\\"pending\\\",\\\"label\\\":\\\"Pending\\\"},\\\"validation_notes\\\":null,\\\"validated_by_user_id\\\":null,\\\"validated_at\\\":null,\\\"created_at\\\":\\\"Dec 13, 2026 2:24 PM\\\",\\\"updated_at\\\":\\\"Dec 13, 2026 2:24 PM\\\",\\\"created_time\\\":\\\"2:24 PM\\\",\\\"released_for_tracking_at\\\":null,\\\"tracking_reference\\\":null,\\\"validation_history\\\":[]}\"', '\"{\\\"request_id\\\":\\\"REQ-2026-XAAGND\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"resource_type_id\\\":2,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Drinking Water\\\",\\\"item_name\\\":null,\\\"quantity\\\":1000,\\\"unit\\\":\\\"units\\\",\\\"quantity_text\\\":\\\"1000 units\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Elementary School\\\",\\\"meta\\\":\\\"Mambaling Flyover, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-9M2PAG\\\",\\\"event\\\":{\\\"event_id\\\":\\\"EVT-20261213-PP4G2E\\\",\\\"name\\\":\\\"Typhoon Clara\\\",\\\"status\\\":\\\"active\\\"}},\\\"requested_by\\\":\\\"EAD-2026-ADMIN1\\\",\\\"requestor_name\\\":\\\"EAD-2026-ADMIN1\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":\\\"NEED DRINKING WATER ASAP\\\",\\\"validation\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":null,\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\",\\\"tone\\\":\\\"blue\\\"},\\\"status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\"},\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 14, 2026 4:48 PM\\\",\\\"created_at\\\":\\\"Dec 13, 2026 2:24 PM\\\",\\\"updated_at\\\":\\\"Dec 14, 2026 4:48 PM\\\",\\\"created_time\\\":\\\"2:24 PM\\\",\\\"released_for_tracking_at\\\":null,\\\"tracking_reference\\\":null,\\\"validation_history\\\":[{\\\"validation_id\\\":11,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:48 PM\\\"}]}\"', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36 Edg/159.0.0.0', '2026-12-14 16:48:18'),
(20, 'USR-OPS-0001', 'operations_admin', 'resources_requests', 'forward', 'resource_requests', 'REQ-2026-XAAGND', '\"{\\\"request_id\\\":\\\"REQ-2026-XAAGND\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"resource_type_id\\\":2,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Drinking Water\\\",\\\"item_name\\\":null,\\\"quantity\\\":1000,\\\"unit\\\":\\\"units\\\",\\\"quantity_text\\\":\\\"1000 units\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Elementary School\\\",\\\"meta\\\":\\\"Mambaling Flyover, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-9M2PAG\\\",\\\"event\\\":{\\\"event_id\\\":\\\"EVT-20261213-PP4G2E\\\",\\\"name\\\":\\\"Typhoon Clara\\\",\\\"status\\\":\\\"active\\\"}},\\\"requested_by\\\":\\\"EAD-2026-ADMIN1\\\",\\\"requestor_name\\\":\\\"EAD-2026-ADMIN1\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":\\\"NEED DRINKING WATER ASAP\\\",\\\"validation\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":null,\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\",\\\"tone\\\":\\\"blue\\\"},\\\"status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\"},\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 14, 2026 4:48 PM\\\",\\\"created_at\\\":\\\"Dec 13, 2026 2:24 PM\\\",\\\"updated_at\\\":\\\"Dec 14, 2026 4:48 PM\\\",\\\"created_time\\\":\\\"2:24 PM\\\",\\\"released_for_tracking_at\\\":null,\\\"tracking_reference\\\":null,\\\"validation_history\\\":[{\\\"validation_id\\\":11,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:48 PM\\\"}]}\"', '\"{\\\"request_id\\\":\\\"REQ-2026-XAAGND\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"resource_type_id\\\":2,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Drinking Water\\\",\\\"item_name\\\":null,\\\"quantity\\\":1000,\\\"unit\\\":\\\"units\\\",\\\"quantity_text\\\":\\\"1000 units\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Elementary School\\\",\\\"meta\\\":\\\"Mambaling Flyover, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-9M2PAG\\\",\\\"event\\\":{\\\"event_id\\\":\\\"EVT-20261213-PP4G2E\\\",\\\"name\\\":\\\"Typhoon Clara\\\",\\\"status\\\":\\\"active\\\"}},\\\"requested_by\\\":\\\"EAD-2026-ADMIN1\\\",\\\"requestor_name\\\":\\\"EAD-2026-ADMIN1\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":\\\"NEED DRINKING WATER ASAP\\\",\\\"validation\\\":{\\\"key\\\":\\\"forwarded\\\",\\\"label\\\":\\\"In Progress\\\",\\\"tone\\\":\\\"blue\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":\\\"TA-20261214-003\\\",\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\",\\\"tone\\\":\\\"blue\\\"},\\\"status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\"},\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 14, 2026 4:48 PM\\\",\\\"created_at\\\":\\\"Dec 13, 2026 2:24 PM\\\",\\\"updated_at\\\":\\\"Dec 14, 2026 4:48 PM\\\",\\\"created_time\\\":\\\"2:24 PM\\\",\\\"released_for_tracking_at\\\":\\\"Dec 14, 2026 4:48 PM\\\",\\\"tracking_reference\\\":\\\"TA-20261214-003\\\",\\\"validation_history\\\":[{\\\"validation_id\\\":12,\\\"validation_status\\\":{\\\"key\\\":\\\"forwarded\\\",\\\"label\\\":\\\"In Progress\\\",\\\"tone\\\":\\\"blue\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:48 PM\\\"},{\\\"validation_id\\\":11,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:48 PM\\\"}]}\"', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36 Edg/159.0.0.0', '2026-12-14 16:48:21'),
(21, 'USR-OPS-0001', 'operations_admin', 'resources_requests', 'validate', 'resource_requests', 'REQ-2026-01GSND', '\"{\\\"request_id\\\":\\\"REQ-2026-01GSND\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"resource_type_id\\\":1,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Food Packs / Relief Goods\\\",\\\"item_name\\\":null,\\\"quantity\\\":1000,\\\"unit\\\":\\\"units\\\",\\\"quantity_text\\\":\\\"1000 units\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Elementary School\\\",\\\"meta\\\":\\\"Mambaling Flyover, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-9M2PAG\\\",\\\"event\\\":{\\\"event_id\\\":\\\"EVT-20261213-PP4G2E\\\",\\\"name\\\":\\\"Typhoon Clara\\\",\\\"status\\\":\\\"active\\\"}},\\\"requested_by\\\":\\\"EPE-2026-JKSM7O\\\",\\\"requestor_name\\\":\\\"EPE-2026-JKSM7O\\\",\\\"handled_by\\\":null,\\\"description\\\":null,\\\"validation\\\":{\\\"key\\\":\\\"needs_validation\\\",\\\"label\\\":\\\"Pending\\\",\\\"tone\\\":\\\"amber\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Not forwarded\\\",\\\"tone\\\":\\\"gray\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":null,\\\"meta\\\":null},\\\"monitoring_status\\\":{\\\"key\\\":\\\"pending\\\",\\\"label\\\":\\\"Pending\\\",\\\"tone\\\":\\\"amber\\\"},\\\"status\\\":{\\\"key\\\":\\\"pending\\\",\\\"label\\\":\\\"Pending\\\"},\\\"validation_notes\\\":null,\\\"validated_by_user_id\\\":null,\\\"validated_at\\\":null,\\\"created_at\\\":\\\"Dec 13, 2026 2:01 AM\\\",\\\"updated_at\\\":\\\"Dec 13, 2026 2:01 AM\\\",\\\"created_time\\\":\\\"2:01 AM\\\",\\\"released_for_tracking_at\\\":null,\\\"tracking_reference\\\":null,\\\"validation_history\\\":[]}\"', '\"{\\\"request_id\\\":\\\"REQ-2026-01GSND\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"resource_type_id\\\":1,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Food Packs / Relief Goods\\\",\\\"item_name\\\":null,\\\"quantity\\\":1000,\\\"unit\\\":\\\"units\\\",\\\"quantity_text\\\":\\\"1000 units\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Elementary School\\\",\\\"meta\\\":\\\"Mambaling Flyover, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-9M2PAG\\\",\\\"event\\\":{\\\"event_id\\\":\\\"EVT-20261213-PP4G2E\\\",\\\"name\\\":\\\"Typhoon Clara\\\",\\\"status\\\":\\\"active\\\"}},\\\"requested_by\\\":\\\"EPE-2026-JKSM7O\\\",\\\"requestor_name\\\":\\\"EPE-2026-JKSM7O\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":null,\\\"validation\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":null,\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\",\\\"tone\\\":\\\"blue\\\"},\\\"status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\"},\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 14, 2026 4:48 PM\\\",\\\"created_at\\\":\\\"Dec 13, 2026 2:01 AM\\\",\\\"updated_at\\\":\\\"Dec 14, 2026 4:48 PM\\\",\\\"created_time\\\":\\\"2:01 AM\\\",\\\"released_for_tracking_at\\\":null,\\\"tracking_reference\\\":null,\\\"validation_history\\\":[{\\\"validation_id\\\":13,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:48 PM\\\"}]}\"', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36 Edg/159.0.0.0', '2026-12-14 16:48:54'),
(22, 'USR-OPS-0001', 'operations_admin', 'resources_requests', 'forward', 'resource_requests', 'REQ-2026-01GSND', '\"{\\\"request_id\\\":\\\"REQ-2026-01GSND\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"resource_type_id\\\":1,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Food Packs / Relief Goods\\\",\\\"item_name\\\":null,\\\"quantity\\\":1000,\\\"unit\\\":\\\"units\\\",\\\"quantity_text\\\":\\\"1000 units\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Elementary School\\\",\\\"meta\\\":\\\"Mambaling Flyover, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-9M2PAG\\\",\\\"event\\\":{\\\"event_id\\\":\\\"EVT-20261213-PP4G2E\\\",\\\"name\\\":\\\"Typhoon Clara\\\",\\\"status\\\":\\\"active\\\"}},\\\"requested_by\\\":\\\"EPE-2026-JKSM7O\\\",\\\"requestor_name\\\":\\\"EPE-2026-JKSM7O\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":null,\\\"validation\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":null,\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\",\\\"tone\\\":\\\"blue\\\"},\\\"status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\"},\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 14, 2026 4:48 PM\\\",\\\"created_at\\\":\\\"Dec 13, 2026 2:01 AM\\\",\\\"updated_at\\\":\\\"Dec 14, 2026 4:48 PM\\\",\\\"created_time\\\":\\\"2:01 AM\\\",\\\"released_for_tracking_at\\\":null,\\\"tracking_reference\\\":null,\\\"validation_history\\\":[{\\\"validation_id\\\":13,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:48 PM\\\"}]}\"', '\"{\\\"request_id\\\":\\\"REQ-2026-01GSND\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"resource_type_id\\\":1,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Food Packs / Relief Goods\\\",\\\"item_name\\\":null,\\\"quantity\\\":1000,\\\"unit\\\":\\\"units\\\",\\\"quantity_text\\\":\\\"1000 units\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Elementary School\\\",\\\"meta\\\":\\\"Mambaling Flyover, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-9M2PAG\\\",\\\"event\\\":{\\\"event_id\\\":\\\"EVT-20261213-PP4G2E\\\",\\\"name\\\":\\\"Typhoon Clara\\\",\\\"status\\\":\\\"active\\\"}},\\\"requested_by\\\":\\\"EPE-2026-JKSM7O\\\",\\\"requestor_name\\\":\\\"EPE-2026-JKSM7O\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":null,\\\"validation\\\":{\\\"key\\\":\\\"forwarded\\\",\\\"label\\\":\\\"In Progress\\\",\\\"tone\\\":\\\"blue\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":\\\"TA-20261214-004\\\",\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\",\\\"tone\\\":\\\"blue\\\"},\\\"status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\"},\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 14, 2026 4:48 PM\\\",\\\"created_at\\\":\\\"Dec 13, 2026 2:01 AM\\\",\\\"updated_at\\\":\\\"Dec 14, 2026 4:48 PM\\\",\\\"created_time\\\":\\\"2:01 AM\\\",\\\"released_for_tracking_at\\\":\\\"Dec 14, 2026 4:48 PM\\\",\\\"tracking_reference\\\":\\\"TA-20261214-004\\\",\\\"validation_history\\\":[{\\\"validation_id\\\":14,\\\"validation_status\\\":{\\\"key\\\":\\\"forwarded\\\",\\\"label\\\":\\\"In Progress\\\",\\\"tone\\\":\\\"blue\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:48 PM\\\"},{\\\"validation_id\\\":13,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:48 PM\\\"}]}\"', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36 Edg/159.0.0.0', '2026-12-14 16:48:56'),
(23, 'USR-OPS-0001', 'operations_admin', 'resources_requests', 'validate', 'resource_requests', 'REQ-2026-Y4YTYU', '\"{\\\"request_id\\\":\\\"REQ-2026-Y4YTYU\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"resource_type_id\\\":13,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Relief Distribution Volunteers\\\",\\\"item_name\\\":null,\\\"quantity\\\":20,\\\"unit\\\":\\\"personnel\\\",\\\"quantity_text\\\":\\\"20 personnel\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling National High School\\\",\\\"meta\\\":\\\"Holy Child Dormitory, 235-F, Larima Way, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-ZMYOKS\\\",\\\"event\\\":{\\\"event_id\\\":\\\"EVT-20261213-PP4G2E\\\",\\\"name\\\":\\\"Typhoon Clara\\\",\\\"status\\\":\\\"active\\\"}},\\\"requested_by\\\":\\\"EPE-2026-PERS1\\\",\\\"requestor_name\\\":\\\"EPE-2026-PERS1\\\",\\\"handled_by\\\":null,\\\"description\\\":null,\\\"validation\\\":{\\\"key\\\":\\\"needs_validation\\\",\\\"label\\\":\\\"Pending\\\",\\\"tone\\\":\\\"amber\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Not forwarded\\\",\\\"tone\\\":\\\"gray\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":null,\\\"meta\\\":null},\\\"monitoring_status\\\":{\\\"key\\\":\\\"pending\\\",\\\"label\\\":\\\"Pending\\\",\\\"tone\\\":\\\"amber\\\"},\\\"status\\\":{\\\"key\\\":\\\"pending\\\",\\\"label\\\":\\\"Pending\\\"},\\\"validation_notes\\\":null,\\\"validated_by_user_id\\\":null,\\\"validated_at\\\":null,\\\"created_at\\\":\\\"Dec 13, 2026 1:59 AM\\\",\\\"updated_at\\\":\\\"Dec 13, 2026 1:59 AM\\\",\\\"created_time\\\":\\\"1:59 AM\\\",\\\"released_for_tracking_at\\\":null,\\\"tracking_reference\\\":null,\\\"validation_history\\\":[]}\"', '\"{\\\"request_id\\\":\\\"REQ-2026-Y4YTYU\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"resource_type_id\\\":13,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Relief Distribution Volunteers\\\",\\\"item_name\\\":null,\\\"quantity\\\":20,\\\"unit\\\":\\\"personnel\\\",\\\"quantity_text\\\":\\\"20 personnel\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling National High School\\\",\\\"meta\\\":\\\"Holy Child Dormitory, 235-F, Larima Way, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-ZMYOKS\\\",\\\"event\\\":{\\\"event_id\\\":\\\"EVT-20261213-PP4G2E\\\",\\\"name\\\":\\\"Typhoon Clara\\\",\\\"status\\\":\\\"active\\\"}},\\\"requested_by\\\":\\\"EPE-2026-PERS1\\\",\\\"requestor_name\\\":\\\"EPE-2026-PERS1\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":null,\\\"validation\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":null,\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\",\\\"tone\\\":\\\"blue\\\"},\\\"status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\"},\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 14, 2026 4:49 PM\\\",\\\"created_at\\\":\\\"Dec 13, 2026 1:59 AM\\\",\\\"updated_at\\\":\\\"Dec 14, 2026 4:49 PM\\\",\\\"created_time\\\":\\\"1:59 AM\\\",\\\"released_for_tracking_at\\\":null,\\\"tracking_reference\\\":null,\\\"validation_history\\\":[{\\\"validation_id\\\":15,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:49 PM\\\"}]}\"', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36 Edg/159.0.0.0', '2026-12-14 16:49:31'),
(24, 'USR-OPS-0001', 'operations_admin', 'resources_requests', 'forward', 'resource_requests', 'REQ-2026-Y4YTYU', '\"{\\\"request_id\\\":\\\"REQ-2026-Y4YTYU\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"resource_type_id\\\":13,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Relief Distribution Volunteers\\\",\\\"item_name\\\":null,\\\"quantity\\\":20,\\\"unit\\\":\\\"personnel\\\",\\\"quantity_text\\\":\\\"20 personnel\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling National High School\\\",\\\"meta\\\":\\\"Holy Child Dormitory, 235-F, Larima Way, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-ZMYOKS\\\",\\\"event\\\":{\\\"event_id\\\":\\\"EVT-20261213-PP4G2E\\\",\\\"name\\\":\\\"Typhoon Clara\\\",\\\"status\\\":\\\"active\\\"}},\\\"requested_by\\\":\\\"EPE-2026-PERS1\\\",\\\"requestor_name\\\":\\\"EPE-2026-PERS1\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":null,\\\"validation\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":null,\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\",\\\"tone\\\":\\\"blue\\\"},\\\"status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\"},\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 14, 2026 4:49 PM\\\",\\\"created_at\\\":\\\"Dec 13, 2026 1:59 AM\\\",\\\"updated_at\\\":\\\"Dec 14, 2026 4:49 PM\\\",\\\"created_time\\\":\\\"1:59 AM\\\",\\\"released_for_tracking_at\\\":null,\\\"tracking_reference\\\":null,\\\"validation_history\\\":[{\\\"validation_id\\\":15,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:49 PM\\\"}]}\"', '\"{\\\"request_id\\\":\\\"REQ-2026-Y4YTYU\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"personnel\\\",\\\"label\\\":\\\"Personnel\\\"},\\\"resource_type_id\\\":13,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Relief Distribution Volunteers\\\",\\\"item_name\\\":null,\\\"quantity\\\":20,\\\"unit\\\":\\\"personnel\\\",\\\"quantity_text\\\":\\\"20 personnel\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling National High School\\\",\\\"meta\\\":\\\"Holy Child Dormitory, 235-F, Larima Way, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-ZMYOKS\\\",\\\"event\\\":{\\\"event_id\\\":\\\"EVT-20261213-PP4G2E\\\",\\\"name\\\":\\\"Typhoon Clara\\\",\\\"status\\\":\\\"active\\\"}},\\\"requested_by\\\":\\\"EPE-2026-PERS1\\\",\\\"requestor_name\\\":\\\"EPE-2026-PERS1\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":null,\\\"validation\\\":{\\\"key\\\":\\\"forwarded\\\",\\\"label\\\":\\\"In Progress\\\",\\\"tone\\\":\\\"blue\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":\\\"TA-20261214-005\\\",\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\",\\\"tone\\\":\\\"blue\\\"},\\\"status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\"},\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 14, 2026 4:49 PM\\\",\\\"created_at\\\":\\\"Dec 13, 2026 1:59 AM\\\",\\\"updated_at\\\":\\\"Dec 14, 2026 4:49 PM\\\",\\\"created_time\\\":\\\"1:59 AM\\\",\\\"released_for_tracking_at\\\":\\\"Dec 14, 2026 4:49 PM\\\",\\\"tracking_reference\\\":\\\"TA-20261214-005\\\",\\\"validation_history\\\":[{\\\"validation_id\\\":16,\\\"validation_status\\\":{\\\"key\\\":\\\"forwarded\\\",\\\"label\\\":\\\"In Progress\\\",\\\"tone\\\":\\\"blue\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:49 PM\\\"},{\\\"validation_id\\\":15,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 4:49 PM\\\"}]}\"', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36 Edg/159.0.0.0', '2026-12-14 16:49:34'),
(25, 'USR-OPS-0001', 'operations_admin', 'resources_requests', 'validate', 'resource_requests', 'REQ-2026-PPJQ6U', '\"{\\\"request_id\\\":\\\"REQ-2026-PPJQ6U\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"other\\\",\\\"label\\\":\\\"Other\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"other\\\",\\\"label\\\":\\\"Other\\\"},\\\"resource_type_id\\\":16,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"pilot\\\",\\\"item_name\\\":\\\"pilot\\\",\\\"quantity\\\":1,\\\"unit\\\":\\\"units\\\",\\\"quantity_text\\\":\\\"1 units\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Elementary School\\\",\\\"meta\\\":\\\"Mambaling Flyover, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-9M2PAG\\\",\\\"event\\\":{\\\"event_id\\\":\\\"EVT-20261213-PP4G2E\\\",\\\"name\\\":\\\"Typhoon Clara\\\",\\\"status\\\":\\\"active\\\"}},\\\"requested_by\\\":\\\"EPE-2026-JKSM7O\\\",\\\"requestor_name\\\":\\\"EPE-2026-JKSM7O\\\",\\\"handled_by\\\":null,\\\"description\\\":null,\\\"validation\\\":{\\\"key\\\":\\\"needs_validation\\\",\\\"label\\\":\\\"Pending\\\",\\\"tone\\\":\\\"amber\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Not forwarded\\\",\\\"tone\\\":\\\"gray\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":null,\\\"meta\\\":null},\\\"monitoring_status\\\":{\\\"key\\\":\\\"pending\\\",\\\"label\\\":\\\"Pending\\\",\\\"tone\\\":\\\"amber\\\"},\\\"status\\\":{\\\"key\\\":\\\"pending\\\",\\\"label\\\":\\\"Pending\\\"},\\\"validation_notes\\\":null,\\\"validated_by_user_id\\\":null,\\\"validated_at\\\":null,\\\"created_at\\\":\\\"Dec 14, 2026 10:38 AM\\\",\\\"updated_at\\\":\\\"Dec 14, 2026 10:38 AM\\\",\\\"created_time\\\":\\\"10:38 AM\\\",\\\"released_for_tracking_at\\\":null,\\\"tracking_reference\\\":null,\\\"validation_history\\\":[]}\"', '\"{\\\"request_id\\\":\\\"REQ-2026-PPJQ6U\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"other\\\",\\\"label\\\":\\\"Other\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"other\\\",\\\"label\\\":\\\"Other\\\"},\\\"resource_type_id\\\":16,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"pilot\\\",\\\"item_name\\\":\\\"pilot\\\",\\\"quantity\\\":1,\\\"unit\\\":\\\"units\\\",\\\"quantity_text\\\":\\\"1 units\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Elementary School\\\",\\\"meta\\\":\\\"Mambaling Flyover, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-9M2PAG\\\",\\\"event\\\":{\\\"event_id\\\":\\\"EVT-20261213-PP4G2E\\\",\\\"name\\\":\\\"Typhoon Clara\\\",\\\"status\\\":\\\"active\\\"}},\\\"requested_by\\\":\\\"EPE-2026-JKSM7O\\\",\\\"requestor_name\\\":\\\"EPE-2026-JKSM7O\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":null,\\\"validation\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":null,\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\",\\\"tone\\\":\\\"blue\\\"},\\\"status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\"},\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 14, 2026 6:42 PM\\\",\\\"created_at\\\":\\\"Dec 14, 2026 10:38 AM\\\",\\\"updated_at\\\":\\\"Dec 14, 2026 6:42 PM\\\",\\\"created_time\\\":\\\"10:38 AM\\\",\\\"released_for_tracking_at\\\":null,\\\"tracking_reference\\\":null,\\\"validation_history\\\":[{\\\"validation_id\\\":17,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 6:42 PM\\\"}]}\"', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36 Edg/159.0.0.0', '2026-12-14 18:42:19'),
(26, 'USR-OPS-0001', 'operations_admin', 'resources_requests', 'forward', 'resource_requests', 'REQ-2026-PPJQ6U', '\"{\\\"request_id\\\":\\\"REQ-2026-PPJQ6U\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"other\\\",\\\"label\\\":\\\"Other\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"other\\\",\\\"label\\\":\\\"Other\\\"},\\\"resource_type_id\\\":16,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"pilot\\\",\\\"item_name\\\":\\\"pilot\\\",\\\"quantity\\\":1,\\\"unit\\\":\\\"units\\\",\\\"quantity_text\\\":\\\"1 units\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Elementary School\\\",\\\"meta\\\":\\\"Mambaling Flyover, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-9M2PAG\\\",\\\"event\\\":{\\\"event_id\\\":\\\"EVT-20261213-PP4G2E\\\",\\\"name\\\":\\\"Typhoon Clara\\\",\\\"status\\\":\\\"active\\\"}},\\\"requested_by\\\":\\\"EPE-2026-JKSM7O\\\",\\\"requestor_name\\\":\\\"EPE-2026-JKSM7O\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":null,\\\"validation\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":null,\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\",\\\"tone\\\":\\\"blue\\\"},\\\"status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\"},\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 14, 2026 6:42 PM\\\",\\\"created_at\\\":\\\"Dec 14, 2026 10:38 AM\\\",\\\"updated_at\\\":\\\"Dec 14, 2026 6:42 PM\\\",\\\"created_time\\\":\\\"10:38 AM\\\",\\\"released_for_tracking_at\\\":null,\\\"tracking_reference\\\":null,\\\"validation_history\\\":[{\\\"validation_id\\\":17,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 6:42 PM\\\"}]}\"', '\"{\\\"request_id\\\":\\\"REQ-2026-PPJQ6U\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"other\\\",\\\"label\\\":\\\"Other\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"other\\\",\\\"label\\\":\\\"Other\\\"},\\\"resource_type_id\\\":16,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"pilot\\\",\\\"item_name\\\":\\\"pilot\\\",\\\"quantity\\\":1,\\\"unit\\\":\\\"units\\\",\\\"quantity_text\\\":\\\"1 units\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Elementary School\\\",\\\"meta\\\":\\\"Mambaling Flyover, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-9M2PAG\\\",\\\"event\\\":{\\\"event_id\\\":\\\"EVT-20261213-PP4G2E\\\",\\\"name\\\":\\\"Typhoon Clara\\\",\\\"status\\\":\\\"active\\\"}},\\\"requested_by\\\":\\\"EPE-2026-JKSM7O\\\",\\\"requestor_name\\\":\\\"EPE-2026-JKSM7O\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":null,\\\"validation\\\":{\\\"key\\\":\\\"forwarded\\\",\\\"label\\\":\\\"In Progress\\\",\\\"tone\\\":\\\"blue\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":\\\"TA-20261214-006\\\",\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\",\\\"tone\\\":\\\"blue\\\"},\\\"status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\"},\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 14, 2026 6:42 PM\\\",\\\"created_at\\\":\\\"Dec 14, 2026 10:38 AM\\\",\\\"updated_at\\\":\\\"Dec 14, 2026 6:42 PM\\\",\\\"created_time\\\":\\\"10:38 AM\\\",\\\"released_for_tracking_at\\\":\\\"Dec 14, 2026 6:42 PM\\\",\\\"tracking_reference\\\":\\\"TA-20261214-006\\\",\\\"validation_history\\\":[{\\\"validation_id\\\":18,\\\"validation_status\\\":{\\\"key\\\":\\\"forwarded\\\",\\\"label\\\":\\\"In Progress\\\",\\\"tone\\\":\\\"blue\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 6:42 PM\\\"},{\\\"validation_id\\\":17,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 6:42 PM\\\"}]}\"', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36 Edg/159.0.0.0', '2026-12-14 18:42:20'),
(27, 'USR-OPS-0001', 'operations_admin', 'disaster_broadcasting', 'close_active_event', 'disaster_events', 'EVT-20261213-PP4G2E', '{\"ended_at\": null}', '{\"ended_at\": \"2026-12-14 18:46:33\", \"archive_note\": \"Closed active event \\\"Typhoon Clara\\\". Summary: 0/13 households reported; safe total 0; evacuated 0; unsafe 0; status logs 0; dispatch assignments 1; resource requests 0; weather snapshots 0; broadcasts 0; situation reports 0.\", \"closure_sitrep_id\": 2, \"closed_assignments\": 1, \"released_evacuation_centers\": 6}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36 Edg/159.0.0.0', '2026-12-14 18:46:33'),
(28, 'USR-OPS-0001', 'operations_admin', 'rescue_dispatch', 'create_dispatch', 'responder_assignments', '2', NULL, '\"{\\\"team_id\\\":2,\\\"sitio_id\\\":1,\\\"purok_id\\\":1,\\\"household_id\\\":null,\\\"assigned_area\\\":\\\"Purok 1, Camansi\\\",\\\"households_to_cover\\\":1,\\\"responder_count\\\":1,\\\"dispatch_type\\\":\\\"rescue\\\",\\\"priority_level\\\":\\\"high\\\",\\\"status\\\":\\\"dispatched\\\",\\\"dispatch_notes\\\":null,\\\"household_ids\\\":[\\\"HH-2026-0001\\\"],\\\"household_groups\\\":[[\\\"HH-2026-0001\\\"]],\\\"selected_responder_ids\\\":[2000006]}\"', '127.0.0.1', 'Symfony', '2026-12-14 18:55:47'),
(29, 'USR-OPS-0001', 'operations_admin', 'resources_requests', 'validate', 'resource_requests', 'REQ-2026-GHCD6X', '\"{\\\"request_id\\\":\\\"REQ-2026-GHCD6X\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"resource_type_id\\\":2,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Drinking Water\\\",\\\"item_name\\\":null,\\\"quantity\\\":100,\\\"unit\\\":\\\"units\\\",\\\"quantity_text\\\":\\\"100 units\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Elementary School\\\",\\\"meta\\\":\\\"Mambaling Flyover, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-9M2PAG\\\",\\\"event\\\":{\\\"event_id\\\":null,\\\"name\\\":null,\\\"status\\\":\\\"none\\\"}},\\\"requested_by\\\":\\\"EPE-2026-JKSM7O\\\",\\\"requestor_name\\\":\\\"EPE-2026-JKSM7O\\\",\\\"handled_by\\\":null,\\\"description\\\":\\\"Need drinking water 100 bottle ASAP\\\",\\\"validation\\\":{\\\"key\\\":\\\"needs_validation\\\",\\\"label\\\":\\\"Pending\\\",\\\"tone\\\":\\\"amber\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Not forwarded\\\",\\\"tone\\\":\\\"gray\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":null,\\\"meta\\\":null},\\\"monitoring_status\\\":{\\\"key\\\":\\\"pending\\\",\\\"label\\\":\\\"Pending\\\",\\\"tone\\\":\\\"amber\\\"},\\\"status\\\":{\\\"key\\\":\\\"pending\\\",\\\"label\\\":\\\"Pending\\\"},\\\"validation_notes\\\":null,\\\"validated_by_user_id\\\":null,\\\"validated_at\\\":null,\\\"created_at\\\":\\\"Dec 14, 2026 10:37 AM\\\",\\\"updated_at\\\":\\\"Dec 14, 2026 10:37 AM\\\",\\\"created_time\\\":\\\"10:37 AM\\\",\\\"released_for_tracking_at\\\":null,\\\"tracking_reference\\\":null,\\\"validation_history\\\":[]}\"', '\"{\\\"request_id\\\":\\\"REQ-2026-GHCD6X\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"resource_type_id\\\":2,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Drinking Water\\\",\\\"item_name\\\":null,\\\"quantity\\\":100,\\\"unit\\\":\\\"units\\\",\\\"quantity_text\\\":\\\"100 units\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Elementary School\\\",\\\"meta\\\":\\\"Mambaling Flyover, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-9M2PAG\\\",\\\"event\\\":{\\\"event_id\\\":null,\\\"name\\\":null,\\\"status\\\":\\\"none\\\"}},\\\"requested_by\\\":\\\"EPE-2026-JKSM7O\\\",\\\"requestor_name\\\":\\\"EPE-2026-JKSM7O\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":\\\"Need drinking water 100 bottle ASAP\\\",\\\"validation\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":null,\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\",\\\"tone\\\":\\\"blue\\\"},\\\"status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\"},\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 14, 2026 6:57 PM\\\",\\\"created_at\\\":\\\"Dec 14, 2026 10:37 AM\\\",\\\"updated_at\\\":\\\"Dec 14, 2026 6:57 PM\\\",\\\"created_time\\\":\\\"10:37 AM\\\",\\\"released_for_tracking_at\\\":null,\\\"tracking_reference\\\":null,\\\"validation_history\\\":[{\\\"validation_id\\\":19,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 6:57 PM\\\"}]}\"', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36 Edg/159.0.0.0', '2026-12-14 18:57:36'),
(30, 'USR-OPS-0001', 'operations_admin', 'resources_requests', 'forward', 'resource_requests', 'REQ-2026-GHCD6X', '\"{\\\"request_id\\\":\\\"REQ-2026-GHCD6X\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"resource_type_id\\\":2,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Drinking Water\\\",\\\"item_name\\\":null,\\\"quantity\\\":100,\\\"unit\\\":\\\"units\\\",\\\"quantity_text\\\":\\\"100 units\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Elementary School\\\",\\\"meta\\\":\\\"Mambaling Flyover, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-9M2PAG\\\",\\\"event\\\":{\\\"event_id\\\":null,\\\"name\\\":null,\\\"status\\\":\\\"none\\\"}},\\\"requested_by\\\":\\\"EPE-2026-JKSM7O\\\",\\\"requestor_name\\\":\\\"EPE-2026-JKSM7O\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":\\\"Need drinking water 100 bottle ASAP\\\",\\\"validation\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":null,\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\",\\\"tone\\\":\\\"blue\\\"},\\\"status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\"},\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 14, 2026 6:57 PM\\\",\\\"created_at\\\":\\\"Dec 14, 2026 10:37 AM\\\",\\\"updated_at\\\":\\\"Dec 14, 2026 6:57 PM\\\",\\\"created_time\\\":\\\"10:37 AM\\\",\\\"released_for_tracking_at\\\":null,\\\"tracking_reference\\\":null,\\\"validation_history\\\":[{\\\"validation_id\\\":19,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 6:57 PM\\\"}]}\"', '\"{\\\"request_id\\\":\\\"REQ-2026-GHCD6X\\\",\\\"request_source\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_system\\\":{\\\"key\\\":\\\"evatrack\\\",\\\"label\\\":\\\"EvaTrack\\\"},\\\"source_reference\\\":null,\\\"category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"request_category\\\":{\\\"key\\\":\\\"resource\\\",\\\"label\\\":\\\"Resource\\\"},\\\"resource_type_id\\\":2,\\\"destination\\\":null,\\\"need\\\":{\\\"type\\\":\\\"Drinking Water\\\",\\\"item_name\\\":null,\\\"quantity\\\":100,\\\"unit\\\":\\\"units\\\",\\\"quantity_text\\\":\\\"100 units\\\"},\\\"urgency\\\":{\\\"urgency_id\\\":null,\\\"key\\\":\\\"medium\\\",\\\"label\\\":\\\"Medium\\\"},\\\"area\\\":{\\\"label\\\":\\\"Mambaling Elementary School\\\",\\\"meta\\\":\\\"Mambaling Flyover, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines\\\",\\\"evacuation_center_id\\\":\\\"EC-2026-9M2PAG\\\",\\\"event\\\":{\\\"event_id\\\":null,\\\"name\\\":null,\\\"status\\\":\\\"none\\\"}},\\\"requested_by\\\":\\\"EPE-2026-JKSM7O\\\",\\\"requestor_name\\\":\\\"EPE-2026-JKSM7O\\\",\\\"handled_by\\\":\\\"USR-OPS-0001\\\",\\\"description\\\":\\\"Need drinking water 100 bottle ASAP\\\",\\\"validation\\\":{\\\"key\\\":\\\"forwarded\\\",\\\"label\\\":\\\"In Progress\\\",\\\"tone\\\":\\\"blue\\\"},\\\"handoff\\\":{\\\"label\\\":\\\"Ready\\\",\\\"tone\\\":\\\"green\\\",\\\"live_stage\\\":null,\\\"tracking_reference\\\":\\\"TA-20261214-007\\\",\\\"meta\\\":\\\"ready for TrackingAid\\\"},\\\"monitoring_status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\",\\\"tone\\\":\\\"blue\\\"},\\\"status\\\":{\\\"key\\\":\\\"acknowledged\\\",\\\"label\\\":\\\"Acknowledged\\\"},\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"validated_by_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validated_at\\\":\\\"Dec 14, 2026 6:57 PM\\\",\\\"created_at\\\":\\\"Dec 14, 2026 10:37 AM\\\",\\\"updated_at\\\":\\\"Dec 14, 2026 6:57 PM\\\",\\\"created_time\\\":\\\"10:37 AM\\\",\\\"released_for_tracking_at\\\":\\\"Dec 14, 2026 6:57 PM\\\",\\\"tracking_reference\\\":\\\"TA-20261214-007\\\",\\\"validation_history\\\":[{\\\"validation_id\\\":20,\\\"validation_status\\\":{\\\"key\\\":\\\"forwarded\\\",\\\"label\\\":\\\"In Progress\\\",\\\"tone\\\":\\\"blue\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 6:57 PM\\\"},{\\\"validation_id\\\":19,\\\"validation_status\\\":{\\\"key\\\":\\\"verified\\\",\\\"label\\\":\\\"Validated\\\",\\\"tone\\\":\\\"green\\\"},\\\"validator_user_id\\\":\\\"USR-OPS-0001\\\",\\\"validation_notes\\\":\\\"Acknowledged via Inspection Drawer\\\",\\\"missing_information\\\":null,\\\"duplicate_request_id\\\":null,\\\"validated_at\\\":\\\"Dec 14, 2026 6:57 PM\\\"}]}\"', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36 Edg/159.0.0.0', '2026-12-14 18:57:38'),
(31, 'USR-OPS-0001', 'operations_admin', 'situation_reporting', 'generate', 'situation_reports', '3', NULL, '\"{\\\"report_number\\\":\\\"SITREP-20261214-0007\\\",\\\"event_id\\\":\\\"EVT-20261214-3100\\\"}\"', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36 Edg/159.0.0.0', '2026-12-14 18:59:14'),
(32, '5b7814cc-7a81-4561-8e25-e8294e0b3144', 'household_resident', 'household_mobile', 'mobile_household_setup', 'households', 'HH-2026-0012', NULL, '{\"landmark\": null, \"latitude\": 10.28415782019869, \"longitude\": 123.88270072479088, \"accuracy_m\": null, \"house_number\": null, \"is_apartment\": false, \"address_label\": \"10.284157820199, 123.88270072479\"}', '127.0.0.1', 'okhttp/4.12.0', '2026-12-14 19:14:10'),
(33, '7bc4aa8e-ece6-437a-b7a8-6a225314c3bd', 'household_resident', 'household_mobile', 'mobile_household_setup', 'households', 'HH-2026-0002', NULL, '{\"landmark\": null, \"latitude\": 10.287452830226725, \"longitude\": 123.88087226837536, \"accuracy_m\": null, \"house_number\": null, \"is_apartment\": false, \"address_label\": \"10.287452830227, 123.88087226838\"}', '127.0.0.1', 'okhttp/4.12.0', '2026-12-14 19:20:31'),
(34, '7efeedca-d507-447a-9308-9ce69a8ba4c9', 'household_resident', 'household_mobile', 'mobile_member_status', 'household_status_logs', '9', NULL, '{\"notes\": null, \"latitude\": \"10.2947657\", \"longitude\": \"123.8961954\", \"member_id\": \"HM-0002-1\", \"status_key\": \"safe\", \"device_uuid\": \"hh-1797247603849-25b8682cfaf652\", \"member_name\": \"Gabriel Reyes\", \"safety_basis\": \"safe\", \"battery_level\": 91, \"location_label\": \"Device live location\", \"expected_event_id\": \"EVT-20261214-3100\", \"canonical_status_key\": \"safe\", \"selected_status_label\": \"Safe\"}', '127.0.0.1', 'okhttp/4.12.0', '2026-12-14 19:38:32'),
(35, '7efeedca-d507-447a-9308-9ce69a8ba4c9', 'household_resident', 'household_mobile', 'mobile_member_status', 'household_status_logs', '11', NULL, '{\"latitude\": \"10.2947709\", \"longitude\": \"123.8961962\", \"member_id\": \"HM-0002-2\", \"status_key\": \"evacuated\", \"device_uuid\": \"hh-1797247603849-25b8682cfaf652\", \"member_name\": \"Angela Reyes\", \"safety_basis\": \"safe\", \"battery_level\": 90, \"location_label\": \"Device live location\", \"expected_event_id\": \"EVT-20261214-3100\", \"canonical_status_key\": \"evacuated\", \"selected_status_label\": \"Evacuated\"}', '127.0.0.1', 'okhttp/4.12.0', '2026-12-14 19:38:48'),
(36, '7efeedca-d507-447a-9308-9ce69a8ba4c9', 'household_resident', 'household_mobile', 'mobile_member_status', 'household_status_logs', '13', NULL, '{\"latitude\": \"10.2947709\", \"longitude\": \"123.8961962\", \"member_id\": \"HM-0002-4\", \"status_key\": \"unsafe\", \"device_uuid\": \"hh-1797247603849-25b8682cfaf652\", \"member_name\": \"John Reyes\", \"safety_basis\": \"unsafe\", \"battery_level\": 90, \"location_label\": \"Device live location\", \"expected_event_id\": \"EVT-20261214-3100\", \"canonical_status_key\": \"unsafe\", \"selected_status_label\": \"Unsafe\"}', '127.0.0.1', 'okhttp/4.12.0', '2026-12-14 19:39:09'),
(37, '7efeedca-d507-447a-9308-9ce69a8ba4c9', 'household_resident', 'household_mobile', 'mobile_member_status', 'household_status_logs', '15', NULL, '{\"latitude\": \"10.2947709\", \"longitude\": \"123.8961962\", \"member_id\": \"HM-0002-4\", \"status_key\": \"safe\", \"device_uuid\": \"hh-1797247603849-25b8682cfaf652\", \"member_name\": \"John Reyes\", \"safety_basis\": \"safe\", \"battery_level\": 90, \"location_label\": \"Device live location\", \"expected_event_id\": \"EVT-20261214-3100\", \"canonical_status_key\": \"safe\", \"selected_status_label\": \"Safe\"}', '127.0.0.1', 'okhttp/4.12.0', '2026-12-14 19:41:04'),
(38, '7efeedca-d507-447a-9308-9ce69a8ba4c9', 'household_resident', 'household_mobile', 'mobile_member_status', 'household_status_logs', '17', NULL, '{\"latitude\": \"10.2947709\", \"longitude\": \"123.8961962\", \"member_id\": \"HM-0002-4\", \"status_key\": \"safe\", \"device_uuid\": \"hh-1797247603849-25b8682cfaf652\", \"member_name\": \"John Reyes\", \"safety_basis\": \"safe\", \"battery_level\": 90, \"location_label\": \"Device live location\", \"expected_event_id\": \"EVT-20261214-3100\", \"canonical_status_key\": \"safe\", \"selected_status_label\": \"Safe\"}', '127.0.0.1', 'okhttp/4.12.0', '2026-12-14 19:41:13'),
(39, 'USR-SRR-200000', 'tl', 'rescuer_mobile', 'mobile_resource_request', 'resource_requests', 'RR-2026-3G5OXN', NULL, '{\"unit\": \"Packs\", \"location\": \"Mambaling national High School\", \"quantity\": 4, \"item_name\": \"Band Aid\", \"description\": \"This is for demonstration\", \"urgency_key\": \"medium\", \"resource_type\": \"Medical Supplies\", \"request_category\": \"resource\"}', '127.0.0.1', 'okhttp/4.12.0', '2026-12-14 19:48:11'),
(40, 'USR-SRR-200000', 'tl', 'rescuer_mobile', 'mobile_resource_request', 'resource_requests', 'RR-2026-WNLHKD', NULL, '{\"unit\": \"Packs\", \"location\": \"Mambaling national high School\", \"quantity\": 4, \"item_name\": \"Band aid\", \"description\": \"This js for demo\", \"urgency_key\": \"medium\", \"resource_type\": \"Medical Supplies\", \"request_category\": \"resource\"}', '127.0.0.1', 'okhttp/4.12.0', '2026-12-14 19:50:07'),
(41, 'USR-OPS-0001', 'operations_admin', 'notifications', 'mark_read', 'notifications', 'hq-view', NULL, '{\"selected_ids\": [\"request-RR-2026-WNLHKD\", \"request-RR-2026-3G5OXN\", \"audit-28\", \"broadcast-4\", \"audit-12\", \"request-REQ-2026-Q3P0PN\", \"request-REQ-2026-XTDP4T\", \"request-REQ-2026-HBE4FA\", \"request-REQ-2026-AQLTBK\", \"request-REQ-2026-GL4OVD\", \"request-REQ-2026-2XEVTO\", \"request-REQ-2026-UBN1WW\", \"request-REQ-2026-AZVM2F\", \"request-REQ-2026-S1NC3I\", \"request-REQ-2026-MKX4PX\", \"request-REQ-2026-N6Y7RY\", \"broadcast-3\", \"request-REQ-2026-973U3S\", \"request-REQ-2026-ADP5QC\", \"request-REQ-2026-O97OD9\", \"broadcast-2\", \"broadcast-1\"]}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-14 19:52:42'),
(42, 'USR-SRR-200000', 'tl', 'rescuer_mobile', 'mobile_resource_request', 'resource_requests', 'RR-2026-XBZMC5', NULL, '{\"unit\": \"Bottle\", \"location\": \"Mambaling Health Center\", \"quantity\": 3, \"item_name\": \"Alcohol\", \"description\": \"Naay na samad\", \"urgency_key\": \"medium\", \"resource_type\": \"Medical Supplies\", \"request_category\": \"resource\"}', '127.0.0.1', 'okhttp/4.12.0', '2026-12-15 11:10:56'),
(43, 'USR-OPS-0001', 'operations_admin', 'rescuer_accounts', 'create_team', 'rescue_teams', '10', NULL, '{\"team_code\": \"BARAN\", \"team_name\": \"Barangay Peacekeeping Action Teams\", \"team_type\": \"Field Rescuers\", \"member_ids\": [], \"duty_status\": \"available\", \"assigned_purok_id\": null, \"leader_responder_id\": null}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-15 11:28:34'),
(44, 'USR-OPS-0001', 'operations_admin', 'rescuer_accounts', 'create', 'responders', '2000048', NULL, '{\"email\": null, \"title\": \"Team Member\", \"gender\": null, \"skills\": null, \"address\": null, \"role_id\": 14, \"team_id\": 10, \"password\": \"NNRH@2026!\", \"last_name\": \"villadolid\", \"team_code\": \"BARAN\", \"team_name\": \"Barangay Peacekeeping Action Teams\", \"team_type\": \"Field Rescuers\", \"account_id\": \"BDRRM-BARAN-11000\", \"blood_type\": \"Unknown\", \"first_name\": \"anna rhea\", \"duty_status\": \"available\", \"date_of_birth\": null, \"account_status\": \"active\", \"contact_number\": \"09089040941\", \"middle_initial\": null, \"responder_code\": null, \"training_notes\": null, \"equipment_notes\": null, \"emergency_contact_name\": null, \"certification_reference\": null, \"emergency_contact_number\": null}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-15 11:49:07');

-- ----------------------------------------------------------------------------
-- Table structure for `barangay_boundaries`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `barangay_boundaries`;
CREATE TABLE `barangay_boundaries` (
  `psgc_code` varchar(12) NOT NULL,
  `barangay_id` int DEFAULT NULL,
  `barangay_code` varchar(12) DEFAULT NULL,
  `barangay_name` varchar(100) NOT NULL,
  `city_name` varchar(100) NOT NULL,
  `geometry_json` longtext NOT NULL,
  `source_url` varchar(500) NOT NULL,
  `source_note` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`psgc_code`),
  KEY `barangay_boundaries_barangay_id_index` (`barangay_id`),
  KEY `barangay_boundaries_barangay_code_index` (`barangay_code`),
  CONSTRAINT `fk_barangay_boundaries_barangay` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`barangay_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `barangays`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `barangays`;
CREATE TABLE `barangays` (
  `barangay_id` int NOT NULL,
  `barangay_code` varchar(20) DEFAULT NULL,
  `barangay_name` varchar(100) DEFAULT NULL,
  `city_id` int NOT NULL,
  PRIMARY KEY (`barangay_id`),
  UNIQUE KEY `uk_barangays_code` (`barangay_code`),
  KEY `idx_barangays_city` (`city_id`),
  CONSTRAINT `fk_barangays_city` FOREIGN KEY (`city_id`) REFERENCES `cities` (`city_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `barangays` (1 rows)
INSERT INTO `barangays` (`barangay_id`, `barangay_code`, `barangay_name`, `city_id`) VALUES
(396, 'BRGY-MAMBALING', 'Mambaling', 17);

-- ----------------------------------------------------------------------------
-- Table structure for `cache`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `cache`;
CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- (Transient runtime data skipped for `cache`)

-- ----------------------------------------------------------------------------
-- Table structure for `cache_locks`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) DEFAULT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- (Transient runtime data skipped for `cache_locks`)

-- ----------------------------------------------------------------------------
-- Table structure for `cached_routes`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `cached_routes`;
CREATE TABLE `cached_routes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `team_id` int NOT NULL,
  `household_id` varchar(255) DEFAULT NULL,
  `evac_center_id` varchar(255) DEFAULT NULL,
  `target_key` varchar(300) NOT NULL,
  `profile` enum('auto','pedestrian') NOT NULL,
  `polyline6` longtext,
  `steps` json DEFAULT NULL,
  `distance_m` int unsigned DEFAULT NULL,
  `duration_s` int unsigned DEFAULT NULL,
  `status` enum('ready','failed') NOT NULL DEFAULT 'failed',
  `failure_reason` varchar(255) DEFAULT NULL,
  `computed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `cached_routes_team_target_profile_unique` (`team_id`,`target_key`,`profile`),
  KEY `cached_routes_household_id_foreign` (`household_id`),
  KEY `cached_routes_evac_center_id_foreign` (`evac_center_id`),
  KEY `cached_routes_team_status_profile_index` (`team_id`,`status`,`profile`),
  CONSTRAINT `cached_routes_evac_center_id_foreign` FOREIGN KEY (`evac_center_id`) REFERENCES `evacuation_centers` (`evacuation_center_id`) ON DELETE CASCADE,
  CONSTRAINT `cached_routes_household_id_foreign` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`) ON DELETE CASCADE,
  CONSTRAINT `cached_routes_team_id_foreign` FOREIGN KEY (`team_id`) REFERENCES `rescue_teams` (`team_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `cached_routes` (12 rows)
INSERT INTO `cached_routes` (`id`, `team_id`, `household_id`, `evac_center_id`, `target_key`, `profile`, `polyline6`, `steps`, `distance_m`, `duration_s`, `status`, `failure_reason`, `computed_at`, `created_at`, `updated_at`) VALUES
(1, 2, 'HH-2026-0001', NULL, 'household:HH-2026-0001', 'auto', NULL, NULL, NULL, NULL, 'failed', 'target_geotag_missing', '2026-12-15 10:44:47', '2026-12-15 10:43:50', '2026-12-15 10:44:49'),
(2, 2, 'HH-2026-0001', NULL, 'household:HH-2026-0001', 'pedestrian', NULL, NULL, NULL, NULL, 'failed', 'target_geotag_missing', '2026-12-15 10:44:52', '2026-12-15 10:43:54', '2026-12-15 10:44:52'),
(3, 10, NULL, 'EC-2026-9M2PAG', 'evac_center:EC-2026-9M2PAG', 'auto', NULL, NULL, NULL, NULL, 'failed', 'valhalla_error', '2026-12-15 11:28:39', '2026-12-15 11:28:39', '2026-12-15 11:28:39'),
(4, 10, NULL, 'EC-2026-9M2PAG', 'evac_center:EC-2026-9M2PAG', 'pedestrian', NULL, NULL, NULL, NULL, 'failed', 'valhalla_error', '2026-12-15 11:28:41', '2026-12-15 11:28:41', '2026-12-15 11:28:41'),
(5, 10, NULL, 'EC-2026-BDAARS', 'evac_center:EC-2026-BDAARS', 'auto', NULL, NULL, NULL, NULL, 'failed', 'valhalla_error', '2026-12-15 11:28:43', '2026-12-15 11:28:43', '2026-12-15 11:28:43'),
(6, 10, NULL, 'EC-2026-BDAARS', 'evac_center:EC-2026-BDAARS', 'pedestrian', NULL, NULL, NULL, NULL, 'failed', 'valhalla_error', '2026-12-15 11:28:45', '2026-12-15 11:28:45', '2026-12-15 11:28:45'),
(7, 10, NULL, 'EC-2026-G7LY71', 'evac_center:EC-2026-G7LY71', 'auto', NULL, NULL, NULL, NULL, 'failed', 'valhalla_error', '2026-12-15 11:28:47', '2026-12-15 11:28:47', '2026-12-15 11:28:47'),
(8, 10, NULL, 'EC-2026-G7LY71', 'evac_center:EC-2026-G7LY71', 'pedestrian', NULL, NULL, NULL, NULL, 'failed', 'valhalla_error', '2026-12-15 11:28:50', '2026-12-15 11:28:50', '2026-12-15 11:28:50'),
(9, 10, NULL, 'EC-2026-KOR6F7', 'evac_center:EC-2026-KOR6F7', 'auto', NULL, NULL, NULL, NULL, 'failed', 'valhalla_error', '2026-12-15 11:28:52', '2026-12-15 11:28:52', '2026-12-15 11:28:52'),
(10, 10, NULL, 'EC-2026-KOR6F7', 'evac_center:EC-2026-KOR6F7', 'pedestrian', NULL, NULL, NULL, NULL, 'failed', 'valhalla_error', '2026-12-15 11:28:54', '2026-12-15 11:28:54', '2026-12-15 11:28:54'),
(11, 10, NULL, 'EC-2026-PR7R7V', 'evac_center:EC-2026-PR7R7V', 'auto', NULL, NULL, NULL, NULL, 'failed', 'valhalla_error', '2026-12-15 11:28:56', '2026-12-15 11:28:56', '2026-12-15 11:28:56'),
(12, 10, NULL, 'EC-2026-PR7R7V', 'evac_center:EC-2026-PR7R7V', 'pedestrian', NULL, NULL, NULL, NULL, 'failed', 'valhalla_error', '2026-12-15 11:28:58', '2026-12-15 11:28:58', '2026-12-15 11:28:58');

-- ----------------------------------------------------------------------------
-- Table structure for `center_issue_categories`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `center_issue_categories`;
CREATE TABLE `center_issue_categories` (
  `category_id` int NOT NULL,
  `category_key` varchar(50) NOT NULL,
  `category_label` varchar(100) NOT NULL,
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `uk_center_issue_categories_key` (`category_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `center_issue_categories` (5 rows)
INSERT INTO `center_issue_categories` (`category_id`, `category_key`, `category_label`) VALUES
(1, 'incident', 'Incident'),
(2, 'facility_issue', 'Facility Issue'),
(3, 'health_issue', 'Health Issue'),
(4, 'safety_issue', 'Safety Issue'),
(5, 'other', 'Other');

-- ----------------------------------------------------------------------------
-- Table structure for `center_issue_report_comments`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `center_issue_report_comments`;
CREATE TABLE `center_issue_report_comments` (
  `comment_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `report_id` varchar(255) NOT NULL,
  `user_id` varchar(255) NOT NULL,
  `body` text NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`comment_id`),
  KEY `idx_circ_report_created` (`report_id`,`created_at`),
  KEY `idx_circ_user` (`user_id`),
  KEY `idx_circ_deleted` (`deleted_at`),
  CONSTRAINT `fk_circ_report` FOREIGN KEY (`report_id`) REFERENCES `center_issue_reports` (`report_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_circ_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `center_issue_report_comments` (2 rows)
INSERT INTO `center_issue_report_comments` (`comment_id`, `report_id`, `user_id`, `body`, `deleted_at`) VALUES
(1, 'CIR-2026-ZF2FAY', 'EPE-2026-JKSM7O', '@Clark Hatake I have reported a new issue', NULL),
(2, 'CIR-2026-APNNZC', 'EPE-2026-JKSM7O', '@Clark Hatake cr si damage', NULL);

-- ----------------------------------------------------------------------------
-- Table structure for `center_issue_report_statuses`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `center_issue_report_statuses`;
CREATE TABLE `center_issue_report_statuses` (
  `status_id` int NOT NULL,
  `status_key` varchar(50) NOT NULL,
  `status_label` varchar(100) NOT NULL,
  PRIMARY KEY (`status_id`),
  UNIQUE KEY `uk_center_issue_report_statuses_key` (`status_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `center_issue_report_statuses` (4 rows)
INSERT INTO `center_issue_report_statuses` (`status_id`, `status_key`, `status_label`) VALUES
(1, 'open', 'Open'),
(2, 'in_progress', 'In Progress'),
(3, 'resolved', 'Resolved'),
(4, 'closed', 'Closed');

-- ----------------------------------------------------------------------------
-- Table structure for `center_issue_reports`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `center_issue_reports`;
CREATE TABLE `center_issue_reports` (
  `report_id` varchar(255) NOT NULL,
  `evacuation_center_id` varchar(255) DEFAULT NULL,
  `reported_by` varchar(255) DEFAULT NULL,
  `handled_by` varchar(255) DEFAULT NULL,
  `category_id` int NOT NULL,
  `title` varchar(150) NOT NULL,
  `description` text,
  `status_id` int DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `attachment_path` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`report_id`),
  KEY `idx_cir_status_created` (`status_id`,`created_at`),
  KEY `idx_cir_center_status` (`evacuation_center_id`,`status_id`),
  KEY `idx_cir_category` (`category_id`),
  KEY `idx_cir_reported_by` (`reported_by`),
  KEY `idx_cir_handled_by` (`handled_by`),
  CONSTRAINT `fk_cir_category` FOREIGN KEY (`category_id`) REFERENCES `center_issue_categories` (`category_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_cir_center` FOREIGN KEY (`evacuation_center_id`) REFERENCES `evacuation_centers` (`evacuation_center_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_cir_handled_by` FOREIGN KEY (`handled_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_cir_reported_by` FOREIGN KEY (`reported_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_cir_status` FOREIGN KEY (`status_id`) REFERENCES `center_issue_report_statuses` (`status_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `center_issue_reports` (18 rows)
INSERT INTO `center_issue_reports` (`report_id`, `evacuation_center_id`, `reported_by`, `handled_by`, `category_id`, `title`, `description`, `status_id`, `created_at`, `updated_at`, `attachment_path`) VALUES
('CIR-2026-1NRG5B', 'EC-2026-9M2PAG', 'EPE-2026-JKSM7O', 'EAD-2026-ADMIN1', 3, 'High Fever', 'Evacuees has a high fever need immediate assistance.', 4, '2026-11-08 03:01:55', '2026-11-09 15:03:47', NULL),
('CIR-2026-47LE8L', 'EC-2026-BDAARS', 'EAD-2026-ADMIN1', 'EAD-2026-ADMIN1', 2, 'Pipe leakage', 'Need to fix asap', 4, '2026-11-08 03:04:05', '2026-11-09 15:03:38', NULL),
('CIR-2026-7C0L4T', 'EC-2026-KOR6F7', 'EPE-2026-A7ZGO8', 'EAD-2026-ADMIN1', 1, 'Fire or Smoke Incident', 'Small electrical sparks, unattended cooking smoke, or fire alarm triggers.', 4, '2026-11-11 08:26:29', '2026-12-13 02:33:29', NULL),
('CIR-2026-APNNZC', 'EC-2026-9M2PAG', 'EPE-2026-JKSM7O', NULL, 2, 'Damage Cr', 'Cr is damage', 1, '2026-12-14 12:06:49', '2026-12-14 12:06:49', NULL),
('CIR-2026-GXYFDU', 'EC-2026-KOR6F7', 'EPE-2026-A7ZGO8', 'EAD-2026-ADMIN1', 4, 'Exposed or Dangling Electrical Wires', 'Live or frayed wiring near damp areas or sleeping quarters.', 3, '2026-11-11 08:19:01', '2026-12-13 01:52:45', 'center_issues/JoetZPKferOvYwieDEpAiOyuhfdGEFTLsV1UFrZW.jpg'),
('CIR-2026-IRKQIZ', 'EC-2026-KOR6F7', 'EPE-2026-A7ZGO8', 'EAD-2026-ADMIN1', 2, 'Clogged Drains & Toilets:', 'The toilet wont flash', 3, '2026-11-11 07:34:14', '2026-12-13 08:14:19', NULL),
('CIR-2026-LSQA0Y', 'EC-2026-BDAARS', 'EAD-2026-ADMIN1', 'EAD-2026-ADMIN1', 3, 'Acute respiratory infections', 'Acute respiratory infections (ARIs) spread quickly in evacuation centers due to crowding, shared spaces, and limited ventilation or sanitation, making early screening, masks, and hand hygiene essential.', 3, '2026-12-13 08:05:53', '2026-12-13 08:14:16', NULL),
('CIR-2026-MRS2QY', 'EC-2026-9M2PAG', 'EPE-2026-JKSM7O', 'EAD-2026-ADMIN1', 2, 'Damage CR', NULL, 3, '2026-11-10 04:11:52', '2026-12-13 07:55:39', NULL),
('CIR-2026-OO72GP', 'EC-2026-9M2PAG', 'EAD-2026-ADMIN1', 'EAD-2026-ADMIN1', 2, 'Water supply interruptions', 'Water supply interruptions in evacuation centers usually happen when a sudden surge of evacuees overwhelms local water systems, power outages stop water pumps, or disasters damage pipelines and supply lines.', 3, '2026-12-13 08:03:58', '2026-12-13 08:14:17', '[\"center_issues\\/r7Srz81VpOMbKMDYl3D6shxvdgEhCoSB9pgEXl3h.jpg\"]'),
('CIR-2026-P7PKBA', 'EC-2026-BDAARS', 'EAD-2026-ADMIN1', 'EAD-2026-ADMIN1', 2, 'Water supply cutoffs', 'Water supply cutoffs in evacuation centers happen when disasters damage main utility pipelines, knock out power to water pumps, or when sudden overcrowding overwhelms a facility\'s existing plumbing and storage capacity.', 2, '2026-12-13 08:20:32', '2026-12-14 10:35:56', '[\"center_issues\\/Tt4ZODcFygoDP8j6kjwunGMD8qqaxAC114jCSQwV.jpg\"]'),
('CIR-2026-P8RTHD', 'EC-2026-KOR6F7', 'EPE-2026-A7ZGO8', 'EAD-2026-ADMIN1', 2, 'Low or No Water Pressure:', 'Dry faucets, empty overhead water tanks, or broken water pumps disrupting hygiene and cooking.', 3, '2026-11-11 07:35:51', '2026-11-11 08:00:36', NULL),
('CIR-2026-QDETHG', 'EC-2026-G7LY71', 'EAD-2026-ADMIN1', 'EAD-2026-ADMIN1', 2, 'Damage ceiling', NULL, 3, '2026-12-13 08:06:42', '2026-12-13 08:06:48', NULL),
('CIR-2026-T0XPKM', 'EC-2026-9M2PAG', 'EAD-2026-ADMIN1', 'EAD-2026-ADMIN1', 4, 'Overcrowding and poor ventilation', 'Overcrowding and poor ventilation in evacuation centers significantly increase the risk of respiratory disease outbreaks, heat-related illnesses, and physical safety hazards.', 3, '2026-12-13 08:00:10', '2026-12-13 08:11:09', '[\"center_issues\\/bfdEbqrwSYTlkELeo84v2v9EWSzumiCrqnthjaaK.jpg\"]'),
('CIR-2026-TAZYJS', 'EC-2026-9M2PAG', 'EAD-2026-ADMIN1', 'EAD-2026-ADMIN1', 2, 'Power Shortage', NULL, 3, '2026-12-13 08:20:50', '2026-12-14 10:36:07', NULL),
('CIR-2026-TISQMG', 'EC-2026-KOR6F7', 'EPE-2026-A7ZGO8', 'EAD-2026-ADMIN1', 4, 'Slippery or Flooded Floors', 'Pooled water from rain or leaks creating a slip-and-fall hazard.', 4, '2026-11-11 08:21:16', '2026-12-12 04:51:20', NULL),
('CIR-2026-WAYEPK', 'EC-2026-KOR6F7', 'EPE-2026-A7ZGO8', 'EAD-2026-ADMIN1', 4, 'Exposed or Dangling Electrical Wires', 'Live or frayed wiring near damp areas or sleeping quarters.', 4, '2026-11-11 08:13:37', '2026-11-12 12:29:28', NULL),
('CIR-2026-WRHP6Y', 'EC-2026-KOR6F7', 'EPE-2026-A7ZGO8', 'EAD-2026-ADMIN1', 2, 'Power Outage / Tripped Breaker', 'Loss of electricity in specific rooms', 3, '2026-11-11 07:36:47', '2026-12-13 07:55:53', NULL),
('CIR-2026-ZF2FAY', 'EC-2026-9M2PAG', 'EPE-2026-JKSM7O', 'EAD-2026-ADMIN1', 2, 'Water Pipe Leakage', NULL, 4, '2026-12-14 10:28:32', '2026-12-14 10:35:29', NULL);

-- ----------------------------------------------------------------------------
-- Table structure for `center_personnel_assignments`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `center_personnel_assignments`;
CREATE TABLE `center_personnel_assignments` (
  `assignment_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` varchar(255) NOT NULL,
  `evacuation_center_id` varchar(255) NOT NULL,
  `assigned_by` varchar(255) DEFAULT NULL,
  `event_id` varchar(255) DEFAULT NULL,
  `status` enum('active','completed','transferred') NOT NULL DEFAULT 'active',
  `assigned_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `relieved_at` timestamp NULL DEFAULT NULL,
  `remarks` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`assignment_id`),
  KEY `idx_cpa_user_status` (`user_id`,`status`),
  KEY `idx_cpa_center_status` (`evacuation_center_id`,`status`),
  KEY `idx_cpa_assigned_at` (`assigned_at`),
  KEY `fk_cpa_assigned_by` (`assigned_by`),
  KEY `fk_cpa_event` (`event_id`),
  CONSTRAINT `fk_cpa_assigned_by` FOREIGN KEY (`assigned_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL,
  CONSTRAINT `fk_cpa_center` FOREIGN KEY (`evacuation_center_id`) REFERENCES `evacuation_centers` (`evacuation_center_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_cpa_event` FOREIGN KEY (`event_id`) REFERENCES `disaster_events` (`event_id`) ON DELETE SET NULL,
  CONSTRAINT `fk_cpa_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `center_personnel_assignments` (15 rows)
INSERT INTO `center_personnel_assignments` (`assignment_id`, `user_id`, `evacuation_center_id`, `assigned_by`, `event_id`, `status`, `relieved_at`, `remarks`) VALUES
(1, 'EPE-2026-JKSM7O', 'EC-2026-9M2PAG', NULL, NULL, 'transferred', '2026-11-12 09:44:25', 'Transferred to center EC-2026-BDAARS (Mambaling Barangay Gymnasium / Covered Court) by EAD-2026-ADMIN1'),
(2, 'EPE-2026-UQBFZH', 'EC-2026-BDAARS', NULL, NULL, 'active', NULL, NULL),
(3, 'EPE-2026-A7ZGO8', 'EC-2026-KOR6F7', NULL, NULL, 'completed', '2026-11-29 15:36:48', 'Reconciled archived account before dropping users.assigned_center_id'),
(4, 'EPE-2026-JICFBC', 'EC-2026-KOR6F7', NULL, NULL, 'active', NULL, NULL),
(5, 'EPE-2026-PZYGCS', 'EC-2026-KOR6F7', NULL, NULL, 'active', NULL, NULL),
(9, 'EPE-2026-PERS1', 'EC-2026-ZMYOKS', NULL, NULL, 'active', NULL, NULL),
(10, 'EPE-2026-2FTUEZ', 'EC-2026-G7LY71', 'SUP-2026-SUPER1', 'EVT-20261108-72RHI3', 'active', NULL, NULL),
(11, 'EPE-2026-9REYER', 'EC-2026-BDAARS', 'SUP-2026-SUPER1', 'EVT-20261108-72RHI3', 'transferred', '2026-11-12 12:05:07', 'Transferred to center EC-2026-D4HPCS (Gymnasium) by EAD-2026-ADMIN1'),
(12, 'EPE-2026-O6OUOD', 'EC-2026-ZMYOKS', 'SUP-2026-SUPER1', 'EVT-20261108-72RHI3', 'transferred', '2026-12-11 16:43:49', 'Reconciled drift with users.assigned_center_id (EC-2026-9M2PAG)'),
(13, 'EPE-2026-JKSM7O', 'EC-2026-BDAARS', 'EAD-2026-ADMIN1', 'EVT-20261108-72RHI3', 'transferred', '2026-11-12 12:05:21', 'Transferred to center EC-2026-9M2PAG (Mambaling Elementary School) by EAD-2026-ADMIN1'),
(14, 'EPE-2026-9REYER', 'EC-2026-D4HPCS', 'EAD-2026-ADMIN1', 'EVT-20261108-9791', 'transferred', '2026-11-29 15:32:18', 'Transferred to center EC-2026-9M2PAG (Mambaling Elementary School) by EAD-2026-ADMIN1'),
(15, 'EPE-2026-JKSM7O', 'EC-2026-9M2PAG', 'EAD-2026-ADMIN1', 'EVT-20261108-72RHI3', 'active', NULL, NULL),
(16, 'EPE-2026-9REYER', 'EC-2026-9M2PAG', 'EAD-2026-ADMIN1', 'EVT-20261108-72RHI3', 'transferred', '2026-11-29 15:32:39', 'Transferred to center EC-2026-BDAARS (Mambaling Barangay Gymnasium / Covered Court) by EAD-2026-ADMIN1'),
(17, 'EPE-2026-9REYER', 'EC-2026-BDAARS', 'EAD-2026-ADMIN1', 'EVT-20261108-72RHI3', 'completed', '2026-11-29 15:36:15', 'Reconciled archived account before dropping users.assigned_center_id'),
(18, 'EPE-2026-O6OUOD', 'EC-2026-9M2PAG', NULL, NULL, 'active', NULL, 'Synced from users.assigned_center_id before SSOT cutover');

-- ----------------------------------------------------------------------------
-- Table structure for `cities`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `cities`;
CREATE TABLE `cities` (
  `city_id` int NOT NULL,
  `city_code` varchar(20) DEFAULT NULL,
  `city_name` varchar(100) DEFAULT NULL,
  `province_id` int NOT NULL,
  PRIMARY KEY (`city_id`),
  UNIQUE KEY `uk_cities_code` (`city_code`),
  KEY `idx_cities_province` (`province_id`),
  CONSTRAINT `fk_cities_province` FOREIGN KEY (`province_id`) REFERENCES `provinces` (`province_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `cities` (1 rows)
INSERT INTO `cities` (`city_id`, `city_code`, `city_name`, `province_id`) VALUES
(17, 'CITY-CEBU-CITY', 'Cebu City', 1);

-- ----------------------------------------------------------------------------
-- Table structure for `civil_statuses`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `civil_statuses`;
CREATE TABLE `civil_statuses` (
  `status_id` int NOT NULL AUTO_INCREMENT,
  `status_key` varchar(20) NOT NULL,
  `status_label` varchar(100) NOT NULL,
  PRIMARY KEY (`status_id`),
  UNIQUE KEY `uk_status_key` (`status_key`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `civil_statuses` (6 rows)
INSERT INTO `civil_statuses` (`status_id`, `status_key`, `status_label`) VALUES
(1, 'single', 'Single'),
(2, 'married', 'Married'),
(3, 'widowed', 'Widowed'),
(4, 'separated', 'Separated'),
(5, 'divorced', 'Divorced'),
(6, 'annulled', 'Annulled');

-- ----------------------------------------------------------------------------
-- Table structure for `csv_uploads`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `csv_uploads`;
CREATE TABLE `csv_uploads` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `data_source_id` bigint NOT NULL,
  `file_name` varchar(255) DEFAULT NULL,
  `total_records` int DEFAULT NULL,
  `successful_records` int DEFAULT NULL,
  `failed_records` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_csv_uploads_source` (`data_source_id`),
  CONSTRAINT `fk_csv_uploads_source` FOREIGN KEY (`data_source_id`) REFERENCES `data_sources` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `csv_uploads` (3 rows)
INSERT INTO `csv_uploads` (`id`, `data_source_id`, `file_name`, `total_records`, `successful_records`, `failed_records`, `created_at`, `updated_at`) VALUES
(1, 5, 'phpFA43.tmp', 28, 27, 1, '2026-12-14 09:50:08', '2026-12-14 09:50:12'),
(2, 6, 'php3BFE.tmp', 28, 0, 28, '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(3, 7, 'php67D5.tmp', 28, 0, 28, '2026-12-14 12:02:46', '2026-12-14 12:02:46');

-- ----------------------------------------------------------------------------
-- Table structure for `data_sources`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `data_sources`;
CREATE TABLE `data_sources` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `type` varchar(20) DEFAULT NULL,
  `uploaded_by` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_data_sources_uploaded_by` (`uploaded_by`),
  CONSTRAINT `fk_data_sources_user` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `data_sources` (7 rows)
INSERT INTO `data_sources` (`id`, `type`, `uploaded_by`, `created_at`, `updated_at`) VALUES
(1, 'csv', 'SUP-2026-SUPER1', '2026-10-31 10:46:26', '2026-10-31 10:46:26'),
(2, 'csv', 'SUP-2026-SUPER1', '2026-10-31 10:49:38', '2026-10-31 10:49:38'),
(3, 'csv', 'SUP-2026-SUPER1', '2026-12-14 08:29:22', '2026-12-14 08:29:22'),
(4, 'csv', 'SUP-2026-SUPER1', '2026-12-14 08:32:45', '2026-12-14 08:32:45'),
(5, 'csv', 'SUP-2026-SUPER1', '2026-12-14 09:50:08', '2026-12-14 09:50:08'),
(6, 'csv', 'SUP-2026-SUPER1', '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(7, 'csv', 'SUP-2026-SUPER1', '2026-12-14 12:02:46', '2026-12-14 12:02:46');

-- ----------------------------------------------------------------------------
-- Table structure for `device_tokens`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `device_tokens`;
CREATE TABLE `device_tokens` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `device_uuid` varchar(150) DEFAULT NULL,
  `household_id` varchar(255) DEFAULT NULL,
  `member_id` varchar(255) DEFAULT NULL,
  `device_name` varchar(100) DEFAULT NULL,
  `platform` varchar(30) DEFAULT NULL,
  `app_role` varchar(30) DEFAULT NULL,
  `push_provider` varchar(50) DEFAULT NULL,
  `player_id` varchar(255) DEFAULT NULL,
  `battery_level` int DEFAULT NULL,
  `signal_strength` int DEFAULT NULL,
  `location_permission_status` varchar(30) NOT NULL DEFAULT 'unknown',
  `notification_permission_status` varchar(30) NOT NULL DEFAULT 'unknown',
  `last_latitude` decimal(10,7) DEFAULT NULL,
  `last_longitude` decimal(10,7) DEFAULT NULL,
  `last_location_label` varchar(255) DEFAULT NULL,
  `last_location_accuracy_m` decimal(8,2) DEFAULT NULL,
  `last_location_at` datetime DEFAULT NULL,
  `last_seen_at` datetime DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `logged_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `user_id` varchar(255) DEFAULT NULL,
  `team_id` int DEFAULT NULL,
  `last_sync_at` timestamp NULL DEFAULT NULL,
  `selection_token_id` bigint unsigned DEFAULT NULL,
  `owner_selected_at` timestamp NULL DEFAULT NULL,
  `push_token` varchar(255) DEFAULT NULL,
  `one_signal_user_id` varchar(255) DEFAULT NULL,
  `responder_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `resq_device_uuid_lookup` (`device_uuid`),
  KEY `resq_household_device_lookup` (`household_id`,`device_uuid`),
  KEY `resq_team_user_lookup` (`team_id`,`user_id`),
  KEY `idx_device_tokens_member` (`member_id`),
  KEY `idx_device_tokens_user` (`user_id`),
  KEY `idx_device_tokens_responder` (`responder_id`),
  KEY `resq_7e18a8a3a40fd914_fk` (`selection_token_id`),
  CONSTRAINT `fk_device_tokens_household` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_device_tokens_member` FOREIGN KEY (`member_id`) REFERENCES `household_members` (`member_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_device_tokens_responder` FOREIGN KEY (`responder_id`) REFERENCES `responders` (`responder_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_device_tokens_team` FOREIGN KEY (`team_id`) REFERENCES `rescue_teams` (`team_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_device_tokens_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `resq_7e18a8a3a40fd914_fk` FOREIGN KEY (`selection_token_id`) REFERENCES `personal_access_tokens` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `device_tokens` (11 rows)
INSERT INTO `device_tokens` (`id`, `device_uuid`, `household_id`, `member_id`, `device_name`, `platform`, `app_role`, `push_provider`, `player_id`, `battery_level`, `signal_strength`, `location_permission_status`, `notification_permission_status`, `last_latitude`, `last_longitude`, `last_location_label`, `last_location_accuracy_m`, `last_location_at`, `last_seen_at`, `is_active`, `logged_at`, `created_at`, `updated_at`, `user_id`, `team_id`, `last_sync_at`, `selection_token_id`, `owner_selected_at`, `push_token`, `one_signal_user_id`, `responder_id`) VALUES
(1, 'rescuer-1793723756986-655506480d0b5c', NULL, NULL, 'Rescuer mobile', 'android', 'rescuer_mobile', 'onesignal', 'fd9a9af6-7d3b-47be-95e1-c318b459f6d8', 0, 0, 'unknown', 'granted', NULL, NULL, NULL, NULL, NULL, '2026-11-07 14:39:37', 1, '2026-11-07 14:39:37', '2026-11-07 14:20:14', '2026-11-07 14:39:37', 'USR-SRR-200000', 1, NULL, NULL, NULL, 'ce9lfJ1TS-iSfjqhnUHKBa:APA91bG4p77ez-QN2Mm3g0DFQepiAdlvecYkwZAeHK18Y2e9w0v4bx61_AgSRuEhhzqAs68rOpSqF3WF3m4LfgQz2hZCx2dcTaN3VZK9lAA4FbsNiTdyGWQ', '61ae232f-dfd2-4cfb-a830-93c4552899c6', 2000000),
(2, 'rescuer-1794033651367-eda6f030a73718', NULL, NULL, 'Household mobile', 'android', 'rescuer_mobile', 'onesignal', '9e9dfb59-b733-4b9b-be96-b54216023e27', 0, 0, 'unknown', 'granted', NULL, NULL, NULL, NULL, NULL, '2026-11-07 14:43:22', 1, '2026-11-07 14:43:22', '2026-11-07 14:40:55', '2026-11-07 14:43:22', 'USR-SRR-200001', 1, NULL, NULL, NULL, 'djjVzK1CRUKN3ll_XMj9-W:APA91bGq2jL50PYiGBNcITWnbL-0N8Z3IY2YZhOc846fa-hNv-sSgUN1SKn8F9gubc3HhMHxHVuHAKkWdm16h-3fzdJ0u2BKOGkOTOgwLsC1ygHYjjsgFnA', '5a6e5925-b61a-447b-9e8d-afc7539d028e', 2000001),
(7, 'rescuer-1794128400779-753cd0c14451b8', NULL, NULL, 'Rescuer mobile', 'android', 'rescuer_mobile', 'onesignal', 'e613c297-2e91-40d9-81df-2dab5c4df854', 100, 0, 'unknown', 'granted', NULL, NULL, NULL, NULL, NULL, '2026-11-08 17:00:32', 0, '2026-11-08 17:00:32', '2026-11-08 17:00:05', '2026-11-08 17:00:32', 'USR-ECM-200000', 3, NULL, NULL, NULL, 'c0c0mrigQ_GIcIFu87tle9:APA91bGHAv4Y4Z1NwYHcebclKwEdWoR6UfGu0SDiQmSZ7C0c3wsditHz0LSZmh06f81uK9IiN_BjQy45Fjll0KaJODugnbIgqCRiJFXctPwJR6mtWHAHIiM', 'c880a83c-10a6-4d25-a58b-dac084a7ef89', 2000012),
(8, 'rescuer-1794144469645-e6ce30433aa75', NULL, NULL, 'Rescuer mobile', 'android', 'rescuer_mobile', 'onesignal', 'fd9a9af6-7d3b-47be-95e1-c318b459f6d8', 0, 0, 'unknown', 'granted', NULL, NULL, NULL, NULL, NULL, '2026-11-08 21:55:42', 1, '2026-11-08 21:55:42', '2026-11-08 21:27:52', '2026-11-08 21:55:42', 'USR-ECM-200000', 3, NULL, NULL, NULL, 'dmMDDco4TRCQVsDYHQplE3:APA91bE4HA3CitqYEBIwudn3xfFUs2yJGgPyvaVSrAny4HsMCofz05_xeFJpCm3NkAGQuClqf-5l6Ffm9TwQHsSeuMHiSVnZ-VDcC_pPMc6ckDtS4y5gLWc', 'c880a83c-10a6-4d25-a58b-dac084a7ef89', 2000012),
(10, 'rescuer-1794147443340-4c90dff90acd', NULL, NULL, 'Rescuer mobile', 'android', 'rescuer_mobile', 'onesignal', 'f1d33e8e-e996-489a-81e7-f81f4d2235fb', 42, 0, 'unknown', 'granted', NULL, NULL, NULL, NULL, NULL, '2026-11-08 22:18:04', 0, '2026-11-08 22:18:04', '2026-11-08 22:17:29', '2026-11-08 22:18:04', 'USR-ECM-200000', 3, NULL, NULL, NULL, 'eBCusl1dTrihAaxCwrko-X:APA91bHnkcm9SNazaut3nZ7Cw2s7ZgAbw6ES16cqt6c57LCS7wd91eP7z_vN5jmNcmyXy2dfyL7W_1ABd4MtzJDWDH9AR9DmnywhJxhXPjKVWKkEem6LTME', 'f1d33e8e-e996-489a-81e7-f81f4d2235fb', 2000012),
(12, 'rescuer-1797246692935-b0376164c1f6f', NULL, NULL, 'Rescuer mobile', 'android', 'rescuer_mobile', 'onesignal', '276e1a2e-c54c-4082-8986-1f4a4416844f', 89, 0, 'unknown', 'granted', NULL, NULL, NULL, NULL, NULL, '2026-12-14 19:11:50', 1, '2026-12-14 19:11:50', '2026-12-14 19:11:35', '2026-12-14 19:11:50', 'USR-SRR-200001', 1, NULL, NULL, NULL, 'fqC4a20BTwSfsQwZrB6mJ7:APA91bHKplfX4Am1pR_oruCp6g8n0Atphwxd_FMTBw8-cRGE5tzYQCeyhoPUG_JNLeKHaMbNNijx55QbCdZ_3f_oHo47QLUoQHUTuztzjjy7iYiXUoMGM-A', '276e1a2e-c54c-4082-8986-1f4a4416844f', 2000001),
(13, 'hh-1797246512437-ada57ad76ae61', 'HH-2026-0012', 'HM-0012-1', 'Household mobile', 'android', 'household_mobile', 'onesignal', '276e1a2e-c54c-4082-8986-1f4a4416844f', 89, 0, 'granted', 'granted', '10.2947711', '123.8961967', 'Device live location', '20.00', '2026-12-14 19:16:23', '2026-12-14 19:16:24', 1, '2026-12-14 19:16:24', '2026-12-14 19:13:39', '2026-12-14 19:16:24', '5b7814cc-7a81-4561-8e25-e8294e0b3144', NULL, NULL, NULL, '2026-12-14 19:13:40', 'fqC4a20BTwSfsQwZrB6mJ7:APA91bHKplfX4Am1pR_oruCp6g8n0Atphwxd_FMTBw8-cRGE5tzYQCeyhoPUG_JNLeKHaMbNNijx55QbCdZ_3f_oHo47QLUoQHUTuztzjjy7iYiXUoMGM-A', '122c7397-0e7e-4bad-a1e1-183975ec3b2d', NULL),
(14, 'hh-1797246512437-ada57ad76ae61', 'HH-2026-0002', 'HM-0002-4', 'Household mobile', 'android', 'household', 'onesignal', '276e1a2e-c54c-4082-8986-1f4a4416844f', 89, 0, 'granted', 'granted', '10.2947646', '123.8961945', 'Device live location', '20.00', '2026-12-14 19:20:36', '2026-12-14 19:20:36', 1, '2026-12-14 19:20:36', '2026-12-14 19:19:39', '2026-12-14 19:20:36', '7bc4aa8e-ece6-437a-b7a8-6a225314c3bd', NULL, NULL, NULL, '2026-12-14 19:19:40', 'fqC4a20BTwSfsQwZrB6mJ7:APA91bHKplfX4Am1pR_oruCp6g8n0Atphwxd_FMTBw8-cRGE5tzYQCeyhoPUG_JNLeKHaMbNNijx55QbCdZ_3f_oHo47QLUoQHUTuztzjjy7iYiXUoMGM-A', '276e1a2e-c54c-4082-8986-1f4a4416844f', NULL),
(15, 'hh-1797247603849-25b8682cfaf652', 'HH-2026-0002', 'HM-0002-1', 'Household mobile', 'android', 'household_mobile', 'onesignal', '54943a8e-310e-4cc2-90e9-7a49e565b35e', 90, NULL, 'granted', 'granted', '10.2947709', '123.8961962', 'Device live location', NULL, '2026-12-14 19:41:12', '2026-12-14 19:41:12', 1, '2026-12-14 19:38:36', '2026-12-14 19:26:57', '2026-12-14 19:41:12', '7efeedca-d507-447a-9308-9ce69a8ba4c9', NULL, NULL, NULL, '2026-12-14 19:26:57', 'ex5rc0WHSd2k7MqOSWXzCT:APA91bG0nnLsk0tehKVkEM4TxooQlSUk0A345JF_ldhvr1gZ6uiiOVTeWKHycUQR8-JkgNHRsubCmXhMtIked2uo-YuttTzZ9kgc8xoPANWX54KbsAK8J8s', '1699a363-1345-47a8-be32-6b4b774aff46', NULL),
(16, 'rescuer-1797248518746-c064e42f01448', NULL, NULL, 'Rescuer mobile', 'android', 'rescuer_mobile', 'onesignal', 'unavailable:error:rescuer-1797248518746-c064e42f01448', 89, 0, 'unknown', 'error', NULL, NULL, NULL, NULL, NULL, '2026-12-14 19:48:59', 1, '2026-12-14 19:48:59', '2026-12-14 19:42:10', '2026-12-14 19:48:59', 'USR-SRR-200000', 1, NULL, NULL, NULL, 'unavailable:error:rescuer-1797248518746-c064e42f01448', 'unavailable:error:rescuer-1797248518746-c064e42f01448', 2000000),
(17, 'rescuer-1797237850474-6201f0fea6928c', NULL, NULL, 'Rescuer mobile', 'android', 'rescuer_mobile', 'onesignal', 'fd9a9af6-7d3b-47be-95e1-c318b459f6d8', 0, 0, 'unknown', 'granted', NULL, NULL, NULL, NULL, NULL, '2026-12-15 11:10:05', 1, '2026-12-15 11:10:05', '2026-12-15 11:07:57', '2026-12-15 11:10:05', 'USR-SRR-200000', 1, NULL, NULL, NULL, 'c_QNNCE7SBW5owjCfg11QZ:APA91bG8dbSE93zPkb2QfpaadoEyNbftuigkoaVGPg5EVcM5jzylF74JXxq8j1lpgPUnUmfUmleoPGcnRV2JmXnRepPJOE_Wt57UozJxbTkQEDoHRnvusPU', '61ae232f-dfd2-4cfb-a830-93c4552899c6', 2000000);

-- ----------------------------------------------------------------------------
-- Table structure for `device_tracking_logs`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `device_tracking_logs`;
CREATE TABLE `device_tracking_logs` (
  `tracking_id` int NOT NULL AUTO_INCREMENT,
  `device_token_id` bigint DEFAULT NULL,
  `household_id` varchar(255) DEFAULT NULL,
  `member_id` varchar(255) DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `location_label` varchar(255) DEFAULT NULL,
  `accuracy_m` decimal(8,2) DEFAULT NULL,
  `location_source` varchar(50) DEFAULT NULL,
  `is_allowed_location` tinyint(1) NOT NULL DEFAULT '1',
  `battery_level` int DEFAULT NULL,
  `signal_strength` int DEFAULT NULL,
  `logged_at` datetime NOT NULL,
  PRIMARY KEY (`tracking_id`),
  KEY `idx_dev_tracking_token_time` (`device_token_id`,`logged_at`),
  KEY `idx_dev_tracking_household` (`household_id`,`logged_at`),
  KEY `idx_dev_tracking_member` (`member_id`,`logged_at`),
  CONSTRAINT `fk_dev_tracking_household` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_dev_tracking_member` FOREIGN KEY (`member_id`) REFERENCES `household_members` (`member_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_dev_tracking_token` FOREIGN KEY (`device_token_id`) REFERENCES `device_tokens` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `device_tracking_logs` (9 rows)
INSERT INTO `device_tracking_logs` (`tracking_id`, `device_token_id`, `household_id`, `member_id`, `latitude`, `longitude`, `location_label`, `accuracy_m`, `location_source`, `is_allowed_location`, `battery_level`, `signal_strength`, `logged_at`) VALUES
(13, 13, 'HH-2026-0012', 'HM-0012-1', '10.2841578', '123.8827007', '10.284157820199, 123.88270072479', NULL, 'setup_pin', 1, NULL, NULL, '2026-12-14 19:14:09'),
(14, 13, 'HH-2026-0012', 'HM-0012-1', '10.2947756', '123.8961951', 'Device live location', '20.00', 'device_heartbeat', 1, 89, NULL, '2026-12-14 19:14:14'),
(15, 13, 'HH-2026-0012', 'HM-0012-1', '10.2947711', '123.8961967', 'Device live location', '20.00', 'device_heartbeat', 1, 89, NULL, '2026-12-14 19:16:23'),
(16, 14, 'HH-2026-0002', 'HM-0002-4', '10.2874528', '123.8808723', '10.287452830227, 123.88087226838', NULL, 'setup_pin', 1, NULL, NULL, '2026-12-14 19:20:31'),
(17, 14, 'HH-2026-0002', 'HM-0002-4', '10.2947646', '123.8961945', 'Device live location', '20.00', 'device_heartbeat', 1, 89, NULL, '2026-12-14 19:20:36'),
(18, 15, 'HH-2026-0002', 'HM-0002-1', '10.2947676', '123.8961975', 'Device live location', '20.00', 'device_heartbeat', 1, 89, NULL, '2026-12-14 19:27:30'),
(19, 15, 'HH-2026-0002', 'HM-0002-1', '10.2947657', '123.8961954', 'Device live location', '20.00', 'device_heartbeat', 1, 90, NULL, '2026-12-14 19:30:03'),
(20, 15, 'HH-2026-0002', 'HM-0002-1', '10.2947657', '123.8961954', 'Device live location', '20.00', 'device_heartbeat', 1, 91, NULL, '2026-12-14 19:37:38'),
(21, 15, 'HH-2026-0002', 'HM-0002-1', '10.2947709', '123.8961962', 'Device live location', '20.00', 'device_heartbeat', 1, 90, NULL, '2026-12-14 19:38:35');

-- ----------------------------------------------------------------------------
-- Table structure for `disaster_broadcasts`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `disaster_broadcasts`;
CREATE TABLE `disaster_broadcasts` (
  `broadcast_id` int NOT NULL AUTO_INCREMENT,
  `broadcast_title` varchar(150) DEFAULT NULL,
  `disaster_id` varchar(255) DEFAULT NULL,
  `sent_by_admin_id` varchar(255) DEFAULT NULL,
  `severity_id` int DEFAULT NULL,
  `scope_type` varchar(50) DEFAULT NULL,
  `target_purok_id` int DEFAULT NULL,
  `target_area_id` int DEFAULT NULL,
  `message` text,
  `allowed_statuses` varchar(255) DEFAULT NULL,
  `channel` varchar(50) DEFAULT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'sent',
  `notification_id` int DEFAULT NULL,
  `weather_log_id` int DEFAULT NULL,
  `sent_at` datetime NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `target_area_label` varchar(150) DEFAULT NULL,
  `direct_impact_puroks_json` json DEFAULT NULL,
  `allowed_statuses_json` json DEFAULT NULL,
  `recipient_count` int DEFAULT NULL,
  `push_status` varchar(50) DEFAULT NULL,
  `sms_status` varchar(50) DEFAULT NULL,
  `status_options_json` text,
  `push_provider_ids_json` json DEFAULT NULL,
  `push_errors_json` json DEFAULT NULL,
  `push_accepted_count` int unsigned DEFAULT NULL,
  `onesignal_id` varchar(36) DEFAULT NULL,
  PRIMARY KEY (`broadcast_id`),
  KEY `idx_disaster_broadcasts_event` (`disaster_id`,`sent_at`),
  KEY `idx_disaster_broadcasts_notif` (`notification_id`),
  KEY `idx_disaster_broadcasts_weather` (`weather_log_id`),
  KEY `idx_disaster_broadcasts_severity` (`severity_id`),
  CONSTRAINT `fk_disaster_broadcasts_event` FOREIGN KEY (`disaster_id`) REFERENCES `disaster_events` (`event_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_disaster_broadcasts_notif` FOREIGN KEY (`notification_id`) REFERENCES `notifications` (`notif_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_disaster_broadcasts_severity` FOREIGN KEY (`severity_id`) REFERENCES `severity_levels` (`severity_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_disaster_broadcasts_weather` FOREIGN KEY (`weather_log_id`) REFERENCES `weather_logs` (`weather_log_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `disaster_broadcasts` (4 rows)
INSERT INTO `disaster_broadcasts` (`broadcast_id`, `broadcast_title`, `disaster_id`, `sent_by_admin_id`, `severity_id`, `scope_type`, `target_purok_id`, `target_area_id`, `message`, `allowed_statuses`, `channel`, `status`, `notification_id`, `weather_log_id`, `sent_at`, `created_at`, `updated_at`, `target_area_label`, `direct_impact_puroks_json`, `allowed_statuses_json`, `recipient_count`, `push_status`, `sms_status`, `status_options_json`, `push_provider_ids_json`, `push_errors_json`, `push_accepted_count`, `onesignal_id`) VALUES
(1, 'BAKWIT NA ALL ASAP', 'EVT-20261107-7701', 'USR-CHAIR-0001', 5, 'barangay_wide', NULL, NULL, 'TO THE LEFT TO THE RIGHT', '{\"statuses\":[\"unsafe\",\"safe\",\"needs_help\",\"evacuated\"],\"duration\":\"12 hours\"}', 'onesignal', 'saved', 1, NULL, '2026-11-07 14:26:38', '2026-11-07 14:26:38', '2026-11-08 08:42:58', 'Barangay-wide', '[]', '[\"unsafe\", \"safe\", \"needs_help\", \"evacuated\"]', 64, 'onesignal_sent', 'smsgate_accepted', '[{\"key\":\"unsafe\",\"label\":\"Unsafe\",\"safety_basis\":\"unsafe\"},{\"key\":\"safe\",\"label\":\"Safe\",\"safety_basis\":\"safe\"},{\"key\":\"needs_help\",\"label\":\"Needs Help\",\"safety_basis\":\"unsafe\"},{\"key\":\"evacuated\",\"label\":\"Evacuated\",\"safety_basis\":\"safe\"}]', '[\"9049589b-6e70-4dae-9234-b3a6aa40f009\"]', '[]', 1, '9049589b-6e70-4dae-9234-b3a6aa40f009'),
(2, 'BAKWIT NA ALL ASAP', 'EVT-20261107-7701', 'USR-CHAIR-0001', 5, 'barangay_wide', NULL, NULL, 'TO THE LEFT TO THE RIGHT - updated', '{\"statuses\":[\"unsafe\",\"safe\",\"needs_help\",\"evacuated\"],\"duration\":\"12 hours\"}', 'onesignal', 'saved', 2, NULL, '2026-11-07 14:43:07', '2026-11-07 14:43:07', '2026-11-08 08:43:01', 'Barangay-wide', '[]', '[\"unsafe\", \"safe\", \"needs_help\", \"evacuated\"]', 64, 'onesignal_sent', 'smsgate_accepted', '[{\"key\":\"unsafe\",\"label\":\"Unsafe\",\"safety_basis\":\"unsafe\"},{\"key\":\"safe\",\"label\":\"Safe\",\"safety_basis\":\"safe\"},{\"key\":\"needs_help\",\"label\":\"Needs Help\",\"safety_basis\":\"unsafe\"},{\"key\":\"evacuated\",\"label\":\"Evacuated\",\"safety_basis\":\"safe\"}]', '[\"20e91479-232a-447c-b068-43db41d8844c\"]', '[]', 2, '20e91479-232a-447c-b068-43db41d8844c'),
(3, 'sunog sa tomar', 'EVT-20261108-9791', 'USR-CHAIR-0001', 28, 'selected_puroks', 36, NULL, 'ipa gawas inyong balay', '{\"statuses\":[\"safe\",\"unsafe\",\"needs_help\",\"evacuated\"],\"duration\":\"5 hours\"}', 'onesignal', 'saved', NULL, NULL, '2026-11-08 10:32:59', '2026-11-08 10:33:02', '2026-11-08 10:33:22', 'Tromar', '[{\"name\": \"Tromar\"}]', '[\"safe\", \"unsafe\", \"needs_help\", \"evacuated\"]', 1, 'onesignal_sent', 'smsgate_accepted', '[{\"key\":\"safe\",\"label\":\"Safe\",\"safety_basis\":\"safe\"},{\"key\":\"unsafe\",\"label\":\"Unsafe\",\"safety_basis\":\"unsafe\"},{\"key\":\"needs_help\",\"label\":\"Needs Help\",\"safety_basis\":\"unsafe\"},{\"key\":\"evacuated\",\"label\":\"Evacuated\",\"safety_basis\":\"safe\"}]', '[\"63c52ac0-5897-46f4-8c8b-6e5db7d6f9c7\"]', '[]', 2, '63c52ac0-5897-46f4-8c8b-6e5db7d6f9c7'),
(4, 'Title Sample', 'EVT-20261214-3100', 'USR-OPS-0001', 28, 'selected_puroks', 1, NULL, 'Instruction for demonstration only', '{\"statuses\":[\"safe\",\"unsafe\",\"needs_help\",\"evacuated\"],\"duration\":\"6 hours\"}', 'onesignal', 'saved', 19, NULL, '2026-12-14 18:49:45', '2026-12-14 18:49:45', '2026-12-15 10:43:41', 'Camansi', '[{\"name\": \"Camansi\"}]', '[\"safe\", \"unsafe\", \"needs_help\", \"evacuated\"]', 1, 'onesignal_sent', 'smsgate_accepted', '[{\"key\":\"safe\",\"label\":\"Safe\",\"safety_basis\":\"safe\"},{\"key\":\"unsafe\",\"label\":\"Unsafe\",\"safety_basis\":\"unsafe\"},{\"key\":\"needs_help\",\"label\":\"Needs Help\",\"safety_basis\":\"unsafe\"},{\"key\":\"evacuated\",\"label\":\"Evacuated\",\"safety_basis\":\"safe\"}]', '[\"9b9cca4d-bdc7-4d2c-bb54-c8470a6ef5ca\"]', '[]', 4, '9b9cca4d-bdc7-4d2c-bb54-c8470a6ef5ca');

-- ----------------------------------------------------------------------------
-- Table structure for `disaster_events`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `disaster_events`;
CREATE TABLE `disaster_events` (
  `event_id` varchar(255) NOT NULL,
  `name` varchar(100) NOT NULL,
  `type_id` int NOT NULL,
  `severity_level_id` int DEFAULT NULL,
  `started_at` datetime NOT NULL,
  `ended_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `rescue_priority_version` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`event_id`),
  KEY `idx_disaster_events_active` (`deleted_at`,`ended_at`,`started_at`),
  KEY `idx_disaster_events_type` (`type_id`),
  KEY `idx_disaster_events_severity` (`severity_level_id`),
  KEY `resq_c56346aee4be5eea_idx` (`ended_at`),
  CONSTRAINT `fk_disaster_events_severity` FOREIGN KEY (`severity_level_id`) REFERENCES `severity_levels` (`severity_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_disaster_events_type` FOREIGN KEY (`type_id`) REFERENCES `disaster_types` (`type_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_de_event_timeline` CHECK (((`ended_at` is null) or (`started_at` is null) or (`ended_at` >= `started_at`)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `disaster_events` (5 rows)
INSERT INTO `disaster_events` (`event_id`, `name`, `type_id`, `severity_level_id`, `started_at`, `ended_at`, `created_at`, `updated_at`, `deleted_at`, `rescue_priority_version`) VALUES
('EVT-20261107-7701', 'BAGYONG ANNA', 1, 5, '2026-11-07 14:26:37', '2026-11-08 08:45:52', '2026-11-07 14:26:37', '2026-11-08 08:45:52', NULL, NULL),
('EVT-20261108-72RHI3', 'Earthquake', 2, NULL, '2026-11-08 02:56:20', '2026-12-01 12:54:07', '2026-11-08 02:56:20', '2026-12-01 12:54:07', NULL, NULL),
('EVT-20261108-9791', 'sunog', 6, 28, '2026-11-08 10:32:51', '2026-12-01 12:54:07', '2026-11-08 10:32:52', '2026-12-01 12:54:07', NULL, NULL),
('EVT-20261213-PP4G2E', 'Typhoon Clara', 1, 3, '2026-12-13 08:15:34', '2026-12-14 18:46:33', '2026-12-13 08:15:34', '2026-12-14 18:46:33', NULL, NULL),
('EVT-20261214-3100', 'bagyong yolanda', 6, 28, '2026-12-14 18:49:45', NULL, '2026-12-14 18:49:45', '2026-12-14 18:49:45', NULL, NULL);

-- ----------------------------------------------------------------------------
-- Table structure for `disaster_type_severity_levels`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `disaster_type_severity_levels`;
CREATE TABLE `disaster_type_severity_levels` (
  `type_id` int NOT NULL,
  `severity_id` int NOT NULL,
  PRIMARY KEY (`type_id`,`severity_id`),
  KEY `disaster_type_severity_levels_severity_id_foreign` (`severity_id`),
  CONSTRAINT `disaster_type_severity_levels_severity_id_foreign` FOREIGN KEY (`severity_id`) REFERENCES `severity_levels` (`severity_id`) ON DELETE CASCADE,
  CONSTRAINT `disaster_type_severity_levels_type_id_foreign` FOREIGN KEY (`type_id`) REFERENCES `disaster_types` (`type_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `disaster_type_severity_levels` (30 rows)
INSERT INTO `disaster_type_severity_levels` (`type_id`, `severity_id`) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 4),
(1, 5),
(2, 6),
(2, 7),
(2, 8),
(2, 9),
(2, 10),
(2, 11),
(2, 12),
(2, 13),
(2, 14),
(2, 15),
(3, 16),
(3, 17),
(3, 18),
(4, 19),
(4, 20),
(4, 21),
(4, 22),
(4, 23),
(4, 24),
(5, 25),
(5, 26),
(5, 27),
(6, 28),
(6, 29),
(6, 30);

-- ----------------------------------------------------------------------------
-- Table structure for `disaster_types`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `disaster_types`;
CREATE TABLE `disaster_types` (
  `type_id` int NOT NULL,
  `type_code` varchar(20) DEFAULT NULL,
  `type_name` varchar(100) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`type_id`),
  UNIQUE KEY `uk_disaster_types_code` (`type_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `disaster_types` (6 rows)
INSERT INTO `disaster_types` (`type_id`, `type_code`, `type_name`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'TYPHOON', 'Typhoon', 1, '2026-10-31 17:28:18', '2026-10-31 17:28:18', NULL),
(2, 'EARTHQUAKE', 'Earthquake', 1, '2026-10-31 17:28:20', '2026-10-31 17:28:20', NULL),
(3, 'FLASH_FLOOD', 'Flash Flood', 1, '2026-10-31 17:28:21', '2026-10-31 17:28:22', NULL),
(4, 'VOLCANIC_ERUPTION', 'Volcanic Eruption', 1, '2026-10-31 17:28:23', '2026-10-31 17:28:23', NULL),
(5, 'LANDSLIDE', 'Landslide', 1, '2026-10-31 17:28:24', '2026-10-31 17:28:25', NULL),
(6, 'FIRE', 'Fire', 1, '2026-10-31 17:28:26', '2026-10-31 17:28:27', NULL);

-- ----------------------------------------------------------------------------
-- Table structure for `dispatch_statuses`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `dispatch_statuses`;
CREATE TABLE `dispatch_statuses` (
  `status_key` varchar(50) NOT NULL,
  `label` varchar(100) NOT NULL,
  `is_open` tinyint(1) NOT NULL DEFAULT '1',
  `allow_create` tinyint(1) NOT NULL DEFAULT '0',
  `allow_mobile` tinyint(1) NOT NULL DEFAULT '0',
  `dashboard_group` varchar(30) NOT NULL DEFAULT 'other',
  `is_alias` tinyint(1) NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `sort_order` int unsigned NOT NULL DEFAULT '0',
  `status_code` varchar(20) NOT NULL,
  PRIMARY KEY (`status_key`),
  UNIQUE KEY `dispatch_statuses_status_code_unique` (`status_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `dispatch_statuses` (8 rows)
INSERT INTO `dispatch_statuses` (`status_key`, `label`, `is_open`, `allow_create`, `allow_mobile`, `dashboard_group`, `is_alias`, `is_active`, `sort_order`, `status_code`) VALUES
('accepted', 'Accepted', 1, 1, 1, 'dispatched', 0, 1, 2, 'DSP-002'),
('cancelled', 'Cancelled', 0, 0, 1, 'other', 0, 1, 8, 'DSP-008'),
('completed', 'Completed', 0, 0, 1, 'completed', 0, 1, 7, 'DSP-007'),
('dispatched', 'Dispatched', 1, 1, 0, 'dispatched', 0, 1, 1, 'DSP-001'),
('en_route', 'En route', 1, 1, 1, 'en-route', 0, 1, 3, 'DSP-003'),
('on_scene', 'On-scene', 1, 1, 1, 'on-scene', 0, 1, 4, 'DSP-004'),
('onscene', 'On-scene (legacy alias)', 1, 1, 0, 'on-scene', 1, 1, 5, 'DSP-005'),
('returning', 'Returning', 1, 1, 0, 'other', 0, 1, 6, 'DSP-006');

-- ----------------------------------------------------------------------------
-- Table structure for `dispatch_trips`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `dispatch_trips`;
CREATE TABLE `dispatch_trips` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `dispatch_id` int NOT NULL,
  `team_id` int NOT NULL,
  `device_id` bigint NOT NULL,
  `profile` enum('auto','pedestrian') NOT NULL,
  `started_at` datetime NOT NULL,
  `ended_at` datetime DEFAULT NULL,
  `distance_m` int unsigned DEFAULT NULL,
  `planned_distance_m` int unsigned DEFAULT NULL,
  `moving_s` int unsigned NOT NULL DEFAULT '0',
  `stopped_s` int unsigned NOT NULL DEFAULT '0',
  `avg_speed_ms` decimal(8,3) DEFAULT NULL,
  `status` enum('recording','completed','abandoned') NOT NULL DEFAULT 'recording',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `dispatch_trips_device_id_foreign` (`device_id`),
  KEY `dispatch_trips_dispatch_started_index` (`dispatch_id`,`started_at`),
  KEY `dispatch_trips_team_started_index` (`team_id`,`started_at`),
  CONSTRAINT `dispatch_trips_device_id_foreign` FOREIGN KEY (`device_id`) REFERENCES `device_tokens` (`id`),
  CONSTRAINT `dispatch_trips_dispatch_id_foreign` FOREIGN KEY (`dispatch_id`) REFERENCES `responder_assignments` (`assignment_id`),
  CONSTRAINT `dispatch_trips_team_id_foreign` FOREIGN KEY (`team_id`) REFERENCES `rescue_teams` (`team_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `education_levels`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `education_levels`;
CREATE TABLE `education_levels` (
  `education_level_id` int NOT NULL,
  `education_level_key` varchar(20) DEFAULT NULL,
  `education_level_label` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`education_level_id`),
  UNIQUE KEY `uk_education_levels_key` (`education_level_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `education_levels` (5 rows)
INSERT INTO `education_levels` (`education_level_id`, `education_level_key`, `education_level_label`) VALUES
(1, 'elementary', 'Elementary'),
(2, 'high_school', 'High School'),
(3, 'college', 'College'),
(4, 'post_graduate', 'Post Graduate'),
(5, 'vocational', 'Vocational');

-- ----------------------------------------------------------------------------
-- Table structure for `evacuated_members`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `evacuated_members`;
CREATE TABLE `evacuated_members` (
  `evacuated_member_id` int NOT NULL AUTO_INCREMENT,
  `evacuation_id` int NOT NULL,
  `member_id` varchar(255) NOT NULL,
  `verified_at` datetime DEFAULT NULL,
  PRIMARY KEY (`evacuated_member_id`),
  UNIQUE KEY `uk_evac_members_evac_member` (`evacuation_id`,`member_id`),
  KEY `idx_evac_members_member` (`member_id`),
  CONSTRAINT `fk_evac_members_member` FOREIGN KEY (`member_id`) REFERENCES `household_members` (`member_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_evac_members_record` FOREIGN KEY (`evacuation_id`) REFERENCES `evacuation_records` (`evacuation_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `evacuated_members` (2 rows)
INSERT INTO `evacuated_members` (`evacuated_member_id`, `evacuation_id`, `member_id`, `verified_at`) VALUES
(50, 24, 'HM-0002-1', '2026-12-14 10:06:41'),
(51, 24, 'HM-0002-2', '2026-12-14 10:11:15');

-- ----------------------------------------------------------------------------
-- Table structure for `evacuation_centers`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `evacuation_centers`;
CREATE TABLE `evacuation_centers` (
  `evacuation_center_id` varchar(255) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `capacity` int DEFAULT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'active',
  `created_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `osm_address` varchar(255) DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`evacuation_center_id`),
  KEY `idx_evac_centers_status` (`deleted_at`,`status`),
  CONSTRAINT `chk_ec_capacity` CHECK (((`capacity` is null) or (`capacity` >= 0))),
  CONSTRAINT `chk_ec_latitude` CHECK (((`latitude` is null) or (`latitude` between -(90.0000000) and 90.0000000))),
  CONSTRAINT `chk_ec_longitude` CHECK (((`longitude` is null) or (`longitude` between -(180.0000000) and 180.0000000)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `evacuation_centers` (8 rows)
INSERT INTO `evacuation_centers` (`evacuation_center_id`, `name`, `latitude`, `longitude`, `capacity`, `status`, `created_at`, `deleted_at`, `osm_address`, `updated_at`) VALUES
('EC-2026-9M2PAG', 'Mambaling Elementary School', '10.2915141', '123.8777902', 150, 'active', '2026-10-30 12:35:54', NULL, 'Mambaling Flyover, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines', '2026-11-08 08:45:52'),
('EC-2026-BDAARS', 'Mambaling Barangay Gymnasium / Covered Court', '10.2897152', '123.8765572', 400, 'active', '2026-10-30 12:35:54', NULL, 'Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines', '2026-10-30 12:35:54'),
('EC-2026-D4HPCS', 'Gymnasium', '10.3141166', '123.9028834', 13, 'active', '2026-11-19 14:14:40', '2026-11-19 14:14:40', 'Magpalacir, Lorega, Camputhaw, Cebu City, Central Visayas, 6000, Philippines', NULL),
('EC-2026-G7LY71', 'Mambaling Barangay Hall', '10.2909467', '123.8773907', 100, 'active', '2026-10-30 12:35:54', NULL, 'F. Vestil Street, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines', '2026-10-30 12:35:54'),
('EC-2026-KOR6F7', 'Alaska Elementary School', '10.2858551', '123.8741983', 250, 'active', '2026-10-30 12:35:54', NULL, 'Basketball Court, Tabada Street, Alumnos, Basak San Nicolas, Cebu City, Central Visayas, 6000, Philippines', '2026-10-30 12:35:54'),
('EC-2026-PR7R7V', 'Gymnasium', '10.2959907', '123.8849093', 100, 'active', '2026-12-14 09:57:47', NULL, 'Laguna, San Nicolas Proper, Duljo Fatima, Pardo, Cebu City, Central Visayas, 6000, Philippines', '2026-12-14 09:57:47'),
('EC-2026-W8M4DR', 'City High', '10.3152555', '123.8938399', 50, 'inactive', '2026-11-26 12:45:33', NULL, 'MGVBYP Law Office, 2369864, Juana Osmeña Street, Gonzales Compound, Santa Cruz, Camputhaw, Cebu City, Central Visayas, 6000, Philippines', '2026-11-26 12:45:33'),
('EC-2026-ZMYOKS', 'Mambaling National High School', '10.2935427', '123.8793042', 350, 'active', '2026-10-30 12:35:54', NULL, 'Holy Child Dormitory, 235-F, Larima Way, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines', '2026-10-30 12:35:54');

-- ----------------------------------------------------------------------------
-- Table structure for `evacuation_records`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `evacuation_records`;
CREATE TABLE `evacuation_records` (
  `evacuation_id` int NOT NULL AUTO_INCREMENT,
  `event_id` varchar(255) DEFAULT NULL,
  `household_id` varchar(255) NOT NULL,
  `center_id` varchar(255) DEFAULT NULL,
  `household_status_id` int DEFAULT NULL,
  `evacuated_count` int NOT NULL DEFAULT '0',
  `method` enum('qr','manual') NOT NULL DEFAULT 'manual',
  `verified_by` varchar(255) DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`evacuation_id`),
  KEY `idx_evac_records_status_center` (`center_id`,`household_status_id`,`household_id`),
  KEY `idx_evac_records_event_household` (`event_id`,`household_id`),
  KEY `idx_evac_records_household` (`household_id`),
  KEY `idx_evac_records_status` (`household_status_id`),
  KEY `idx_evac_records_verified_by` (`verified_by`),
  CONSTRAINT `fk_evac_records_center` FOREIGN KEY (`center_id`) REFERENCES `evacuation_centers` (`evacuation_center_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_evac_records_event` FOREIGN KEY (`event_id`) REFERENCES `disaster_events` (`event_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_evac_records_household` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_evac_records_status` FOREIGN KEY (`household_status_id`) REFERENCES `household_statuses` (`status_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_evac_records_verifier` FOREIGN KEY (`verified_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `evacuation_records` (1 rows)
INSERT INTO `evacuation_records` (`evacuation_id`, `event_id`, `household_id`, `center_id`, `household_status_id`, `evacuated_count`, `method`, `verified_by`, `verified_at`, `created_at`, `updated_at`) VALUES
(24, 'EVT-20261213-PP4G2E', 'HH-2026-0002', 'EC-2026-9M2PAG', 2, 2, 'manual', 'EPE-2026-JKSM7O', '2026-12-14 10:06:41', '2026-12-14 10:06:41', '2026-12-14 10:11:15');

-- ----------------------------------------------------------------------------
-- Table structure for `event_center_history`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `event_center_history`;
CREATE TABLE `event_center_history` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `event_id` varchar(255) NOT NULL,
  `evacuation_center_id` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `event_center_unique` (`event_id`,`evacuation_center_id`),
  KEY `idx_event_center_history_center` (`evacuation_center_id`),
  CONSTRAINT `fk_ech_center` FOREIGN KEY (`evacuation_center_id`) REFERENCES `evacuation_centers` (`evacuation_center_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_ech_event` FOREIGN KEY (`event_id`) REFERENCES `disaster_events` (`event_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `event_center_history` (13 rows)
INSERT INTO `event_center_history` (`id`, `event_id`, `evacuation_center_id`, `created_at`, `updated_at`) VALUES
(1, 'EVT-20261108-72RHI3', 'EC-2026-9M2PAG', '2026-11-08 02:56:20', '2026-11-08 02:56:20'),
(2, 'EVT-20261108-72RHI3', 'EC-2026-BDAARS', '2026-11-08 02:56:20', '2026-11-08 02:56:20'),
(3, 'EVT-20261108-72RHI3', 'EC-2026-G7LY71', '2026-11-08 02:56:20', '2026-11-08 02:56:20'),
(4, 'EVT-20261108-72RHI3', 'EC-2026-KOR6F7', '2026-11-08 02:56:20', '2026-11-08 02:56:20'),
(5, 'EVT-20261108-72RHI3', 'EC-2026-ZMYOKS', '2026-11-08 02:56:20', '2026-11-08 02:56:20'),
(6, 'EVT-20261108-9791', 'EC-2026-D4HPCS', '2026-11-12 12:01:08', '2026-11-12 12:01:08'),
(7, 'EVT-20261108-9791', 'EC-2026-W8M4DR', '2026-11-26 12:45:20', '2026-11-26 12:45:20'),
(9, 'EVT-20261213-PP4G2E', 'EC-2026-9M2PAG', '2026-12-13 08:15:34', '2026-12-13 08:15:34'),
(10, 'EVT-20261213-PP4G2E', 'EC-2026-BDAARS', '2026-12-13 08:15:34', '2026-12-13 08:15:34'),
(11, 'EVT-20261213-PP4G2E', 'EC-2026-G7LY71', '2026-12-13 08:15:34', '2026-12-13 08:15:34'),
(12, 'EVT-20261213-PP4G2E', 'EC-2026-KOR6F7', '2026-12-13 08:15:34', '2026-12-13 08:15:34'),
(13, 'EVT-20261213-PP4G2E', 'EC-2026-ZMYOKS', '2026-12-13 08:15:34', '2026-12-13 08:15:34'),
(14, 'EVT-20261213-PP4G2E', 'EC-2026-PR7R7V', '2026-12-14 09:57:48', '2026-12-14 09:57:48');

-- ----------------------------------------------------------------------------
-- Table structure for `external_report_requests`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `external_report_requests`;
CREATE TABLE `external_report_requests` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `source_system` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `event_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `sections` json NOT NULL,
  `format` varchar(8) COLLATE utf8mb4_unicode_ci NOT NULL,
  `purpose` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `decision_note` text COLLATE utf8mb4_unicode_ci,
  `decided_by` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `decided_at` timestamp NULL DEFAULT NULL,
  `approved_summary` json DEFAULT NULL,
  `file` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `api_version` varchar(8) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '2.0',
  `sitio_id` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `external_report_requests_status_index` (`status`),
  KEY `resq_72e67152b620c50c_fk` (`event_id`),
  CONSTRAINT `resq_72e67152b620c50c_fk` FOREIGN KEY (`event_id`) REFERENCES `disaster_events` (`event_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `external_report_requests` (8 rows)
INSERT INTO `external_report_requests` (`id`, `source_system`, `reference`, `event_id`, `sections`, `format`, `purpose`, `status`, `decision_note`, `decided_by`, `decided_at`, `approved_summary`, `file`, `created_at`, `updated_at`, `api_version`, `sitio_id`) VALUES
('0f4a3aa1-c3d4-4a82-bba7-9a52eaa50e5a', 'safetrack', NULL, 'EVT-20261107-7701', '[\"I\", \"II\", \"IV\", \"V\", \"VI\", \"VII\"]', 'pdf', 'Post-disaster assessment and coordination of rescue operations and relief assistance.', 'failed', 'The request was recorded, but automatic report preparation failed. Please retry the request later.', 'Automatic report exchange', '2026-11-12 17:24:41', NULL, NULL, '2026-11-12 17:24:19', '2026-11-12 17:24:41', '4.0', 'all'),
('34f386a5-9f14-49ac-95b2-b242b65558c1', 'safetrack', NULL, 'EVT-20261108-9791', '[\"I\", \"II\", \"IV\", \"V\", \"VI\", \"VII\"]', 'pdf', 'Post-disaster assessment and coordination of rescue operations and relief assistance.', 'failed', 'The request was recorded, but automatic report preparation failed. Please retry the request later.', 'Automatic report exchange', '2026-11-12 17:07:05', NULL, NULL, '2026-11-12 17:06:43', '2026-11-12 17:07:05', '4.0', '2'),
('3f922f14-4e18-4169-b91e-c2dad4e63b38', 'safetrack', NULL, 'EVT-20261107-7701', '[\"I\", \"II\", \"IV\", \"V\", \"VI\", \"VII\"]', 'pdf', 'Post-disaster assessment and coordination of rescue operations and relief assistance.', 'pending', NULL, NULL, NULL, NULL, NULL, '2026-11-07 14:44:36', '2026-11-07 14:44:36', '4.0', '3'),
('60bb7ce1-6e60-4dbf-aacb-1b0ca7181413', 'safetrack', NULL, 'EVT-20261107-7701', '[\"I\", \"II\", \"IV\", \"V\", \"VI\", \"VII\"]', 'pdf', 'Post-disaster assessment and coordination of rescue operations and relief assistance.', 'pending', NULL, NULL, NULL, NULL, NULL, '2026-11-07 14:44:33', '2026-11-07 14:44:33', '4.0', '3'),
('780f21e7-628f-4326-89d5-87eb747f28c0', 'safetrack', NULL, 'EVT-20261108-9791', '[\"I\", \"II\", \"IV\", \"V\", \"VI\", \"VII\"]', 'pdf', 'Post-disaster assessment and coordination of rescue operations and relief assistance.', 'failed', 'The request was recorded, but automatic report preparation failed. Please retry the request later.', 'Automatic report exchange', '2026-11-12 17:08:22', NULL, NULL, '2026-11-12 17:08:18', '2026-11-12 17:08:22', '4.0', '2'),
('99e02e60-3ecd-4346-be7e-23a65263f752', 'safetrack', NULL, 'EVT-20261108-9791', '[\"I\", \"II\", \"IV\", \"V\", \"VI\", \"VII\"]', 'pdf', 'Post-disaster assessment and coordination of rescue operations and relief assistance.', 'failed', 'The request was recorded, but automatic report preparation failed. Please retry the request later.', 'Automatic report exchange', '2026-11-12 17:07:55', NULL, NULL, '2026-11-12 17:07:34', '2026-11-12 17:07:55', '4.0', '2'),
('d116150b-8c8c-4f0e-ad2a-a88840f99c65', 'safetrack', NULL, 'EVT-20261108-9791', '[\"I\", \"II\", \"IV\", \"V\", \"VI\", \"VII\"]', 'pdf', 'Post-disaster assessment and coordination of rescue operations and relief assistance.', 'failed', 'The request was recorded, but automatic report preparation failed. Please retry the request later.', 'Automatic report exchange', '2026-11-12 17:07:30', NULL, NULL, '2026-11-12 17:07:09', '2026-11-12 17:07:30', '4.0', '2'),
('eef0dd5b-a1fb-4e81-87b0-b0019d89ca78', 'safetrack', NULL, 'EVT-20261108-9791', '[\"I\", \"II\", \"IV\", \"V\", \"VI\", \"VII\"]', 'pdf', 'Post-disaster assessment and coordination of rescue operations and relief assistance.', 'failed', 'The request was recorded, but automatic report preparation failed. Please retry the request later.', 'Automatic report exchange', '2026-11-12 17:08:08', NULL, NULL, '2026-11-12 17:07:58', '2026-11-12 17:08:08', '4.0', '2');

-- ----------------------------------------------------------------------------
-- Table structure for `failed_jobs`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) DEFAULT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- (Transient runtime data skipped for `failed_jobs`)

-- ----------------------------------------------------------------------------
-- Table structure for `field_report_categories`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `field_report_categories`;
CREATE TABLE `field_report_categories` (
  `category_id` int NOT NULL,
  `category_key` varchar(50) DEFAULT NULL,
  `category_label` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `uk_field_report_categories_key` (`category_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `genders`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `genders`;
CREATE TABLE `genders` (
  `gender_id` int NOT NULL AUTO_INCREMENT,
  `gender_key` varchar(20) NOT NULL,
  `gender_label` varchar(20) NOT NULL,
  PRIMARY KEY (`gender_id`),
  UNIQUE KEY `uk_gender_key` (`gender_key`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `genders` (3 rows)
INSERT INTO `genders` (`gender_id`, `gender_key`, `gender_label`) VALUES
(1, 'male', 'Male'),
(2, 'female', 'Female'),
(3, 'other', 'Other');

-- ----------------------------------------------------------------------------
-- Table structure for `geotagged_locations`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `geotagged_locations`;
CREATE TABLE `geotagged_locations` (
  `location_id` int NOT NULL AUTO_INCREMENT,
  `household_id` varchar(255) DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `location_label` varchar(255) DEFAULT NULL,
  `accuracy_m` decimal(8,2) DEFAULT NULL,
  `geotag_source` varchar(50) NOT NULL DEFAULT 'household_mobile',
  `is_verified` tinyint(1) NOT NULL DEFAULT '0',
  `verified_by_user_id` varchar(255) DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`location_id`),
  KEY `idx_geo_household` (`household_id`),
  KEY `idx_geo_verified_by` (`verified_by_user_id`),
  CONSTRAINT `fk_geo_household` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_geo_verified_by` FOREIGN KEY (`verified_by_user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `geotagged_locations` (2 rows)
INSERT INTO `geotagged_locations` (`location_id`, `household_id`, `latitude`, `longitude`, `location_label`, `accuracy_m`, `geotag_source`, `is_verified`, `verified_by_user_id`, `verified_at`, `created_at`, `updated_at`) VALUES
(3, 'HH-2026-0012', '10.2841578', '123.8827007', '10.284157820199, 123.88270072479', NULL, 'household_mobile', 0, NULL, NULL, '2026-12-14 19:14:09', '2026-12-14 19:14:09'),
(4, 'HH-2026-0002', '10.2874528', '123.8808723', '10.287452830227, 123.88087226838', NULL, 'household_mobile', 0, NULL, NULL, '2026-12-14 19:20:31', '2026-12-14 19:20:31');

-- ----------------------------------------------------------------------------
-- Table structure for `household_disasters`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `household_disasters`;
CREATE TABLE `household_disasters` (
  `household_disaster_id` int NOT NULL AUTO_INCREMENT,
  `household_id` varchar(255) DEFAULT NULL,
  `disaster_id` varchar(255) DEFAULT NULL,
  `initial_status_id` int DEFAULT NULL,
  `current_status_id` int DEFAULT NULL,
  `last_status_source` varchar(50) DEFAULT NULL,
  `last_status_notes` text,
  `last_reported_by_user_id` varchar(255) DEFAULT NULL,
  `last_responder_id` int DEFAULT NULL,
  `last_device_token_id` bigint DEFAULT NULL,
  `last_latitude` decimal(10,7) DEFAULT NULL,
  `last_longitude` decimal(10,7) DEFAULT NULL,
  `last_battery_level` int DEFAULT NULL,
  `last_reported_at` datetime DEFAULT NULL,
  `priority_level` varchar(30) DEFAULT NULL,
  `needs_dispatch` tinyint(1) NOT NULL DEFAULT '0',
  `updated_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`household_disaster_id`),
  UNIQUE KEY `uk_hd_event_household` (`disaster_id`,`household_id`),
  KEY `idx_hd_dispatch` (`disaster_id`,`needs_dispatch`),
  KEY `fk_hd_household` (`household_id`),
  KEY `fk_hd_initial_status` (`initial_status_id`),
  KEY `fk_hd_status` (`current_status_id`),
  CONSTRAINT `fk_hd_event` FOREIGN KEY (`disaster_id`) REFERENCES `disaster_events` (`event_id`),
  CONSTRAINT `fk_hd_household` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`),
  CONSTRAINT `fk_hd_initial_status` FOREIGN KEY (`initial_status_id`) REFERENCES `household_statuses` (`status_id`),
  CONSTRAINT `fk_hd_status` FOREIGN KEY (`current_status_id`) REFERENCES `household_statuses` (`status_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `household_disasters` (1 rows)
INSERT INTO `household_disasters` (`household_disaster_id`, `household_id`, `disaster_id`, `initial_status_id`, `current_status_id`, `last_status_source`, `last_status_notes`, `last_reported_by_user_id`, `last_responder_id`, `last_device_token_id`, `last_latitude`, `last_longitude`, `last_battery_level`, `last_reported_at`, `priority_level`, `needs_dispatch`, `updated_at`, `created_at`) VALUES
(1, 'HH-2026-0002', 'EVT-20261214-3100', 1, 4, 'household_member_mobile', '{\"report_type\":\"household_member_rollup\",\"mobile_status_key\":\"evacuated\",\"mobile_status_label\":\"Evacuated\",\"user_notes\":\"Latest family member reports include evacuation.\",\"latest_member_status_key\":\"safe\"}', '7efeedca-d507-447a-9308-9ce69a8ba4c9', NULL, 15, '10.2947709', '123.8961962', 90, '2026-12-14 19:41:12', 'monitor', 0, '2026-12-14 19:41:12', '2026-12-14 19:38:32');

-- ----------------------------------------------------------------------------
-- Table structure for `household_geographic_classifications`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `household_geographic_classifications`;
CREATE TABLE `household_geographic_classifications` (
  `household_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `latitude` decimal(10,7) NOT NULL,
  `longitude` decimal(10,7) NOT NULL,
  `sitio_id` int DEFAULT NULL,
  `purok_id` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`household_id`),
  KEY `household_geographic_classifications_status_index` (`status`),
  KEY `resq_79ef643b0ca93a73_fk` (`purok_id`),
  KEY `resq_99abdeb64f2c90cb_fk` (`sitio_id`),
  CONSTRAINT `resq_22b65cda8c001677_fk` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `resq_79ef643b0ca93a73_fk` FOREIGN KEY (`purok_id`) REFERENCES `puroks` (`purok_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `resq_99abdeb64f2c90cb_fk` FOREIGN KEY (`sitio_id`) REFERENCES `sitios` (`sitio_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `household_geographic_classifications` (2 rows)
INSERT INTO `household_geographic_classifications` (`household_id`, `status`, `latitude`, `longitude`, `sitio_id`, `purok_id`, `created_at`, `updated_at`) VALUES
('HH-2026-0002', 'pin_only', '10.2874528', '123.8808723', NULL, NULL, '2026-12-14 19:20:31', '2026-12-14 19:20:31'),
('HH-2026-0012', 'pin_only', '10.2841578', '123.8827007', NULL, NULL, '2026-12-14 19:14:09', '2026-12-14 19:14:09');

-- ----------------------------------------------------------------------------
-- Table structure for `household_members`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `household_members`;
CREATE TABLE `household_members` (
  `member_id` varchar(255) NOT NULL,
  `household_id` varchar(255) DEFAULT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `middle_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `birth_date` date NOT NULL,
  `gender_id` int DEFAULT NULL,
  `relationship_id` int DEFAULT NULL,
  `is_household_head` tinyint(1) NOT NULL DEFAULT '0',
  `can_report_for_household` tinyint(1) NOT NULL DEFAULT '0',
  `contact_number` varchar(50) DEFAULT NULL,
  `civil_status_id` int DEFAULT NULL,
  `occupation` int DEFAULT NULL,
  `education_level_id` int DEFAULT NULL,
  `is_graduate` tinyint(1) DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `is_pwd` tinyint(1) NOT NULL DEFAULT '0',
  `is_senior` tinyint(1) NOT NULL DEFAULT '0',
  `is_pregnant` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `religion` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`member_id`),
  KEY `idx_hm_household` (`household_id`),
  KEY `idx_hm_relationship` (`relationship_id`),
  KEY `idx_hm_head` (`household_id`,`is_household_head`),
  KEY `idx_hm_gender` (`gender_id`),
  KEY `idx_hm_civil_status` (`civil_status_id`),
  KEY `idx_hm_education` (`education_level_id`),
  KEY `idx_hm_occupation` (`occupation`),
  KEY `idx_hm_deleted` (`deleted_at`),
  CONSTRAINT `fk_hm_civil_status` FOREIGN KEY (`civil_status_id`) REFERENCES `civil_statuses` (`status_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_hm_education` FOREIGN KEY (`education_level_id`) REFERENCES `education_levels` (`education_level_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_hm_gender` FOREIGN KEY (`gender_id`) REFERENCES `genders` (`gender_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_hm_household` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_hm_occupation` FOREIGN KEY (`occupation`) REFERENCES `occupations` (`occuaption_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_hm_relationship` FOREIGN KEY (`relationship_id`) REFERENCES `relationships` (`relationship_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `household_members` (29 rows)
INSERT INTO `household_members` (`member_id`, `household_id`, `first_name`, `middle_name`, `last_name`, `birth_date`, `gender_id`, `relationship_id`, `is_household_head`, `can_report_for_household`, `contact_number`, `civil_status_id`, `occupation`, `education_level_id`, `is_graduate`, `deleted_at`, `is_pwd`, `is_senior`, `is_pregnant`, `created_at`, `updated_at`, `religion`) VALUES
('HM-0001-1', 'HH-2026-0001', 'Juan', 'Reyes', 'Dela Cruz', '1961-04-12', 1, 1, 1, 0, NULL, 2, 11, 3, 0, NULL, 0, 1, 0, NULL, '2026-12-14 18:51:16', NULL),
('HM-0001-2', 'HH-2026-0001', 'Maria', 'Santos', 'Dela Cruz', '1964-08-25', 2, 2, 0, 0, NULL, 2, 15, 2, 0, NULL, 0, 1, 0, NULL, '2026-12-14 18:51:16', NULL),
('HM-0002-1', 'HH-2026-0002', 'Gabriel', 'Tan', 'Reyes', '1985-11-15', 1, 1, 1, 0, NULL, 1, 14, 3, 0, NULL, 1, 0, 0, NULL, '2026-12-14 18:51:16', NULL),
('HM-0002-2', 'HH-2026-0002', 'Angela', 'Tan', 'Reyes', '1988-06-10', 2, 5, 0, 0, NULL, 1, 21, 3, 0, NULL, 0, 0, 0, NULL, '2026-12-14 18:51:16', NULL),
('HM-0002-3', 'HH-2026-0002', 'Vinzon', NULL, 'Reyes', '2016-02-02', 1, 3, 0, 0, NULL, 1, 8, 1, NULL, NULL, 0, 0, 0, NULL, '2026-12-14 18:51:16', 'Roman Catholic'),
('HM-0002-4', 'HH-2026-0002', 'John', NULL, 'Reyes', '2024-06-12', 1, 3, 0, 0, NULL, 1, 8, 1, NULL, NULL, 0, 0, 0, NULL, '2026-12-14 18:51:16', 'Roman Catholic'),
('HM-0003-1', 'HH-2026-0003', 'Pedro', 'Garcia', 'Padilla', '1992-05-18', 1, 1, 1, 0, NULL, 2, 13, 2, 0, NULL, 0, 0, 0, NULL, '2026-12-14 18:51:16', NULL),
('HM-0003-2', 'HH-2026-0003', 'Fatima', 'Alvarez', 'Padilla', '1996-09-22', 2, 2, 0, 0, NULL, 2, 40, 2, 0, NULL, 0, 0, 1, NULL, '2026-12-14 18:51:16', NULL),
('HM-0004-1', 'HH-2026-0004', 'Ana', 'Bautista', 'Torres', '1989-02-14', 2, 1, 1, 0, NULL, 1, 29, 3, 0, NULL, 0, 0, 0, NULL, '2026-12-14 18:51:16', NULL),
('HM-0004-2', 'HH-2026-0004', 'Lucas', 'Bautista', 'Torres', '2018-10-05', 1, 3, 0, 0, NULL, 1, 8, 1, 0, NULL, 0, 0, 0, NULL, '2026-12-14 18:51:16', NULL),
('HM-0005-1', 'HH-2026-0005', 'Renato', 'Lim', 'Navarro', '1958-03-22', 1, 1, 1, 0, NULL, 2, 12, 2, 0, NULL, 0, 1, 0, NULL, '2026-12-14 18:51:16', NULL),
('HM-0005-2', 'HH-2026-0005', 'Corazon', 'Lim', 'Navarro', '1962-11-09', 2, 2, 0, 0, NULL, 2, 40, 2, 0, NULL, 1, 1, 0, NULL, '2026-12-14 18:51:16', NULL),
('HM-0006-1', 'HH-2026-0006', 'Roberto', 'Dizon', 'Mercado', '1956-07-30', 1, 1, 1, 0, NULL, 3, 28, 1, 0, NULL, 1, 1, 0, NULL, '2026-12-14 18:51:16', NULL),
('HM-0006-2', 'HH-2026-0006', 'Jose', 'Santos', 'Mercado', '1984-03-12', 1, 3, 0, 0, NULL, 1, 17, 3, 0, NULL, 0, 0, 0, NULL, '2026-12-14 18:51:16', NULL),
('HM-0007-1', 'HH-2026-0007', 'Rosa', 'Mendoza', 'Flores', '1978-12-08', 2, 1, 1, 0, NULL, 2, 12, 2, 0, NULL, 0, 0, 0, NULL, '2026-12-14 18:51:16', NULL),
('HM-0007-2', 'HH-2026-0007', 'Maya', 'Mendoza', 'Flores', '2015-04-19', 2, 3, 0, 0, NULL, 1, 8, 1, 0, NULL, 1, 0, 0, NULL, '2026-12-14 18:51:16', NULL),
('HM-0008-1', 'HH-2026-0008', 'Carlos', 'Aquino', 'Gonzales', '1995-01-20', 1, 1, 1, 0, NULL, 2, 16, 3, 0, NULL, 0, 0, 0, NULL, '2026-12-14 18:51:16', NULL),
('HM-0008-2', 'HH-2026-0008', 'Beatrice', 'Cruz', 'Gonzales', '1998-07-14', 2, 2, 0, 0, NULL, 2, 31, 3, 0, NULL, 0, 0, 1, NULL, '2026-12-14 18:51:16', NULL),
('HM-0009-1', 'HH-2026-0009', 'Teresa', 'Ramos', 'Del Rosario', '1959-10-02', 2, 1, 1, 0, NULL, 3, 41, 3, 0, NULL, 0, 1, 0, NULL, '2026-12-14 18:51:16', NULL),
('HM-0009-2', 'HH-2026-0009', 'Joaquin', 'Ramos', 'Del Rosario', '2012-11-28', 1, 6, 0, 0, NULL, 1, 8, 2, 0, NULL, 0, 0, 0, NULL, '2026-12-14 18:51:16', NULL),
('HM-0009-3', 'HH-2026-0009', 'Carmela', 'Diaz', 'Santos', '1990-12-03', 2, 2, 0, 0, NULL, 2, 36, 3, 0, NULL, 0, 0, 0, NULL, '2026-12-14 18:51:16', NULL),
('HM-0011-1', 'HH-2026-0011', 'Antonio', 'Cruz', 'Salcedo', '1975-06-19', 1, 1, 1, 0, NULL, 2, 22, 3, 0, NULL, 1, 0, 0, NULL, '2026-12-14 18:51:16', NULL),
('HM-0011-2', 'HH-2026-0011', 'Luisa', 'Perez', 'Salcedo', '1977-04-25', 2, 2, 0, 0, NULL, 2, 25, 3, 0, NULL, 0, 0, 0, NULL, '2026-12-14 18:51:16', NULL),
('HM-0012-1', 'HH-2026-0012', 'Marites', 'Gomez', 'Castro', '1994-02-11', 2, 1, 1, 0, NULL, 1, 34, 3, 0, NULL, 0, 0, 1, NULL, '2026-12-14 18:51:16', NULL),
('HM-0012-2', 'HH-2026-0012', 'Joshua', 'Gomez', 'Castro', '2020-05-16', 1, 3, 0, 0, NULL, 1, 8, 1, 0, NULL, 0, 0, 0, NULL, '2026-12-14 18:51:16', NULL),
('HM-0013-1', 'HH-2026-0013', 'Luis', 'Castro', 'Villanueva', '1982-03-24', 1, 1, 1, 0, NULL, 2, 42, 3, 0, NULL, 1, 0, 0, NULL, '2026-12-14 18:51:16', NULL),
('HM-0013-2', 'HH-2026-0013', 'Elena', 'Morales', 'Villanueva', '1985-09-17', 2, 2, 0, 0, NULL, 2, 43, 3, 0, NULL, 0, 0, 0, NULL, '2026-12-14 18:51:16', NULL),
('HM-0014-1', 'HH-2026-0014', 'Patricia', 'Santiago', 'Lopez', '1993-05-18', 2, 1, 1, 0, NULL, 1, 5, 3, 0, NULL, 0, 0, 0, NULL, '2026-12-14 18:51:16', NULL),
('HM-0014-2', 'HH-2026-0014', 'Sofia', 'Santiago', 'Lopez', '2021-08-30', 2, 3, 0, 0, NULL, 1, 35, 1, 0, NULL, 0, 0, 0, NULL, '2026-12-14 18:51:16', NULL);

-- ----------------------------------------------------------------------------
-- Table structure for `household_mobile_notifications`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `household_mobile_notifications`;
CREATE TABLE `household_mobile_notifications` (
  `notification_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `household_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `type` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(180) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection_id` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`notification_id`),
  KEY `household_mobile_notifications_household_id_created_at_index` (`household_id`,`created_at`),
  CONSTRAINT `resq_de2d65f74bfa2dd0_fk` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `household_status_logs`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `household_status_logs`;
CREATE TABLE `household_status_logs` (
  `status_log_id` int NOT NULL AUTO_INCREMENT,
  `disaster_id` varchar(255) DEFAULT NULL,
  `household_id` varchar(255) NOT NULL,
  `status_id` int NOT NULL,
  `source` varchar(50) NOT NULL,
  `submitted_by_user_id` varchar(255) DEFAULT NULL,
  `responder_id` int DEFAULT NULL,
  `device_token_id` bigint DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `location_label` varchar(255) DEFAULT NULL,
  `location_accuracy_m` decimal(8,2) DEFAULT NULL,
  `battery_level` int DEFAULT NULL,
  `signal_strength` int DEFAULT NULL,
  `notes` text,
  `submitted_at` datetime DEFAULT NULL,
  `reviewed_by_user_id` varchar(255) DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`status_log_id`),
  KEY `idx_hsl_event_household` (`disaster_id`,`household_id`,`created_at`),
  KEY `fk_hsl_status` (`status_id`),
  KEY `idx_hsl_household` (`household_id`,`created_at`),
  KEY `idx_hsl_responder` (`responder_id`),
  CONSTRAINT `fk_hsl_event` FOREIGN KEY (`disaster_id`) REFERENCES `disaster_events` (`event_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_hsl_household` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_hsl_status` FOREIGN KEY (`status_id`) REFERENCES `household_statuses` (`status_id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `household_status_logs` (10 rows)
INSERT INTO `household_status_logs` (`status_log_id`, `disaster_id`, `household_id`, `status_id`, `source`, `submitted_by_user_id`, `responder_id`, `device_token_id`, `latitude`, `longitude`, `location_label`, `location_accuracy_m`, `battery_level`, `signal_strength`, `notes`, `submitted_at`, `reviewed_by_user_id`, `reviewed_at`, `created_at`, `updated_at`) VALUES
(9, 'EVT-20261214-3100', 'HH-2026-0002', 1, 'household_member_mobile', '7efeedca-d507-447a-9308-9ce69a8ba4c9', NULL, 15, '10.2947657', '123.8961954', 'Device live location', NULL, 91, NULL, '{\"report_type\":\"household_status\",\"member_id\":\"HM-0002-1\",\"member_name\":\"Gabriel Reyes\",\"mobile_status_key\":\"safe\",\"mobile_status_label\":\"Safe\",\"safety_basis\":\"safe\",\"member_notes\":null}', '2026-12-14 19:38:32', NULL, NULL, '2026-12-14 19:38:32', '2026-12-14 19:38:32'),
(10, 'EVT-20261214-3100', 'HH-2026-0002', 1, 'household_member_mobile', '7efeedca-d507-447a-9308-9ce69a8ba4c9', NULL, 15, NULL, NULL, NULL, NULL, NULL, NULL, '{\"report_type\":\"household_member_rollup\",\"mobile_status_key\":\"safe\",\"mobile_status_label\":\"Safe\",\"user_notes\":\"Latest family member reports are safe.\",\"latest_member_status_key\":\"safe\"}', '2026-12-14 19:38:32', NULL, NULL, '2026-12-14 19:38:32', '2026-12-14 19:38:32'),
(11, 'EVT-20261214-3100', 'HH-2026-0002', 4, 'household_member_mobile', '7efeedca-d507-447a-9308-9ce69a8ba4c9', NULL, 15, '10.2947709', '123.8961962', 'Device live location', NULL, 90, NULL, '{\"report_type\":\"member_status\",\"member_id\":\"HM-0002-2\",\"member_name\":\"Angela Reyes\",\"mobile_status_key\":\"evacuated\",\"mobile_status_label\":\"Evacuated\",\"safety_basis\":\"safe\",\"member_notes\":null}', '2026-12-14 19:38:48', NULL, NULL, '2026-12-14 19:38:48', '2026-12-14 19:38:48'),
(12, 'EVT-20261214-3100', 'HH-2026-0002', 4, 'household_member_mobile', '7efeedca-d507-447a-9308-9ce69a8ba4c9', NULL, 15, NULL, NULL, NULL, NULL, NULL, NULL, '{\"report_type\":\"household_member_rollup\",\"mobile_status_key\":\"evacuated\",\"mobile_status_label\":\"Evacuated\",\"user_notes\":\"Latest family member reports include evacuation.\",\"latest_member_status_key\":\"evacuated\"}', '2026-12-14 19:38:48', NULL, NULL, '2026-12-14 19:38:48', '2026-12-14 19:38:48'),
(13, 'EVT-20261214-3100', 'HH-2026-0002', 2, 'household_member_mobile', '7efeedca-d507-447a-9308-9ce69a8ba4c9', NULL, 15, '10.2947709', '123.8961962', 'Device live location', NULL, 90, NULL, '{\"report_type\":\"member_status\",\"member_id\":\"HM-0002-4\",\"member_name\":\"John Reyes\",\"mobile_status_key\":\"unsafe\",\"mobile_status_label\":\"Unsafe\",\"safety_basis\":\"unsafe\",\"member_notes\":null}', '2026-12-14 19:39:04', NULL, NULL, '2026-12-14 19:39:04', '2026-12-14 19:39:04'),
(14, 'EVT-20261214-3100', 'HH-2026-0002', 2, 'household_member_mobile', '7efeedca-d507-447a-9308-9ce69a8ba4c9', NULL, 15, NULL, NULL, NULL, NULL, NULL, NULL, '{\"report_type\":\"household_member_rollup\",\"mobile_status_key\":\"unsafe\",\"mobile_status_label\":\"Unsafe\",\"user_notes\":\"At least one family member needs checking or rescue.\",\"latest_member_status_key\":\"unsafe\"}', '2026-12-14 19:39:04', NULL, NULL, '2026-12-14 19:39:04', '2026-12-14 19:39:04'),
(15, 'EVT-20261214-3100', 'HH-2026-0002', 1, 'household_member_mobile', '7efeedca-d507-447a-9308-9ce69a8ba4c9', NULL, 15, '10.2947709', '123.8961962', 'Device live location', NULL, 90, NULL, '{\"report_type\":\"member_status\",\"member_id\":\"HM-0002-4\",\"member_name\":\"John Reyes\",\"mobile_status_key\":\"safe\",\"mobile_status_label\":\"Safe\",\"safety_basis\":\"safe\",\"member_notes\":null}', '2026-12-14 19:41:04', NULL, NULL, '2026-12-14 19:41:04', '2026-12-14 19:41:04'),
(16, 'EVT-20261214-3100', 'HH-2026-0002', 4, 'household_member_mobile', '7efeedca-d507-447a-9308-9ce69a8ba4c9', NULL, 15, NULL, NULL, NULL, NULL, NULL, NULL, '{\"report_type\":\"household_member_rollup\",\"mobile_status_key\":\"evacuated\",\"mobile_status_label\":\"Evacuated\",\"user_notes\":\"Latest family member reports include evacuation.\",\"latest_member_status_key\":\"safe\"}', '2026-12-14 19:41:04', NULL, NULL, '2026-12-14 19:41:04', '2026-12-14 19:41:04'),
(17, 'EVT-20261214-3100', 'HH-2026-0002', 1, 'household_member_mobile', '7efeedca-d507-447a-9308-9ce69a8ba4c9', NULL, 15, '10.2947709', '123.8961962', 'Device live location', NULL, 90, NULL, '{\"report_type\":\"member_status\",\"member_id\":\"HM-0002-4\",\"member_name\":\"John Reyes\",\"mobile_status_key\":\"safe\",\"mobile_status_label\":\"Safe\",\"safety_basis\":\"safe\",\"member_notes\":null}', '2026-12-14 19:41:12', NULL, NULL, '2026-12-14 19:41:12', '2026-12-14 19:41:12'),
(18, 'EVT-20261214-3100', 'HH-2026-0002', 4, 'household_member_mobile', '7efeedca-d507-447a-9308-9ce69a8ba4c9', NULL, 15, NULL, NULL, NULL, NULL, NULL, NULL, '{\"report_type\":\"household_member_rollup\",\"mobile_status_key\":\"evacuated\",\"mobile_status_label\":\"Evacuated\",\"user_notes\":\"Latest family member reports include evacuation.\",\"latest_member_status_key\":\"safe\"}', '2026-12-14 19:41:12', NULL, NULL, '2026-12-14 19:41:12', '2026-12-14 19:41:12');

-- ----------------------------------------------------------------------------
-- Table structure for `household_statuses`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `household_statuses`;
CREATE TABLE `household_statuses` (
  `status_id` int NOT NULL,
  `status_key` varchar(50) DEFAULT NULL,
  `status_label` varchar(100) DEFAULT NULL,
  `severity_rank` tinyint unsigned NOT NULL DEFAULT '0',
  `requires_rescue` tinyint(1) NOT NULL DEFAULT '0',
  `sort_order` smallint unsigned NOT NULL DEFAULT '999',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `safety_basis` varchar(6) DEFAULT NULL,
  PRIMARY KEY (`status_id`),
  UNIQUE KEY `uk_household_status_key` (`status_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `household_statuses` (5 rows)
INSERT INTO `household_statuses` (`status_id`, `status_key`, `status_label`, `severity_rank`, `requires_rescue`, `sort_order`, `is_active`, `safety_basis`) VALUES
(1, 'safe', 'Safe', 0, 0, 999, 1, 'safe'),
(2, 'unsafe', 'Unsafe', 0, 0, 999, 1, 'unsafe'),
(3, 'needs_help', 'Needs Help', 0, 0, 999, 1, 'unsafe'),
(4, 'evacuated', 'Evacuated', 0, 0, 999, 1, 'safe'),
(6, 'returned', 'Returned', 0, 0, 999, 1, 'safe');

-- ----------------------------------------------------------------------------
-- Table structure for `household_trusted_pins`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `household_trusted_pins`;
CREATE TABLE `household_trusted_pins` (
  `household_id` varchar(255) NOT NULL,
  `pin_hash` varchar(255) NOT NULL,
  `updated_by_user_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`household_id`),
  CONSTRAINT `fk_htp_household` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `households`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `households`;
CREATE TABLE `households` (
  `household_id` varchar(255) NOT NULL,
  `household_name` varchar(100) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `created_by` varchar(255) DEFAULT NULL,
  `address_id` int DEFAULT NULL,
  `contact_number` varchar(50) DEFAULT NULL,
  `emergency_contact` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `login_user_id` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`household_id`),
  KEY `idx_households_address` (`address_id`),
  KEY `idx_households_created_by` (`created_by`),
  KEY `idx_households_login_user` (`login_user_id`),
  KEY `idx_households_deleted` (`deleted_at`),
  CONSTRAINT `fk_households_address` FOREIGN KEY (`address_id`) REFERENCES `addresses` (`address_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_households_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_households_login_user` FOREIGN KEY (`login_user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `households` (13 rows)
INSERT INTO `households` (`household_id`, `household_name`, `email`, `created_by`, `address_id`, `contact_number`, `emergency_contact`, `created_at`, `updated_at`, `deleted_at`, `login_user_id`) VALUES
('HH-2026-0001', 'Dela Cruz Household', 'juandelacruz.hh01@example.com', 'SUP-2026-SUPER1', 183, '09171234501', '09181234501', '2026-12-14 09:50:08', '2026-12-14 18:51:16', NULL, NULL),
('HH-2026-0002', 'Reyes Household', 'gabrielreyes.hh02@example.com', 'SUP-2026-SUPER1', 184, '09171234502', '09181234502', '2026-12-14 09:50:08', '2026-12-14 18:51:16', NULL, '7efeedca-d507-447a-9308-9ce69a8ba4c9'),
('HH-2026-0003', 'Padilla Household', 'pedropadilla.hh03@example.com', 'SUP-2026-SUPER1', 185, '09171234503', '09181234503', '2026-12-14 09:50:08', '2026-12-14 18:51:16', NULL, NULL),
('HH-2026-0004', 'Torres Household', 'anatorres.hh04@example.com', 'SUP-2026-SUPER1', 186, '09171234504', '09181234504', '2026-12-14 09:50:09', '2026-12-14 18:51:16', NULL, NULL),
('HH-2026-0005', 'Navarro Household', 'renatonavarro.hh05@example.com', 'SUP-2026-SUPER1', 187, '09171234505', '09181234505', '2026-12-14 09:50:09', '2026-12-14 18:51:16', NULL, NULL),
('HH-2026-0006', 'Mercado Household', 'robertomercado.hh06@example.com', 'SUP-2026-SUPER1', 188, '09171234506', '09181234506', '2026-12-14 09:50:09', '2026-12-14 18:51:16', NULL, NULL),
('HH-2026-0007', 'Flores Household', 'rosaflores.hh07@example.com', 'SUP-2026-SUPER1', 189, '09171234507', '09181234507', '2026-12-14 09:50:10', '2026-12-14 18:51:16', NULL, NULL),
('HH-2026-0008', 'Gonzales Household', 'carlosgonzales.hh08@example.com', 'SUP-2026-SUPER1', 190, '09171234508', '09181234508', '2026-12-14 09:50:10', '2026-12-14 18:51:16', NULL, NULL),
('HH-2026-0009', 'Del Rosario Household', 'teresadelrosario.hh08@example.com', 'SUP-2026-SUPER1', 191, '09171234509', '09181234509', '2026-12-14 09:50:10', '2026-12-14 18:51:16', NULL, NULL),
('HH-2026-0011', 'Salcedo Household', 'antoniosalcedo.hh11@example.com', 'SUP-2026-SUPER1', 192, '09171234511', '09181234511', '2026-12-14 09:50:11', '2026-12-14 18:51:16', NULL, NULL),
('HH-2026-0012', 'Castro Household', 'maritescastro.hh12@example.com', 'SUP-2026-SUPER1', 193, '09171234512', '09181234512', '2026-12-14 09:50:11', '2026-12-14 18:51:16', NULL, '5b7814cc-7a81-4561-8e25-e8294e0b3144'),
('HH-2026-0013', 'Villanueva Household', 'luisvillanueva.hh13@example.com', 'SUP-2026-SUPER1', 194, '09171234513', '09181234513', '2026-12-14 09:50:11', '2026-12-14 18:51:16', NULL, NULL),
('HH-2026-0014', 'Lopez Household', 'patricialopez.hh14@example.com', 'SUP-2026-SUPER1', 195, '09171234514', '09181234514', '2026-12-14 09:50:12', '2026-12-14 18:51:16', NULL, NULL);

-- ----------------------------------------------------------------------------
-- Table structure for `hq_field_reports`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `hq_field_reports`;
CREATE TABLE `hq_field_reports` (
  `hq_report_id` int NOT NULL AUTO_INCREMENT,
  `disaster_id` varchar(255) DEFAULT NULL,
  `household_id` varchar(255) DEFAULT NULL,
  `source` varchar(20) DEFAULT NULL,
  `linked_report_id` int NOT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`hq_report_id`),
  KEY `idx_hqfr_event` (`disaster_id`,`household_id`),
  KEY `idx_hqfr_linked_report` (`linked_report_id`),
  KEY `idx_hqfr_household` (`household_id`),
  CONSTRAINT `fk_hqfr_event` FOREIGN KEY (`disaster_id`) REFERENCES `disaster_events` (`event_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_hqfr_household` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_hqfr_linked_report` FOREIGN KEY (`linked_report_id`) REFERENCES `responder_field_reports` (`report_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `import_logs`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `import_logs`;
CREATE TABLE `import_logs` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `data_source_id` bigint NOT NULL,
  `row_num` int DEFAULT NULL,
  `row_number` int unsigned DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  `error_message` text,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_import_logs_source_status` (`data_source_id`,`status`),
  CONSTRAINT `fk_import_logs_source` FOREIGN KEY (`data_source_id`) REFERENCES `data_sources` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=85 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `import_logs` (84 rows)
INSERT INTO `import_logs` (`id`, `data_source_id`, `row_num`, `row_number`, `status`, `error_message`, `created_at`, `updated_at`) VALUES
(1, 5, 2, NULL, 'success', NULL, '2026-12-14 09:50:08', '2026-12-14 09:50:08'),
(2, 5, 3, NULL, 'success', NULL, '2026-12-14 09:50:08', '2026-12-14 09:50:08'),
(3, 5, 4, NULL, 'success', NULL, '2026-12-14 09:50:08', '2026-12-14 09:50:08'),
(4, 5, 5, NULL, 'success', NULL, '2026-12-14 09:50:08', '2026-12-14 09:50:08'),
(5, 5, 6, NULL, 'success', NULL, '2026-12-14 09:50:09', '2026-12-14 09:50:09'),
(6, 5, 7, NULL, 'success', NULL, '2026-12-14 09:50:09', '2026-12-14 09:50:09'),
(7, 5, 8, NULL, 'success', NULL, '2026-12-14 09:50:09', '2026-12-14 09:50:09'),
(8, 5, 9, NULL, 'success', NULL, '2026-12-14 09:50:09', '2026-12-14 09:50:09'),
(9, 5, 10, NULL, 'success', NULL, '2026-12-14 09:50:09', '2026-12-14 09:50:09'),
(10, 5, 11, NULL, 'success', NULL, '2026-12-14 09:50:09', '2026-12-14 09:50:09'),
(11, 5, 12, NULL, 'success', NULL, '2026-12-14 09:50:10', '2026-12-14 09:50:10'),
(12, 5, 13, NULL, 'success', NULL, '2026-12-14 09:50:10', '2026-12-14 09:50:10'),
(13, 5, 14, NULL, 'success', NULL, '2026-12-14 09:50:10', '2026-12-14 09:50:10'),
(14, 5, 15, NULL, 'success', NULL, '2026-12-14 09:50:10', '2026-12-14 09:50:10'),
(15, 5, 16, NULL, 'success', NULL, '2026-12-14 09:50:10', '2026-12-14 09:50:10'),
(16, 5, 17, NULL, 'success', NULL, '2026-12-14 09:50:10', '2026-12-14 09:50:10'),
(17, 5, 18, NULL, 'success', NULL, '2026-12-14 09:50:11', '2026-12-14 09:50:11'),
(18, 5, 19, NULL, 'success', NULL, '2026-12-14 09:50:11', '2026-12-14 09:50:11'),
(19, 5, 20, NULL, 'failed', 'Row 20: The selected sitio \'San\' is invalid. Available: Camansi, Club, Kawayan, Kolo, Lawis, Manga, Manggasan, Paglaum, San Juan, Tromar, Tupas, Viking, Ybanez Compounds, Larima', '2026-12-14 09:50:11', '2026-12-14 09:50:11'),
(20, 5, 21, NULL, 'success', NULL, '2026-12-14 09:50:11', '2026-12-14 09:50:11'),
(21, 5, 22, NULL, 'success', NULL, '2026-12-14 09:50:11', '2026-12-14 09:50:11'),
(22, 5, 23, NULL, 'success', NULL, '2026-12-14 09:50:11', '2026-12-14 09:50:11'),
(23, 5, 24, NULL, 'success', NULL, '2026-12-14 09:50:11', '2026-12-14 09:50:11'),
(24, 5, 25, NULL, 'success', NULL, '2026-12-14 09:50:11', '2026-12-14 09:50:11'),
(25, 5, 26, NULL, 'success', NULL, '2026-12-14 09:50:11', '2026-12-14 09:50:11'),
(26, 5, 27, NULL, 'success', NULL, '2026-12-14 09:50:12', '2026-12-14 09:50:12'),
(27, 5, 28, NULL, 'success', NULL, '2026-12-14 09:50:12', '2026-12-14 09:50:12'),
(28, 5, 29, NULL, 'success', NULL, '2026-12-14 09:50:12', '2026-12-14 09:50:12'),
(29, 6, 2, NULL, 'failed', 'Row 2: This household ID already exists. Please use a different ID.', '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(30, 6, 3, NULL, 'failed', 'Unable to import this row due to a data or database error.', '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(31, 6, 4, NULL, 'failed', 'Row 4: This household ID already exists. Please use a different ID.', '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(32, 6, 5, NULL, 'failed', 'Unable to import this row due to a data or database error.', '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(33, 6, 6, NULL, 'failed', 'Row 6: This household ID already exists. Please use a different ID.', '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(34, 6, 7, NULL, 'failed', 'Unable to import this row due to a data or database error.', '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(35, 6, 8, NULL, 'failed', 'Row 8: This household ID already exists. Please use a different ID.', '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(36, 6, 9, NULL, 'failed', 'Unable to import this row due to a data or database error.', '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(37, 6, 10, NULL, 'failed', 'Row 10: This household ID already exists. Please use a different ID.', '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(38, 6, 11, NULL, 'failed', 'Unable to import this row due to a data or database error.', '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(39, 6, 12, NULL, 'failed', 'Row 12: This household ID already exists. Please use a different ID.', '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(40, 6, 13, NULL, 'failed', 'Unable to import this row due to a data or database error.', '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(41, 6, 14, NULL, 'failed', 'Row 14: This household ID already exists. Please use a different ID.', '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(42, 6, 15, NULL, 'failed', 'Unable to import this row due to a data or database error.', '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(43, 6, 16, NULL, 'failed', 'Row 16: This household ID already exists. Please use a different ID.', '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(44, 6, 17, NULL, 'failed', 'Unable to import this row due to a data or database error.', '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(45, 6, 18, NULL, 'failed', 'Row 18: This household ID already exists. Please use a different ID.', '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(46, 6, 19, NULL, 'failed', 'Unable to import this row due to a data or database error.', '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(47, 6, 20, NULL, 'failed', 'Row 20: The selected sitio \'San\' is invalid. Available: Camansi, Club, Kawayan, Kolo, Lawis, Manga, Manggasan, Paglaum, San Juan, Tromar, Tupas, Viking, Ybanez Compounds, Larima', '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(48, 6, 21, NULL, 'failed', 'Unable to import this row due to a data or database error.', '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(49, 6, 22, NULL, 'failed', 'Row 22: This household ID already exists. Please use a different ID.', '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(50, 6, 23, NULL, 'failed', 'Unable to import this row due to a data or database error.', '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(51, 6, 24, NULL, 'failed', 'Row 24: This household ID already exists. Please use a different ID.', '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(52, 6, 25, NULL, 'failed', 'Unable to import this row due to a data or database error.', '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(53, 6, 26, NULL, 'failed', 'Row 26: This household ID already exists. Please use a different ID.', '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(54, 6, 27, NULL, 'failed', 'Unable to import this row due to a data or database error.', '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(55, 6, 28, NULL, 'failed', 'Row 28: This household ID already exists. Please use a different ID.', '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(56, 6, 29, NULL, 'failed', 'Unable to import this row due to a data or database error.', '2026-12-14 10:25:22', '2026-12-14 10:25:22'),
(57, 7, 2, NULL, 'failed', 'Row 2: This household ID already exists. Please use a different ID.', '2026-12-14 12:02:46', '2026-12-14 12:02:46'),
(58, 7, 3, NULL, 'failed', 'Unable to import this row due to a data or database error.', '2026-12-14 12:02:46', '2026-12-14 12:02:46'),
(59, 7, 4, NULL, 'failed', 'Row 4: This household ID already exists. Please use a different ID.', '2026-12-14 12:02:46', '2026-12-14 12:02:46'),
(60, 7, 5, NULL, 'failed', 'Unable to import this row due to a data or database error.', '2026-12-14 12:02:46', '2026-12-14 12:02:46'),
(61, 7, 6, NULL, 'failed', 'Row 6: This household ID already exists. Please use a different ID.', '2026-12-14 12:02:46', '2026-12-14 12:02:46'),
(62, 7, 7, NULL, 'failed', 'Unable to import this row due to a data or database error.', '2026-12-14 12:02:46', '2026-12-14 12:02:46'),
(63, 7, 8, NULL, 'failed', 'Row 8: This household ID already exists. Please use a different ID.', '2026-12-14 12:02:46', '2026-12-14 12:02:46'),
(64, 7, 9, NULL, 'failed', 'Unable to import this row due to a data or database error.', '2026-12-14 12:02:46', '2026-12-14 12:02:46'),
(65, 7, 10, NULL, 'failed', 'Row 10: This household ID already exists. Please use a different ID.', '2026-12-14 12:02:46', '2026-12-14 12:02:46'),
(66, 7, 11, NULL, 'failed', 'Unable to import this row due to a data or database error.', '2026-12-14 12:02:46', '2026-12-14 12:02:46'),
(67, 7, 12, NULL, 'failed', 'Row 12: This household ID already exists. Please use a different ID.', '2026-12-14 12:02:46', '2026-12-14 12:02:46'),
(68, 7, 13, NULL, 'failed', 'Unable to import this row due to a data or database error.', '2026-12-14 12:02:46', '2026-12-14 12:02:46'),
(69, 7, 14, NULL, 'failed', 'Row 14: This household ID already exists. Please use a different ID.', '2026-12-14 12:02:46', '2026-12-14 12:02:46'),
(70, 7, 15, NULL, 'failed', 'Unable to import this row due to a data or database error.', '2026-12-14 12:02:46', '2026-12-14 12:02:46'),
(71, 7, 16, NULL, 'failed', 'Row 16: This household ID already exists. Please use a different ID.', '2026-12-14 12:02:46', '2026-12-14 12:02:46'),
(72, 7, 17, NULL, 'failed', 'Unable to import this row due to a data or database error.', '2026-12-14 12:02:46', '2026-12-14 12:02:46'),
(73, 7, 18, NULL, 'failed', 'Row 18: This household ID already exists. Please use a different ID.', '2026-12-14 12:02:46', '2026-12-14 12:02:46'),
(74, 7, 19, NULL, 'failed', 'Unable to import this row due to a data or database error.', '2026-12-14 12:02:46', '2026-12-14 12:02:46'),
(75, 7, 20, NULL, 'failed', 'Row 20: The selected sitio \'San\' is invalid. Available: Camansi, Club, Kawayan, Kolo, Lawis, Manga, Manggasan, Paglaum, San Juan, Tromar, Tupas, Viking, Ybanez Compounds, Larima', '2026-12-14 12:02:46', '2026-12-14 12:02:46'),
(76, 7, 21, NULL, 'failed', 'Unable to import this row due to a data or database error.', '2026-12-14 12:02:46', '2026-12-14 12:02:46'),
(77, 7, 22, NULL, 'failed', 'Row 22: This household ID already exists. Please use a different ID.', '2026-12-14 12:02:46', '2026-12-14 12:02:46'),
(78, 7, 23, NULL, 'failed', 'Unable to import this row due to a data or database error.', '2026-12-14 12:02:46', '2026-12-14 12:02:46'),
(79, 7, 24, NULL, 'failed', 'Row 24: This household ID already exists. Please use a different ID.', '2026-12-14 12:02:46', '2026-12-14 12:02:46'),
(80, 7, 25, NULL, 'failed', 'Unable to import this row due to a data or database error.', '2026-12-14 12:02:46', '2026-12-14 12:02:46'),
(81, 7, 26, NULL, 'failed', 'Row 26: This household ID already exists. Please use a different ID.', '2026-12-14 12:02:46', '2026-12-14 12:02:46'),
(82, 7, 27, NULL, 'failed', 'Unable to import this row due to a data or database error.', '2026-12-14 12:02:46', '2026-12-14 12:02:46'),
(83, 7, 28, NULL, 'failed', 'Row 28: This household ID already exists. Please use a different ID.', '2026-12-14 12:02:46', '2026-12-14 12:02:46'),
(84, 7, 29, NULL, 'failed', 'Unable to import this row due to a data or database error.', '2026-12-14 12:02:46', '2026-12-14 12:02:46');

-- ----------------------------------------------------------------------------
-- Table structure for `incident_archives`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `incident_archives`;
CREATE TABLE `incident_archives` (
  `archive_id` int NOT NULL AUTO_INCREMENT,
  `archive_type` varchar(50) DEFAULT NULL,
  `disaster_id` varchar(255) DEFAULT NULL,
  `reference_table` varchar(80) DEFAULT NULL,
  `reference_id` varchar(255) DEFAULT NULL,
  `archived_by_admin_id` varchar(255) DEFAULT NULL,
  `archive_note` text,
  `archived_at` datetime NOT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`archive_id`),
  KEY `idx_incident_archives_disaster` (`disaster_id`,`archive_type`),
  KEY `idx_incident_archives_ref` (`reference_table`,`reference_id`),
  KEY `resq_d85e1801ac3fda4f_fk` (`archived_by_admin_id`),
  CONSTRAINT `resq_d85e1801ac3fda4f_fk` FOREIGN KEY (`archived_by_admin_id`) REFERENCES `users` (`user_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `resq_f7d5b96efe64094f_fk` FOREIGN KEY (`disaster_id`) REFERENCES `disaster_events` (`event_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `incident_archives` (2 rows)
INSERT INTO `incident_archives` (`archive_id`, `archive_type`, `disaster_id`, `reference_table`, `reference_id`, `archived_by_admin_id`, `archive_note`, `archived_at`, `created_at`) VALUES
(1, 'disaster_event_log', 'EVT-20261107-7701', 'disaster_events', 'EVT-20261107-7701', 'USR-CHAIR-0001', 'Closed active event \"BAGYONG ANNA\". Summary: 0/14 households reported; safe total 0; evacuated 0; unsafe 0; status logs 0; dispatch assignments 0; resource requests 0; weather snapshots 1; broadcasts 2; situation reports 0.', '2026-11-08 08:45:52', '2026-11-08 08:45:52'),
(2, 'disaster_event_log', 'EVT-20261213-PP4G2E', 'disaster_events', 'EVT-20261213-PP4G2E', 'USR-OPS-0001', 'Closed active event \"Typhoon Clara\". Summary: 0/13 households reported; safe total 0; evacuated 0; unsafe 0; status logs 0; dispatch assignments 1; resource requests 0; weather snapshots 0; broadcasts 0; situation reports 0.', '2026-12-14 18:46:33', '2026-12-14 18:46:33');

-- ----------------------------------------------------------------------------
-- Table structure for `inquiries`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `inquiries`;
CREATE TABLE `inquiries` (
  `id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(150) NOT NULL,
  `organization` varchar(150) NOT NULL,
  `email` varchar(255) NOT NULL,
  `message` varchar(100) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `job_batches`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `job_batches`;
CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- (Transient runtime data skipped for `job_batches`)

-- ----------------------------------------------------------------------------
-- Table structure for `jobs`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `jobs`;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) DEFAULT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`,`reserved_at`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- (Transient runtime data skipped for `jobs`)

-- ----------------------------------------------------------------------------
-- Table structure for `landing_inquiries`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `landing_inquiries`;
CREATE TABLE `landing_inquiries` (
  `inquiry_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `organization` varchar(150) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `message` text NOT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'new',
  `source_page` varchar(80) NOT NULL DEFAULT 'landing_page',
  `ip_address` varchar(80) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `responded_at` timestamp NULL DEFAULT NULL,
  `handled_by_user_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`inquiry_id`),
  KEY `idx_landing_inquiries_status` (`status`,`created_at`),
  KEY `idx_landing_inquiries_handler` (`handled_by_user_id`),
  CONSTRAINT `resq_0e1dae93e28724cc_fk` FOREIGN KEY (`handled_by_user_id`) REFERENCES `users` (`user_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `map_tile_metadata`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `map_tile_metadata`;
CREATE TABLE `map_tile_metadata` (
  `tile_id` int NOT NULL AUTO_INCREMENT,
  `zoom_level` int NOT NULL,
  `tile_x` int NOT NULL,
  `tile_y` int NOT NULL,
  `tile_url` varchar(500) DEFAULT NULL,
  `cached_at` datetime NOT NULL,
  `expires_at` datetime DEFAULT NULL,
  PRIMARY KEY (`tile_id`),
  UNIQUE KEY `uk_map_tile_zxy` (`zoom_level`,`tile_x`,`tile_y`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `mapping_hazard_layers`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `mapping_hazard_layers`;
CREATE TABLE `mapping_hazard_layers` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `barangay_id` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `source` varchar(255) NOT NULL,
  `source_url` varchar(255) DEFAULT NULL,
  `assessed_at` date NOT NULL,
  `geojson` json NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `mapping_hazard_layers_barangay_id_index` (`barangay_id`),
  CONSTRAINT `resq_77025190d59483ff_fk` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`barangay_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `member_disaster_statuses`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `member_disaster_statuses`;
CREATE TABLE `member_disaster_statuses` (
  `member_status_id` bigint NOT NULL AUTO_INCREMENT,
  `disaster_id` varchar(255) NOT NULL,
  `household_id` varchar(255) NOT NULL,
  `member_id` varchar(255) NOT NULL,
  `status_id` int NOT NULL DEFAULT '1',
  `previous_status_id` int DEFAULT NULL,
  `report_source` enum('self','household_head','proxy_member','responder','hq','sms','system') NOT NULL DEFAULT 'system',
  `reported_by_user_id` varchar(255) DEFAULT NULL,
  `reported_by_member_id` varchar(255) DEFAULT NULL,
  `responder_id` int DEFAULT NULL,
  `device_token_id` bigint DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `location_label` varchar(255) DEFAULT NULL,
  `location_accuracy_m` decimal(8,2) DEFAULT NULL,
  `battery_level` int DEFAULT NULL,
  `signal_strength` int DEFAULT NULL,
  `evacuation_center_id` varchar(255) DEFAULT NULL,
  `needs_rescue` tinyint(1) NOT NULL DEFAULT '0',
  `severity_rank` tinyint unsigned NOT NULL DEFAULT '0',
  `priority_level` enum('low','medium','high','critical') NOT NULL DEFAULT 'low',
  `notes` text,
  `is_verified` tinyint(1) NOT NULL DEFAULT '0',
  `verified_by_user_id` varchar(255) DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  `reported_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`member_status_id`),
  UNIQUE KEY `uk_mds_event_member` (`disaster_id`,`member_id`),
  KEY `idx_mds_household` (`disaster_id`,`household_id`),
  KEY `idx_mds_status` (`disaster_id`,`status_id`),
  KEY `idx_mds_rescue` (`disaster_id`,`needs_rescue`,`severity_rank`),
  KEY `idx_mds_member` (`member_id`),
  KEY `idx_mds_reported_at` (`reported_at`),
  KEY `idx_mds_status_fk` (`status_id`),
  KEY `idx_mds_prev_status_fk` (`previous_status_id`),
  KEY `fk_mds_household` (`household_id`),
  CONSTRAINT `fk_mds_event` FOREIGN KEY (`disaster_id`) REFERENCES `disaster_events` (`event_id`),
  CONSTRAINT `fk_mds_household` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`),
  CONSTRAINT `fk_mds_member` FOREIGN KEY (`member_id`) REFERENCES `household_members` (`member_id`),
  CONSTRAINT `fk_mds_prev_status` FOREIGN KEY (`previous_status_id`) REFERENCES `member_statuses` (`status_id`),
  CONSTRAINT `fk_mds_status` FOREIGN KEY (`status_id`) REFERENCES `member_statuses` (`status_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `member_disaster_statuses` (3 rows)
INSERT INTO `member_disaster_statuses` (`member_status_id`, `disaster_id`, `household_id`, `member_id`, `status_id`, `previous_status_id`, `report_source`, `reported_by_user_id`, `reported_by_member_id`, `responder_id`, `device_token_id`, `latitude`, `longitude`, `location_label`, `location_accuracy_m`, `battery_level`, `signal_strength`, `evacuation_center_id`, `needs_rescue`, `severity_rank`, `priority_level`, `notes`, `is_verified`, `verified_by_user_id`, `verified_at`, `reported_at`) VALUES
(1, 'EVT-20261214-3100', 'HH-2026-0002', 'HM-0002-1', 1, NULL, 'self', '7efeedca-d507-447a-9308-9ce69a8ba4c9', NULL, NULL, 15, '10.2947657', '123.8961954', 'Device live location', NULL, 91, NULL, NULL, 0, 0, 'low', '{\"report_type\":\"household_status\",\"mobile_status_key\":\"safe\",\"mobile_status_label\":\"Safe\",\"safety_basis\":\"safe\",\"user_notes\":null}', 0, NULL, NULL, '2026-12-14 19:38:32'),
(2, 'EVT-20261214-3100', 'HH-2026-0002', 'HM-0002-2', 4, NULL, 'self', '7efeedca-d507-447a-9308-9ce69a8ba4c9', NULL, NULL, 15, '10.2947709', '123.8961962', 'Device live location', NULL, 90, NULL, NULL, 0, 0, 'low', '{\"report_type\":\"household_status\",\"mobile_status_key\":\"evacuated\",\"mobile_status_label\":\"Evacuated\",\"safety_basis\":\"safe\",\"user_notes\":null}', 0, NULL, NULL, '2026-12-14 19:38:48'),
(3, 'EVT-20261214-3100', 'HH-2026-0002', 'HM-0002-4', 1, NULL, 'self', '7efeedca-d507-447a-9308-9ce69a8ba4c9', NULL, NULL, 15, '10.2947709', '123.8961962', 'Device live location', NULL, 90, NULL, NULL, 0, 0, 'low', '{\"report_type\":\"household_status\",\"mobile_status_key\":\"safe\",\"mobile_status_label\":\"Safe\",\"safety_basis\":\"safe\",\"user_notes\":null}', 0, NULL, NULL, '2026-12-14 19:41:12');

-- ----------------------------------------------------------------------------
-- Table structure for `member_status_logs`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `member_status_logs`;
CREATE TABLE `member_status_logs` (
  `member_status_log_id` bigint NOT NULL AUTO_INCREMENT,
  `disaster_id` varchar(255) NOT NULL,
  `household_id` varchar(255) NOT NULL,
  `member_id` varchar(255) NOT NULL,
  `from_status_id` int DEFAULT NULL,
  `to_status_id` int NOT NULL,
  `report_source` varchar(30) NOT NULL,
  `reported_by_user_id` varchar(255) DEFAULT NULL,
  `reported_by_member_id` varchar(255) DEFAULT NULL,
  `responder_id` int DEFAULT NULL,
  `device_token_id` bigint DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `location_label` varchar(255) DEFAULT NULL,
  `location_accuracy_m` decimal(8,2) DEFAULT NULL,
  `battery_level` int DEFAULT NULL,
  `signal_strength` int DEFAULT NULL,
  `notes` text,
  `reported_at` datetime DEFAULT NULL,
  `logged_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`member_status_log_id`),
  KEY `idx_msl_member_time` (`member_id`,`logged_at`),
  KEY `idx_msl_event` (`disaster_id`,`logged_at`),
  KEY `idx_msl_household` (`household_id`,`logged_at`),
  KEY `resq_844996646fa2d02b_fk` (`from_status_id`),
  KEY `resq_c7815a85001a4c39_fk` (`to_status_id`),
  KEY `resq_8e17c1f43c343e6b_fk` (`reported_by_user_id`),
  KEY `resq_24280c3ab56db0ea_fk` (`reported_by_member_id`),
  KEY `resq_1bb82f76ed97afd9_fk` (`responder_id`),
  KEY `resq_9ecdc0a83c933c65_fk` (`device_token_id`),
  CONSTRAINT `resq_1bb82f76ed97afd9_fk` FOREIGN KEY (`responder_id`) REFERENCES `responders` (`responder_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `resq_24280c3ab56db0ea_fk` FOREIGN KEY (`reported_by_member_id`) REFERENCES `household_members` (`member_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `resq_6978563e9169effa_fk` FOREIGN KEY (`member_id`) REFERENCES `household_members` (`member_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `resq_844996646fa2d02b_fk` FOREIGN KEY (`from_status_id`) REFERENCES `member_statuses` (`status_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `resq_8e17c1f43c343e6b_fk` FOREIGN KEY (`reported_by_user_id`) REFERENCES `users` (`user_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `resq_9ecdc0a83c933c65_fk` FOREIGN KEY (`device_token_id`) REFERENCES `device_tokens` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `resq_c7815a85001a4c39_fk` FOREIGN KEY (`to_status_id`) REFERENCES `member_statuses` (`status_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `resq_d1454f446a6c172a_fk` FOREIGN KEY (`disaster_id`) REFERENCES `disaster_events` (`event_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `resq_e2907eafd56b71fb_fk` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `member_statuses`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `member_statuses`;
CREATE TABLE `member_statuses` (
  `status_id` int NOT NULL AUTO_INCREMENT,
  `status_key` varchar(50) NOT NULL,
  `status_label` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `severity_rank` tinyint unsigned NOT NULL DEFAULT '0',
  `requires_rescue` tinyint(1) NOT NULL DEFAULT '0',
  `is_terminal` tinyint(1) NOT NULL DEFAULT '0',
  `color_hex` varchar(7) DEFAULT NULL,
  `sort_order` smallint unsigned NOT NULL DEFAULT '999',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `counts_as_death` tinyint(1) DEFAULT NULL,
  `counts_as_injury` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`status_id`),
  UNIQUE KEY `uk_member_status_key` (`status_key`),
  KEY `idx_member_status_severity` (`severity_rank`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `member_statuses` (4 rows)
INSERT INTO `member_statuses` (`status_id`, `status_key`, `status_label`, `description`, `severity_rank`, `requires_rescue`, `is_terminal`, `color_hex`, `sort_order`, `is_active`, `counts_as_death`, `counts_as_injury`) VALUES
(1, 'safe', 'Safe', 'Safe', 0, 0, 0, '#16a34a', 0, 1, 0, 0),
(2, 'unsafe', 'Unsafe', 'Unsafe', 3, 1, 0, '#dc2626', 1, 1, 0, 0),
(3, 'needs_help', 'Needs help', 'Needs help', 3, 1, 0, '#dc2626', 2, 1, 0, 0),
(4, 'evacuated', 'Evacuated', 'Evacuated', 0, 0, 0, '#16a34a', 3, 1, 0, 0);

-- ----------------------------------------------------------------------------
-- Table structure for `member_vulnerable_groups`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `member_vulnerable_groups`;
CREATE TABLE `member_vulnerable_groups` (
  `id` int NOT NULL AUTO_INCREMENT,
  `member_id` varchar(255) NOT NULL,
  `vulnerable_group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_mvg_member_group` (`member_id`,`vulnerable_group_id`),
  KEY `idx_mvg_group` (`vulnerable_group_id`),
  CONSTRAINT `fk_mvg_group` FOREIGN KEY (`vulnerable_group_id`) REFERENCES `vulnerable_groups` (`vulnerable_group_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_mvg_member` FOREIGN KEY (`member_id`) REFERENCES `household_members` (`member_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=447 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `member_vulnerable_groups` (22 rows)
INSERT INTO `member_vulnerable_groups` (`id`, `member_id`, `vulnerable_group_id`) VALUES
(425, 'HM-0001-1', 1),
(426, 'HM-0001-2', 1),
(427, 'HM-0002-1', 3),
(445, 'HM-0002-3', 2),
(446, 'HM-0002-4', 2),
(428, 'HM-0003-2', 4),
(429, 'HM-0004-2', 2),
(430, 'HM-0005-1', 1),
(432, 'HM-0005-2', 1),
(431, 'HM-0005-2', 3),
(434, 'HM-0006-1', 1),
(433, 'HM-0006-1', 3),
(436, 'HM-0007-2', 2),
(435, 'HM-0007-2', 3),
(437, 'HM-0008-2', 4),
(438, 'HM-0009-1', 1),
(439, 'HM-0009-2', 2),
(440, 'HM-0011-1', 3),
(441, 'HM-0012-1', 4),
(442, 'HM-0012-2', 2),
(443, 'HM-0013-1', 3),
(444, 'HM-0014-2', 2);

-- ----------------------------------------------------------------------------
-- Table structure for `migrations`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `migrations`;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) DEFAULT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `migrations` (20 rows)
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2026_10_31_000001_finalize_resq_shared_modules', 1),
(2, '2026_10_31_000002_reconcile_resq_owned_lookup_catalogs', 2),
(3, '2026_10_31_000003_enforce_consolidated_resq_references', 3),
(4, '2026_10_31_000004_link_resq_damage_and_audit_actors', 4),
(5, '2026_11_01_000001_create_disaster_type_severity_catalog', 5),
(6, '2026_11_01_000002_rank_disaster_severity_keys', 6),
(7, '2026_11_01_000003_normalize_disaster_severity_keys', 7),
(8, '2026_11_11_000002_correct_confirmed_hq_account_roles', 8),
(9, '2026_12_10_000001_create_comment_tables', 9),
(10, '2026_12_12_000001_drop_assigned_center_id_from_users_table', 10),
(11, '2026_12_12_000002_normalize_user_security_questions_table', 11),
(12, '2026_12_12_000003_drop_name_from_users_table', 12),
(13, '2026_12_12_000004_drop_email_verified_at_from_users_table', 13),
(14, '2026_12_12_000005_normalize_roles_and_permissions_tables', 14),
(15, '2026_12_12_000006_drop_redundant_columns_from_households_table', 15),
(16, '2026_12_12_000007_normalize_household_members_table', 16),
(17, '2026_12_12_000008_normalize_addresses_table', 17),
(18, '2026_12_12_000009_normalize_evacuation_centers_table', 18),
(19, '2026_12_12_000010_normalize_resource_requests_table', 19),
(20, '2026_11_12_000001_restore_mobile_member_status_catalog', 20);

-- ----------------------------------------------------------------------------
-- Table structure for `notification_channels`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `notification_channels`;
CREATE TABLE `notification_channels` (
  `channel_id` int NOT NULL,
  `channel_key` varchar(50) NOT NULL,
  `channel_label` varchar(100) NOT NULL,
  PRIMARY KEY (`channel_id`),
  UNIQUE KEY `uk_notification_channels_key` (`channel_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `notification_channels` (3 rows)
INSERT INTO `notification_channels` (`channel_id`, `channel_key`, `channel_label`) VALUES
(1, 'sms', 'SMS'),
(2, 'push', 'Push Notification'),
(3, 'both', 'SMS & Push');

-- ----------------------------------------------------------------------------
-- Table structure for `notification_logs`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `notification_logs`;
CREATE TABLE `notification_logs` (
  `log_id` int NOT NULL AUTO_INCREMENT,
  `notification_id` int NOT NULL,
  `household_id` varchar(255) DEFAULT NULL,
  `channel_id` int NOT NULL,
  `status_id` int NOT NULL,
  `sent_at` datetime DEFAULT NULL,
  `external_message_id` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`log_id`),
  KEY `idx_notif_logs_notif` (`notification_id`),
  KEY `idx_notif_logs_household` (`household_id`,`status_id`),
  KEY `idx_notif_logs_channel` (`channel_id`),
  KEY `idx_notif_logs_status` (`status_id`),
  CONSTRAINT `fk_notif_logs_channel` FOREIGN KEY (`channel_id`) REFERENCES `notification_channels` (`channel_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_notif_logs_household` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_notif_logs_notif` FOREIGN KEY (`notification_id`) REFERENCES `notifications` (`notif_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_notif_logs_status` FOREIGN KEY (`status_id`) REFERENCES `notification_statuses` (`status_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=130 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `notification_logs` (13 rows)
INSERT INTO `notification_logs` (`log_id`, `notification_id`, `household_id`, `channel_id`, `status_id`, `sent_at`, `external_message_id`) VALUES
(117, 18, 'HH-2026-0001', 1, 1, '2026-12-14 10:02:16', 'yLCAghiwiHYuZM6VjHuR0'),
(118, 18, 'HH-2026-0002', 1, 1, '2026-12-14 10:02:17', 'mwPxx7YSRQgDvwFLhlcIv'),
(119, 18, 'HH-2026-0003', 1, 1, '2026-12-14 10:02:18', 't5e19YQUxTTGom0qEz7gj'),
(120, 18, 'HH-2026-0004', 1, 1, '2026-12-14 10:02:19', 'h8rGyQBzVuXkaU-BamPMS'),
(121, 18, 'HH-2026-0005', 1, 1, '2026-12-14 10:02:20', 'Te9DMLsR2LvYNYgJBcNzu'),
(122, 18, 'HH-2026-0006', 1, 1, '2026-12-14 10:02:21', '4_3F6Yt4AuDoo51OUzOx8'),
(123, 18, 'HH-2026-0007', 1, 1, '2026-12-14 10:02:22', '2K9Rg5JDWvPkYdQc2ssLv'),
(124, 18, 'HH-2026-0008', 1, 1, '2026-12-14 10:02:23', 'y3WcMb_SSI3dfGhret9Qr'),
(125, 18, 'HH-2026-0009', 1, 1, '2026-12-14 10:02:24', 'LRBFK6-PdbMoFXJxf7WRm'),
(126, 18, 'HH-2026-0011', 1, 1, '2026-12-14 10:02:25', 'JMu_mDoctUqpbCE0zPfsB'),
(127, 18, 'HH-2026-0012', 1, 1, '2026-12-14 10:02:26', 'HWqvdZKk_iheqAmYlQB85'),
(128, 18, 'HH-2026-0013', 1, 1, '2026-12-14 10:02:28', '-CwmVmL_3PSZcKzxb567S'),
(129, 18, 'HH-2026-0014', 1, 1, '2026-12-14 10:02:29', '6pWHZ9lTHDxh05QR8zULa');

-- ----------------------------------------------------------------------------
-- Table structure for `notification_recipients`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `notification_recipients`;
CREATE TABLE `notification_recipients` (
  `id` int NOT NULL AUTO_INCREMENT,
  `notification_id` int NOT NULL,
  `household_id` varchar(255) DEFAULT NULL,
  `acknowledged_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_notif_recip_notif_hh` (`notification_id`,`household_id`),
  KEY `idx_notif_recip_household` (`household_id`),
  CONSTRAINT `fk_notif_recip_household` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_notif_recip_notif` FOREIGN KEY (`notification_id`) REFERENCES `notifications` (`notif_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=492 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `notification_recipients` (13 rows)
INSERT INTO `notification_recipients` (`id`, `notification_id`, `household_id`, `acknowledged_at`) VALUES
(479, 18, 'HH-2026-0001', NULL),
(480, 18, 'HH-2026-0002', NULL),
(481, 18, 'HH-2026-0003', NULL),
(482, 18, 'HH-2026-0004', NULL),
(483, 18, 'HH-2026-0005', NULL),
(484, 18, 'HH-2026-0006', NULL),
(485, 18, 'HH-2026-0007', NULL),
(486, 18, 'HH-2026-0008', NULL),
(487, 18, 'HH-2026-0009', NULL),
(488, 18, 'HH-2026-0011', NULL),
(489, 18, 'HH-2026-0012', NULL),
(490, 18, 'HH-2026-0013', NULL),
(491, 18, 'HH-2026-0014', NULL);

-- ----------------------------------------------------------------------------
-- Table structure for `notification_statuses`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `notification_statuses`;
CREATE TABLE `notification_statuses` (
  `status_id` int NOT NULL,
  `status_key` varchar(50) NOT NULL,
  `status_label` varchar(100) NOT NULL,
  PRIMARY KEY (`status_id`),
  UNIQUE KEY `uk_notification_statuses_key` (`status_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `notification_statuses` (5 rows)
INSERT INTO `notification_statuses` (`status_id`, `status_key`, `status_label`) VALUES
(1, 'sent', 'Sent'),
(2, 'failed', 'Failed'),
(3, 'pending', 'Pending'),
(4, 'scheduled', 'Scheduled'),
(5, 'cancelled', 'Cancelled');

-- ----------------------------------------------------------------------------
-- Table structure for `notifications`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `notifications`;
CREATE TABLE `notifications` (
  `notif_id` int NOT NULL AUTO_INCREMENT,
  `message` text,
  `sent_by` varchar(255) DEFAULT NULL,
  `evacuation_event_id` varchar(255) DEFAULT NULL,
  `evacuation_center_id` varchar(255) DEFAULT NULL,
  `scheduled_at` datetime DEFAULT NULL,
  `is_recurring` tinyint(1) NOT NULL DEFAULT '0',
  `recurrence_type_id` int DEFAULT NULL,
  `recurrence_end_at` datetime DEFAULT NULL,
  `last_sent_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `channel` varchar(50) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `target_filter` varchar(50) DEFAULT NULL,
  `source_key` varchar(120) DEFAULT NULL,
  `onesignal_id` varchar(36) DEFAULT NULL,
  `onesignal_ids_json` json DEFAULT NULL,
  `feed_payload_json` json DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`notif_id`),
  UNIQUE KEY `resq_notification_source_unique` (`source_key`),
  KEY `idx_notifications_sched` (`status`,`scheduled_at`),
  KEY `idx_notifications_event` (`evacuation_event_id`,`created_at`),
  KEY `idx_notifications_center` (`evacuation_center_id`,`created_at`),
  KEY `idx_notifications_sent_by` (`sent_by`),
  KEY `idx_notifications_recurrence` (`recurrence_type_id`),
  CONSTRAINT `fk_notifications_center` FOREIGN KEY (`evacuation_center_id`) REFERENCES `evacuation_centers` (`evacuation_center_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_notifications_event` FOREIGN KEY (`evacuation_event_id`) REFERENCES `disaster_events` (`event_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_notifications_recurrence` FOREIGN KEY (`recurrence_type_id`) REFERENCES `recurrence_types` (`type_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_notifications_sender` FOREIGN KEY (`sent_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `notifications` (12 rows)
INSERT INTO `notifications` (`notif_id`, `message`, `sent_by`, `evacuation_event_id`, `evacuation_center_id`, `scheduled_at`, `is_recurring`, `recurrence_type_id`, `recurrence_end_at`, `last_sent_at`, `created_at`, `channel`, `status`, `target_filter`, `source_key`, `onesignal_id`, `onesignal_ids_json`, `feed_payload_json`, `title`) VALUES
(1, 'TO THE LEFT TO THE RIGHT', 'USR-CHAIR-0001', NULL, NULL, NULL, 0, NULL, NULL, '2026-11-07 14:26:38', '2026-11-07 14:26:38', 'onesignal', 'sent', 'barangay_wide', 'broadcast-1', '9049589b-6e70-4dae-9234-b3a6aa40f009', '[\"9049589b-6e70-4dae-9234-b3a6aa40f009\"]', NULL, NULL),
(2, 'TO THE LEFT TO THE RIGHT - updated', 'USR-CHAIR-0001', NULL, NULL, NULL, 0, NULL, NULL, '2026-11-07 14:43:07', '2026-11-07 14:43:07', 'onesignal', 'sent', 'barangay_wide', 'broadcast-2', '20e91479-232a-447c-b068-43db41d8844c', '[\"20e91479-232a-447c-b068-43db41d8844c\"]', NULL, NULL),
(6, 'EVATRACK ADVISORY: Evacuation Center Status & Redirection Directive.\n\nRECOMMENDED SHELTERS: Please proceed to Mambaling Barangay Gymnasium / Covered Court (0% occupied, space available), Mambaling Barangay Hall (0% occupied, space available), Alaska Elementary School (0% occupied, space available).', 'EAD-2026-ADMIN1', 'EVT-20261107-7701', NULL, NULL, 0, NULL, NULL, '2026-11-07 15:06:22', '2026-11-07 15:06:22', 'both', 'sent', 'not_evacuated', NULL, NULL, NULL, NULL, NULL),
(7, 'EVATRACK ADVISORY: Evacuation Center Status & Redirection Directive.\n\nRECOMMENDED SHELTERS: Please proceed to Mambaling Barangay Gymnasium / Covered Court (0% occupied, space available), Mambaling Barangay Hall (0% occupied, space available), Alaska Elementary School (0% occupied, space available).', 'EAD-2026-ADMIN1', 'EVT-20261107-7701', NULL, NULL, 0, NULL, NULL, '2026-11-07 15:07:41', '2026-11-07 15:07:41', 'both', 'sent', 'not_evacuated', NULL, NULL, NULL, NULL, NULL),
(12, 'Evacuate Now!\n\nPlease refer to the center status.\n\nCENTER STATUS: Mambaling Elementary School (5% occupied, space available), Mambaling Barangay Gymnasium / Covered Court (1% occupied, space available), Mambaling Barangay Hall (0% occupied, space available), Alaska Elementary School (4% occupied, space available), Mambaling National High School (1% occupied, space available).', 'EAD-2026-ADMIN1', 'EVT-20261108-9791', NULL, NULL, 0, NULL, NULL, '2026-11-12 09:39:19', '2026-11-12 09:39:19', 'both', 'sent', 'not_evacuated', NULL, NULL, NULL, NULL, NULL),
(13, 'CENTER STATUS: Mambaling Elementary School (5% occupied, space available), Mambaling Barangay Gymnasium / Covered Court (1% occupied, space available), Mambaling Barangay Hall (0% occupied, space available), Alaska Elementary School (4% occupied, space available), Mambaling National High School (1% occupied, space available).', 'EAD-2026-ADMIN1', 'EVT-20261108-9791', NULL, NULL, 0, NULL, NULL, '2026-11-12 10:37:49', '2026-11-12 10:37:49', 'both', 'sent', 'all', NULL, NULL, NULL, NULL, NULL),
(14, 'THERE IS A BAGYO COMING', 'EAD-2026-ADMIN1', 'EVT-20261108-9791', NULL, NULL, 0, NULL, NULL, '2026-11-12 12:36:20', '2026-11-12 12:36:20', 'both', 'sent', 'all', NULL, NULL, NULL, NULL, NULL),
(15, 'There is a strong storm coming in our City. Please prepare', 'EAD-2026-ADMIN1', NULL, NULL, NULL, 0, NULL, NULL, NULL, '2026-12-13 01:48:57', 'both', 'pending', 'not_evacuated', NULL, NULL, NULL, NULL, NULL),
(16, 'There is a strong storm coming in our City. Please prepare', 'EAD-2026-ADMIN1', NULL, NULL, NULL, 0, NULL, NULL, NULL, '2026-12-13 01:49:37', 'both', 'pending', 'not_evacuated', NULL, NULL, NULL, NULL, NULL),
(17, 'There is a strong storm coming in our City. Please prepare', 'EAD-2026-ADMIN1', NULL, NULL, NULL, 0, NULL, NULL, NULL, '2026-12-13 01:50:17', 'both', 'pending', 'all', NULL, NULL, NULL, NULL, NULL),
(18, 'Heavy Rainfall! Please evacuate to the nearest evacuation center\n\nEVACUATION CENTER STATUS:\n• Mambaling Elementary School — 0/150 occupied | 150 available | Available\n• Mambaling Barangay Gymnasium / Covered Court — 0/400 occupied | 400 available | Available\n• Mambaling Barangay Hall — 0/100 occupied | 100 available | Available\n• Alaska Elementary School — 0/250 occupied | 250 available | Available\n• Gymnasium — 0/100 occupied | 100 available | Available\n• Mambaling National High School — 0/350 occupied | 350 available | Available', 'EAD-2026-ADMIN1', 'EVT-20261213-PP4G2E', NULL, NULL, 0, NULL, NULL, '2026-12-14 10:02:29', '2026-12-14 10:02:14', 'both', 'sent', 'all', NULL, NULL, NULL, NULL, NULL),
(19, 'Instruction for demonstration only', 'USR-OPS-0001', NULL, NULL, NULL, 0, NULL, NULL, NULL, '2026-12-14 18:49:45', 'onesignal', 'sent', 'selected_puroks', 'broadcast-4', '9b9cca4d-bdc7-4d2c-bb54-c8470a6ef5ca', '[\"9b9cca4d-bdc7-4d2c-bb54-c8470a6ef5ca\"]', NULL, NULL);

-- ----------------------------------------------------------------------------
-- Table structure for `occupations`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `occupations`;
CREATE TABLE `occupations` (
  `occuaption_id` int NOT NULL,
  `occupation_id` int GENERATED ALWAYS AS (`occuaption_id`) VIRTUAL COMMENT 'Clean alias for misspelled occuaption_id',
  `occupation_name` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`occuaption_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `occupations` (43 rows)
INSERT INTO `occupations` (`occuaption_id`, `occupation_name`) VALUES
(2, 'Engineer'),
(3, 'Farmer'),
(4, 'Tricycle Driver'),
(5, 'Nurse'),
(6, 'Researcher'),
(7, 'Housewife'),
(8, 'student'),
(9, 'Software Engineer'),
(10, 'N/A'),
(11, 'Carpenter'),
(12, 'Vendor'),
(13, 'Fisherman'),
(14, 'Accountant'),
(15, 'Dressmaker'),
(16, 'Driver'),
(17, 'Electrician'),
(18, 'Mechanic'),
(19, 'Sales Agent'),
(20, 'Construction Worker'),
(21, 'Clerk'),
(22, 'Security Guard'),
(23, 'Laundry Worker'),
(24, 'IT Specialist'),
(25, 'Cook'),
(26, 'Plumber'),
(27, 'Store Manager'),
(28, 'Retired'),
(29, 'Teacher'),
(30, 'Freelancer'),
(31, 'Online Seller'),
(32, 'IT Developer'),
(33, 'Actress'),
(34, 'Call Center Agent'),
(35, 'None'),
(36, 'Cashier'),
(37, 'Sari-Sari Store Owner'),
(38, 'IT Support'),
(39, 'Pensioner'),
(40, 'Homemaker'),
(41, 'Baker'),
(42, 'Technician'),
(43, 'Tailor'),
(44, 'IT Professional');

-- ----------------------------------------------------------------------------
-- Table structure for `official_advisories`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `official_advisories`;
CREATE TABLE `official_advisories` (
  `advisory_id` int NOT NULL AUTO_INCREMENT,
  `source` varchar(16) NOT NULL,
  `fingerprint` varchar(64) NOT NULL,
  `title` varchar(255) NOT NULL,
  `body` text,
  `source_url` text,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`advisory_id`),
  UNIQUE KEY `uk_official_advisories_fingerprint` (`fingerprint`),
  KEY `idx_official_advisories_created` (`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `offline_packs`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `offline_packs`;
CREATE TABLE `offline_packs` (
  `version` varchar(64) NOT NULL,
  `bbox` json NOT NULL,
  `style_url` varchar(500) NOT NULL,
  `size_bytes` bigint unsigned NOT NULL,
  `checksum` char(64) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `pack_format` varchar(32) NOT NULL DEFAULT 'mbtiles_zip',
  PRIMARY KEY (`version`),
  KEY `offline_packs_active_version_index` (`is_active`,`version`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `operational_sequences`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `operational_sequences`;
CREATE TABLE `operational_sequences` (
  `sequence_key` varchar(255) NOT NULL,
  `next_value` bigint unsigned NOT NULL,
  `sequence_prefix` varchar(120) DEFAULT NULL,
  PRIMARY KEY (`sequence_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `operational_sequences` (17 rows)
INSERT INTO `operational_sequences` (`sequence_key`, `next_value`, `sequence_prefix`) VALUES
('incident_archives', 3, NULL),
('numeric_device_tokens', 18, NULL),
('numeric_device_tracking_logs', 22, NULL),
('numeric_disaster_broadcasts', 5, NULL),
('numeric_geotagged_locations', 5, NULL),
('numeric_household_disasters', 2, NULL),
('numeric_rescue_teams', 11, NULL),
('numeric_responder_assignments', 3, NULL),
('numeric_responders', 2000049, NULL),
('numeric_situation_reports', 4, NULL),
('sitrep-series:20261108', 8, NULL),
('sitrep-series:20261206', 18, NULL),
('sitrep-series:20261213', 17, NULL),
('sitrep-series:20261214', 9, NULL),
('sitrep-series:global', 2, NULL),
('tracking_ref_20261206', 3, NULL),
('tracking_ref_20261214', 8, NULL);

-- ----------------------------------------------------------------------------
-- Table structure for `password_reset_requests`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `password_reset_requests`;
CREATE TABLE `password_reset_requests` (
  `request_id` char(36) NOT NULL,
  `user_id` varchar(255) DEFAULT NULL,
  `login_value` varchar(255) DEFAULT NULL,
  `verification_method` enum('previous_password','security_questions','sms_otp') NOT NULL,
  `token_hash` varchar(255) DEFAULT NULL,
  `failed_attempts` tinyint unsigned NOT NULL DEFAULT '0',
  `expires_at` timestamp NOT NULL,
  `verified_at` timestamp NULL DEFAULT NULL,
  `consumed_at` timestamp NULL DEFAULT NULL,
  `requested_ip` varchar(45) DEFAULT NULL,
  `user_agent` text,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `otp_subject_key` char(64) DEFAULT NULL,
  `household_id` varchar(255) DEFAULT NULL,
  `code_hash` varchar(255) DEFAULT NULL,
  `sent_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`request_id`),
  UNIQUE KEY `password_reset_requests_token_hash_unique` (`token_hash`),
  UNIQUE KEY `resq_otp_subject_unique` (`otp_subject_key`),
  KEY `password_reset_requests_user_id_consumed_at_index` (`user_id`,`consumed_at`),
  KEY `password_reset_requests_expires_at_consumed_at_index` (`expires_at`,`consumed_at`),
  KEY `resq_f282227758b5c771_fk` (`household_id`),
  CONSTRAINT `resq_2792ce2041a6b947_fk` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `resq_f282227758b5c771_fk` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `password_reset_tokens`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `permissions`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `permissions`;
CREATE TABLE `permissions` (
  `permission_id` int unsigned NOT NULL AUTO_INCREMENT,
  `permission_key` varchar(100) NOT NULL,
  `category` varchar(50) NOT NULL,
  `label` varchar(150) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`permission_id`),
  UNIQUE KEY `uk_permissions_key` (`permission_key`),
  KEY `idx_permissions_category` (`category`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `permissions` (12 rows)
INSERT INTO `permissions` (`permission_id`, `permission_key`, `category`, `label`, `created_at`, `updated_at`) VALUES
(1, 'module:dashboard', 'web_module', 'Dashboard', '2026-12-11 17:34:16', '2026-12-11 17:34:16'),
(2, 'module:geospatial_analytics', 'web_module', 'Geospatial & Analytics', '2026-12-11 17:34:16', '2026-12-11 17:34:16'),
(3, 'module:response_operations', 'web_module', 'Response Operations', '2026-12-11 17:34:16', '2026-12-11 17:34:16'),
(4, 'module:resources_requests', 'web_module', 'Resource Requests', '2026-12-11 17:34:16', '2026-12-11 17:34:16'),
(5, 'module:reports_documentation', 'web_module', 'Reports & Documentation', '2026-12-11 17:34:16', '2026-12-11 17:34:16'),
(6, 'module:personnel_access', 'web_module', 'Personnel & Access Management', '2026-12-11 17:34:16', '2026-12-11 17:34:16'),
(7, 'module:profile', 'web_module', 'Profile', '2026-12-11 17:34:16', '2026-12-11 17:34:16'),
(8, 'module:notifications', 'web_module', 'Notifications', '2026-12-11 17:34:16', '2026-12-11 17:34:16'),
(9, 'module:inquiries', 'web_module', 'Landing Inquiries', '2026-12-11 17:34:16', '2026-12-11 17:34:16'),
(10, 'module:field_assignments', 'web_module', 'Field Assignments', '2026-12-11 17:34:16', '2026-12-11 17:34:16'),
(11, 'capability:manage_personnel', 'capability', 'Manage Personnel', '2026-12-11 17:34:16', '2026-12-11 17:34:16'),
(12, 'capability:approve_requests', 'capability', 'Approve Requests', '2026-12-11 17:34:16', '2026-12-11 17:34:16');

-- ----------------------------------------------------------------------------
-- Table structure for `personal_access_tokens`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `personal_access_tokens`;
CREATE TABLE `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_id` varchar(255) DEFAULT NULL,
  `tokenable_type` varchar(255) DEFAULT NULL,
  `name` text NOT NULL,
  `token` varchar(64) DEFAULT NULL,
  `abilities` text,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB AUTO_INCREMENT=245 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- (Transient runtime data skipped for `personal_access_tokens`)

-- ----------------------------------------------------------------------------
-- Table structure for `property_damage_levels`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `property_damage_levels`;
CREATE TABLE `property_damage_levels` (
  `damage_key` varchar(80) NOT NULL,
  `label` varchar(255) NOT NULL,
  `sort_order` int unsigned NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`damage_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `property_damage_levels` (5 rows)
INSERT INTO `property_damage_levels` (`damage_key`, `label`, `sort_order`, `is_active`) VALUES
('completely_destroyed', 'Destroyed', 3, 1),
('major_damage', 'Major', 2, 1),
('minor_damage', 'Minor', 1, 1),
('no_damage', 'None', 0, 1),
('not_yet_assessed', 'Not assessed', 4, 1);

-- ----------------------------------------------------------------------------
-- Table structure for `provinces`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `provinces`;
CREATE TABLE `provinces` (
  `province_id` int NOT NULL,
  `province_code` varchar(20) DEFAULT NULL,
  `province_name` varchar(100) DEFAULT NULL,
  `region_id` int NOT NULL,
  PRIMARY KEY (`province_id`),
  UNIQUE KEY `uk_provinces_code` (`province_code`),
  KEY `idx_provinces_region` (`region_id`),
  CONSTRAINT `fk_provinces_region` FOREIGN KEY (`region_id`) REFERENCES `regions` (`region_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `provinces` (7 rows)
INSERT INTO `provinces` (`province_id`, `province_code`, `province_name`, `region_id`) VALUES
(1, '0722', 'Cebu', 1),
(3, NULL, 'Bohol', 1),
(4, NULL, 'Iloilo', 3),
(5, NULL, 'Aklan', 3),
(6, NULL, 'Metro Manila', 4),
(7, NULL, 'Davao Del Sur', 5),
(8, NULL, 'Davao Del Norte', 5);

-- ----------------------------------------------------------------------------
-- Table structure for `purok_boundaries`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `purok_boundaries`;
CREATE TABLE `purok_boundaries` (
  `purok_id` int NOT NULL,
  `geometry_json` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `source` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`purok_id`),
  CONSTRAINT `resq_f1a504a4e34ddae2_fk` FOREIGN KEY (`purok_id`) REFERENCES `puroks` (`purok_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `puroks`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `puroks`;
CREATE TABLE `puroks` (
  `purok_id` int NOT NULL,
  `purok_name` varchar(100) DEFAULT NULL,
  `sitio_id` int NOT NULL,
  PRIMARY KEY (`purok_id`),
  KEY `idx_puroks_sitio` (`sitio_id`),
  CONSTRAINT `fk_puroks_sitio` FOREIGN KEY (`sitio_id`) REFERENCES `sitios` (`sitio_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `puroks` (50 rows)
INSERT INTO `puroks` (`purok_id`, `purok_name`, `sitio_id`) VALUES
(1, 'Purok 1', 1),
(2, 'Purok 2', 1),
(3, 'Purok 3', 1),
(4, 'Purok 1', 2),
(5, 'Purok 2', 2),
(6, 'Purok 3', 2),
(7, 'Purok 4', 2),
(8, 'Purok 1', 3),
(9, 'Purok 2', 3),
(10, 'Purok 3', 3),
(11, 'Purok 1', 4),
(12, 'Purok 2', 4),
(13, 'Purok 3', 4),
(14, 'Purok 4', 4),
(15, 'Purok 1', 5),
(16, 'Purok 2', 5),
(17, 'Purok 3', 5),
(18, 'Purok 4', 5),
(19, 'Purok 5', 5),
(20, 'Purok 1', 6),
(21, 'Purok 2', 6),
(22, 'Purok 3', 6),
(23, 'Purok 4', 6),
(24, 'Purok 1', 7),
(25, 'Purok 2', 7),
(26, 'Purok 3', 7),
(27, 'Purok 1', 8),
(28, 'Purok 2', 8),
(29, 'Purok 3', 8),
(30, 'Purok 4', 8),
(31, 'Purok 1', 9),
(32, 'Purok 2', 9),
(33, 'Purok 3', 9),
(34, 'Purok 1', 10),
(35, 'Purok 2', 10),
(36, 'Purok 3', 10),
(37, 'Purok 4', 10),
(38, 'Purok 1', 11),
(39, 'Purok 2', 11),
(40, 'Purok 3', 11),
(41, 'Purok 1', 12),
(42, 'Purok 2', 12),
(43, 'Purok 3', 12),
(44, 'Purok 1', 13),
(45, 'Purok 2', 13),
(46, 'Purok 3', 13),
(47, 'Purok 4', 13),
(48, 'Purok 1', 14),
(49, 'Purok 2', 14),
(50, 'Purok 3', 14);

-- ----------------------------------------------------------------------------
-- Table structure for `realtime_outbox`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `realtime_outbox`;
CREATE TABLE `realtime_outbox` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `topics` text NOT NULL,
  `available_at` int unsigned NOT NULL,
  `claim_token` char(36) DEFAULT NULL,
  `claimed_until` int unsigned DEFAULT NULL,
  `attempts` int unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `delivered_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `realtime_outbox_pending` (`delivered_at`,`available_at`,`id`),
  KEY `realtime_outbox_claim_token_index` (`claim_token`)
) ENGINE=InnoDB AUTO_INCREMENT=514 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- (Transient runtime data skipped for `realtime_outbox`)

-- ----------------------------------------------------------------------------
-- Table structure for `recurrence_types`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `recurrence_types`;
CREATE TABLE `recurrence_types` (
  `type_id` int NOT NULL AUTO_INCREMENT,
  `type_key` varchar(50) NOT NULL,
  `type_label` varchar(100) NOT NULL,
  PRIMARY KEY (`type_id`),
  UNIQUE KEY `uk_recurrence_types_key` (`type_key`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `recurrence_types` (4 rows)
INSERT INTO `recurrence_types` (`type_id`, `type_key`, `type_label`) VALUES
(1, 'hourly', 'Hourly'),
(2, 'daily', 'Daily'),
(3, 'weekly', 'Weekly'),
(4, 'custom', 'Custom Interval');

-- ----------------------------------------------------------------------------
-- Table structure for `regions`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `regions`;
CREATE TABLE `regions` (
  `region_id` int NOT NULL,
  `region_code` varchar(20) DEFAULT NULL,
  `region_name` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`region_id`),
  UNIQUE KEY `uk_regions_code` (`region_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `regions` (4 rows)
INSERT INTO `regions` (`region_id`, `region_code`, `region_name`) VALUES
(1, '07', 'Central Visayas (Region VII)'),
(3, NULL, 'Western Visayas (Region VI)'),
(4, NULL, 'National Capital Region (NCR)'),
(5, NULL, 'Davao Region (Region XI)');

-- ----------------------------------------------------------------------------
-- Table structure for `relationships`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `relationships`;
CREATE TABLE `relationships` (
  `relationship_id` int NOT NULL AUTO_INCREMENT,
  `relationship_key` varchar(50) DEFAULT NULL,
  `relationship_label` varchar(100) DEFAULT NULL,
  `is_head` tinyint(1) NOT NULL DEFAULT '0',
  `is_immediate_family` tinyint(1) NOT NULL DEFAULT '0',
  `can_report_for_household` tinyint(1) NOT NULL DEFAULT '0',
  `sort_order` smallint unsigned NOT NULL DEFAULT '999',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`relationship_id`),
  UNIQUE KEY `uk_relationship_key` (`relationship_key`)
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `relationships` (38 rows)
INSERT INTO `relationships` (`relationship_id`, `relationship_key`, `relationship_label`, `is_head`, `is_immediate_family`, `can_report_for_household`, `sort_order`, `is_active`) VALUES
(1, 'head', 'Head of Household', 1, 1, 1, 10, 1),
(2, 'spouse', 'Spouse', 0, 1, 1, 20, 1),
(3, 'child', 'Child', 0, 0, 0, 999, 1),
(4, 'parent', 'Parent', 0, 0, 0, 999, 1),
(5, 'sibling', 'Sibling', 0, 0, 0, 999, 1),
(6, 'other', 'Other Relative', 0, 0, 0, 999, 1),
(7, 'partner', 'Live-in Partner', 0, 1, 1, 25, 1),
(8, 'son', 'Son', 0, 1, 0, 31, 1),
(9, 'daughter', 'Daughter', 0, 1, 0, 32, 1),
(10, 'stepson', 'Stepson', 0, 1, 0, 33, 1),
(11, 'stepdaughter', 'Stepdaughter', 0, 1, 0, 34, 1),
(12, 'adopted_child', 'Adopted Child', 0, 1, 0, 35, 1),
(13, 'foster_child', 'Foster Child', 0, 1, 0, 36, 1),
(14, 'father', 'Father', 0, 1, 1, 40, 1),
(15, 'mother', 'Mother', 0, 1, 1, 41, 1),
(16, 'stepfather', 'Stepfather', 0, 1, 0, 42, 1),
(17, 'stepmother', 'Stepmother', 0, 1, 0, 43, 1),
(18, 'grandfather', 'Grandfather', 0, 0, 0, 50, 1),
(19, 'grandmother', 'Grandmother', 0, 0, 0, 51, 1),
(20, 'grandson', 'Grandson', 0, 0, 0, 52, 1),
(21, 'granddaughter', 'Granddaughter', 0, 0, 0, 53, 1),
(22, 'brother', 'Brother', 0, 1, 0, 60, 1),
(23, 'sister', 'Sister', 0, 1, 0, 61, 1),
(24, 'brother_in_law', 'Brother-in-law', 0, 0, 0, 62, 1),
(25, 'sister_in_law', 'Sister-in-law', 0, 0, 0, 63, 1),
(26, 'father_in_law', 'Father-in-law', 0, 0, 0, 64, 1),
(27, 'mother_in_law', 'Mother-in-law', 0, 0, 0, 65, 1),
(28, 'uncle', 'Uncle', 0, 0, 0, 70, 1),
(29, 'aunt', 'Aunt', 0, 0, 0, 71, 1),
(30, 'nephew', 'Nephew', 0, 0, 0, 72, 1),
(31, 'niece', 'Niece', 0, 0, 0, 73, 1),
(32, 'cousin', 'Cousin', 0, 0, 0, 74, 1),
(33, 'guardian', 'Legal Guardian', 0, 0, 1, 80, 1),
(34, 'ward', 'Ward / Foster Child', 0, 0, 0, 81, 1),
(35, 'household_help', 'Household Help / Kasambahay', 0, 0, 0, 90, 1),
(36, 'boarder', 'Boarder / Bedspacer', 0, 0, 0, 91, 1),
(38, 'non_relative', 'Non-relative', 0, 0, 0, 93, 1),
(39, 'unknown', 'Not Specified', 0, 0, 0, 999, 1);

-- ----------------------------------------------------------------------------
-- Table structure for `remembered_devices`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `remembered_devices`;
CREATE TABLE `remembered_devices` (
  `remembered_device_id` char(36) NOT NULL,
  `user_id` varchar(255) NOT NULL,
  `token_hash` varchar(255) NOT NULL,
  `device_name` varchar(150) DEFAULT NULL,
  `platform` varchar(30) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NOT NULL,
  `revoked_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`remembered_device_id`),
  UNIQUE KEY `remembered_devices_token_hash_unique` (`token_hash`),
  KEY `remembered_devices_user_id_revoked_at_index` (`user_id`,`revoked_at`),
  KEY `remembered_devices_expires_at_revoked_at_index` (`expires_at`,`revoked_at`),
  CONSTRAINT `resq_0e9a7f3f11c8990f_fk` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `report_idempotency`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `report_idempotency`;
CREATE TABLE `report_idempotency` (
  `scope` char(64) NOT NULL,
  `request_hash` char(64) NOT NULL,
  `response_status` smallint unsigned DEFAULT NULL,
  `response_body` longtext,
  `content_type` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `expires_at` timestamp NOT NULL,
  PRIMARY KEY (`scope`),
  KEY `report_idempotency_expires_at_index` (`expires_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `report_idempotency` (8 rows)
INSERT INTO `report_idempotency` (`scope`, `request_hash`, `response_status`, `response_body`, `content_type`, `expires_at`) VALUES
('111f24e3f507cdeed751210c02f2fa4e1406573bce1356cbb8414d4beda3afc6', 'b63757ddd7b44c1d197bd95bcc2699da66f6225d0b9a7b6a09497fc08c1a7c04', 201, '{\"message\":\"Family member status saved.\",\"data\":{\"status_log_id\":13,\"member_status\":{\"status_log_id\":13,\"member_id\":\"HM-0002-4\",\"member_name\":\"John Reyes\",\"status_id\":2,\"status_key\":\"unsafe\",\"status_label\":\"Unsafe\",\"notes\":null,\"submitted_at\":\"2026-12-14 19:39:04\",\"submitted_label\":\"Dec 14, 2026 7:39 PM\"}}}', 'application/json', '2026-12-21 19:39:04'),
('1b0dc3d594e403e7642d6714647ebbd9de7d0cbe53a7f3a4b18d505f0a95934f', '0d203519d338d2dd2a7532f81c17bada752efe9fb878a62751533303956089f2', 201, '{\"message\":\"Family member status saved.\",\"data\":{\"status_log_id\":17,\"member_status\":{\"status_log_id\":17,\"member_id\":\"HM-0002-4\",\"member_name\":\"John Reyes\",\"status_id\":1,\"status_key\":\"safe\",\"status_label\":\"Safe\",\"notes\":null,\"submitted_at\":\"2026-12-14 19:41:12\",\"submitted_label\":\"Dec 14, 2026 7:41 PM\"}}}', 'application/json', '2026-12-21 19:41:11'),
('40b4f31c99402de8b26d9907cf01a47e9baa0ee13101d25231441658f9e9d10e', '0d203519d338d2dd2a7532f81c17bada752efe9fb878a62751533303956089f2', 201, '{\"message\":\"Family member status saved.\",\"data\":{\"status_log_id\":15,\"member_status\":{\"status_log_id\":15,\"member_id\":\"HM-0002-4\",\"member_name\":\"John Reyes\",\"status_id\":1,\"status_key\":\"safe\",\"status_label\":\"Safe\",\"notes\":null,\"submitted_at\":\"2026-12-14 19:41:04\",\"submitted_label\":\"Dec 14, 2026 7:41 PM\"}}}', 'application/json', '2026-12-21 19:41:03'),
('7dd2cc628c445d8fd65fd5f3bbcea227f2fc141468ac51f766178c5ff164f907', 'af4b5d79ca19fda9886010b0564021e71886a3c9aad262c347f96feeb08a3c72', 201, '{\"message\":\"Resource request submitted for HQ validation.\",\"data\":{\"request_id\":\"RR-2026-3G5OXN\"}}', 'application/json', '2026-12-21 19:48:10'),
('9f22345e6ebaddde3535cc9ffa823585677785483809e9484846f80650e107bb', 'd937c7ec23be67acabde1fec9298ce1170e6650d6f5b18f560e4585c6b0d2023', 201, '{\"message\":\"Resource request submitted for HQ validation.\",\"data\":{\"request_id\":\"RR-2026-XBZMC5\"}}', 'application/json', '2026-12-22 11:10:55'),
('bfd704fe07a18024c761a18403892a679106b30cdbcb422151eea9557dafad10', '9ab98855921d81fbbfef89215017c0650eea2d876161e41129b4149e80cf6b11', 201, '{\"message\":\"Resource request submitted for HQ validation.\",\"data\":{\"request_id\":\"RR-2026-WNLHKD\"}}', 'application/json', '2026-12-21 19:50:07'),
('f028cc157ceb3b722faad4386afef4b98e3255ef1d64bdf4e2600a53d0420b3f', 'b01e36d7bf69cde9aea97316ad3f9bdbc1112cc4898f21c4be6dffe1ad00b5c3', 201, '{\"message\":\"Your status update saved.\",\"data\":{\"status_log_id\":9}}', 'application/json', '2026-12-21 19:38:32'),
('f0aece01423831e1e43602cccb7a83f1f93280c1a46c9686f2453efc031e008e', '477607e358b789497d08847b8979ac28f3208d9c979d6d3127c363c92531cc75', 201, '{\"message\":\"Family member status saved.\",\"data\":{\"status_log_id\":11,\"member_status\":{\"status_log_id\":11,\"member_id\":\"HM-0002-2\",\"member_name\":\"Angela Reyes\",\"status_id\":4,\"status_key\":\"evacuated\",\"status_label\":\"Evacuated\",\"notes\":null,\"submitted_at\":\"2026-12-14 19:38:48\",\"submitted_label\":\"Dec 14, 2026 7:38 PM\"}}}', 'application/json', '2026-12-21 19:38:48');

-- ----------------------------------------------------------------------------
-- Table structure for `request_validations`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `request_validations`;
CREATE TABLE `request_validations` (
  `validation_id` int NOT NULL AUTO_INCREMENT,
  `request_id` varchar(255) NOT NULL,
  `validation_status` varchar(30) NOT NULL,
  `validator_user_id` varchar(255) DEFAULT NULL,
  `validation_notes` text,
  `missing_information` text,
  `duplicate_request_id` varchar(255) DEFAULT NULL,
  `validated_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`validation_id`),
  KEY `idx_req_validations_request` (`request_id`),
  KEY `idx_req_validations_validator` (`validator_user_id`),
  KEY `resq_b6477439f5d5e08a_idx` (`request_id`,`created_at`),
  CONSTRAINT `fk_req_validations_request` FOREIGN KEY (`request_id`) REFERENCES `resource_requests` (`request_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_req_validations_validator` FOREIGN KEY (`validator_user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `request_validations` (20 rows)
INSERT INTO `request_validations` (`validation_id`, `request_id`, `validation_status`, `validator_user_id`, `validation_notes`, `missing_information`, `duplicate_request_id`, `validated_at`, `created_at`, `updated_at`) VALUES
(1, 'REQ-2026-EWMZ9Q', 'verified', 'USR-OPS-0001', 'Verified via Inspection Drawer', NULL, NULL, '2026-12-06 17:43:48', '2026-12-06 17:43:48', '2026-12-06 17:43:48'),
(2, 'REQ-2026-EWMZ9Q', 'forwarded', 'USR-OPS-0001', 'Verified via Inspection Drawer', NULL, NULL, '2026-12-06 17:43:51', '2026-12-06 17:43:51', '2026-12-06 17:43:51'),
(3, 'REQ-2026-RWFJYG', 'verified', 'USR-OPS-0001', 'Verified via Inspection Drawer', NULL, NULL, '2026-12-06 17:44:29', '2026-12-06 17:44:29', '2026-12-06 17:44:29'),
(4, 'REQ-2026-RWFJYG', 'forwarded', 'USR-OPS-0001', 'Verified via Inspection Drawer', NULL, NULL, '2026-12-06 17:44:31', '2026-12-06 17:44:31', '2026-12-06 17:44:31'),
(5, 'REQ-2026-VOSEUX', 'verified', 'USR-OPS-0001', 'Acknowledged via Inspection Drawer', NULL, NULL, '2026-12-14 16:44:24', '2026-12-14 16:44:24', '2026-12-14 16:44:24'),
(6, 'REQ-2026-VOSEUX', 'forwarded', 'USR-OPS-0001', 'Acknowledged via Inspection Drawer', NULL, NULL, '2026-12-14 16:44:27', '2026-12-14 16:44:27', '2026-12-14 16:44:27'),
(7, 'REQ-2026-L9YIPG', 'verified', 'USR-OPS-0001', 'Acknowledged via Inspection Drawer', NULL, NULL, '2026-12-14 16:44:58', '2026-12-14 16:44:58', '2026-12-14 16:44:58'),
(8, 'REQ-2026-L9YIPG', 'forwarded', 'USR-OPS-0001', 'Acknowledged via Inspection Drawer', NULL, NULL, '2026-12-14 16:45:00', '2026-12-14 16:45:00', '2026-12-14 16:45:00'),
(9, 'REQ-2026-L9YIPG', 'verified', 'USR-OPS-0001', 'Acknowledged via Inspection Drawer', NULL, NULL, '2026-12-14 16:46:03', '2026-12-14 16:46:03', '2026-12-14 16:46:03'),
(10, 'REQ-2026-L9YIPG', 'forwarded', 'USR-OPS-0001', 'Acknowledged via Inspection Drawer', NULL, NULL, '2026-12-14 16:46:04', '2026-12-14 16:46:04', '2026-12-14 16:46:04'),
(11, 'REQ-2026-XAAGND', 'verified', 'USR-OPS-0001', 'Acknowledged via Inspection Drawer', NULL, NULL, '2026-12-14 16:48:18', '2026-12-14 16:48:18', '2026-12-14 16:48:18'),
(12, 'REQ-2026-XAAGND', 'forwarded', 'USR-OPS-0001', 'Acknowledged via Inspection Drawer', NULL, NULL, '2026-12-14 16:48:21', '2026-12-14 16:48:21', '2026-12-14 16:48:21'),
(13, 'REQ-2026-01GSND', 'verified', 'USR-OPS-0001', 'Acknowledged via Inspection Drawer', NULL, NULL, '2026-12-14 16:48:53', '2026-12-14 16:48:54', '2026-12-14 16:48:54'),
(14, 'REQ-2026-01GSND', 'forwarded', 'USR-OPS-0001', 'Acknowledged via Inspection Drawer', NULL, NULL, '2026-12-14 16:48:56', '2026-12-14 16:48:56', '2026-12-14 16:48:56'),
(15, 'REQ-2026-Y4YTYU', 'verified', 'USR-OPS-0001', 'Acknowledged via Inspection Drawer', NULL, NULL, '2026-12-14 16:49:31', '2026-12-14 16:49:31', '2026-12-14 16:49:31'),
(16, 'REQ-2026-Y4YTYU', 'forwarded', 'USR-OPS-0001', 'Acknowledged via Inspection Drawer', NULL, NULL, '2026-12-14 16:49:34', '2026-12-14 16:49:34', '2026-12-14 16:49:34'),
(17, 'REQ-2026-PPJQ6U', 'verified', 'USR-OPS-0001', 'Acknowledged via Inspection Drawer', NULL, NULL, '2026-12-14 18:42:18', '2026-12-14 18:42:19', '2026-12-14 18:42:19'),
(18, 'REQ-2026-PPJQ6U', 'forwarded', 'USR-OPS-0001', 'Acknowledged via Inspection Drawer', NULL, NULL, '2026-12-14 18:42:20', '2026-12-14 18:42:20', '2026-12-14 18:42:20'),
(19, 'REQ-2026-GHCD6X', 'verified', 'USR-OPS-0001', 'Acknowledged via Inspection Drawer', NULL, NULL, '2026-12-14 18:57:36', '2026-12-14 18:57:36', '2026-12-14 18:57:36'),
(20, 'REQ-2026-GHCD6X', 'forwarded', 'USR-OPS-0001', 'Acknowledged via Inspection Drawer', NULL, NULL, '2026-12-14 18:57:38', '2026-12-14 18:57:38', '2026-12-14 18:57:38');

-- ----------------------------------------------------------------------------
-- Table structure for `rescue_criteria_contact_baselines`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `rescue_criteria_contact_baselines`;
CREATE TABLE `rescue_criteria_contact_baselines` (
  `event_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `household_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `no_contact` tinyint(1) NOT NULL,
  `captured_at` timestamp NOT NULL,
  PRIMARY KEY (`event_id`,`household_id`),
  KEY `resq_6f1f8b058f28b61c_fk` (`household_id`),
  CONSTRAINT `resq_6477cf95f637ff7a_fk` FOREIGN KEY (`event_id`) REFERENCES `disaster_events` (`event_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `resq_6f1f8b058f28b61c_fk` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `rescue_criteria_line_snapshots`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `rescue_criteria_line_snapshots`;
CREATE TABLE `rescue_criteria_line_snapshots` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `event_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `bucket_hour` int unsigned NOT NULL,
  `observed_at` timestamp NOT NULL,
  `impact_open` int unsigned NOT NULL,
  `household_total` int unsigned NOT NULL,
  `special_open` int unsigned NOT NULL,
  `vulnerable_total` int unsigned NOT NULL,
  `unreported_open` int unsigned NOT NULL,
  `member_total` int unsigned NOT NULL,
  `no_contact_open` int unsigned NOT NULL,
  `no_contact_total` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `rescue_priority_version` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `rescue_criteria_event_bucket_unique` (`event_id`,`bucket_hour`),
  KEY `resq_31d787d3b1908fca_fk` (`rescue_priority_version`),
  CONSTRAINT `resq_31d787d3b1908fca_fk` FOREIGN KEY (`rescue_priority_version`) REFERENCES `rescue_priority_settings` (`version`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `resq_bf9c5df1878e11ac_fk` FOREIGN KEY (`event_id`) REFERENCES `disaster_events` (`event_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `rescue_criteria_snapshots`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `rescue_criteria_snapshots`;
CREATE TABLE `rescue_criteria_snapshots` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `event_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `observed_at` timestamp NOT NULL,
  `impact` decimal(5,1) DEFAULT NULL,
  `special_needs` decimal(5,1) DEFAULT NULL,
  `unreported` decimal(5,1) DEFAULT NULL,
  `no_contact` decimal(5,1) DEFAULT NULL,
  `purok_count` int unsigned NOT NULL,
  `rescue_priority_version` bigint unsigned DEFAULT NULL,
  `definition_version` tinyint unsigned NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `rescue_criteria_snapshots_event_id_observed_at_unique` (`event_id`,`observed_at`),
  KEY `resq_5a227d93d486e431_fk` (`rescue_priority_version`),
  CONSTRAINT `resq_5a227d93d486e431_fk` FOREIGN KEY (`rescue_priority_version`) REFERENCES `rescue_priority_settings` (`version`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `resq_a925bd424181332c_fk` FOREIGN KEY (`event_id`) REFERENCES `disaster_events` (`event_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `rescue_priority_settings`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `rescue_priority_settings`;
CREATE TABLE `rescue_priority_settings` (
  `version` bigint unsigned NOT NULL AUTO_INCREMENT,
  `impact_weight` tinyint unsigned NOT NULL,
  `vulnerability_weight` tinyint unsigned NOT NULL,
  `unreported_weight` tinyint unsigned NOT NULL,
  `no_contact_weight` tinyint unsigned NOT NULL,
  `updated_by_user_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `change_reason` varchar(255) DEFAULT NULL,
  `high_percent` decimal(5,1) NOT NULL DEFAULT '40.0',
  `medium_percent` decimal(5,1) NOT NULL DEFAULT '20.0',
  `deploy_first_percent` decimal(5,1) NOT NULL DEFAULT '20.0',
  PRIMARY KEY (`version`),
  KEY `resq_68ee510152684dbb_fk` (`updated_by_user_id`),
  CONSTRAINT `resq_68ee510152684dbb_fk` FOREIGN KEY (`updated_by_user_id`) REFERENCES `users` (`user_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `rescue_teams`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `rescue_teams`;
CREATE TABLE `rescue_teams` (
  `team_id` int NOT NULL,
  `team_code` varchar(50) DEFAULT NULL,
  `team_name` varchar(100) DEFAULT NULL,
  `team_type` varchar(80) DEFAULT NULL,
  `assigned_purok_id` int DEFAULT NULL,
  `leader_responder_id` int DEFAULT NULL,
  `duty_status` varchar(30) NOT NULL DEFAULT 'available',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `base_name` varchar(120) DEFAULT NULL,
  `base_latitude` decimal(10,7) DEFAULT NULL,
  `base_longitude` decimal(10,7) DEFAULT NULL,
  PRIMARY KEY (`team_id`),
  UNIQUE KEY `uk_rescue_teams_code` (`team_code`),
  KEY `idx_rescue_teams_purok` (`assigned_purok_id`),
  KEY `idx_rescue_teams_leader` (`leader_responder_id`),
  CONSTRAINT `fk_rescue_teams_purok` FOREIGN KEY (`assigned_purok_id`) REFERENCES `puroks` (`purok_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `resq_b8b8912433edb420_fk` FOREIGN KEY (`leader_responder_id`) REFERENCES `responders` (`responder_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `rescue_teams` (10 rows)
INSERT INTO `rescue_teams` (`team_id`, `team_code`, `team_name`, `team_type`, `assigned_purok_id`, `leader_responder_id`, `duty_status`, `created_at`, `updated_at`, `base_name`, `base_latitude`, `base_longitude`) VALUES
(1, 'SRR', 'Search, Rescue and Retrieval Team', 'SRR', NULL, 2000000, 'available', '2026-11-03 20:02:59', '2026-11-03 20:03:14', NULL, NULL, NULL),
(2, 'HFAPS', 'Health, First Aid and Psychosocial Support Team', 'HFAPS', NULL, 2000006, 'available', '2026-11-03 20:02:59', '2026-12-14 18:55:47', 'Barangay Mambaling Hall', '10.2922220', '123.8763890'),
(3, 'ECM', 'Evacuation and Camp Management Team', 'ECM', NULL, 2000012, 'available', '2026-11-03 20:02:59', '2026-11-03 20:03:14', NULL, NULL, NULL),
(4, 'RDT', 'Relief Distribution Team', 'RDT', NULL, 2000018, 'available', '2026-11-03 20:02:59', '2026-11-03 20:03:15', NULL, NULL, NULL),
(5, 'CWT', 'Communication and Warning Team', 'CWT', NULL, 2000024, 'available', '2026-11-03 20:03:00', '2026-11-03 20:03:15', NULL, NULL, NULL),
(6, 'FMT', 'Fire Management Team', 'FMT', NULL, 2000030, 'available', '2026-11-03 20:03:00', '2026-11-03 20:03:15', NULL, NULL, NULL),
(7, 'RDANA', 'Rapid Damage Assessment and Needs Analysis Team', 'RDANA', NULL, 2000036, 'available', '2026-11-03 20:03:00', '2026-11-03 20:03:15', NULL, NULL, NULL),
(8, 'SST', 'Security and Safety Team', 'SST', NULL, 2000042, 'available', '2026-11-03 20:03:00', '2026-11-03 20:03:15', NULL, NULL, NULL),
(9, 'HQCC', 'HQ Command Center', 'HQCC', NULL, NULL, 'on_duty', '2026-10-31 16:48:41', '2026-10-31 16:48:41', NULL, NULL, NULL),
(10, 'BARAN', 'Barangay Peacekeeping Action Teams', 'Field Rescuers', NULL, NULL, 'available', '2026-12-15 11:28:34', '2026-12-15 11:28:34', 'Barangay Mambaling Hall', '10.2922220', '123.8763890');

-- ----------------------------------------------------------------------------
-- Table structure for `resource_request_comments`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `resource_request_comments`;
CREATE TABLE `resource_request_comments` (
  `comment_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `request_id` varchar(255) NOT NULL,
  `user_id` varchar(255) NOT NULL,
  `body` text NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`comment_id`),
  KEY `idx_rrc_request_created` (`request_id`,`created_at`),
  KEY `idx_rrc_user` (`user_id`),
  KEY `idx_rrc_deleted` (`deleted_at`),
  CONSTRAINT `fk_rrc_request` FOREIGN KEY (`request_id`) REFERENCES `resource_requests` (`request_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_rrc_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `resource_request_status`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `resource_request_status`;
CREATE TABLE `resource_request_status` (
  `status_id` int NOT NULL,
  `status_key` varchar(50) NOT NULL,
  `status_label` varchar(100) NOT NULL,
  PRIMARY KEY (`status_id`),
  UNIQUE KEY `uk_resource_request_status_key` (`status_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `resource_request_status` (5 rows)
INSERT INTO `resource_request_status` (`status_id`, `status_key`, `status_label`) VALUES
(1, 'pending', 'Pending'),
(2, 'acknowledged', 'Acknowledged'),
(3, 'approved', 'Approved'),
(4, 'rejected', 'Rejected'),
(5, 'delivered', 'Delivered');

-- ----------------------------------------------------------------------------
-- Table structure for `resource_request_types`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `resource_request_types`;
CREATE TABLE `resource_request_types` (
  `type_id` int NOT NULL AUTO_INCREMENT,
  `type_key` varchar(60) NOT NULL,
  `type_label` varchar(100) NOT NULL,
  `category` varchar(30) NOT NULL DEFAULT 'resource',
  PRIMARY KEY (`type_id`),
  UNIQUE KEY `uk_resource_request_types_key` (`type_key`),
  KEY `idx_rrt_category` (`category`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `resource_request_types` (16 rows)
INSERT INTO `resource_request_types` (`type_id`, `type_key`, `type_label`, `category`) VALUES
(1, 'food_packs', 'Food Packs / Relief Goods', 'resource'),
(2, 'drinking_water', 'Drinking Water', 'resource'),
(3, 'medicines_first_aid', 'Medicines & First Aid Kits', 'resource'),
(4, 'hygiene_sanitation', 'Hygiene & Sanitation Kits', 'resource'),
(5, 'bedding_mats_blankets', 'Bedding, Mats & Blankets', 'resource'),
(6, 'power_generators_flashlights', 'Power, Generators & Flashlights', 'resource'),
(7, 'infant_care_diapers', 'Infant Care & Diapers', 'resource'),
(8, 'cooking_kitchen_utensils', 'Cooking & Kitchen Utensils', 'resource'),
(9, 'medical_team', 'Medical Team (Doctors / Nurses)', 'personnel'),
(10, 'search_and_rescue_team', 'Search & Rescue (SAR) Team', 'personnel'),
(11, 'security_peacekeeping', 'Security & Peacekeeping (PNP / Tanod)', 'personnel'),
(12, 'logistics_drivers', 'Logistics & Transportation Drivers', 'personnel'),
(13, 'relief_volunteers', 'Relief Distribution Volunteers', 'personnel'),
(14, 'psychosocial_support', 'Psychosocial & Mental Health Support', 'personnel'),
(15, 'facility_maintenance', 'Facility Maintenance & Technicians', 'personnel'),
(16, 'other', 'Other', 'other');

-- ----------------------------------------------------------------------------
-- Table structure for `resource_requests`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `resource_requests`;
CREATE TABLE `resource_requests` (
  `request_id` varchar(255) NOT NULL,
  `request_source` varchar(80) DEFAULT NULL,
  `source_reference` varchar(120) DEFAULT NULL,
  `evacuation_center_id` varchar(255) DEFAULT NULL,
  `requested_by` varchar(255) DEFAULT NULL,
  `handled_by` varchar(255) DEFAULT NULL,
  `resource_type_id` int DEFAULT NULL,
  `item_name` varchar(150) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `unit` varchar(50) DEFAULT NULL,
  `description` text,
  `destination` varchar(255) DEFAULT NULL,
  `status_id` int DEFAULT NULL,
  `validation_status` varchar(30) NOT NULL DEFAULT 'needs_validation',
  `released_for_tracking_at` datetime DEFAULT NULL,
  `tracking_reference` varchar(120) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`request_id`),
  KEY `idx_resource_req_status_created` (`status_id`,`created_at`),
  KEY `idx_rr_center_created` (`evacuation_center_id`,`created_at`),
  KEY `idx_rr_requested_by` (`requested_by`),
  KEY `idx_rr_handled_by` (`handled_by`),
  KEY `idx_rr_resource_type_id` (`resource_type_id`),
  CONSTRAINT `fk_rr_center` FOREIGN KEY (`evacuation_center_id`) REFERENCES `evacuation_centers` (`evacuation_center_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_rr_handled_by` FOREIGN KEY (`handled_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_rr_requested_by` FOREIGN KEY (`requested_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_rr_resource_type` FOREIGN KEY (`resource_type_id`) REFERENCES `resource_request_types` (`type_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_rr_status` FOREIGN KEY (`status_id`) REFERENCES `resource_request_status` (`status_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `resource_requests` (26 rows)
INSERT INTO `resource_requests` (`request_id`, `request_source`, `source_reference`, `evacuation_center_id`, `requested_by`, `handled_by`, `resource_type_id`, `item_name`, `quantity`, `unit`, `description`, `destination`, `status_id`, `validation_status`, `released_for_tracking_at`, `tracking_reference`, `created_at`, `updated_at`) VALUES
('REQ-2026-01GSND', 'evatrack', NULL, 'EC-2026-9M2PAG', 'EPE-2026-JKSM7O', 'USR-OPS-0001', 1, NULL, 1000, 'units', NULL, NULL, 2, 'forwarded', '2026-12-14 16:48:56', 'TA-20261214-004', '2026-12-13 02:01:46', '2026-12-14 16:48:56'),
('REQ-2026-2XEVTO', 'evatrack', NULL, 'EC-2026-KOR6F7', 'EPE-2026-A7ZGO8', NULL, 11, NULL, 4, 'personnel', 'Requesting 4 security personnel for night-shift perimeter patrol and gate monitoring.', NULL, 1, 'needs_validation', NULL, NULL, '2026-11-11 08:50:27', '2026-11-11 08:50:27'),
('REQ-2026-973U3S', 'evatrack', NULL, 'EC-2026-BDAARS', 'EPE-2026-A7ZGO8', NULL, 3, NULL, 300, 'units', 'Evacuees needs first aid kits.', NULL, 1, 'needs_validation', NULL, NULL, '2026-11-08 04:24:16', '2026-11-08 04:24:16'),
('REQ-2026-ADP5QC', 'evatrack', NULL, 'EC-2026-BDAARS', 'EAD-2026-ADMIN1', NULL, 2, NULL, 200, 'units', 'NEED WATER FOR EVACUEES ASAP', NULL, 1, 'needs_validation', NULL, NULL, '2026-11-08 03:09:23', '2026-11-08 03:09:23'),
('REQ-2026-AQLTBK', 'evatrack', NULL, 'EC-2026-BDAARS', 'EAD-2026-ADMIN1', NULL, 9, NULL, 2, 'personnel', NULL, NULL, 1, 'needs_validation', NULL, NULL, '2026-12-13 01:53:31', '2026-12-13 01:53:31'),
('REQ-2026-AZVM2F', 'evatrack', NULL, 'EC-2026-KOR6F7', 'EPE-2026-A7ZGO8', NULL, 3, NULL, 1000, 'units', 'Low on pediatric paracetamol, ORS packets, and basic wound dressing supplies due to incoming evacuees.', NULL, 1, 'needs_validation', NULL, NULL, '2026-11-11 08:47:44', '2026-11-11 08:47:44'),
('REQ-2026-EWMZ9Q', 'evatrack', NULL, 'EC-2026-9M2PAG', 'EPE-2026-JKSM7O', 'USR-OPS-0001', 9, NULL, 6, 'personnel', 'Need medical team', NULL, 2, 'forwarded', '2026-12-06 17:43:51', 'TA-20261206-001', '2026-11-12 12:20:44', '2026-12-06 17:43:51'),
('REQ-2026-GHCD6X', 'evatrack', NULL, 'EC-2026-9M2PAG', 'EPE-2026-JKSM7O', 'USR-OPS-0001', 2, NULL, 100, 'units', 'Need drinking water 100 bottle ASAP', NULL, 2, 'forwarded', '2026-12-14 18:57:38', 'TA-20261214-007', '2026-12-14 10:37:50', '2026-12-14 18:57:38'),
('REQ-2026-GL4OVD', 'evatrack', NULL, 'EC-2026-KOR6F7', 'EPE-2026-A7ZGO8', NULL, 10, NULL, 6, 'personnel', '1 swift-water/urban SAR squad with rescue boat to evacuate stranded residents in Zone 4.', NULL, 1, 'needs_validation', NULL, NULL, '2026-11-11 08:54:20', '2026-11-11 08:54:20'),
('REQ-2026-HBE4FA', 'evatrack', NULL, 'EC-2026-BDAARS', 'EAD-2026-ADMIN1', NULL, 9, NULL, 2, 'personnel', NULL, NULL, 1, 'needs_validation', NULL, NULL, '2026-12-13 01:53:42', '2026-12-13 01:53:42'),
('REQ-2026-L9YIPG', 'evatrack', NULL, 'EC-2026-BDAARS', 'EAD-2026-ADMIN1', 'USR-OPS-0001', 9, NULL, 6, 'personnel', 'Need Doctor', NULL, 2, 'forwarded', '2026-12-14 16:45:00', 'TA-20261214-002', '2026-12-13 14:25:56', '2026-12-14 16:46:04'),
('REQ-2026-MKX4PX', 'evatrack', NULL, 'EC-2026-KOR6F7', 'EPE-2026-A7ZGO8', NULL, 1, NULL, 150, 'units', 'Requesting 150 family food packs to cover 150 registered families for the next 3 days', NULL, 1, 'needs_validation', NULL, NULL, '2026-11-11 08:43:44', '2026-11-11 08:43:44'),
('REQ-2026-N6Y7RY', 'evatrack', NULL, 'EC-2026-ZMYOKS', 'EPE-2026-PERS1', NULL, 9, NULL, 2, 'personnel', 'more people needed', NULL, 1, 'needs_validation', NULL, NULL, '2026-11-08 12:20:16', '2026-11-08 12:20:16'),
('REQ-2026-O97OD9', 'evatrack', NULL, 'EC-2026-9M2PAG', 'EPE-2026-JKSM7O', NULL, 1, NULL, 100, 'units', NULL, NULL, 1, 'needs_validation', NULL, NULL, '2026-11-07 17:51:55', '2026-11-07 17:51:55'),
('REQ-2026-PPJQ6U', 'evatrack', NULL, 'EC-2026-9M2PAG', 'EPE-2026-JKSM7O', 'USR-OPS-0001', 16, 'pilot', 1, 'units', NULL, NULL, 2, 'forwarded', '2026-12-14 18:42:20', 'TA-20261214-006', '2026-12-14 10:38:55', '2026-12-14 18:42:20'),
('REQ-2026-Q3P0PN', 'evatrack', NULL, 'EC-2026-ZMYOKS', 'EPE-2026-PERS1', NULL, 9, NULL, 2, 'personnel', 'Thank you', NULL, 1, 'needs_validation', NULL, NULL, '2026-12-13 01:58:37', '2026-12-13 01:58:37'),
('REQ-2026-RWFJYG', 'evatrack', NULL, 'EC-2026-KOR6F7', 'EPE-2026-A7ZGO8', 'USR-OPS-0001', 9, NULL, 5, 'personnel', 'Need 2 nurses and 3 BHWs to conduct health screening and manage the isolation area.', NULL, 2, 'forwarded', '2026-12-06 17:44:31', 'TA-20261206-002', '2026-11-11 08:49:36', '2026-12-06 17:44:31'),
('REQ-2026-S1NC3I', 'evatrack', NULL, 'EC-2026-KOR6F7', 'EPE-2026-A7ZGO8', NULL, 2, NULL, 868990, 'units', 'Urgent need for 80 five-gallon jugs of potable drinking water as current stock will run out tonight.', NULL, 1, 'needs_validation', NULL, NULL, '2026-11-11 08:44:48', '2026-11-11 08:44:48'),
('REQ-2026-UBN1WW', 'evatrack', NULL, 'EC-2026-KOR6F7', 'EPE-2026-A7ZGO8', NULL, 4, NULL, 100, 'units', 'Requesting 100 hygiene kits and 10 gallons of bleach/disinfectant for restroom sanitation.', NULL, 1, 'needs_validation', NULL, NULL, '2026-11-11 08:48:37', '2026-11-11 08:48:37'),
('REQ-2026-VOSEUX', 'evatrack', NULL, 'EC-2026-9M2PAG', 'EAD-2026-ADMIN1', 'USR-OPS-0001', 1, NULL, 67, 'units', 'test only by kat', NULL, 2, 'forwarded', '2026-12-14 16:44:27', 'TA-20261214-001', '2026-12-14 08:43:49', '2026-12-14 16:44:27'),
('REQ-2026-XAAGND', 'evatrack', NULL, 'EC-2026-9M2PAG', 'EAD-2026-ADMIN1', 'USR-OPS-0001', 2, NULL, 1000, 'units', 'NEED DRINKING WATER ASAP', NULL, 2, 'forwarded', '2026-12-14 16:48:21', 'TA-20261214-003', '2026-12-13 14:24:26', '2026-12-14 16:48:21'),
('REQ-2026-XTDP4T', 'evatrack', NULL, 'EC-2026-ZMYOKS', 'EPE-2026-PERS1', NULL, 9, NULL, 2, 'personnel', 'Thank you', NULL, 1, 'needs_validation', NULL, NULL, '2026-12-13 01:58:02', '2026-12-13 01:58:02'),
('REQ-2026-Y4YTYU', 'evatrack', NULL, 'EC-2026-ZMYOKS', 'EPE-2026-PERS1', 'USR-OPS-0001', 13, NULL, 20, 'personnel', NULL, NULL, 2, 'forwarded', '2026-12-14 16:49:34', 'TA-20261214-005', '2026-12-13 01:59:25', '2026-12-14 16:49:34'),
('RR-2026-3G5OXN', 'rescuer_mobile', 'EVT-20261214-3100', 'EC-2026-ZMYOKS', 'USR-SRR-200000', 'USR-SRR-200000', 16, 'Band Aid', 4, 'Packs', 'This is for demonstration', 'Mambaling national High School', 1, 'needs_validation', NULL, NULL, '2026-12-14 19:48:11', '2026-12-14 19:48:11'),
('RR-2026-WNLHKD', 'rescuer_mobile', 'EVT-20261214-3100', 'EC-2026-ZMYOKS', 'USR-SRR-200000', 'USR-SRR-200000', 16, 'Band aid', 4, 'Packs', 'This js for demo', 'Mambaling national high School', 1, 'needs_validation', NULL, NULL, '2026-12-14 19:50:07', '2026-12-14 19:50:07'),
('RR-2026-XBZMC5', 'rescuer_mobile', 'EVT-20261214-3100', NULL, 'USR-SRR-200000', 'USR-SRR-200000', 16, 'Alcohol', 3, 'Bottle', 'Naay na samad', 'Mambaling Health Center', 1, 'needs_validation', NULL, NULL, '2026-12-15 11:10:56', '2026-12-15 11:10:56');

-- ----------------------------------------------------------------------------
-- Table structure for `responder_assignments`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `responder_assignments`;
CREATE TABLE `responder_assignments` (
  `assignment_id` int NOT NULL,
  `assignment_code` varchar(80) DEFAULT NULL,
  `responder_id` int NOT NULL,
  `team_id` int DEFAULT NULL,
  `disaster_id` varchar(255) DEFAULT NULL,
  `affected_area_id` int DEFAULT NULL,
  `household_id` varchar(255) DEFAULT NULL,
  `status_log_id` int DEFAULT NULL,
  `assigned_area` varchar(150) DEFAULT NULL,
  `route_notes` text,
  `priority_level` varchar(30) DEFAULT NULL,
  `dispatch_notes` text,
  `created_by_admin_id` varchar(255) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `assigned_at` datetime NOT NULL,
  `accepted_at` datetime DEFAULT NULL,
  `en_route_at` datetime DEFAULT NULL,
  `arrived_at` datetime DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `outcome_notes` text,
  `updated_at` datetime DEFAULT NULL,
  `responder_count` smallint unsigned NOT NULL DEFAULT '1',
  `dispatch_type` varchar(30) NOT NULL DEFAULT 'rescue',
  PRIMARY KEY (`assignment_id`),
  UNIQUE KEY `uk_responder_assignments_code` (`assignment_code`),
  KEY `responder_assignments_dispatch_type_index` (`dispatch_type`),
  KEY `idx_ra_disaster_status` (`disaster_id`,`status`),
  KEY `idx_ra_responder` (`responder_id`,`status`),
  KEY `idx_ra_team` (`team_id`,`status`),
  KEY `idx_ra_household` (`household_id`),
  KEY `idx_ra_status` (`status`),
  KEY `resq_15fe6c020a727519_idx` (`disaster_id`,`assigned_at`),
  KEY `resq_4ed1f5a1527836f8_fk` (`affected_area_id`),
  CONSTRAINT `fk_ra_disaster` FOREIGN KEY (`disaster_id`) REFERENCES `disaster_events` (`event_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_ra_household` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_ra_responder` FOREIGN KEY (`responder_id`) REFERENCES `responders` (`responder_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_ra_status` FOREIGN KEY (`status`) REFERENCES `dispatch_statuses` (`status_key`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_ra_team` FOREIGN KEY (`team_id`) REFERENCES `rescue_teams` (`team_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `resq_4ed1f5a1527836f8_fk` FOREIGN KEY (`affected_area_id`) REFERENCES `affected_areas` (`affected_area_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `responder_assignments` (2 rows)
INSERT INTO `responder_assignments` (`assignment_id`, `assignment_code`, `responder_id`, `team_id`, `disaster_id`, `affected_area_id`, `household_id`, `status_log_id`, `assigned_area`, `route_notes`, `priority_level`, `dispatch_notes`, `created_by_admin_id`, `status`, `assigned_at`, `accepted_at`, `en_route_at`, `arrived_at`, `completed_at`, `outcome_notes`, `updated_at`, `responder_count`, `dispatch_type`) VALUES
(1, 'DSP-20261214-0001', 2000006, 2, 'EVT-20261213-PP4G2E', NULL, NULL, NULL, 'Purok 1, Camansi', '{\"sitio_id\":1,\"purok_id\":1,\"households_to_cover\":1,\"responder_count\":1,\"selected_responder_ids\":[2000006],\"selected_responders\":[\"Vinzon D. Arellano\"],\"household_ids\":[\"HH-2026-0001\"],\"responder_households\":{\"2000006\":[\"HH-2026-0001\"]},\"route_notes\":null}', 'high', NULL, 'USR-OPS-0001', 'cancelled', '2026-12-14 16:34:48', NULL, NULL, NULL, NULL, 'Automatically closed because the disaster event ended.', '2026-12-14 18:46:33', 1, 'rescue'),
(2, 'DSP-20261214-0002', 2000006, 2, 'EVT-20261214-3100', NULL, NULL, NULL, 'Purok 1, Camansi', '{\"sitio_id\":1,\"purok_id\":1,\"households_to_cover\":1,\"responder_count\":1,\"selected_responder_ids\":[2000006],\"selected_responders\":[\"Vinzon D. Arellano\"],\"household_ids\":[\"HH-2026-0001\"],\"responder_households\":{\"2000006\":[\"HH-2026-0001\"]},\"route_notes\":null}', 'high', NULL, 'USR-OPS-0001', 'dispatched', '2026-12-14 18:55:47', NULL, NULL, NULL, NULL, '{\"safe_count\":0,\"evacuated_count\":0,\"unsafe_count\":0,\"injured_count\":0,\"missing_count\":0,\"pending_count\":0,\"outcome_notes\":null}', '2026-12-14 18:55:47', 1, 'rescue');

-- ----------------------------------------------------------------------------
-- Table structure for `responder_check_ins`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `responder_check_ins`;
CREATE TABLE `responder_check_ins` (
  `check_in_id` int NOT NULL AUTO_INCREMENT,
  `responder_id` int NOT NULL,
  `disaster_id` varchar(255) DEFAULT NULL,
  `team_id` int DEFAULT NULL,
  `affected_area_id` int DEFAULT NULL,
  `household_id` varchar(255) DEFAULT NULL,
  `member_id` varchar(255) DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `check_in_method` varchar(10) DEFAULT NULL,
  `status_id` int DEFAULT NULL,
  `notes` text,
  `checked_in_at` datetime NOT NULL,
  `checked_out_at` datetime DEFAULT NULL,
  `verified_by` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`check_in_id`),
  KEY `idx_rci_disaster_responder` (`disaster_id`,`responder_id`),
  KEY `idx_rci_household` (`household_id`),
  KEY `idx_rci_team` (`team_id`),
  KEY `resq_246080cfbc80e122_idx` (`responder_id`,`checked_in_at`),
  KEY `resq_dd5b0744848cf706_idx` (`disaster_id`,`household_id`),
  KEY `resq_d91b5f847846ce32_fk` (`affected_area_id`),
  KEY `resq_64f15fb7b5ec9834_fk` (`member_id`),
  CONSTRAINT `fk_rci_disaster` FOREIGN KEY (`disaster_id`) REFERENCES `disaster_events` (`event_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_rci_household` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_rci_responder` FOREIGN KEY (`responder_id`) REFERENCES `responders` (`responder_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_rci_team` FOREIGN KEY (`team_id`) REFERENCES `rescue_teams` (`team_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `resq_64f15fb7b5ec9834_fk` FOREIGN KEY (`member_id`) REFERENCES `household_members` (`member_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `resq_d91b5f847846ce32_fk` FOREIGN KEY (`affected_area_id`) REFERENCES `affected_areas` (`affected_area_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `responder_communication_logs`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `responder_communication_logs`;
CREATE TABLE `responder_communication_logs` (
  `communication_id` int NOT NULL AUTO_INCREMENT,
  `responder_id` int NOT NULL,
  `team_id` int DEFAULT NULL,
  `team_name` varchar(100) DEFAULT NULL,
  `disaster_id` varchar(255) DEFAULT NULL,
  `message` text,
  `timestamp` datetime NOT NULL,
  PRIMARY KEY (`communication_id`),
  KEY `idx_rcl_disaster_time` (`disaster_id`,`timestamp`),
  KEY `idx_rcl_team_time` (`team_id`,`timestamp`),
  KEY `idx_rcl_responder_time` (`responder_id`,`timestamp`),
  CONSTRAINT `fk_rcl_disaster` FOREIGN KEY (`disaster_id`) REFERENCES `disaster_events` (`event_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_rcl_responder` FOREIGN KEY (`responder_id`) REFERENCES `responders` (`responder_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_rcl_team` FOREIGN KEY (`team_id`) REFERENCES `rescue_teams` (`team_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `responder_field_report_details`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `responder_field_report_details`;
CREATE TABLE `responder_field_report_details` (
  `detail_id` int NOT NULL AUTO_INCREMENT,
  `report_id` int NOT NULL,
  `category_id` int NOT NULL,
  `value` int DEFAULT NULL,
  `notes` text,
  PRIMARY KEY (`detail_id`),
  KEY `idx_rfrd_report` (`report_id`),
  KEY `idx_rfrd_category` (`category_id`),
  CONSTRAINT `fk_rfrd_category` FOREIGN KEY (`category_id`) REFERENCES `field_report_categories` (`category_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_rfrd_report` FOREIGN KEY (`report_id`) REFERENCES `responder_field_reports` (`report_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `responder_field_report_members`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `responder_field_report_members`;
CREATE TABLE `responder_field_report_members` (
  `detail_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `report_id` int NOT NULL,
  `household_id` varchar(255) NOT NULL,
  `disaster_id` varchar(255) NOT NULL,
  `member_id` varchar(255) NOT NULL,
  `status_id` int DEFAULT NULL,
  `status_key` varchar(50) NOT NULL,
  `assessed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`detail_id`),
  UNIQUE KEY `rf_report_member_unique` (`report_id`,`member_id`),
  KEY `rf_member_event_household_idx` (`disaster_id`,`household_id`),
  KEY `idx_rfrm_member` (`member_id`),
  KEY `idx_rfrm_status` (`status_id`),
  KEY `fk_rfrm_household` (`household_id`),
  CONSTRAINT `fk_rfrm_disaster` FOREIGN KEY (`disaster_id`) REFERENCES `disaster_events` (`event_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_rfrm_household` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_rfrm_member` FOREIGN KEY (`member_id`) REFERENCES `household_members` (`member_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_rfrm_report` FOREIGN KEY (`report_id`) REFERENCES `responder_field_reports` (`report_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_rfrm_status` FOREIGN KEY (`status_id`) REFERENCES `member_statuses` (`status_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `responder_field_reports`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `responder_field_reports`;
CREATE TABLE `responder_field_reports` (
  `report_id` int NOT NULL AUTO_INCREMENT,
  `responder_id` int NOT NULL,
  `disaster_id` varchar(255) DEFAULT NULL,
  `household_id` varchar(255) DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `notes` text,
  `created_at` datetime NOT NULL,
  `assignment_id` int DEFAULT NULL,
  `submitted_by_user_id` varchar(255) DEFAULT NULL,
  `status_log_id` int DEFAULT NULL,
  `incident_type` varchar(80) DEFAULT NULL,
  `incident_type_other` varchar(255) DEFAULT NULL,
  `property_damage` varchar(80) DEFAULT NULL,
  `death_count` int unsigned DEFAULT '0',
  `injured_count` int unsigned DEFAULT '0',
  `idempotency_key` varchar(100) DEFAULT NULL,
  `payload_hash` varchar(64) DEFAULT NULL,
  `submitted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`report_id`),
  UNIQUE KEY `uk_rfr_idempotency` (`idempotency_key`),
  KEY `idx_rfr_disaster_household` (`disaster_id`,`household_id`),
  KEY `idx_rfr_responder` (`responder_id`,`created_at`),
  KEY `idx_rfr_assignment` (`assignment_id`),
  KEY `fk_rfr_household` (`household_id`),
  KEY `resq_6beb664e75439fd1_fk` (`status_log_id`),
  KEY `resq_5bd01543efdb9459_fk` (`property_damage`),
  CONSTRAINT `fk_rfr_assignment` FOREIGN KEY (`assignment_id`) REFERENCES `responder_assignments` (`assignment_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_rfr_disaster` FOREIGN KEY (`disaster_id`) REFERENCES `disaster_events` (`event_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_rfr_household` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_rfr_responder` FOREIGN KEY (`responder_id`) REFERENCES `responders` (`responder_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `resq_5bd01543efdb9459_fk` FOREIGN KEY (`property_damage`) REFERENCES `property_damage_levels` (`damage_key`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `resq_6beb664e75439fd1_fk` FOREIGN KEY (`status_log_id`) REFERENCES `household_status_logs` (`status_log_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `responder_location_logs`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `responder_location_logs`;
CREATE TABLE `responder_location_logs` (
  `log_id` int NOT NULL AUTO_INCREMENT,
  `responder_id` int NOT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `battery_level` int DEFAULT NULL,
  `signal_strength` int DEFAULT NULL,
  `logged_at` datetime NOT NULL,
  PRIMARY KEY (`log_id`),
  KEY `idx_rll_responder_time` (`responder_id`,`logged_at`),
  CONSTRAINT `fk_rll_responder` FOREIGN KEY (`responder_id`) REFERENCES `responders` (`responder_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `responder_routes`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `responder_routes`;
CREATE TABLE `responder_routes` (
  `route_id` int NOT NULL AUTO_INCREMENT,
  `assignment_id` int NOT NULL,
  `route_name` varchar(150) DEFAULT NULL,
  `route_status` varchar(30) NOT NULL DEFAULT 'planned',
  `start_latitude` decimal(10,7) DEFAULT NULL,
  `start_longitude` decimal(10,7) DEFAULT NULL,
  `end_latitude` decimal(10,7) DEFAULT NULL,
  `end_longitude` decimal(10,7) DEFAULT NULL,
  `estimated_distance_km` decimal(8,2) DEFAULT NULL,
  `estimated_duration_min` int DEFAULT NULL,
  `route_polyline` mediumtext,
  `created_at` datetime NOT NULL,
  `updated_at` datetime DEFAULT NULL,
  `responder_id` int DEFAULT NULL,
  `household_id` varchar(255) DEFAULT NULL,
  `navigation_steps` json DEFAULT NULL,
  PRIMARY KEY (`route_id`),
  KEY `idx_rr_assignment` (`assignment_id`),
  KEY `idx_rr_responder` (`responder_id`),
  KEY `idx_rr_household` (`household_id`),
  CONSTRAINT `fk_rr_route_assignment` FOREIGN KEY (`assignment_id`) REFERENCES `responder_assignments` (`assignment_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_rr_route_household` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_rr_route_responder` FOREIGN KEY (`responder_id`) REFERENCES `responders` (`responder_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `responders`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `responders`;
CREATE TABLE `responders` (
  `responder_id` int NOT NULL,
  `user_id` varchar(255) DEFAULT NULL,
  `responder_code` varchar(80) DEFAULT NULL,
  `created_by_admin_id` varchar(255) DEFAULT NULL,
  `team_id` int DEFAULT NULL,
  `username` varchar(100) DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `title` varchar(100) DEFAULT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `emergency_contact_name` varchar(150) DEFAULT NULL,
  `emergency_contact_number` varchar(30) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `gender` varchar(20) DEFAULT NULL,
  `blood_type` varchar(10) DEFAULT NULL,
  `address` text,
  `skills` text,
  `training_notes` text,
  `certification_reference` varchar(150) DEFAULT NULL,
  `equipment_notes` text,
  `is_validated` tinyint(1) DEFAULT NULL,
  `is_deployed` tinyint(1) DEFAULT NULL,
  `duty_status` varchar(30) NOT NULL DEFAULT 'off_duty',
  `last_active_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`responder_id`),
  UNIQUE KEY `uk_responders_code` (`responder_code`),
  KEY `idx_responders_user` (`user_id`),
  KEY `idx_responders_team` (`team_id`,`duty_status`),
  KEY `idx_responders_username` (`username`),
  CONSTRAINT `fk_responders_team` FOREIGN KEY (`team_id`) REFERENCES `rescue_teams` (`team_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_responders_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `responders` (51 rows)
INSERT INTO `responders` (`responder_id`, `user_id`, `responder_code`, `created_by_admin_id`, `team_id`, `username`, `password_hash`, `full_name`, `title`, `contact_number`, `emergency_contact_name`, `emergency_contact_number`, `date_of_birth`, `gender`, `blood_type`, `address`, `skills`, `training_notes`, `certification_reference`, `equipment_notes`, `is_validated`, `is_deployed`, `duty_status`, `last_active_at`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'USR-CHAIR-0001', 'BDRRM-HQCC-11000', NULL, 9, 'BDRRM-HQCC-11000', '$2y$12$lo/8QhcBz0x2LpKOQHvUA.X3gTX28rC69Ve3Rg024M7B0cBA5zCba', 'Nina Kathleen Barro', 'BDRRMC Committee Chairperson', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'on_duty', NULL, '2026-10-31 16:48:41', '2026-12-02 18:09:50', NULL),
(2, 'USR-OPS-0001', 'BDRRM-HQCC-11001', NULL, 9, 'BDRRM-HQCC-11001', '$2y$12$lo/8QhcBz0x2LpKOQHvUA.X3gTX28rC69Ve3Rg024M7B0cBA5zCba', 'Kathleen Barro', 'Operations/Admin', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'on_duty', NULL, '2026-10-31 16:48:41', '2026-12-02 18:09:50', NULL),
(2000000, 'USR-SRR-200000', 'BDRRM-SRR-1000', NULL, 1, 'BDRRM-SRR-1000', '$2y$12$67ahksQ8YXCnyeMsCkYelOhZS2u3ML/vm9Gj3ysXIUFeYdNj47upO', 'Miguel A. Reyes', 'Team Leader', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:40', '2026-11-03 20:02:40', NULL),
(2000001, 'USR-SRR-200001', 'BDRRM-SRR-1001', NULL, 1, 'BDRRM-SRR-1001', '$2y$12$Jmgf3uWL4T5ir1dMQ8W7DOY1RL5EhsSyA43Sc97BPYpmAfGQp8Me2', 'Vince A. Pacillan', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:41', '2026-11-03 20:02:41', NULL),
(2000002, 'USR-SRR-200002', 'BDRRM-SRR-1002', NULL, 1, 'BDRRM-SRR-1002', '$2y$12$FYk5jyBNtzK0gvmC6dPE4uGFGBVghQ.Nz.N5um1/shApOFxDxiv3W', 'Carlo M. Dizon', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:41', '2026-11-03 20:02:41', NULL),
(2000003, 'USR-SRR-200003', 'BDRRM-SRR-1003', NULL, 1, 'BDRRM-SRR-1003', '$2y$12$T2WAZBYaAbLE9FFIrRJdPOeljCwUGLxp5WPESMDdpAtfBe/Z58Que', 'Rafael T. Mendoza', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:41', '2026-11-03 20:02:41', NULL),
(2000004, 'USR-SRR-200004', 'BDRRM-SRR-1004', NULL, 1, 'BDRRM-SRR-1004', '$2y$12$QYAp8/mzfL6lpu1/8sKiaOxdJcwX6obSZBFrxyBjQbLp0BAG4tOaq', 'Adrian L. Flores', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:41', '2026-11-03 20:02:41', NULL),
(2000005, 'USR-SRR-200005', 'BDRRM-SRR-1005', NULL, 1, 'BDRRM-SRR-1005', '$2y$12$YOV9FiY6vC3g.y/.b5WR4.jW6ppf4EIgn2/tuWY6Z4MT6Dl1jo.AO', 'Jerome P. Salazar', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:42', '2026-11-03 20:02:42', NULL),
(2000006, 'USR-HFAPS-200000', 'BDRRM-HFAPS-3000', NULL, 2, 'BDRRM-HFAPS-3000', '$2y$12$4lT5zqwa6qQJC1igyzHQv.1gsxZa/VzclEWtUyaA8yYKobWT3juzu', 'Vinzon D. Arellano', 'Team Leader', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, 'deployed', '2026-12-14 18:55:47', '2026-11-03 20:02:42', '2026-12-14 18:55:47', NULL),
(2000007, 'USR-HFAPS-200001', 'BDRRM-HFAPS-3001', NULL, 2, 'BDRRM-HFAPS-3001', '$2y$12$j8Hvc.FAm6ROPViPPAki2ear2pUyNprxVKhIU8oqjNv.iMXlfgm8.', 'Lea M. Santos', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:42', '2026-11-03 20:02:42', NULL),
(2000008, 'USR-HFAPS-200002', 'BDRRM-HFAPS-3002', NULL, 2, 'BDRRM-HFAPS-3002', '$2y$12$Elr8reUG5YMDd1/7DcKrYebul4rp6eCH4mpzy3CSZ1qF3lCfy7MNi', 'Mark J. Bautista', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:42', '2026-11-03 20:02:42', NULL),
(2000009, 'USR-HFAPS-200003', 'BDRRM-HFAPS-3003', NULL, 2, 'BDRRM-HFAPS-3003', '$2y$12$QSorNFakn7q8WdxyQPaDx.gsCoPJHxGEYD/qfUmjOuVUe7FLupC86', 'Andrea C. Lim', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:42', '2026-11-03 20:02:42', NULL),
(2000010, 'USR-HFAPS-200004', 'BDRRM-HFAPS-3004', NULL, 2, 'BDRRM-HFAPS-3004', '$2y$12$.ZAXjxiS8zEEh5DZK2r4RO.lWlvKrXZdBFK5apY3X8TXArsjkBPbS', 'Noel R. Villanueva', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:43', '2026-11-03 20:02:43', NULL),
(2000011, 'USR-HFAPS-200005', 'BDRRM-HFAPS-3005', NULL, 2, 'BDRRM-HFAPS-3005', '$2y$12$8GPnCIhaRDfqFPeOy6DL8O9tVwGUt8UYharPWNtBHU3erVHvajHy2', 'Patricia G. Ramos', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:43', '2026-11-03 20:02:43', NULL),
(2000012, 'USR-ECM-200000', 'BDRRM-ECM-2000', NULL, 3, 'BDRRM-ECM-2000', '$2y$12$HFzB09PBACL3Lrws1WcrtuzoXyA4auAlIx3FfJGw/1gy8GKXb5W9u', 'Hannah P. Garcia', 'Team Leader', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:43', '2026-11-03 20:02:43', NULL),
(2000013, 'USR-ECM-200001', 'BDRRM-ECM-2001', NULL, 3, 'BDRRM-ECM-2001', '$2y$12$zL16lKjMEKnWblWyH.7NzuEITSh0tFku.JsvB63yjCtP8GatcA6Mq', 'Eric N. Lopez', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:43', '2026-11-03 20:02:43', NULL),
(2000014, 'USR-ECM-200002', 'BDRRM-ECM-2002', NULL, 3, 'BDRRM-ECM-2002', '$2y$12$0tweszqD.pspwQNQu/ysnOue4HY63tgssuvRqJ/lmZUEety6cNy5e', 'Samuel B. Navarro', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:43', '2026-11-03 20:02:43', NULL),
(2000015, 'USR-ECM-200003', 'BDRRM-ECM-2003', NULL, 3, 'BDRRM-ECM-2003', '$2y$12$N8567VahfufQhW8jfilt3.Q/pB2OcV4yPrHiAO.D.slGp51DzjlZS', 'Kiara F. Torres', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:44', '2026-11-03 20:02:44', NULL),
(2000016, 'USR-ECM-200004', 'BDRRM-ECM-2004', NULL, 3, 'BDRRM-ECM-2004', '$2y$12$nIPCwn8UhgHaySEok8xDvOpBrob3JwJm9yf7QLHSZbMO/tZfFVZYW', 'Patrick C. Gonzales', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:44', '2026-11-03 20:02:44', NULL),
(2000017, 'USR-ECM-200005', 'BDRRM-ECM-2005', NULL, 3, 'BDRRM-ECM-2005', '$2y$12$dd13DE/7u9z8m/WZeEEWf.DI/bKK.2bAsQ4KzakQWl9B.w/U902FK', 'Liza T. Mercado', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:44', '2026-11-03 20:02:44', NULL),
(2000018, 'USR-RDT-200000', 'BDRRM-RDT-6000', NULL, 4, 'BDRRM-RDT-6000', '$2y$12$APK01zCt9laWH0lVp8zCw.Gn.h.SdtHRwxS6Gh8WpsXUx80sBgOxy', 'Dennis M. Uy', 'Team Leader', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:44', '2026-11-03 20:02:44', NULL),
(2000019, 'USR-RDT-200001', 'BDRRM-RDT-6001', NULL, 4, 'BDRRM-RDT-6001', '$2y$12$S8hyUmWYC8VztN3USPO9B.1G6PQuQu0ue2Is0JEcSzG2jPuYY9fry', 'Marco V. Tan', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:45', '2026-11-03 20:02:45', NULL),
(2000020, 'USR-RDT-200002', 'BDRRM-RDT-6002', NULL, 4, 'BDRRM-RDT-6002', '$2y$12$jue/HrzL2Z5LNwCvwchZG.ngTTd740Htgnv5U1mKub7iKvVmAtvPK', 'Abigail S. Cruz', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:45', '2026-11-03 20:02:45', NULL),
(2000021, 'USR-RDT-200003', 'BDRRM-RDT-6003', NULL, 4, 'BDRRM-RDT-6003', '$2y$12$CXhbGSMyA.BcRUaiA.1k0ums6E2Yoo6iLIyiPNvad/dtGjYs3SSwu', 'Harold P. Ong', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:45', '2026-11-03 20:02:45', NULL),
(2000022, 'USR-RDT-200004', 'BDRRM-RDT-6004', NULL, 4, 'BDRRM-RDT-6004', '$2y$12$S3mWpMcY9WM/Mp5Gknz1b.CkL2BX3X.XG9jcy6GRNAQc.mmaB70ZO', 'Janine R. Rivera', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:45', '2026-11-03 20:02:45', NULL),
(2000023, 'USR-RDT-200005', 'BDRRM-RDT-6005', NULL, 4, 'BDRRM-RDT-6005', '$2y$12$rRy4Kiwf644cC7AGYNGvJ.pR1fJznVaJQe7uhJFqANgGzQsgnEwCa', 'Timothy C. Yu', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:45', '2026-11-03 20:02:45', NULL),
(2000024, 'USR-CWT-200000', 'BDRRM-CWT-11000', NULL, 5, 'BDRRM-CWT-11000', '$2y$12$Kq9E3sXawMl84kBnvowJ..j6RLZcznUozIDP8h/7FxLuWu2ZpLFtW', 'Ryan D. Aquino', 'Team Leader', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:46', '2026-11-03 20:02:46', NULL),
(2000025, 'USR-CWT-200001', 'BDRRM-CWT-11001', NULL, 5, 'BDRRM-CWT-11001', '$2y$12$daGw0KOJ5gsnBy0P12aa9eOrKH94R/EPlogR6ITMw6q8Tzk7CUTBG', 'Mae L. Castillo', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:46', '2026-11-03 20:02:46', NULL),
(2000026, 'USR-CWT-200002', 'BDRRM-CWT-11002', NULL, 5, 'BDRRM-CWT-11002', '$2y$12$djbnJoKmgeB3pL4Afx.t.Oj1pmoDgDuTo0.5CMDLU9Yn7VN0argnW', 'Gabriel T. Serrano', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:46', '2026-11-03 20:02:46', NULL),
(2000027, 'USR-CWT-200003', 'BDRRM-CWT-11003', NULL, 5, 'BDRRM-CWT-11003', '$2y$12$CGA3s32kVh/VSjpPCf9wvOmkhIYJ/jwAf1XMSBTmRj8KcN3mFlz9K', 'Sofia M. Delos Reyes', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:46', '2026-11-03 20:02:46', NULL),
(2000028, 'USR-CWT-200004', 'BDRRM-CWT-11004', NULL, 5, 'BDRRM-CWT-11004', '$2y$12$UOHUGPhDHzV2V7/QDraQUOLaN8mrGr3EujGtYkXjuBAAzadrcA.0G', 'Nathan C. Villamor', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:47', '2026-11-03 20:02:47', NULL),
(2000029, 'USR-CWT-200005', 'BDRRM-CWT-11005', NULL, 5, 'BDRRM-CWT-11005', '$2y$12$SpkreAF4./Ik5vH6kLePeu.pB602Pm6MX6ai7jI3ga/2StfpwesJ.', 'Alyssa P. Domingo', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:47', '2026-11-03 20:02:47', NULL),
(2000030, 'USR-FMT-200000', 'BDRRM-FMT-5000', NULL, 6, 'BDRRM-FMT-5000', '$2y$12$YYncpmU8PDnUpnBnCUJdBOBO6/Sbt3GQDl/AMD56rPY6IL23dvkHG', 'Francis L. Aguilar', 'Team Leader', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:47', '2026-11-03 20:02:47', NULL),
(2000031, 'USR-FMT-200001', 'BDRRM-FMT-5001', NULL, 6, 'BDRRM-FMT-5001', '$2y$12$ocZuVS1Lmdk/x/LB578oG.J288u0XayvlfCfy0j6ftWGvyXNMBRw6', 'Orlando P. Villacorta', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:47', '2026-11-03 20:02:47', NULL),
(2000032, 'USR-FMT-200002', 'BDRRM-FMT-5002', NULL, 6, 'BDRRM-FMT-5002', '$2y$12$gGDRlF8GKSxVkEbuQ6Q99Oz7iPikRJLjJNTWL1oVnRGIk/CwKF/la', 'Martin J. Enriquez', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:47', '2026-11-03 20:02:47', NULL),
(2000033, 'USR-FMT-200003', 'BDRRM-FMT-5003', NULL, 6, 'BDRRM-FMT-5003', '$2y$12$5CZNNbi3ljiDnYWvQcB0G.KUWltReVzRgoBcZcqNbFZDdDWYLuRPq', 'Katrina S. Fuentes', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:48', '2026-11-03 20:02:48', NULL),
(2000034, 'USR-FMT-200004', 'BDRRM-FMT-5004', NULL, 6, 'BDRRM-FMT-5004', '$2y$12$dUPS.MocPkDMnwRbQAtjAOu0KZ0C1ftIU9k7odHEwgjtEWbN/Mjcm', 'Joel B. Magbanua', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:48', '2026-11-03 20:02:48', NULL),
(2000035, 'USR-FMT-200005', 'BDRRM-FMT-5005', NULL, 6, 'BDRRM-FMT-5005', '$2y$12$EFUVz3BAmmePxkpr/wijBOwxJCrr4d1QjWTAYp8IFpnTVd9BaDIbq', 'Bianca R. Manalo', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:48', '2026-11-03 20:02:48', NULL),
(2000036, 'USR-RDANA-200000', 'BDRRM-RDANA-9000', NULL, 7, 'BDRRM-RDANA-9000', '$2y$12$YsiZNC5pu9ghLyn1YZqk6ecaZvn1BEzKaWQpqqVKxvRf7cjUVk8Rm', 'Grace N. Velasco', 'Team Leader', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:48', '2026-11-03 20:02:48', NULL),
(2000037, 'USR-RDANA-200001', 'BDRRM-RDANA-9001', NULL, 7, 'BDRRM-RDANA-9001', '$2y$12$X6aWP2LUwx7w9YPEPzNDeOlAJJE2rs/.YFi8Fm48.4hvUEQY9CQk6', 'Ramon C. Padilla', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:49', '2026-11-03 20:02:49', NULL),
(2000038, 'USR-RDANA-200002', 'BDRRM-RDANA-9002', NULL, 7, 'BDRRM-RDANA-9002', '$2y$12$766YnUCczItF/4tELaIQ4OBri1D3z9ccTjvyQ58QjgYIdS9ApIGIW', 'Nicole F. Abad', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:49', '2026-11-03 20:02:49', NULL),
(2000039, 'USR-RDANA-200003', 'BDRRM-RDANA-9003', NULL, 7, 'BDRRM-RDANA-9003', '$2y$12$tvSkTXNNFdk5F9LdKOiuluu/mQjVKey5hgvh4hIVikZBY4JVllwZK', 'Anton M. Cabahug', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:49', '2026-11-03 20:02:49', NULL),
(2000040, 'USR-RDANA-200004', 'BDRRM-RDANA-9004', NULL, 7, 'BDRRM-RDANA-9004', '$2y$12$rEbSEZ/mrlStrJybZA/RleuJbcmPWbVOvx.UUfjLd4pWWWKvofxbK', 'Elaine T. Yap', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:49', '2026-11-03 20:02:49', NULL),
(2000041, 'USR-RDANA-200005', 'BDRRM-RDANA-9005', NULL, 7, 'BDRRM-RDANA-9005', '$2y$12$yySCInHaDsqYjSuDbteGhOZFcHGENsWb08Ndf5CjxqG7S/zCKB5SG', 'Julius R. Ledesma', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:49', '2026-11-03 20:02:49', NULL),
(2000042, 'USR-SST-200000', 'BDRRM-SST-4000', NULL, 8, 'BDRRM-SST-4000', '$2y$12$1tmeHhi.KaPqjHQYCUBf7OYmrJin.Dqut5/z2aPvghQcRhp1/oIJq', 'Victor P. Cruz', 'Team Leader', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:50', '2026-11-03 20:02:50', NULL),
(2000043, 'USR-SST-200001', 'BDRRM-SST-4001', NULL, 8, 'BDRRM-SST-4001', '$2y$12$9vCBORnnbGuWpCBbO//jx.Ewppleyf9wuu9mxRV7GU.VI98jIzT5m', 'Marina L. Gomez', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:50', '2026-11-03 20:02:50', NULL),
(2000044, 'USR-SST-200002', 'BDRRM-SST-4002', NULL, 8, 'BDRRM-SST-4002', '$2y$12$lA3KUOnXf5VPEhtUM2OKnuRXAeKP8PdGFdp/6/MT2Q4xonE8jEfyy', 'Allan D. Villarin', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:50', '2026-11-03 20:02:50', NULL),
(2000045, 'USR-SST-200003', 'BDRRM-SST-4003', NULL, 8, 'BDRRM-SST-4003', '$2y$12$vzIeYqkOXIwF5bBxEkY9jOJbGVYYU263bAFrIssY.0pjIkUGC2aIC', 'Kristine M. Palma', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:50', '2026-11-03 20:02:50', NULL),
(2000046, 'USR-SST-200004', 'BDRRM-SST-4004', NULL, 8, 'BDRRM-SST-4004', '$2y$12$3BIeGYNdgoNkUWRUUBP1ye5N7ZPdxn4S75n8x6SkwNIj8qGEkpDv6', 'Roberto S. Chan', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:51', '2026-11-03 20:02:51', NULL),
(2000047, 'USR-SST-200005', 'BDRRM-SST-4005', NULL, 8, 'BDRRM-SST-4005', '$2y$12$Wi4wAtTa0CprivkGNl4q2e6CGFknszxsHK6TVxZIUc2ztHBsZXpM2', 'Camille R. Soriano', 'Team Member', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-11-03 20:02:51', '2026-11-03 20:02:51', NULL),
(2000048, 'USR-BDRRM-BARAN-11000', 'BDRRM-BARAN-11000', 'USR-OPS-0001', 10, 'BDRRM-BARAN-11000', '$2y$12$cAjdIkyxpzXFG74c2uYwvO3XrdfSaX7nA4dc7xzfYoHfPeiSu49G.', 'anna rhea villadolid', 'Team Member', '09089040941', NULL, NULL, NULL, NULL, 'Unknown', NULL, NULL, NULL, NULL, NULL, 1, 0, 'available', NULL, '2026-12-15 11:49:03', '2026-12-15 11:49:07', NULL);

-- ----------------------------------------------------------------------------
-- Table structure for `resq_orphan_references`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `resq_orphan_references`;
CREATE TABLE `resq_orphan_references` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `source_table` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `source_key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `source_column` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `original_value` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_table` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `preserved_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `resq_orphan_source_unique` (`source_table`,`source_key`,`source_column`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `role_permissions`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `role_permissions`;
CREATE TABLE `role_permissions` (
  `role_id` int NOT NULL,
  `permission_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`role_id`,`permission_id`),
  KEY `idx_role_permissions_permission` (`permission_id`),
  CONSTRAINT `fk_role_permissions_permission` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`permission_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_role_permissions_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `role_permissions` (36 rows)
INSERT INTO `role_permissions` (`role_id`, `permission_id`, `created_at`) VALUES
(7, 1, '2026-12-11 17:34:16'),
(7, 2, '2026-12-11 17:34:16'),
(7, 3, '2026-12-11 17:34:16'),
(7, 4, '2026-12-11 17:34:16'),
(7, 5, '2026-12-11 17:34:16'),
(7, 7, '2026-12-11 17:34:16'),
(7, 8, '2026-12-11 17:34:16'),
(7, 12, '2026-12-11 17:34:16'),
(8, 6, '2026-12-11 17:34:16'),
(8, 7, '2026-12-11 17:34:16'),
(8, 8, '2026-12-11 17:34:16'),
(8, 9, '2026-12-11 17:34:16'),
(8, 11, '2026-12-11 17:34:16'),
(9, 1, '2026-12-11 17:34:16'),
(9, 2, '2026-12-11 17:34:16'),
(9, 5, '2026-12-11 17:34:16'),
(9, 7, '2026-12-11 17:34:16'),
(9, 8, '2026-12-11 17:34:16'),
(10, 1, '2026-12-11 17:34:16'),
(10, 2, '2026-12-11 17:34:16'),
(10, 5, '2026-12-11 17:34:16'),
(10, 7, '2026-12-11 17:34:16'),
(10, 8, '2026-12-11 17:34:16'),
(11, 1, '2026-12-11 17:34:16'),
(11, 2, '2026-12-11 17:34:16'),
(11, 3, '2026-12-11 17:34:16'),
(11, 4, '2026-12-11 17:34:16'),
(11, 5, '2026-12-11 17:34:16'),
(11, 7, '2026-12-11 17:34:16'),
(11, 8, '2026-12-11 17:34:16'),
(12, 1, '2026-12-11 17:34:16'),
(12, 2, '2026-12-11 17:34:16'),
(12, 4, '2026-12-11 17:34:16'),
(12, 5, '2026-12-11 17:34:16'),
(12, 7, '2026-12-11 17:34:16'),
(12, 8, '2026-12-11 17:34:16');

-- ----------------------------------------------------------------------------
-- Table structure for `roles`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `roles`;
CREATE TABLE `roles` (
  `role_id` int NOT NULL,
  `role_key` varchar(50) DEFAULT NULL,
  `role_name` varchar(100) DEFAULT NULL,
  `base_role_key` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`role_id`),
  UNIQUE KEY `uk_roles_role_key` (`role_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `roles` (14 rows)
INSERT INTO `roles` (`role_id`, `role_key`, `role_name`, `base_role_key`) VALUES
(1, 'super_admin', 'Super Admin', NULL),
(2, 'evac_admin', 'Evacuation Admin', NULL),
(3, 'evac_personnel', 'Evacuation Personnel', NULL),
(4, 'captain', 'Captain', NULL),
(5, 'encoder', 'Encoder', NULL),
(6, 'household_resident', 'Household Resident', NULL),
(7, 'chair', 'BDRRMC Committee Chairperson', 'chair'),
(8, 'operations_admin', 'Operations/Admin', 'operations_admin'),
(9, 'mitigation_prevention', 'Mitigation and Prevention Sub-committee', 'mitigation_prevention'),
(10, 'preparedness', 'Preparedness Sub-committee', 'preparedness'),
(11, 'response', 'Response Sub-committee', 'response'),
(12, 'recovery_rehabilitation', 'Recovery and Rehabilitation Sub-committee', 'recovery_rehabilitation'),
(13, 'tl', 'Team Leader', 'rescuer'),
(14, 'tm', 'Team Member', 'rescuer');

-- ----------------------------------------------------------------------------
-- Table structure for `route_coordinates`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `route_coordinates`;
CREATE TABLE `route_coordinates` (
  `coordinate_id` int NOT NULL AUTO_INCREMENT,
  `route_id` int NOT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `sequence_order` int NOT NULL,
  `recorded_at` datetime DEFAULT NULL,
  `accuracy_m` decimal(8,2) DEFAULT NULL,
  PRIMARY KEY (`coordinate_id`),
  KEY `idx_route_coords_route_seq` (`route_id`,`sequence_order`),
  CONSTRAINT `fk_route_coords_route` FOREIGN KEY (`route_id`) REFERENCES `responder_routes` (`route_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `sessions`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `sessions`;
CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` varchar(255) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text,
  `payload` longtext NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- (Transient runtime data skipped for `sessions`)

-- ----------------------------------------------------------------------------
-- Table structure for `severity_levels`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `severity_levels`;
CREATE TABLE `severity_levels` (
  `severity_id` int NOT NULL,
  `severity_key` varchar(50) DEFAULT NULL,
  `severity_label` varchar(100) DEFAULT NULL,
  `severity_desc` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`severity_id`),
  UNIQUE KEY `uk_severity_levels_key` (`severity_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `severity_levels` (32 rows)
INSERT INTO `severity_levels` (`severity_id`, `severity_key`, `severity_label`, `severity_desc`) VALUES
(1, 'tcws_1_low', 'TCWS 1', '39-61 km/h winds'),
(2, 'tcws_2_low', 'TCWS 2', '62-88 km/h winds'),
(3, 'tcws_3_medium', 'TCWS 3', '89-117 km/h winds'),
(4, 'tcws_4_high', 'TCWS 4', '118-184 km/h winds'),
(5, 'tcws_5_critical', 'TCWS 5', '185 km/h or higher winds'),
(6, 'peis_i_low', 'PEIS I', 'Scarcely Perceptible'),
(7, 'peis_ii_low', 'PEIS II', 'Slightly Felt'),
(8, 'peis_iii_low', 'PEIS III', 'Weak'),
(9, 'peis_iv_low', 'PEIS IV', 'Moderately Strong'),
(10, 'peis_v_medium', 'PEIS V', 'Strong'),
(11, 'peis_vi_medium', 'PEIS VI', 'Very Strong'),
(12, 'peis_vii_high', 'PEIS VII', 'Destructive'),
(13, 'peis_viii_high', 'PEIS VIII', 'Very Destructive'),
(14, 'peis_ix_critical', 'PEIS IX', 'Devastating'),
(15, 'peis_x_critical', 'PEIS X', 'Completely Devastating'),
(16, 'flood_alert_low', 'PAGASA Alert', 'basin assessment level (~40% full)'),
(17, 'flood_alarm_medium', 'PAGASA Alarm', 'basin assessment level (~60% full)'),
(18, 'flood_critical', 'PAGASA Critical', 'basin assessment level (100% full)'),
(19, 'volcano_alert_0_low', 'PHIVOLCS Alert Level 0', 'Normal'),
(20, 'volcano_alert_1_low', 'PHIVOLCS Alert Level 1', 'Abnormal'),
(21, 'volcano_alert_2_medium', 'PHIVOLCS Alert Level 2', 'Increasing unrest'),
(22, 'volcano_alert_3_high', 'PHIVOLCS Alert Level 3', 'Magmatic unrest'),
(23, 'volcano_alert_4_critical', 'PHIVOLCS Alert Level 4', 'Hazardous eruption imminent'),
(24, 'volcano_alert_5_critical', 'PHIVOLCS Alert Level 5', 'Hazardous eruption ongoing'),
(25, 'landslide_small_low', 'Small-scale', 'localized impact'),
(26, 'landslide_medium', 'Medium-scale', 'multi-barangay or inter-agency response'),
(27, 'landslide_large_high', 'Large-scale', 'widespread impact or catastrophe'),
(28, 'fire_small_low', 'Small-scale', 'localized impact'),
(29, 'fire_medium', 'Medium-scale', 'multi-barangay or inter-agency response'),
(30, 'fire_large_high', 'Large-scale', 'widespread impact or catastrophe'),
(31, 'sample_signal_no_1', 'signal no 1', 'test only'),
(32, 'sample_signal_no_2', 'signal no 2', 'test 2');

-- ----------------------------------------------------------------------------
-- Table structure for `sitios`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `sitios`;
CREATE TABLE `sitios` (
  `sitio_id` int NOT NULL,
  `sitio_name` varchar(100) DEFAULT NULL,
  `barangay_id` int NOT NULL,
  PRIMARY KEY (`sitio_id`),
  KEY `idx_sitios_barangay` (`barangay_id`),
  CONSTRAINT `fk_sitios_barangay` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`barangay_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `sitios` (14 rows)
INSERT INTO `sitios` (`sitio_id`, `sitio_name`, `barangay_id`) VALUES
(1, 'Camansi', 396),
(2, 'Club', 396),
(3, 'Kawayan', 396),
(4, 'Kolo', 396),
(5, 'Lawis', 396),
(6, 'Manga', 396),
(7, 'Manggasan', 396),
(8, 'Paglaum', 396),
(9, 'San Juan', 396),
(10, 'Tromar', 396),
(11, 'Tupas', 396),
(12, 'Viking', 396),
(13, 'Ybanez Compounds', 396),
(14, 'Larima', 396);

-- ----------------------------------------------------------------------------
-- Table structure for `situation_report_submissions`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `situation_report_submissions`;
CREATE TABLE `situation_report_submissions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `sit_rep_id` int NOT NULL,
  `submitted_at` timestamp NOT NULL,
  `delivered_by` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `received_by` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `recorded_by` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `situation_report_submissions_sit_rep_id_index` (`sit_rep_id`),
  CONSTRAINT `resq_65e805833d7f909a_fk` FOREIGN KEY (`sit_rep_id`) REFERENCES `situation_reports` (`sit_rep_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `situation_reports`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `situation_reports`;
CREATE TABLE `situation_reports` (
  `sit_rep_id` int NOT NULL AUTO_INCREMENT,
  `report_number` varchar(80) DEFAULT NULL,
  `disaster_id` varchar(255) DEFAULT NULL,
  `created_by_admin_id` varchar(255) DEFAULT NULL,
  `household_id` varchar(255) DEFAULT NULL,
  `summary` text,
  `report_status` varchar(30) NOT NULL DEFAULT 'draft',
  `reviewed_by_user_id` varchar(255) DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `escalated_to` varchar(150) DEFAULT NULL,
  `is_archived` tinyint(1) DEFAULT NULL,
  `generated_at` datetime NOT NULL,
  `archived_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `schema_version` varchar(8) NOT NULL DEFAULT '2.0',
  `sitrep_type` varchar(16) DEFAULT NULL,
  `approved_by` varchar(150) DEFAULT NULL,
  `operator_inputs` json DEFAULT NULL,
  PRIMARY KEY (`sit_rep_id`),
  UNIQUE KEY `uk_sitrep_number` (`report_number`),
  KEY `idx_sitrep_disaster` (`disaster_id`,`generated_at`),
  KEY `idx_sitrep_household` (`household_id`),
  CONSTRAINT `fk_sitrep_disaster` FOREIGN KEY (`disaster_id`) REFERENCES `disaster_events` (`event_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_sitrep_household` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `situation_reports` (3 rows)
INSERT INTO `situation_reports` (`sit_rep_id`, `report_number`, `disaster_id`, `created_by_admin_id`, `household_id`, `summary`, `report_status`, `reviewed_by_user_id`, `reviewed_at`, `escalated_to`, `is_archived`, `generated_at`, `archived_at`, `updated_at`, `schema_version`, `sitrep_type`, `approved_by`, `operator_inputs`) VALUES
(1, '1', 'EVT-20261107-7701', 'USR-CHAIR-0001', NULL, '{\"schema_version\":\"4.0\",\"operator_inputs\":[],\"report\":{\"supersedes\":null,\"report_number\":\"1\",\"period_start\":\"Nov 07, 2026 2:26 PM\",\"period_end\":\"Nov 08, 2026 8:45 AM\",\"prepared_by\":\"Nina Kathleen Barro\",\"reviewed_by\":null,\"approved_by\":null,\"report_type\":\"final\",\"generated_at\":\"Nov 08, 2026 8:45 AM\",\"next_report\":\"Final report filed\"},\"barangay_profile\":{\"profile_id\":null,\"barangay_id\":396,\"barangay_code\":\"BRGY-MAMBALING\",\"name\":\"Barangay Mambaling\",\"city_name\":\"Cebu City\",\"province_name\":\"Cebu\",\"office_address\":null,\"contact_number\":null,\"email\":null,\"center\":{\"latitude\":10.29025,\"longitude\":123.88325},\"bounds\":[[10.2835,123.8715],[10.297,123.895]],\"map_zoom\":15,\"weather_name\":\"Barangay Mambaling\",\"weather\":{\"latitude\":10.2922,\"longitude\":123.8763},\"source\":\"SafeTrack/shared barangays table\"},\"event\":{\"event_id\":\"EVT-20261107-7701\",\"name\":\"BAGYONG ANNA\",\"type\":\"Typhoon\",\"severity\":\"TCWS 5\",\"severity_key\":\"tcws_5_critical\",\"declared_at\":\"Nov 07, 2026 2:26 PM\",\"declared_time\":\"2:26 PM\",\"finished_at\":\"Nov 08, 2026 8:45 AM\",\"status\":\"Closed\",\"situation_status\":\"Final monitoring closed\",\"scope\":\"All registered family units in barangay scope\",\"coverage\":\"14 registered family units in scope\"},\"population_tables\":{\"affected\":[{\"sitio\":\"Camansi\",\"purok\":\"Purok 1\",\"families\":0,\"persons\":0},{\"sitio\":\"Club\",\"purok\":\"Purok 2\",\"families\":0,\"persons\":0},{\"sitio\":\"Kawayan\",\"purok\":\"Purok 3\",\"families\":0,\"persons\":0},{\"sitio\":\"Kolo\",\"purok\":\"Purok 1\",\"families\":0,\"persons\":0},{\"sitio\":\"Larima\",\"purok\":\"Purok 2\",\"families\":0,\"persons\":0},{\"sitio\":\"Lawis\",\"purok\":\"Purok 4\",\"families\":0,\"persons\":0},{\"sitio\":\"Manga\",\"purok\":\"Purok 2\",\"families\":0,\"persons\":0},{\"sitio\":\"Manggasan\",\"purok\":\"Purok 3\",\"families\":0,\"persons\":0},{\"sitio\":\"Paglaum\",\"purok\":\"Purok 1\",\"families\":0,\"persons\":0},{\"sitio\":\"San\",\"purok\":\"Purok 2\",\"families\":0,\"persons\":0},{\"sitio\":\"Tromar\",\"purok\":\"Purok 3\",\"families\":0,\"persons\":0},{\"sitio\":\"Tupas\",\"purok\":\"Purok 1\",\"families\":0,\"persons\":0},{\"sitio\":\"Viking\",\"purok\":\"Purok 2\",\"families\":0,\"persons\":0},{\"sitio\":\"Ybanez Compounds\",\"purok\":\"Purok 4\",\"families\":0,\"persons\":0}],\"displaced\":{\"inside\":[{\"sitio\":\"Camansi\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Club\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Kawayan\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Kolo\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Larima\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Lawis\",\"purok\":\"Purok 4\",\"families\":null,\"persons\":null},{\"sitio\":\"Manga\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Manggasan\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Paglaum\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"San\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Tromar\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Tupas\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Viking\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Ybanez Compounds\",\"purok\":\"Purok 4\",\"families\":null,\"persons\":null}],\"outside\":[{\"sitio\":\"Camansi\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Club\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Kawayan\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Kolo\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Larima\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Lawis\",\"purok\":\"Purok 4\",\"families\":null,\"persons\":null},{\"sitio\":\"Manga\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Manggasan\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Paglaum\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"San\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Tromar\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Tupas\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Viking\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Ybanez Compounds\",\"purok\":\"Purok 4\",\"families\":null,\"persons\":null}],\"total\":[{\"sitio\":\"Camansi\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Club\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Kawayan\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Kolo\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Larima\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Lawis\",\"purok\":\"Purok 4\",\"families\":null,\"persons\":null},{\"sitio\":\"Manga\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Manggasan\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Paglaum\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"San\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Tromar\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Tupas\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Viking\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Ybanez Compounds\",\"purok\":\"Purok 4\",\"families\":null,\"persons\":null}]},\"inside_demographics\":[[\"Male\",null],[\"Female\",null],[\"Infants (under 1)\",null],[\"Children (1\\u201317)\",null],[\"Elderly (60+)\",null],[\"PWD\",null],[\"Pregnant\",null],[\"Lactating\",null]]},\"weather\":{\"condition\":\"Rainy\",\"wind\":\"14.30 km/h NE\",\"rainfall\":\"0.20 mm\",\"temperature\":\"27 C\",\"source\":\"Open-Meteo Forecast API - 2:15 PM\",\"advisory\":\"High rainfall potential. Monitor flood-prone and low-lying puroks. Confirm official warnings through PAGASA before broadcasting.\"},\"household\":{\"total\":14,\"reported\":0,\"progress_percent\":0,\"progress_text\":\"0%\",\"progress_sub\":\"0 / 14\",\"safe_total\":0,\"safe_only\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":14,\"safe_percent\":0,\"evacuated_percent\":0,\"unsafe_percent\":0,\"unchecked_percent\":100,\"affected\":0,\"details\":[],\"puroks\":[{\"purok\":\"Purok 1\",\"sitio\":\"Camansi\",\"persons\":2,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":1,\"sitio_id\":1,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"purok\":\"Purok 2\",\"sitio\":\"Club\",\"persons\":2,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":5,\"sitio_id\":2,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"purok\":\"Purok 3\",\"sitio\":\"Kawayan\",\"persons\":2,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":10,\"sitio_id\":3,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"purok\":\"Purok 1\",\"sitio\":\"Kolo\",\"persons\":2,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":11,\"sitio_id\":4,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"purok\":\"Purok 2\",\"sitio\":\"Larima\",\"persons\":2,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":49,\"sitio_id\":14,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"purok\":\"Purok 4\",\"sitio\":\"Lawis\",\"persons\":2,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":18,\"sitio_id\":5,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"purok\":\"Purok 2\",\"sitio\":\"Manga\",\"persons\":2,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":21,\"sitio_id\":6,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"purok\":\"Purok 3\",\"sitio\":\"Manggasan\",\"persons\":2,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":26,\"sitio_id\":7,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"purok\":\"Purok 1\",\"sitio\":\"Paglaum\",\"persons\":2,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":27,\"sitio_id\":8,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"purok\":\"Purok 2\",\"sitio\":\"San\",\"persons\":2,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":32,\"sitio_id\":9,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"purok\":\"Purok 3\",\"sitio\":\"Tromar\",\"persons\":2,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":36,\"sitio_id\":10,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"purok\":\"Purok 1\",\"sitio\":\"Tupas\",\"persons\":2,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":38,\"sitio_id\":11,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"purok\":\"Purok 2\",\"sitio\":\"Viking\",\"persons\":2,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":42,\"sitio_id\":12,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"purok\":\"Purok 4\",\"sitio\":\"Ybanez Compounds\",\"persons\":2,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":47,\"sitio_id\":13,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1}],\"sitios\":[{\"sitio\":\"Camansi\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Club\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Kawayan\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Kolo\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Larima\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Lawis\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Manga\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Manggasan\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Paglaum\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"San\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Tromar\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Tupas\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Viking\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Ybanez Compounds\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1}]},\"casualties\":{\"deaths\":null,\"missing\":null,\"injured\":null,\"rescued\":null,\"unsafe\":null},\"dispatch\":{\"total\":0,\"dispatched\":0,\"on_scene\":0,\"completed\":0,\"rows\":[],\"timeline\":[{\"time\":\"Nov 07, 2026 2:26 PM\",\"title\":\"Public broadcast\",\"actor\":\"BAKWIT NA ALL ASAP\",\"detail\":\"Barangay Wide alert sent\",\"status\":\"Saved\",\"tone\":\"green\"},{\"time\":\"Nov 07, 2026 2:43 PM\",\"title\":\"Public broadcast\",\"actor\":\"BAKWIT NA ALL ASAP\",\"detail\":\"Barangay Wide alert sent\",\"status\":\"Saved\",\"tone\":\"green\"}],\"raw_outcomes\":[{\"safe_count\":null,\"evacuated_count\":null,\"unsafe_count\":null,\"injured_count\":null,\"missing_count\":null}]},\"evacuation\":{\"households\":[],\"members\":[],\"sites\":[]},\"damage\":{\"partial\":null,\"total\":null,\"cost\":null},\"resources\":{\"needs_validation\":0,\"verified\":0,\"forwarded\":0,\"returned\":0,\"rows\":[]},\"actions_text\":\"Closed active event \\\"BAGYONG ANNA\\\". Summary: 0/14 households reported; safe total 0; evacuated 0; unsafe 0; status logs 0; dispatch assignments 0; resource requests 0; weather snapshots 1; broadcasts 2; situation reports 0.\",\"included_sections\":[\"I\",\"II\",\"IV\",\"V\",\"VI\",\"VII\"]}', 'generated', NULL, NULL, NULL, 0, '2026-11-08 08:45:52', NULL, '2026-11-08 08:45:52', '4.0', 'final', NULL, '[]'),
(2, 'SITREP-20261214-0006', 'EVT-20261213-PP4G2E', 'USR-OPS-0001', NULL, '{\"schema_version\":\"4.0\",\"operator_inputs\":[],\"report\":{\"supersedes\":null,\"report_number\":\"SITREP-20261214-0006\",\"period_start\":\"Dec 13, 2026 8:15 AM\",\"period_end\":\"Dec 14, 2026 6:46 PM\",\"prepared_by\":\"Kathleen Barro\",\"reviewed_by\":null,\"approved_by\":null,\"report_type\":\"final\",\"generated_at\":\"Dec 14, 2026 6:46 PM\",\"next_report\":\"Final report filed\"},\"barangay_profile\":{\"profile_id\":null,\"barangay_id\":396,\"barangay_code\":\"BRGY-MAMBALING\",\"name\":\"Barangay Mambaling\",\"city_name\":\"Cebu City\",\"province_name\":\"Cebu\",\"office_address\":null,\"contact_number\":null,\"email\":null,\"center\":{\"latitude\":10.29025,\"longitude\":123.88325},\"bounds\":[[10.2835,123.8715],[10.297,123.895]],\"map_zoom\":15,\"weather_name\":\"Barangay Mambaling\",\"weather\":{\"latitude\":10.2922,\"longitude\":123.8763},\"source\":\"SafeTrack/shared barangays table\"},\"event\":{\"event_id\":\"EVT-20261213-PP4G2E\",\"name\":\"Typhoon Clara\",\"type\":\"Typhoon\",\"severity\":\"TCWS 3\",\"severity_key\":\"tcws_3_medium\",\"declared_at\":\"Dec 13, 2026 8:15 AM\",\"declared_time\":\"8:15 AM\",\"finished_at\":\"Dec 14, 2026 6:46 PM\",\"status\":\"Closed\",\"situation_status\":\"Final monitoring closed\",\"scope\":\"All registered family units in barangay scope\",\"coverage\":\"13 registered family units in scope\"},\"population_tables\":{\"affected\":[{\"sitio\":\"Camansi\",\"purok\":\"Purok 1\",\"sitio_id\":1,\"purok_id\":1,\"families\":0,\"persons\":0,\"registered_households\":1,\"registered_members\":null,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0}},{\"sitio\":\"Club\",\"purok\":\"Purok 2\",\"sitio_id\":2,\"purok_id\":5,\"families\":0,\"persons\":0,\"registered_households\":1,\"registered_members\":null,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0}},{\"sitio\":\"Kawayan\",\"purok\":\"Purok 3\",\"sitio_id\":3,\"purok_id\":10,\"families\":0,\"persons\":0,\"registered_households\":1,\"registered_members\":null,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0}},{\"sitio\":\"Kolo\",\"purok\":\"Purok 1\",\"sitio_id\":4,\"purok_id\":11,\"families\":0,\"persons\":0,\"registered_households\":1,\"registered_members\":null,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0}},{\"sitio\":\"Larima\",\"purok\":\"Purok 2\",\"sitio_id\":14,\"purok_id\":49,\"families\":0,\"persons\":0,\"registered_households\":1,\"registered_members\":null,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0}},{\"sitio\":\"Lawis\",\"purok\":\"Purok 4\",\"sitio_id\":5,\"purok_id\":18,\"families\":0,\"persons\":0,\"registered_households\":1,\"registered_members\":null,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0}},{\"sitio\":\"Manga\",\"purok\":\"Purok 2\",\"sitio_id\":6,\"purok_id\":21,\"families\":0,\"persons\":0,\"registered_households\":1,\"registered_members\":null,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0}},{\"sitio\":\"Manggasan\",\"purok\":\"Purok 3\",\"sitio_id\":7,\"purok_id\":26,\"families\":0,\"persons\":0,\"registered_households\":1,\"registered_members\":null,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0}},{\"sitio\":\"Paglaum\",\"purok\":\"Purok 1\",\"sitio_id\":8,\"purok_id\":27,\"families\":0,\"persons\":0,\"registered_households\":1,\"registered_members\":null,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0}},{\"sitio\":\"Tromar\",\"purok\":\"Purok 3\",\"sitio_id\":10,\"purok_id\":36,\"families\":0,\"persons\":0,\"registered_households\":1,\"registered_members\":null,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0}},{\"sitio\":\"Tupas\",\"purok\":\"Purok 1\",\"sitio_id\":11,\"purok_id\":38,\"families\":0,\"persons\":0,\"registered_households\":1,\"registered_members\":null,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0}},{\"sitio\":\"Viking\",\"purok\":\"Purok 2\",\"sitio_id\":12,\"purok_id\":42,\"families\":0,\"persons\":0,\"registered_households\":1,\"registered_members\":null,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0}},{\"sitio\":\"Ybanez Compounds\",\"purok\":\"Purok 4\",\"sitio_id\":13,\"purok_id\":47,\"families\":0,\"persons\":0,\"registered_households\":1,\"registered_members\":null,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0}}],\"displaced\":{\"inside\":[{\"sitio\":\"Camansi\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Club\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Kawayan\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Kolo\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Larima\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Lawis\",\"purok\":\"Purok 4\",\"families\":null,\"persons\":null},{\"sitio\":\"Manga\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Manggasan\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Paglaum\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Tromar\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Tupas\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Viking\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Ybanez Compounds\",\"purok\":\"Purok 4\",\"families\":null,\"persons\":null}],\"outside\":[{\"sitio\":\"Camansi\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Club\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Kawayan\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Kolo\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Larima\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Lawis\",\"purok\":\"Purok 4\",\"families\":null,\"persons\":null},{\"sitio\":\"Manga\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Manggasan\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Paglaum\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Tromar\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Tupas\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Viking\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Ybanez Compounds\",\"purok\":\"Purok 4\",\"families\":null,\"persons\":null}],\"total\":[{\"sitio\":\"Camansi\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Club\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Kawayan\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Kolo\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Larima\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Lawis\",\"purok\":\"Purok 4\",\"families\":null,\"persons\":null},{\"sitio\":\"Manga\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Manggasan\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Paglaum\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Tromar\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Tupas\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Viking\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Ybanez Compounds\",\"purok\":\"Purok 4\",\"families\":null,\"persons\":null}]},\"inside_demographics\":[[\"Male\",null],[\"Female\",null],[\"Infants (under 1)\",null],[\"Children (1\\u201317)\",null],[\"Elderly (60+)\",null],[\"PWD\",null],[\"Pregnant\",null],[\"Lactating\",null]]},\"broadcast_statuses\":[],\"broadcast_status_by_purok\":[],\"population_roster\":null,\"weather\":{\"condition\":\"Cloudy\",\"wind\":\"8.40 km/h NE\",\"rainfall\":\"0.00 mm\",\"temperature\":\"26.2 C\",\"source\":\"Open-Meteo Forecast API - 6:00 PM\",\"advisory\":\"High rainfall potential. Monitor flood-prone and low-lying puroks. Confirm official warnings through PAGASA before broadcasting.\"},\"household\":{\"total\":13,\"reported\":0,\"progress_percent\":0,\"progress_text\":\"0%\",\"progress_sub\":\"0 / 13\",\"safe_total\":0,\"safe_only\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":13,\"safe_percent\":0,\"evacuated_percent\":0,\"unsafe_percent\":0,\"unchecked_percent\":100,\"affected\":0,\"details\":[],\"puroks\":[{\"purok\":\"Purok 1\",\"sitio\":\"Camansi\",\"persons\":null,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":1,\"sitio_id\":1,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0},\"unchecked\":1},{\"purok\":\"Purok 2\",\"sitio\":\"Club\",\"persons\":null,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":5,\"sitio_id\":2,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0},\"unchecked\":1},{\"purok\":\"Purok 3\",\"sitio\":\"Kawayan\",\"persons\":null,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":10,\"sitio_id\":3,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0},\"unchecked\":1},{\"purok\":\"Purok 1\",\"sitio\":\"Kolo\",\"persons\":null,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":11,\"sitio_id\":4,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0},\"unchecked\":1},{\"purok\":\"Purok 2\",\"sitio\":\"Larima\",\"persons\":null,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":49,\"sitio_id\":14,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0},\"unchecked\":1},{\"purok\":\"Purok 4\",\"sitio\":\"Lawis\",\"persons\":null,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":18,\"sitio_id\":5,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0},\"unchecked\":1},{\"purok\":\"Purok 2\",\"sitio\":\"Manga\",\"persons\":null,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":21,\"sitio_id\":6,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0},\"unchecked\":1},{\"purok\":\"Purok 3\",\"sitio\":\"Manggasan\",\"persons\":null,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":26,\"sitio_id\":7,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0},\"unchecked\":1},{\"purok\":\"Purok 1\",\"sitio\":\"Paglaum\",\"persons\":null,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":27,\"sitio_id\":8,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0},\"unchecked\":1},{\"purok\":\"Purok 3\",\"sitio\":\"Tromar\",\"persons\":null,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":36,\"sitio_id\":10,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0},\"unchecked\":1},{\"purok\":\"Purok 1\",\"sitio\":\"Tupas\",\"persons\":null,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":38,\"sitio_id\":11,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0},\"unchecked\":1},{\"purok\":\"Purok 2\",\"sitio\":\"Viking\",\"persons\":null,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":42,\"sitio_id\":12,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0},\"unchecked\":1},{\"purok\":\"Purok 4\",\"sitio\":\"Ybanez Compounds\",\"persons\":null,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":47,\"sitio_id\":13,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0},\"unchecked\":1}],\"sitios\":[{\"sitio\":\"Camansi\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Club\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Kawayan\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Kolo\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Larima\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Lawis\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Manga\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Manggasan\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Paglaum\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Tromar\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Tupas\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Viking\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Ybanez Compounds\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1}]},\"casualties\":{\"deaths\":null,\"missing\":0,\"injured\":0,\"rescued\":0,\"unsafe\":0},\"dispatch\":{\"total\":1,\"dispatched\":1,\"on_scene\":0,\"completed\":0,\"rows\":[{\"team\":\"Health, First Aid and Psychosocial Support Team\",\"deployed_at\":\"Dec 14, 2026 4:34 PM\",\"area\":\"Purok 1, Camansi\",\"households_reached\":\"0 / 1\",\"outcomes\":\"safe 0 / evac 0 / unsafe 0 / injured 0 / missing 0\",\"status\":\"Dispatched\",\"status_tone\":\"blue\",\"outcome_counts\":{\"safe_count\":0,\"evacuated_count\":0,\"unsafe_count\":0,\"injured_count\":0,\"missing_count\":0,\"pending_count\":0,\"outcome_notes\":null}}],\"timeline\":[{\"time\":\"Dec 14, 2026 4:34 PM\",\"title\":\"Dispatch assignment\",\"actor\":\"Health, First Aid and Psychosocial Support Team\",\"detail\":\"Purok 1, Camansi\",\"status\":\"Dispatched\",\"tone\":\"blue\"}],\"raw_outcomes\":[{\"safe_count\":0,\"evacuated_count\":0,\"unsafe_count\":0,\"injured_count\":0,\"missing_count\":0}]},\"evacuation\":{\"households\":[],\"members\":[],\"sites\":[{\"site_id\":\"EC-2026-KOR6F7\",\"name\":\"Alaska Elementary School\",\"status\":\"active\",\"capacity\":250,\"occupancy\":0,\"vacancy\":250,\"assigned_members\":0},{\"site_id\":\"EC-2026-PR7R7V\",\"name\":\"Gymnasium\",\"status\":\"active\",\"capacity\":100,\"occupancy\":0,\"vacancy\":100,\"assigned_members\":0},{\"site_id\":\"EC-2026-BDAARS\",\"name\":\"Mambaling Barangay Gymnasium / Covered Court\",\"status\":\"active\",\"capacity\":400,\"occupancy\":0,\"vacancy\":400,\"assigned_members\":0},{\"site_id\":\"EC-2026-G7LY71\",\"name\":\"Mambaling Barangay Hall\",\"status\":\"active\",\"capacity\":100,\"occupancy\":0,\"vacancy\":100,\"assigned_members\":0},{\"site_id\":\"EC-2026-9M2PAG\",\"name\":\"Mambaling Elementary School\",\"status\":\"active\",\"capacity\":150,\"occupancy\":0,\"vacancy\":150,\"assigned_members\":0},{\"site_id\":\"EC-2026-ZMYOKS\",\"name\":\"Mambaling National High School\",\"status\":\"active\",\"capacity\":350,\"occupancy\":0,\"vacancy\":350,\"assigned_members\":0}]},\"damage\":{\"partial\":null,\"total\":null,\"cost\":null},\"resources\":{\"needs_validation\":0,\"verified\":0,\"forwarded\":0,\"returned\":0,\"rows\":[]},\"actions_text\":\"Closed active event \\\"Typhoon Clara\\\". Summary: 0/13 households reported; safe total 0; evacuated 0; unsafe 0; status logs 0; dispatch assignments 1; resource requests 0; weather snapshots 0; broadcasts 0; situation reports 0.\",\"included_sections\":[\"I\",\"II\",\"IV\",\"V\",\"VI\",\"VII\"]}', 'generated', NULL, NULL, NULL, 0, '2026-12-14 18:46:33', NULL, '2026-12-14 18:46:33', '4.0', 'final', NULL, '[]'),
(3, 'SITREP-20261214-0007', 'EVT-20261214-3100', 'USR-OPS-0001', NULL, '{\"schema_version\":\"4.0\",\"operator_inputs\":{\"overview_text\":null,\"damage_text\":null,\"response_text\":null,\"resources_text\":null},\"report\":{\"supersedes\":null,\"report_number\":\"SITREP-20261214-0007\",\"period_start\":\"Dec 14, 2026 6:49 PM\",\"period_end\":\"Dec 14, 2026 6:58 PM\",\"prepared_by\":\"kath\",\"reviewed_by\":\"barangay captain\",\"approved_by\":\"barangay captain\",\"report_type\":\"progress\",\"generated_at\":\"Dec 14, 2026 6:59 PM\",\"next_report\":\"Dec 14, 2026 8:59 PM\"},\"barangay_profile\":{\"profile_id\":null,\"barangay_id\":396,\"barangay_code\":\"BRGY-MAMBALING\",\"name\":\"Barangay Mambaling\",\"city_name\":\"Cebu City\",\"province_name\":\"Cebu\",\"office_address\":null,\"contact_number\":null,\"email\":null,\"center\":{\"latitude\":10.29025,\"longitude\":123.88325},\"bounds\":[[10.2835,123.8715],[10.297,123.895]],\"map_zoom\":15,\"weather_name\":\"Barangay Mambaling\",\"weather\":{\"latitude\":10.2922,\"longitude\":123.8763},\"source\":\"SafeTrack/shared barangays table\"},\"event\":{\"event_id\":\"EVT-20261214-3100\",\"name\":\"bagyong yolanda\",\"type\":\"Fire\",\"severity\":\"Small-scale\",\"severity_key\":\"fire_small_low\",\"declared_at\":\"Dec 14, 2026 6:49 PM\",\"declared_time\":\"6:49 PM\",\"finished_at\":\"Ongoing\",\"status\":\"Active\",\"situation_status\":\"Active monitoring\",\"scope\":\"All registered family units in barangay scope\",\"coverage\":\"13 registered family units in scope\"},\"population_tables\":{\"affected\":[{\"sitio\":\"Camansi\",\"purok\":\"Purok 1\",\"sitio_id\":1,\"purok_id\":1,\"families\":0,\"persons\":0,\"registered_households\":1,\"registered_members\":null,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0}},{\"sitio\":\"Club\",\"purok\":\"Purok 2\",\"sitio_id\":2,\"purok_id\":5,\"families\":0,\"persons\":0,\"registered_households\":1,\"registered_members\":null,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0}},{\"sitio\":\"Kawayan\",\"purok\":\"Purok 3\",\"sitio_id\":3,\"purok_id\":10,\"families\":0,\"persons\":0,\"registered_households\":1,\"registered_members\":null,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0}},{\"sitio\":\"Kolo\",\"purok\":\"Purok 1\",\"sitio_id\":4,\"purok_id\":11,\"families\":0,\"persons\":0,\"registered_households\":1,\"registered_members\":null,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0}},{\"sitio\":\"Larima\",\"purok\":\"Purok 2\",\"sitio_id\":14,\"purok_id\":49,\"families\":0,\"persons\":0,\"registered_households\":1,\"registered_members\":null,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0}},{\"sitio\":\"Lawis\",\"purok\":\"Purok 4\",\"sitio_id\":5,\"purok_id\":18,\"families\":0,\"persons\":0,\"registered_households\":1,\"registered_members\":null,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0}},{\"sitio\":\"Manga\",\"purok\":\"Purok 2\",\"sitio_id\":6,\"purok_id\":21,\"families\":0,\"persons\":0,\"registered_households\":1,\"registered_members\":null,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0}},{\"sitio\":\"Manggasan\",\"purok\":\"Purok 3\",\"sitio_id\":7,\"purok_id\":26,\"families\":0,\"persons\":0,\"registered_households\":1,\"registered_members\":null,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0}},{\"sitio\":\"Paglaum\",\"purok\":\"Purok 1\",\"sitio_id\":8,\"purok_id\":27,\"families\":0,\"persons\":0,\"registered_households\":1,\"registered_members\":null,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0}},{\"sitio\":\"Tromar\",\"purok\":\"Purok 3\",\"sitio_id\":10,\"purok_id\":36,\"families\":0,\"persons\":0,\"registered_households\":1,\"registered_members\":null,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0}},{\"sitio\":\"Tupas\",\"purok\":\"Purok 1\",\"sitio_id\":11,\"purok_id\":38,\"families\":0,\"persons\":0,\"registered_households\":1,\"registered_members\":null,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0}},{\"sitio\":\"Viking\",\"purok\":\"Purok 2\",\"sitio_id\":12,\"purok_id\":42,\"families\":0,\"persons\":0,\"registered_households\":1,\"registered_members\":null,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0}},{\"sitio\":\"Ybanez Compounds\",\"purok\":\"Purok 4\",\"sitio_id\":13,\"purok_id\":47,\"families\":0,\"persons\":0,\"registered_households\":1,\"registered_members\":null,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0}}],\"displaced\":{\"inside\":[{\"sitio\":\"Camansi\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Club\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Kawayan\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Kolo\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Larima\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Lawis\",\"purok\":\"Purok 4\",\"families\":null,\"persons\":null},{\"sitio\":\"Manga\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Manggasan\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Paglaum\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Tromar\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Tupas\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Viking\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Ybanez Compounds\",\"purok\":\"Purok 4\",\"families\":null,\"persons\":null}],\"outside\":[{\"sitio\":\"Camansi\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Club\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Kawayan\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Kolo\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Larima\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Lawis\",\"purok\":\"Purok 4\",\"families\":null,\"persons\":null},{\"sitio\":\"Manga\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Manggasan\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Paglaum\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Tromar\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Tupas\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Viking\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Ybanez Compounds\",\"purok\":\"Purok 4\",\"families\":null,\"persons\":null}],\"total\":[{\"sitio\":\"Camansi\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Club\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Kawayan\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Kolo\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Larima\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Lawis\",\"purok\":\"Purok 4\",\"families\":null,\"persons\":null},{\"sitio\":\"Manga\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Manggasan\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Paglaum\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Tromar\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Tupas\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Viking\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Ybanez Compounds\",\"purok\":\"Purok 4\",\"families\":null,\"persons\":null}]},\"inside_demographics\":[[\"Male\",null],[\"Female\",null],[\"Infants (under 1)\",null],[\"Children (1\\u201317)\",null],[\"Elderly (60+)\",null],[\"PWD\",null],[\"Pregnant\",null],[\"Lactating\",null]]},\"broadcast_statuses\":[{\"key\":\"safe\",\"label\":\"Safe\"},{\"key\":\"unsafe\",\"label\":\"Unsafe\"},{\"key\":\"needs_help\",\"label\":\"Needs Help\"},{\"key\":\"evacuated\",\"label\":\"Evacuated\"}],\"broadcast_status_by_purok\":[],\"population_roster\":null,\"weather\":{\"condition\":\"Sunny\",\"wind\":\"11.10 km/h NE\",\"rainfall\":\"0.00 mm\",\"temperature\":\"27.3 C\",\"source\":\"Open-Meteo Forecast API - 6:45 PM\",\"advisory\":\"No severe model trigger detected. Continue official source monitoring. Confirm official warnings through PAGASA before broadcasting.\"},\"household\":{\"total\":13,\"reported\":0,\"progress_percent\":0,\"progress_text\":\"0%\",\"progress_sub\":\"0 / 13\",\"safe_total\":0,\"safe_only\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":13,\"safe_percent\":0,\"evacuated_percent\":0,\"unsafe_percent\":0,\"unchecked_percent\":100,\"affected\":0,\"details\":[],\"puroks\":[{\"purok\":\"Purok 1\",\"sitio\":\"Camansi\",\"persons\":null,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":1,\"sitio_id\":1,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0},\"unchecked\":1},{\"purok\":\"Purok 2\",\"sitio\":\"Club\",\"persons\":null,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":5,\"sitio_id\":2,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0},\"unchecked\":1},{\"purok\":\"Purok 3\",\"sitio\":\"Kawayan\",\"persons\":null,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":10,\"sitio_id\":3,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0},\"unchecked\":1},{\"purok\":\"Purok 1\",\"sitio\":\"Kolo\",\"persons\":null,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":11,\"sitio_id\":4,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0},\"unchecked\":1},{\"purok\":\"Purok 2\",\"sitio\":\"Larima\",\"persons\":null,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":49,\"sitio_id\":14,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0},\"unchecked\":1},{\"purok\":\"Purok 4\",\"sitio\":\"Lawis\",\"persons\":null,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":18,\"sitio_id\":5,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0},\"unchecked\":1},{\"purok\":\"Purok 2\",\"sitio\":\"Manga\",\"persons\":null,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":21,\"sitio_id\":6,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0},\"unchecked\":1},{\"purok\":\"Purok 3\",\"sitio\":\"Manggasan\",\"persons\":null,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":26,\"sitio_id\":7,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0},\"unchecked\":1},{\"purok\":\"Purok 1\",\"sitio\":\"Paglaum\",\"persons\":null,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":27,\"sitio_id\":8,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0},\"unchecked\":1},{\"purok\":\"Purok 3\",\"sitio\":\"Tromar\",\"persons\":null,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":36,\"sitio_id\":10,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0},\"unchecked\":1},{\"purok\":\"Purok 1\",\"sitio\":\"Tupas\",\"persons\":null,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":38,\"sitio_id\":11,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0},\"unchecked\":1},{\"purok\":\"Purok 2\",\"sitio\":\"Viking\",\"persons\":null,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":42,\"sitio_id\":12,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0},\"unchecked\":1},{\"purok\":\"Purok 4\",\"sitio\":\"Ybanez Compounds\",\"persons\":null,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":47,\"sitio_id\":13,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"status_counts\":{\"safe\":0,\"unsafe\":0,\"evacuated\":0,\"dead\":0,\"missing\":0,\"injured\":0,\"reported_members\":0},\"unchecked\":1}],\"sitios\":[{\"sitio\":\"Camansi\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Club\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Kawayan\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Kolo\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Larima\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Lawis\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Manga\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Manggasan\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Paglaum\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Tromar\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Tupas\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Viking\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Ybanez Compounds\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1}]},\"casualties\":{\"deaths\":null,\"missing\":0,\"injured\":0,\"rescued\":0,\"unsafe\":0},\"dispatch\":{\"total\":1,\"dispatched\":1,\"on_scene\":0,\"completed\":0,\"rows\":[{\"team\":\"Health, First Aid and Psychosocial Support Team\",\"deployed_at\":\"Dec 14, 2026 6:55 PM\",\"area\":\"Purok 1, Camansi\",\"households_reached\":\"0 / 1\",\"outcomes\":\"safe 0 / evac 0 / unsafe 0 / injured 0 / missing 0\",\"status\":\"Dispatched\",\"status_tone\":\"blue\",\"outcome_counts\":{\"safe_count\":0,\"evacuated_count\":0,\"unsafe_count\":0,\"injured_count\":0,\"missing_count\":0,\"pending_count\":0,\"outcome_notes\":null}}],\"timeline\":[{\"time\":\"Dec 14, 2026 6:49 PM\",\"title\":\"Public broadcast\",\"actor\":\"Title Sample\",\"detail\":\"Selected Puroks alert sent\",\"status\":\"Saved\",\"tone\":\"green\"},{\"time\":\"Dec 14, 2026 6:55 PM\",\"title\":\"Dispatch assignment\",\"actor\":\"Health, First Aid and Psychosocial Support Team\",\"detail\":\"Purok 1, Camansi\",\"status\":\"Dispatched\",\"tone\":\"blue\"}],\"raw_outcomes\":[{\"safe_count\":0,\"evacuated_count\":0,\"unsafe_count\":0,\"injured_count\":0,\"missing_count\":0}]},\"evacuation\":{\"households\":[],\"members\":[],\"sites\":[]},\"damage\":{\"partial\":null,\"total\":null,\"cost\":null},\"resources\":{\"needs_validation\":0,\"verified\":0,\"forwarded\":0,\"returned\":0,\"rows\":[]},\"actions_text\":\"\",\"included_sections\":[\"I\",\"II\",\"IV\",\"V\",\"VI\",\"VII\"],\"household_scope\":{\"sitio_id\":null,\"purok_id\":null,\"label\":\"All sitios \\u00b7 all puroks\",\"areas\":[{\"sitio_id\":\"1\",\"sitio\":\"Camansi\",\"purok_id\":\"1\",\"purok\":\"Purok 1\"},{\"sitio_id\":\"1\",\"sitio\":\"Camansi\",\"purok_id\":\"2\",\"purok\":\"Purok 2\"},{\"sitio_id\":\"1\",\"sitio\":\"Camansi\",\"purok_id\":\"3\",\"purok\":\"Purok 3\"},{\"sitio_id\":\"2\",\"sitio\":\"Club\",\"purok_id\":\"4\",\"purok\":\"Purok 1\"},{\"sitio_id\":\"2\",\"sitio\":\"Club\",\"purok_id\":\"5\",\"purok\":\"Purok 2\"},{\"sitio_id\":\"2\",\"sitio\":\"Club\",\"purok_id\":\"6\",\"purok\":\"Purok 3\"},{\"sitio_id\":\"2\",\"sitio\":\"Club\",\"purok_id\":\"7\",\"purok\":\"Purok 4\"},{\"sitio_id\":\"3\",\"sitio\":\"Kawayan\",\"purok_id\":\"8\",\"purok\":\"Purok 1\"},{\"sitio_id\":\"3\",\"sitio\":\"Kawayan\",\"purok_id\":\"9\",\"purok\":\"Purok 2\"},{\"sitio_id\":\"3\",\"sitio\":\"Kawayan\",\"purok_id\":\"10\",\"purok\":\"Purok 3\"},{\"sitio_id\":\"4\",\"sitio\":\"Kolo\",\"purok_id\":\"11\",\"purok\":\"Purok 1\"},{\"sitio_id\":\"4\",\"sitio\":\"Kolo\",\"purok_id\":\"12\",\"purok\":\"Purok 2\"},{\"sitio_id\":\"4\",\"sitio\":\"Kolo\",\"purok_id\":\"13\",\"purok\":\"Purok 3\"},{\"sitio_id\":\"4\",\"sitio\":\"Kolo\",\"purok_id\":\"14\",\"purok\":\"Purok 4\"},{\"sitio_id\":\"14\",\"sitio\":\"Larima\",\"purok_id\":\"48\",\"purok\":\"Purok 1\"},{\"sitio_id\":\"14\",\"sitio\":\"Larima\",\"purok_id\":\"49\",\"purok\":\"Purok 2\"},{\"sitio_id\":\"14\",\"sitio\":\"Larima\",\"purok_id\":\"50\",\"purok\":\"Purok 3\"},{\"sitio_id\":\"5\",\"sitio\":\"Lawis\",\"purok_id\":\"15\",\"purok\":\"Purok 1\"},{\"sitio_id\":\"5\",\"sitio\":\"Lawis\",\"purok_id\":\"16\",\"purok\":\"Purok 2\"},{\"sitio_id\":\"5\",\"sitio\":\"Lawis\",\"purok_id\":\"17\",\"purok\":\"Purok 3\"},{\"sitio_id\":\"5\",\"sitio\":\"Lawis\",\"purok_id\":\"18\",\"purok\":\"Purok 4\"},{\"sitio_id\":\"5\",\"sitio\":\"Lawis\",\"purok_id\":\"19\",\"purok\":\"Purok 5\"},{\"sitio_id\":\"6\",\"sitio\":\"Manga\",\"purok_id\":\"20\",\"purok\":\"Purok 1\"},{\"sitio_id\":\"6\",\"sitio\":\"Manga\",\"purok_id\":\"21\",\"purok\":\"Purok 2\"},{\"sitio_id\":\"6\",\"sitio\":\"Manga\",\"purok_id\":\"22\",\"purok\":\"Purok 3\"},{\"sitio_id\":\"6\",\"sitio\":\"Manga\",\"purok_id\":\"23\",\"purok\":\"Purok 4\"},{\"sitio_id\":\"7\",\"sitio\":\"Manggasan\",\"purok_id\":\"24\",\"purok\":\"Purok 1\"},{\"sitio_id\":\"7\",\"sitio\":\"Manggasan\",\"purok_id\":\"25\",\"purok\":\"Purok 2\"},{\"sitio_id\":\"7\",\"sitio\":\"Manggasan\",\"purok_id\":\"26\",\"purok\":\"Purok 3\"},{\"sitio_id\":\"8\",\"sitio\":\"Paglaum\",\"purok_id\":\"27\",\"purok\":\"Purok 1\"},{\"sitio_id\":\"8\",\"sitio\":\"Paglaum\",\"purok_id\":\"28\",\"purok\":\"Purok 2\"},{\"sitio_id\":\"8\",\"sitio\":\"Paglaum\",\"purok_id\":\"29\",\"purok\":\"Purok 3\"},{\"sitio_id\":\"8\",\"sitio\":\"Paglaum\",\"purok_id\":\"30\",\"purok\":\"Purok 4\"},{\"sitio_id\":\"9\",\"sitio\":\"San Juan\",\"purok_id\":\"31\",\"purok\":\"Purok 1\"},{\"sitio_id\":\"9\",\"sitio\":\"San Juan\",\"purok_id\":\"32\",\"purok\":\"Purok 2\"},{\"sitio_id\":\"9\",\"sitio\":\"San Juan\",\"purok_id\":\"33\",\"purok\":\"Purok 3\"},{\"sitio_id\":\"10\",\"sitio\":\"Tromar\",\"purok_id\":\"34\",\"purok\":\"Purok 1\"},{\"sitio_id\":\"10\",\"sitio\":\"Tromar\",\"purok_id\":\"35\",\"purok\":\"Purok 2\"},{\"sitio_id\":\"10\",\"sitio\":\"Tromar\",\"purok_id\":\"36\",\"purok\":\"Purok 3\"},{\"sitio_id\":\"10\",\"sitio\":\"Tromar\",\"purok_id\":\"37\",\"purok\":\"Purok 4\"},{\"sitio_id\":\"11\",\"sitio\":\"Tupas\",\"purok_id\":\"38\",\"purok\":\"Purok 1\"},{\"sitio_id\":\"11\",\"sitio\":\"Tupas\",\"purok_id\":\"39\",\"purok\":\"Purok 2\"},{\"sitio_id\":\"11\",\"sitio\":\"Tupas\",\"purok_id\":\"40\",\"purok\":\"Purok 3\"},{\"sitio_id\":\"12\",\"sitio\":\"Viking\",\"purok_id\":\"41\",\"purok\":\"Purok 1\"},{\"sitio_id\":\"12\",\"sitio\":\"Viking\",\"purok_id\":\"42\",\"purok\":\"Purok 2\"},{\"sitio_id\":\"12\",\"sitio\":\"Viking\",\"purok_id\":\"43\",\"purok\":\"Purok 3\"},{\"sitio_id\":\"13\",\"sitio\":\"Ybanez Compounds\",\"purok_id\":\"44\",\"purok\":\"Purok 1\"},{\"sitio_id\":\"13\",\"sitio\":\"Ybanez Compounds\",\"purok_id\":\"45\",\"purok\":\"Purok 2\"},{\"sitio_id\":\"13\",\"sitio\":\"Ybanez Compounds\",\"purok_id\":\"46\",\"purok\":\"Purok 3\"},{\"sitio_id\":\"13\",\"sitio\":\"Ybanez Compounds\",\"purok_id\":\"47\",\"purok\":\"Purok 4\"}]},\"include_households\":true}', 'generated', NULL, NULL, NULL, 0, '2026-12-14 18:59:14', NULL, '2026-12-14 18:59:14', '4.0', 'progress', 'barangay captain', '{\"damage_text\": null, \"overview_text\": null, \"response_text\": null, \"resources_text\": null}');

-- ----------------------------------------------------------------------------
-- Table structure for `status_reminders`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `status_reminders`;
CREATE TABLE `status_reminders` (
  `reminder_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `event_id` varchar(255) NOT NULL,
  `household_id` varchar(255) NOT NULL,
  `member_id` varchar(255) NOT NULL,
  `attempt` tinyint unsigned NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'pending',
  `scheduled_at` timestamp NOT NULL,
  `sent_at` timestamp NULL DEFAULT NULL,
  `stopped_at` timestamp NULL DEFAULT NULL,
  `member_delivery` varchar(30) DEFAULT NULL,
  `household_delivery` varchar(30) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`reminder_id`),
  UNIQUE KEY `status_reminders_event_member_attempt_unique` (`event_id`,`member_id`,`attempt`),
  KEY `status_reminders_due_index` (`status`,`scheduled_at`),
  KEY `status_reminders_household_index` (`event_id`,`household_id`,`status`),
  KEY `fk_status_reminders_household` (`household_id`),
  KEY `fk_status_reminders_member` (`member_id`),
  CONSTRAINT `fk_status_reminders_event` FOREIGN KEY (`event_id`) REFERENCES `disaster_events` (`event_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_status_reminders_household` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_status_reminders_member` FOREIGN KEY (`member_id`) REFERENCES `household_members` (`member_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `sync_events`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `sync_events`;
CREATE TABLE `sync_events` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `client_event_id` char(36) NOT NULL,
  `device_id` bigint NOT NULL,
  `type` varchar(40) NOT NULL,
  `status` enum('received','processed','failed') NOT NULL DEFAULT 'received',
  `error_message` varchar(255) DEFAULT NULL,
  `received_at` timestamp NOT NULL,
  `result_json` json DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `sync_events_client_event_id_unique` (`client_event_id`),
  KEY `sync_events_device_received_at_index` (`device_id`,`received_at`),
  CONSTRAINT `sync_events_device_id_foreign` FOREIGN KEY (`device_id`) REFERENCES `device_tokens` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `trip_points`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `trip_points`;
CREATE TABLE `trip_points` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `trip_id` bigint unsigned NOT NULL,
  `lat` decimal(10,7) NOT NULL,
  `lng` decimal(10,7) NOT NULL,
  `accuracy` decimal(8,2) DEFAULT NULL,
  `speed` decimal(8,3) DEFAULT NULL,
  `heading` decimal(6,2) DEFAULT NULL,
  `recorded_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `trip_points_trip_recorded_at_index` (`trip_id`,`recorded_at`),
  CONSTRAINT `trip_points_trip_id_foreign` FOREIGN KEY (`trip_id`) REFERENCES `dispatch_trips` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `trusted_households`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `trusted_households`;
CREATE TABLE `trusted_households` (
  `connection_id` varchar(80) NOT NULL,
  `requesting_household_id` varchar(255) NOT NULL,
  `trusted_household_id` varchar(255) NOT NULL,
  `reason` text NOT NULL,
  `validation_status` varchar(30) NOT NULL DEFAULT 'pending',
  `member_relationships` json DEFAULT NULL,
  `created_by_user_id` varchar(255) DEFAULT NULL,
  `validated_by_user_id` varchar(255) DEFAULT NULL,
  `validated_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`connection_id`),
  KEY `idx_trusted_households_requesting` (`requesting_household_id`),
  KEY `idx_trusted_households_trusted` (`trusted_household_id`),
  KEY `idx_trusted_households_status` (`validation_status`),
  CONSTRAINT `fk_trusted_hh_requesting` FOREIGN KEY (`requesting_household_id`) REFERENCES `households` (`household_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_trusted_hh_trusted` FOREIGN KEY (`trusted_household_id`) REFERENCES `households` (`household_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `unit_allocations`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `unit_allocations`;
CREATE TABLE `unit_allocations` (
  `allocation_id` int NOT NULL AUTO_INCREMENT,
  `evacuation_id` int NOT NULL,
  `unit_id` int NOT NULL,
  `assigned_by` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`allocation_id`),
  KEY `idx_unit_alloc_evac` (`evacuation_id`),
  KEY `idx_unit_alloc_unit` (`unit_id`),
  KEY `idx_unit_alloc_assigned_by` (`assigned_by`),
  CONSTRAINT `fk_unit_alloc_assigned_by` FOREIGN KEY (`assigned_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_unit_alloc_evac` FOREIGN KEY (`evacuation_id`) REFERENCES `evacuation_records` (`evacuation_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_unit_alloc_unit` FOREIGN KEY (`unit_id`) REFERENCES `accommodation_units` (`unit_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `unit_allocations` (1 rows)
INSERT INTO `unit_allocations` (`allocation_id`, `evacuation_id`, `unit_id`, `assigned_by`) VALUES
(14, 24, 11, 'EPE-2026-JKSM7O');

-- ----------------------------------------------------------------------------
-- Table structure for `user_notifications`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `user_notifications`;
CREATE TABLE `user_notifications` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` varchar(255) NOT NULL,
  `type` varchar(50) NOT NULL DEFAULT 'general',
  `title` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `data` json DEFAULT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_user_notifications_user_id` (`user_id`),
  KEY `idx_user_notifications_read_at` (`read_at`),
  KEY `idx_user_notif_unread_created` (`user_id`,`read_at`,`created_at` DESC),
  CONSTRAINT `fk_user_notifications_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=193 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `user_notifications` (182 rows)
INSERT INTO `user_notifications` (`id`, `user_id`, `type`, `title`, `message`, `data`, `read_at`, `created_at`, `updated_at`) VALUES
(1, 'EPE-2026-PZYGCS', 'center_assignment', 'Evacuation Center Assignment', 'You have been assigned to Alaska Elementary School by Evacuation Admin.', '{\"center_id\": \"EC-2026-KOR6F7\", \"assigned_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\"}', NULL, '2026-11-08 11:25:00', '2026-11-08 11:25:00'),
(2, 'EPE-2026-A7ZGO8', 'center_unassignment', 'Center Assignment Updated', 'You have been unassigned from Mambaling Barangay Gymnasium / Covered Court by Evacuation Admin.', '{\"assigned_by\": \"Evacuation Admin\"}', '2026-11-11 07:54:37', '2026-11-08 11:28:13', '2026-11-11 07:54:37'),
(3, 'EPE-2026-A7ZGO8', 'center_assignment', 'Evacuation Center Assignment', 'You have been assigned to Alaska Elementary School by Evacuation Admin.', '{\"center_id\": \"EC-2026-KOR6F7\", \"assigned_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\"}', '2026-11-08 11:43:37', '2026-11-08 11:28:18', '2026-11-08 11:43:37'),
(4, 'EPE-2026-PERS1', 'center_assignment', 'Evacuation Center Assignment', 'You have been assigned to Mambaling National High School by Evacuation Admin.', '{\"center_id\": \"EC-2026-ZMYOKS\", \"assigned_by\": \"Evacuation Admin\", \"center_name\": \"Mambaling National High School\"}', NULL, '2026-11-08 11:30:53', '2026-11-08 11:30:53'),
(5, 'EPE-2026-PERS1', 'center_assignment', 'Evacuation Center Assignment', 'You have been assigned to Mambaling Elementary School by System Super Admin.', '{\"center_id\": \"EC-2026-9M2PAG\", \"assigned_by\": \"System Super Admin\", \"center_name\": \"Mambaling Elementary School\"}', NULL, '2026-11-08 12:55:19', '2026-11-08 12:55:19'),
(6, 'EPE-2026-PERS1', 'center_unassignment', 'Center Assignment Updated', 'You have been unassigned from Mambaling Elementary School by System Super Admin.', '{\"assigned_by\": \"System Super Admin\"}', NULL, '2026-11-08 12:55:21', '2026-11-08 12:55:21'),
(7, 'EPE-2026-PERS1', 'center_assignment', 'Evacuation Center Assignment', 'You have been assigned to Mambaling National High School by System Super Admin.', '{\"center_id\": \"EC-2026-ZMYOKS\", \"assigned_by\": \"System Super Admin\", \"center_name\": \"Mambaling National High School\"}', NULL, '2026-11-08 12:55:22', '2026-11-08 12:55:22'),
(8, 'EPE-2026-2FTUEZ', 'center_assignment', 'Evacuation Center Assignment', 'You have been assigned to Mambaling Barangay Hall by System Super Admin.', '{\"center_id\": \"EC-2026-G7LY71\", \"assigned_by\": \"System Super Admin\", \"center_name\": \"Mambaling Barangay Hall\"}', NULL, '2026-11-08 14:35:45', '2026-11-08 14:35:45'),
(9, 'EPE-2026-9REYER', 'center_assignment', 'Evacuation Center Assignment', 'You have been assigned to Mambaling Barangay Gymnasium / Covered Court by System Super Admin.', '{\"center_id\": \"EC-2026-BDAARS\", \"assigned_by\": \"System Super Admin\", \"center_name\": \"Mambaling Barangay Gymnasium / Covered Court\"}', NULL, '2026-11-08 14:38:27', '2026-11-08 14:38:27'),
(10, 'EPE-2026-O6OUOD', 'center_assignment', 'Evacuation Center Assignment', 'You have been assigned to Mambaling National High School by System Super Admin.', '{\"center_id\": \"EC-2026-ZMYOKS\", \"assigned_by\": \"System Super Admin\", \"center_name\": \"Mambaling National High School\"}', NULL, '2026-11-08 14:39:40', '2026-11-08 14:39:40'),
(21, 'SUP-2026-SUPER1', 'center_issue_created', 'New Center Issue Reported', 'Danica Gelbolingo reported a [Medium] issue: \"Damaged Water Faucet\" at Mambaling Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Damaged Water Faucet\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-9M2PAG\", \"report_id\": \"CIR-2026-7WBMLV\", \"center_name\": \"Mambaling Elementary School\", \"reported_by\": \"Danica Gelbolingo\"}', NULL, '2026-11-10 04:06:48', '2026-11-10 04:06:48'),
(22, 'USR-CHAIR-0001', 'center_issue_created', 'New Center Issue Reported', 'Danica Gelbolingo reported a [Medium] issue: \"Damaged Water Faucet\" at Mambaling Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Damaged Water Faucet\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-9M2PAG\", \"report_id\": \"CIR-2026-7WBMLV\", \"center_name\": \"Mambaling Elementary School\", \"reported_by\": \"Danica Gelbolingo\"}', NULL, '2026-11-10 04:06:48', '2026-11-10 04:06:48'),
(23, 'EAD-2026-ADMIN1', 'center_issue_created', 'New Center Issue Reported', 'Danica Gelbolingo reported a [Medium] issue: \"Damaged Water Faucet\" at Mambaling Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Damaged Water Faucet\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-9M2PAG\", \"report_id\": \"CIR-2026-7WBMLV\", \"center_name\": \"Mambaling Elementary School\", \"reported_by\": \"Danica Gelbolingo\"}', NULL, '2026-11-10 04:06:48', '2026-11-10 04:06:48'),
(24, 'USR-OPS-0001', 'center_issue_created', 'New Center Issue Reported', 'Danica Gelbolingo reported a [Medium] issue: \"Damaged Water Faucet\" at Mambaling Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Damaged Water Faucet\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-9M2PAG\", \"report_id\": \"CIR-2026-7WBMLV\", \"center_name\": \"Mambaling Elementary School\", \"reported_by\": \"Danica Gelbolingo\"}', NULL, '2026-11-10 04:06:48', '2026-11-10 04:06:48'),
(25, 'SUP-2026-SUPER1', 'center_issue_created', 'New Center Issue Reported', 'Klint Ruales reported a [Medium] issue: \"Damage CR\" at Mambaling Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Damage CR\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-9M2PAG\", \"report_id\": \"CIR-2026-MRS2QY\", \"center_name\": \"Mambaling Elementary School\", \"reported_by\": \"Klint Ruales\"}', NULL, '2026-11-10 04:11:52', '2026-11-10 04:11:52'),
(26, 'USR-CHAIR-0001', 'center_issue_created', 'New Center Issue Reported', 'Klint Ruales reported a [Medium] issue: \"Damage CR\" at Mambaling Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Damage CR\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-9M2PAG\", \"report_id\": \"CIR-2026-MRS2QY\", \"center_name\": \"Mambaling Elementary School\", \"reported_by\": \"Klint Ruales\"}', NULL, '2026-11-10 04:11:52', '2026-11-10 04:11:52'),
(27, 'EAD-2026-ADMIN1', 'center_issue_created', 'New Center Issue Reported', 'Klint Ruales reported a [Medium] issue: \"Damage CR\" at Mambaling Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Damage CR\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-9M2PAG\", \"report_id\": \"CIR-2026-MRS2QY\", \"center_name\": \"Mambaling Elementary School\", \"reported_by\": \"Klint Ruales\"}', NULL, '2026-11-10 04:11:52', '2026-11-10 04:11:52'),
(28, 'USR-OPS-0001', 'center_issue_created', 'New Center Issue Reported', 'Klint Ruales reported a [Medium] issue: \"Damage CR\" at Mambaling Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Damage CR\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-9M2PAG\", \"report_id\": \"CIR-2026-MRS2QY\", \"center_name\": \"Mambaling Elementary School\", \"reported_by\": \"Klint Ruales\"}', NULL, '2026-11-10 04:11:52', '2026-11-10 04:11:52'),
(29, 'SUP-2026-SUPER1', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Clogged Drains & Toilets:\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Clogged Drains & Toilets:\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-IRKQIZ\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 07:34:14', '2026-11-11 07:34:14'),
(30, 'USR-CHAIR-0001', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Clogged Drains & Toilets:\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Clogged Drains & Toilets:\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-IRKQIZ\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 07:34:14', '2026-11-11 07:34:14'),
(31, 'EAD-2026-ADMIN1', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Clogged Drains & Toilets:\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Clogged Drains & Toilets:\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-IRKQIZ\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 07:34:14', '2026-11-11 07:34:14'),
(32, 'USR-OPS-0001', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Clogged Drains & Toilets:\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Clogged Drains & Toilets:\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-IRKQIZ\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 07:34:14', '2026-11-11 07:34:14'),
(33, 'SUP-2026-SUPER1', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Low or No Water Pressure:\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Low or No Water Pressure:\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-P8RTHD\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 07:35:51', '2026-11-11 07:35:51'),
(34, 'USR-CHAIR-0001', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Low or No Water Pressure:\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Low or No Water Pressure:\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-P8RTHD\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 07:35:51', '2026-11-11 07:35:51'),
(35, 'EAD-2026-ADMIN1', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Low or No Water Pressure:\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Low or No Water Pressure:\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-P8RTHD\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 07:35:51', '2026-11-11 07:35:51'),
(36, 'USR-OPS-0001', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Low or No Water Pressure:\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Low or No Water Pressure:\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-P8RTHD\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 07:35:51', '2026-11-11 07:35:51'),
(37, 'SUP-2026-SUPER1', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Power Outage / Tripped Breaker\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Power Outage / Tripped Breaker\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-WRHP6Y\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 07:36:47', '2026-11-11 07:36:47'),
(38, 'USR-CHAIR-0001', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Power Outage / Tripped Breaker\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Power Outage / Tripped Breaker\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-WRHP6Y\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 07:36:47', '2026-11-11 07:36:47'),
(39, 'EAD-2026-ADMIN1', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Power Outage / Tripped Breaker\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Power Outage / Tripped Breaker\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-WRHP6Y\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 07:36:47', '2026-11-11 07:36:47'),
(40, 'USR-OPS-0001', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Power Outage / Tripped Breaker\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Power Outage / Tripped Breaker\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-WRHP6Y\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 07:36:47', '2026-11-11 07:36:47'),
(41, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue In Progress', 'Your reported issue \"Low or No Water Pressure:\" at Alaska Elementary School has been marked as In Progress by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Low or No Water Pressure:\", \"status\": \"in_progress\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-P8RTHD\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"In Progress\"}', NULL, '2026-11-11 08:00:23', '2026-11-11 08:00:23'),
(42, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue In Progress', 'Your reported issue \"Low or No Water Pressure:\" at Alaska Elementary School has been marked as In Progress by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Low or No Water Pressure:\", \"status\": \"in_progress\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-P8RTHD\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"In Progress\"}', NULL, '2026-11-11 08:00:23', '2026-11-11 08:00:23'),
(43, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue In Progress', 'Your reported issue \"Clogged Drains & Toilets:\" at Alaska Elementary School has been marked as In Progress by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Clogged Drains & Toilets:\", \"status\": \"in_progress\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-IRKQIZ\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"In Progress\"}', NULL, '2026-11-11 08:00:26', '2026-11-11 08:00:26'),
(44, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Resolved', 'Your reported issue \"Low or No Water Pressure:\" at Alaska Elementary School has been marked as Resolved by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Low or No Water Pressure:\", \"status\": \"resolved\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-P8RTHD\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Resolved\"}', NULL, '2026-11-11 08:00:36', '2026-11-11 08:00:36'),
(45, 'SUP-2026-SUPER1', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-WAYEPK\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 08:13:37', '2026-11-11 08:13:37'),
(46, 'USR-CHAIR-0001', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-WAYEPK\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 08:13:37', '2026-11-11 08:13:37'),
(47, 'EAD-2026-ADMIN1', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-WAYEPK\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 08:13:37', '2026-11-11 08:13:37'),
(48, 'USR-OPS-0001', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-WAYEPK\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 08:13:37', '2026-11-11 08:13:37'),
(49, 'SUP-2026-SUPER1', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Fever, Cough, or Flu Symptoms\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Fever, Cough, or Flu Symptoms\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-WZLYFO\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 08:14:34', '2026-11-11 08:14:34'),
(50, 'USR-CHAIR-0001', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Fever, Cough, or Flu Symptoms\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Fever, Cough, or Flu Symptoms\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-WZLYFO\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 08:14:34', '2026-11-11 08:14:34'),
(51, 'EAD-2026-ADMIN1', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Fever, Cough, or Flu Symptoms\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Fever, Cough, or Flu Symptoms\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-WZLYFO\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 08:14:34', '2026-11-11 08:14:34'),
(52, 'USR-OPS-0001', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Fever, Cough, or Flu Symptoms\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Fever, Cough, or Flu Symptoms\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-WZLYFO\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 08:14:34', '2026-11-11 08:14:34'),
(53, 'SUP-2026-SUPER1', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Skin Rashes or Infections\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Skin Rashes or Infections\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-Y4FRUY\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 08:15:49', '2026-11-11 08:15:49'),
(54, 'USR-CHAIR-0001', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Skin Rashes or Infections\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Skin Rashes or Infections\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-Y4FRUY\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 08:15:49', '2026-11-11 08:15:49'),
(55, 'EAD-2026-ADMIN1', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Skin Rashes or Infections\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Skin Rashes or Infections\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-Y4FRUY\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 08:15:49', '2026-11-11 08:15:49'),
(56, 'USR-OPS-0001', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Skin Rashes or Infections\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Skin Rashes or Infections\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-Y4FRUY\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 08:15:49', '2026-11-11 08:15:49'),
(57, 'SUP-2026-SUPER1', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-GXYFDU\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 08:19:01', '2026-11-11 08:19:01'),
(58, 'USR-CHAIR-0001', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-GXYFDU\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 08:19:01', '2026-11-11 08:19:01'),
(59, 'EAD-2026-ADMIN1', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-GXYFDU\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 08:19:01', '2026-11-11 08:19:01'),
(60, 'USR-OPS-0001', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-GXYFDU\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 08:19:01', '2026-11-11 08:19:01'),
(61, 'SUP-2026-SUPER1', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Slippery or Flooded Floors\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Slippery or Flooded Floors\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-TISQMG\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 08:21:16', '2026-11-11 08:21:16'),
(62, 'USR-CHAIR-0001', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Slippery or Flooded Floors\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Slippery or Flooded Floors\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-TISQMG\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 08:21:16', '2026-11-11 08:21:16'),
(63, 'EAD-2026-ADMIN1', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Slippery or Flooded Floors\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Slippery or Flooded Floors\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-TISQMG\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 08:21:16', '2026-11-11 08:21:16'),
(64, 'USR-OPS-0001', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Slippery or Flooded Floors\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Slippery or Flooded Floors\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-TISQMG\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 08:21:16', '2026-11-11 08:21:16'),
(65, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue In Progress', 'Your reported issue \"Skin Rashes or Infections\" at Alaska Elementary School has been marked as In Progress by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Skin Rashes or Infections\", \"status\": \"in_progress\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-Y4FRUY\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"In Progress\"}', NULL, '2026-11-11 08:21:52', '2026-11-11 08:21:52'),
(66, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue In Progress', 'Your reported issue \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School has been marked as In Progress by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"status\": \"in_progress\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-GXYFDU\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"In Progress\"}', NULL, '2026-11-11 08:21:59', '2026-11-11 08:21:59'),
(67, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Closed', 'Your reported issue \"Skin Rashes or Infections\" at Alaska Elementary School has been marked as Closed by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Skin Rashes or Infections\", \"status\": \"closed\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-Y4FRUY\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Closed\"}', NULL, '2026-11-11 08:22:10', '2026-11-11 08:22:10'),
(68, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Resolved', 'Your reported issue \"High Fever\" at Mambaling Barangay Gymnasium / Covered Court has been marked as Resolved by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"High Fever\", \"status\": \"resolved\", \"center_id\": \"EC-2026-BDAARS\", \"report_id\": \"CIR-2026-NCO1GF\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Mambaling Barangay Gymnasium / Covered Court\", \"status_label\": \"Resolved\"}', NULL, '2026-11-11 08:22:15', '2026-11-11 08:22:15'),
(69, 'SUP-2026-SUPER1', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Fire or Smoke Incident\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Fire or Smoke Incident\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-7C0L4T\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 08:26:29', '2026-11-11 08:26:29'),
(70, 'USR-CHAIR-0001', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Fire or Smoke Incident\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Fire or Smoke Incident\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-7C0L4T\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 08:26:29', '2026-11-11 08:26:29'),
(71, 'EAD-2026-ADMIN1', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Fire or Smoke Incident\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Fire or Smoke Incident\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-7C0L4T\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 08:26:29', '2026-11-11 08:26:29'),
(72, 'USR-OPS-0001', 'center_issue_created', 'New Center Issue Reported', 'Anna Villadolid reported a [Medium] issue: \"Fire or Smoke Incident\" at Alaska Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Fire or Smoke Incident\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-7C0L4T\", \"center_name\": \"Alaska Elementary School\", \"reported_by\": \"Anna Villadolid\"}', NULL, '2026-11-11 08:26:29', '2026-11-11 08:26:29'),
(73, 'SUP-2026-SUPER1', 'resource_request_created', 'New Resource Request Submitted', 'Anna Villadolid submitted a new request for Food Packs / Relief Goods (150 units) at Alaska Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 150, \"center_id\": \"EC-2026-KOR6F7\", \"request_id\": \"REQ-2026-MKX4PX\", \"center_name\": \"Alaska Elementary School\", \"requested_by\": \"Anna Villadolid\", \"resource_type\": \"Food Packs / Relief Goods\"}', NULL, '2026-11-11 08:43:44', '2026-11-11 08:43:44'),
(74, 'USR-CHAIR-0001', 'resource_request_created', 'New Resource Request Submitted', 'Anna Villadolid submitted a new request for Food Packs / Relief Goods (150 units) at Alaska Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 150, \"center_id\": \"EC-2026-KOR6F7\", \"request_id\": \"REQ-2026-MKX4PX\", \"center_name\": \"Alaska Elementary School\", \"requested_by\": \"Anna Villadolid\", \"resource_type\": \"Food Packs / Relief Goods\"}', NULL, '2026-11-11 08:43:44', '2026-11-11 08:43:44'),
(75, 'EAD-2026-ADMIN1', 'resource_request_created', 'New Resource Request Submitted', 'Anna Villadolid submitted a new request for Food Packs / Relief Goods (150 units) at Alaska Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 150, \"center_id\": \"EC-2026-KOR6F7\", \"request_id\": \"REQ-2026-MKX4PX\", \"center_name\": \"Alaska Elementary School\", \"requested_by\": \"Anna Villadolid\", \"resource_type\": \"Food Packs / Relief Goods\"}', NULL, '2026-11-11 08:43:44', '2026-11-11 08:43:44'),
(76, 'USR-OPS-0001', 'resource_request_created', 'New Resource Request Submitted', 'Anna Villadolid submitted a new request for Food Packs / Relief Goods (150 units) at Alaska Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 150, \"center_id\": \"EC-2026-KOR6F7\", \"request_id\": \"REQ-2026-MKX4PX\", \"center_name\": \"Alaska Elementary School\", \"requested_by\": \"Anna Villadolid\", \"resource_type\": \"Food Packs / Relief Goods\"}', NULL, '2026-11-11 08:43:44', '2026-11-11 08:43:44'),
(77, 'SUP-2026-SUPER1', 'resource_request_created', 'New Resource Request Submitted', 'Anna Villadolid submitted a new request for Drinking Water (868990 units) at Alaska Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 868990, \"center_id\": \"EC-2026-KOR6F7\", \"request_id\": \"REQ-2026-S1NC3I\", \"center_name\": \"Alaska Elementary School\", \"requested_by\": \"Anna Villadolid\", \"resource_type\": \"Drinking Water\"}', NULL, '2026-11-11 08:44:48', '2026-11-11 08:44:48'),
(78, 'USR-CHAIR-0001', 'resource_request_created', 'New Resource Request Submitted', 'Anna Villadolid submitted a new request for Drinking Water (868990 units) at Alaska Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 868990, \"center_id\": \"EC-2026-KOR6F7\", \"request_id\": \"REQ-2026-S1NC3I\", \"center_name\": \"Alaska Elementary School\", \"requested_by\": \"Anna Villadolid\", \"resource_type\": \"Drinking Water\"}', NULL, '2026-11-11 08:44:48', '2026-11-11 08:44:48'),
(79, 'EAD-2026-ADMIN1', 'resource_request_created', 'New Resource Request Submitted', 'Anna Villadolid submitted a new request for Drinking Water (868990 units) at Alaska Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 868990, \"center_id\": \"EC-2026-KOR6F7\", \"request_id\": \"REQ-2026-S1NC3I\", \"center_name\": \"Alaska Elementary School\", \"requested_by\": \"Anna Villadolid\", \"resource_type\": \"Drinking Water\"}', NULL, '2026-11-11 08:44:48', '2026-11-11 08:44:48'),
(80, 'USR-OPS-0001', 'resource_request_created', 'New Resource Request Submitted', 'Anna Villadolid submitted a new request for Drinking Water (868990 units) at Alaska Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 868990, \"center_id\": \"EC-2026-KOR6F7\", \"request_id\": \"REQ-2026-S1NC3I\", \"center_name\": \"Alaska Elementary School\", \"requested_by\": \"Anna Villadolid\", \"resource_type\": \"Drinking Water\"}', NULL, '2026-11-11 08:44:48', '2026-11-11 08:44:48'),
(81, 'SUP-2026-SUPER1', 'resource_request_created', 'New Resource Request Submitted', 'Anna Villadolid submitted a new request for Medicines & First Aid Kits (1000 units) at Alaska Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 1000, \"center_id\": \"EC-2026-KOR6F7\", \"request_id\": \"REQ-2026-AZVM2F\", \"center_name\": \"Alaska Elementary School\", \"requested_by\": \"Anna Villadolid\", \"resource_type\": \"Medicines & First Aid Kits\"}', NULL, '2026-11-11 08:47:44', '2026-11-11 08:47:44'),
(82, 'USR-CHAIR-0001', 'resource_request_created', 'New Resource Request Submitted', 'Anna Villadolid submitted a new request for Medicines & First Aid Kits (1000 units) at Alaska Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 1000, \"center_id\": \"EC-2026-KOR6F7\", \"request_id\": \"REQ-2026-AZVM2F\", \"center_name\": \"Alaska Elementary School\", \"requested_by\": \"Anna Villadolid\", \"resource_type\": \"Medicines & First Aid Kits\"}', NULL, '2026-11-11 08:47:44', '2026-11-11 08:47:44'),
(83, 'EAD-2026-ADMIN1', 'resource_request_created', 'New Resource Request Submitted', 'Anna Villadolid submitted a new request for Medicines & First Aid Kits (1000 units) at Alaska Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 1000, \"center_id\": \"EC-2026-KOR6F7\", \"request_id\": \"REQ-2026-AZVM2F\", \"center_name\": \"Alaska Elementary School\", \"requested_by\": \"Anna Villadolid\", \"resource_type\": \"Medicines & First Aid Kits\"}', NULL, '2026-11-11 08:47:44', '2026-11-11 08:47:44'),
(84, 'USR-OPS-0001', 'resource_request_created', 'New Resource Request Submitted', 'Anna Villadolid submitted a new request for Medicines & First Aid Kits (1000 units) at Alaska Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 1000, \"center_id\": \"EC-2026-KOR6F7\", \"request_id\": \"REQ-2026-AZVM2F\", \"center_name\": \"Alaska Elementary School\", \"requested_by\": \"Anna Villadolid\", \"resource_type\": \"Medicines & First Aid Kits\"}', NULL, '2026-11-11 08:47:44', '2026-11-11 08:47:44'),
(85, 'SUP-2026-SUPER1', 'resource_request_created', 'New Resource Request Submitted', 'Anna Villadolid submitted a new request for Hygiene & Sanitation Kits (100 units) at Alaska Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 100, \"center_id\": \"EC-2026-KOR6F7\", \"request_id\": \"REQ-2026-UBN1WW\", \"center_name\": \"Alaska Elementary School\", \"requested_by\": \"Anna Villadolid\", \"resource_type\": \"Hygiene & Sanitation Kits\"}', NULL, '2026-11-11 08:48:37', '2026-11-11 08:48:37'),
(86, 'USR-CHAIR-0001', 'resource_request_created', 'New Resource Request Submitted', 'Anna Villadolid submitted a new request for Hygiene & Sanitation Kits (100 units) at Alaska Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 100, \"center_id\": \"EC-2026-KOR6F7\", \"request_id\": \"REQ-2026-UBN1WW\", \"center_name\": \"Alaska Elementary School\", \"requested_by\": \"Anna Villadolid\", \"resource_type\": \"Hygiene & Sanitation Kits\"}', NULL, '2026-11-11 08:48:37', '2026-11-11 08:48:37'),
(87, 'EAD-2026-ADMIN1', 'resource_request_created', 'New Resource Request Submitted', 'Anna Villadolid submitted a new request for Hygiene & Sanitation Kits (100 units) at Alaska Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 100, \"center_id\": \"EC-2026-KOR6F7\", \"request_id\": \"REQ-2026-UBN1WW\", \"center_name\": \"Alaska Elementary School\", \"requested_by\": \"Anna Villadolid\", \"resource_type\": \"Hygiene & Sanitation Kits\"}', NULL, '2026-11-11 08:48:37', '2026-11-11 08:48:37'),
(88, 'USR-OPS-0001', 'resource_request_created', 'New Resource Request Submitted', 'Anna Villadolid submitted a new request for Hygiene & Sanitation Kits (100 units) at Alaska Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 100, \"center_id\": \"EC-2026-KOR6F7\", \"request_id\": \"REQ-2026-UBN1WW\", \"center_name\": \"Alaska Elementary School\", \"requested_by\": \"Anna Villadolid\", \"resource_type\": \"Hygiene & Sanitation Kits\"}', NULL, '2026-11-11 08:48:37', '2026-11-11 08:48:37'),
(89, 'SUP-2026-SUPER1', 'resource_request_created', 'New Resource Request Submitted', 'Anna Villadolid submitted a new request for Medical Team (Doctors / Nurses) (5 units) at Alaska Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 5, \"center_id\": \"EC-2026-KOR6F7\", \"request_id\": \"REQ-2026-RWFJYG\", \"center_name\": \"Alaska Elementary School\", \"requested_by\": \"Anna Villadolid\", \"resource_type\": \"Medical Team (Doctors / Nurses)\"}', NULL, '2026-11-11 08:49:36', '2026-11-11 08:49:36'),
(90, 'USR-CHAIR-0001', 'resource_request_created', 'New Resource Request Submitted', 'Anna Villadolid submitted a new request for Medical Team (Doctors / Nurses) (5 units) at Alaska Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 5, \"center_id\": \"EC-2026-KOR6F7\", \"request_id\": \"REQ-2026-RWFJYG\", \"center_name\": \"Alaska Elementary School\", \"requested_by\": \"Anna Villadolid\", \"resource_type\": \"Medical Team (Doctors / Nurses)\"}', NULL, '2026-11-11 08:49:36', '2026-11-11 08:49:36'),
(91, 'EAD-2026-ADMIN1', 'resource_request_created', 'New Resource Request Submitted', 'Anna Villadolid submitted a new request for Medical Team (Doctors / Nurses) (5 units) at Alaska Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 5, \"center_id\": \"EC-2026-KOR6F7\", \"request_id\": \"REQ-2026-RWFJYG\", \"center_name\": \"Alaska Elementary School\", \"requested_by\": \"Anna Villadolid\", \"resource_type\": \"Medical Team (Doctors / Nurses)\"}', NULL, '2026-11-11 08:49:36', '2026-11-11 08:49:36'),
(92, 'USR-OPS-0001', 'resource_request_created', 'New Resource Request Submitted', 'Anna Villadolid submitted a new request for Medical Team (Doctors / Nurses) (5 units) at Alaska Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 5, \"center_id\": \"EC-2026-KOR6F7\", \"request_id\": \"REQ-2026-RWFJYG\", \"center_name\": \"Alaska Elementary School\", \"requested_by\": \"Anna Villadolid\", \"resource_type\": \"Medical Team (Doctors / Nurses)\"}', NULL, '2026-11-11 08:49:36', '2026-11-11 08:49:36'),
(93, 'SUP-2026-SUPER1', 'resource_request_created', 'New Resource Request Submitted', 'Anna Villadolid submitted a new request for Security & Peacekeeping (PNP / Tanod) (4 units) at Alaska Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 4, \"center_id\": \"EC-2026-KOR6F7\", \"request_id\": \"REQ-2026-2XEVTO\", \"center_name\": \"Alaska Elementary School\", \"requested_by\": \"Anna Villadolid\", \"resource_type\": \"Security & Peacekeeping (PNP / Tanod)\"}', NULL, '2026-11-11 08:50:27', '2026-11-11 08:50:27'),
(94, 'USR-CHAIR-0001', 'resource_request_created', 'New Resource Request Submitted', 'Anna Villadolid submitted a new request for Security & Peacekeeping (PNP / Tanod) (4 units) at Alaska Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 4, \"center_id\": \"EC-2026-KOR6F7\", \"request_id\": \"REQ-2026-2XEVTO\", \"center_name\": \"Alaska Elementary School\", \"requested_by\": \"Anna Villadolid\", \"resource_type\": \"Security & Peacekeeping (PNP / Tanod)\"}', NULL, '2026-11-11 08:50:27', '2026-11-11 08:50:27'),
(95, 'EAD-2026-ADMIN1', 'resource_request_created', 'New Resource Request Submitted', 'Anna Villadolid submitted a new request for Security & Peacekeeping (PNP / Tanod) (4 units) at Alaska Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 4, \"center_id\": \"EC-2026-KOR6F7\", \"request_id\": \"REQ-2026-2XEVTO\", \"center_name\": \"Alaska Elementary School\", \"requested_by\": \"Anna Villadolid\", \"resource_type\": \"Security & Peacekeeping (PNP / Tanod)\"}', NULL, '2026-11-11 08:50:27', '2026-11-11 08:50:27'),
(96, 'USR-OPS-0001', 'resource_request_created', 'New Resource Request Submitted', 'Anna Villadolid submitted a new request for Security & Peacekeeping (PNP / Tanod) (4 units) at Alaska Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 4, \"center_id\": \"EC-2026-KOR6F7\", \"request_id\": \"REQ-2026-2XEVTO\", \"center_name\": \"Alaska Elementary School\", \"requested_by\": \"Anna Villadolid\", \"resource_type\": \"Security & Peacekeeping (PNP / Tanod)\"}', NULL, '2026-11-11 08:50:27', '2026-11-11 08:50:27'),
(97, 'SUP-2026-SUPER1', 'resource_request_created', 'New Resource Request Submitted', 'Anna Villadolid submitted a new request for Search & Rescue (SAR) Team (6 units) at Alaska Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 6, \"center_id\": \"EC-2026-KOR6F7\", \"request_id\": \"REQ-2026-GL4OVD\", \"center_name\": \"Alaska Elementary School\", \"requested_by\": \"Anna Villadolid\", \"resource_type\": \"Search & Rescue (SAR) Team\"}', NULL, '2026-11-11 08:54:20', '2026-11-11 08:54:20'),
(98, 'USR-CHAIR-0001', 'resource_request_created', 'New Resource Request Submitted', 'Anna Villadolid submitted a new request for Search & Rescue (SAR) Team (6 units) at Alaska Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 6, \"center_id\": \"EC-2026-KOR6F7\", \"request_id\": \"REQ-2026-GL4OVD\", \"center_name\": \"Alaska Elementary School\", \"requested_by\": \"Anna Villadolid\", \"resource_type\": \"Search & Rescue (SAR) Team\"}', NULL, '2026-11-11 08:54:20', '2026-11-11 08:54:20'),
(99, 'EAD-2026-ADMIN1', 'resource_request_created', 'New Resource Request Submitted', 'Anna Villadolid submitted a new request for Search & Rescue (SAR) Team (6 units) at Alaska Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 6, \"center_id\": \"EC-2026-KOR6F7\", \"request_id\": \"REQ-2026-GL4OVD\", \"center_name\": \"Alaska Elementary School\", \"requested_by\": \"Anna Villadolid\", \"resource_type\": \"Search & Rescue (SAR) Team\"}', NULL, '2026-11-11 08:54:20', '2026-11-11 08:54:20'),
(100, 'USR-OPS-0001', 'resource_request_created', 'New Resource Request Submitted', 'Anna Villadolid submitted a new request for Search & Rescue (SAR) Team (6 units) at Alaska Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 6, \"center_id\": \"EC-2026-KOR6F7\", \"request_id\": \"REQ-2026-GL4OVD\", \"center_name\": \"Alaska Elementary School\", \"requested_by\": \"Anna Villadolid\", \"resource_type\": \"Search & Rescue (SAR) Team\"}', NULL, '2026-11-11 08:54:20', '2026-11-11 08:54:20'),
(101, 'SUP-2026-SUPER1', 'center_issue_created', 'New Center Issue Reported', 'Klint Ruales reported a [Medium] issue: \"Room 1 Damage\" at Mambaling Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Room 1 Damage\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-9M2PAG\", \"report_id\": \"CIR-2026-GIMPAF\", \"center_name\": \"Mambaling Elementary School\", \"reported_by\": \"Klint Ruales\"}', NULL, '2026-11-12 00:58:37', '2026-11-12 00:58:37'),
(102, 'USR-CHAIR-0001', 'center_issue_created', 'New Center Issue Reported', 'Klint Ruales reported a [Medium] issue: \"Room 1 Damage\" at Mambaling Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Room 1 Damage\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-9M2PAG\", \"report_id\": \"CIR-2026-GIMPAF\", \"center_name\": \"Mambaling Elementary School\", \"reported_by\": \"Klint Ruales\"}', NULL, '2026-11-12 00:58:37', '2026-11-12 00:58:37'),
(103, 'EAD-2026-ADMIN1', 'center_issue_created', 'New Center Issue Reported', 'Klint Ruales reported a [Medium] issue: \"Room 1 Damage\" at Mambaling Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Room 1 Damage\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-9M2PAG\", \"report_id\": \"CIR-2026-GIMPAF\", \"center_name\": \"Mambaling Elementary School\", \"reported_by\": \"Klint Ruales\"}', NULL, '2026-11-12 00:58:37', '2026-11-12 00:58:37'),
(104, 'USR-OPS-0001', 'center_issue_created', 'New Center Issue Reported', 'Klint Ruales reported a [Medium] issue: \"Room 1 Damage\" at Mambaling Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Room 1 Damage\", \"category\": \"General Issue\", \"severity\": \"Medium\", \"center_id\": \"EC-2026-9M2PAG\", \"report_id\": \"CIR-2026-GIMPAF\", \"center_name\": \"Mambaling Elementary School\", \"reported_by\": \"Klint Ruales\"}', NULL, '2026-11-12 00:58:37', '2026-11-12 00:58:37'),
(105, 'EPE-2026-O6OUOD', 'center_assignment', 'Evacuation Center Assignment', 'You have been assigned to Mambaling Elementary School by Evacuation Admin.', '{\"center_id\": \"EC-2026-9M2PAG\", \"assigned_by\": \"Evacuation Admin\", \"center_name\": \"Mambaling Elementary School\"}', NULL, '2026-11-12 06:12:15', '2026-11-12 06:12:15'),
(106, 'EPE-2026-JKSM7O', 'center_assignment', 'Evacuation Center Assignment', 'You have been assigned to Mambaling Barangay Gymnasium / Covered Court by Evacuation Admin.', '{\"center_id\": \"EC-2026-BDAARS\", \"assigned_by\": \"Evacuation Admin\", \"center_name\": \"Mambaling Barangay Gymnasium / Covered Court\"}', NULL, '2026-11-12 09:44:25', '2026-11-12 09:44:25'),
(107, 'EPE-2026-9REYER', 'center_assignment', 'Evacuation Center Assignment', 'You have been assigned to Gymnasium by Evacuation Admin.', '{\"center_id\": \"EC-2026-D4HPCS\", \"assigned_by\": \"Evacuation Admin\", \"center_name\": \"Gymnasium\"}', NULL, '2026-11-12 12:05:07', '2026-11-12 12:05:07'),
(108, 'EPE-2026-JKSM7O', 'center_assignment', 'Evacuation Center Assignment', 'You have been assigned to Mambaling Elementary School by Evacuation Admin.', '{\"center_id\": \"EC-2026-9M2PAG\", \"assigned_by\": \"Evacuation Admin\", \"center_name\": \"Mambaling Elementary School\"}', '2026-11-12 12:06:40', '2026-11-12 12:05:21', '2026-11-12 12:06:40'),
(109, 'SUP-2026-SUPER1', 'resource_request_created', 'New Resource Request Submitted', 'Klint Ruales submitted a new request for Medical Team (Doctors / Nurses) (6 units) at Mambaling Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 6, \"center_id\": \"EC-2026-9M2PAG\", \"request_id\": \"REQ-2026-EWMZ9Q\", \"center_name\": \"Mambaling Elementary School\", \"requested_by\": \"Klint Ruales\", \"resource_type\": \"Medical Team (Doctors / Nurses)\"}', NULL, '2026-11-12 12:20:44', '2026-11-12 12:20:44'),
(110, 'EAD-2026-ADMIN1', 'resource_request_created', 'New Resource Request Submitted', 'Klint Ruales submitted a new request for Medical Team (Doctors / Nurses) (6 units) at Mambaling Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 6, \"center_id\": \"EC-2026-9M2PAG\", \"request_id\": \"REQ-2026-EWMZ9Q\", \"center_name\": \"Mambaling Elementary School\", \"requested_by\": \"Klint Ruales\", \"resource_type\": \"Medical Team (Doctors / Nurses)\"}', NULL, '2026-11-12 12:20:44', '2026-11-12 12:20:44'),
(111, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue In Progress', 'Your reported issue \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School has been marked as In Progress by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"status\": \"in_progress\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-WAYEPK\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"In Progress\"}', NULL, '2026-11-12 12:28:50', '2026-11-12 12:28:50'),
(112, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Resolved', 'Your reported issue \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School has been marked as Resolved by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"status\": \"resolved\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-WAYEPK\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Resolved\"}', NULL, '2026-11-12 12:29:23', '2026-11-12 12:29:23'),
(113, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Closed', 'Your reported issue \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School has been marked as Closed by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"status\": \"closed\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-WAYEPK\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Closed\"}', NULL, '2026-11-12 12:29:28', '2026-11-12 12:29:28'),
(114, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue In Progress', 'Your reported issue \"Fire or Smoke Incident\" at Alaska Elementary School has been marked as In Progress by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Fire or Smoke Incident\", \"status\": \"in_progress\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-7C0L4T\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"In Progress\"}', NULL, '2026-11-12 12:30:03', '2026-11-12 12:30:03'),
(115, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Resolved', 'Your reported issue \"Fire or Smoke Incident\" at Alaska Elementary School has been marked as Resolved by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Fire or Smoke Incident\", \"status\": \"resolved\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-7C0L4T\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Resolved\"}', NULL, '2026-11-12 12:30:19', '2026-11-12 12:30:19'),
(116, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Open', 'Your reported issue \"Fire or Smoke Incident\" at Alaska Elementary School has been marked as Open by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Fire or Smoke Incident\", \"status\": \"open\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-7C0L4T\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Open\"}', NULL, '2026-11-12 12:30:41', '2026-11-12 12:30:41'),
(117, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue In Progress', 'Your reported issue \"Fire or Smoke Incident\" at Alaska Elementary School has been marked as In Progress by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Fire or Smoke Incident\", \"status\": \"in_progress\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-7C0L4T\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"In Progress\"}', NULL, '2026-11-12 12:30:46', '2026-11-12 12:30:46'),
(118, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Resolved', 'Your reported issue \"Fire or Smoke Incident\" at Alaska Elementary School has been marked as Resolved by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Fire or Smoke Incident\", \"status\": \"resolved\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-7C0L4T\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Resolved\"}', NULL, '2026-11-12 12:30:47', '2026-11-12 12:30:47'),
(119, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Closed', 'Your reported issue \"Fire or Smoke Incident\" at Alaska Elementary School has been marked as Closed by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Fire or Smoke Incident\", \"status\": \"closed\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-7C0L4T\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Closed\"}', NULL, '2026-11-12 12:30:48', '2026-11-12 12:30:48'),
(120, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue In Progress', 'Your reported issue \"High Fever\" at Mambaling Barangay Gymnasium / Covered Court has been marked as In Progress by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"High Fever\", \"status\": \"in_progress\", \"center_id\": \"EC-2026-BDAARS\", \"report_id\": \"CIR-2026-NCO1GF\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Mambaling Barangay Gymnasium / Covered Court\", \"status_label\": \"In Progress\"}', NULL, '2026-11-12 12:32:19', '2026-11-12 12:32:19'),
(121, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Open', 'Your reported issue \"High Fever\" at Mambaling Barangay Gymnasium / Covered Court has been marked as Open by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"High Fever\", \"status\": \"open\", \"center_id\": \"EC-2026-BDAARS\", \"report_id\": \"CIR-2026-NCO1GF\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Mambaling Barangay Gymnasium / Covered Court\", \"status_label\": \"Open\"}', NULL, '2026-11-12 12:32:26', '2026-11-12 12:32:26'),
(122, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Resolved', 'Your reported issue \"Skin Rashes or Infections\" at Alaska Elementary School has been marked as Resolved by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Skin Rashes or Infections\", \"status\": \"resolved\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-Y4FRUY\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Resolved\"}', NULL, '2026-11-12 12:32:48', '2026-11-12 12:32:48'),
(123, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Open', 'Your reported issue \"Skin Rashes or Infections\" at Alaska Elementary School has been marked as Open by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Skin Rashes or Infections\", \"status\": \"open\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-Y4FRUY\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Open\"}', NULL, '2026-11-12 12:33:01', '2026-11-12 12:33:01'),
(124, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Resolved', 'Your reported issue \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School has been marked as Resolved by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"status\": \"resolved\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-GXYFDU\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Resolved\"}', NULL, '2026-11-19 14:12:09', '2026-11-19 14:12:09'),
(125, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Open', 'Your reported issue \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School has been marked as Open by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"status\": \"open\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-GXYFDU\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Open\"}', NULL, '2026-11-19 14:12:18', '2026-11-19 14:12:18'),
(126, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue In Progress', 'Your reported issue \"Slippery or Flooded Floors\" at Alaska Elementary School has been marked as In Progress by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Slippery or Flooded Floors\", \"status\": \"in_progress\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-TISQMG\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"In Progress\"}', NULL, '2026-11-26 12:33:22', '2026-11-26 12:33:22'),
(127, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue In Progress', 'Your reported issue \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School has been marked as In Progress by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"status\": \"in_progress\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-GXYFDU\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"In Progress\"}', NULL, '2026-11-29 15:05:30', '2026-11-29 15:05:30'),
(128, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Resolved', 'Your reported issue \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School has been marked as Resolved by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"status\": \"resolved\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-GXYFDU\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Resolved\"}', NULL, '2026-11-29 15:05:36', '2026-11-29 15:05:36'),
(129, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Closed', 'Your reported issue \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School has been marked as Closed by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"status\": \"closed\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-GXYFDU\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Closed\"}', NULL, '2026-11-29 15:05:40', '2026-11-29 15:05:40'),
(130, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Resolved', 'Your reported issue \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School has been marked as Resolved by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"status\": \"resolved\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-GXYFDU\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Resolved\"}', NULL, '2026-11-29 15:05:46', '2026-11-29 15:05:46'),
(131, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Open', 'Your reported issue \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School has been marked as Open by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"status\": \"open\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-GXYFDU\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Open\"}', NULL, '2026-11-29 15:05:51', '2026-11-29 15:05:51'),
(132, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue In Progress', 'Your reported issue \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School has been marked as In Progress by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"status\": \"in_progress\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-GXYFDU\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"In Progress\"}', NULL, '2026-11-29 15:06:08', '2026-11-29 15:06:08'),
(133, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Open', 'Your reported issue \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School has been marked as Open by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"status\": \"open\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-GXYFDU\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Open\"}', NULL, '2026-11-29 15:06:18', '2026-11-29 15:06:18'),
(134, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue In Progress', 'Your reported issue \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School has been marked as In Progress by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"status\": \"in_progress\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-GXYFDU\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"In Progress\"}', NULL, '2026-11-29 15:06:23', '2026-11-29 15:06:23'),
(135, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Resolved', 'Your reported issue \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School has been marked as Resolved by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"status\": \"resolved\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-GXYFDU\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Resolved\"}', NULL, '2026-11-29 15:06:28', '2026-11-29 15:06:28'),
(136, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue In Progress', 'Your reported issue \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School has been marked as In Progress by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"status\": \"in_progress\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-GXYFDU\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"In Progress\"}', NULL, '2026-11-29 15:06:36', '2026-11-29 15:06:36'),
(137, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Resolved', 'Your reported issue \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School has been marked as Resolved by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"status\": \"resolved\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-GXYFDU\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Resolved\"}', NULL, '2026-11-29 15:06:55', '2026-11-29 15:06:55'),
(138, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Closed', 'Your reported issue \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School has been marked as Closed by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"status\": \"closed\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-GXYFDU\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Closed\"}', NULL, '2026-11-29 15:06:58', '2026-11-29 15:06:58'),
(139, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Resolved', 'Your reported issue \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School has been marked as Resolved by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"status\": \"resolved\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-GXYFDU\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Resolved\"}', NULL, '2026-11-29 15:07:10', '2026-11-29 15:07:10'),
(140, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Closed', 'Your reported issue \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School has been marked as Closed by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"status\": \"closed\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-GXYFDU\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Closed\"}', NULL, '2026-11-29 15:07:15', '2026-11-29 15:07:15'),
(141, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Resolved', 'Your reported issue \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School has been marked as Resolved by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"status\": \"resolved\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-GXYFDU\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Resolved\"}', NULL, '2026-11-29 15:08:14', '2026-11-29 15:08:14'),
(142, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue In Progress', 'Your reported issue \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School has been marked as In Progress by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"status\": \"in_progress\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-GXYFDU\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"In Progress\"}', NULL, '2026-11-29 15:08:31', '2026-11-29 15:08:31'),
(143, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Open', 'Your reported issue \"Clogged Drains & Toilets:\" at Alaska Elementary School has been marked as Open by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Clogged Drains & Toilets:\", \"status\": \"open\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-IRKQIZ\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Open\"}', NULL, '2026-11-29 15:08:41', '2026-11-29 15:08:41'),
(144, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue In Progress', 'Your reported issue \"Clogged Drains & Toilets:\" at Alaska Elementary School has been marked as In Progress by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Clogged Drains & Toilets:\", \"status\": \"in_progress\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-IRKQIZ\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"In Progress\"}', NULL, '2026-11-29 15:09:35', '2026-11-29 15:09:35'),
(145, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Open', 'Your reported issue \"Clogged Drains & Toilets:\" at Alaska Elementary School has been marked as Open by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Clogged Drains & Toilets:\", \"status\": \"open\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-IRKQIZ\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Open\"}', NULL, '2026-11-29 15:09:53', '2026-11-29 15:09:53'),
(146, 'EPE-2026-9REYER', 'center_assignment', 'Evacuation Center Assignment', 'You have been assigned to Mambaling Elementary School by Evacuation Admin.', '{\"center_id\": \"EC-2026-9M2PAG\", \"assigned_by\": \"Evacuation Admin\", \"center_name\": \"Mambaling Elementary School\"}', NULL, '2026-11-29 15:32:18', '2026-11-29 15:32:18'),
(147, 'EPE-2026-9REYER', 'center_assignment', 'Evacuation Center Assignment', 'You have been assigned to Mambaling Barangay Gymnasium / Covered Court by Evacuation Admin.', '{\"center_id\": \"EC-2026-BDAARS\", \"assigned_by\": \"Evacuation Admin\", \"center_name\": \"Mambaling Barangay Gymnasium / Covered Court\"}', NULL, '2026-11-29 15:32:39', '2026-11-29 15:32:39'),
(148, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Open', 'Your reported issue \"Slippery or Flooded Floors\" at Alaska Elementary School has been marked as Open by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Slippery or Flooded Floors\", \"status\": \"open\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-TISQMG\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Open\"}', NULL, '2026-12-01 13:07:01', '2026-12-01 13:07:01'),
(149, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue In Progress', 'Your reported issue \"Slippery or Flooded Floors\" at Alaska Elementary School has been marked as In Progress by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Slippery or Flooded Floors\", \"status\": \"in_progress\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-TISQMG\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"In Progress\"}', NULL, '2026-12-01 13:07:03', '2026-12-01 13:07:03'),
(150, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue In Progress', 'Your reported issue \"Power Outage / Tripped Breaker\" at Alaska Elementary School has been marked as In Progress by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Power Outage / Tripped Breaker\", \"status\": \"in_progress\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-WRHP6Y\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"In Progress\"}', NULL, '2026-12-10 10:18:52', '2026-12-10 10:18:52'),
(151, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue In Progress', 'Your reported issue \"Clogged Drains & Toilets:\" at Alaska Elementary School has been marked as In Progress by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Clogged Drains & Toilets:\", \"status\": \"in_progress\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-IRKQIZ\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"In Progress\"}', NULL, '2026-12-10 11:03:12', '2026-12-10 11:03:12'),
(152, 'EPE-2026-JKSM7O', 'center_issue_status', 'Center Issue In Progress', 'Your reported issue \"Damage CR\" at Mambaling Elementary School has been marked as In Progress by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Damage CR\", \"status\": \"in_progress\", \"center_id\": \"EC-2026-9M2PAG\", \"report_id\": \"CIR-2026-MRS2QY\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Mambaling Elementary School\", \"status_label\": \"In Progress\"}', NULL, '2026-12-12 04:38:28', '2026-12-12 04:38:28'),
(153, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Closed', 'Your reported issue \"Slippery or Flooded Floors\" at Alaska Elementary School has been marked as Closed by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Slippery or Flooded Floors\", \"status\": \"closed\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-TISQMG\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Closed\"}', NULL, '2026-12-12 04:51:20', '2026-12-12 04:51:20'),
(154, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue In Progress', 'Your reported issue \"Fire or Smoke Incident\" at Alaska Elementary School has been marked as In Progress by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Fire or Smoke Incident\", \"status\": \"in_progress\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-7C0L4T\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"In Progress\"}', NULL, '2026-12-12 04:52:06', '2026-12-12 04:52:06'),
(155, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Resolved', 'Your reported issue \"Fire or Smoke Incident\" at Alaska Elementary School has been marked as Resolved by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Fire or Smoke Incident\", \"status\": \"resolved\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-7C0L4T\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Resolved\"}', NULL, '2026-12-12 04:52:09', '2026-12-12 04:52:09'),
(156, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue In Progress', 'Your reported issue \"Fire or Smoke Incident\" at Alaska Elementary School has been marked as In Progress by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Fire or Smoke Incident\", \"status\": \"in_progress\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-7C0L4T\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"In Progress\"}', NULL, '2026-12-12 04:52:15', '2026-12-12 04:52:15'),
(157, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Resolved', 'Your reported issue \"Exposed or Dangling Electrical Wires\" at Alaska Elementary School has been marked as Resolved by Evacuation Admin.', '{\"link\": \"/center-issue-reports\", \"title\": \"Exposed or Dangling Electrical Wires\", \"status\": \"resolved\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-GXYFDU\", \"handled_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Resolved\"}', NULL, '2026-12-13 01:52:45', '2026-12-13 01:52:45'),
(158, 'SUP-2026-SUPER1', 'resource_request_created', 'New Resource Request Submitted', 'Evacuation Personnel submitted a new request for Medical Team (Doctors / Nurses) (2 units) at Mambaling National High School.', '{\"link\": \"/resource-requests\", \"quantity\": 2, \"center_id\": \"EC-2026-ZMYOKS\", \"request_id\": \"REQ-2026-Q3P0PN\", \"center_name\": \"Mambaling National High School\", \"requested_by\": \"Evacuation Personnel\", \"resource_type\": \"Medical Team (Doctors / Nurses)\"}', NULL, '2026-12-13 01:58:37', '2026-12-13 01:58:37'),
(159, 'EAD-2026-ADMIN1', 'resource_request_created', 'New Resource Request Submitted', 'Evacuation Personnel submitted a new request for Medical Team (Doctors / Nurses) (2 units) at Mambaling National High School.', '{\"link\": \"/resource-requests\", \"quantity\": 2, \"center_id\": \"EC-2026-ZMYOKS\", \"request_id\": \"REQ-2026-Q3P0PN\", \"center_name\": \"Mambaling National High School\", \"requested_by\": \"Evacuation Personnel\", \"resource_type\": \"Medical Team (Doctors / Nurses)\"}', NULL, '2026-12-13 01:58:37', '2026-12-13 01:58:37'),
(160, 'SUP-2026-SUPER1', 'resource_request_created', 'New Resource Request Submitted', 'Evacuation Personnel submitted a new request for Relief Distribution Volunteers (20 units) at Mambaling National High School.', '{\"link\": \"/resource-requests\", \"quantity\": 20, \"center_id\": \"EC-2026-ZMYOKS\", \"request_id\": \"REQ-2026-Y4YTYU\", \"center_name\": \"Mambaling National High School\", \"requested_by\": \"Evacuation Personnel\", \"resource_type\": \"Relief Distribution Volunteers\"}', NULL, '2026-12-13 01:59:25', '2026-12-13 01:59:25'),
(161, 'EAD-2026-ADMIN1', 'resource_request_created', 'New Resource Request Submitted', 'Evacuation Personnel submitted a new request for Relief Distribution Volunteers (20 units) at Mambaling National High School.', '{\"link\": \"/resource-requests\", \"quantity\": 20, \"center_id\": \"EC-2026-ZMYOKS\", \"request_id\": \"REQ-2026-Y4YTYU\", \"center_name\": \"Mambaling National High School\", \"requested_by\": \"Evacuation Personnel\", \"resource_type\": \"Relief Distribution Volunteers\"}', NULL, '2026-12-13 01:59:25', '2026-12-13 01:59:25'),
(162, 'SUP-2026-SUPER1', 'resource_request_created', 'New Resource Request Submitted', 'Klint Ruales submitted a new request for Food Packs / Relief Goods (1000 units) at Mambaling Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 1000, \"center_id\": \"EC-2026-9M2PAG\", \"request_id\": \"REQ-2026-01GSND\", \"center_name\": \"Mambaling Elementary School\", \"requested_by\": \"Klint Ruales\", \"resource_type\": \"Food Packs / Relief Goods\"}', NULL, '2026-12-13 02:01:46', '2026-12-13 02:01:46'),
(163, 'EAD-2026-ADMIN1', 'resource_request_created', 'New Resource Request Submitted', 'Klint Ruales submitted a new request for Food Packs / Relief Goods (1000 units) at Mambaling Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 1000, \"center_id\": \"EC-2026-9M2PAG\", \"request_id\": \"REQ-2026-01GSND\", \"center_name\": \"Mambaling Elementary School\", \"requested_by\": \"Klint Ruales\", \"resource_type\": \"Food Packs / Relief Goods\"}', NULL, '2026-12-13 02:01:46', '2026-12-13 02:01:46'),
(164, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Closed', 'Your reported issue \"Fire or Smoke Incident\" at Alaska Elementary School has been marked as Closed by Clark Hatake.', '{\"link\": \"/center-issue-reports\", \"title\": \"Fire or Smoke Incident\", \"status\": \"closed\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-7C0L4T\", \"handled_by\": \"Clark Hatake\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Closed\"}', NULL, '2026-12-13 02:33:29', '2026-12-13 02:33:29'),
(165, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Open', 'Your reported issue \"Clogged Drains & Toilets:\" at Alaska Elementary School has been marked as Open by Clark Hatake.', '{\"link\": \"/center-issue-reports\", \"title\": \"Clogged Drains & Toilets:\", \"status\": \"open\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-IRKQIZ\", \"handled_by\": \"Clark Hatake\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Open\"}', NULL, '2026-12-13 07:55:36', '2026-12-13 07:55:36'),
(166, 'EPE-2026-JKSM7O', 'center_issue_status', 'Center Issue Resolved', 'Your reported issue \"Damage CR\" at Mambaling Elementary School has been marked as Resolved by Clark Hatake.', '{\"link\": \"/center-issue-reports\", \"title\": \"Damage CR\", \"status\": \"resolved\", \"center_id\": \"EC-2026-9M2PAG\", \"report_id\": \"CIR-2026-MRS2QY\", \"handled_by\": \"Clark Hatake\", \"center_name\": \"Mambaling Elementary School\", \"status_label\": \"Resolved\"}', NULL, '2026-12-13 07:55:39', '2026-12-13 07:55:39'),
(167, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Resolved', 'Your reported issue \"Power Outage / Tripped Breaker\" at Alaska Elementary School has been marked as Resolved by Clark Hatake.', '{\"link\": \"/center-issue-reports\", \"title\": \"Power Outage / Tripped Breaker\", \"status\": \"resolved\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-WRHP6Y\", \"handled_by\": \"Clark Hatake\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Resolved\"}', NULL, '2026-12-13 07:55:53', '2026-12-13 07:55:53'),
(168, 'SUP-2026-SUPER1', 'center_issue_created', 'New Center Issue Reported', 'Clark Hatake reported a [Safety Issue] issue: \"Overcrowding and poor ventilation\" at Mambaling Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Overcrowding and poor ventilation\", \"category\": \"Safety Issue\", \"center_id\": \"EC-2026-9M2PAG\", \"report_id\": \"CIR-2026-T0XPKM\", \"center_name\": \"Mambaling Elementary School\", \"reported_by\": \"Clark Hatake\"}', NULL, '2026-12-13 08:00:10', '2026-12-13 08:00:10'),
(169, 'SUP-2026-SUPER1', 'center_issue_created', 'New Center Issue Reported', 'Clark Hatake reported a [Facility Issue] issue: \"Water supply interruptions\" at Mambaling Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Water supply interruptions\", \"category\": \"Facility Issue\", \"center_id\": \"EC-2026-9M2PAG\", \"report_id\": \"CIR-2026-OO72GP\", \"center_name\": \"Mambaling Elementary School\", \"reported_by\": \"Clark Hatake\"}', NULL, '2026-12-13 08:03:58', '2026-12-13 08:03:58'),
(170, 'SUP-2026-SUPER1', 'center_issue_created', 'New Center Issue Reported', 'Clark Hatake reported a [Health Issue] issue: \"Acute respiratory infections\" at Mambaling Barangay Gymnasium / Covered Court.', '{\"link\": \"/center-issue-reports\", \"title\": \"Acute respiratory infections\", \"category\": \"Health Issue\", \"center_id\": \"EC-2026-BDAARS\", \"report_id\": \"CIR-2026-LSQA0Y\", \"center_name\": \"Mambaling Barangay Gymnasium / Covered Court\", \"reported_by\": \"Clark Hatake\"}', NULL, '2026-12-13 08:05:53', '2026-12-13 08:05:53'),
(171, 'SUP-2026-SUPER1', 'center_issue_created', 'New Center Issue Reported', 'Clark Hatake reported a [Facility Issue] issue: \"Damage ceiling\" at Mambaling Barangay Hall.', '{\"link\": \"/center-issue-reports\", \"title\": \"Damage ceiling\", \"category\": \"Facility Issue\", \"center_id\": \"EC-2026-G7LY71\", \"report_id\": \"CIR-2026-QDETHG\", \"center_name\": \"Mambaling Barangay Hall\", \"reported_by\": \"Clark Hatake\"}', NULL, '2026-12-13 08:06:42', '2026-12-13 08:06:42'),
(172, 'EPE-2026-A7ZGO8', 'center_issue_status', 'Center Issue Resolved', 'Your reported issue \"Clogged Drains & Toilets:\" at Alaska Elementary School has been marked as Resolved by Clark Hatake.', '{\"link\": \"/center-issue-reports\", \"title\": \"Clogged Drains & Toilets:\", \"status\": \"resolved\", \"center_id\": \"EC-2026-KOR6F7\", \"report_id\": \"CIR-2026-IRKQIZ\", \"handled_by\": \"Clark Hatake\", \"center_name\": \"Alaska Elementary School\", \"status_label\": \"Resolved\"}', NULL, '2026-12-13 08:14:19', '2026-12-13 08:14:19'),
(173, 'SUP-2026-SUPER1', 'center_issue_created', 'New Center Issue Reported', 'Clark Hatake reported a [Facility Issue] issue: \"Water supply cutoffs\" at Mambaling Barangay Gymnasium / Covered Court.', '{\"link\": \"/center-issue-reports\", \"title\": \"Water supply cutoffs\", \"category\": \"Facility Issue\", \"center_id\": \"EC-2026-BDAARS\", \"report_id\": \"CIR-2026-P7PKBA\", \"center_name\": \"Mambaling Barangay Gymnasium / Covered Court\", \"reported_by\": \"Clark Hatake\"}', NULL, '2026-12-13 08:20:32', '2026-12-13 08:20:32'),
(174, 'SUP-2026-SUPER1', 'center_issue_created', 'New Center Issue Reported', 'Clark Hatake reported a [Facility Issue] issue: \"Power Shortage\" at Mambaling Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Power Shortage\", \"category\": \"Facility Issue\", \"center_id\": \"EC-2026-9M2PAG\", \"report_id\": \"CIR-2026-TAZYJS\", \"center_name\": \"Mambaling Elementary School\", \"reported_by\": \"Clark Hatake\"}', NULL, '2026-12-13 08:20:50', '2026-12-13 08:20:50'),
(175, 'SUP-2026-SUPER1', 'resource_request_created', 'New Resource Request Submitted', 'Clark Hatake submitted a new request for Drinking Water (1000 units) at Mambaling Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 1000, \"center_id\": \"EC-2026-9M2PAG\", \"request_id\": \"REQ-2026-XAAGND\", \"center_name\": \"Mambaling Elementary School\", \"requested_by\": \"Clark Hatake\", \"resource_type\": \"Drinking Water\"}', NULL, '2026-12-13 14:24:26', '2026-12-13 14:24:26'),
(176, 'SUP-2026-SUPER1', 'resource_request_created', 'New Resource Request Submitted', 'Clark Hatake submitted a new request for Medical Team (Doctors / Nurses) (6 units) at Mambaling Barangay Gymnasium / Covered Court.', '{\"link\": \"/resource-requests\", \"quantity\": 6, \"center_id\": \"EC-2026-BDAARS\", \"request_id\": \"REQ-2026-L9YIPG\", \"center_name\": \"Mambaling Barangay Gymnasium / Covered Court\", \"requested_by\": \"Clark Hatake\", \"resource_type\": \"Medical Team (Doctors / Nurses)\"}', NULL, '2026-12-13 14:25:56', '2026-12-13 14:25:56'),
(177, 'SUP-2026-SUPER1', 'resource_request_created', 'New Resource Request Submitted', 'Clark Hatake submitted a new request for Food Packs / Relief Goods (67 units) at Mambaling Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 67, \"center_id\": \"EC-2026-9M2PAG\", \"request_id\": \"REQ-2026-VOSEUX\", \"center_name\": \"Mambaling Elementary School\", \"requested_by\": \"Clark Hatake\", \"resource_type\": \"Food Packs / Relief Goods\"}', NULL, '2026-12-14 08:43:49', '2026-12-14 08:43:49'),
(178, 'SUP-2026-SUPER1', 'center_issue_created', 'New Center Issue Reported', 'Klint Ruales reported a [Facility Issue] issue: \"Water Pipe Leakage\" at Mambaling Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Water Pipe Leakage\", \"category\": \"Facility Issue\", \"center_id\": \"EC-2026-9M2PAG\", \"report_id\": \"CIR-2026-ZF2FAY\", \"center_name\": \"Mambaling Elementary School\", \"reported_by\": \"Klint Ruales\"}', NULL, '2026-12-14 10:28:32', '2026-12-14 10:28:32'),
(179, 'EAD-2026-ADMIN1', 'center_issue_created', 'New Center Issue Reported', 'Klint Ruales reported a [Facility Issue] issue: \"Water Pipe Leakage\" at Mambaling Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Water Pipe Leakage\", \"category\": \"Facility Issue\", \"center_id\": \"EC-2026-9M2PAG\", \"report_id\": \"CIR-2026-ZF2FAY\", \"center_name\": \"Mambaling Elementary School\", \"reported_by\": \"Klint Ruales\"}', '2026-12-14 10:31:04', '2026-12-14 10:28:32', '2026-12-14 10:31:04'),
(180, 'EPE-2026-JKSM7O', 'center_issue_status', 'Center Issue In Progress', 'Your reported issue \"Water Pipe Leakage\" at Mambaling Elementary School has been marked as In Progress by Clark Hatake.', '{\"link\": \"/center-issue-reports\", \"title\": \"Water Pipe Leakage\", \"status\": \"in_progress\", \"center_id\": \"EC-2026-9M2PAG\", \"report_id\": \"CIR-2026-ZF2FAY\", \"handled_by\": \"Clark Hatake\", \"center_name\": \"Mambaling Elementary School\", \"status_label\": \"In Progress\"}', NULL, '2026-12-14 10:32:15', '2026-12-14 10:32:15'),
(181, 'EPE-2026-JKSM7O', 'center_issue_status', 'Center Issue Resolved', 'Your reported issue \"Water Pipe Leakage\" at Mambaling Elementary School has been marked as Resolved by Clark Hatake.', '{\"link\": \"/center-issue-reports\", \"title\": \"Water Pipe Leakage\", \"status\": \"resolved\", \"center_id\": \"EC-2026-9M2PAG\", \"report_id\": \"CIR-2026-ZF2FAY\", \"handled_by\": \"Clark Hatake\", \"center_name\": \"Mambaling Elementary School\", \"status_label\": \"Resolved\"}', NULL, '2026-12-14 10:32:18', '2026-12-14 10:32:18'),
(182, 'EPE-2026-JKSM7O', 'center_issue_status', 'Center Issue Closed', 'Your reported issue \"Water Pipe Leakage\" at Mambaling Elementary School has been marked as Closed by Clark Hatake.', '{\"link\": \"/center-issue-reports\", \"title\": \"Water Pipe Leakage\", \"status\": \"closed\", \"center_id\": \"EC-2026-9M2PAG\", \"report_id\": \"CIR-2026-ZF2FAY\", \"handled_by\": \"Clark Hatake\", \"center_name\": \"Mambaling Elementary School\", \"status_label\": \"Closed\"}', '2026-12-14 10:34:12', '2026-12-14 10:32:21', '2026-12-14 10:34:12'),
(183, 'EPE-2026-JKSM7O', 'center_issue_status', 'Center Issue Open', 'Your reported issue \"Water Pipe Leakage\" at Mambaling Elementary School has been marked as Open by Clark Hatake.', '{\"link\": \"/center-issue-reports\", \"title\": \"Water Pipe Leakage\", \"status\": \"open\", \"center_id\": \"EC-2026-9M2PAG\", \"report_id\": \"CIR-2026-ZF2FAY\", \"handled_by\": \"Clark Hatake\", \"center_name\": \"Mambaling Elementary School\", \"status_label\": \"Open\"}', NULL, '2026-12-14 10:34:49', '2026-12-14 10:34:49'),
(184, 'EPE-2026-JKSM7O', 'center_issue_status', 'Center Issue In Progress', 'Your reported issue \"Water Pipe Leakage\" at Mambaling Elementary School has been marked as In Progress by Clark Hatake.', '{\"link\": \"/center-issue-reports\", \"title\": \"Water Pipe Leakage\", \"status\": \"in_progress\", \"center_id\": \"EC-2026-9M2PAG\", \"report_id\": \"CIR-2026-ZF2FAY\", \"handled_by\": \"Clark Hatake\", \"center_name\": \"Mambaling Elementary School\", \"status_label\": \"In Progress\"}', NULL, '2026-12-14 10:35:15', '2026-12-14 10:35:15'),
(185, 'EPE-2026-JKSM7O', 'center_issue_status', 'Center Issue Resolved', 'Your reported issue \"Water Pipe Leakage\" at Mambaling Elementary School has been marked as Resolved by Clark Hatake.', '{\"link\": \"/center-issue-reports\", \"title\": \"Water Pipe Leakage\", \"status\": \"resolved\", \"center_id\": \"EC-2026-9M2PAG\", \"report_id\": \"CIR-2026-ZF2FAY\", \"handled_by\": \"Clark Hatake\", \"center_name\": \"Mambaling Elementary School\", \"status_label\": \"Resolved\"}', NULL, '2026-12-14 10:35:26', '2026-12-14 10:35:26'),
(186, 'EPE-2026-JKSM7O', 'center_issue_status', 'Center Issue Closed', 'Your reported issue \"Water Pipe Leakage\" at Mambaling Elementary School has been marked as Closed by Clark Hatake.', '{\"link\": \"/center-issue-reports\", \"title\": \"Water Pipe Leakage\", \"status\": \"closed\", \"center_id\": \"EC-2026-9M2PAG\", \"report_id\": \"CIR-2026-ZF2FAY\", \"handled_by\": \"Clark Hatake\", \"center_name\": \"Mambaling Elementary School\", \"status_label\": \"Closed\"}', NULL, '2026-12-14 10:35:29', '2026-12-14 10:35:29'),
(187, 'SUP-2026-SUPER1', 'resource_request_created', 'New Resource Request Submitted', 'Klint Ruales submitted a new request for Drinking Water (100 units) at Mambaling Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 100, \"center_id\": \"EC-2026-9M2PAG\", \"request_id\": \"REQ-2026-GHCD6X\", \"center_name\": \"Mambaling Elementary School\", \"requested_by\": \"Klint Ruales\", \"resource_type\": \"Drinking Water\"}', NULL, '2026-12-14 10:37:50', '2026-12-14 10:37:50'),
(188, 'EAD-2026-ADMIN1', 'resource_request_created', 'New Resource Request Submitted', 'Klint Ruales submitted a new request for Drinking Water (100 units) at Mambaling Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 100, \"center_id\": \"EC-2026-9M2PAG\", \"request_id\": \"REQ-2026-GHCD6X\", \"center_name\": \"Mambaling Elementary School\", \"requested_by\": \"Klint Ruales\", \"resource_type\": \"Drinking Water\"}', NULL, '2026-12-14 10:37:50', '2026-12-14 10:37:50'),
(189, 'SUP-2026-SUPER1', 'resource_request_created', 'New Resource Request Submitted', 'Klint Ruales submitted a new request for pilot (1 units) at Mambaling Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 1, \"center_id\": \"EC-2026-9M2PAG\", \"request_id\": \"REQ-2026-PPJQ6U\", \"center_name\": \"Mambaling Elementary School\", \"requested_by\": \"Klint Ruales\", \"resource_type\": \"pilot\"}', NULL, '2026-12-14 10:38:55', '2026-12-14 10:38:55'),
(190, 'EAD-2026-ADMIN1', 'resource_request_created', 'New Resource Request Submitted', 'Klint Ruales submitted a new request for pilot (1 units) at Mambaling Elementary School.', '{\"link\": \"/resource-requests\", \"quantity\": 1, \"center_id\": \"EC-2026-9M2PAG\", \"request_id\": \"REQ-2026-PPJQ6U\", \"center_name\": \"Mambaling Elementary School\", \"requested_by\": \"Klint Ruales\", \"resource_type\": \"pilot\"}', NULL, '2026-12-14 10:38:55', '2026-12-14 10:38:55'),
(191, 'SUP-2026-SUPER1', 'center_issue_created', 'New Center Issue Reported', 'Klint Ruales reported a [Facility Issue] issue: \"Damage Cr\" at Mambaling Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Damage Cr\", \"category\": \"Facility Issue\", \"center_id\": \"EC-2026-9M2PAG\", \"report_id\": \"CIR-2026-APNNZC\", \"center_name\": \"Mambaling Elementary School\", \"reported_by\": \"Klint Ruales\"}', NULL, '2026-12-14 12:06:49', '2026-12-14 12:06:49'),
(192, 'EAD-2026-ADMIN1', 'center_issue_created', 'New Center Issue Reported', 'Klint Ruales reported a [Facility Issue] issue: \"Damage Cr\" at Mambaling Elementary School.', '{\"link\": \"/center-issue-reports\", \"title\": \"Damage Cr\", \"category\": \"Facility Issue\", \"center_id\": \"EC-2026-9M2PAG\", \"report_id\": \"CIR-2026-APNNZC\", \"center_name\": \"Mambaling Elementary School\", \"reported_by\": \"Klint Ruales\"}', NULL, '2026-12-14 12:06:49', '2026-12-14 12:06:49');

-- ----------------------------------------------------------------------------
-- Table structure for `user_security_questions`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `user_security_questions`;
CREATE TABLE `user_security_questions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` varchar(255) NOT NULL,
  `position` tinyint unsigned NOT NULL,
  `question_key` varchar(100) NOT NULL,
  `answer_hash` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_security_questions_user_position` (`user_id`,`position`),
  UNIQUE KEY `uk_user_security_questions_user_question` (`user_id`,`question_key`),
  KEY `idx_user_security_questions_user` (`user_id`),
  CONSTRAINT `fk_user_security_questions_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `users`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `user_id` varchar(255) NOT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `username` varchar(100) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role_id` int DEFAULT NULL,
  `contact_number` varchar(50) DEFAULT NULL,
  `household_id` varchar(255) DEFAULT NULL,
  `member_id` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT NULL,
  `must_change_password` tinyint(1) NOT NULL DEFAULT '0',
  `temp_password` varchar(255) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `profile_photo` varchar(255) DEFAULT NULL,
  `password_changed_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `uk_users_member` (`member_id`),
  KEY `idx_users_household` (`household_id`),
  KEY `idx_users_role` (`role_id`),
  KEY `idx_users_email` (`email`),
  KEY `idx_users_contact` (`contact_number`),
  KEY `idx_users_username` (`username`),
  KEY `idx_users_deleted` (`deleted_at`),
  CONSTRAINT `fk_users_household` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_users_member` FOREIGN KEY (`member_id`) REFERENCES `household_members` (`member_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_users_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `users` (79 rows)
INSERT INTO `users` (`user_id`, `first_name`, `last_name`, `username`, `email`, `password`, `role_id`, `contact_number`, `household_id`, `member_id`, `is_active`, `must_change_password`, `temp_password`, `remember_token`, `updated_at`, `created_at`, `deleted_at`, `profile_photo`, `password_changed_at`) VALUES
('33f1fdda-e348-441c-b0c8-f3eb66771938', 'Renato', 'Lim Navarro', 'hh_2026_0005', 'renatonavarro.hh05@example.com', '$2y$12$mZ8HUBjLAaHrEpoQHe9FCeHAAI5D57EUevGZPh/szswOcK/ICvRbe', 6, '09171234505', 'HH-2026-0005', 'HM-0005-1', 1, 1, 'ACPN3K92eizn', NULL, '2026-12-14 09:50:09', '2026-12-14 09:50:09', NULL, NULL, NULL),
('49eb3bec-618a-4371-8b32-29135f5785b3', 'Barangay', 'Encoder', 'encoder', 'encoder@safetrack.com', '$2y$12$I3htd4gkWCV4YQpCRMpTq.yzj71ydH8KBVEf1xajAeDuWcp7fnyt.', 5, NULL, NULL, NULL, 1, 0, NULL, NULL, '2026-11-16 13:53:23', '2026-10-31 10:01:41', NULL, NULL, NULL),
('57c5f382-c49f-4afc-8508-ccf0d86ff575', 'Roberto', 'Dizon Mercado', 'hh_2026_0006', 'robertomercado.hh06@example.com', '$2y$12$R/6XMBpnGz.B8h7xwzOf3.liVXR0rsBllqCvTm7exxqrfu/h0Sreu', 6, '09171234506', 'HH-2026-0006', 'HM-0006-1', 1, 1, 'Y9HMMQ14ik48', NULL, '2026-12-14 09:50:10', '2026-12-14 09:50:10', NULL, NULL, NULL),
('5b7814cc-7a81-4561-8e25-e8294e0b3144', 'Marites', 'Gomez Castro', 'hh_2026_0012', 'maritescastro.hh12@example.com', '$2y$12$HnPbQAw2zLLVN27YYkyc4.aORUdLceogxs32xnoWsoOzCTCIfHOHa', 6, '09171234512', 'HH-2026-0012', 'HM-0012-1', 1, 1, 'R3HREM19ffif', NULL, '2026-12-14 09:50:11', '2026-12-14 09:50:11', NULL, NULL, NULL),
('6c1c8a03-f85b-42f7-b142-0c809429351d', 'Ana', 'Bautista Torres', 'hh_2026_0004', 'anatorres.hh04@example.com', '$2y$12$zUfOyQ1eFjleCqfJBmi1Kexe./c6UE3ikw3qNVNTWScLZfjmuCzgu', 6, '09171234504', 'HH-2026-0004', 'HM-0004-1', 1, 1, 'AFZ0AH80i6po', NULL, '2026-12-14 09:50:09', '2026-12-14 09:50:09', NULL, NULL, NULL),
('70c23641-d891-438d-af37-f95cd9a072a8', 'Patricia', 'Santiago Lopez', 'hh_2026_0014', 'patricialopez.hh14@example.com', '$2y$12$pEhpec12F3zZdrF4bVDuVunPwPIBUEpcHPouFq8poKx.0tF4UZ5eu', 6, '09171234514', 'HH-2026-0014', 'HM-0014-1', 1, 1, 'YOH0JT89zit9', NULL, '2026-12-14 09:50:12', '2026-12-14 09:50:12', NULL, NULL, NULL),
('7bc4aa8e-ece6-437a-b7a8-6a225314c3bd', 'John', 'Reyes', 'HM-0002-4', NULL, '$2y$12$.9S8vGxmhSCxQO4y04vv7.UTPbByBe.8IMMQQT.AIOGcx9P44wTUy', 6, NULL, 'HH-2026-0002', 'HM-0002-4', 1, 0, NULL, NULL, '2026-12-14 19:19:39', '2026-12-14 19:19:39', NULL, NULL, NULL),
('7efeedca-d507-447a-9308-9ce69a8ba4c9', 'Gabriel', 'Tan Reyes', 'hh_2026_0002', 'gabrielreyes.hh02@example.com', '$2y$12$.9S8vGxmhSCxQO4y04vv7.UTPbByBe.8IMMQQT.AIOGcx9P44wTUy', 6, '09171234502', 'HH-2026-0002', 'HM-0002-1', 1, 1, 'DAY1J267a2t0', NULL, '2026-12-14 09:50:08', '2026-12-14 09:50:08', NULL, NULL, NULL),
('86fe3379-e5e8-4b65-8cf5-517e660d0a08', 'Luis', 'Castro Villanueva', 'hh_2026_0013', 'luisvillanueva.hh13@example.com', '$2y$12$nC3TnZXe9NGrjFNXRtBjr.riOOQCCgibRHnx1xIeQ/WCNQ4fxXHBW', 6, '09171234513', 'HH-2026-0013', 'HM-0013-1', 1, 1, 'D4RUP154wu28', NULL, '2026-12-14 09:50:11', '2026-12-14 09:50:11', NULL, NULL, NULL),
('a13f3763-d733-4e47-8d07-ea8406f99712', 'Antonio', 'Cruz Salcedo', 'hh_2026_0011', 'antoniosalcedo.hh11@example.com', '$2y$12$lLaY7S7sDiyzHRaTzaDlAuSlsoJJfELNTjheHd0GAH21IjhiAWKXu', 6, '09171234511', 'HH-2026-0011', 'HM-0011-1', 1, 1, 'ALIB8D50ojyx', NULL, '2026-12-14 09:50:11', '2026-12-14 09:50:11', NULL, NULL, NULL),
('afc244ba-ad30-46a4-9b46-9a09f695ebf0', 'Teresa', 'Ramos Del Rosario', 'hh_2026_0009', 'teresadelrosario.hh08@example.com', '$2y$12$UA2QiJeR4q9ZSS4vlWZlkeF8uyUKnosvjQqB/Z.OMzX.dZaXuOO.u', 6, '09171234509', 'HH-2026-0009', 'HM-0009-1', 1, 1, 'WA4QDP50hwkx', NULL, '2026-12-14 09:50:11', '2026-12-14 09:50:11', NULL, NULL, NULL),
('b895fdfb-687c-4a24-aa2d-5458af5b7631', 'Carlos', 'Aquino Gonzales', 'hh_2026_0008', 'carlosgonzales.hh08@example.com', '$2y$12$6/22jVL5ur2KE.L1k1qNCOD9CL6G3R48JQVS9Y0XZRIDppmA9uiWO', 6, '09171234508', 'HH-2026-0008', 'HM-0008-1', 1, 1, 'JRHIGZ45cjho', NULL, '2026-12-14 09:50:10', '2026-12-14 09:50:10', NULL, NULL, NULL),
('be5d6ac2-09ea-4154-8556-1fdc26a00c94', 'Juan', 'Reyes Dela Cruz', 'hh_2026_0001', 'juandelacruz.hh01@example.com', '$2y$12$jFTYkV3uYnHJhhPhPQOt/OxKbQAKaAotNoWTs25w.DXreVx9TRRcO', 6, '09171234501', 'HH-2026-0001', 'HM-0001-1', 1, 1, 'ATLRI075izz0', NULL, '2026-12-14 09:50:08', '2026-12-14 09:50:08', NULL, NULL, NULL),
('c6b63dd3-9efe-4046-8b4e-34321c1c29f7', 'Pedro', 'Garcia Padilla', 'hh_2026_0003', 'pedropadilla.hh03@example.com', '$2y$12$LDcYlzXVo1d/4HRv2f7xRelQ6vfKVNmPQWya4aSOv9wy.7JHqYP96', 6, '09171234503', 'HH-2026-0003', 'HM-0003-1', 1, 1, 'JKFDWP12zphw', NULL, '2026-12-14 09:50:09', '2026-12-14 09:50:09', NULL, NULL, NULL),
('d8e7145d-59e4-4184-8fce-65c17b0850f5', 'Rosa', 'Mendoza Flores', 'hh_2026_0007', 'rosaflores.hh07@example.com', '$2y$12$pfy.fkEDcc88JgbcbOkvp.JPKQNqo7vqPS3zlEdEEvySNBEQQjZtG', 6, '09171234507', 'HH-2026-0007', 'HM-0007-1', 1, 1, 'NFOMZE51q5nx', NULL, '2026-12-14 09:50:10', '2026-12-14 09:50:10', NULL, NULL, NULL),
('EAD-2026-ADMIN1', 'Clark', 'Hatake', NULL, NULL, '$2y$12$wrLPvrZsjMnF7VuT4/aG1eicoxX1f/bjF7VQ4USyXTFRyOYJZa3qG', 2, '09363488084', NULL, NULL, 1, 0, NULL, NULL, '2026-12-13 02:07:46', '2026-10-30 12:31:05', NULL, 'profile_photos/3MN84Ipkt6pMdYBUDaTdl17nQh2qhzz6ltaQuRtH.jpg', NULL),
('ed0647f3-e24a-48a2-b9f6-e12bf98a24ab', 'Barangay', 'Captain', 'captain', 'captain@safetrack.com', '$2y$12$4YLV9ryjoMusKnw5CGWAG.eWyFVfwocJKWlRlH/7VVgvN75b/XNK6', 4, NULL, NULL, NULL, 1, 0, NULL, NULL, '2026-10-31 10:01:40', '2026-10-31 10:01:40', NULL, NULL, NULL),
('EPE-2026-2FTUEZ', 'Danica', 'Gelbolingo', NULL, NULL, '$2y$12$Dcaap37OYm3FXlars8XwV.3I3Ch3bUC1ynGh8hYJKknjkEsWBtONq', 3, '09274481629', NULL, NULL, NULL, 0, NULL, NULL, '2026-11-08 14:35:45', '2026-11-08 14:35:44', NULL, NULL, NULL),
('EPE-2026-9REYER', 'Anna', 'Rebs', NULL, NULL, '$2y$12$dobNBv90niilDkJON/I8Se2QtmiY7huk2KQ.KsvBOC.d4S4ry5Q4i', 3, '09462770823', NULL, NULL, NULL, 0, NULL, NULL, '2026-11-29 15:36:15', '2026-11-08 14:37:54', '2026-11-29 15:36:15', NULL, NULL),
('EPE-2026-A7ZGO8', 'Anna', 'Villadolid', NULL, NULL, '$2y$12$JoG0fvF.siL.c3rT/TFTOuvCV7LrYpsZ94gXGJAPoWSAttGfxn1QS', 3, '09649691908', NULL, NULL, 1, 0, NULL, NULL, '2026-11-29 15:36:48', '2026-10-30 12:35:14', '2026-11-29 15:36:48', NULL, NULL),
('EPE-2026-JICFBC', 'Kent', 'John Navarro', NULL, NULL, '$2y$12$JoG0fvF.siL.c3rT/TFTOuvCV7LrYpsZ94gXGJAPoWSAttGfxn1QS', 3, '09261735931', NULL, NULL, 1, 0, NULL, NULL, '2026-10-30 12:35:55', '2026-10-30 12:35:14', NULL, NULL, NULL),
('EPE-2026-JKSM7O', 'Klint', 'Ruales', NULL, NULL, '$2y$12$vOmVzFxkIygBaFtegMXFQe39GWnIz/QceDz7X6khPITImKv18uOei', 3, '09553710861', NULL, NULL, 1, 0, NULL, NULL, '2026-12-11 16:40:49', '2026-10-30 12:35:14', NULL, 'profile_photos/Mr4kjPc8j3EYN2bl3xm7rwDqo0yhWkZxFTay7sdo.jpg', NULL),
('EPE-2026-O6OUOD', 'Nics', 'GelToms', NULL, NULL, '$2y$12$9FN09fOdX3qpEU7U0BL/Q.75OBSV61Wqp/3oUojZMSyYViBZw4x2G', 3, '09089445140', NULL, NULL, NULL, 0, NULL, NULL, '2026-11-12 06:12:15', '2026-11-08 14:39:39', NULL, NULL, NULL),
('EPE-2026-PERS1', 'Evacuation', 'Personnel', NULL, NULL, '$2y$12$JoG0fvF.siL.c3rT/TFTOuvCV7LrYpsZ94gXGJAPoWSAttGfxn1QS', 3, '09888888888', NULL, NULL, 1, 0, NULL, NULL, '2026-11-08 12:55:22', '2026-10-30 12:35:14', NULL, NULL, NULL),
('EPE-2026-PZYGCS', 'Maria', 'Santos', NULL, NULL, '$2y$12$JoG0fvF.siL.c3rT/TFTOuvCV7LrYpsZ94gXGJAPoWSAttGfxn1QS', 3, '+639111111111', NULL, NULL, 1, 0, NULL, NULL, '2026-11-08 11:25:00', '2026-10-30 12:35:14', NULL, NULL, NULL),
('EPE-2026-UQBFZH', 'Mark', 'Zucker', NULL, NULL, '$2y$12$JoG0fvF.siL.c3rT/TFTOuvCV7LrYpsZ94gXGJAPoWSAttGfxn1QS', 3, '09363488085', NULL, NULL, 1, 0, NULL, NULL, '2026-10-30 12:35:55', '2026-10-30 12:35:14', NULL, NULL, NULL),
('SUP-2026-EVA001', 'EvaTrack', 'Super Admin', 'evatrack_superadmin', 'superadmin@evatrack.local', '$2y$12$a6mCRIXpPFZ7NcFjXR2MCOAm65c4JdHjUAAPSNOTbclNeGF6ssACa', 1, '09170000001', NULL, NULL, 1, 0, NULL, NULL, '2026-12-15 03:12:04', '2026-12-15 03:12:04', NULL, NULL, NULL),
('SUP-2026-SUPER1', 'System', 'Super Admin', 'superadmin', 'superadmin@safetrack.com', '$2y$12$ix7yehRxjxokCChh65o/MO9JCxrVNgzM/s2fa2iwQqviF7prn1fUm', 1, '09123456789', NULL, NULL, 1, 0, NULL, NULL, '2026-10-31 10:01:39', '2026-10-30 12:30:57', NULL, NULL, NULL),
('USR-BDRRM-BARAN-11000', 'anna rhea', 'villadolid', 'BDRRM-BARAN-11000', NULL, '$2y$12$cAjdIkyxpzXFG74c2uYwvO3XrdfSaX7nA4dc7xzfYoHfPeiSu49G.', 14, '09089040941', NULL, NULL, 1, 0, NULL, NULL, '2026-12-15 11:49:06', '2026-12-15 11:49:03', NULL, NULL, NULL),
('USR-CHAIR-0001', 'Nina Kathleen', 'Barro', 'BDRRM-HQCC-11000', NULL, '$2y$12$lo/8QhcBz0x2LpKOQHvUA.X3gTX28rC69Ve3Rg024M7B0cBA5zCba', 7, NULL, NULL, NULL, 1, 0, NULL, NULL, '2026-12-02 18:09:50', '2026-10-31 16:39:02', NULL, NULL, NULL),
('USR-CWT-200000', 'Ryan', 'Aquino', 'BDRRM-CWT-11000', NULL, '$2y$12$U18OkSIGccKlnPaEVLyxru8w3rJU.8kAgDdS6EVXwiMUUYHhzMIX2', 13, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:07', '2026-11-03 20:03:07', NULL, NULL, NULL),
('USR-CWT-200001', 'Mae', 'Castillo', 'BDRRM-CWT-11001', NULL, '$2y$12$Dsah4pmNDaMGLqXTeG9ot.RdNubSUGR2f7yFW/LGoGUjdK73Z1eze', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:07', '2026-11-03 20:03:07', NULL, NULL, NULL),
('USR-CWT-200002', 'Gabriel', 'Serrano', 'BDRRM-CWT-11002', NULL, '$2y$12$T5cn/bjgiWEO6rQ.FUKk5uwRxeCaEuW0VE3ufVF0fIgOGOEb26tTi', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:07', '2026-11-03 20:03:07', NULL, NULL, NULL),
('USR-CWT-200003', 'Sofia', 'Delos Reyes', 'BDRRM-CWT-11003', NULL, '$2y$12$GN9C3f5HH5zQ33QkfUiVLOcsyrk3bonMUzs1PmqneXI7cCwvobQUy', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:07', '2026-11-03 20:03:07', NULL, NULL, NULL),
('USR-CWT-200004', 'Nathan', 'Villamor', 'BDRRM-CWT-11004', NULL, '$2y$12$O9XSSuIp1YwOuOEIobreFeWxMBkRN04zWV5CEG0UjkTPU/vyqqjH.', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:08', '2026-11-03 20:03:08', NULL, NULL, NULL),
('USR-CWT-200005', 'Alyssa', 'Domingo', 'BDRRM-CWT-11005', NULL, '$2y$12$0p7Fa1u9gpaL2Ob/J7EsvOSVCKujZbSQijpdBuJQz5QEJE3HRmmKm', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:08', '2026-11-03 20:03:08', NULL, NULL, NULL),
('USR-ECM-200000', 'Hannah', 'Garcia', 'BDRRM-ECM-2000', NULL, '$2y$12$3x9.KzlL7auAUkkn870FHe2NubcGdy.mtqLlxs9bwG6Ikj3Los9xG', 13, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:04', '2026-11-03 20:03:04', NULL, NULL, NULL),
('USR-ECM-200001', 'Eric', 'Lopez', 'BDRRM-ECM-2001', NULL, '$2y$12$3YcC60qFJ5ENFsCSmstBqOdfKxrH5bJMgkm1znaM0AjIvPF2vtzjC', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:04', '2026-11-03 20:03:04', NULL, NULL, NULL),
('USR-ECM-200002', 'Samuel', 'Navarro', 'BDRRM-ECM-2002', NULL, '$2y$12$bpEbnC/Rh.RwQk6VR5YPwONsN5qV.rVypfHZoDnT.ajNK9AYwvQl6', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:05', '2026-11-03 20:03:05', NULL, NULL, NULL),
('USR-ECM-200003', 'Kiara', 'Torres', 'BDRRM-ECM-2003', NULL, '$2y$12$B05DsrNBXhbUfnnAmvJvfOiDI2BGArFzcnMI/YTapxiQYNhe3773K', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:05', '2026-11-03 20:03:05', NULL, NULL, NULL),
('USR-ECM-200004', 'Patrick', 'Gonzales', 'BDRRM-ECM-2004', NULL, '$2y$12$LS.NjGLlAwXFc5XxMhddVOUJNYr8Q6UFdvHonLQOQAte0cYMCJ/KO', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:05', '2026-11-03 20:03:05', NULL, NULL, NULL),
('USR-ECM-200005', 'Liza', 'Mercado', 'BDRRM-ECM-2005', NULL, '$2y$12$OO7RiKx.QQZ1Lm4gTVuMZeTEAVENICWu/zeCeA/vu2kQpx86U.9e2', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:05', '2026-11-03 20:03:05', NULL, NULL, NULL),
('USR-FMT-200000', 'Francis', 'Aguilar', 'BDRRM-FMT-5000', NULL, '$2y$12$rVzgsM75mnVxOP7GIAq58.7PWA/NOZ.elfGVY4qPGOmtGuL6Y/342', 13, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:08', '2026-11-03 20:03:08', NULL, NULL, NULL),
('USR-FMT-200001', 'Orlando', 'Villacorta', 'BDRRM-FMT-5001', NULL, '$2y$12$RVcu6pgD05wqjup32IpEhODhsdgsw2.mU2szki64xMPigPN5lbqJm', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:08', '2026-11-03 20:03:08', NULL, NULL, NULL),
('USR-FMT-200002', 'Martin', 'Enriquez', 'BDRRM-FMT-5002', NULL, '$2y$12$epR0VnwxJczBElPyq/Gg6On5HcPYJOBgRtvKmGYq.SlYnvIW..H/K', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:09', '2026-11-03 20:03:09', NULL, NULL, NULL),
('USR-FMT-200003', 'Katrina', 'Fuentes', 'BDRRM-FMT-5003', NULL, '$2y$12$ZGoBwL7yTbUjcZ4UC.GTiuiGr.a1epiye6870fFTgSH/ztk74i5cm', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:09', '2026-11-03 20:03:09', NULL, NULL, NULL),
('USR-FMT-200004', 'Joel', 'Magbanua', 'BDRRM-FMT-5004', NULL, '$2y$12$EjbxG2mLEMQtyNeC8qNS6.8t1XGKrKjur4uJQqfnAUa2hHL7ZTxXm', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:09', '2026-11-03 20:03:09', NULL, NULL, NULL),
('USR-FMT-200005', 'Bianca', 'Manalo', 'BDRRM-FMT-5005', NULL, '$2y$12$RIteDkDm29bARuyrHImODu3kGIOwQHqOuQ2.1ZmSMuM28xpMIwppi', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:09', '2026-11-03 20:03:09', NULL, NULL, NULL),
('USR-HFAPS-200000', 'Vinzon', 'Arellano', 'BDRRM-HFAPS-3000', NULL, '$2y$12$vyxU3fnsMn1lnhK41Vzts.U3YezFbYRIJxcntlJxWgXnRo.8Hwv9i', 13, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:03', '2026-11-03 20:03:03', NULL, NULL, NULL),
('USR-HFAPS-200001', 'Lea', 'Santos', 'BDRRM-HFAPS-3001', NULL, '$2y$12$firRPewQrqO8.AAoxMCiU.oYj4kYYz8SRTuWEigU/3kEx3TQ89mi.', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:03', '2026-11-03 20:03:03', NULL, NULL, NULL),
('USR-HFAPS-200002', 'Mark', 'Bautista', 'BDRRM-HFAPS-3002', NULL, '$2y$12$I0bn2FKEeyCq2LQsnA.lg.JuZ0JnqitR5mIssduRIUtcVPy3KhdNS', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:03', '2026-11-03 20:03:03', NULL, NULL, NULL),
('USR-HFAPS-200003', 'Andrea', 'Lim', 'BDRRM-HFAPS-3003', NULL, '$2y$12$9eHzSXx4Da2.Md3kNSchYemkOq6lY9MeGqc6tF82vh4YfbNjitQxK', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:04', '2026-11-03 20:03:04', NULL, NULL, NULL),
('USR-HFAPS-200004', 'Noel', 'Villanueva', 'BDRRM-HFAPS-3004', NULL, '$2y$12$1rZq22fsq0OOKQ56Gq/aCOv2n6bUvmJSkGWW1LqI7zzxa59tFK63K', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:04', '2026-11-03 20:03:04', NULL, NULL, NULL),
('USR-HFAPS-200005', 'Patricia', 'Ramos', 'BDRRM-HFAPS-3005', NULL, '$2y$12$lwOVTn8OMApwjlFQTQpRL.SsMO4x2BIVyx9/Fh52kghJRvRAxCKdq', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:04', '2026-11-03 20:03:04', NULL, NULL, NULL),
('USR-OPS-0001', 'Kathleen', 'Barro', 'BDRRM-HQCC-11001', NULL, '$2y$12$lo/8QhcBz0x2LpKOQHvUA.X3gTX28rC69Ve3Rg024M7B0cBA5zCba', 8, NULL, NULL, NULL, 1, 0, NULL, NULL, '2026-12-02 18:09:50', '2026-10-31 16:44:18', NULL, NULL, NULL),
('USR-RDANA-200000', 'Grace', 'Velasco', 'BDRRM-RDANA-9000', NULL, '$2y$12$hGKNauEbdEvb3aokYACHjOihAjvZoKlltQt35goW9qPDTJ3Xp70/K', 13, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:10', '2026-11-03 20:03:10', NULL, NULL, NULL),
('USR-RDANA-200001', 'Ramon', 'Padilla', 'BDRRM-RDANA-9001', NULL, '$2y$12$25cqo0xDTPf4iwBzSA7Fge5DyU3Ivwhe3VpMjLXn09gACHtyMv/Cq', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:10', '2026-11-03 20:03:10', NULL, NULL, NULL),
('USR-RDANA-200002', 'Nicole', 'Abad', 'BDRRM-RDANA-9002', NULL, '$2y$12$mU/xWIUj7LV5DDku31z2TeVrIybJtyjknIU84FRB2/HIB5GOnrQAi', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:10', '2026-11-03 20:03:10', NULL, NULL, NULL),
('USR-RDANA-200003', 'Anton', 'Cabahug', 'BDRRM-RDANA-9003', NULL, '$2y$12$2tEyr46I0eEsJFY/S2YPPeq1iQIiPGRaFE3wbaJj4oJC2rxx69i3O', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:10', '2026-11-03 20:03:10', NULL, NULL, NULL),
('USR-RDANA-200004', 'Elaine', 'Yap', 'BDRRM-RDANA-9004', NULL, '$2y$12$qvbbzboLsSMqELnWcrupneyG9zyJhErckA9BNxyxkmLWoD6vrqOOC', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:10', '2026-11-03 20:03:10', NULL, NULL, NULL),
('USR-RDANA-200005', 'Julius', 'Ledesma', 'BDRRM-RDANA-9005', NULL, '$2y$12$9W3SmwkD6fveRBro.RDqC.cTvx5NzgHgjKVdoHQvamgvNN6EBhT9.', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:11', '2026-11-03 20:03:11', NULL, NULL, NULL),
('USR-RDT-200000', 'Dennis', 'Uy', 'BDRRM-RDT-6000', NULL, '$2y$12$2vlyS/ZkAbkTdEwojidV2./cA8cQjEjEFylBSRk62Ff3yq7Mawfti', 13, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:06', '2026-11-03 20:03:06', NULL, NULL, NULL),
('USR-RDT-200001', 'Marco', 'Tan', 'BDRRM-RDT-6001', NULL, '$2y$12$cOAe1PZg18hXq/2z2pCM7eiky.rrmdF7LAb60UGZGwvR.h8jQlpCu', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:06', '2026-11-03 20:03:06', NULL, NULL, NULL),
('USR-RDT-200002', 'Abigail', 'Cruz', 'BDRRM-RDT-6002', NULL, '$2y$12$KdHy8VqL1nxypWYk1woDBuP01HUUSPaAK19aWh8MUSmrZ.EOp5SwS', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:06', '2026-11-03 20:03:06', NULL, NULL, NULL),
('USR-RDT-200003', 'Harold', 'Ong', 'BDRRM-RDT-6003', NULL, '$2y$12$y71dSgl0y/uMc/bjkq6v5.3WBt7z0QwNA2xlErkB8VhvGJghq2vbG', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:06', '2026-11-03 20:03:06', NULL, NULL, NULL),
('USR-RDT-200004', 'Janine', 'Rivera', 'BDRRM-RDT-6004', NULL, '$2y$12$PLnprkSxZwe23LTanTghjulthfghQIk6B3MSQVaLMtjBmwfpBcr6W', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:06', '2026-11-03 20:03:06', NULL, NULL, NULL),
('USR-RDT-200005', 'Timothy', 'Yu', 'BDRRM-RDT-6005', NULL, '$2y$12$V3NljVfcTar0mIi5bU5Pneabvsxl0n5j72mgzHVHeBsuZsVwxgTwe', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:07', '2026-11-03 20:03:07', NULL, NULL, NULL),
('USR-SRR-200000', 'Miguel', 'Reyes', 'BDRRM-SRR-1000', NULL, '$2y$12$3x9.KzlL7auAUkkn870FHe2NubcGdy.mtqLlxs9bwG6Ikj3Los9xG', 13, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:02', '2026-11-03 20:03:02', NULL, NULL, NULL),
('USR-SRR-200001', 'Vince', 'Pacillan', 'BDRRM-SRR-1001', NULL, '$2y$12$3x9.KzlL7auAUkkn870FHe2NubcGdy.mtqLlxs9bwG6Ikj3Los9xG', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:02', '2026-11-03 20:03:02', NULL, NULL, NULL),
('USR-SRR-200002', 'Carlo', 'Dizon', 'BDRRM-SRR-1002', NULL, '$2y$12$MPsC08NXlgcWEmFBgUw8X.Z7uY.SCAPOtwiPrr8HJFyrMf1rxPJsi', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:02', '2026-11-03 20:03:02', NULL, NULL, NULL),
('USR-SRR-200003', 'Rafael', 'Mendoza', 'BDRRM-SRR-1003', NULL, '$2y$12$9pernU/pu7N9iTb0B.GFV.9PB5k2IWqUHxFy05IA810aqA0/Z5xo2', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:02', '2026-11-03 20:03:02', NULL, NULL, NULL),
('USR-SRR-200004', 'Adrian', 'Flores', 'BDRRM-SRR-1004', NULL, '$2y$12$BF0hjOQ/gAGUkKGM9vHQPupx2MEV.n93r01DMAxAFjxWXcAagbbB2', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:02', '2026-11-03 20:03:02', NULL, NULL, NULL),
('USR-SRR-200005', 'Jerome', 'Salazar', 'BDRRM-SRR-1005', NULL, '$2y$12$2yHuFEYZXphSyGQCQcsmE.7yxynqnNQgrUUIV1e56ygjlh.gbLlna', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:03', '2026-11-03 20:03:03', NULL, NULL, NULL),
('USR-SST-200000', 'Victor', 'Cruz', 'BDRRM-SST-4000', NULL, '$2y$12$eK1bAOgmW7Ci1WKyO5InMONuSzRSxEa5chGGubq7sqlXHuH58Hw/6', 13, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:11', '2026-11-03 20:03:11', NULL, NULL, NULL),
('USR-SST-200001', 'Marina', 'Gomez', 'BDRRM-SST-4001', NULL, '$2y$12$y4wu1oMWcXrdqnrs/0EpEezSy0s5a67/3GRXeLjLrIjlzTya3ovzi', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:11', '2026-11-03 20:03:11', NULL, NULL, NULL),
('USR-SST-200002', 'Allan', 'Villarin', 'BDRRM-SST-4002', NULL, '$2y$12$LU.ozVH0Z7LlSWezHab97u25OhOoNi38GH0oN.MJrom7C.grgmPFm', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:11', '2026-11-03 20:03:11', NULL, NULL, NULL),
('USR-SST-200003', 'Kristine', 'Palma', 'BDRRM-SST-4003', NULL, '$2y$12$yYoU6hUJEJiDI3wimSL6JOoITfURkJWplvkRCP0uXy6DmEcQiY85W', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:11', '2026-11-03 20:03:11', NULL, NULL, NULL),
('USR-SST-200004', 'Roberto', 'Chan', 'BDRRM-SST-4004', NULL, '$2y$12$xlgT5YTpLWvTCoA9cODpwuytoWwFWwvf9bhHT102Xs7NTSdl1Byrm', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:12', '2026-11-03 20:03:12', NULL, NULL, NULL),
('USR-SST-200005', 'Camille', 'Soriano', 'BDRRM-SST-4005', NULL, '$2y$12$i4ZJVNzH2pCJEo/kB5xwMOLUp1HoQHjrpV1EZe8rimXV2mJBRy1Ra', 14, NULL, NULL, NULL, 1, 1, NULL, NULL, '2026-11-03 20:03:12', '2026-11-03 20:03:12', NULL, NULL, NULL);

-- ----------------------------------------------------------------------------
-- Table structure for `vulnerable_groups`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `vulnerable_groups`;
CREATE TABLE `vulnerable_groups` (
  `vulnerable_group_id` int NOT NULL AUTO_INCREMENT,
  `vulnerable_group_key` varchar(20) NOT NULL,
  `vulnerable_group_label` varchar(100) NOT NULL,
  PRIMARY KEY (`vulnerable_group_id`),
  UNIQUE KEY `uk_vulnerable_group_key` (`vulnerable_group_key`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `vulnerable_groups` (5 rows)
INSERT INTO `vulnerable_groups` (`vulnerable_group_id`, `vulnerable_group_key`, `vulnerable_group_label`) VALUES
(1, 'elderly', 'Elderly'),
(2, 'children', 'Children'),
(3, 'pwd', 'PWD'),
(4, 'pregnant', 'Pregnant Women'),
(5, 'indigenous', 'Indigenous People');

-- ----------------------------------------------------------------------------
-- Table structure for `weather_logs`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `weather_logs`;
CREATE TABLE `weather_logs` (
  `weather_log_id` int NOT NULL AUTO_INCREMENT,
  `disaster_id` varchar(255) DEFAULT NULL,
  `source_name` varchar(80) NOT NULL,
  `source_url` varchar(255) DEFAULT NULL,
  `condition_name` varchar(80) DEFAULT NULL,
  `temperature` decimal(5,2) DEFAULT NULL,
  `rainfall_mm` decimal(8,2) DEFAULT NULL,
  `wind_speed` decimal(8,2) DEFAULT NULL,
  `wind_direction` varchar(50) DEFAULT NULL,
  `humidity` int DEFAULT NULL,
  `advisory_title` varchar(255) DEFAULT NULL,
  `advisory_text` text,
  `raw_payload` json DEFAULT NULL,
  `observed_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`weather_log_id`),
  KEY `weather_logs_latest_idx` (`observed_at`,`created_at`),
  KEY `weather_logs_event_latest_idx` (`disaster_id`,`observed_at`,`created_at`),
  CONSTRAINT `fk_weather_logs_event` FOREIGN KEY (`disaster_id`) REFERENCES `disaster_events` (`event_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for `weather_logs` (5 rows)
INSERT INTO `weather_logs` (`weather_log_id`, `disaster_id`, `source_name`, `source_url`, `condition_name`, `temperature`, `rainfall_mm`, `wind_speed`, `wind_direction`, `humidity`, `advisory_title`, `advisory_text`, `raw_payload`, `observed_at`, `created_at`, `updated_at`) VALUES
(1, NULL, 'Open-Meteo Forecast API', 'https://api.open-meteo.com/v1/forecast', 'Rainy', '27.00', '0.30', '15.40', 'NE', 81, 'Weather monitoring snapshot', 'High rainfall potential. Monitor flood-prone and low-lying puroks. Confirm official warnings through PAGASA before broadcasting.', '{\"daily\": {\"time\": [\"2026-11-07\", \"2026-11-08\", \"2026-11-09\"], \"weather_code\": [80, 53, 53], \"precipitation_sum\": [8.5, 6.2, 2.8], \"temperature_2m_max\": [29.2, 30, 30.7], \"temperature_2m_min\": [24.2, 24.5, 24.3], \"wind_gusts_10m_max\": [41.8, 41.4, 39.2], \"wind_speed_10m_max\": [17.6, 17.1, 17], \"precipitation_probability_max\": [95, 85, 58]}, \"hourly\": {\"time\": [\"2026-11-07T00:00\", \"2026-11-07T01:00\", \"2026-11-07T02:00\", \"2026-11-07T03:00\", \"2026-11-07T04:00\", \"2026-11-07T05:00\", \"2026-11-07T06:00\", \"2026-11-07T07:00\", \"2026-11-07T08:00\", \"2026-11-07T09:00\", \"2026-11-07T10:00\", \"2026-11-07T11:00\", \"2026-11-07T12:00\", \"2026-11-07T13:00\", \"2026-11-07T14:00\", \"2026-11-07T15:00\", \"2026-11-07T16:00\", \"2026-11-07T17:00\", \"2026-11-07T18:00\", \"2026-11-07T19:00\", \"2026-11-07T20:00\", \"2026-11-07T21:00\", \"2026-11-07T22:00\", \"2026-11-07T23:00\", \"2026-11-08T00:00\", \"2026-11-08T01:00\", \"2026-11-08T02:00\", \"2026-11-08T03:00\", \"2026-11-08T04:00\", \"2026-11-08T05:00\", \"2026-11-08T06:00\", \"2026-11-08T07:00\", \"2026-11-08T08:00\", \"2026-11-08T09:00\", \"2026-11-08T10:00\", \"2026-11-08T11:00\", \"2026-11-08T12:00\", \"2026-11-08T13:00\", \"2026-11-08T14:00\", \"2026-11-08T15:00\", \"2026-11-08T16:00\", \"2026-11-08T17:00\", \"2026-11-08T18:00\", \"2026-11-08T19:00\", \"2026-11-08T20:00\", \"2026-11-08T21:00\", \"2026-11-08T22:00\", \"2026-11-08T23:00\", \"2026-11-09T00:00\", \"2026-11-09T01:00\", \"2026-11-09T02:00\", \"2026-11-09T03:00\", \"2026-11-09T04:00\", \"2026-11-09T05:00\", \"2026-11-09T06:00\", \"2026-11-09T07:00\", \"2026-11-09T08:00\", \"2026-11-09T09:00\", \"2026-11-09T10:00\", \"2026-11-09T11:00\", \"2026-11-09T12:00\", \"2026-11-09T13:00\", \"2026-11-09T14:00\", \"2026-11-09T15:00\", \"2026-11-09T16:00\", \"2026-11-09T17:00\", \"2026-11-09T18:00\", \"2026-11-09T19:00\", \"2026-11-09T20:00\", \"2026-11-09T21:00\", \"2026-11-09T22:00\", \"2026-11-09T23:00\"], \"weather_code\": [0, 0, 2, 53, 51, 51, 51, 51, 51, 51, 53, 51, 55, 80, 55, 53, 2, 2, 51, 51, 53, 51, 51, 51, 51, 51, 51, 3, 51, 51, 51, 51, 51, 51, 51, 51, 51, 51, 53, 53, 51, 53, 51, 51, 53, 51, 51, 51, 51, 51, 51, 51, 51, 51, 1, 51, 51, 51, 51, 51, 51, 51, 53, 2, 1, 1, 2, 2, 51, 1, 1, 1], \"precipitation\": [0, 0, 0, 0.6, 0.2, 0.1, 0.1, 0.1, 0.2, 0.4, 0.9, 0.4, 1, 1.5, 1, 0.8, 0, 0, 0.1, 0.2, 0.5, 0.1, 0.2, 0.1, 0.1, 0.2, 0.1, 0, 0.1, 0.2, 0.2, 0.2, 0.3, 0.4, 0.2, 0.3, 0.2, 0.2, 0.7, 0.7, 0.2, 0.7, 0.1, 0.2, 0.6, 0.1, 0.1, 0.1, 0.1, 0.4, 0.2, 0.2, 0.1, 0.1, 0, 0.1, 0.3, 0.1, 0.1, 0.1, 0.1, 0.3, 0.5, 0, 0, 0, 0, 0, 0.1, 0, 0, 0], \"wind_gusts_10m\": [20.9, 20.5, 18.4, 28.8, 25.6, 22.3, 19.8, 25.9, 33.1, 37.1, 38.9, 39.2, 40.7, 41.8, 41.4, 35.6, 27, 27.4, 19.1, 24.1, 24.8, 20.2, 21.6, 21.2, 24.1, 23.8, 18.7, 17.3, 19.4, 20.9, 20.9, 27, 29.5, 34.2, 38.5, 39.6, 38.5, 41.4, 37.4, 36, 32.8, 28.8, 20.5, 20.9, 25.6, 22.7, 24.1, 27, 24.1, 23.8, 27, 23, 24.8, 25.6, 26.3, 31, 35.3, 36.4, 38.5, 39.2, 39.2, 38.5, 37.1, 34.9, 29.2, 28.4, 22, 23, 25.9, 25.6, 27, 25.9], \"wind_speed_10m\": [11.1, 9.9, 13.5, 13.6, 12.1, 10.7, 10.9, 11.8, 13.1, 14.1, 13, 14, 16, 17.6, 15.4, 11.7, 12.1, 9.8, 9.7, 11.7, 9.7, 11.2, 11.6, 9.4, 12.8, 10.3, 9.1, 9.2, 10.4, 11.5, 10.9, 13, 13.7, 14.2, 16.2, 16.4, 17.1, 13.5, 14.6, 15.3, 12.1, 11.1, 8.5, 11.8, 11.9, 12.3, 13, 13.2, 12.1, 12.9, 12.4, 12.2, 13.7, 13.2, 14.5, 17, 13.2, 16.4, 16.5, 16.9, 16.7, 16.1, 15.6, 12.9, 13.1, 11.7, 10.2, 12.9, 13.7, 12.4, 14, 10.4], \"precipitation_probability\": [9, 2, 4, 25, 55, 75, 74, 63, 57, 63, 73, 82, 88, 92, 94, 95, 94, 88, 73, 52, 35, 25, 20, 16, 14, 13, 16, 23, 32, 41, 47, 52, 57, 64, 72, 78, 82, 85, 84, 78, 69, 59, 49, 38, 29, 22, 17, 14, 15, 17, 18, 14, 8, 4, 2, 2, 4, 9, 16, 24, 36, 49, 57, 58, 54, 49, 42, 33, 25, 19, 15, 12]}, \"current\": {\"time\": \"2026-11-07T14:00\", \"interval\": 900, \"weather_code\": 55, \"precipitation\": 0.3, \"temperature_2m\": 27, \"wind_gusts_10m\": 41.4, \"wind_speed_10m\": 15.4, \"wind_direction_10m\": 66, \"apparent_temperature\": 30.5, \"relative_humidity_2m\": 81}, \"latitude\": 10.29877, \"timezone\": \"Asia/Manila\", \"elevation\": 12, \"longitude\": 123.84886, \"daily_units\": {\"time\": \"iso8601\", \"weather_code\": \"wmo code\", \"precipitation_sum\": \"mm\", \"temperature_2m_max\": \"°C\", \"temperature_2m_min\": \"°C\", \"wind_gusts_10m_max\": \"km/h\", \"wind_speed_10m_max\": \"km/h\", \"precipitation_probability_max\": \"%\"}, \"hourly_units\": {\"time\": \"iso8601\", \"weather_code\": \"wmo code\", \"precipitation\": \"mm\", \"wind_gusts_10m\": \"km/h\", \"wind_speed_10m\": \"km/h\", \"precipitation_probability\": \"%\"}, \"current_units\": {\"time\": \"iso8601\", \"interval\": \"seconds\", \"weather_code\": \"wmo code\", \"precipitation\": \"mm\", \"temperature_2m\": \"°C\", \"wind_gusts_10m\": \"km/h\", \"wind_speed_10m\": \"km/h\", \"wind_direction_10m\": \"°\", \"apparent_temperature\": \"°C\", \"relative_humidity_2m\": \"%\"}, \"generationtime_ms\": 0.4148483276367187, \"utc_offset_seconds\": 28800, \"timezone_abbreviation\": \"GMT+8\"}', '2026-11-07 14:00:00', '2026-11-07 14:01:17', '2026-11-07 14:01:17'),
(2, NULL, 'Open-Meteo Forecast API', 'https://api.open-meteo.com/v1/forecast', 'Rainy', '27.00', '0.30', '15.40', 'NE', 81, 'Weather monitoring snapshot', 'High rainfall potential. Monitor flood-prone and low-lying puroks. Confirm official warnings through PAGASA before broadcasting.', '{\"daily\": {\"time\": [\"2026-11-07\", \"2026-11-08\", \"2026-11-09\"], \"weather_code\": [80, 53, 53], \"precipitation_sum\": [8.5, 6.2, 2.8], \"temperature_2m_max\": [29.2, 30, 30.7], \"temperature_2m_min\": [24.2, 24.5, 24.3], \"wind_gusts_10m_max\": [41.8, 41.4, 39.2], \"wind_speed_10m_max\": [17.6, 17.1, 17], \"precipitation_probability_max\": [95, 85, 58]}, \"hourly\": {\"time\": [\"2026-11-07T00:00\", \"2026-11-07T01:00\", \"2026-11-07T02:00\", \"2026-11-07T03:00\", \"2026-11-07T04:00\", \"2026-11-07T05:00\", \"2026-11-07T06:00\", \"2026-11-07T07:00\", \"2026-11-07T08:00\", \"2026-11-07T09:00\", \"2026-11-07T10:00\", \"2026-11-07T11:00\", \"2026-11-07T12:00\", \"2026-11-07T13:00\", \"2026-11-07T14:00\", \"2026-11-07T15:00\", \"2026-11-07T16:00\", \"2026-11-07T17:00\", \"2026-11-07T18:00\", \"2026-11-07T19:00\", \"2026-11-07T20:00\", \"2026-11-07T21:00\", \"2026-11-07T22:00\", \"2026-11-07T23:00\", \"2026-11-08T00:00\", \"2026-11-08T01:00\", \"2026-11-08T02:00\", \"2026-11-08T03:00\", \"2026-11-08T04:00\", \"2026-11-08T05:00\", \"2026-11-08T06:00\", \"2026-11-08T07:00\", \"2026-11-08T08:00\", \"2026-11-08T09:00\", \"2026-11-08T10:00\", \"2026-11-08T11:00\", \"2026-11-08T12:00\", \"2026-11-08T13:00\", \"2026-11-08T14:00\", \"2026-11-08T15:00\", \"2026-11-08T16:00\", \"2026-11-08T17:00\", \"2026-11-08T18:00\", \"2026-11-08T19:00\", \"2026-11-08T20:00\", \"2026-11-08T21:00\", \"2026-11-08T22:00\", \"2026-11-08T23:00\", \"2026-11-09T00:00\", \"2026-11-09T01:00\", \"2026-11-09T02:00\", \"2026-11-09T03:00\", \"2026-11-09T04:00\", \"2026-11-09T05:00\", \"2026-11-09T06:00\", \"2026-11-09T07:00\", \"2026-11-09T08:00\", \"2026-11-09T09:00\", \"2026-11-09T10:00\", \"2026-11-09T11:00\", \"2026-11-09T12:00\", \"2026-11-09T13:00\", \"2026-11-09T14:00\", \"2026-11-09T15:00\", \"2026-11-09T16:00\", \"2026-11-09T17:00\", \"2026-11-09T18:00\", \"2026-11-09T19:00\", \"2026-11-09T20:00\", \"2026-11-09T21:00\", \"2026-11-09T22:00\", \"2026-11-09T23:00\"], \"weather_code\": [0, 0, 2, 53, 51, 51, 51, 51, 51, 51, 53, 51, 55, 80, 55, 53, 2, 2, 51, 51, 53, 51, 51, 51, 51, 51, 51, 3, 51, 51, 51, 51, 51, 51, 51, 51, 51, 51, 53, 53, 51, 53, 51, 51, 53, 51, 51, 51, 51, 51, 51, 51, 51, 51, 1, 51, 51, 51, 51, 51, 51, 51, 53, 2, 1, 1, 2, 2, 51, 1, 1, 1], \"precipitation\": [0, 0, 0, 0.6, 0.2, 0.1, 0.1, 0.1, 0.2, 0.4, 0.9, 0.4, 1, 1.5, 1, 0.8, 0, 0, 0.1, 0.2, 0.5, 0.1, 0.2, 0.1, 0.1, 0.2, 0.1, 0, 0.1, 0.2, 0.2, 0.2, 0.3, 0.4, 0.2, 0.3, 0.2, 0.2, 0.7, 0.7, 0.2, 0.7, 0.1, 0.2, 0.6, 0.1, 0.1, 0.1, 0.1, 0.4, 0.2, 0.2, 0.1, 0.1, 0, 0.1, 0.3, 0.1, 0.1, 0.1, 0.1, 0.3, 0.5, 0, 0, 0, 0, 0, 0.1, 0, 0, 0], \"wind_gusts_10m\": [20.9, 20.5, 18.4, 28.8, 25.6, 22.3, 19.8, 25.9, 33.1, 37.1, 38.9, 39.2, 40.7, 41.8, 41.4, 35.6, 27, 27.4, 19.1, 24.1, 24.8, 20.2, 21.6, 21.2, 24.1, 23.8, 18.7, 17.3, 19.4, 20.9, 20.9, 27, 29.5, 34.2, 38.5, 39.6, 38.5, 41.4, 37.4, 36, 32.8, 28.8, 20.5, 20.9, 25.6, 22.7, 24.1, 27, 24.1, 23.8, 27, 23, 24.8, 25.6, 26.3, 31, 35.3, 36.4, 38.5, 39.2, 39.2, 38.5, 37.1, 34.9, 29.2, 28.4, 22, 23, 25.9, 25.6, 27, 25.9], \"wind_speed_10m\": [11.1, 9.9, 13.5, 13.6, 12.1, 10.7, 10.9, 11.8, 13.1, 14.1, 13, 14, 16, 17.6, 15.4, 11.7, 12.1, 9.8, 9.7, 11.7, 9.7, 11.2, 11.6, 9.4, 12.8, 10.3, 9.1, 9.2, 10.4, 11.5, 10.9, 13, 13.7, 14.2, 16.2, 16.4, 17.1, 13.5, 14.6, 15.3, 12.1, 11.1, 8.5, 11.8, 11.9, 12.3, 13, 13.2, 12.1, 12.9, 12.4, 12.2, 13.7, 13.2, 14.5, 17, 13.2, 16.4, 16.5, 16.9, 16.7, 16.1, 15.6, 12.9, 13.1, 11.7, 10.2, 12.9, 13.7, 12.4, 14, 10.4], \"precipitation_probability\": [9, 2, 4, 25, 55, 75, 74, 63, 57, 63, 73, 82, 88, 92, 94, 95, 94, 88, 73, 52, 35, 25, 20, 16, 14, 13, 16, 23, 32, 41, 47, 52, 57, 64, 72, 78, 82, 85, 84, 78, 69, 59, 49, 38, 29, 22, 17, 14, 15, 17, 18, 14, 8, 4, 2, 2, 4, 9, 16, 24, 36, 49, 57, 58, 54, 49, 42, 33, 25, 19, 15, 12]}, \"current\": {\"time\": \"2026-11-07T14:00\", \"interval\": 900, \"weather_code\": 55, \"precipitation\": 0.3, \"temperature_2m\": 27, \"wind_gusts_10m\": 41.4, \"wind_speed_10m\": 15.4, \"wind_direction_10m\": 66, \"apparent_temperature\": 30.5, \"relative_humidity_2m\": 81}, \"latitude\": 10.29877, \"timezone\": \"Asia/Manila\", \"elevation\": 12, \"longitude\": 123.84886, \"daily_units\": {\"time\": \"iso8601\", \"weather_code\": \"wmo code\", \"precipitation_sum\": \"mm\", \"temperature_2m_max\": \"°C\", \"temperature_2m_min\": \"°C\", \"wind_gusts_10m_max\": \"km/h\", \"wind_speed_10m_max\": \"km/h\", \"precipitation_probability_max\": \"%\"}, \"hourly_units\": {\"time\": \"iso8601\", \"weather_code\": \"wmo code\", \"precipitation\": \"mm\", \"wind_gusts_10m\": \"km/h\", \"wind_speed_10m\": \"km/h\", \"precipitation_probability\": \"%\"}, \"current_units\": {\"time\": \"iso8601\", \"interval\": \"seconds\", \"weather_code\": \"wmo code\", \"precipitation\": \"mm\", \"temperature_2m\": \"°C\", \"wind_gusts_10m\": \"km/h\", \"wind_speed_10m\": \"km/h\", \"wind_direction_10m\": \"°\", \"apparent_temperature\": \"°C\", \"relative_humidity_2m\": \"%\"}, \"generationtime_ms\": 0.4447698593139648, \"utc_offset_seconds\": 28800, \"timezone_abbreviation\": \"GMT+8\"}', '2026-11-07 14:00:00', '2026-11-07 14:03:20', '2026-11-07 14:03:20'),
(3, 'EVT-20261107-7701', 'Open-Meteo Forecast API', 'https://api.open-meteo.com/v1/forecast', 'Rainy', '27.00', '0.20', '14.30', 'NE', 81, 'Weather monitoring snapshot', 'High rainfall potential. Monitor flood-prone and low-lying puroks. Confirm official warnings through PAGASA before broadcasting.', '{\"daily\": {\"time\": [\"2026-11-07\", \"2026-11-08\", \"2026-11-09\"], \"weather_code\": [80, 53, 53], \"precipitation_sum\": [8.5, 6.2, 2.8], \"temperature_2m_max\": [29.2, 30, 30.7], \"temperature_2m_min\": [24.2, 24.5, 24.3], \"wind_gusts_10m_max\": [41.8, 41.4, 39.2], \"wind_speed_10m_max\": [17.6, 17.1, 17], \"precipitation_probability_max\": [95, 85, 58]}, \"hourly\": {\"time\": [\"2026-11-07T00:00\", \"2026-11-07T01:00\", \"2026-11-07T02:00\", \"2026-11-07T03:00\", \"2026-11-07T04:00\", \"2026-11-07T05:00\", \"2026-11-07T06:00\", \"2026-11-07T07:00\", \"2026-11-07T08:00\", \"2026-11-07T09:00\", \"2026-11-07T10:00\", \"2026-11-07T11:00\", \"2026-11-07T12:00\", \"2026-11-07T13:00\", \"2026-11-07T14:00\", \"2026-11-07T15:00\", \"2026-11-07T16:00\", \"2026-11-07T17:00\", \"2026-11-07T18:00\", \"2026-11-07T19:00\", \"2026-11-07T20:00\", \"2026-11-07T21:00\", \"2026-11-07T22:00\", \"2026-11-07T23:00\", \"2026-11-08T00:00\", \"2026-11-08T01:00\", \"2026-11-08T02:00\", \"2026-11-08T03:00\", \"2026-11-08T04:00\", \"2026-11-08T05:00\", \"2026-11-08T06:00\", \"2026-11-08T07:00\", \"2026-11-08T08:00\", \"2026-11-08T09:00\", \"2026-11-08T10:00\", \"2026-11-08T11:00\", \"2026-11-08T12:00\", \"2026-11-08T13:00\", \"2026-11-08T14:00\", \"2026-11-08T15:00\", \"2026-11-08T16:00\", \"2026-11-08T17:00\", \"2026-11-08T18:00\", \"2026-11-08T19:00\", \"2026-11-08T20:00\", \"2026-11-08T21:00\", \"2026-11-08T22:00\", \"2026-11-08T23:00\", \"2026-11-09T00:00\", \"2026-11-09T01:00\", \"2026-11-09T02:00\", \"2026-11-09T03:00\", \"2026-11-09T04:00\", \"2026-11-09T05:00\", \"2026-11-09T06:00\", \"2026-11-09T07:00\", \"2026-11-09T08:00\", \"2026-11-09T09:00\", \"2026-11-09T10:00\", \"2026-11-09T11:00\", \"2026-11-09T12:00\", \"2026-11-09T13:00\", \"2026-11-09T14:00\", \"2026-11-09T15:00\", \"2026-11-09T16:00\", \"2026-11-09T17:00\", \"2026-11-09T18:00\", \"2026-11-09T19:00\", \"2026-11-09T20:00\", \"2026-11-09T21:00\", \"2026-11-09T22:00\", \"2026-11-09T23:00\"], \"weather_code\": [0, 0, 2, 53, 51, 51, 51, 51, 51, 51, 53, 51, 55, 80, 55, 53, 2, 2, 51, 51, 53, 51, 51, 51, 51, 51, 51, 3, 51, 51, 51, 51, 51, 51, 51, 51, 51, 51, 53, 53, 51, 53, 51, 51, 53, 51, 51, 51, 51, 51, 51, 51, 51, 51, 1, 51, 51, 51, 51, 51, 51, 51, 53, 2, 1, 1, 2, 2, 51, 1, 1, 1], \"precipitation\": [0, 0, 0, 0.6, 0.2, 0.1, 0.1, 0.1, 0.2, 0.4, 0.9, 0.4, 1, 1.5, 1, 0.8, 0, 0, 0.1, 0.2, 0.5, 0.1, 0.2, 0.1, 0.1, 0.2, 0.1, 0, 0.1, 0.2, 0.2, 0.2, 0.3, 0.4, 0.2, 0.3, 0.2, 0.2, 0.7, 0.7, 0.2, 0.7, 0.1, 0.2, 0.6, 0.1, 0.1, 0.1, 0.1, 0.4, 0.2, 0.2, 0.1, 0.1, 0, 0.1, 0.3, 0.1, 0.1, 0.1, 0.1, 0.3, 0.5, 0, 0, 0, 0, 0, 0.1, 0, 0, 0], \"wind_gusts_10m\": [20.9, 20.5, 18.4, 28.8, 25.6, 22.3, 19.8, 25.9, 33.1, 37.1, 38.9, 39.2, 40.7, 41.8, 41.4, 35.6, 27, 27.4, 19.1, 24.1, 24.8, 20.2, 21.6, 21.2, 24.1, 23.8, 18.7, 17.3, 19.4, 20.9, 20.9, 27, 29.5, 34.2, 38.5, 39.6, 38.5, 41.4, 37.4, 36, 32.8, 28.8, 20.5, 20.9, 25.6, 22.7, 24.1, 27, 24.1, 23.8, 27, 23, 24.8, 25.6, 26.3, 31, 35.3, 36.4, 38.5, 39.2, 39.2, 38.5, 37.1, 34.9, 29.2, 28.4, 22, 23, 25.9, 25.6, 27, 25.9], \"wind_speed_10m\": [11.1, 9.9, 13.5, 13.6, 12.1, 10.7, 10.9, 11.8, 13.1, 14.1, 13, 14, 16, 17.6, 15.4, 11.7, 12.1, 9.8, 9.7, 11.7, 9.7, 11.2, 11.6, 9.4, 12.8, 10.3, 9.1, 9.2, 10.4, 11.5, 10.9, 13, 13.7, 14.2, 16.2, 16.4, 17.1, 13.5, 14.6, 15.3, 12.1, 11.1, 8.5, 11.8, 11.9, 12.3, 13, 13.2, 12.1, 12.9, 12.4, 12.2, 13.7, 13.2, 14.5, 17, 13.2, 16.4, 16.5, 16.9, 16.7, 16.1, 15.6, 12.9, 13.1, 11.7, 10.2, 12.9, 13.7, 12.4, 14, 10.4], \"precipitation_probability\": [9, 2, 4, 25, 55, 75, 74, 63, 57, 63, 73, 82, 88, 92, 94, 95, 94, 88, 73, 52, 35, 25, 20, 16, 14, 13, 16, 23, 32, 41, 47, 52, 57, 64, 72, 78, 82, 85, 84, 78, 69, 59, 49, 38, 29, 22, 17, 14, 15, 17, 18, 14, 8, 4, 2, 2, 4, 9, 16, 24, 36, 49, 57, 58, 54, 49, 42, 33, 25, 19, 15, 12]}, \"current\": {\"time\": \"2026-11-07T14:15\", \"interval\": 900, \"weather_code\": 53, \"precipitation\": 0.2, \"temperature_2m\": 27, \"wind_gusts_10m\": 40.3, \"wind_speed_10m\": 14.3, \"wind_direction_10m\": 62, \"apparent_temperature\": 30.6, \"relative_humidity_2m\": 81}, \"latitude\": 10.29877, \"timezone\": \"Asia/Manila\", \"elevation\": 12, \"longitude\": 123.84886, \"daily_units\": {\"time\": \"iso8601\", \"weather_code\": \"wmo code\", \"precipitation_sum\": \"mm\", \"temperature_2m_max\": \"°C\", \"temperature_2m_min\": \"°C\", \"wind_gusts_10m_max\": \"km/h\", \"wind_speed_10m_max\": \"km/h\", \"precipitation_probability_max\": \"%\"}, \"hourly_units\": {\"time\": \"iso8601\", \"weather_code\": \"wmo code\", \"precipitation\": \"mm\", \"wind_gusts_10m\": \"km/h\", \"wind_speed_10m\": \"km/h\", \"precipitation_probability\": \"%\"}, \"current_units\": {\"time\": \"iso8601\", \"interval\": \"seconds\", \"weather_code\": \"wmo code\", \"precipitation\": \"mm\", \"temperature_2m\": \"°C\", \"wind_gusts_10m\": \"km/h\", \"wind_speed_10m\": \"km/h\", \"wind_direction_10m\": \"°\", \"apparent_temperature\": \"°C\", \"relative_humidity_2m\": \"%\"}, \"generationtime_ms\": 0.4450082778930664, \"utc_offset_seconds\": 28800, \"timezone_abbreviation\": \"GMT+8\"}', '2026-11-07 14:15:00', '2026-11-07 14:28:47', '2026-11-07 14:28:47'),
(4, 'EVT-20261108-9791', 'Open-Meteo Forecast API', 'https://api.open-meteo.com/v1/forecast', 'Cloudy', '26.20', '0.00', '8.40', 'NE', 88, 'Weather monitoring snapshot', 'High rainfall potential. Monitor flood-prone and low-lying puroks. Confirm official warnings through PAGASA before broadcasting.', '{\"daily\": {\"time\": [\"2026-11-08\", \"2026-11-09\", \"2026-11-10\"], \"weather_code\": [53, 53, 80], \"precipitation_sum\": [3.8, 2.6, 6.6], \"temperature_2m_max\": [31.1, 30.9, 30.8], \"temperature_2m_min\": [24.2, 24.6, 24.4], \"wind_gusts_10m_max\": [48.6, 41.4, 41], \"wind_speed_10m_max\": [21.6, 18.3, 17], \"precipitation_probability_max\": [86, 44, 82]}, \"hourly\": {\"time\": [\"2026-11-08T00:00\", \"2026-11-08T01:00\", \"2026-11-08T02:00\", \"2026-11-08T03:00\", \"2026-11-08T04:00\", \"2026-11-08T05:00\", \"2026-11-08T06:00\", \"2026-11-08T07:00\", \"2026-11-08T08:00\", \"2026-11-08T09:00\", \"2026-11-08T10:00\", \"2026-11-08T11:00\", \"2026-11-08T12:00\", \"2026-11-08T13:00\", \"2026-11-08T14:00\", \"2026-11-08T15:00\", \"2026-11-08T16:00\", \"2026-11-08T17:00\", \"2026-11-08T18:00\", \"2026-11-08T19:00\", \"2026-11-08T20:00\", \"2026-11-08T21:00\", \"2026-11-08T22:00\", \"2026-11-08T23:00\", \"2026-11-09T00:00\", \"2026-11-09T01:00\", \"2026-11-09T02:00\", \"2026-11-09T03:00\", \"2026-11-09T04:00\", \"2026-11-09T05:00\", \"2026-11-09T06:00\", \"2026-11-09T07:00\", \"2026-11-09T08:00\", \"2026-11-09T09:00\", \"2026-11-09T10:00\", \"2026-11-09T11:00\", \"2026-11-09T12:00\", \"2026-11-09T13:00\", \"2026-11-09T14:00\", \"2026-11-09T15:00\", \"2026-11-09T16:00\", \"2026-11-09T17:00\", \"2026-11-09T18:00\", \"2026-11-09T19:00\", \"2026-11-09T20:00\", \"2026-11-09T21:00\", \"2026-11-09T22:00\", \"2026-11-09T23:00\", \"2026-11-10T00:00\", \"2026-11-10T01:00\", \"2026-11-10T02:00\", \"2026-11-10T03:00\", \"2026-11-10T04:00\", \"2026-11-10T05:00\", \"2026-11-10T06:00\", \"2026-11-10T07:00\", \"2026-11-10T08:00\", \"2026-11-10T09:00\", \"2026-11-10T10:00\", \"2026-11-10T11:00\", \"2026-11-10T12:00\", \"2026-11-10T13:00\", \"2026-11-10T14:00\", \"2026-11-10T15:00\", \"2026-11-10T16:00\", \"2026-11-10T17:00\", \"2026-11-10T18:00\", \"2026-11-10T19:00\", \"2026-11-10T20:00\", \"2026-11-10T21:00\", \"2026-11-10T22:00\", \"2026-11-10T23:00\"], \"weather_code\": [1, 1, 51, 51, 51, 51, 0, 0, 0, 51, 0, 51, 53, 53, 51, 51, 51, 53, 1, 51, 1, 0, 0, 1, 2, 51, 51, 0, 2, 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 51, 51, 53, 53, 53, 51, 51, 2, 2, 3, 3, 3, 3, 3, 3, 3, 51, 51, 51, 80, 80, 51, 51, 3, 53, 55, 51, 51, 51], \"precipitation\": [0, 0, 0.3, 0.4, 0.3, 0.1, 0, 0, 0, 0.1, 0, 0.2, 0.5, 0.6, 0.1, 0.3, 0.1, 0.6, 0, 0.2, 0, 0, 0, 0, 0, 0.2, 0.1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0.1, 0.1, 0.6, 0.9, 0.6, 0.2, 0.1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0.4, 0.1, 0.1, 1.5, 1.6, 0.3, 0.1, 0, 0.7, 1, 0.2, 0.1, 0.2], \"wind_gusts_10m\": [19.4, 19.4, 25.9, 22, 21.6, 14.4, 19.8, 22, 27.4, 34.9, 36, 39.6, 44.6, 48.6, 42.1, 42.1, 37.1, 34.6, 23, 19.1, 18.7, 16.6, 19.4, 18.7, 18.4, 25.6, 30.2, 30.2, 29.2, 28.1, 24.8, 31.3, 37.8, 40.3, 41, 40.7, 41.4, 41.4, 40.7, 37.1, 33.1, 30.6, 22.7, 23.4, 25.2, 27, 32.4, 24.8, 16.6, 15.1, 16.2, 17.6, 17.6, 14, 12.2, 15.8, 30.6, 41, 40, 40.3, 38.2, 35.6, 37.4, 38.2, 29.9, 20.9, 16.9, 29.2, 28.8, 23.8, 23.4, 24.5], \"wind_speed_10m\": [10.9, 8.6, 11.8, 12, 5.8, 7.7, 11.2, 9.8, 12, 15.3, 15.9, 17.7, 21.6, 15.7, 15.8, 15.4, 14.2, 12.9, 8.4, 10.2, 8.3, 9, 10.1, 8.8, 9.9, 14.3, 16.3, 15.5, 14.9, 13.5, 12.9, 15.3, 17.6, 18.3, 18.2, 17.3, 18.3, 18, 16.4, 14.9, 14.4, 10.8, 12.4, 12.5, 13.3, 14.9, 13.7, 9.2, 7.3, 8.4, 9.1, 9.5, 7.2, 6.4, 6.5, 7.8, 14.4, 17, 13.7, 17, 13.1, 14, 14.9, 11.4, 9.6, 9, 9.4, 14.9, 12.8, 10.8, 12.9, 11.3], \"precipitation_probability\": [0, 5, 14, 28, 44, 51, 39, 19, 10, 25, 51, 71, 79, 81, 82, 85, 86, 82, 66, 44, 27, 19, 16, 14, 13, 14, 14, 12, 10, 8, 7, 7, 8, 10, 12, 16, 23, 32, 39, 42, 44, 43, 40, 36, 31, 26, 21, 18, 19, 22, 24, 21, 17, 14, 12, 11, 14, 22, 32, 43, 52, 61, 69, 76, 81, 82, 75, 62, 51, 41, 33, 27]}, \"current\": {\"time\": \"2026-11-08T18:00\", \"interval\": 900, \"weather_code\": 1, \"precipitation\": 0, \"temperature_2m\": 26.2, \"wind_gusts_10m\": 23, \"wind_speed_10m\": 8.4, \"wind_direction_10m\": 40, \"apparent_temperature\": 31.1, \"relative_humidity_2m\": 88}, \"latitude\": 10.29877, \"timezone\": \"Asia/Manila\", \"elevation\": 12, \"longitude\": 123.84886, \"daily_units\": {\"time\": \"iso8601\", \"weather_code\": \"wmo code\", \"precipitation_sum\": \"mm\", \"temperature_2m_max\": \"°C\", \"temperature_2m_min\": \"°C\", \"wind_gusts_10m_max\": \"km/h\", \"wind_speed_10m_max\": \"km/h\", \"precipitation_probability_max\": \"%\"}, \"hourly_units\": {\"time\": \"iso8601\", \"weather_code\": \"wmo code\", \"precipitation\": \"mm\", \"wind_gusts_10m\": \"km/h\", \"wind_speed_10m\": \"km/h\", \"precipitation_probability\": \"%\"}, \"current_units\": {\"time\": \"iso8601\", \"interval\": \"seconds\", \"weather_code\": \"wmo code\", \"precipitation\": \"mm\", \"temperature_2m\": \"°C\", \"wind_gusts_10m\": \"km/h\", \"wind_speed_10m\": \"km/h\", \"wind_direction_10m\": \"°\", \"apparent_temperature\": \"°C\", \"relative_humidity_2m\": \"%\"}, \"generationtime_ms\": 0.40781497955322266, \"utc_offset_seconds\": 28800, \"timezone_abbreviation\": \"GMT+8\"}', '2026-11-08 18:00:00', '2026-11-08 18:02:57', '2026-11-08 18:02:57'),
(5, 'EVT-20261214-3100', 'Open-Meteo Forecast API', 'https://api.open-meteo.com/v1/forecast', 'Sunny', '27.30', '0.00', '11.10', 'NE', 82, 'Weather monitoring snapshot', 'No severe model trigger detected. Continue official source monitoring. Confirm official warnings through PAGASA before broadcasting.', '{\"daily\": {\"time\": [\"2026-12-14\", \"2026-12-15\", \"2026-12-16\"], \"weather_code\": [51, 51, 51], \"precipitation_sum\": [0.4, 1, 1.2], \"temperature_2m_max\": [31.1, 30.5, 30.4], \"temperature_2m_min\": [25.2, 24.9, 25], \"wind_gusts_10m_max\": [36.4, 40, 43.6], \"wind_speed_10m_max\": [15.9, 17.7, 19.8], \"precipitation_probability_max\": [77, 39, 20]}, \"hourly\": {\"time\": [\"2026-12-14T00:00\", \"2026-12-14T01:00\", \"2026-12-14T02:00\", \"2026-12-14T03:00\", \"2026-12-14T04:00\", \"2026-12-14T05:00\", \"2026-12-14T06:00\", \"2026-12-14T07:00\", \"2026-12-14T08:00\", \"2026-12-14T09:00\", \"2026-12-14T10:00\", \"2026-12-14T11:00\", \"2026-12-14T12:00\", \"2026-12-14T13:00\", \"2026-12-14T14:00\", \"2026-12-14T15:00\", \"2026-12-14T16:00\", \"2026-12-14T17:00\", \"2026-12-14T18:00\", \"2026-12-14T19:00\", \"2026-12-14T20:00\", \"2026-12-14T21:00\", \"2026-12-14T22:00\", \"2026-12-14T23:00\", \"2026-12-15T00:00\", \"2026-12-15T01:00\", \"2026-12-15T02:00\", \"2026-12-15T03:00\", \"2026-12-15T04:00\", \"2026-12-15T05:00\", \"2026-12-15T06:00\", \"2026-12-15T07:00\", \"2026-12-15T08:00\", \"2026-12-15T09:00\", \"2026-12-15T10:00\", \"2026-12-15T11:00\", \"2026-12-15T12:00\", \"2026-12-15T13:00\", \"2026-12-15T14:00\", \"2026-12-15T15:00\", \"2026-12-15T16:00\", \"2026-12-15T17:00\", \"2026-12-15T18:00\", \"2026-12-15T19:00\", \"2026-12-15T20:00\", \"2026-12-15T21:00\", \"2026-12-15T22:00\", \"2026-12-15T23:00\", \"2026-12-16T00:00\", \"2026-12-16T01:00\", \"2026-12-16T02:00\", \"2026-12-16T03:00\", \"2026-12-16T04:00\", \"2026-12-16T05:00\", \"2026-12-16T06:00\", \"2026-12-16T07:00\", \"2026-12-16T08:00\", \"2026-12-16T09:00\", \"2026-12-16T10:00\", \"2026-12-16T11:00\", \"2026-12-16T12:00\", \"2026-12-16T13:00\", \"2026-12-16T14:00\", \"2026-12-16T15:00\", \"2026-12-16T16:00\", \"2026-12-16T17:00\", \"2026-12-16T18:00\", \"2026-12-16T19:00\", \"2026-12-16T20:00\", \"2026-12-16T21:00\", \"2026-12-16T22:00\", \"2026-12-16T23:00\"], \"weather_code\": [0, 0, 51, 0, 1, 1, 45, 51, 51, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 51, 51, 51, 51, 51, 51, 51, 3, 3, 3, 3, 3, 2, 1, 1, 2, 1, 0, 0, 1, 51, 51, 51, 51, 0, 0, 0, 1, 1, 51, 1, 51, 0, 51, 51, 0, 0, 0, 0, 0, 0, 51, 51, 0, 0], \"precipitation\": [0, 0, 0.1, 0, 0, 0, 0, 0.1, 0.2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0.1, 0.1, 0.1, 0.1, 0.1, 0.3, 0.1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0.1, 0.2, 0.2, 0.1, 0, 0, 0, 0, 0, 0.1, 0, 0.1, 0, 0.1, 0.1, 0, 0, 0, 0, 0, 0, 0.2, 0.1, 0, 0], \"wind_gusts_10m\": [24.5, 23.8, 24.5, 19.8, 19.4, 18.7, 16.2, 19.4, 27.7, 30.6, 33.5, 36.4, 36, 36.4, 36.4, 34.9, 32, 30.6, 23.8, 20.9, 20.9, 24.1, 25.2, 25.6, 25.2, 24.8, 24.1, 21.6, 20.2, 19.8, 18.7, 26.3, 33.1, 38.9, 40, 39.6, 39.6, 37.1, 36.7, 36.7, 36.7, 34.2, 25.9, 25.9, 26.3, 25.2, 26.3, 25.9, 26.6, 28.1, 28.4, 27, 24.5, 23, 22.3, 22.3, 31, 36, 39.2, 38.2, 40, 41.8, 43.6, 43.6, 41.8, 37.8, 32, 38.5, 38.2, 34.6, 32, 29.2], \"wind_speed_10m\": [12.9, 12.7, 10.7, 10.4, 10.1, 8.5, 7.4, 9.3, 8.6, 13.5, 14.5, 15.6, 15.6, 15.9, 15.2, 14.2, 14.2, 12.2, 10.3, 11.2, 11.1, 12.8, 13.6, 13.6, 13.3, 12.9, 11.6, 10.3, 10.4, 10.1, 10.1, 12.5, 15.4, 17.7, 17.5, 17.1, 15.9, 15.8, 15.3, 16.6, 15.8, 13.3, 13.5, 14, 13, 13.7, 13.8, 13.7, 14.4, 15.1, 14.4, 13, 12.5, 11.9, 11.3, 11.2, 14.2, 16.1, 16.8, 16.4, 17.6, 18.5, 19.7, 19.3, 17.8, 15.9, 16.6, 19.8, 18, 16.8, 15.2, 14.2], \"precipitation_probability\": [6, 7, 8, 6, 2, 2, 8, 17, 25, 30, 35, 41, 50, 59, 67, 73, 77, 73, 53, 25, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 26, 37, 39, 36, 31, 25, 18, 12, 7, 3, 0, 0, 1, 2, 2, 1, 0, 0, 0, 0, 0, 0, 0, 2, 5, 8, 13, 17, 20, 18, 14, 10, 7, 5, 4, 5, 6, 8]}, \"current\": {\"time\": \"2026-12-14T18:45\", \"interval\": 900, \"weather_code\": 0, \"precipitation\": 0, \"temperature_2m\": 27.3, \"wind_gusts_10m\": 21.2, \"wind_speed_10m\": 11.1, \"wind_direction_10m\": 39, \"apparent_temperature\": 31.8, \"relative_humidity_2m\": 82}, \"latitude\": 10.29877, \"timezone\": \"Asia/Manila\", \"elevation\": 12, \"longitude\": 123.84886, \"daily_units\": {\"time\": \"iso8601\", \"weather_code\": \"wmo code\", \"precipitation_sum\": \"mm\", \"temperature_2m_max\": \"°C\", \"temperature_2m_min\": \"°C\", \"wind_gusts_10m_max\": \"km/h\", \"wind_speed_10m_max\": \"km/h\", \"precipitation_probability_max\": \"%\"}, \"hourly_units\": {\"time\": \"iso8601\", \"weather_code\": \"wmo code\", \"precipitation\": \"mm\", \"wind_gusts_10m\": \"km/h\", \"wind_speed_10m\": \"km/h\", \"precipitation_probability\": \"%\"}, \"current_units\": {\"time\": \"iso8601\", \"interval\": \"seconds\", \"weather_code\": \"wmo code\", \"precipitation\": \"mm\", \"temperature_2m\": \"°C\", \"wind_gusts_10m\": \"km/h\", \"wind_speed_10m\": \"km/h\", \"wind_direction_10m\": \"°\", \"apparent_temperature\": \"°C\", \"relative_humidity_2m\": \"%\"}, \"generationtime_ms\": 0.3730058670043946, \"utc_offset_seconds\": 28800, \"timezone_abbreviation\": \"GMT+8\"}', '2026-12-14 18:45:00', '2026-12-14 18:53:00', '2026-12-14 18:53:00');

-- ----------------------------------------------------------------------------
-- Table structure for `web_push_deliveries`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `web_push_deliveries`;
CREATE TABLE `web_push_deliveries` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `subscription_id` bigint unsigned NOT NULL,
  `notice_hash` varchar(64) NOT NULL,
  `created_at` timestamp NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `web_push_deliveries_subscription_id_notice_hash_unique` (`subscription_id`,`notice_hash`),
  CONSTRAINT `fk_web_push_deliveries_sub` FOREIGN KEY (`subscription_id`) REFERENCES `web_push_subscriptions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `web_push_subscriptions`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `web_push_subscriptions`;
CREATE TABLE `web_push_subscriptions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` varchar(255) NOT NULL,
  `token_id` bigint unsigned DEFAULT NULL,
  `endpoint_hash` varchar(64) NOT NULL,
  `subscription` text NOT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `push_after` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `web_push_subscriptions_endpoint_hash_unique` (`endpoint_hash`),
  KEY `web_push_subscriptions_user_id_index` (`user_id`),
  KEY `web_push_subscriptions_token_id_index` (`token_id`),
  CONSTRAINT `fk_web_push_subs_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `resq_e20d31d8baa70e39_fk` FOREIGN KEY (`token_id`) REFERENCES `personal_access_tokens` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table structure for `zipcodes`
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS `zipcodes`;
CREATE TABLE `zipcodes` (
  `zipcode_id` int NOT NULL,
  `zipcode` varchar(10) DEFAULT NULL,
  `city_id` int NOT NULL,
  PRIMARY KEY (`zipcode_id`),
  KEY `idx_zipcodes_city` (`city_id`),
  CONSTRAINT `fk_zipcodes_city` FOREIGN KEY (`city_id`) REFERENCES `cities` (`city_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Skipped invalid legacy view `v_household_status_board`: SQLSTATE[HY000]: General error: 1356 View 'shared_db.v_household_status_board' references invalid table(s) or column(s) or function(s) or definer/invoker of view lack rights to use them

-- ----------------------------------------------------------------------------
-- View structure for `v_member_status_monitor`
-- ----------------------------------------------------------------------------
DROP VIEW IF EXISTS `v_member_status_monitor`;
CREATE OR REPLACE VIEW `v_member_status_monitor` AS select `mds`.`member_status_id` AS `member_status_id`,`mds`.`disaster_id` AS `disaster_id`,`de`.`name` AS `event_name`,`de`.`started_at` AS `event_started_at`,`de`.`ended_at` AS `event_ended_at`,(`de`.`ended_at` is null) AS `event_is_active`,`h`.`household_id` AS `household_id`,`h`.`household_id` AS `household_code`,`h`.`household_id` AS `household_number`,`h`.`household_name` AS `household_name`,`h`.`contact_number` AS `household_contact`,`hm`.`member_id` AS `member_id`,trim(concat_ws(' ',`hm`.`first_name`,`hm`.`middle_name`,`hm`.`last_name`)) AS `member_name`,timestampdiff(YEAR,`hm`.`birth_date`,curdate()) AS `age`,`g`.`gender_label` AS `gender`,`r`.`relationship_label` AS `relationship_label`,`hm`.`is_household_head` AS `is_household_head`,`hm`.`is_pwd` AS `is_pwd`,`hm`.`is_senior` AS `is_senior`,`hm`.`is_pregnant` AS `is_pregnant`,`u`.`user_id` AS `account_user_id`,`u`.`username` AS `account_username`,`u`.`email` AS `account_email`,(`u`.`user_id` is not null) AS `has_account`,`mds`.`status_id` AS `status_id`,`ms`.`status_key` AS `status_key`,`ms`.`status_label` AS `status_label`,`ms`.`color_hex` AS `status_color`,`mds`.`severity_rank` AS `severity_rank`,`mds`.`needs_rescue` AS `needs_rescue`,`mds`.`priority_level` AS `priority_level`,`prev`.`status_label` AS `previous_status_label`,`mds`.`report_source` AS `report_source`,`mds`.`reported_by_user_id` AS `reported_by_user_id`,`mds`.`reported_by_member_id` AS `reported_by_member_id`,trim(concat_ws(' ',`rep`.`first_name`,`rep`.`last_name`)) AS `reported_by_name`,`mds`.`latitude` AS `latitude`,`mds`.`longitude` AS `longitude`,`mds`.`location_label` AS `location_label`,`mds`.`location_accuracy_m` AS `location_accuracy_m`,`mds`.`battery_level` AS `battery_level`,`mds`.`signal_strength` AS `signal_strength`,`mds`.`evacuation_center_id` AS `evacuation_center_id`,`mds`.`notes` AS `notes`,`mds`.`is_verified` AS `is_verified`,`mds`.`verified_at` AS `verified_at`,`mds`.`reported_at` AS `reported_at`,`mds`.`updated_at` AS `updated_at`,timestampdiff(MINUTE,`mds`.`reported_at`,now()) AS `minutes_since_report` from (((((((((`member_disaster_statuses` `mds` join `household_members` `hm` on((`hm`.`member_id` = `mds`.`member_id`))) join `households` `h` on((`h`.`household_id` = `mds`.`household_id`))) join `member_statuses` `ms` on((`ms`.`status_id` = `mds`.`status_id`))) join `disaster_events` `de` on((`de`.`event_id` = `mds`.`disaster_id`))) left join `member_statuses` `prev` on((`prev`.`status_id` = `mds`.`previous_status_id`))) left join `relationships` `r` on((`r`.`relationship_id` = `hm`.`relationship_id`))) left join `genders` `g` on((`g`.`gender_id` = `hm`.`gender_id`))) left join `users` `u` on(((`u`.`member_id` = `hm`.`member_id`) and (`u`.`deleted_at` is null)))) left join `household_members` `rep` on((`rep`.`member_id` = `mds`.`reported_by_member_id`))) where ((`hm`.`deleted_at` is null) and (`h`.`deleted_at` is null));

SET UNIQUE_CHECKS = 1;
SET FOREIGN_KEY_CHECKS = 1;
