-- ========================================================
-- DATABASE SCHEMA DUMP FOR: klint
-- Generated: 2026-09-15 13:26:24
-- Total Tables: 86
-- ========================================================

SET FOREIGN_KEY_CHECKS=0;

-- --------------------------------------------------------
-- Table structure for table `accommodation_types`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `accommodation_types`;
CREATE TABLE `accommodation_types` (
  `type_id` int NOT NULL,
  `type_key` varchar(50) DEFAULT NULL,
  `type_label` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `accommodation_units`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `accommodation_units`;
CREATE TABLE `accommodation_units` (
  `unit_id` int NOT NULL AUTO_INCREMENT,
  `center_id` varchar(255) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `type_id` int DEFAULT NULL,
  `max_capacity` int DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`unit_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `addresses`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `addresses`;
CREATE TABLE `addresses` (
  `address_id` int NOT NULL,
  `street_address` int DEFAULT NULL,
  `street` varchar(255) DEFAULT NULL,
  `barangay_id` int DEFAULT NULL,
  `barangay_name` varchar(255) DEFAULT NULL,
  `sitio_id` int DEFAULT NULL,
  `purok_sitio` varchar(255) DEFAULT NULL,
  `house_number` varchar(255) DEFAULT NULL,
  `purok_id` int DEFAULT NULL,
  `zipcode_id` int DEFAULT NULL,
  `zip_code` varchar(50) DEFAULT NULL,
  `full_address` varchar(500) DEFAULT NULL,
  `created_at` timestamp NOT NULL,
  `updated_at` timestamp DEFAULT NULL,
  `deleted_at` timestamp DEFAULT NULL,
  PRIMARY KEY (`address_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `affected_areas`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `affected_areas`;
CREATE TABLE `affected_areas` (
  `affected_area_id` int NOT NULL,
  `disaster_id` varchar(255) DEFAULT NULL,
  `confirmed_by_admin_id` varchar(255) DEFAULT NULL,
  `severity_id` int DEFAULT NULL,
  `purok_id` int DEFAULT NULL,
  `sitio_id` int DEFAULT NULL,
  `barangay_id` int DEFAULT NULL,
  `confirmed_by_hq` tinyint(1) DEFAULT NULL,
  `confirmed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `analytics`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `analytics`;
CREATE TABLE `analytics` (
  `analytic_id` varchar(255) NOT NULL,
  `evacuation_event_id` varchar(255) DEFAULT NULL,
  `evacuation_center_id` varchar(255) DEFAULT NULL,
  `barangay_id` int unsigned DEFAULT NULL,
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
  `children_count` int DEFAULT NULL,
  `adult_count` int DEFAULT NULL,
  `elderly_count` int DEFAULT NULL,
  `pwd_count` int DEFAULT NULL,
  `pregnant_count` int DEFAULT NULL,
  `male_count` int DEFAULT NULL,
  `female_count` int DEFAULT NULL,
  `recorded_at` datetime DEFAULT NULL,
  `created_at` timestamp DEFAULT NULL,
  `updated_at` timestamp DEFAULT NULL,
  PRIMARY KEY (`analytic_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `analytics_job_logs`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `analytics_job_logs`;
CREATE TABLE `analytics_job_logs` (
  `job_id` int NOT NULL,
  `status_id` int NOT NULL,
  `started_at` datetime DEFAULT NULL,
  `finished_at` datetime DEFAULT NULL,
  `message` text DEFAULT NULL,
  PRIMARY KEY (`job_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `analytics_job_status`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `analytics_job_status`;
CREATE TABLE `analytics_job_status` (
  `status_id` int NOT NULL,
  `status_key` varchar(50) DEFAULT NULL,
  `status_label` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `audit_logs`
-- --------------------------------------------------------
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
  PRIMARY KEY (`audit_log_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `barangays`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `barangays`;
CREATE TABLE `barangays` (
  `barangay_id` int NOT NULL,
  `barangay_code` varchar(20) DEFAULT NULL,
  `barangay_name` varchar(100) DEFAULT NULL,
  `city_id` int NOT NULL,
  PRIMARY KEY (`barangay_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `cache`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `cache`;
CREATE TABLE `cache` (
  `key` varchar(255) DEFAULT NULL,
  `value` mediumtext NOT NULL,
  `expiration` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `cache_locks`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE `cache_locks` (
  `key` varchar(255) DEFAULT NULL,
  `owner` varchar(255) DEFAULT NULL,
  `expiration` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `center_issue_categories`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `center_issue_categories`;
CREATE TABLE `center_issue_categories` (
  `category_id` int NOT NULL,
  `category_key` varchar(50) DEFAULT NULL,
  `category_label` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `center_issue_report_statuses`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `center_issue_report_statuses`;
CREATE TABLE `center_issue_report_statuses` (
  `status_id` int NOT NULL,
  `status_key` varchar(50) DEFAULT NULL,
  `status_label` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`status_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `center_issue_reports`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `center_issue_reports`;
CREATE TABLE `center_issue_reports` (
  `report_id` varchar(255) NOT NULL,
  `evacuation_center_id` varchar(255) DEFAULT NULL,
  `reported_by` varchar(255) DEFAULT NULL,
  `handled_by` varchar(255) DEFAULT NULL,
  `category_id` int NOT NULL,
  `title` varchar(150) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `severity_id` int DEFAULT NULL,
  `status_id` int DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `attachment_path` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`report_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `cities`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `cities`;
CREATE TABLE `cities` (
  `city_id` int NOT NULL,
  `city_code` varchar(20) DEFAULT NULL,
  `city_name` varchar(100) DEFAULT NULL,
  `province_id` int NOT NULL,
  PRIMARY KEY (`city_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `civil_statuses`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `civil_statuses`;
CREATE TABLE `civil_statuses` (
  `status_id` int NOT NULL AUTO_INCREMENT,
  `status_key` varchar(20) DEFAULT NULL,
  `status_label` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`status_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `csv_uploads`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `csv_uploads`;
CREATE TABLE `csv_uploads` (
  `id` bigint NOT NULL,
  `data_source_id` bigint NOT NULL,
  `file_name` varchar(255) DEFAULT NULL,
  `total_records` int DEFAULT NULL,
  `successful_records` int DEFAULT NULL,
  `failed_records` int DEFAULT NULL,
  `created_at` timestamp DEFAULT NULL,
  `updated_at` timestamp DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `data_sources`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `data_sources`;
CREATE TABLE `data_sources` (
  `id` bigint NOT NULL,
  `type` varchar(20) DEFAULT NULL,
  `uploaded_by` varchar(255) DEFAULT NULL,
  `created_at` timestamp DEFAULT NULL,
  `updated_at` timestamp DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `device_tokens`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `device_tokens`;
CREATE TABLE `device_tokens` (
  `id` bigint NOT NULL,
  `device_uuid` varchar(150) DEFAULT NULL,
  `household_id` varchar(255) DEFAULT NULL,
  `member_id` varchar(255) DEFAULT NULL,
  `device_name` varchar(100) DEFAULT NULL,
  `platform` varchar(30) DEFAULT NULL,
  `app_role` varchar(30) DEFAULT NULL,
  `push_provider` varchar(50) DEFAULT NULL,
  `player_id` varchar(255) DEFAULT NULL,
  `expo_push_token` varchar(255) DEFAULT NULL,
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
  `created_at` timestamp DEFAULT NULL,
  `updated_at` timestamp DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `device_tracking_logs`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `device_tracking_logs`;
CREATE TABLE `device_tracking_logs` (
  `tracking_id` int NOT NULL,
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
  `logged_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `disaster_broadcasts`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `disaster_broadcasts`;
CREATE TABLE `disaster_broadcasts` (
  `broadcast_id` int NOT NULL,
  `broadcast_title` varchar(150) DEFAULT NULL,
  `disaster_id` varchar(255) DEFAULT NULL,
  `sent_by_admin_id` varchar(255) DEFAULT NULL,
  `severity_id` int DEFAULT NULL,
  `scope_type` varchar(50) DEFAULT NULL,
  `target_purok_id` int DEFAULT NULL,
  `target_area_id` int DEFAULT NULL,
  `message` text DEFAULT NULL,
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
  `push_status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `disaster_event_types`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `disaster_event_types`;
CREATE TABLE `disaster_event_types` (
  `event_type_id` int NOT NULL,
  `event_id` varchar(255) DEFAULT NULL,
  `type_id` int NOT NULL,
  PRIMARY KEY (`event_type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `disaster_events`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `disaster_events`;
CREATE TABLE `disaster_events` (
  `event_id` varchar(255) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `type_id` int NOT NULL,
  `severity_level_id` int DEFAULT NULL,
  `started_at` datetime DEFAULT NULL,
  `ended_at` datetime DEFAULT NULL,
  `created_at` timestamp DEFAULT NULL,
  `updated_at` timestamp DEFAULT NULL,
  `deleted_at` timestamp DEFAULT NULL,
  PRIMARY KEY (`event_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `disaster_types`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `disaster_types`;
CREATE TABLE `disaster_types` (
  `type_id` int NOT NULL,
  `type_code` varchar(20) DEFAULT NULL,
  `type_name` varchar(100) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT NULL,
  `created_at` timestamp DEFAULT NULL,
  `updated_at` timestamp DEFAULT NULL,
  `deleted_at` timestamp DEFAULT NULL,
  PRIMARY KEY (`type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `education_levels`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `education_levels`;
CREATE TABLE `education_levels` (
  `education_level_id` int NOT NULL,
  `education_level_key` varchar(20) DEFAULT NULL,
  `education_level_label` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `evacuated_members`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `evacuated_members`;
CREATE TABLE `evacuated_members` (
  `evacuated_member_id` int NOT NULL AUTO_INCREMENT,
  `evacuation_id` int NOT NULL,
  `member_id` varchar(255) DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  PRIMARY KEY (`evacuated_member_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `evacuation_centers`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `evacuation_centers`;
CREATE TABLE `evacuation_centers` (
  `evacuation_center_id` varchar(255) NOT NULL,
  `current_event_id` varchar(255) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `center_type` varchar(80) DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `capacity` int DEFAULT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'active',
  `current_occupancy` int DEFAULT NULL,
  `contact_person` varchar(150) DEFAULT NULL,
  `contact_number` varchar(30) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `osm_address` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`evacuation_center_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `evacuation_records`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `evacuation_records`;
CREATE TABLE `evacuation_records` (
  `evacuation_id` int NOT NULL AUTO_INCREMENT,
  `event_id` varchar(255) DEFAULT NULL,
  `household_id` varchar(255) DEFAULT NULL,
  `center_id` varchar(255) DEFAULT NULL,
  `household_status_id` int DEFAULT NULL,
  `evacuated_count` int DEFAULT NULL,
  `method` enum('qr','manual') DEFAULT NULL,
  `verified_by` varchar(255) DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`evacuation_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `event_center_history`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `event_center_history`;
CREATE TABLE `event_center_history` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `event_id` varchar(255) NOT NULL,
  `evacuation_center_id` varchar(50) NOT NULL,
  `created_at` timestamp DEFAULT NULL,
  `updated_at` timestamp DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `failed_jobs`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) DEFAULT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `field_report_categories`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `field_report_categories`;
CREATE TABLE `field_report_categories` (
  `category_id` int NOT NULL,
  `category_key` varchar(50) DEFAULT NULL,
  `category_label` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `genders`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `genders`;
CREATE TABLE `genders` (
  `gender_id` int NOT NULL AUTO_INCREMENT,
  `gender_key` varchar(20) DEFAULT NULL,
  `gender_label` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`gender_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `geotagged_locations`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `geotagged_locations`;
CREATE TABLE `geotagged_locations` (
  `location_id` int NOT NULL,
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
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `household_disasters`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `household_disasters`;
CREATE TABLE `household_disasters` (
  `household_disaster_id` int NOT NULL,
  `household_id` varchar(255) DEFAULT NULL,
  `disaster_id` varchar(255) DEFAULT NULL,
  `initial_status_id` int DEFAULT NULL,
  `current_status_id` int DEFAULT NULL,
  `last_status_source` varchar(50) DEFAULT NULL,
  `last_status_notes` text DEFAULT NULL,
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
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `household_members`
-- --------------------------------------------------------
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
  `civil_status_id` int DEFAULT NULL,
  `occupation` int DEFAULT NULL,
  `education_level_id` int DEFAULT NULL,
  `is_graduate` tinyint(1) DEFAULT NULL,
  `deleted_at` timestamp DEFAULT NULL,
  `is_pwd` tinyint(1) NOT NULL DEFAULT '0',
  `is_pregnant` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp DEFAULT NULL,
  `updated_at` timestamp DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `sex` varchar(1) DEFAULT NULL,
  `gender` varchar(20) DEFAULT NULL,
  `age` int unsigned DEFAULT NULL,
  `relation` varchar(50) DEFAULT NULL,
  `civil_status` varchar(50) DEFAULT NULL,
  `education_level` varchar(100) DEFAULT NULL,
  `special_needs` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`member_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `household_status_logs`
-- --------------------------------------------------------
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
  `notes` text DEFAULT NULL,
  `submitted_at` datetime DEFAULT NULL,
  `reviewed_by_user_id` varchar(255) DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`status_log_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `household_statuses`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `household_statuses`;
CREATE TABLE `household_statuses` (
  `status_id` int NOT NULL,
  `status_key` varchar(50) DEFAULT NULL,
  `status_label` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`status_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `households`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `households`;
CREATE TABLE `households` (
  `household_id` varchar(255) NOT NULL,
  `household_code` varchar(255) DEFAULT NULL,
  `household_number` varchar(255) DEFAULT NULL,
  `household_name` varchar(100) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `member_count` int unsigned NOT NULL DEFAULT '0',
  `created_by` varchar(255) DEFAULT NULL,
  `address_id` int DEFAULT NULL,
  `contact_number` varchar(50) DEFAULT NULL,
  `emergency_contact` varchar(50) DEFAULT NULL,
  `created_at` timestamp DEFAULT NULL,
  `updated_at` timestamp DEFAULT NULL,
  `deleted_at` timestamp DEFAULT NULL,
  PRIMARY KEY (`household_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `hq_field_reports`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `hq_field_reports`;
CREATE TABLE `hq_field_reports` (
  `hq_report_id` int NOT NULL,
  `disaster_id` varchar(255) DEFAULT NULL,
  `household_id` varchar(255) DEFAULT NULL,
  `source` varchar(20) DEFAULT NULL,
  `linked_report_id` int NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `import_logs`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `import_logs`;
CREATE TABLE `import_logs` (
  `id` bigint NOT NULL,
  `data_source_id` bigint NOT NULL,
  `row_num` int DEFAULT NULL,
  `row_number` int unsigned DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  `error_message` text DEFAULT NULL,
  `created_at` timestamp DEFAULT NULL,
  `updated_at` timestamp DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `incident_archives`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `incident_archives`;
CREATE TABLE `incident_archives` (
  `archive_id` int NOT NULL,
  `archive_type` varchar(50) DEFAULT NULL,
  `disaster_id` varchar(255) DEFAULT NULL,
  `reference_table` varchar(80) DEFAULT NULL,
  `reference_id` varchar(255) DEFAULT NULL,
  `archived_by_admin_id` varchar(255) DEFAULT NULL,
  `archive_note` text DEFAULT NULL,
  `archived_at` datetime NOT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `inquiries`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `inquiries`;
CREATE TABLE `inquiries` (
  `id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(150) NOT NULL,
  `organization` varchar(150) NOT NULL,
  `email` varchar(255) NOT NULL,
  `message` varchar(100) NOT NULL,
  `created_at` timestamp DEFAULT NULL DEFAULT 'CURRENT_TIMESTAMP' DEFAULT_GENERATED,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `job_batches`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `job_batches`;
CREATE TABLE `job_batches` (
  `id` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `jobs`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `jobs`;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) DEFAULT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `landing_inquiries`
-- --------------------------------------------------------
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
  `responded_at` timestamp DEFAULT NULL,
  `handled_by_user_id` varchar(80) DEFAULT NULL,
  `created_at` timestamp DEFAULT NULL,
  `updated_at` timestamp DEFAULT NULL,
  PRIMARY KEY (`inquiry_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `map_tile_metadata`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `map_tile_metadata`;
CREATE TABLE `map_tile_metadata` (
  `tile_id` int NOT NULL,
  `zoom_level` int NOT NULL,
  `tile_x` int NOT NULL,
  `tile_y` int NOT NULL,
  `tile_url` varchar(500) DEFAULT NULL,
  `cached_at` datetime NOT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `member_vulnerable_groups`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `member_vulnerable_groups`;
CREATE TABLE `member_vulnerable_groups` (
  `id` int NOT NULL AUTO_INCREMENT,
  `member_id` varchar(255) DEFAULT NULL,
  `vulnerable_group_id` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `migrations`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `migrations`;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) DEFAULT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `notification_channels`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `notification_channels`;
CREATE TABLE `notification_channels` (
  `channel_id` int NOT NULL,
  `channel_key` varchar(50) DEFAULT NULL,
  `channel_label` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`channel_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `notification_logs`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `notification_logs`;
CREATE TABLE `notification_logs` (
  `log_id` int NOT NULL AUTO_INCREMENT,
  `notification_id` int NOT NULL,
  `household_id` varchar(255) DEFAULT NULL,
  `channel_id` int NOT NULL,
  `status_id` int NOT NULL,
  `sent_at` datetime DEFAULT NULL,
  `retry_count` int DEFAULT NULL,
  `external_message_id` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`log_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `notification_recipients`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `notification_recipients`;
CREATE TABLE `notification_recipients` (
  `id` int NOT NULL AUTO_INCREMENT,
  `notification_id` int NOT NULL,
  `household_id` varchar(255) DEFAULT NULL,
  `read_at` datetime DEFAULT NULL,
  `acknowledged_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `notification_statuses`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `notification_statuses`;
CREATE TABLE `notification_statuses` (
  `status_id` int NOT NULL,
  `status_key` varchar(50) DEFAULT NULL,
  `status_label` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`status_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `notifications`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `notifications`;
CREATE TABLE `notifications` (
  `notif_id` int NOT NULL AUTO_INCREMENT,
  `message` text DEFAULT NULL,
  `sent_by` varchar(255) DEFAULT NULL,
  `evacuation_event_id` varchar(255) DEFAULT NULL,
  `evacuation_center_id` varchar(255) DEFAULT NULL,
  `urgency_level_id` int DEFAULT NULL,
  `scheduled_at` datetime DEFAULT NULL,
  `is_recurring` tinyint(1) DEFAULT NULL,
  `recurrence_type_id` int DEFAULT NULL,
  `recurrence_end_at` datetime DEFAULT NULL,
  `last_sent_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `channel` varchar(50) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `target_filter` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`notif_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `occupations`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `occupations`;
CREATE TABLE `occupations` (
  `occuaption_id` int NOT NULL,
  `occupation_name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `password_reset_tokens`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `personal_access_tokens`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `personal_access_tokens`;
CREATE TABLE `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_id` varchar(255) DEFAULT NULL,
  `tokenable_type` varchar(255) DEFAULT NULL,
  `name` text NOT NULL,
  `token` varchar(64) DEFAULT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp DEFAULT NULL,
  `expires_at` timestamp DEFAULT NULL,
  `created_at` timestamp DEFAULT NULL,
  `updated_at` timestamp DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `provinces`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `provinces`;
CREATE TABLE `provinces` (
  `province_id` int NOT NULL,
  `province_code` varchar(20) DEFAULT NULL,
  `province_name` varchar(100) DEFAULT NULL,
  `region_id` int NOT NULL,
  PRIMARY KEY (`province_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `puroks`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `puroks`;
CREATE TABLE `puroks` (
  `purok_id` int NOT NULL,
  `purok_name` varchar(100) DEFAULT NULL,
  `sitio_id` int NOT NULL,
  PRIMARY KEY (`purok_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `recurrence_types`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `recurrence_types`;
CREATE TABLE `recurrence_types` (
  `type_id` int NOT NULL AUTO_INCREMENT,
  `type_key` varchar(50) DEFAULT NULL,
  `type_label` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `regions`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `regions`;
CREATE TABLE `regions` (
  `region_id` int NOT NULL,
  `region_code` varchar(20) DEFAULT NULL,
  `region_name` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`region_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `relationships`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `relationships`;
CREATE TABLE `relationships` (
  `relationship_id` int NOT NULL AUTO_INCREMENT,
  `relationship_key` varchar(50) DEFAULT NULL,
  `relationship_label` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`relationship_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `request_validations`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `request_validations`;
CREATE TABLE `request_validations` (
  `validation_id` int NOT NULL AUTO_INCREMENT,
  `request_id` varchar(255) NOT NULL,
  `validation_status` varchar(30) NOT NULL,
  `validator_user_id` varchar(255) DEFAULT NULL,
  `validation_notes` text DEFAULT NULL,
  `missing_information` text DEFAULT NULL,
  `duplicate_request_id` varchar(255) DEFAULT NULL,
  `validated_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`validation_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `rescue_teams`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `rescue_teams`;
CREATE TABLE `rescue_teams` (
  `team_id` int NOT NULL,
  `team_code` varchar(50) DEFAULT NULL,
  `team_name` varchar(100) DEFAULT NULL,
  `team_type` varchar(80) DEFAULT NULL,
  `assigned_purok_id` int DEFAULT NULL,
  `leader_responder_id` int DEFAULT NULL,
  `duty_status` varchar(30) NOT NULL DEFAULT 'standby',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `resource_request_status`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `resource_request_status`;
CREATE TABLE `resource_request_status` (
  `status_id` int NOT NULL,
  `status_key` varchar(50) DEFAULT NULL,
  `status_label` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`status_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `resource_requests`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `resource_requests`;
CREATE TABLE `resource_requests` (
  `request_id` varchar(255) NOT NULL,
  `request_source` varchar(80) DEFAULT NULL,
  `source_reference` varchar(120) DEFAULT NULL,
  `request_category` varchar(50) DEFAULT NULL,
  `evacuation_center_id` varchar(255) DEFAULT NULL,
  `requested_by` varchar(255) DEFAULT NULL,
  `handled_by` varchar(255) DEFAULT NULL,
  `resource_type` varchar(100) DEFAULT NULL,
  `item_name` varchar(150) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `unit` varchar(50) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `urgency_id` int DEFAULT NULL,
  `status_id` int DEFAULT NULL,
  `validation_status` varchar(30) NOT NULL DEFAULT 'needs_validation',
  `validation_notes` text DEFAULT NULL,
  `validated_by_user_id` varchar(255) DEFAULT NULL,
  `validated_at` datetime DEFAULT NULL,
  `released_for_tracking_at` datetime DEFAULT NULL,
  `tracking_reference` varchar(120) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`request_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `responder_assignments`
-- --------------------------------------------------------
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
  `route_notes` text DEFAULT NULL,
  `priority_level` varchar(30) DEFAULT NULL,
  `dispatch_notes` text DEFAULT NULL,
  `created_by_admin_id` varchar(255) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `assigned_at` datetime NOT NULL,
  `accepted_at` datetime DEFAULT NULL,
  `en_route_at` datetime DEFAULT NULL,
  `arrived_at` datetime DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `outcome_notes` text DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `responder_check_ins`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `responder_check_ins`;
CREATE TABLE `responder_check_ins` (
  `check_in_id` int NOT NULL,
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
  `notes` text DEFAULT NULL,
  `checked_in_at` datetime NOT NULL,
  `checked_out_at` datetime DEFAULT NULL,
  `verified_by` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `responder_communication_logs`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `responder_communication_logs`;
CREATE TABLE `responder_communication_logs` (
  `communication_id` int NOT NULL,
  `responder_id` int NOT NULL,
  `team_id` int DEFAULT NULL,
  `team_name` varchar(100) DEFAULT NULL,
  `disaster_id` varchar(255) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `timestamp` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `responder_field_report_details`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `responder_field_report_details`;
CREATE TABLE `responder_field_report_details` (
  `detail_id` int NOT NULL,
  `report_id` int NOT NULL,
  `category_id` int NOT NULL,
  `value` int DEFAULT NULL,
  `notes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `responder_field_reports`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `responder_field_reports`;
CREATE TABLE `responder_field_reports` (
  `report_id` int NOT NULL,
  `responder_id` int NOT NULL,
  `disaster_id` varchar(255) DEFAULT NULL,
  `household_id` varchar(255) DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `responder_location_logs`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `responder_location_logs`;
CREATE TABLE `responder_location_logs` (
  `log_id` int NOT NULL,
  `responder_id` int NOT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `battery_level` int DEFAULT NULL,
  `signal_strength` int DEFAULT NULL,
  `logged_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `responder_routes`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `responder_routes`;
CREATE TABLE `responder_routes` (
  `route_id` int NOT NULL,
  `assignment_id` int NOT NULL,
  `route_name` varchar(150) DEFAULT NULL,
  `route_status` varchar(30) NOT NULL DEFAULT 'planned',
  `start_latitude` decimal(10,7) DEFAULT NULL,
  `start_longitude` decimal(10,7) DEFAULT NULL,
  `end_latitude` decimal(10,7) DEFAULT NULL,
  `end_longitude` decimal(10,7) DEFAULT NULL,
  `estimated_distance_km` decimal(8,2) DEFAULT NULL,
  `estimated_duration_min` int DEFAULT NULL,
  `route_polyline` mediumtext DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `responders`
-- --------------------------------------------------------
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
  `address` text DEFAULT NULL,
  `skills` text DEFAULT NULL,
  `training_notes` text DEFAULT NULL,
  `certification_reference` varchar(150) DEFAULT NULL,
  `equipment_notes` text DEFAULT NULL,
  `is_validated` tinyint(1) DEFAULT NULL,
  `is_deployed` tinyint(1) DEFAULT NULL,
  `duty_status` varchar(30) NOT NULL DEFAULT 'off_duty',
  `last_active_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `roles`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `roles`;
CREATE TABLE `roles` (
  `role_id` int NOT NULL,
  `role_key` varchar(50) DEFAULT NULL,
  `role_name` varchar(100) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `route_coordinates`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `route_coordinates`;
CREATE TABLE `route_coordinates` (
  `coordinate_id` int NOT NULL,
  `route_id` int NOT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `sequence_order` int NOT NULL,
  `recorded_at` datetime DEFAULT NULL,
  `accuracy_m` decimal(8,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `sessions`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `sessions`;
CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` varchar(255) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `severity_levels`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `severity_levels`;
CREATE TABLE `severity_levels` (
  `severity_id` int NOT NULL,
  `severity_key` varchar(50) DEFAULT NULL,
  `severity_label` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`severity_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `sitios`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `sitios`;
CREATE TABLE `sitios` (
  `sitio_id` int NOT NULL,
  `sitio_name` varchar(100) DEFAULT NULL,
  `barangay_id` int NOT NULL,
  PRIMARY KEY (`sitio_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `situation_reports`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `situation_reports`;
CREATE TABLE `situation_reports` (
  `sit_rep_id` int NOT NULL,
  `report_number` varchar(80) DEFAULT NULL,
  `disaster_id` varchar(255) DEFAULT NULL,
  `created_by_admin_id` varchar(255) DEFAULT NULL,
  `household_id` varchar(255) DEFAULT NULL,
  `summary` text DEFAULT NULL,
  `report_status` varchar(30) NOT NULL DEFAULT 'draft',
  `reviewed_by_user_id` varchar(255) DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `escalated_to` varchar(150) DEFAULT NULL,
  `is_archived` tinyint(1) DEFAULT NULL,
  `generated_at` datetime NOT NULL,
  `archived_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `trusted_households`
-- --------------------------------------------------------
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
  PRIMARY KEY (`connection_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `unit_allocations`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `unit_allocations`;
CREATE TABLE `unit_allocations` (
  `allocation_id` int NOT NULL AUTO_INCREMENT,
  `evacuation_id` int NOT NULL,
  `unit_id` int NOT NULL,
  `assigned_by` varchar(255) DEFAULT NULL,
  `selected_by_resident` tinyint(1) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`allocation_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `urgency_levels`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `urgency_levels`;
CREATE TABLE `urgency_levels` (
  `urgency_id` int NOT NULL,
  `urgency_key` varchar(50) DEFAULT NULL,
  `urgency_label` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`urgency_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `users`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `user_id` varchar(255) NOT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `username` varchar(100) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `email_verified_at` timestamp DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role_id` int DEFAULT NULL,
  `contact_number` varchar(50) DEFAULT NULL,
  `assigned_center_id` varchar(255) DEFAULT NULL,
  `household_id` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT NULL,
  `must_change_password` tinyint(1) NOT NULL DEFAULT '0',
  `temp_password` varchar(255) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `updated_at` timestamp DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `profile_photo` varchar(255) DEFAULT NULL,
  `security_question_1` varchar(100) DEFAULT NULL,
  `security_answer_1` varchar(255) DEFAULT NULL,
  `security_question_2` varchar(100) DEFAULT NULL,
  `security_answer_2` varchar(255) DEFAULT NULL,
  `password_changed_at` timestamp DEFAULT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `vulnerable_groups`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `vulnerable_groups`;
CREATE TABLE `vulnerable_groups` (
  `vulnerable_group_id` int NOT NULL AUTO_INCREMENT,
  `vulnerable_group_key` varchar(20) DEFAULT NULL,
  `vulnerable_group_label` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`vulnerable_group_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `weather_logs`
-- --------------------------------------------------------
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
  `advisory_text` text DEFAULT NULL,
  `raw_payload` json DEFAULT NULL,
  `observed_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`weather_log_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for table `zipcodes`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `zipcodes`;
CREATE TABLE `zipcodes` (
  `zipcode_id` int NOT NULL,
  `zipcode` varchar(10) DEFAULT NULL,
  `city_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

SET FOREIGN_KEY_CHECKS=1;
