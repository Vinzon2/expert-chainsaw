-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: local_safetrack
-- ------------------------------------------------------
-- Server version	8.0.45

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `_archive_orphan_household_disasters`
--

DROP TABLE IF EXISTS `_archive_orphan_household_disasters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `_archive_orphan_household_disasters`
--

LOCK TABLES `_archive_orphan_household_disasters` WRITE;
/*!40000 ALTER TABLE `_archive_orphan_household_disasters` DISABLE KEYS */;
/*!40000 ALTER TABLE `_archive_orphan_household_disasters` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `_archive_orphan_household_status_logs`
--

DROP TABLE IF EXISTS `_archive_orphan_household_status_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `_archive_orphan_household_status_logs`
--

LOCK TABLES `_archive_orphan_household_status_logs` WRITE;
/*!40000 ALTER TABLE `_archive_orphan_household_status_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `_archive_orphan_household_status_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `accommodation_types`
--

DROP TABLE IF EXISTS `accommodation_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `accommodation_types` (
  `type_id` int NOT NULL AUTO_INCREMENT,
  `type_key` varchar(50) DEFAULT NULL,
  `type_label` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`type_id`),
  UNIQUE KEY `uk_accommodation_types_key` (`type_key`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accommodation_types`
--

LOCK TABLES `accommodation_types` WRITE;
/*!40000 ALTER TABLE `accommodation_types` DISABLE KEYS */;
INSERT INTO `accommodation_types` VALUES (1,'family_room','Family Room'),(2,'dormitory','Dormitory'),(3,'tent','Tent'),(4,'classroom','Classroom'),(5,'gymnasium','Gymnasium'),(6,'covered_court','Covered Court');
/*!40000 ALTER TABLE `accommodation_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `accommodation_units`
--

DROP TABLE IF EXISTS `accommodation_units`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `accommodation_units` (
  `unit_id` int NOT NULL AUTO_INCREMENT,
  `center_id` varchar(255) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `type_id` int DEFAULT NULL,
  `max_capacity` int DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`unit_id`),
  KEY `idx_accomm_units_center_deleted` (`center_id`,`deleted_at`),
  KEY `idx_accomm_units_type` (`type_id`),
  CONSTRAINT `fk_accomm_units_center` FOREIGN KEY (`center_id`) REFERENCES `evacuation_centers` (`evacuation_center_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_accomm_units_type` FOREIGN KEY (`type_id`) REFERENCES `accommodation_types` (`type_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accommodation_units`
--

LOCK TABLES `accommodation_units` WRITE;
/*!40000 ALTER TABLE `accommodation_units` DISABLE KEYS */;
INSERT INTO `accommodation_units` VALUES (1,'EC-2026-9M2PAG','Tent 1',3,5,'2026-11-07 17:53:41','2026-11-08 02:46:23'),(2,'EC-2026-9M2PAG','Tent 1',3,5,'2026-11-08 02:23:58','2026-11-08 02:43:21'),(3,'EC-2026-BDAARS','Room A',1,10,'2026-11-08 02:35:00','2026-11-08 04:18:56'),(4,'EC-2026-G7LY71','Tent 1',3,7,'2026-11-08 02:35:43',NULL),(5,'EC-2026-KOR6F7','Room A',2,8,'2026-11-08 02:36:22',NULL),(6,'EC-2026-ZMYOKS','Tent 1',3,5,'2026-11-08 02:38:26','2026-11-08 02:39:30'),(7,'EC-2026-ZMYOKS','Covered Court',6,300,'2026-11-08 02:39:20',NULL),(8,'EC-2026-ZMYOKS','Room A',4,50,'2026-11-08 02:40:18','2026-11-08 02:40:37'),(9,'EC-2026-ZMYOKS','Room A',4,25,'2026-11-08 02:41:00',NULL),(10,'EC-2026-9M2PAG','Room 1',4,20,'2026-11-08 02:45:10','2026-11-08 02:45:32'),(11,'EC-2026-9M2PAG','Room 1',4,20,'2026-11-08 02:45:47',NULL),(12,'EC-2026-9M2PAG','Room 2',4,25,'2026-11-08 02:47:04',NULL),(13,'EC-2026-BDAARS','Tent 1',3,5,'2026-11-08 04:18:43',NULL),(14,'EC-2026-BDAARS','Tent 2',3,6,'2026-11-08 04:19:15',NULL),(15,'EC-2026-BDAARS','Tent 3',3,5,'2026-11-08 04:19:33',NULL),(16,'EC-2026-KOR6F7','Room B',1,5,'2026-11-08 11:42:47',NULL);
/*!40000 ALTER TABLE `accommodation_units` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `addresses`
--

DROP TABLE IF EXISTS `addresses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `addresses` (
  `address_id` int NOT NULL AUTO_INCREMENT,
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
  CONSTRAINT `fk_addresses_barangay` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`barangay_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_addresses_purok` FOREIGN KEY (`purok_id`) REFERENCES `puroks` (`purok_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_addresses_sitio` FOREIGN KEY (`sitio_id`) REFERENCES `sitios` (`sitio_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_addresses_zipcode` FOREIGN KEY (`zipcode_id`) REFERENCES `zipcodes` (`zipcode_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `addresses`
--

LOCK TABLES `addresses` WRITE;
/*!40000 ALTER TABLE `addresses` DISABLE KEYS */;
INSERT INTO `addresses` VALUES (37,NULL,'101 Camansi St',396,NULL,1,'Camansi',NULL,1,NULL,NULL,NULL,'2026-10-31 02:46:28','2026-10-31 02:46:28',NULL,NULL,NULL,NULL,NULL,NULL,NULL),(38,NULL,'204 Club Road',396,NULL,2,'Club',NULL,5,NULL,NULL,NULL,'2026-10-31 02:46:37','2026-10-31 02:46:37',NULL,NULL,NULL,NULL,NULL,NULL,NULL),(39,NULL,'308 Kawayan Lane',396,NULL,3,'Kawayan',NULL,10,NULL,NULL,NULL,'2026-10-31 02:46:44','2026-10-31 02:46:44',NULL,NULL,NULL,NULL,NULL,NULL,NULL),(40,NULL,'412 Kolo Highway',396,NULL,4,'Kolo',NULL,11,NULL,NULL,NULL,'2026-10-31 02:46:51','2026-10-31 02:46:51',NULL,NULL,NULL,NULL,NULL,NULL,NULL),(41,NULL,'518 Larima Path',396,NULL,14,'Larima',NULL,49,NULL,NULL,NULL,'2026-10-31 02:46:58','2026-10-31 02:46:58',NULL,NULL,NULL,NULL,NULL,NULL,NULL),(42,NULL,'605 Lawis Coastal Rd',396,NULL,5,'Lawis',NULL,18,NULL,NULL,NULL,'2026-10-31 02:47:05','2026-10-31 02:47:05',NULL,NULL,NULL,NULL,NULL,NULL,NULL),(43,NULL,'702 Manga Central',396,NULL,6,'Manga',NULL,21,NULL,NULL,NULL,'2026-10-31 02:47:11','2026-10-31 02:47:11',NULL,NULL,NULL,NULL,NULL,NULL,NULL),(44,NULL,'810 Manggasan Alley',396,NULL,7,'Manggasan',NULL,26,NULL,NULL,NULL,'2026-10-31 02:47:17','2026-10-31 02:47:17',NULL,NULL,NULL,NULL,NULL,NULL,NULL),(45,NULL,'915 Paglaum Ave',396,NULL,8,'Paglaum','5',27,NULL,NULL,'5, 915 Paglaum Ave, Paglaum, Near Sm seaside','2026-10-31 02:47:29','2026-11-07 07:02:43',NULL,0,NULL,NULL,NULL,NULL,'Sm seaside'),(46,NULL,'1012 San Isidro Way',396,NULL,9,'San',NULL,32,NULL,NULL,NULL,'2026-10-31 02:47:35','2026-10-31 02:47:35',NULL,NULL,NULL,NULL,NULL,NULL,NULL),(47,NULL,'1105 Tromar Blvd',396,NULL,10,'Tromar',NULL,36,NULL,NULL,NULL,'2026-10-31 02:47:43','2026-10-31 02:47:43',NULL,NULL,NULL,NULL,NULL,NULL,NULL),(48,NULL,'1204 Tupas Interior',396,NULL,11,'Tupas',NULL,38,NULL,NULL,'1204 Tupas Interior, Tupas','2026-10-31 02:47:51','2026-11-07 07:00:25',NULL,0,NULL,NULL,NULL,NULL,NULL),(49,NULL,'1320 Viking Compound',396,NULL,12,'Viking',NULL,42,NULL,NULL,NULL,'2026-10-31 02:47:59','2026-10-31 02:47:59',NULL,NULL,NULL,NULL,NULL,NULL,NULL),(50,NULL,'1403 Ybanez Extension',396,NULL,13,'Ybanez Compounds',NULL,47,NULL,NULL,NULL,'2026-10-31 02:48:06','2026-10-31 02:48:06',NULL,NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `addresses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `affected_areas`
--

DROP TABLE IF EXISTS `affected_areas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `affected_areas`
--

LOCK TABLES `affected_areas` WRITE;
/*!40000 ALTER TABLE `affected_areas` DISABLE KEYS */;
/*!40000 ALTER TABLE `affected_areas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `analytics`
--

DROP TABLE IF EXISTS `analytics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
  `children_count` int DEFAULT NULL,
  `adult_count` int DEFAULT NULL,
  `elderly_count` int DEFAULT NULL,
  `pwd_count` int DEFAULT NULL,
  `pregnant_count` int DEFAULT NULL,
  `male_count` int DEFAULT NULL,
  `female_count` int DEFAULT NULL,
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `analytics`
--

LOCK TABLES `analytics` WRITE;
/*!40000 ALTER TABLE `analytics` DISABLE KEYS */;
/*!40000 ALTER TABLE `analytics` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `analytics_job_logs`
--

DROP TABLE IF EXISTS `analytics_job_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `analytics_job_logs`
--

LOCK TABLES `analytics_job_logs` WRITE;
/*!40000 ALTER TABLE `analytics_job_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `analytics_job_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `analytics_job_status`
--

DROP TABLE IF EXISTS `analytics_job_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `analytics_job_status` (
  `status_id` int NOT NULL,
  `status_key` varchar(50) DEFAULT NULL,
  `status_label` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`status_id`),
  UNIQUE KEY `uk_analytics_job_status_key` (`status_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `analytics_job_status`
--

LOCK TABLES `analytics_job_status` WRITE;
/*!40000 ALTER TABLE `analytics_job_status` DISABLE KEYS */;
/*!40000 ALTER TABLE `analytics_job_status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `audit_logs`
--

DROP TABLE IF EXISTS `audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audit_logs`
--

LOCK TABLES `audit_logs` WRITE;
/*!40000 ALTER TABLE `audit_logs` DISABLE KEYS */;
INSERT INTO `audit_logs` VALUES (1,'6ac99fba-23a9-41ce-bfab-a0e3068f7dd9','household_resident','household_mobile','mobile_household_setup','households','HH-2026-0012',NULL,'{\"landmark\": null, \"latitude\": 10.281826239436215, \"longitude\": 123.88165532614188, \"accuracy_m\": null, \"house_number\": null, \"is_apartment\": false, \"address_label\": \"10.281826239436, 123.88165532614\"}','127.0.0.1','okhttp/4.12.0','2026-11-07 15:00:29'),(2,'696c4ed4-679a-4dfa-ae3e-3ccdb2a4eb05','household_resident','household_mobile','mobile_household_setup','households','HH-2026-0009',NULL,'{\"landmark\": \"Sm seaside\", \"latitude\": 10.286807467823657, \"longitude\": 123.8760018766626, \"accuracy_m\": null, \"house_number\": \"5\", \"is_apartment\": false, \"address_label\": \"10.286807467824, 123.87600187666\"}','127.0.0.1','okhttp/4.12.0','2026-11-07 15:02:46'),(3,'696c4ed4-679a-4dfa-ae3e-3ccdb2a4eb05','household_resident','household_mobile','mobile_trusted_household_added','trusted_households','TH-20261107-IPTH2',NULL,'{\"relationshipID\": \"close_friend_household\", \"relationshipLabel\": \"Close Friend\'s Household\", \"household_identifier\": \"hh-2026-0012\", \"trusted_household_id\": \"HH-2026-0012\", \"resolved_trusted_household_id\": \"HH-2026-0012\"}','127.0.0.1','okhttp/4.12.0','2026-11-07 15:04:30'),(4,'6ac99fba-23a9-41ce-bfab-a0e3068f7dd9','household_resident','household_mobile','mobile_trusted_household_accept','trusted_households','TH-20261107-IPTH2',NULL,'{\"decision\": \"accept\", \"validation_status\": \"validated\", \"trusted_household_id\": \"HH-2026-0012\"}','127.0.0.1','okhttp/4.12.0','2026-11-07 15:05:14'),(5,'USR-CHAIR-0001','super_admin','disaster_broadcasting','close_active_event','disaster_events','EVT-20261107-7701','{\"ended_at\": null}','{\"ended_at\": \"2026-11-08 08:45:52\", \"archive_note\": \"Closed active event \\\"BAGYONG ANNA\\\". Summary: 0/14 households reported; safe total 0; evacuated 0; unsafe 0; status logs 0; dispatch assignments 0; resource requests 0; weather snapshots 1; broadcasts 2; situation reports 0.\", \"closure_sitrep_id\": 1, \"closed_assignments\": 0, \"released_evacuation_centers\": 1}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','2026-11-08 08:45:52'),(6,'USR-CHAIR-0001','super_admin','notifications','mark_read','notifications','hq-view',NULL,'{\"selected_ids\": [\"request-REQ-2026-O97OD9\"]}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','2026-11-08 08:46:55');
/*!40000 ALTER TABLE `audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `barangay_boundaries`
--

DROP TABLE IF EXISTS `barangay_boundaries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `barangay_boundaries`
--

LOCK TABLES `barangay_boundaries` WRITE;
/*!40000 ALTER TABLE `barangay_boundaries` DISABLE KEYS */;
/*!40000 ALTER TABLE `barangay_boundaries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `barangays`
--

DROP TABLE IF EXISTS `barangays`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `barangays`
--

LOCK TABLES `barangays` WRITE;
/*!40000 ALTER TABLE `barangays` DISABLE KEYS */;
INSERT INTO `barangays` VALUES (396,'BRGY-MAMBALING','Mambaling',17);
/*!40000 ALTER TABLE `barangays` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
INSERT INTO `cache` VALUES ('17025b24838cd588184d719877e84e806c47e883','i:3;',1794036207),('17025b24838cd588184d719877e84e806c47e883:timer','i:1794036207;',1794036207),('ext_reachable_4d5831c3de6feb69a6b150946753065c','b:1;',1793714020),('ext_reachable_635f4ca1d4c012f416bb31b0ae862664','b:0;',1794033915),('ext_reachable_b10f8e76ad0eb670a7ef7252693c1bb7','b:1;',1794033933),('ext_reachable_c12fac3ed6b0be323f5bf1adc7760035','b:1;',1794033896),('resqperation_reachable_4d5831c3de6feb69a6b150946753065c','b:1;',1793713784),('resqperation_reachable_c12fac3ed6b0be323f5bf1adc7760035','b:1;',1794033884),('superadmin@safetrack.local|127.0.0.1','i:1;',1793441771),('superadmin@safetrack.local|127.0.0.1:timer','i:1793441771;',1793441771);
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) DEFAULT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cached_routes`
--

DROP TABLE IF EXISTS `cached_routes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cached_routes`
--

LOCK TABLES `cached_routes` WRITE;
/*!40000 ALTER TABLE `cached_routes` DISABLE KEYS */;
/*!40000 ALTER TABLE `cached_routes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `center_issue_categories`
--

DROP TABLE IF EXISTS `center_issue_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `center_issue_categories` (
  `category_id` int NOT NULL,
  `category_key` varchar(50) DEFAULT NULL,
  `category_label` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `uk_center_issue_categories_key` (`category_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `center_issue_categories`
--

LOCK TABLES `center_issue_categories` WRITE;
/*!40000 ALTER TABLE `center_issue_categories` DISABLE KEYS */;
INSERT INTO `center_issue_categories` VALUES (1,'incident','Incident'),(2,'facility_issue','Facility Issue'),(3,'health_issue','Health Issue'),(4,'safety_issue','Safety Issue'),(5,'other','Other');
/*!40000 ALTER TABLE `center_issue_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `center_issue_report_statuses`
--

DROP TABLE IF EXISTS `center_issue_report_statuses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `center_issue_report_statuses` (
  `status_id` int NOT NULL,
  `status_key` varchar(50) DEFAULT NULL,
  `status_label` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`status_id`),
  UNIQUE KEY `uk_center_issue_report_statuses_key` (`status_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `center_issue_report_statuses`
--

LOCK TABLES `center_issue_report_statuses` WRITE;
/*!40000 ALTER TABLE `center_issue_report_statuses` DISABLE KEYS */;
INSERT INTO `center_issue_report_statuses` VALUES (1,'open','Open'),(2,'in_progress','In Progress'),(3,'resolved','Resolved'),(4,'closed','Closed');
/*!40000 ALTER TABLE `center_issue_report_statuses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `center_issue_reports`
--

DROP TABLE IF EXISTS `center_issue_reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `center_issue_reports` (
  `report_id` varchar(255) NOT NULL,
  `evacuation_center_id` varchar(255) DEFAULT NULL,
  `reported_by` varchar(255) DEFAULT NULL,
  `handled_by` varchar(255) DEFAULT NULL,
  `category_id` int NOT NULL,
  `title` varchar(150) DEFAULT NULL,
  `description` text,
  `severity_id` int DEFAULT NULL,
  `status_id` int DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `attachment_path` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`report_id`),
  KEY `idx_cir_status_created` (`status_id`,`created_at`),
  KEY `idx_cir_center_status` (`evacuation_center_id`,`status_id`),
  KEY `idx_cir_category` (`category_id`),
  KEY `idx_cir_severity` (`severity_id`),
  KEY `idx_cir_reported_by` (`reported_by`),
  KEY `idx_cir_handled_by` (`handled_by`),
  CONSTRAINT `fk_cir_category` FOREIGN KEY (`category_id`) REFERENCES `center_issue_categories` (`category_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_cir_center` FOREIGN KEY (`evacuation_center_id`) REFERENCES `evacuation_centers` (`evacuation_center_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_cir_handled_by` FOREIGN KEY (`handled_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_cir_reported_by` FOREIGN KEY (`reported_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_cir_severity` FOREIGN KEY (`severity_id`) REFERENCES `severity_levels` (`severity_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_cir_status` FOREIGN KEY (`status_id`) REFERENCES `center_issue_report_statuses` (`status_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `center_issue_reports`
--

LOCK TABLES `center_issue_reports` WRITE;
/*!40000 ALTER TABLE `center_issue_reports` DISABLE KEYS */;
INSERT INTO `center_issue_reports` VALUES ('CIR-2026-1NRG5B','EC-2026-9M2PAG','EPE-2026-JKSM7O','EAD-2026-ADMIN1',3,'High Fever','Evacuees has a high fever need immediate assistance.',NULL,2,'2026-11-08 03:01:55','2026-11-08 03:03:08',NULL),('CIR-2026-47LE8L','EC-2026-BDAARS','EAD-2026-ADMIN1','EAD-2026-ADMIN1',2,'Pipe leakage','Need to fix asap',NULL,3,'2026-11-08 03:04:05','2026-11-08 11:30:28',NULL),('CIR-2026-NCO1GF','EC-2026-BDAARS','EPE-2026-A7ZGO8',NULL,3,'High Fever','Evacuees needs assistance asap.',NULL,1,'2026-11-08 04:21:28','2026-11-08 04:21:28',NULL);
/*!40000 ALTER TABLE `center_issue_reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `center_personnel_assignments`
--

DROP TABLE IF EXISTS `center_personnel_assignments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `center_personnel_assignments` (
  `assignment_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` varchar(255) NOT NULL,
  `evacuation_center_id` varchar(255) NOT NULL,
  `assigned_by` varchar(255) DEFAULT NULL,
  `event_id` varchar(255) DEFAULT NULL,
  `role_at_center` varchar(100) DEFAULT 'personnel',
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
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `center_personnel_assignments`
--

LOCK TABLES `center_personnel_assignments` WRITE;
/*!40000 ALTER TABLE `center_personnel_assignments` DISABLE KEYS */;
INSERT INTO `center_personnel_assignments` VALUES (1,'EPE-2026-JKSM7O','EC-2026-9M2PAG',NULL,NULL,'personnel','active','2026-10-30 04:35:14',NULL,NULL,'2026-10-30 04:35:14','2026-11-08 04:50:17'),(2,'EPE-2026-UQBFZH','EC-2026-BDAARS',NULL,NULL,'personnel','active','2026-10-30 04:35:14',NULL,NULL,'2026-10-30 04:35:14','2026-11-08 04:50:17'),(3,'EPE-2026-A7ZGO8','EC-2026-KOR6F7',NULL,NULL,'personnel','active','2026-10-30 04:35:14',NULL,NULL,'2026-10-30 04:35:14','2026-11-08 04:50:17'),(4,'EPE-2026-JICFBC','EC-2026-KOR6F7',NULL,NULL,'personnel','active','2026-10-30 04:35:14',NULL,NULL,'2026-10-30 04:35:14','2026-11-08 04:50:17'),(5,'EPE-2026-PZYGCS','EC-2026-KOR6F7',NULL,NULL,'personnel','active','2026-10-30 04:35:14',NULL,NULL,'2026-10-30 04:35:14','2026-11-08 04:50:17'),(9,'EPE-2026-PERS1','EC-2026-ZMYOKS',NULL,NULL,'personnel','active','2026-10-30 04:35:14',NULL,NULL,'2026-10-30 04:35:14','2026-11-08 04:57:11'),(10,'EPE-2026-2FTUEZ','EC-2026-G7LY71','SUP-2026-SUPER1','EVT-20261108-72RHI3','personnel','active','2026-11-08 06:35:45',NULL,NULL,'2026-11-08 06:35:45','2026-11-08 06:35:45'),(11,'EPE-2026-9REYER','EC-2026-BDAARS','SUP-2026-SUPER1','EVT-20261108-72RHI3','personnel','active','2026-11-08 06:38:27',NULL,NULL,'2026-11-08 06:38:27','2026-11-08 06:38:27'),(12,'EPE-2026-O6OUOD','EC-2026-ZMYOKS','SUP-2026-SUPER1','EVT-20261108-72RHI3','personnel','active','2026-11-08 06:39:40',NULL,NULL,'2026-11-08 06:39:40','2026-11-08 06:39:40');
/*!40000 ALTER TABLE `center_personnel_assignments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cities`
--

DROP TABLE IF EXISTS `cities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cities`
--

LOCK TABLES `cities` WRITE;
/*!40000 ALTER TABLE `cities` DISABLE KEYS */;
INSERT INTO `cities` VALUES (1,'072217','Cebu City',1),(17,'CITY-CEBU-CITY','Cebu City',1);
/*!40000 ALTER TABLE `cities` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `civil_statuses`
--

DROP TABLE IF EXISTS `civil_statuses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `civil_statuses` (
  `status_id` int NOT NULL AUTO_INCREMENT,
  `status_key` varchar(20) DEFAULT NULL,
  `status_label` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`status_id`),
  UNIQUE KEY `uk_status_key` (`status_key`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `civil_statuses`
--

LOCK TABLES `civil_statuses` WRITE;
/*!40000 ALTER TABLE `civil_statuses` DISABLE KEYS */;
INSERT INTO `civil_statuses` VALUES (1,'single','Single'),(2,'married','Married'),(3,'widowed','Widowed'),(4,'separated','Separated'),(5,'divorced','Divorced'),(6,'annulled','Annulled');
/*!40000 ALTER TABLE `civil_statuses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `csv_uploads`
--

DROP TABLE IF EXISTS `csv_uploads`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `csv_uploads`
--

LOCK TABLES `csv_uploads` WRITE;
/*!40000 ALTER TABLE `csv_uploads` DISABLE KEYS */;
INSERT INTO `csv_uploads` VALUES (1,1,'phpE480.tmp',28,28,0,'2026-10-31 02:46:26','2026-10-31 02:48:12'),(2,2,'phpD0EB.tmp',28,0,28,'2026-10-31 02:49:38','2026-10-31 02:50:28');
/*!40000 ALTER TABLE `csv_uploads` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `data_sources`
--

DROP TABLE IF EXISTS `data_sources`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `data_sources` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `type` varchar(20) DEFAULT NULL,
  `uploaded_by` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_data_sources_uploaded_by` (`uploaded_by`),
  CONSTRAINT `fk_data_sources_user` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `data_sources`
--

LOCK TABLES `data_sources` WRITE;
/*!40000 ALTER TABLE `data_sources` DISABLE KEYS */;
INSERT INTO `data_sources` VALUES (1,'csv','SUP-2026-SUPER1','2026-10-31 02:46:26','2026-10-31 02:46:26'),(2,'csv','SUP-2026-SUPER1','2026-10-31 02:49:38','2026-10-31 02:49:38');
/*!40000 ALTER TABLE `data_sources` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `device_tokens`
--

DROP TABLE IF EXISTS `device_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `device_tokens`
--

LOCK TABLES `device_tokens` WRITE;
/*!40000 ALTER TABLE `device_tokens` DISABLE KEYS */;
INSERT INTO `device_tokens` VALUES (1,'rescuer-1793723756986-655506480d0b5c',NULL,NULL,'Rescuer mobile','android','rescuer_mobile','onesignal','fd9a9af6-7d3b-47be-95e1-c318b459f6d8',NULL,0,0,'unknown','granted',NULL,NULL,NULL,NULL,NULL,'2026-11-07 14:39:37',1,'2026-11-07 14:39:37','2026-11-07 06:20:14','2026-11-07 06:39:37','USR-SRR-200000',1,NULL,NULL,NULL,'ce9lfJ1TS-iSfjqhnUHKBa:APA91bG4p77ez-QN2Mm3g0DFQepiAdlvecYkwZAeHK18Y2e9w0v4bx61_AgSRuEhhzqAs68rOpSqF3WF3m4LfgQz2hZCx2dcTaN3VZK9lAA4FbsNiTdyGWQ','61ae232f-dfd2-4cfb-a830-93c4552899c6',2000000),(2,'rescuer-1794033651367-eda6f030a73718',NULL,NULL,'Household mobile','android','rescuer_mobile','onesignal','9e9dfb59-b733-4b9b-be96-b54216023e27',NULL,0,0,'unknown','granted',NULL,NULL,NULL,NULL,NULL,'2026-11-07 14:43:22',1,'2026-11-07 14:43:22','2026-11-07 06:40:55','2026-11-07 06:43:22','USR-SRR-200001',1,NULL,NULL,NULL,'djjVzK1CRUKN3ll_XMj9-W:APA91bGq2jL50PYiGBNcITWnbL-0N8Z3IY2YZhOc846fa-hNv-sSgUN1SKn8F9gubc3HhMHxHVuHAKkWdm16h-3fzdJ0u2BKOGkOTOgwLsC1ygHYjjsgFnA','5a6e5925-b61a-447b-9e8d-afc7539d028e',2000001),(3,'hh-1794034544990-a37a79d95f5c9','HH-2026-0009','HM-0009-1','Household mobile','android','household_mobile','onesignal','fd9a9af6-7d3b-47be-95e1-c318b459f6d8',NULL,13,0,'granted','granted',10.2952912,123.8954969,'Device live location',11.86,'2026-11-07 15:09:13','2026-11-08 19:49:52',1,'2026-11-08 19:49:52','2026-11-07 06:57:45','2026-11-08 11:49:52','696c4ed4-679a-4dfa-ae3e-3ccdb2a4eb05',NULL,NULL,NULL,'2026-11-07 06:57:47','fxFDB4X9RUCcqq0VgjU71S:APA91bFsfpq5G4ToUUyPUciDtmUhUF9RvJ_SDMTQ-9AxNO2odLiDJ203FWddUyJ-WKtHZTeDwj5KN1qKpIGq3iOTNzS4HcH7_NPd21c0BsGoljIH4Nmadko','9198d71b-7d1a-4686-a70e-63e065c10057',NULL),(4,'hh-1794032868217-39cf52f0903d12','HH-2026-0012','HM-0012-2','Household mobile','android','household','onesignal','825c3aac-62a6-4ef9-bf3b-20cecd957147',NULL,34,0,'granted','granted',10.2952788,123.8954996,'Device live location',100.00,'2026-11-07 15:29:42','2026-11-07 15:29:42',1,'2026-11-07 15:29:42','2026-11-07 06:59:10','2026-11-07 07:29:42','6ac99fba-23a9-41ce-bfab-a0e3068f7dd9',NULL,NULL,NULL,'2026-11-07 06:59:11','dSkcclXZTJa14inH5YTN8s:APA91bEodf6QHTtLHxPTsMtk07EsT4LL3Y407jckpQeJ0Xfjuq9yLUR6TgrocBrooGHJSd_npUVTzotVLdygkLn3vLGlOepYtLlcpg6M4S4OnmDuaP5rJH0','5bcfef0e-d338-4b57-a87c-1ed2113e001c',NULL),(5,'rescuer-1794105426322-ceb939d9064828','HH-2026-0009','HM-0009-1','Rescuer mobile','android','household_mobile','onesignal','unavailable:error:rescuer-1794105426322-ceb939d9064828',NULL,77,0,'unknown','error',NULL,NULL,NULL,NULL,NULL,'2026-11-08 10:37:13',1,'2026-11-08 10:37:13','2026-11-08 02:37:13','2026-11-08 02:37:13','696c4ed4-679a-4dfa-ae3e-3ccdb2a4eb05',NULL,NULL,NULL,NULL,'unavailable:error:rescuer-1794105426322-ceb939d9064828','unavailable:error:rescuer-1794105426322-ceb939d9064828',NULL),(6,'rescuer-1794105426331-36cb585529963c','HH-2026-0009','HM-0009-1','Rescuer mobile','android','household_mobile','onesignal','unavailable:error:rescuer-1794105426331-36cb585529963c',NULL,77,0,'unknown','error',NULL,NULL,NULL,NULL,NULL,'2026-11-08 10:37:20',1,'2026-11-08 10:37:20','2026-11-08 02:37:20','2026-11-08 02:37:20','696c4ed4-679a-4dfa-ae3e-3ccdb2a4eb05',NULL,NULL,NULL,NULL,'unavailable:error:rescuer-1794105426331-36cb585529963c','unavailable:error:rescuer-1794105426331-36cb585529963c',NULL),(7,'rescuer-1794128400779-753cd0c14451b8',NULL,NULL,'Rescuer mobile','android','rescuer_mobile','onesignal','e613c297-2e91-40d9-81df-2dab5c4df854',NULL,100,0,'unknown','granted',NULL,NULL,NULL,NULL,NULL,'2026-11-08 17:00:32',1,'2026-11-08 17:00:32','2026-11-08 09:00:05','2026-11-08 09:00:32','USR-ECM-200000',3,NULL,NULL,NULL,'c0c0mrigQ_GIcIFu87tle9:APA91bGHAv4Y4Z1NwYHcebclKwEdWoR6UfGu0SDiQmSZ7C0c3wsditHz0LSZmh06f81uK9IiN_BjQy45Fjll0KaJODugnbIgqCRiJFXctPwJR6mtWHAHIiM','c880a83c-10a6-4d25-a58b-dac084a7ef89',2000012),(8,'rescuer-1794144469645-e6ce30433aa75',NULL,NULL,'Rescuer mobile','android','rescuer_mobile','onesignal','fd9a9af6-7d3b-47be-95e1-c318b459f6d8',NULL,0,0,'unknown','granted',NULL,NULL,NULL,NULL,NULL,'2026-11-08 21:55:42',1,'2026-11-08 21:55:42','2026-11-08 13:27:52','2026-11-08 13:55:42','USR-ECM-200000',3,NULL,NULL,NULL,'dmMDDco4TRCQVsDYHQplE3:APA91bE4HA3CitqYEBIwudn3xfFUs2yJGgPyvaVSrAny4HsMCofz05_xeFJpCm3NkAGQuClqf-5l6Ffm9TwQHsSeuMHiSVnZ-VDcC_pPMc6ckDtS4y5gLWc','c880a83c-10a6-4d25-a58b-dac084a7ef89',2000012),(9,'hh-1794147084785-04786394723fe0c','HH-2026-0009','HM-0009-1','Household mobile','android','household_mobile','onesignal','e298b0dd-9b9a-4c04-9869-998a7e225e48',NULL,0,0,'granted','granted',NULL,NULL,NULL,NULL,NULL,'2026-11-08 22:14:16',1,'2026-11-08 22:14:16','2026-11-08 14:12:46','2026-11-08 14:14:16','696c4ed4-679a-4dfa-ae3e-3ccdb2a4eb05',NULL,NULL,NULL,'2026-11-08 14:12:48','d47XytkyR1uG2wy5cUIC-g:APA91bGpOkCA2suGUq1fzjgkhPcTs54cKAdWd9gjzf-v2Bd5AMWfU9--dFSOiITCHyDpghsykVhQPESoEfmoVHkRcv5w2gvyijTUXFANkfvm5aqM03HqiD8','9198d71b-7d1a-4686-a70e-63e065c10057',NULL),(10,'rescuer-1794147443340-4c90dff90acd',NULL,NULL,'Rescuer mobile','android','rescuer_mobile','onesignal','f1d33e8e-e996-489a-81e7-f81f4d2235fb',NULL,42,0,'unknown','granted',NULL,NULL,NULL,NULL,NULL,'2026-11-08 22:18:04',1,'2026-11-08 22:18:04','2026-11-08 14:17:29','2026-11-08 14:18:04','USR-ECM-200000',3,NULL,NULL,NULL,'eBCusl1dTrihAaxCwrko-X:APA91bHnkcm9SNazaut3nZ7Cw2s7ZgAbw6ES16cqt6c57LCS7wd91eP7z_vN5jmNcmyXy2dfyL7W_1ABd4MtzJDWDH9AR9DmnywhJxhXPjKVWKkEem6LTME','f1d33e8e-e996-489a-81e7-f81f4d2235fb',2000012);
/*!40000 ALTER TABLE `device_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `device_tracking_logs`
--

DROP TABLE IF EXISTS `device_tracking_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `device_tracking_logs`
--

LOCK TABLES `device_tracking_logs` WRITE;
/*!40000 ALTER TABLE `device_tracking_logs` DISABLE KEYS */;
INSERT INTO `device_tracking_logs` VALUES (1,4,'HH-2026-0012','HM-0012-2',10.2818262,123.8816553,'10.281826239436, 123.88165532614',NULL,'setup_pin',1,NULL,NULL,'2026-11-07 15:00:25'),(2,4,'HH-2026-0012','HM-0012-2',10.2952872,123.8955013,'Device live location',13.64,'device_heartbeat',1,28,NULL,'2026-11-07 15:00:44'),(3,3,'HH-2026-0009','HM-0009-1',10.2868075,123.8760019,'10.286807467824, 123.87600187666',NULL,'setup_pin',1,NULL,NULL,'2026-11-07 15:02:43'),(4,3,'HH-2026-0009','HM-0009-1',10.2952878,123.8954981,'Device live location',100.00,'device_heartbeat',1,25,NULL,'2026-11-07 15:03:07'),(5,4,'HH-2026-0012','HM-0012-2',10.2952872,123.8955013,'Device live location',100.00,'device_heartbeat',1,28,NULL,'2026-11-07 15:03:43'),(6,3,'HH-2026-0009','HM-0009-1',10.2952878,123.8954981,'Device live location',100.00,'device_heartbeat',1,25,NULL,'2026-11-07 15:04:42'),(7,4,'HH-2026-0012','HM-0012-2',10.2952872,123.8955013,'Device live location',100.00,'device_heartbeat',1,28,NULL,'2026-11-07 15:05:27'),(8,4,'HH-2026-0012','HM-0012-2',10.2952872,123.8955013,'Device live location',100.00,'device_heartbeat',1,29,NULL,'2026-11-07 15:07:51'),(9,3,'HH-2026-0009','HM-0009-1',10.2952912,123.8954969,'Device live location',11.86,'device_heartbeat',1,24,NULL,'2026-11-07 15:09:13'),(10,4,'HH-2026-0012','HM-0012-2',10.2952788,123.8954996,'Device live location',100.00,'device_heartbeat',1,32,NULL,'2026-11-07 15:24:20'),(11,4,'HH-2026-0012','HM-0012-2',10.2952788,123.8954996,'Device live location',100.00,'device_heartbeat',1,33,NULL,'2026-11-07 15:24:45'),(12,4,'HH-2026-0012','HM-0012-2',10.2952788,123.8954996,'Device live location',100.00,'device_heartbeat',1,34,NULL,'2026-11-07 15:29:42');
/*!40000 ALTER TABLE `device_tracking_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `disaster_broadcasts`
--

DROP TABLE IF EXISTS `disaster_broadcasts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
  KEY `fk_disaster_broadcasts_severity` (`severity_id`),
  CONSTRAINT `fk_disaster_broadcasts_event` FOREIGN KEY (`disaster_id`) REFERENCES `disaster_events` (`event_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_disaster_broadcasts_notif` FOREIGN KEY (`notification_id`) REFERENCES `notifications` (`notif_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_disaster_broadcasts_severity` FOREIGN KEY (`severity_id`) REFERENCES `severity_levels` (`severity_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_disaster_broadcasts_weather` FOREIGN KEY (`weather_log_id`) REFERENCES `weather_logs` (`weather_log_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `disaster_broadcasts`
--

LOCK TABLES `disaster_broadcasts` WRITE;
/*!40000 ALTER TABLE `disaster_broadcasts` DISABLE KEYS */;
INSERT INTO `disaster_broadcasts` VALUES (1,'BAKWIT NA ALL ASAP','EVT-20261107-7701','USR-CHAIR-0001',5,'barangay_wide',NULL,NULL,'TO THE LEFT TO THE RIGHT','{\"statuses\":[\"unsafe\",\"safe\",\"needs_help\",\"evacuated\"],\"duration\":\"12 hours\"}','onesignal','saved',1,NULL,'2026-11-07 14:26:38','2026-11-07 14:26:38','2026-11-08 08:42:58','Barangay-wide','[]','[\"unsafe\", \"safe\", \"needs_help\", \"evacuated\"]',64,'onesignal_sent','smsgate_accepted','[{\"key\":\"unsafe\",\"label\":\"Unsafe\",\"safety_basis\":\"unsafe\"},{\"key\":\"safe\",\"label\":\"Safe\",\"safety_basis\":\"safe\"},{\"key\":\"needs_help\",\"label\":\"Needs Help\",\"safety_basis\":\"unsafe\"},{\"key\":\"evacuated\",\"label\":\"Evacuated\",\"safety_basis\":\"safe\"}]','[\"9049589b-6e70-4dae-9234-b3a6aa40f009\"]','[]',1,'9049589b-6e70-4dae-9234-b3a6aa40f009'),(2,'BAKWIT NA ALL ASAP','EVT-20261107-7701','USR-CHAIR-0001',5,'barangay_wide',NULL,NULL,'TO THE LEFT TO THE RIGHT - updated','{\"statuses\":[\"unsafe\",\"safe\",\"needs_help\",\"evacuated\"],\"duration\":\"12 hours\"}','onesignal','saved',2,NULL,'2026-11-07 14:43:07','2026-11-07 14:43:07','2026-11-08 08:43:01','Barangay-wide','[]','[\"unsafe\", \"safe\", \"needs_help\", \"evacuated\"]',64,'onesignal_sent','smsgate_accepted','[{\"key\":\"unsafe\",\"label\":\"Unsafe\",\"safety_basis\":\"unsafe\"},{\"key\":\"safe\",\"label\":\"Safe\",\"safety_basis\":\"safe\"},{\"key\":\"needs_help\",\"label\":\"Needs Help\",\"safety_basis\":\"unsafe\"},{\"key\":\"evacuated\",\"label\":\"Evacuated\",\"safety_basis\":\"safe\"}]','[\"20e91479-232a-447c-b068-43db41d8844c\"]','[]',2,'20e91479-232a-447c-b068-43db41d8844c'),(3,'sunog sa tomar','EVT-20261108-9791','USR-CHAIR-0001',28,'selected_puroks',36,NULL,'ipa gawas inyong balay','{\"statuses\":[\"safe\",\"unsafe\",\"needs_help\",\"evacuated\"],\"duration\":\"5 hours\"}','onesignal','saved',8,NULL,'2026-11-08 10:32:59','2026-11-08 10:33:02','2026-11-08 10:33:22','Tromar','[{\"name\": \"Tromar\"}]','[\"safe\", \"unsafe\", \"needs_help\", \"evacuated\"]',1,'onesignal_sent','smsgate_accepted','[{\"key\":\"safe\",\"label\":\"Safe\",\"safety_basis\":\"safe\"},{\"key\":\"unsafe\",\"label\":\"Unsafe\",\"safety_basis\":\"unsafe\"},{\"key\":\"needs_help\",\"label\":\"Needs Help\",\"safety_basis\":\"unsafe\"},{\"key\":\"evacuated\",\"label\":\"Evacuated\",\"safety_basis\":\"safe\"}]','[\"63c52ac0-5897-46f4-8c8b-6e5db7d6f9c7\"]','[]',2,'63c52ac0-5897-46f4-8c8b-6e5db7d6f9c7');
/*!40000 ALTER TABLE `disaster_broadcasts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `disaster_event_types`
--

DROP TABLE IF EXISTS `disaster_event_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `disaster_event_types` (
  `event_type_id` int NOT NULL AUTO_INCREMENT,
  `event_id` varchar(255) DEFAULT NULL,
  `type_id` int NOT NULL,
  PRIMARY KEY (`event_type_id`),
  UNIQUE KEY `uk_disaster_event_types_pair` (`event_id`,`type_id`),
  KEY `idx_disaster_event_types_type` (`type_id`),
  CONSTRAINT `fk_det_event` FOREIGN KEY (`event_id`) REFERENCES `disaster_events` (`event_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_det_type` FOREIGN KEY (`type_id`) REFERENCES `disaster_types` (`type_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `disaster_event_types`
--

LOCK TABLES `disaster_event_types` WRITE;
/*!40000 ALTER TABLE `disaster_event_types` DISABLE KEYS */;
INSERT INTO `disaster_event_types` VALUES (1,'EVT-20261107-7701',1),(2,'EVT-20261108-9791',6);
/*!40000 ALTER TABLE `disaster_event_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `disaster_events`
--

DROP TABLE IF EXISTS `disaster_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `disaster_events` (
  `event_id` varchar(255) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `type_id` int NOT NULL,
  `severity_level_id` int DEFAULT NULL,
  `started_at` datetime DEFAULT NULL,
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
  CONSTRAINT `fk_disaster_events_type` FOREIGN KEY (`type_id`) REFERENCES `disaster_types` (`type_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `disaster_events`
--

LOCK TABLES `disaster_events` WRITE;
/*!40000 ALTER TABLE `disaster_events` DISABLE KEYS */;
INSERT INTO `disaster_events` VALUES ('EVT-20261107-7701','BAGYONG ANNA',1,5,'2026-11-07 14:26:37','2026-11-08 08:45:52','2026-11-07 06:26:37','2026-11-08 00:45:52',NULL,NULL),('EVT-20261108-72RHI3','Earthquake',2,NULL,'2026-11-08 02:56:20',NULL,'2026-11-07 18:56:20','2026-11-07 18:56:20',NULL,NULL),('EVT-20261108-9791','sunog',6,28,'2026-11-08 10:32:51',NULL,'2026-11-08 02:32:52','2026-11-08 02:32:52',NULL,NULL);
/*!40000 ALTER TABLE `disaster_events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `disaster_type_severity_levels`
--

DROP TABLE IF EXISTS `disaster_type_severity_levels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `disaster_type_severity_levels` (
  `type_id` int NOT NULL,
  `severity_id` int NOT NULL,
  PRIMARY KEY (`type_id`,`severity_id`),
  KEY `disaster_type_severity_levels_severity_id_foreign` (`severity_id`),
  CONSTRAINT `disaster_type_severity_levels_severity_id_foreign` FOREIGN KEY (`severity_id`) REFERENCES `severity_levels` (`severity_id`) ON DELETE CASCADE,
  CONSTRAINT `disaster_type_severity_levels_type_id_foreign` FOREIGN KEY (`type_id`) REFERENCES `disaster_types` (`type_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `disaster_type_severity_levels`
--

LOCK TABLES `disaster_type_severity_levels` WRITE;
/*!40000 ALTER TABLE `disaster_type_severity_levels` DISABLE KEYS */;
INSERT INTO `disaster_type_severity_levels` VALUES (1,1),(1,2),(1,3),(1,4),(1,5),(2,6),(2,7),(2,8),(2,9),(2,10),(2,11),(2,12),(2,13),(2,14),(2,15),(3,16),(3,17),(3,18),(4,19),(4,20),(4,21),(4,22),(4,23),(4,24),(5,25),(5,26),(5,27),(6,28),(6,29),(6,30);
/*!40000 ALTER TABLE `disaster_type_severity_levels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `disaster_types`
--

DROP TABLE IF EXISTS `disaster_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `disaster_types`
--

LOCK TABLES `disaster_types` WRITE;
/*!40000 ALTER TABLE `disaster_types` DISABLE KEYS */;
INSERT INTO `disaster_types` VALUES (1,'TYPHOON','Typhoon',1,'2026-10-31 09:28:18','2026-10-31 09:28:18',NULL),(2,'EARTHQUAKE','Earthquake',1,'2026-10-31 09:28:20','2026-10-31 09:28:20',NULL),(3,'FLASH_FLOOD','Flash Flood',1,'2026-10-31 09:28:21','2026-10-31 09:28:22',NULL),(4,'VOLCANIC_ERUPTION','Volcanic Eruption',1,'2026-10-31 09:28:23','2026-10-31 09:28:23',NULL),(5,'LANDSLIDE','Landslide',1,'2026-10-31 09:28:24','2026-10-31 09:28:25',NULL),(6,'FIRE','Fire',1,'2026-10-31 09:28:26','2026-10-31 09:28:27',NULL);
/*!40000 ALTER TABLE `disaster_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dispatch_statuses`
--

DROP TABLE IF EXISTS `dispatch_statuses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dispatch_statuses`
--

LOCK TABLES `dispatch_statuses` WRITE;
/*!40000 ALTER TABLE `dispatch_statuses` DISABLE KEYS */;
INSERT INTO `dispatch_statuses` VALUES ('accepted','Accepted',1,1,1,'dispatched',0,1,2,'DSP-002'),('cancelled','Cancelled',0,0,1,'other',0,1,8,'DSP-008'),('completed','Completed',0,0,1,'completed',0,1,7,'DSP-007'),('dispatched','Dispatched',1,1,0,'dispatched',0,1,1,'DSP-001'),('en_route','En route',1,1,1,'en-route',0,1,3,'DSP-003'),('on_scene','On-scene',1,1,1,'on-scene',0,1,4,'DSP-004'),('onscene','On-scene (legacy alias)',1,1,0,'on-scene',1,1,5,'DSP-005'),('returning','Returning',1,1,0,'other',0,1,6,'DSP-006');
/*!40000 ALTER TABLE `dispatch_statuses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dispatch_trips`
--

DROP TABLE IF EXISTS `dispatch_trips`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dispatch_trips`
--

LOCK TABLES `dispatch_trips` WRITE;
/*!40000 ALTER TABLE `dispatch_trips` DISABLE KEYS */;
/*!40000 ALTER TABLE `dispatch_trips` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `education_levels`
--

DROP TABLE IF EXISTS `education_levels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `education_levels` (
  `education_level_id` int NOT NULL,
  `education_level_key` varchar(20) DEFAULT NULL,
  `education_level_label` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`education_level_id`),
  UNIQUE KEY `uk_education_levels_key` (`education_level_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `education_levels`
--

LOCK TABLES `education_levels` WRITE;
/*!40000 ALTER TABLE `education_levels` DISABLE KEYS */;
INSERT INTO `education_levels` VALUES (1,'elementary','Elementary'),(2,'high_school','High School'),(3,'college','College'),(4,'post_graduate','Post Graduate');
/*!40000 ALTER TABLE `education_levels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `evacuated_members`
--

DROP TABLE IF EXISTS `evacuated_members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `evacuated_members` (
  `evacuated_member_id` int NOT NULL AUTO_INCREMENT,
  `evacuation_id` int NOT NULL,
  `member_id` varchar(255) DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  PRIMARY KEY (`evacuated_member_id`),
  UNIQUE KEY `uk_evac_members_evac_member` (`evacuation_id`,`member_id`),
  KEY `idx_evac_members_member` (`member_id`),
  CONSTRAINT `fk_evac_members_member` FOREIGN KEY (`member_id`) REFERENCES `household_members` (`member_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_evac_members_record` FOREIGN KEY (`evacuation_id`) REFERENCES `evacuation_records` (`evacuation_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evacuated_members`
--

LOCK TABLES `evacuated_members` WRITE;
/*!40000 ALTER TABLE `evacuated_members` DISABLE KEYS */;
INSERT INTO `evacuated_members` VALUES (1,1,'HM-0001-1','2026-11-07 06:25:36'),(2,1,'HM-0001-2','2026-11-07 06:25:36'),(3,2,'HM-0002-1','2026-11-07 17:53:07'),(4,2,'HM-0002-2','2026-11-07 17:53:07'),(5,3,'HM-0003-1','2026-11-07 17:55:39'),(6,3,'HM-0003-2','2026-11-07 17:55:39'),(7,4,'HM-0004-1','2026-11-07 18:07:02'),(8,4,'HM-0004-2','2026-11-07 18:07:02'),(9,5,'HM-0005-1','2026-11-07 23:06:13'),(10,5,'HM-0005-2','2026-11-07 23:06:13'),(11,6,'HM-0006-1','2026-11-07 23:08:18'),(12,6,'HM-0006-2','2026-11-07 23:08:18'),(17,9,'HM-0002-1','2026-11-08 04:04:40'),(18,9,'HM-0002-2','2026-11-08 04:04:40'),(19,10,'HM-0003-1','2026-11-08 04:06:53'),(20,10,'HM-0003-2','2026-11-08 04:06:53'),(21,11,'HM-0007-1','2026-11-08 04:27:13'),(22,11,'HM-0007-2','2026-11-08 04:27:13'),(23,11,'HM-2026-KRRXQQ','2026-11-08 04:29:43'),(24,12,'HM-0008-2','2026-11-08 11:40:12'),(25,13,'HM-0004-1','2026-11-08 11:40:51'),(26,13,'HM-0004-2','2026-11-08 11:40:51');
/*!40000 ALTER TABLE `evacuated_members` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `evacuation_centers`
--

DROP TABLE IF EXISTS `evacuation_centers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
  `notes` text,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`evacuation_center_id`),
  KEY `idx_evac_centers_status` (`deleted_at`,`status`),
  KEY `idx_evac_centers_event` (`current_event_id`),
  CONSTRAINT `fk_evac_centers_event` FOREIGN KEY (`current_event_id`) REFERENCES `disaster_events` (`event_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evacuation_centers`
--

LOCK TABLES `evacuation_centers` WRITE;
/*!40000 ALTER TABLE `evacuation_centers` DISABLE KEYS */;
INSERT INTO `evacuation_centers` VALUES ('EC-2026-9M2PAG','EVT-20261108-72RHI3','Mambaling Elementary School',NULL,10.2915141,123.8777902,150,'active',6,NULL,NULL,'2026-10-30 12:35:54',NULL,'Mambaling Flyover, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines',NULL,'2026-11-08 08:45:52'),('EC-2026-BDAARS','EVT-20261108-72RHI3','Mambaling Barangay Gymnasium / Covered Court',NULL,10.2897152,123.8765572,400,'active',3,NULL,NULL,'2026-10-30 12:35:54',NULL,'Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines',NULL,'2026-10-30 12:35:54'),('EC-2026-G7LY71','EVT-20261108-72RHI3','Mambaling Barangay Hall',NULL,10.2909467,123.8773907,100,'active',0,NULL,NULL,'2026-10-30 12:35:54',NULL,'F. Vestil Street, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines',NULL,'2026-10-30 12:35:54'),('EC-2026-KOR6F7','EVT-20261108-72RHI3','Alaska Elementary School',NULL,10.2858551,123.8741983,250,'active',2,NULL,NULL,'2026-10-30 12:35:54',NULL,'Basketball Court, Tabada Street, Alumnos, Basak San Nicolas, Cebu City, Central Visayas, 6000, Philippines',NULL,'2026-10-30 12:35:54'),('EC-2026-ZMYOKS','EVT-20261108-72RHI3','Mambaling National High School',NULL,10.2935427,123.8793042,350,'active',1,NULL,NULL,'2026-10-30 12:35:54',NULL,'Holy Child Dormitory, 235-F, Larima Way, Maria Gochan Subdivision, Mambaling, Cebu City, Central Visayas, 6000, Philippines',NULL,'2026-10-30 12:35:54');
/*!40000 ALTER TABLE `evacuation_centers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `evacuation_records`
--

DROP TABLE IF EXISTS `evacuation_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evacuation_records`
--

LOCK TABLES `evacuation_records` WRITE;
/*!40000 ALTER TABLE `evacuation_records` DISABLE KEYS */;
INSERT INTO `evacuation_records` VALUES (1,NULL,'HH-2026-0001','EC-2026-9M2PAG',2,2,'manual',NULL,'2026-11-07 06:25:36','2026-11-07 06:25:36','2026-11-07 06:25:36'),(2,'EVT-20261107-7701','HH-2026-0002','EC-2026-9M2PAG',6,2,'manual','EPE-2026-JKSM7O','2026-11-07 17:53:07','2026-11-07 17:53:07','2026-11-08 04:04:40'),(3,'EVT-20261107-7701','HH-2026-0003','EC-2026-9M2PAG',6,2,'manual','EPE-2026-JKSM7O','2026-11-07 17:55:39','2026-11-07 17:55:39','2026-11-08 04:04:40'),(4,'EVT-20261107-7701','HH-2026-0004','EC-2026-9M2PAG',6,2,'manual','EPE-2026-JKSM7O','2026-11-07 18:07:02','2026-11-07 18:07:02','2026-11-08 04:04:40'),(5,'EVT-20261107-7701','HH-2026-0005','EC-2026-9M2PAG',6,2,'manual','EPE-2026-JKSM7O','2026-11-07 23:06:13','2026-11-07 23:06:13','2026-11-08 04:04:40'),(6,'EVT-20261107-7701','HH-2026-0006','EC-2026-9M2PAG',6,2,'manual','EPE-2026-JKSM7O','2026-11-07 23:08:18','2026-11-07 23:08:18','2026-11-08 04:04:40'),(9,'EVT-20261108-72RHI3','HH-2026-0002','EC-2026-9M2PAG',2,2,'manual','EPE-2026-JKSM7O','2026-11-08 04:04:40','2026-11-08 04:04:40','2026-11-08 04:04:40'),(10,'EVT-20261108-72RHI3','HH-2026-0003','EC-2026-9M2PAG',2,2,'manual','EPE-2026-JKSM7O','2026-11-08 04:06:53','2026-11-08 04:06:53','2026-11-08 04:06:53'),(11,'EVT-20261108-72RHI3','HH-2026-0007','EC-2026-BDAARS',2,3,'manual','EPE-2026-A7ZGO8','2026-11-08 04:27:13','2026-11-08 04:27:13','2026-11-08 04:29:43'),(12,'EVT-20261108-72RHI3','HH-2026-0008','EC-2026-ZMYOKS',2,1,'manual','EPE-2026-PERS1','2026-11-08 11:40:12','2026-11-08 11:40:12','2026-11-08 11:40:12'),(13,'EVT-20261108-72RHI3','HH-2026-0004','EC-2026-KOR6F7',2,2,'manual','EPE-2026-A7ZGO8','2026-11-08 11:40:51','2026-11-08 11:40:51','2026-11-08 11:40:51');
/*!40000 ALTER TABLE `evacuation_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `event_center_history`
--

DROP TABLE IF EXISTS `event_center_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event_center_history`
--

LOCK TABLES `event_center_history` WRITE;
/*!40000 ALTER TABLE `event_center_history` DISABLE KEYS */;
INSERT INTO `event_center_history` VALUES (1,'EVT-20261108-72RHI3','EC-2026-9M2PAG','2026-11-07 18:56:20','2026-11-07 18:56:20'),(2,'EVT-20261108-72RHI3','EC-2026-BDAARS','2026-11-07 18:56:20','2026-11-07 18:56:20'),(3,'EVT-20261108-72RHI3','EC-2026-G7LY71','2026-11-07 18:56:20','2026-11-07 18:56:20'),(4,'EVT-20261108-72RHI3','EC-2026-KOR6F7','2026-11-07 18:56:20','2026-11-07 18:56:20'),(5,'EVT-20261108-72RHI3','EC-2026-ZMYOKS','2026-11-07 18:56:20','2026-11-07 18:56:20');
/*!40000 ALTER TABLE `event_center_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `external_report_requests`
--

DROP TABLE IF EXISTS `external_report_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `external_report_requests` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `source_system` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `event_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `sections` json NOT NULL,
  `format` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `purpose` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `decision_note` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `decided_by` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `decided_at` timestamp NULL DEFAULT NULL,
  `approved_summary` json DEFAULT NULL,
  `file` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `api_version` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '2.0',
  `sitio_id` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `external_report_requests_status_index` (`status`),
  KEY `resq_72e67152b620c50c_fk` (`event_id`),
  CONSTRAINT `resq_72e67152b620c50c_fk` FOREIGN KEY (`event_id`) REFERENCES `disaster_events` (`event_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `external_report_requests`
--

LOCK TABLES `external_report_requests` WRITE;
/*!40000 ALTER TABLE `external_report_requests` DISABLE KEYS */;
INSERT INTO `external_report_requests` VALUES ('3f922f14-4e18-4169-b91e-c2dad4e63b38','safetrack',NULL,'EVT-20261107-7701','[\"I\", \"II\", \"IV\", \"V\", \"VI\", \"VII\"]','pdf','Post-disaster assessment and coordination of rescue operations and relief assistance.','pending',NULL,NULL,NULL,NULL,NULL,'2026-11-07 06:44:36','2026-11-07 06:44:36','4.0','3'),('60bb7ce1-6e60-4dbf-aacb-1b0ca7181413','safetrack',NULL,'EVT-20261107-7701','[\"I\", \"II\", \"IV\", \"V\", \"VI\", \"VII\"]','pdf','Post-disaster assessment and coordination of rescue operations and relief assistance.','pending',NULL,NULL,NULL,NULL,NULL,'2026-11-07 06:44:33','2026-11-07 06:44:33','4.0','3');
/*!40000 ALTER TABLE `external_report_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `field_report_categories`
--

DROP TABLE IF EXISTS `field_report_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `field_report_categories` (
  `category_id` int NOT NULL,
  `category_key` varchar(50) DEFAULT NULL,
  `category_label` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `uk_field_report_categories_key` (`category_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `field_report_categories`
--

LOCK TABLES `field_report_categories` WRITE;
/*!40000 ALTER TABLE `field_report_categories` DISABLE KEYS */;
/*!40000 ALTER TABLE `field_report_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `genders`
--

DROP TABLE IF EXISTS `genders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `genders` (
  `gender_id` int NOT NULL AUTO_INCREMENT,
  `gender_key` varchar(20) DEFAULT NULL,
  `gender_label` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`gender_id`),
  UNIQUE KEY `uk_gender_key` (`gender_key`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `genders`
--

LOCK TABLES `genders` WRITE;
/*!40000 ALTER TABLE `genders` DISABLE KEYS */;
INSERT INTO `genders` VALUES (1,'male','Male'),(2,'female','Female'),(3,'other','Other');
/*!40000 ALTER TABLE `genders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `geotagged_locations`
--

DROP TABLE IF EXISTS `geotagged_locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `geotagged_locations`
--

LOCK TABLES `geotagged_locations` WRITE;
/*!40000 ALTER TABLE `geotagged_locations` DISABLE KEYS */;
INSERT INTO `geotagged_locations` VALUES (1,'HH-2026-0012',10.2818262,123.8816553,'10.281826239436, 123.88165532614',NULL,'household_mobile',0,NULL,NULL,'2026-11-07 15:00:25','2026-11-07 15:00:25'),(2,'HH-2026-0009',10.2868075,123.8760019,'10.286807467824, 123.87600187666',NULL,'household_mobile',0,NULL,NULL,'2026-11-07 15:02:43','2026-11-07 15:02:43');
/*!40000 ALTER TABLE `geotagged_locations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `household_disasters`
--

DROP TABLE IF EXISTS `household_disasters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `household_disasters`
--

LOCK TABLES `household_disasters` WRITE;
/*!40000 ALTER TABLE `household_disasters` DISABLE KEYS */;
/*!40000 ALTER TABLE `household_disasters` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `household_geographic_classifications`
--

DROP TABLE IF EXISTS `household_geographic_classifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `household_geographic_classifications` (
  `household_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `status` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `household_geographic_classifications`
--

LOCK TABLES `household_geographic_classifications` WRITE;
/*!40000 ALTER TABLE `household_geographic_classifications` DISABLE KEYS */;
INSERT INTO `household_geographic_classifications` VALUES ('HH-2026-0009','pin_only',10.2868075,123.8760019,NULL,NULL,'2026-11-07 07:02:43','2026-11-07 07:02:43'),('HH-2026-0012','pin_only',10.2818262,123.8816553,NULL,NULL,'2026-11-07 07:00:25','2026-11-07 07:00:25');
/*!40000 ALTER TABLE `household_geographic_classifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `household_members`
--

DROP TABLE IF EXISTS `household_members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
  `name` varchar(255) DEFAULT NULL,
  `sex` varchar(1) DEFAULT NULL,
  `gender` varchar(20) DEFAULT NULL,
  `relation` varchar(50) DEFAULT NULL,
  `civil_status` varchar(50) DEFAULT NULL,
  `religion` varchar(100) DEFAULT NULL,
  `education_level` varchar(100) DEFAULT NULL,
  `special_needs` varchar(50) DEFAULT NULL,
  `legacy_member_id` varchar(255) DEFAULT NULL,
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `household_members`
--

LOCK TABLES `household_members` WRITE;
/*!40000 ALTER TABLE `household_members` DISABLE KEYS */;
INSERT INTO `household_members` VALUES ('HM-0001-1','HH-2026-0001','Juan','Reyes','Dela Cruz','1961-04-12',1,1,1,0,NULL,2,11,3,0,NULL,0,0,0,NULL,NULL,'Juan Reyes Dela Cruz','M','Male','Head','Married',NULL,'College','senior',NULL),('HM-0001-2','HH-2026-0001','Maria','Santos','Dela Cruz','1964-08-25',2,2,0,0,NULL,2,15,2,0,NULL,0,0,0,NULL,NULL,'Maria Santos Dela Cruz','F','Female','Spouse','Married',NULL,'High School','senior',NULL),('HM-0002-1','HH-2026-0002','Gabriel','Tan','Reyes','1985-11-15',1,1,1,0,NULL,1,14,3,0,NULL,1,0,0,NULL,NULL,'Gabriel Tan Reyes','M','Male','Head','Single',NULL,'College','pwd',NULL),('HM-0002-2','HH-2026-0002','Angela','Tan','Reyes','1988-06-10',2,5,0,0,NULL,1,21,3,0,NULL,0,0,0,NULL,NULL,'Angela Tan Reyes','F','Female','Sibling','Single',NULL,'College','adult',NULL),('HM-0003-1','HH-2026-0003','Pedro','Garcia','Padilla','1992-05-18',1,1,1,0,NULL,2,13,2,0,NULL,0,0,0,NULL,NULL,'Pedro Garcia Padilla','M','Male','Head','Married',NULL,'High School','adult',NULL),('HM-0003-2','HH-2026-0003','Fatima','Alvarez','Padilla','1996-09-22',2,2,0,0,NULL,2,40,2,0,NULL,0,0,1,NULL,NULL,'Fatima Alvarez Padilla','F','Female','Spouse','Married',NULL,'High School','adult',NULL),('HM-0004-1','HH-2026-0004','Ana','Bautista','Torres','1989-02-14',2,1,1,0,NULL,1,29,3,0,NULL,0,0,0,NULL,NULL,'Ana Bautista Torres','F','Female','Head','Single',NULL,'College','adult',NULL),('HM-0004-2','HH-2026-0004','Lucas','Bautista','Torres','2018-10-05',1,3,0,0,NULL,1,8,1,0,NULL,0,0,0,NULL,NULL,'Lucas Bautista Torres','M','Male','Child','Single',NULL,'Elementary','child',NULL),('HM-0005-1','HH-2026-0005','Renato','Lim','Navarro','1958-03-22',1,1,1,0,NULL,2,12,2,0,NULL,0,0,0,NULL,NULL,'Renato Lim Navarro','M','Male','Head','Married',NULL,'High School','senior',NULL),('HM-0005-2','HH-2026-0005','Corazon','Lim','Navarro','1962-11-09',2,2,0,0,NULL,2,40,2,0,NULL,1,0,0,NULL,NULL,'Corazon Lim Navarro','F','Female','Spouse','Married',NULL,'High School','pwd',NULL),('HM-0006-1','HH-2026-0006','Roberto','Dizon','Mercado','1956-07-30',1,1,1,0,NULL,3,28,1,0,NULL,1,0,0,NULL,NULL,'Roberto Dizon Mercado','M','Male','Head','Widowed',NULL,'Elementary','pwd',NULL),('HM-0006-2','HH-2026-0006','Jose','Santos','Mercado','1984-03-12',1,3,0,0,NULL,1,17,3,0,NULL,0,0,0,NULL,NULL,'Jose Santos Mercado','M','Male','Child','Single',NULL,'College','adult',NULL),('HM-0007-1','HH-2026-0007','Rosa','Mendoza','Flores','1978-12-08',2,1,1,0,NULL,2,12,2,0,NULL,0,0,0,NULL,NULL,'Rosa Mendoza Flores','F','Female','Head','Married',NULL,'High School','adult',NULL),('HM-0007-2','HH-2026-0007','Maya','Mendoza','Flores','2015-04-19',2,3,0,0,NULL,1,8,1,0,NULL,1,0,0,NULL,NULL,'Maya Mendoza Flores','F','Female','Child','Single',NULL,'Elementary','pwd',NULL),('HM-0008-1','HH-2026-0008','Carlos','Aquino','Gonzales','1995-01-20',1,1,1,0,NULL,2,16,3,0,NULL,0,0,0,NULL,NULL,'Carlos Aquino Gonzales','M','Male','Head','Married',NULL,'College','adult',NULL),('HM-0008-2','HH-2026-0008','Beatrice','Cruz','Gonzales','1998-07-14',2,2,0,0,NULL,2,31,3,0,NULL,0,0,1,NULL,NULL,'Beatrice Cruz Gonzales','F','Female','Spouse','Married',NULL,'College','adult',NULL),('HM-0009-1','HH-2026-0009','Teresa','Ramos','Del Rosario','1959-10-02',2,1,1,0,NULL,3,41,3,0,NULL,0,0,0,NULL,NULL,'Teresa Ramos Del Rosario','F','Female','Head','Widowed',NULL,'College','senior',NULL),('HM-0009-2','HH-2026-0009','Joaquin','Ramos','Del Rosario','2012-11-28',1,6,0,0,NULL,1,8,2,0,NULL,0,0,0,NULL,NULL,'Joaquin Ramos Del Rosario','M','Male','Grandchild','Single',NULL,'High School','child',NULL),('HM-0010-1','HH-2026-0010','Dennis','Valderama','Santos','1987-08-14',1,1,1,0,NULL,2,26,NULL,0,NULL,0,0,0,NULL,NULL,'Dennis Valderama Santos','M','Male','Head','Married',NULL,'Vocational','adult',NULL),('HM-0010-2','HH-2026-0010','Carmela','Diaz','Santos','1990-12-03',2,2,0,0,NULL,2,36,3,0,NULL,0,0,0,NULL,NULL,'Carmela Diaz Santos','F','Female','Spouse','Married',NULL,'College','adult',NULL),('HM-0011-1','HH-2026-0011','Antonio','Cruz','Salcedo','1975-06-19',1,1,1,0,NULL,2,22,3,0,NULL,1,0,0,NULL,NULL,'Antonio Cruz Salcedo','M','Male','Head','Married',NULL,'College','pwd',NULL),('HM-0011-2','HH-2026-0011','Luisa','Perez','Salcedo','1977-04-25',2,2,0,0,NULL,2,25,3,0,NULL,0,0,0,NULL,NULL,'Luisa Perez Salcedo','F','Female','Spouse','Married',NULL,'College','adult',NULL),('HM-0012-1','HH-2026-0012','Marites','Gomez','Castro','1994-02-11',2,1,1,0,NULL,1,34,3,0,NULL,0,0,1,NULL,NULL,'Marites Gomez Castro','F','Female','Head','Single',NULL,'College','adult',NULL),('HM-0012-2','HH-2026-0012','Joshua','Gomez','Castro','2020-05-16',1,3,0,0,NULL,1,8,1,0,NULL,0,0,0,NULL,NULL,'Joshua Gomez Castro','M','Male','Child','Single',NULL,'Elementary','child',NULL),('HM-0013-1','HH-2026-0013','Luis','Castro','Villanueva','1982-03-24',1,1,1,0,NULL,2,42,3,0,NULL,1,0,0,NULL,NULL,'Luis Castro Villanueva','M','Male','Head','Married',NULL,'College','pwd',NULL),('HM-0013-2','HH-2026-0013','Elena','Morales','Villanueva','1985-09-17',2,2,0,0,NULL,2,43,3,0,NULL,0,0,0,NULL,NULL,'Elena Morales Villanueva','F','Female','Spouse','Married',NULL,'College','adult',NULL),('HM-0014-1','HH-2026-0014','Patricia','Santiago','Lopez','1993-05-18',2,1,1,0,NULL,1,5,3,0,NULL,0,0,0,NULL,NULL,'Patricia Santiago Lopez','F','Female','Head','Single',NULL,'College','adult',NULL),('HM-0014-2','HH-2026-0014','Sofia','Santiago','Lopez','2021-08-30',2,3,0,0,NULL,1,35,1,0,NULL,0,0,0,NULL,NULL,'Sofia Santiago Lopez','F','Female','Child','Single',NULL,'Elementary','child',NULL),('HM-2026-KRRXQQ','HH-2026-0007','Klint','Mendoza','Flores','2008-06-10',1,8,0,0,NULL,1,NULL,NULL,NULL,NULL,0,0,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `household_members` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `household_mobile_notifications`
--

DROP TABLE IF EXISTS `household_mobile_notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `household_mobile_notifications` (
  `notification_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `household_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `type` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(180) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`notification_id`),
  KEY `household_mobile_notifications_household_id_created_at_index` (`household_id`,`created_at`),
  CONSTRAINT `resq_de2d65f74bfa2dd0_fk` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `household_mobile_notifications`
--

LOCK TABLES `household_mobile_notifications` WRITE;
/*!40000 ALTER TABLE `household_mobile_notifications` DISABLE KEYS */;
INSERT INTO `household_mobile_notifications` VALUES (1,'HH-2026-0009','trusted_household_request_accepted','Trusted household request accepted','Your trusted household request was accepted.','TH-20261107-IPTH2',NULL,'2026-11-07 07:05:16','2026-11-07 07:05:16');
/*!40000 ALTER TABLE `household_mobile_notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `household_status_logs`
--

DROP TABLE IF EXISTS `household_status_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `household_status_logs`
--

LOCK TABLES `household_status_logs` WRITE;
/*!40000 ALTER TABLE `household_status_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `household_status_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `household_statuses`
--

DROP TABLE IF EXISTS `household_statuses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `household_statuses` (
  `status_id` int NOT NULL,
  `status_key` varchar(50) DEFAULT NULL,
  `status_label` varchar(100) DEFAULT NULL,
  `severity_rank` tinyint unsigned NOT NULL DEFAULT '0',
  `requires_rescue` tinyint(1) NOT NULL DEFAULT '0',
  `color_hex` varchar(7) DEFAULT NULL,
  `sort_order` smallint unsigned NOT NULL DEFAULT '999',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `safety_basis` varchar(6) DEFAULT NULL,
  PRIMARY KEY (`status_id`),
  UNIQUE KEY `uk_household_status_key` (`status_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `household_statuses`
--

LOCK TABLES `household_statuses` WRITE;
/*!40000 ALTER TABLE `household_statuses` DISABLE KEYS */;
INSERT INTO `household_statuses` VALUES (1,'safe','Safe',0,0,NULL,999,1,'safe'),(2,'unsafe','Unsafe',0,0,NULL,999,1,'unsafe'),(3,'needs_help','Needs Help',0,0,NULL,999,1,'unsafe'),(4,'evacuated','Evacuated',0,0,NULL,999,1,'safe'),(5,'test','test',0,0,NULL,999,1,'safe'),(6,'returned','Returned',0,0,NULL,999,1,NULL);
/*!40000 ALTER TABLE `household_statuses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `household_trusted_pins`
--

DROP TABLE IF EXISTS `household_trusted_pins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `household_trusted_pins` (
  `household_id` varchar(255) NOT NULL,
  `pin_hash` varchar(255) NOT NULL,
  `updated_by_user_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`household_id`),
  CONSTRAINT `fk_htp_household` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `household_trusted_pins`
--

LOCK TABLES `household_trusted_pins` WRITE;
/*!40000 ALTER TABLE `household_trusted_pins` DISABLE KEYS */;
INSERT INTO `household_trusted_pins` VALUES ('HH-2026-0012','$2y$12$calXqtjCmGadoMeLcxaNBO36QUG.1176aEmFVtOTPNU5YORlJFgFK','6ac99fba-23a9-41ce-bfab-a0e3068f7dd9','2026-11-07 07:02:34','2026-11-07 07:02:34');
/*!40000 ALTER TABLE `household_trusted_pins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `households`
--

DROP TABLE IF EXISTS `households`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `login_user_id` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`household_id`),
  UNIQUE KEY `uk_households_code` (`household_code`),
  KEY `idx_households_address` (`address_id`),
  KEY `idx_households_created_by` (`created_by`),
  KEY `idx_households_login_user` (`login_user_id`),
  KEY `idx_households_deleted` (`deleted_at`),
  CONSTRAINT `fk_households_address` FOREIGN KEY (`address_id`) REFERENCES `addresses` (`address_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_households_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_households_login_user` FOREIGN KEY (`login_user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `households`
--

LOCK TABLES `households` WRITE;
/*!40000 ALTER TABLE `households` DISABLE KEYS */;
INSERT INTO `households` VALUES ('HH-2026-0001',NULL,NULL,'Dela Cruz Household','juandelacruz.hh01@example.com',2,'SUP-2026-SUPER1',37,'09171234501','09181234501','2026-10-31 02:46:29','2026-10-31 02:46:35',NULL,NULL),('HH-2026-0002',NULL,NULL,'Reyes Household','gabrielreyes.hh02@example.com',2,'SUP-2026-SUPER1',38,'09171234502','09181234502','2026-10-31 02:46:37','2026-10-31 02:46:41',NULL,NULL),('HH-2026-0003',NULL,NULL,'Padilla Household','pedropadilla.hh03@example.com',2,'SUP-2026-SUPER1',39,'09171234503','09181234503','2026-10-31 02:46:44','2026-10-31 02:46:48',NULL,NULL),('HH-2026-0004',NULL,NULL,'Torres Household','anatorres.hh04@example.com',2,'SUP-2026-SUPER1',40,'09171234504','09181234504','2026-10-31 02:46:51','2026-10-31 02:46:55',NULL,NULL),('HH-2026-0005',NULL,NULL,'Navarro Household','renatonavarro.hh05@example.com',2,'SUP-2026-SUPER1',41,'09171234505','09181234505','2026-10-31 02:46:58','2026-10-31 02:47:03',NULL,NULL),('HH-2026-0006',NULL,NULL,'Mercado Household','robertomercado.hh06@example.com',2,'SUP-2026-SUPER1',42,'09171234506','09181234506','2026-10-31 02:47:05','2026-10-31 02:47:09',NULL,NULL),('HH-2026-0007',NULL,NULL,'Flores Household','rosaflores.hh07@example.com',2,'SUP-2026-SUPER1',43,'09171234507','09181234507','2026-10-31 02:47:12','2026-10-31 02:47:15',NULL,NULL),('HH-2026-0008',NULL,NULL,'Gonzales Household','carlosgonzales.hh08@example.com',2,'SUP-2026-SUPER1',44,'09171234508','09181234508','2026-10-31 02:47:18','2026-10-31 02:47:21',NULL,NULL),('HH-2026-0009',NULL,NULL,'Del Rosario Household','teresadelrosario.hh08@example.com',2,'SUP-2026-SUPER1',45,'09171234509','09181234509','2026-10-31 02:47:29','2026-10-31 02:47:33',NULL,'c60cf187-612d-4ea8-87f7-71a6486bb7b2'),('HH-2026-0010',NULL,NULL,'Santos Household','dennissantos.hh10@example.com',2,'SUP-2026-SUPER1',46,'09171234510','09181234510','2026-10-31 02:47:35','2026-10-31 02:47:40',NULL,NULL),('HH-2026-0011',NULL,NULL,'Salcedo Household','antoniosalcedo.hh11@example.com',2,'SUP-2026-SUPER1',47,'09171234511','09181234511','2026-10-31 02:47:43','2026-10-31 02:47:48',NULL,NULL),('HH-2026-0012',NULL,NULL,'Castro Household','maritescastro.hh12@example.com',2,'SUP-2026-SUPER1',48,'09171234512','09181234512','2026-10-31 02:47:52','2026-10-31 02:47:56',NULL,'450dbcd5-5da8-4898-a25c-a9fc15848b09'),('HH-2026-0013',NULL,NULL,'Villanueva Household','luisvillanueva.hh13@example.com',2,'SUP-2026-SUPER1',49,'09171234513','09181234513','2026-10-31 02:47:59','2026-10-31 02:48:03',NULL,NULL),('HH-2026-0014',NULL,NULL,'Lopez Household','patricialopez.hh14@example.com',2,'SUP-2026-SUPER1',50,'09171234514','09181234514','2026-10-31 02:48:06','2026-10-31 02:48:11',NULL,NULL);
/*!40000 ALTER TABLE `households` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hq_field_reports`
--

DROP TABLE IF EXISTS `hq_field_reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hq_field_reports`
--

LOCK TABLES `hq_field_reports` WRITE;
/*!40000 ALTER TABLE `hq_field_reports` DISABLE KEYS */;
/*!40000 ALTER TABLE `hq_field_reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `import_logs`
--

DROP TABLE IF EXISTS `import_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `import_logs`
--

LOCK TABLES `import_logs` WRITE;
/*!40000 ALTER TABLE `import_logs` DISABLE KEYS */;
INSERT INTO `import_logs` VALUES (1,1,2,NULL,'success',NULL,'2026-10-31 02:46:34','2026-10-31 02:46:34'),(2,1,3,NULL,'success',NULL,'2026-10-31 02:46:35','2026-10-31 02:46:35'),(3,1,4,NULL,'success',NULL,'2026-10-31 02:46:40','2026-10-31 02:46:40'),(4,1,5,NULL,'success',NULL,'2026-10-31 02:46:42','2026-10-31 02:46:42'),(5,1,6,NULL,'success',NULL,'2026-10-31 02:46:47','2026-10-31 02:46:47'),(6,1,7,NULL,'success',NULL,'2026-10-31 02:46:49','2026-10-31 02:46:49'),(7,1,8,NULL,'success',NULL,'2026-10-31 02:46:54','2026-10-31 02:46:54'),(8,1,9,NULL,'success',NULL,'2026-10-31 02:46:56','2026-10-31 02:46:56'),(9,1,10,NULL,'success',NULL,'2026-10-31 02:47:02','2026-10-31 02:47:02'),(10,1,11,NULL,'success',NULL,'2026-10-31 02:47:03','2026-10-31 02:47:03'),(11,1,12,NULL,'success',NULL,'2026-10-31 02:47:08','2026-10-31 02:47:08'),(12,1,13,NULL,'success',NULL,'2026-10-31 02:47:10','2026-10-31 02:47:10'),(13,1,14,NULL,'success',NULL,'2026-10-31 02:47:15','2026-10-31 02:47:15'),(14,1,15,NULL,'success',NULL,'2026-10-31 02:47:16','2026-10-31 02:47:16'),(15,1,16,NULL,'success',NULL,'2026-10-31 02:47:20','2026-10-31 02:47:20'),(16,1,17,NULL,'success',NULL,'2026-10-31 02:47:27','2026-10-31 02:47:27'),(17,1,18,NULL,'success',NULL,'2026-10-31 02:47:32','2026-10-31 02:47:32'),(18,1,19,NULL,'success',NULL,'2026-10-31 02:47:33','2026-10-31 02:47:33'),(19,1,20,NULL,'success',NULL,'2026-10-31 02:47:39','2026-10-31 02:47:39'),(20,1,21,NULL,'success',NULL,'2026-10-31 02:47:41','2026-10-31 02:47:41'),(21,1,22,NULL,'success',NULL,'2026-10-31 02:47:47','2026-10-31 02:47:47'),(22,1,23,NULL,'success',NULL,'2026-10-31 02:47:49','2026-10-31 02:47:49'),(23,1,24,NULL,'success',NULL,'2026-10-31 02:47:55','2026-10-31 02:47:55'),(24,1,25,NULL,'success',NULL,'2026-10-31 02:47:57','2026-10-31 02:47:57'),(25,1,26,NULL,'success',NULL,'2026-10-31 02:48:02','2026-10-31 02:48:02'),(26,1,27,NULL,'success',NULL,'2026-10-31 02:48:04','2026-10-31 02:48:04'),(27,1,28,NULL,'success',NULL,'2026-10-31 02:48:10','2026-10-31 02:48:10'),(28,1,29,NULL,'success',NULL,'2026-10-31 02:48:11','2026-10-31 02:48:11'),(29,2,2,NULL,'failed','Row 2: This household ID already exists. Please use a different ID.','2026-10-31 02:49:41','2026-10-31 02:49:41'),(30,2,3,NULL,'failed','Unable to import this row due to a data or database error.','2026-10-31 02:49:42','2026-10-31 02:49:42'),(31,2,4,NULL,'failed','Row 4: This household ID already exists. Please use a different ID.','2026-10-31 02:49:46','2026-10-31 02:49:46'),(32,2,5,NULL,'failed','Unable to import this row due to a data or database error.','2026-10-31 02:49:48','2026-10-31 02:49:48'),(33,2,6,NULL,'failed','Row 6: This household ID already exists. Please use a different ID.','2026-10-31 02:49:49','2026-10-31 02:49:49'),(34,2,7,NULL,'failed','Unable to import this row due to a data or database error.','2026-10-31 02:49:51','2026-10-31 02:49:51'),(35,2,8,NULL,'failed','Row 8: This household ID already exists. Please use a different ID.','2026-10-31 02:49:52','2026-10-31 02:49:52'),(36,2,9,NULL,'failed','Unable to import this row due to a data or database error.','2026-10-31 02:49:54','2026-10-31 02:49:54'),(37,2,10,NULL,'failed','Row 10: This household ID already exists. Please use a different ID.','2026-10-31 02:49:56','2026-10-31 02:49:56'),(38,2,11,NULL,'failed','Unable to import this row due to a data or database error.','2026-10-31 02:49:57','2026-10-31 02:49:57'),(39,2,12,NULL,'failed','Row 12: This household ID already exists. Please use a different ID.','2026-10-31 02:49:59','2026-10-31 02:49:59'),(40,2,13,NULL,'failed','Unable to import this row due to a data or database error.','2026-10-31 02:50:00','2026-10-31 02:50:00'),(41,2,14,NULL,'failed','Row 14: This household ID already exists. Please use a different ID.','2026-10-31 02:50:07','2026-10-31 02:50:07'),(42,2,15,NULL,'failed','Unable to import this row due to a data or database error.','2026-10-31 02:50:08','2026-10-31 02:50:08'),(43,2,16,NULL,'failed','Row 16: This household ID already exists. Please use a different ID.','2026-10-31 02:50:11','2026-10-31 02:50:11'),(44,2,17,NULL,'failed','Unable to import this row due to a data or database error.','2026-10-31 02:50:12','2026-10-31 02:50:12'),(45,2,18,NULL,'failed','Row 18: This household ID already exists. Please use a different ID.','2026-10-31 02:50:13','2026-10-31 02:50:13'),(46,2,19,NULL,'failed','Unable to import this row due to a data or database error.','2026-10-31 02:50:15','2026-10-31 02:50:15'),(47,2,20,NULL,'failed','Row 20: This household ID already exists. Please use a different ID.','2026-10-31 02:50:16','2026-10-31 02:50:16'),(48,2,21,NULL,'failed','Unable to import this row due to a data or database error.','2026-10-31 02:50:18','2026-10-31 02:50:18'),(49,2,22,NULL,'failed','Row 22: This household ID already exists. Please use a different ID.','2026-10-31 02:50:19','2026-10-31 02:50:19'),(50,2,23,NULL,'failed','Unable to import this row due to a data or database error.','2026-10-31 02:50:21','2026-10-31 02:50:21'),(51,2,24,NULL,'failed','Row 24: This household ID already exists. Please use a different ID.','2026-10-31 02:50:22','2026-10-31 02:50:22'),(52,2,25,NULL,'failed','Unable to import this row due to a data or database error.','2026-10-31 02:50:23','2026-10-31 02:50:23'),(53,2,26,NULL,'failed','Row 26: This household ID already exists. Please use a different ID.','2026-10-31 02:50:25','2026-10-31 02:50:25'),(54,2,27,NULL,'failed','Unable to import this row due to a data or database error.','2026-10-31 02:50:26','2026-10-31 02:50:26'),(55,2,28,NULL,'failed','Row 28: This household ID already exists. Please use a different ID.','2026-10-31 02:50:27','2026-10-31 02:50:27'),(56,2,29,NULL,'failed','Unable to import this row due to a data or database error.','2026-10-31 02:50:27','2026-10-31 02:50:27');
/*!40000 ALTER TABLE `import_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incident_archives`
--

DROP TABLE IF EXISTS `incident_archives`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incident_archives`
--

LOCK TABLES `incident_archives` WRITE;
/*!40000 ALTER TABLE `incident_archives` DISABLE KEYS */;
INSERT INTO `incident_archives` VALUES (1,'disaster_event_log','EVT-20261107-7701','disaster_events','EVT-20261107-7701','USR-CHAIR-0001','Closed active event \"BAGYONG ANNA\". Summary: 0/14 households reported; safe total 0; evacuated 0; unsafe 0; status logs 0; dispatch assignments 0; resource requests 0; weather snapshots 1; broadcasts 2; situation reports 0.','2026-11-08 08:45:52','2026-11-08 08:45:52');
/*!40000 ALTER TABLE `incident_archives` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inquiries`
--

DROP TABLE IF EXISTS `inquiries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inquiries` (
  `id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(150) NOT NULL,
  `organization` varchar(150) NOT NULL,
  `email` varchar(255) NOT NULL,
  `message` varchar(100) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inquiries`
--

LOCK TABLES `inquiries` WRITE;
/*!40000 ALTER TABLE `inquiries` DISABLE KEYS */;
/*!40000 ALTER TABLE `inquiries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `landing_inquiries`
--

DROP TABLE IF EXISTS `landing_inquiries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `landing_inquiries`
--

LOCK TABLES `landing_inquiries` WRITE;
/*!40000 ALTER TABLE `landing_inquiries` DISABLE KEYS */;
/*!40000 ALTER TABLE `landing_inquiries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `map_tile_metadata`
--

DROP TABLE IF EXISTS `map_tile_metadata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `map_tile_metadata`
--

LOCK TABLES `map_tile_metadata` WRITE;
/*!40000 ALTER TABLE `map_tile_metadata` DISABLE KEYS */;
/*!40000 ALTER TABLE `map_tile_metadata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mapping_hazard_layers`
--

DROP TABLE IF EXISTS `mapping_hazard_layers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mapping_hazard_layers`
--

LOCK TABLES `mapping_hazard_layers` WRITE;
/*!40000 ALTER TABLE `mapping_hazard_layers` DISABLE KEYS */;
/*!40000 ALTER TABLE `mapping_hazard_layers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `member_disaster_statuses`
--

DROP TABLE IF EXISTS `member_disaster_statuses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `member_disaster_statuses`
--

LOCK TABLES `member_disaster_statuses` WRITE;
/*!40000 ALTER TABLE `member_disaster_statuses` DISABLE KEYS */;
/*!40000 ALTER TABLE `member_disaster_statuses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `member_status_logs`
--

DROP TABLE IF EXISTS `member_status_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `member_status_logs`
--

LOCK TABLES `member_status_logs` WRITE;
/*!40000 ALTER TABLE `member_status_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `member_status_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `member_statuses`
--

DROP TABLE IF EXISTS `member_statuses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `member_statuses`
--

LOCK TABLES `member_statuses` WRITE;
/*!40000 ALTER TABLE `member_statuses` DISABLE KEYS */;
/*!40000 ALTER TABLE `member_statuses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `member_vulnerable_groups`
--

DROP TABLE IF EXISTS `member_vulnerable_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `member_vulnerable_groups` (
  `id` int NOT NULL AUTO_INCREMENT,
  `member_id` varchar(255) DEFAULT NULL,
  `vulnerable_group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_mvg_member_group` (`member_id`,`vulnerable_group_id`),
  KEY `idx_mvg_group` (`vulnerable_group_id`),
  CONSTRAINT `fk_mvg_group` FOREIGN KEY (`vulnerable_group_id`) REFERENCES `vulnerable_groups` (`vulnerable_group_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_mvg_member` FOREIGN KEY (`member_id`) REFERENCES `household_members` (`member_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `member_vulnerable_groups`
--

LOCK TABLES `member_vulnerable_groups` WRITE;
/*!40000 ALTER TABLE `member_vulnerable_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `member_vulnerable_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) DEFAULT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'2026_10_31_000001_finalize_resq_shared_modules',1),(2,'2026_10_31_000002_reconcile_resq_owned_lookup_catalogs',2),(3,'2026_10_31_000003_enforce_consolidated_resq_references',3),(4,'2026_10_31_000004_link_resq_damage_and_audit_actors',4),(5,'2026_11_01_000001_create_disaster_type_severity_catalog',5),(6,'2026_11_01_000002_rank_disaster_severity_keys',6),(7,'2026_11_01_000003_normalize_disaster_severity_keys',7);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notification_channels`
--

DROP TABLE IF EXISTS `notification_channels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notification_channels` (
  `channel_id` int NOT NULL,
  `channel_key` varchar(50) DEFAULT NULL,
  `channel_label` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`channel_id`),
  UNIQUE KEY `uk_notification_channels_key` (`channel_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notification_channels`
--

LOCK TABLES `notification_channels` WRITE;
/*!40000 ALTER TABLE `notification_channels` DISABLE KEYS */;
INSERT INTO `notification_channels` VALUES (1,'sms','SMS'),(2,'push','Push Notification'),(3,'both','SMS & Push');
/*!40000 ALTER TABLE `notification_channels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notification_logs`
--

DROP TABLE IF EXISTS `notification_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notification_logs` (
  `log_id` int NOT NULL AUTO_INCREMENT,
  `notification_id` int NOT NULL,
  `household_id` varchar(255) DEFAULT NULL,
  `channel_id` int NOT NULL,
  `status_id` int NOT NULL,
  `sent_at` datetime DEFAULT NULL,
  `retry_count` int DEFAULT NULL,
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
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notification_logs`
--

LOCK TABLES `notification_logs` WRITE;
/*!40000 ALTER TABLE `notification_logs` DISABLE KEYS */;
INSERT INTO `notification_logs` VALUES (1,6,'HH-2026-0002',1,1,'2026-11-07 15:06:25',NULL,NULL),(2,6,'HH-2026-0003',1,1,'2026-11-07 15:06:27',NULL,NULL),(3,6,'HH-2026-0004',1,1,'2026-11-07 15:06:29',NULL,NULL),(4,6,'HH-2026-0005',1,1,'2026-11-07 15:06:31',NULL,NULL),(5,6,'HH-2026-0006',1,1,'2026-11-07 15:06:33',NULL,NULL),(6,6,'HH-2026-0007',1,1,'2026-11-07 15:06:35',NULL,NULL),(7,6,'HH-2026-0008',1,1,'2026-11-07 15:06:38',NULL,NULL),(8,6,'HH-2026-0009',1,1,'2026-11-07 15:06:40',NULL,NULL),(9,6,'HH-2026-0010',1,1,'2026-11-07 15:06:42',NULL,NULL),(10,6,'HH-2026-0011',1,1,'2026-11-07 15:06:44',NULL,NULL),(11,6,'HH-2026-0012',1,1,'2026-11-07 15:06:46',NULL,NULL),(12,6,'HH-2026-0013',1,1,'2026-11-07 15:06:49',NULL,NULL),(13,6,'HH-2026-0014',1,1,'2026-11-07 15:06:51',NULL,NULL),(14,6,'HH-2026-0009',2,2,NULL,NULL,NULL),(15,6,'HH-2026-0012',2,2,NULL,NULL,NULL),(16,7,'HH-2026-0002',1,1,'2026-11-07 15:07:43',NULL,NULL),(17,7,'HH-2026-0003',1,1,'2026-11-07 15:07:45',NULL,NULL),(18,7,'HH-2026-0004',1,1,'2026-11-07 15:07:47',NULL,NULL),(19,7,'HH-2026-0005',1,1,'2026-11-07 15:07:50',NULL,NULL),(20,7,'HH-2026-0006',1,1,'2026-11-07 15:07:52',NULL,NULL),(21,7,'HH-2026-0007',1,1,'2026-11-07 15:07:54',NULL,NULL),(22,7,'HH-2026-0008',1,1,'2026-11-07 15:07:56',NULL,NULL),(23,7,'HH-2026-0009',1,1,'2026-11-07 15:07:58',NULL,NULL),(24,7,'HH-2026-0010',1,1,'2026-11-07 15:08:00',NULL,NULL),(25,7,'HH-2026-0011',1,1,'2026-11-07 15:08:03',NULL,NULL),(26,7,'HH-2026-0012',1,1,'2026-11-07 15:08:05',NULL,NULL),(27,7,'HH-2026-0013',1,1,'2026-11-07 15:08:07',NULL,NULL),(28,7,'HH-2026-0014',1,1,'2026-11-07 15:08:09',NULL,NULL),(29,7,'HH-2026-0009',2,2,NULL,NULL,NULL),(30,7,'HH-2026-0012',2,2,NULL,NULL,NULL),(46,10,'HH-2026-0002',1,1,'2026-11-08 03:00:52',NULL,NULL);
/*!40000 ALTER TABLE `notification_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notification_recipients`
--

DROP TABLE IF EXISTS `notification_recipients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notification_recipients` (
  `id` int NOT NULL AUTO_INCREMENT,
  `notification_id` int NOT NULL,
  `household_id` varchar(255) DEFAULT NULL,
  `read_at` datetime DEFAULT NULL,
  `acknowledged_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_notif_recip_notif_hh` (`notification_id`,`household_id`),
  KEY `idx_notif_recip_household` (`household_id`),
  CONSTRAINT `fk_notif_recip_household` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_notif_recip_notif` FOREIGN KEY (`notification_id`) REFERENCES `notifications` (`notif_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=95 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notification_recipients`
--

LOCK TABLES `notification_recipients` WRITE;
/*!40000 ALTER TABLE `notification_recipients` DISABLE KEYS */;
INSERT INTO `notification_recipients` VALUES (1,3,'HH-2026-0001',NULL,NULL),(2,3,'HH-2026-0002',NULL,NULL),(3,3,'HH-2026-0003',NULL,NULL),(4,3,'HH-2026-0004',NULL,NULL),(5,3,'HH-2026-0005',NULL,NULL),(6,3,'HH-2026-0006',NULL,NULL),(7,3,'HH-2026-0007',NULL,NULL),(8,3,'HH-2026-0008',NULL,NULL),(9,3,'HH-2026-0009',NULL,NULL),(10,3,'HH-2026-0010',NULL,NULL),(11,3,'HH-2026-0011',NULL,NULL),(12,3,'HH-2026-0012',NULL,NULL),(13,3,'HH-2026-0013',NULL,NULL),(14,3,'HH-2026-0014',NULL,NULL),(15,4,'HH-2026-0001',NULL,NULL),(16,4,'HH-2026-0002',NULL,NULL),(17,4,'HH-2026-0003',NULL,NULL),(18,4,'HH-2026-0004',NULL,NULL),(19,4,'HH-2026-0005',NULL,NULL),(20,4,'HH-2026-0006',NULL,NULL),(21,4,'HH-2026-0007',NULL,NULL),(22,4,'HH-2026-0008',NULL,NULL),(23,4,'HH-2026-0009',NULL,NULL),(24,4,'HH-2026-0010',NULL,NULL),(25,4,'HH-2026-0011',NULL,NULL),(26,4,'HH-2026-0012',NULL,NULL),(27,4,'HH-2026-0013',NULL,NULL),(28,4,'HH-2026-0014',NULL,NULL),(29,5,'HH-2026-0001',NULL,NULL),(30,5,'HH-2026-0002',NULL,NULL),(31,5,'HH-2026-0003',NULL,NULL),(32,5,'HH-2026-0004',NULL,NULL),(33,5,'HH-2026-0005',NULL,NULL),(34,5,'HH-2026-0006',NULL,NULL),(35,5,'HH-2026-0007',NULL,NULL),(36,5,'HH-2026-0008',NULL,NULL),(37,5,'HH-2026-0009',NULL,NULL),(38,5,'HH-2026-0010',NULL,NULL),(39,5,'HH-2026-0011',NULL,NULL),(40,5,'HH-2026-0012',NULL,NULL),(41,5,'HH-2026-0013',NULL,NULL),(42,5,'HH-2026-0014',NULL,NULL),(43,6,'HH-2026-0002',NULL,NULL),(44,6,'HH-2026-0003',NULL,NULL),(45,6,'HH-2026-0004',NULL,NULL),(46,6,'HH-2026-0005',NULL,NULL),(47,6,'HH-2026-0006',NULL,NULL),(48,6,'HH-2026-0007',NULL,NULL),(49,6,'HH-2026-0008',NULL,NULL),(50,6,'HH-2026-0009',NULL,NULL),(51,6,'HH-2026-0010',NULL,NULL),(52,6,'HH-2026-0011',NULL,NULL),(53,6,'HH-2026-0012',NULL,NULL),(54,6,'HH-2026-0013',NULL,NULL),(55,6,'HH-2026-0014',NULL,NULL),(56,7,'HH-2026-0002',NULL,NULL),(57,7,'HH-2026-0003',NULL,NULL),(58,7,'HH-2026-0004',NULL,NULL),(59,7,'HH-2026-0005',NULL,NULL),(60,7,'HH-2026-0006',NULL,NULL),(61,7,'HH-2026-0007',NULL,NULL),(62,7,'HH-2026-0008',NULL,NULL),(63,7,'HH-2026-0009',NULL,NULL),(64,7,'HH-2026-0010',NULL,NULL),(65,7,'HH-2026-0011',NULL,NULL),(66,7,'HH-2026-0012',NULL,NULL),(67,7,'HH-2026-0013',NULL,NULL),(68,7,'HH-2026-0014',NULL,NULL),(82,10,'HH-2026-0002',NULL,NULL),(83,10,'HH-2026-0003',NULL,NULL),(84,10,'HH-2026-0004',NULL,NULL),(85,10,'HH-2026-0005',NULL,NULL),(86,10,'HH-2026-0006',NULL,NULL),(87,10,'HH-2026-0007',NULL,NULL),(88,10,'HH-2026-0008',NULL,NULL),(89,10,'HH-2026-0009',NULL,NULL),(90,10,'HH-2026-0010',NULL,NULL),(91,10,'HH-2026-0011',NULL,NULL),(92,10,'HH-2026-0012',NULL,NULL),(93,10,'HH-2026-0013',NULL,NULL),(94,10,'HH-2026-0014',NULL,NULL);
/*!40000 ALTER TABLE `notification_recipients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notification_statuses`
--

DROP TABLE IF EXISTS `notification_statuses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notification_statuses` (
  `status_id` int NOT NULL,
  `status_key` varchar(50) DEFAULT NULL,
  `status_label` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`status_id`),
  UNIQUE KEY `uk_notification_statuses_key` (`status_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notification_statuses`
--

LOCK TABLES `notification_statuses` WRITE;
/*!40000 ALTER TABLE `notification_statuses` DISABLE KEYS */;
INSERT INTO `notification_statuses` VALUES (1,'sent','Sent'),(2,'failed','Failed'),(3,'pending','Pending'),(4,'scheduled','Scheduled'),(5,'cancelled','Cancelled');
/*!40000 ALTER TABLE `notification_statuses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `notif_id` int NOT NULL AUTO_INCREMENT,
  `message` text,
  `sent_by` varchar(255) DEFAULT NULL,
  `evacuation_event_id` varchar(255) DEFAULT NULL,
  `evacuation_center_id` varchar(255) DEFAULT NULL,
  `scheduled_at` datetime DEFAULT NULL,
  `is_recurring` tinyint(1) DEFAULT NULL,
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
  `advisory_source` varchar(16) DEFAULT NULL,
  `advisory_fingerprint` varchar(64) DEFAULT NULL,
  `advisory_title` varchar(255) DEFAULT NULL,
  `advisory_source_url` text,
  PRIMARY KEY (`notif_id`),
  UNIQUE KEY `resq_advisory_fingerprint_unique` (`advisory_fingerprint`),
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
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (1,'TO THE LEFT TO THE RIGHT','USR-CHAIR-0001',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-07 14:26:38','onesignal','sent','barangay_wide','broadcast-1','9049589b-6e70-4dae-9234-b3a6aa40f009','[\"9049589b-6e70-4dae-9234-b3a6aa40f009\"]',NULL,NULL,NULL,NULL,NULL),(2,'TO THE LEFT TO THE RIGHT - updated','USR-CHAIR-0001',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-07 14:43:07','onesignal','sent','barangay_wide','broadcast-2','20e91479-232a-447c-b068-43db41d8844c','[\"20e91479-232a-447c-b068-43db41d8844c\"]',NULL,NULL,NULL,NULL,NULL),(3,'EVATRACK ADVISORY: Evacuation Center Status & Redirection Directive.\n\nRECOMMENDED SHELTERS: Please proceed to Mambaling Barangay Gymnasium / Covered Court (0% occupied, space available), Mambaling Barangay Hall (0% occupied, space available), Alaska Elementary School (0% occupied, space available).','EAD-2026-ADMIN1','EVT-20261107-7701',NULL,NULL,0,NULL,NULL,NULL,'2026-11-07 14:59:18','push','pending','all',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(4,'EVATRACK ADVISORY: Evacuation Center Status & Redirection Directive.\n\nRECOMMENDED SHELTERS: Please proceed to Mambaling Barangay Gymnasium / Covered Court (0% occupied, space available), Mambaling Barangay Hall (0% occupied, space available), Alaska Elementary School (0% occupied, space available).','EAD-2026-ADMIN1','EVT-20261107-7701',NULL,NULL,0,NULL,NULL,NULL,'2026-11-07 14:59:28','push','pending','all',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(5,'EVATRACK ADVISORY: Evacuation Center Status & Redirection Directive.\n\nRECOMMENDED SHELTERS: Please proceed to Mambaling Barangay Gymnasium / Covered Court (0% occupied, space available), Mambaling Barangay Hall (0% occupied, space available), Alaska Elementary School (0% occupied, space available).','EAD-2026-ADMIN1','EVT-20261107-7701',NULL,NULL,0,NULL,NULL,NULL,'2026-11-07 15:00:28','both','pending','all',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(6,'EVATRACK ADVISORY: Evacuation Center Status & Redirection Directive.\n\nRECOMMENDED SHELTERS: Please proceed to Mambaling Barangay Gymnasium / Covered Court (0% occupied, space available), Mambaling Barangay Hall (0% occupied, space available), Alaska Elementary School (0% occupied, space available).','EAD-2026-ADMIN1','EVT-20261107-7701',NULL,NULL,0,NULL,NULL,NULL,'2026-11-07 15:06:22','both','sent','not_evacuated',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(7,'EVATRACK ADVISORY: Evacuation Center Status & Redirection Directive.\n\nRECOMMENDED SHELTERS: Please proceed to Mambaling Barangay Gymnasium / Covered Court (0% occupied, space available), Mambaling Barangay Hall (0% occupied, space available), Alaska Elementary School (0% occupied, space available).','EAD-2026-ADMIN1','EVT-20261107-7701',NULL,NULL,0,NULL,NULL,NULL,'2026-11-07 15:07:41','both','sent','not_evacuated',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(8,'ipa gawas inyong balay','USR-CHAIR-0001',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-08 10:33:02','onesignal','sent','selected_puroks','broadcast-3','63c52ac0-5897-46f4-8c8b-6e5db7d6f9c7','[\"63c52ac0-5897-46f4-8c8b-6e5db7d6f9c7\"]',NULL,NULL,NULL,NULL,NULL),(10,'Naay Sunog','EAD-2026-ADMIN1','EVT-20261108-9791',NULL,NULL,0,NULL,NULL,NULL,'2026-11-08 03:00:24','both','pending','not_evacuated',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `occupations`
--

DROP TABLE IF EXISTS `occupations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `occupations` (
  `occuaption_id` int NOT NULL,
  `occupation_id` int GENERATED ALWAYS AS (`occuaption_id`) VIRTUAL COMMENT 'Clean alias for misspelled occuaption_id',
  `occupation_name` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`occuaption_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `occupations`
--

LOCK TABLES `occupations` WRITE;
/*!40000 ALTER TABLE `occupations` DISABLE KEYS */;
INSERT INTO `occupations` (`occuaption_id`, `occupation_name`) VALUES (2,'Engineer'),(3,'Farmer'),(4,'Tricycle Driver'),(5,'Nurse'),(6,'Researcher'),(7,'Housewife'),(8,'student'),(9,'Software Engineer'),(10,'N/A'),(11,'Carpenter'),(12,'Vendor'),(13,'Fisherman'),(14,'Accountant'),(15,'Dressmaker'),(16,'Driver'),(17,'Electrician'),(18,'Mechanic'),(19,'Sales Agent'),(20,'Construction Worker'),(21,'Clerk'),(22,'Security Guard'),(23,'Laundry Worker'),(24,'IT Specialist'),(25,'Cook'),(26,'Plumber'),(27,'Store Manager'),(28,'Retired'),(29,'Teacher'),(30,'Freelancer'),(31,'Online Seller'),(32,'IT Developer'),(33,'Actress'),(34,'Call Center Agent'),(35,'None'),(36,'Cashier'),(37,'Sari-Sari Store Owner'),(38,'IT Support'),(39,'Pensioner'),(40,'Homemaker'),(41,'Baker'),(42,'Technician'),(43,'Tailor'),(44,'IT Professional');
/*!40000 ALTER TABLE `occupations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `offline_packs`
--

DROP TABLE IF EXISTS `offline_packs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `offline_packs`
--

LOCK TABLES `offline_packs` WRITE;
/*!40000 ALTER TABLE `offline_packs` DISABLE KEYS */;
/*!40000 ALTER TABLE `offline_packs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `operational_sequences`
--

DROP TABLE IF EXISTS `operational_sequences`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `operational_sequences` (
  `sequence_key` varchar(255) NOT NULL,
  `next_value` bigint unsigned NOT NULL,
  `sequence_prefix` varchar(120) DEFAULT NULL,
  PRIMARY KEY (`sequence_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `operational_sequences`
--

LOCK TABLES `operational_sequences` WRITE;
/*!40000 ALTER TABLE `operational_sequences` DISABLE KEYS */;
INSERT INTO `operational_sequences` VALUES ('incident_archives',2,NULL),('numeric_device_tokens',11,NULL),('numeric_device_tracking_logs',13,NULL),('numeric_disaster_broadcasts',4,NULL),('numeric_geotagged_locations',3,NULL),('numeric_situation_reports',2,NULL),('sitrep-series:20261108',8,NULL),('sitrep-series:global',2,NULL);
/*!40000 ALTER TABLE `operational_sequences` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_requests`
--

DROP TABLE IF EXISTS `password_reset_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_requests`
--

LOCK TABLES `password_reset_requests` WRITE;
/*!40000 ALTER TABLE `password_reset_requests` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
) ENGINE=InnoDB AUTO_INCREMENT=83 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
INSERT INTO `personal_access_tokens` VALUES (22,'USR-CHAIR-0001','App\\Models\\User','resqperation-web','e39e79facb4f81071e28bd2dcf359fbc7e2875214700c2b9341b4e187d46365e','[\"*\"]','2026-11-07 06:50:51',NULL,'2026-11-07 06:00:01','2026-11-07 06:50:51'),(25,'USR-SRR-200000','App\\Models\\User','mobile-device:rescuer-1793723756986-655506480d0b5c','3e8548aa94ac4b04ed04b3d03ee67ce88d812eb7058c2ac156535e3eb7f65042','[\"mobile:rescuer\",\"team:1\"]','2026-11-07 06:39:36',NULL,'2026-11-07 06:20:13','2026-11-07 06:39:36'),(26,'EPE-2026-JKSM7O','App\\Domains\\Authentication\\Models\\User','api-token','7650f2729ed4a1471d5050ac48a50803f5fa2a3538c0320186ab161d423578dc','[\"*\"]','2026-11-07 20:10:30',NULL,'2026-11-06 22:23:06','2026-11-07 20:10:30'),(28,'USR-SRR-200001','App\\Models\\User','mobile-device:rescuer-1794033651367-eda6f030a73718','a185640f9cb84007e6cc5f6a16c1e332915244ac354da6f0c85babf2cd4d6fde','[\"mobile:rescuer\",\"team:1\"]','2026-11-07 06:43:51',NULL,'2026-11-07 06:40:54','2026-11-07 06:43:51'),(29,'USR-CHAIR-0001','App\\Models\\User','resqperation-web','7685f79d8f23fb5027a78e060b2a7e291f15ca77047e02f7da4c21b9b722c2de','[\"*\"]','2026-11-07 06:53:04',NULL,'2026-11-07 06:45:51','2026-11-07 06:53:04'),(30,'USR-CHAIR-0001','App\\Models\\User','resqperation-web','a4fe2d8842b617a41fdde614fe9daedb7b3825e9b830d04bc77258420c7b2183','[\"*\"]',NULL,NULL,'2026-11-07 06:51:09','2026-11-07 06:51:09'),(31,'USR-CHAIR-0001','App\\Models\\User','resqperation-web','a15ffceb01c2d1df118b257088507764658c83a095f0757bda7869d4c409e7fc','[\"*\"]','2026-11-07 06:53:37',NULL,'2026-11-07 06:51:24','2026-11-07 06:53:37'),(32,'USR-CHAIR-0001','App\\Models\\User','resqperation-web','a59283e96f71ee99cda0f9c615ccbdeb250e1395b475b0589503ec0d3e61f6e3','[\"*\"]',NULL,NULL,'2026-11-07 06:53:39','2026-11-07 06:53:39'),(34,'696c4ed4-679a-4dfa-ae3e-3ccdb2a4eb05','App\\Models\\User','household-device:hh-1794034544990-a37a79d95f5c9','2e5eb784cae623e4c4b3788d16f6422d7bfefc9c219d03ef2eaf1693c4f0ef15','[\"*\"]','2026-11-08 11:49:50',NULL,'2026-11-07 06:57:48','2026-11-08 11:49:50'),(36,'6ac99fba-23a9-41ce-bfab-a0e3068f7dd9','App\\Models\\User','household-device:hh-1794032868217-39cf52f0903d12','0e9591770d9a744ad48e9e1b38b95253e0f50bcfca674c249f17f4fbe9e02049','[\"*\"]','2026-11-07 07:29:41',NULL,'2026-11-07 06:59:11','2026-11-07 07:29:41'),(37,'USR-CHAIR-0001','App\\Models\\User','resqperation-web','ee018f8040a813c6825671f494f8156835cbcd8162d343bc079ad53b9e4f0f7f','[\"*\"]','2026-11-07 07:13:57',NULL,'2026-11-07 07:01:28','2026-11-07 07:13:57'),(38,'USR-CHAIR-0001','App\\Models\\User','resqperation-web','2cc8acbc6b963b7e30d219f524aff42074d0668b9dfe998d368e21b55ae80519','[\"*\"]','2026-11-08 00:51:58',NULL,'2026-11-07 07:14:21','2026-11-08 00:51:58'),(39,'USR-CHAIR-0001','App\\Models\\User','resqperation-web','0e223b51ea35b66257e9c3832c459fef77b7a0f07a93d2fa85f7ccae7fe7be5e','[\"*\"]','2026-11-08 00:49:43',NULL,'2026-11-08 00:47:21','2026-11-08 00:49:43'),(40,'USR-CHAIR-0001','App\\Models\\User','resqperation-web','63ea9a29d8d3978a8332acd63e87aa00038ffb69a7921f970c4c334ed5b3e496','[\"*\"]','2026-11-08 14:43:23',NULL,'2026-11-08 00:56:08','2026-11-08 14:43:23'),(44,'USR-ECM-200000','App\\Models\\User','mobile-device:rescuer-1794128400779-753cd0c14451b8','acc03e0e0234ba2dc9d41e43579a3feece810c591c8400287ca963894139c05e','[\"mobile:rescuer\",\"team:3\"]','2026-11-08 09:09:52',NULL,'2026-11-08 09:00:04','2026-11-08 09:09:52'),(53,'EPE-2026-A7ZGO8','App\\Domains\\Authentication\\Models\\User','api-token','3da58ebb381122a3ea5616c56c97863e94416c17d00d18a746df6ba691b3aab5','[\"*\"]','2026-11-08 06:05:56',NULL,'2026-11-08 03:43:19','2026-11-08 06:05:56'),(58,'USR-ECM-200000','App\\Models\\User','mobile-device:rescuer-1794144469645-e6ce30433aa75','0666e1da8b083b10b7da7930a0de9f4acf52d69eba2cbe79c0df557c94af1dd6','[\"mobile:rescuer\",\"team:3\"]','2026-11-08 13:57:58',NULL,'2026-11-08 13:27:52','2026-11-08 13:57:58'),(73,'696c4ed4-679a-4dfa-ae3e-3ccdb2a4eb05','App\\Models\\User','household-device:hh-1794147084785-04786394723fe0c','accc2983f6819905d369ead9438c93e0d8f1422b73cc40889b0d093e50180acd','[\"*\"]','2026-11-08 14:14:14',NULL,'2026-11-08 14:12:48','2026-11-08 14:14:14'),(75,'SUP-2026-SUPER1','App\\Domains\\Authentication\\Models\\User','api-token','eb813e448ec401ec9205fb82f260b22e3ecfc97f67e35db1a368b98e15d8c688','[\"*\"]','2026-11-08 06:42:39',NULL,'2026-11-08 06:15:08','2026-11-08 06:42:39'),(78,'USR-ECM-200000','App\\Models\\User','resqperation-mobile','defa69a084d743504349bd8e422ba0d97de5df9500bb7c14c2ddb5c8bfea613d','[\"*\"]',NULL,NULL,'2026-11-08 14:17:18','2026-11-08 14:17:18'),(80,'USR-ECM-200000','App\\Models\\User','mobile-device:rescuer-1794147443340-4c90dff90acd','0c94af21a6d9ab20a761ba7c7760f0e777a46f9818b43fa592a2d1d8353ce40d','[\"mobile:rescuer\",\"team:3\"]','2026-11-08 14:25:07',NULL,'2026-11-08 14:17:28','2026-11-08 14:25:07'),(81,'EAD-2026-ADMIN1','App\\Domains\\Authentication\\Models\\User','api-token','442d30ca1a802c4f0bb06b4eec8669640e6534b1afc918f5f8d590fad63e137b','[\"*\"]',NULL,NULL,'2026-11-08 06:19:45','2026-11-08 06:19:45'),(82,'EPE-2026-PERS1','App\\Domains\\Authentication\\Models\\User','api-token','f9395adf5d742b51321777be898c4c0e254e4174f94b965665a7605b239cdae4','[\"*\"]','2026-11-08 06:42:35',NULL,'2026-11-08 06:20:58','2026-11-08 06:42:35');
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `property_damage_levels`
--

DROP TABLE IF EXISTS `property_damage_levels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `property_damage_levels` (
  `damage_key` varchar(80) NOT NULL,
  `label` varchar(255) NOT NULL,
  `sort_order` int unsigned NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`damage_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `property_damage_levels`
--

LOCK TABLES `property_damage_levels` WRITE;
/*!40000 ALTER TABLE `property_damage_levels` DISABLE KEYS */;
INSERT INTO `property_damage_levels` VALUES ('completely_destroyed','Destroyed',3,1),('major_damage','Major',2,1),('minor_damage','Minor',1,1),('no_damage','None',0,1),('not_yet_assessed','Not assessed',4,1);
/*!40000 ALTER TABLE `property_damage_levels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `provinces`
--

DROP TABLE IF EXISTS `provinces`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `provinces`
--

LOCK TABLES `provinces` WRITE;
/*!40000 ALTER TABLE `provinces` DISABLE KEYS */;
INSERT INTO `provinces` VALUES (1,'0722','Cebu',1),(3,NULL,'Bohol',2),(4,NULL,'Iloilo',3),(5,NULL,'Aklan',3),(6,NULL,'Metro Manila',4),(7,NULL,'Davao Del Sur',5),(8,NULL,'Davao Del Norte',5);
/*!40000 ALTER TABLE `provinces` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purok_boundaries`
--

DROP TABLE IF EXISTS `purok_boundaries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purok_boundaries` (
  `purok_id` int NOT NULL,
  `geometry_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `source` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`purok_id`),
  CONSTRAINT `resq_f1a504a4e34ddae2_fk` FOREIGN KEY (`purok_id`) REFERENCES `puroks` (`purok_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purok_boundaries`
--

LOCK TABLES `purok_boundaries` WRITE;
/*!40000 ALTER TABLE `purok_boundaries` DISABLE KEYS */;
/*!40000 ALTER TABLE `purok_boundaries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `puroks`
--

DROP TABLE IF EXISTS `puroks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `puroks` (
  `purok_id` int NOT NULL,
  `purok_name` varchar(100) DEFAULT NULL,
  `sitio_id` int NOT NULL,
  PRIMARY KEY (`purok_id`),
  KEY `idx_puroks_sitio` (`sitio_id`),
  CONSTRAINT `fk_puroks_sitio` FOREIGN KEY (`sitio_id`) REFERENCES `sitios` (`sitio_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `puroks`
--

LOCK TABLES `puroks` WRITE;
/*!40000 ALTER TABLE `puroks` DISABLE KEYS */;
INSERT INTO `puroks` VALUES (1,'Purok 1',1),(2,'Purok 2',1),(3,'Purok 3',1),(4,'Purok 1',2),(5,'Purok 2',2),(6,'Purok 3',2),(7,'Purok 4',2),(8,'Purok 1',3),(9,'Purok 2',3),(10,'Purok 3',3),(11,'Purok 1',4),(12,'Purok 2',4),(13,'Purok 3',4),(14,'Purok 4',4),(15,'Purok 1',5),(16,'Purok 2',5),(17,'Purok 3',5),(18,'Purok 4',5),(19,'Purok 5',5),(20,'Purok 1',6),(21,'Purok 2',6),(22,'Purok 3',6),(23,'Purok 4',6),(24,'Purok 1',7),(25,'Purok 2',7),(26,'Purok 3',7),(27,'Purok 1',8),(28,'Purok 2',8),(29,'Purok 3',8),(30,'Purok 4',8),(31,'Purok 1',9),(32,'Purok 2',9),(33,'Purok 3',9),(34,'Purok 1',10),(35,'Purok 2',10),(36,'Purok 3',10),(37,'Purok 4',10),(38,'Purok 1',11),(39,'Purok 2',11),(40,'Purok 3',11),(41,'Purok 1',12),(42,'Purok 2',12),(43,'Purok 3',12),(44,'Purok 1',13),(45,'Purok 2',13),(46,'Purok 3',13),(47,'Purok 4',13),(48,'Purok 1',14),(49,'Purok 2',14),(50,'Purok 3',14);
/*!40000 ALTER TABLE `puroks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `realtime_outbox`
--

DROP TABLE IF EXISTS `realtime_outbox`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
) ENGINE=InnoDB AUTO_INCREMENT=243 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `realtime_outbox`
--

LOCK TABLES `realtime_outbox` WRITE;
/*!40000 ALTER TABLE `realtime_outbox` DISABLE KEYS */;
INSERT INTO `realtime_outbox` VALUES (3,'[\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:35',NULL),(4,'[\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:36',NULL),(5,'[\"mapping\",\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:36',NULL),(6,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:37',NULL),(7,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:37',NULL),(8,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:38',NULL),(9,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:38',NULL),(10,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:39',NULL),(11,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:39',NULL),(12,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:40',NULL),(13,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:40',NULL),(14,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:40',NULL),(15,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:41',NULL),(16,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:41',NULL),(17,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:42',NULL),(18,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:42',NULL),(19,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:43',NULL),(20,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:43',NULL),(21,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:44',NULL),(22,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:44',NULL),(23,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:44',NULL),(24,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:45',NULL),(25,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:45',NULL),(26,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:46',NULL),(27,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:46',NULL),(28,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:47',NULL),(29,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:47',NULL),(30,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:48',NULL),(31,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:48',NULL),(32,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:48',NULL),(33,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:49',NULL),(34,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:49',NULL),(35,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:50',NULL),(36,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:50',NULL),(37,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:50',NULL),(38,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:51',NULL),(39,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:51',NULL),(40,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:52',NULL),(41,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:52',NULL),(42,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:52',NULL),(43,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:53',NULL),(44,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:53',NULL),(45,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:54',NULL),(46,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:54',NULL),(47,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:55',NULL),(48,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:55',NULL),(49,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:55',NULL),(50,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:56',NULL),(51,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:56',NULL),(52,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:57',NULL),(53,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:57',NULL),(54,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:57',NULL),(55,'[\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:58',NULL),(56,'[\"mapping\",\"dispatch\",\"accounts\"]',1794105200,NULL,NULL,4,'2026-11-07 05:58:58',NULL),(57,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,4,'2026-11-07 06:00:06',NULL),(58,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,4,'2026-11-07 06:00:21',NULL),(59,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,4,'2026-11-07 06:00:46',NULL),(60,'[\"weather\"]',1794105200,NULL,NULL,4,'2026-11-07 06:01:17',NULL),(61,'[\"weather\"]',1794105200,NULL,NULL,4,'2026-11-07 06:03:20',NULL),(62,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,4,'2026-11-07 06:03:23',NULL),(63,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,4,'2026-11-07 06:03:26',NULL),(64,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,4,'2026-11-07 06:04:03',NULL),(65,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,4,'2026-11-07 06:12:26',NULL),(66,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,4,'2026-11-07 06:12:30',NULL),(67,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,4,'2026-11-07 06:12:47',NULL),(68,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,4,'2026-11-07 06:15:46',NULL),(69,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,4,'2026-11-07 06:21:56',NULL),(70,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,4,'2026-11-07 06:22:05',NULL),(71,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,4,'2026-11-07 06:25:06',NULL),(72,'[\"disasters\"]',1794105200,NULL,NULL,4,'2026-11-07 06:26:37',NULL),(73,'[\"disasters\"]',1794105200,NULL,NULL,4,'2026-11-07 06:26:38',NULL),(74,'[\"disasters\"]',1794105200,NULL,NULL,4,'2026-11-07 06:26:41',NULL),(75,'[]',1794105200,NULL,NULL,4,'2026-11-07 06:26:41',NULL),(76,'[\"disasters\"]',1794105200,NULL,NULL,4,'2026-11-07 06:26:41',NULL),(77,'[]',1794105200,NULL,NULL,4,'2026-11-07 06:26:41',NULL),(78,'[\"weather\"]',1794105200,NULL,NULL,3,'2026-11-07 06:28:47',NULL),(79,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,3,'2026-11-07 06:33:49',NULL),(80,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,3,'2026-11-07 06:42:55',NULL),(81,'[\"disasters\"]',1794105200,NULL,NULL,3,'2026-11-07 06:43:07',NULL),(82,'[\"disasters\"]',1794105200,NULL,NULL,3,'2026-11-07 06:43:10',NULL),(83,'[]',1794105200,NULL,NULL,3,'2026-11-07 06:43:10',NULL),(84,'[\"disasters\"]',1794105200,NULL,NULL,3,'2026-11-07 06:43:10',NULL),(85,'[]',1794105200,NULL,NULL,3,'2026-11-07 06:43:10',NULL),(86,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-07 06:45:54',NULL),(87,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-07 06:46:02',NULL),(88,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-07 06:46:13',NULL),(89,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-07 06:46:34',NULL),(90,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-07 06:46:44',NULL),(91,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-07 06:47:17',NULL),(92,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-07 06:47:47',NULL),(93,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-07 06:47:57',NULL),(94,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-07 06:49:18',NULL),(95,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-07 06:49:50',NULL),(96,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-07 06:50:12',NULL),(97,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-07 06:50:21',NULL),(98,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-07 06:50:31',NULL),(99,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-07 06:50:40',NULL),(100,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-07 06:50:59',NULL),(101,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-07 06:51:15',NULL),(102,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-07 06:51:31',NULL),(103,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-07 06:51:37',NULL),(104,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-07 06:51:56',NULL),(105,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-07 06:52:16',NULL),(106,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-07 06:52:54',NULL),(107,'[\"households\",\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-07 06:57:13',NULL),(108,'[\"accounts\"]',1794105200,NULL,NULL,2,'2026-11-07 06:57:42',NULL),(109,'[\"households\",\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-07 06:58:52',NULL),(110,'[\"accounts\"]',1794105200,NULL,NULL,2,'2026-11-07 06:59:09',NULL),(111,'[\"mapping\",\"households\"]',1794105200,NULL,NULL,2,'2026-11-07 07:00:27',NULL),(112,'[]',1794105200,NULL,NULL,2,'2026-11-07 07:00:30',NULL),(113,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-07 07:01:40',NULL),(114,'[\"mapping\",\"households\"]',1794105200,NULL,NULL,2,'2026-11-07 07:02:44',NULL),(115,'[]',1794105200,NULL,NULL,2,'2026-11-07 07:02:46',NULL),(116,'[]',1794105200,NULL,NULL,2,'2026-11-07 07:04:30',NULL),(117,'[]',1794105200,NULL,NULL,2,'2026-11-07 07:05:14',NULL),(118,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-07 07:10:02',NULL),(119,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-07 07:14:28',NULL),(120,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-07 07:14:37',NULL),(185,'[\"disasters\"]',1794105200,NULL,NULL,2,'2026-11-08 00:42:58',NULL),(186,'[\"disasters\"]',1794105200,NULL,NULL,2,'2026-11-08 00:43:01',NULL),(187,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-08 00:43:05',NULL),(188,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-08 00:43:14',NULL),(189,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-08 00:43:39',NULL),(190,'[\"disasters\"]',1794105200,NULL,NULL,2,'2026-11-08 00:45:54',NULL),(191,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-08 00:45:54',NULL),(192,'[\"households\",\"mapping\",\"dispatch\",\"field-reports\"]',1794105200,NULL,NULL,2,'2026-11-08 00:46:03',NULL),(193,'[\"dispatch\",\"mapping\",\"field-reports\"]',1794105200,NULL,NULL,2,'2026-11-08 00:46:04',NULL),(194,'[]',1794105200,NULL,NULL,2,'2026-11-08 00:46:04',NULL),(195,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-08 00:46:04',NULL),(196,'[]',1794105200,NULL,NULL,2,'2026-11-08 00:46:55',NULL),(197,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-08 00:47:32',NULL),(198,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-08 00:47:53',NULL),(199,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-08 00:48:03',NULL),(200,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-08 00:48:10',NULL),(201,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-08 00:56:12',NULL),(202,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-08 00:56:30',NULL),(203,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-08 01:00:01',NULL),(204,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-08 01:00:19',NULL),(205,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-08 01:00:35',NULL),(206,'[\"mapping\",\"dispatch\"]',1794105200,NULL,NULL,2,'2026-11-08 01:00:52',NULL),(207,'[\"disasters\"]',1794105200,NULL,NULL,2,'2026-11-08 02:32:52',NULL),(208,'[\"disasters\"]',1794105200,NULL,NULL,2,'2026-11-08 02:33:02',NULL),(209,'[\"disasters\"]',1794105200,NULL,NULL,1,'2026-11-08 02:33:11',NULL),(210,'[]',1794105200,NULL,NULL,1,'2026-11-08 02:33:12',NULL),(211,'[\"disasters\"]',1794105200,NULL,NULL,1,'2026-11-08 02:33:13',NULL),(212,'[]',1794105200,NULL,NULL,1,'2026-11-08 02:33:13',NULL),(213,'[\"disasters\"]',1794105202,NULL,NULL,0,'2026-11-08 02:33:22',NULL),(214,'[\"mapping\",\"dispatch\"]',1794131951,NULL,NULL,0,'2026-11-08 09:59:11',NULL),(215,'[\"mapping\",\"dispatch\"]',1794131958,NULL,NULL,0,'2026-11-08 09:59:18',NULL),(216,'[\"mapping\",\"dispatch\"]',1794131985,NULL,NULL,0,'2026-11-08 09:59:45',NULL),(217,'[\"weather\"]',1794132177,NULL,NULL,0,'2026-11-08 10:02:57',NULL),(218,'[\"mapping\",\"dispatch\"]',1794132378,NULL,NULL,0,'2026-11-08 10:06:18',NULL),(219,'[\"mapping\",\"dispatch\"]',1794132386,NULL,NULL,0,'2026-11-08 10:06:26',NULL),(220,'[\"mapping\",\"dispatch\"]',1794132411,NULL,NULL,0,'2026-11-08 10:06:51',NULL),(221,'[\"mapping\",\"dispatch\"]',1794132431,NULL,NULL,0,'2026-11-08 10:07:11',NULL),(222,'[\"mapping\",\"dispatch\"]',1794132459,NULL,NULL,0,'2026-11-08 10:07:39',NULL),(223,'[\"mapping\",\"dispatch\"]',1794132719,NULL,NULL,0,'2026-11-08 10:11:59',NULL),(224,'[\"mapping\",\"dispatch\"]',1794140794,NULL,NULL,0,'2026-11-08 12:26:34',NULL),(225,'[\"mapping\",\"dispatch\"]',1794140810,NULL,NULL,0,'2026-11-08 12:26:50',NULL),(226,'[\"mapping\",\"dispatch\"]',1794140950,NULL,NULL,0,'2026-11-08 12:29:10',NULL),(227,'[\"mapping\",\"dispatch\"]',1794142981,NULL,NULL,0,'2026-11-08 13:03:01',NULL),(228,'[\"mapping\",\"dispatch\"]',1794143040,NULL,NULL,0,'2026-11-08 13:04:00',NULL),(229,'[\"mapping\",\"dispatch\"]',1794143052,NULL,NULL,0,'2026-11-08 13:04:12',NULL),(230,'[\"mapping\",\"dispatch\"]',1794143102,NULL,NULL,0,'2026-11-08 13:05:02',NULL),(231,'[\"mapping\",\"dispatch\"]',1794143158,NULL,NULL,0,'2026-11-08 13:05:58',NULL),(232,'[\"mapping\",\"dispatch\"]',1794143231,NULL,NULL,0,'2026-11-08 13:07:11',NULL),(233,'[\"mapping\",\"dispatch\"]',1794143276,NULL,NULL,0,'2026-11-08 13:07:56',NULL),(234,'[\"mapping\",\"dispatch\"]',1794143316,NULL,NULL,0,'2026-11-08 13:08:36',NULL),(235,'[\"mapping\",\"dispatch\"]',1794144115,NULL,NULL,0,'2026-11-08 13:21:55',NULL),(236,'[\"mapping\",\"dispatch\"]',1794144128,NULL,NULL,0,'2026-11-08 13:22:08',NULL),(237,'[\"mapping\",\"dispatch\"]',1794146011,NULL,NULL,0,'2026-11-08 13:53:31',NULL),(238,'[\"mapping\",\"dispatch\"]',1794146049,NULL,NULL,0,'2026-11-08 13:54:09',NULL),(239,'[\"mapping\",\"dispatch\"]',1794146250,NULL,NULL,0,'2026-11-08 13:57:30',NULL),(240,'[\"mapping\",\"dispatch\"]',1794146792,NULL,NULL,0,'2026-11-08 14:06:32',NULL),(241,'[\"mapping\",\"dispatch\"]',1794146856,NULL,NULL,0,'2026-11-08 14:07:36',NULL),(242,'[\"households\",\"mapping\",\"dispatch\"]',1794147151,NULL,NULL,0,'2026-11-08 14:12:31',NULL);
/*!40000 ALTER TABLE `realtime_outbox` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recurrence_types`
--

DROP TABLE IF EXISTS `recurrence_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recurrence_types` (
  `type_id` int NOT NULL AUTO_INCREMENT,
  `type_key` varchar(50) DEFAULT NULL,
  `type_label` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`type_id`),
  UNIQUE KEY `uk_recurrence_types_key` (`type_key`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recurrence_types`
--

LOCK TABLES `recurrence_types` WRITE;
/*!40000 ALTER TABLE `recurrence_types` DISABLE KEYS */;
INSERT INTO `recurrence_types` VALUES (1,'hourly','Hourly'),(2,'daily','Daily'),(3,'weekly','Weekly'),(4,'custom','Custom Interval');
/*!40000 ALTER TABLE `recurrence_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `regions`
--

DROP TABLE IF EXISTS `regions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `regions` (
  `region_id` int NOT NULL,
  `region_code` varchar(20) DEFAULT NULL,
  `region_name` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`region_id`),
  UNIQUE KEY `uk_regions_code` (`region_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `regions`
--

LOCK TABLES `regions` WRITE;
/*!40000 ALTER TABLE `regions` DISABLE KEYS */;
INSERT INTO `regions` VALUES (1,'07','Central Visayas (Region VII)'),(2,NULL,'Central Visayas (Region VII)'),(3,NULL,'Western Visayas (Region VI)'),(4,NULL,'National Capital Region (NCR)'),(5,NULL,'Davao Region (Region XI)');
/*!40000 ALTER TABLE `regions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `relationships`
--

DROP TABLE IF EXISTS `relationships`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `relationships`
--

LOCK TABLES `relationships` WRITE;
/*!40000 ALTER TABLE `relationships` DISABLE KEYS */;
INSERT INTO `relationships` VALUES (1,'head','Head of Household',1,1,1,10,1,'2026-09-19 13:37:57','2026-09-19 13:37:59'),(2,'spouse','Spouse',0,1,1,20,1,'2026-09-19 13:37:57','2026-09-19 13:37:59'),(3,'child','Child',0,0,0,999,1,'2026-09-19 13:37:57','2026-09-19 13:37:57'),(4,'parent','Parent',0,0,0,999,1,'2026-09-19 13:37:57','2026-09-19 13:37:57'),(5,'sibling','Sibling',0,0,0,999,1,'2026-09-19 13:37:57','2026-09-19 13:37:57'),(6,'other','Other Relative',0,0,0,999,1,'2026-09-19 13:37:57','2026-09-19 13:37:57'),(7,'partner','Live-in Partner',0,1,1,25,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(8,'son','Son',0,1,0,31,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(9,'daughter','Daughter',0,1,0,32,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(10,'stepson','Stepson',0,1,0,33,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(11,'stepdaughter','Stepdaughter',0,1,0,34,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(12,'adopted_child','Adopted Child',0,1,0,35,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(13,'foster_child','Foster Child',0,1,0,36,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(14,'father','Father',0,1,1,40,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(15,'mother','Mother',0,1,1,41,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(16,'stepfather','Stepfather',0,1,0,42,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(17,'stepmother','Stepmother',0,1,0,43,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(18,'grandfather','Grandfather',0,0,0,50,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(19,'grandmother','Grandmother',0,0,0,51,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(20,'grandson','Grandson',0,0,0,52,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(21,'granddaughter','Granddaughter',0,0,0,53,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(22,'brother','Brother',0,1,0,60,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(23,'sister','Sister',0,1,0,61,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(24,'brother_in_law','Brother-in-law',0,0,0,62,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(25,'sister_in_law','Sister-in-law',0,0,0,63,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(26,'father_in_law','Father-in-law',0,0,0,64,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(27,'mother_in_law','Mother-in-law',0,0,0,65,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(28,'uncle','Uncle',0,0,0,70,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(29,'aunt','Aunt',0,0,0,71,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(30,'nephew','Nephew',0,0,0,72,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(31,'niece','Niece',0,0,0,73,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(32,'cousin','Cousin',0,0,0,74,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(33,'guardian','Legal Guardian',0,0,1,80,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(34,'ward','Ward / Foster Child',0,0,0,81,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(35,'household_help','Household Help / Kasambahay',0,0,0,90,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(36,'boarder','Boarder / Bedspacer',0,0,0,91,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(37,'other_relative','Other Relative',0,0,0,92,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(38,'non_relative','Non-relative',0,0,0,93,1,'2026-09-19 13:37:59','2026-09-19 13:37:59'),(39,'unknown','Not Specified',0,0,0,999,1,'2026-09-19 13:37:59','2026-09-19 13:37:59');
/*!40000 ALTER TABLE `relationships` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `remembered_devices`
--

DROP TABLE IF EXISTS `remembered_devices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `remembered_devices`
--

LOCK TABLES `remembered_devices` WRITE;
/*!40000 ALTER TABLE `remembered_devices` DISABLE KEYS */;
/*!40000 ALTER TABLE `remembered_devices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `report_idempotency`
--

DROP TABLE IF EXISTS `report_idempotency`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `report_idempotency`
--

LOCK TABLES `report_idempotency` WRITE;
/*!40000 ALTER TABLE `report_idempotency` DISABLE KEYS */;
/*!40000 ALTER TABLE `report_idempotency` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `request_validations`
--

DROP TABLE IF EXISTS `request_validations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `request_validations`
--

LOCK TABLES `request_validations` WRITE;
/*!40000 ALTER TABLE `request_validations` DISABLE KEYS */;
/*!40000 ALTER TABLE `request_validations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rescue_criteria_contact_baselines`
--

DROP TABLE IF EXISTS `rescue_criteria_contact_baselines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rescue_criteria_contact_baselines`
--

LOCK TABLES `rescue_criteria_contact_baselines` WRITE;
/*!40000 ALTER TABLE `rescue_criteria_contact_baselines` DISABLE KEYS */;
/*!40000 ALTER TABLE `rescue_criteria_contact_baselines` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rescue_criteria_line_snapshots`
--

DROP TABLE IF EXISTS `rescue_criteria_line_snapshots`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rescue_criteria_line_snapshots`
--

LOCK TABLES `rescue_criteria_line_snapshots` WRITE;
/*!40000 ALTER TABLE `rescue_criteria_line_snapshots` DISABLE KEYS */;
/*!40000 ALTER TABLE `rescue_criteria_line_snapshots` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rescue_criteria_snapshots`
--

DROP TABLE IF EXISTS `rescue_criteria_snapshots`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rescue_criteria_snapshots`
--

LOCK TABLES `rescue_criteria_snapshots` WRITE;
/*!40000 ALTER TABLE `rescue_criteria_snapshots` DISABLE KEYS */;
/*!40000 ALTER TABLE `rescue_criteria_snapshots` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rescue_priority_settings`
--

DROP TABLE IF EXISTS `rescue_priority_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rescue_priority_settings`
--

LOCK TABLES `rescue_priority_settings` WRITE;
/*!40000 ALTER TABLE `rescue_priority_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `rescue_priority_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rescue_teams`
--

DROP TABLE IF EXISTS `rescue_teams`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rescue_teams`
--

LOCK TABLES `rescue_teams` WRITE;
/*!40000 ALTER TABLE `rescue_teams` DISABLE KEYS */;
INSERT INTO `rescue_teams` VALUES (1,'SRR','Search, Rescue and Retrieval Team','SRR',NULL,2000000,'available','2026-11-03 20:02:59','2026-11-03 20:03:14',NULL,NULL,NULL),(2,'HFAPS','Health, First Aid and Psychosocial Support Team','HFAPS',NULL,2000006,'available','2026-11-03 20:02:59','2026-11-03 20:03:14',NULL,NULL,NULL),(3,'ECM','Evacuation and Camp Management Team','ECM',NULL,2000012,'available','2026-11-03 20:02:59','2026-11-03 20:03:14',NULL,NULL,NULL),(4,'RDT','Relief Distribution Team','RDT',NULL,2000018,'available','2026-11-03 20:02:59','2026-11-03 20:03:15',NULL,NULL,NULL),(5,'CWT','Communication and Warning Team','CWT',NULL,2000024,'available','2026-11-03 20:03:00','2026-11-03 20:03:15',NULL,NULL,NULL),(6,'FMT','Fire Management Team','FMT',NULL,2000030,'available','2026-11-03 20:03:00','2026-11-03 20:03:15',NULL,NULL,NULL),(7,'RDANA','Rapid Damage Assessment and Needs Analysis Team','RDANA',NULL,2000036,'available','2026-11-03 20:03:00','2026-11-03 20:03:15',NULL,NULL,NULL),(8,'SST','Security and Safety Team','SST',NULL,2000042,'available','2026-11-03 20:03:00','2026-11-03 20:03:15',NULL,NULL,NULL),(9,'HQCC','HQ Command Center','HQCC',NULL,NULL,'on_duty','2026-10-31 16:48:41','2026-10-31 16:48:41',NULL,NULL,NULL);
/*!40000 ALTER TABLE `rescue_teams` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `resource_request_status`
--

DROP TABLE IF EXISTS `resource_request_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resource_request_status` (
  `status_id` int NOT NULL,
  `status_key` varchar(50) DEFAULT NULL,
  `status_label` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`status_id`),
  UNIQUE KEY `uk_resource_request_status_key` (`status_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `resource_request_status`
--

LOCK TABLES `resource_request_status` WRITE;
/*!40000 ALTER TABLE `resource_request_status` DISABLE KEYS */;
INSERT INTO `resource_request_status` VALUES (1,'pending','Pending'),(2,'acknowledged','Acknowledged'),(3,'approved','Approved'),(4,'rejected','Rejected'),(5,'delivered','Delivered');
/*!40000 ALTER TABLE `resource_request_status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `resource_requests`
--

DROP TABLE IF EXISTS `resource_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
  `description` text,
  `status_id` int DEFAULT NULL,
  `validation_status` varchar(30) NOT NULL DEFAULT 'needs_validation',
  `validation_notes` text,
  `validated_by_user_id` varchar(255) DEFAULT NULL,
  `validated_at` datetime DEFAULT NULL,
  `released_for_tracking_at` datetime DEFAULT NULL,
  `tracking_reference` varchar(120) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `urgency_id` int unsigned DEFAULT NULL,
  PRIMARY KEY (`request_id`),
  KEY `idx_resource_req_status_created` (`status_id`,`created_at`),
  KEY `idx_rr_center_created` (`evacuation_center_id`,`created_at`),
  KEY `idx_rr_requested_by` (`requested_by`),
  KEY `idx_rr_handled_by` (`handled_by`),
  KEY `idx_rr_validated_by` (`validated_by_user_id`),
  KEY `resource_requests_urgency_id_index` (`urgency_id`),
  CONSTRAINT `fk_rr_center` FOREIGN KEY (`evacuation_center_id`) REFERENCES `evacuation_centers` (`evacuation_center_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_rr_handled_by` FOREIGN KEY (`handled_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_rr_requested_by` FOREIGN KEY (`requested_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_rr_status` FOREIGN KEY (`status_id`) REFERENCES `resource_request_status` (`status_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_rr_validated_by` FOREIGN KEY (`validated_by_user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `resource_requests_urgency_id_foreign` FOREIGN KEY (`urgency_id`) REFERENCES `urgency_levels` (`urgency_id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `resource_requests`
--

LOCK TABLES `resource_requests` WRITE;
/*!40000 ALTER TABLE `resource_requests` DISABLE KEYS */;
INSERT INTO `resource_requests` VALUES ('REQ-2026-973U3S',NULL,NULL,NULL,'EC-2026-BDAARS','EPE-2026-A7ZGO8',NULL,'Medicines & First Aid Kits',NULL,300,NULL,'Evacuees needs first aid kits.',1,'needs_validation',NULL,NULL,NULL,NULL,NULL,'2026-11-08 04:24:16','2026-11-08 04:24:16',NULL),('REQ-2026-ADP5QC',NULL,NULL,NULL,'EC-2026-BDAARS','EAD-2026-ADMIN1',NULL,'Drinking Water',NULL,200,NULL,'NEED WATER FOR EVACUEES ASAP',1,'needs_validation',NULL,NULL,NULL,NULL,NULL,'2026-11-08 03:09:23','2026-11-08 03:09:23',NULL),('REQ-2026-N6Y7RY',NULL,NULL,NULL,'EC-2026-ZMYOKS','EPE-2026-PERS1',NULL,'Medical Team (Doctors / Nurses)',NULL,2,NULL,'more people needed',1,'needs_validation',NULL,NULL,NULL,NULL,NULL,'2026-11-08 12:20:16','2026-11-08 12:20:16',NULL),('REQ-2026-O97OD9',NULL,NULL,NULL,'EC-2026-9M2PAG','EPE-2026-JKSM7O',NULL,'Food Packs / Relief Goods',NULL,100,NULL,NULL,1,'needs_validation',NULL,NULL,NULL,NULL,NULL,'2026-11-07 17:51:55','2026-11-07 17:51:55',NULL);
/*!40000 ALTER TABLE `resource_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `responder_assignments`
--

DROP TABLE IF EXISTS `responder_assignments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `responder_assignments`
--

LOCK TABLES `responder_assignments` WRITE;
/*!40000 ALTER TABLE `responder_assignments` DISABLE KEYS */;
/*!40000 ALTER TABLE `responder_assignments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `responder_check_ins`
--

DROP TABLE IF EXISTS `responder_check_ins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `responder_check_ins`
--

LOCK TABLES `responder_check_ins` WRITE;
/*!40000 ALTER TABLE `responder_check_ins` DISABLE KEYS */;
/*!40000 ALTER TABLE `responder_check_ins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `responder_communication_logs`
--

DROP TABLE IF EXISTS `responder_communication_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `responder_communication_logs`
--

LOCK TABLES `responder_communication_logs` WRITE;
/*!40000 ALTER TABLE `responder_communication_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `responder_communication_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `responder_field_report_details`
--

DROP TABLE IF EXISTS `responder_field_report_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `responder_field_report_details`
--

LOCK TABLES `responder_field_report_details` WRITE;
/*!40000 ALTER TABLE `responder_field_report_details` DISABLE KEYS */;
/*!40000 ALTER TABLE `responder_field_report_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `responder_field_report_members`
--

DROP TABLE IF EXISTS `responder_field_report_members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `responder_field_report_members`
--

LOCK TABLES `responder_field_report_members` WRITE;
/*!40000 ALTER TABLE `responder_field_report_members` DISABLE KEYS */;
/*!40000 ALTER TABLE `responder_field_report_members` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `responder_field_reports`
--

DROP TABLE IF EXISTS `responder_field_reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `responder_field_reports`
--

LOCK TABLES `responder_field_reports` WRITE;
/*!40000 ALTER TABLE `responder_field_reports` DISABLE KEYS */;
/*!40000 ALTER TABLE `responder_field_reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `responder_location_logs`
--

DROP TABLE IF EXISTS `responder_location_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `responder_location_logs`
--

LOCK TABLES `responder_location_logs` WRITE;
/*!40000 ALTER TABLE `responder_location_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `responder_location_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `responder_routes`
--

DROP TABLE IF EXISTS `responder_routes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `responder_routes`
--

LOCK TABLES `responder_routes` WRITE;
/*!40000 ALTER TABLE `responder_routes` DISABLE KEYS */;
/*!40000 ALTER TABLE `responder_routes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `responders`
--

DROP TABLE IF EXISTS `responders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `responders`
--

LOCK TABLES `responders` WRITE;
/*!40000 ALTER TABLE `responders` DISABLE KEYS */;
INSERT INTO `responders` VALUES (1,'USR-CHAIR-0001','BDRRM-HQCC-11000',NULL,9,'BDRRM-HQCC-11000','$2y$12$VIdNx.JALT8m1YD2WBFcXubWKTjuQJwWRpMoFVvxGIko/Kp0zHqh.','Nina Kathleen Barro','Barangay Chairman',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'on_duty',NULL,'2026-10-31 16:48:41','2026-10-31 16:48:41',NULL),(2,'USR-OPS-0001','BDRRM-HQCC-11001',NULL,9,'BDRRM-HQCC-11001','$2y$12$w678NYPmH.VSNghpFbdMTuLwlNEI2D0ROn1Znf.IA0Dfk.FFrREy.','Kathleen Barro','Operations/Admin',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'on_duty',NULL,'2026-10-31 16:48:41','2026-10-31 16:48:41',NULL),(2000000,'USR-SRR-200000','BDRRM-SRR-1000',NULL,1,'BDRRM-SRR-1000','$2y$12$67ahksQ8YXCnyeMsCkYelOhZS2u3ML/vm9Gj3ysXIUFeYdNj47upO','Miguel A. Reyes','Team Leader',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:40','2026-11-03 20:02:40',NULL),(2000001,'USR-SRR-200001','BDRRM-SRR-1001',NULL,1,'BDRRM-SRR-1001','$2y$12$Jmgf3uWL4T5ir1dMQ8W7DOY1RL5EhsSyA43Sc97BPYpmAfGQp8Me2','Vince A. Pacillan','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:41','2026-11-03 20:02:41',NULL),(2000002,'USR-SRR-200002','BDRRM-SRR-1002',NULL,1,'BDRRM-SRR-1002','$2y$12$FYk5jyBNtzK0gvmC6dPE4uGFGBVghQ.Nz.N5um1/shApOFxDxiv3W','Carlo M. Dizon','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:41','2026-11-03 20:02:41',NULL),(2000003,'USR-SRR-200003','BDRRM-SRR-1003',NULL,1,'BDRRM-SRR-1003','$2y$12$T2WAZBYaAbLE9FFIrRJdPOeljCwUGLxp5WPESMDdpAtfBe/Z58Que','Rafael T. Mendoza','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:41','2026-11-03 20:02:41',NULL),(2000004,'USR-SRR-200004','BDRRM-SRR-1004',NULL,1,'BDRRM-SRR-1004','$2y$12$QYAp8/mzfL6lpu1/8sKiaOxdJcwX6obSZBFrxyBjQbLp0BAG4tOaq','Adrian L. Flores','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:41','2026-11-03 20:02:41',NULL),(2000005,'USR-SRR-200005','BDRRM-SRR-1005',NULL,1,'BDRRM-SRR-1005','$2y$12$YOV9FiY6vC3g.y/.b5WR4.jW6ppf4EIgn2/tuWY6Z4MT6Dl1jo.AO','Jerome P. Salazar','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:42','2026-11-03 20:02:42',NULL),(2000006,'USR-HFAPS-200000','BDRRM-HFAPS-3000',NULL,2,'BDRRM-HFAPS-3000','$2y$12$4lT5zqwa6qQJC1igyzHQv.1gsxZa/VzclEWtUyaA8yYKobWT3juzu','Vinzon D. Arellano','Team Leader',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:42','2026-11-03 20:02:42',NULL),(2000007,'USR-HFAPS-200001','BDRRM-HFAPS-3001',NULL,2,'BDRRM-HFAPS-3001','$2y$12$j8Hvc.FAm6ROPViPPAki2ear2pUyNprxVKhIU8oqjNv.iMXlfgm8.','Lea M. Santos','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:42','2026-11-03 20:02:42',NULL),(2000008,'USR-HFAPS-200002','BDRRM-HFAPS-3002',NULL,2,'BDRRM-HFAPS-3002','$2y$12$Elr8reUG5YMDd1/7DcKrYebul4rp6eCH4mpzy3CSZ1qF3lCfy7MNi','Mark J. Bautista','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:42','2026-11-03 20:02:42',NULL),(2000009,'USR-HFAPS-200003','BDRRM-HFAPS-3003',NULL,2,'BDRRM-HFAPS-3003','$2y$12$QSorNFakn7q8WdxyQPaDx.gsCoPJHxGEYD/qfUmjOuVUe7FLupC86','Andrea C. Lim','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:42','2026-11-03 20:02:42',NULL),(2000010,'USR-HFAPS-200004','BDRRM-HFAPS-3004',NULL,2,'BDRRM-HFAPS-3004','$2y$12$.ZAXjxiS8zEEh5DZK2r4RO.lWlvKrXZdBFK5apY3X8TXArsjkBPbS','Noel R. Villanueva','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:43','2026-11-03 20:02:43',NULL),(2000011,'USR-HFAPS-200005','BDRRM-HFAPS-3005',NULL,2,'BDRRM-HFAPS-3005','$2y$12$8GPnCIhaRDfqFPeOy6DL8O9tVwGUt8UYharPWNtBHU3erVHvajHy2','Patricia G. Ramos','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:43','2026-11-03 20:02:43',NULL),(2000012,'USR-ECM-200000','BDRRM-ECM-2000',NULL,3,'BDRRM-ECM-2000','$2y$12$HFzB09PBACL3Lrws1WcrtuzoXyA4auAlIx3FfJGw/1gy8GKXb5W9u','Hannah P. Garcia','Team Leader',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:43','2026-11-03 20:02:43',NULL),(2000013,'USR-ECM-200001','BDRRM-ECM-2001',NULL,3,'BDRRM-ECM-2001','$2y$12$zL16lKjMEKnWblWyH.7NzuEITSh0tFku.JsvB63yjCtP8GatcA6Mq','Eric N. Lopez','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:43','2026-11-03 20:02:43',NULL),(2000014,'USR-ECM-200002','BDRRM-ECM-2002',NULL,3,'BDRRM-ECM-2002','$2y$12$0tweszqD.pspwQNQu/ysnOue4HY63tgssuvRqJ/lmZUEety6cNy5e','Samuel B. Navarro','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:43','2026-11-03 20:02:43',NULL),(2000015,'USR-ECM-200003','BDRRM-ECM-2003',NULL,3,'BDRRM-ECM-2003','$2y$12$N8567VahfufQhW8jfilt3.Q/pB2OcV4yPrHiAO.D.slGp51DzjlZS','Kiara F. Torres','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:44','2026-11-03 20:02:44',NULL),(2000016,'USR-ECM-200004','BDRRM-ECM-2004',NULL,3,'BDRRM-ECM-2004','$2y$12$nIPCwn8UhgHaySEok8xDvOpBrob3JwJm9yf7QLHSZbMO/tZfFVZYW','Patrick C. Gonzales','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:44','2026-11-03 20:02:44',NULL),(2000017,'USR-ECM-200005','BDRRM-ECM-2005',NULL,3,'BDRRM-ECM-2005','$2y$12$dd13DE/7u9z8m/WZeEEWf.DI/bKK.2bAsQ4KzakQWl9B.w/U902FK','Liza T. Mercado','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:44','2026-11-03 20:02:44',NULL),(2000018,'USR-RDT-200000','BDRRM-RDT-6000',NULL,4,'BDRRM-RDT-6000','$2y$12$APK01zCt9laWH0lVp8zCw.Gn.h.SdtHRwxS6Gh8WpsXUx80sBgOxy','Dennis M. Uy','Team Leader',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:44','2026-11-03 20:02:44',NULL),(2000019,'USR-RDT-200001','BDRRM-RDT-6001',NULL,4,'BDRRM-RDT-6001','$2y$12$S8hyUmWYC8VztN3USPO9B.1G6PQuQu0ue2Is0JEcSzG2jPuYY9fry','Marco V. Tan','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:45','2026-11-03 20:02:45',NULL),(2000020,'USR-RDT-200002','BDRRM-RDT-6002',NULL,4,'BDRRM-RDT-6002','$2y$12$jue/HrzL2Z5LNwCvwchZG.ngTTd740Htgnv5U1mKub7iKvVmAtvPK','Abigail S. Cruz','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:45','2026-11-03 20:02:45',NULL),(2000021,'USR-RDT-200003','BDRRM-RDT-6003',NULL,4,'BDRRM-RDT-6003','$2y$12$CXhbGSMyA.BcRUaiA.1k0ums6E2Yoo6iLIyiPNvad/dtGjYs3SSwu','Harold P. Ong','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:45','2026-11-03 20:02:45',NULL),(2000022,'USR-RDT-200004','BDRRM-RDT-6004',NULL,4,'BDRRM-RDT-6004','$2y$12$S3mWpMcY9WM/Mp5Gknz1b.CkL2BX3X.XG9jcy6GRNAQc.mmaB70ZO','Janine R. Rivera','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:45','2026-11-03 20:02:45',NULL),(2000023,'USR-RDT-200005','BDRRM-RDT-6005',NULL,4,'BDRRM-RDT-6005','$2y$12$rRy4Kiwf644cC7AGYNGvJ.pR1fJznVaJQe7uhJFqANgGzQsgnEwCa','Timothy C. Yu','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:45','2026-11-03 20:02:45',NULL),(2000024,'USR-CWT-200000','BDRRM-CWT-11000',NULL,5,'BDRRM-CWT-11000','$2y$12$Kq9E3sXawMl84kBnvowJ..j6RLZcznUozIDP8h/7FxLuWu2ZpLFtW','Ryan D. Aquino','Team Leader',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:46','2026-11-03 20:02:46',NULL),(2000025,'USR-CWT-200001','BDRRM-CWT-11001',NULL,5,'BDRRM-CWT-11001','$2y$12$daGw0KOJ5gsnBy0P12aa9eOrKH94R/EPlogR6ITMw6q8Tzk7CUTBG','Mae L. Castillo','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:46','2026-11-03 20:02:46',NULL),(2000026,'USR-CWT-200002','BDRRM-CWT-11002',NULL,5,'BDRRM-CWT-11002','$2y$12$djbnJoKmgeB3pL4Afx.t.Oj1pmoDgDuTo0.5CMDLU9Yn7VN0argnW','Gabriel T. Serrano','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:46','2026-11-03 20:02:46',NULL),(2000027,'USR-CWT-200003','BDRRM-CWT-11003',NULL,5,'BDRRM-CWT-11003','$2y$12$CGA3s32kVh/VSjpPCf9wvOmkhIYJ/jwAf1XMSBTmRj8KcN3mFlz9K','Sofia M. Delos Reyes','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:46','2026-11-03 20:02:46',NULL),(2000028,'USR-CWT-200004','BDRRM-CWT-11004',NULL,5,'BDRRM-CWT-11004','$2y$12$UOHUGPhDHzV2V7/QDraQUOLaN8mrGr3EujGtYkXjuBAAzadrcA.0G','Nathan C. Villamor','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:47','2026-11-03 20:02:47',NULL),(2000029,'USR-CWT-200005','BDRRM-CWT-11005',NULL,5,'BDRRM-CWT-11005','$2y$12$SpkreAF4./Ik5vH6kLePeu.pB602Pm6MX6ai7jI3ga/2StfpwesJ.','Alyssa P. Domingo','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:47','2026-11-03 20:02:47',NULL),(2000030,'USR-FMT-200000','BDRRM-FMT-5000',NULL,6,'BDRRM-FMT-5000','$2y$12$YYncpmU8PDnUpnBnCUJdBOBO6/Sbt3GQDl/AMD56rPY6IL23dvkHG','Francis L. Aguilar','Team Leader',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:47','2026-11-03 20:02:47',NULL),(2000031,'USR-FMT-200001','BDRRM-FMT-5001',NULL,6,'BDRRM-FMT-5001','$2y$12$ocZuVS1Lmdk/x/LB578oG.J288u0XayvlfCfy0j6ftWGvyXNMBRw6','Orlando P. Villacorta','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:47','2026-11-03 20:02:47',NULL),(2000032,'USR-FMT-200002','BDRRM-FMT-5002',NULL,6,'BDRRM-FMT-5002','$2y$12$gGDRlF8GKSxVkEbuQ6Q99Oz7iPikRJLjJNTWL1oVnRGIk/CwKF/la','Martin J. Enriquez','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:47','2026-11-03 20:02:47',NULL),(2000033,'USR-FMT-200003','BDRRM-FMT-5003',NULL,6,'BDRRM-FMT-5003','$2y$12$5CZNNbi3ljiDnYWvQcB0G.KUWltReVzRgoBcZcqNbFZDdDWYLuRPq','Katrina S. Fuentes','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:48','2026-11-03 20:02:48',NULL),(2000034,'USR-FMT-200004','BDRRM-FMT-5004',NULL,6,'BDRRM-FMT-5004','$2y$12$dUPS.MocPkDMnwRbQAtjAOu0KZ0C1ftIU9k7odHEwgjtEWbN/Mjcm','Joel B. Magbanua','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:48','2026-11-03 20:02:48',NULL),(2000035,'USR-FMT-200005','BDRRM-FMT-5005',NULL,6,'BDRRM-FMT-5005','$2y$12$EFUVz3BAmmePxkpr/wijBOwxJCrr4d1QjWTAYp8IFpnTVd9BaDIbq','Bianca R. Manalo','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:48','2026-11-03 20:02:48',NULL),(2000036,'USR-RDANA-200000','BDRRM-RDANA-9000',NULL,7,'BDRRM-RDANA-9000','$2y$12$YsiZNC5pu9ghLyn1YZqk6ecaZvn1BEzKaWQpqqVKxvRf7cjUVk8Rm','Grace N. Velasco','Team Leader',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:48','2026-11-03 20:02:48',NULL),(2000037,'USR-RDANA-200001','BDRRM-RDANA-9001',NULL,7,'BDRRM-RDANA-9001','$2y$12$X6aWP2LUwx7w9YPEPzNDeOlAJJE2rs/.YFi8Fm48.4hvUEQY9CQk6','Ramon C. Padilla','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:49','2026-11-03 20:02:49',NULL),(2000038,'USR-RDANA-200002','BDRRM-RDANA-9002',NULL,7,'BDRRM-RDANA-9002','$2y$12$766YnUCczItF/4tELaIQ4OBri1D3z9ccTjvyQ58QjgYIdS9ApIGIW','Nicole F. Abad','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:49','2026-11-03 20:02:49',NULL),(2000039,'USR-RDANA-200003','BDRRM-RDANA-9003',NULL,7,'BDRRM-RDANA-9003','$2y$12$tvSkTXNNFdk5F9LdKOiuluu/mQjVKey5hgvh4hIVikZBY4JVllwZK','Anton M. Cabahug','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:49','2026-11-03 20:02:49',NULL),(2000040,'USR-RDANA-200004','BDRRM-RDANA-9004',NULL,7,'BDRRM-RDANA-9004','$2y$12$rEbSEZ/mrlStrJybZA/RleuJbcmPWbVOvx.UUfjLd4pWWWKvofxbK','Elaine T. Yap','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:49','2026-11-03 20:02:49',NULL),(2000041,'USR-RDANA-200005','BDRRM-RDANA-9005',NULL,7,'BDRRM-RDANA-9005','$2y$12$yySCInHaDsqYjSuDbteGhOZFcHGENsWb08Ndf5CjxqG7S/zCKB5SG','Julius R. Ledesma','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:49','2026-11-03 20:02:49',NULL),(2000042,'USR-SST-200000','BDRRM-SST-4000',NULL,8,'BDRRM-SST-4000','$2y$12$1tmeHhi.KaPqjHQYCUBf7OYmrJin.Dqut5/z2aPvghQcRhp1/oIJq','Victor P. Cruz','Team Leader',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:50','2026-11-03 20:02:50',NULL),(2000043,'USR-SST-200001','BDRRM-SST-4001',NULL,8,'BDRRM-SST-4001','$2y$12$9vCBORnnbGuWpCBbO//jx.Ewppleyf9wuu9mxRV7GU.VI98jIzT5m','Marina L. Gomez','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:50','2026-11-03 20:02:50',NULL),(2000044,'USR-SST-200002','BDRRM-SST-4002',NULL,8,'BDRRM-SST-4002','$2y$12$lA3KUOnXf5VPEhtUM2OKnuRXAeKP8PdGFdp/6/MT2Q4xonE8jEfyy','Allan D. Villarin','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:50','2026-11-03 20:02:50',NULL),(2000045,'USR-SST-200003','BDRRM-SST-4003',NULL,8,'BDRRM-SST-4003','$2y$12$vzIeYqkOXIwF5bBxEkY9jOJbGVYYU263bAFrIssY.0pjIkUGC2aIC','Kristine M. Palma','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:50','2026-11-03 20:02:50',NULL),(2000046,'USR-SST-200004','BDRRM-SST-4004',NULL,8,'BDRRM-SST-4004','$2y$12$3BIeGYNdgoNkUWRUUBP1ye5N7ZPdxn4S75n8x6SkwNIj8qGEkpDv6','Roberto S. Chan','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:51','2026-11-03 20:02:51',NULL),(2000047,'USR-SST-200005','BDRRM-SST-4005',NULL,8,'BDRRM-SST-4005','$2y$12$Wi4wAtTa0CprivkGNl4q2e6CGFknszxsHK6TVxZIUc2ztHBsZXpM2','Camille R. Soriano','Team Member',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,'available',NULL,'2026-11-03 20:02:51','2026-11-03 20:02:51',NULL);
/*!40000 ALTER TABLE `responders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `resq_orphan_references`
--

DROP TABLE IF EXISTS `resq_orphan_references`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resq_orphan_references` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `source_table` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `source_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `source_column` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `original_value` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_table` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `preserved_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `resq_orphan_source_unique` (`source_table`,`source_key`,`source_column`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `resq_orphan_references`
--

LOCK TABLES `resq_orphan_references` WRITE;
/*!40000 ALTER TABLE `resq_orphan_references` DISABLE KEYS */;
/*!40000 ALTER TABLE `resq_orphan_references` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `role_id` int NOT NULL,
  `role_key` varchar(50) DEFAULT NULL,
  `role_name` varchar(100) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `base_role_key` varchar(80) DEFAULT NULL,
  `web_modules` json DEFAULT NULL,
  `can_manage_personnel` tinyint(1) DEFAULT NULL,
  `can_approve_requests` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`role_id`),
  UNIQUE KEY `uk_roles_role_key` (`role_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'super_admin','Super Admin','Super Admin',NULL,NULL,NULL,NULL),(2,'evac_admin','Evacuation Admin','Evacuation Admin',NULL,NULL,NULL,NULL),(3,'evac_personnel','Evacuation Personnel','Evacuation Personnel',NULL,NULL,NULL,NULL),(4,'captain','Captain','Captain',NULL,NULL,NULL,NULL),(5,'encoder','Encoder','Encoder',NULL,NULL,NULL,NULL),(6,'household_resident','Household Resident','Household Resident',NULL,NULL,NULL,NULL),(7,'chair','BDRRMC Committee Chairperson','BDRRMC Committee Chairperson','chair','[\"dashboard\", \"geospatial_analytics\", \"response_operations\", \"resources_requests\", \"reports_documentation\", \"profile\", \"notifications\"]',0,1),(8,'operations_admin','Operations/Admin','Operations/Admin','operations_admin','[\"personnel_access\", \"profile\", \"notifications\", \"inquiries\"]',1,0),(9,'mitigation_prevention','Mitigation and Prevention Sub-committee','Mitigation and Prevention Sub-committee','mitigation_prevention','[\"dashboard\", \"geospatial_analytics\", \"reports_documentation\", \"profile\", \"notifications\"]',0,0),(10,'preparedness','Preparedness Sub-committee','Preparedness Sub-committee','preparedness','[\"dashboard\", \"geospatial_analytics\", \"reports_documentation\", \"profile\", \"notifications\"]',0,0),(11,'response','Response Sub-committee','Response Sub-committee','response','[\"dashboard\", \"geospatial_analytics\", \"response_operations\", \"resources_requests\", \"reports_documentation\", \"profile\", \"notifications\"]',0,0),(12,'recovery_rehabilitation','Recovery and Rehabilitation Sub-committee','Recovery and Rehabilitation Sub-committee','recovery_rehabilitation','[\"dashboard\", \"geospatial_analytics\", \"resources_requests\", \"reports_documentation\", \"profile\", \"notifications\"]',0,0),(13,'tl','Team Leader','Team Leader','rescuer','[]',0,0),(14,'tm','Team Member','Team Member','rescuer','[]',0,0);
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `route_coordinates`
--

DROP TABLE IF EXISTS `route_coordinates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `route_coordinates`
--

LOCK TABLES `route_coordinates` WRITE;
/*!40000 ALTER TABLE `route_coordinates` DISABLE KEYS */;
/*!40000 ALTER TABLE `route_coordinates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES ('DMAN42klKXTaIlS9ueNFutTvxdzhqBejT77f6C4k','SUP-2026-SUPER1','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJaVmV6WTVERlpRa0hXSHU5RExLTXhyYnVIbHZjQTNrUnhCUzhXUXl2IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9hZG1pblwvcmVwb3J0c1wvcmVzY3VlIiwicm91dGUiOiJhZG1pbi5yZXBvcnRzLnJlc2N1ZSJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjoiU1VQLTIwMjYtU1VQRVIxIiwicmVzcXBlcmF0aW9uX3JlcG9ydF9yZXF1ZXN0cyI6W3siaWQiOiJkNGJjZTgzYi03MjFiLTQ5NzEtODk4OS1mNjMzZDgyYmJjYWQiLCJyZXF1ZXN0X2lkIjoiZDRiY2U4M2ItNzIxYi00OTcxLTg5ODktZjYzM2Q4MmJiY2FkIiwic3RhdHVzX3VybCI6Imh0dHA6XC9cLzEwMC4xMjEuMTU1LjU1OjgwMDBcL2FwaVwvdjFcL2V4dGVybmFsXC9yZXBvcnQtcmVxdWVzdHNcL2Q0YmNlODNiLTcyMWItNDk3MS04OTg5LWY2MzNkODJiYmNhZD9zaWduYXR1cmU9Y2ViYjEzNDFkMTI0MzE0ZGUxNDk3ODkwNjllOTA0MWY3ODdlNTNmMmMwYTlmNmYzNGE0ZTYxYmIyZjNkNTViYiIsInN0YXR1cyI6InBlbmRpbmciLCJhcGlfdmVyc2lvbiI6IjQuMCIsInNvdXJjZV9zeXN0ZW0iOiJzYWZldHJhY2siLCJldmVudF9pZCI6IkVWVC0yMDI2MTEwNC00OTcwIiwiZXZlbnRfbmFtZSI6IkVWVC0yMDI2MTEwNC00OTcwIiwic2l0aW9faWQiOiJhbGwiLCJzaXRpb19uYW1lIjoiQWxsIFNpdGlvcyIsInNlY3Rpb25zIjpbIkkiLCJJSSIsIklWIiwiViIsIlZJIiwiVklJIl0sImZvcm1hdCI6IlBERiIsInB1cnBvc2UiOiJQb3N0LWRpc2FzdGVyIGFzc2Vzc21lbnQgYW5kIGNvb3JkaW5hdGlvbiBvZiByZXNjdWUgb3BlcmF0aW9ucyBhbmQgcmVsaWVmIGFzc2lzdGFuY2UuIiwicmVmZXJlbmNlIjpudWxsLCJwcmVwYXJlZF9ieSI6IkVtZXJnZW5jeSBPcGVyYXRpb25zIENlbnRlcjogUmVzUXBlcmF0aW9uIFN5c3RlbSIsImNyZWF0ZWRfYXQiOiIyMDI2LTExLTA0IDE0OjQ1IiwiZGVjaXNpb25fbm90ZSI6bnVsbCwiZmlsZSI6bnVsbCwibGFzdF9jaGVja2VkX2F0IjoiMjAyNi0xMS0wNCAxNDo0NTo0OCJ9XX0=',1793803552),('e71wACGDLUzpnzE3nhIaMPvGeNOegZ86O0QyAJmo','SUP-2026-SUPER1','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJ2WUpEZ1VhTEgzMTJwZmRsT1MxcEh1ZEhQMFU3RkR6b2FON1gzckhTIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9hZG1pblwvcmVwb3J0c1wvbG9naXN0aWNzIiwicm91dGUiOiJhZG1pbi5yZXBvcnRzLmxvZ2lzdGljcyJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjoiU1VQLTIwMjYtU1VQRVIxIiwiZXZhdHJhY2tfZ2VuZXJhdGVkX3JlcG9ydHMiOlt7InJlcG9ydF90eXBlIjoiR2VuZXJhbCBSZXBvcnQiLCJmb3JtYXQiOiJQREYiLCJkb3dubG9hZF91cmwiOiJodHRwOlwvXC8xMDAuNzMuMTQuMTAwOjkwMDBcL2FwaVwvdjFcL2V4dGVybmFsXC9yZXBvcnRzXC9kb3dubG9hZFwvZ2VuZXJhbF8yMDI2MTEwM18xMzQ2MzJfbmNYNklOREkucGRmP2V4cGlyZXM9MTc5MzcxNTM5MiZzaWduYXR1cmU9OWEwNzhmNTcyMGZiNWRlZTAwZjE1MTJjMWQ1NTZlMjM0Y2UxZTA1MzM2ZWJhNzg2NzY0OTIzODY1Yzc2NjIxZSIsImNyZWF0ZWRfYXQiOiIyMDI2LTExLTAzIDEzOjQ2In0seyJyZXBvcnRfdHlwZSI6IkdlbmVyYWwgUmVwb3J0IiwiZm9ybWF0IjoiUERGIiwiZG93bmxvYWRfdXJsIjoiaHR0cDpcL1wvMTAwLjczLjE0LjEwMDo5MDAwXC9hcGlcL3YxXC9leHRlcm5hbFwvcmVwb3J0c1wvZG93bmxvYWRcL2dlbmVyYWxfMjAyNjExMDNfMTM0NjI3X0JFTWo1SVlKLnBkZj9leHBpcmVzPTE3OTM3MTUzODcmc2lnbmF0dXJlPWFkNjVlZjIxMDNkYjUwZWZjZjFmZmJlM2UwMzQzNzRkNTUzNWU0MTRhNWQ0ZmQyNTgxOWZiZjhjMjVhNzA5YjIiLCJjcmVhdGVkX2F0IjoiMjAyNi0xMS0wMyAxMzo0NiJ9XX0=',1793714027),('MPVJCCXZsqXynemyg2p8X8rhSSgXXUV5Aef5x8GQ',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJVTkNhWWVGaVFiYU5IOTEzR3AzaFlvYnJhajE3V0l5Q2FremJySmwyIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9sb2dpbiIsInJvdXRlIjoibG9naW4ifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==',1794029901),('ZpaNExrbHfqpvBRTJ1aHXoqHWly404P09XVIIrkS','SUP-2026-SUPER1','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','eyJfdG9rZW4iOiIxNzQyeW1HRjFYeng3UXFDN0hKWVpSQlh2RElkSzZjRFNxVkdUeHVKIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9hZG1pblwvcmVwb3J0c1wvZXZhY3VhdGlvbiIsInJvdXRlIjoiYWRtaW4ucmVwb3J0cy5ldmFjdWF0aW9uIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfSwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOiJTVVAtMjAyNi1TVVBFUjEiLCJyZXNxcGVyYXRpb25fcmVwb3J0X3JlcXVlc3RzIjpbeyJpZCI6IjNmOTIyZjE0LTRlMTgtNDE2OS1iOTFlLWMyZGFkNGU2M2IzOCIsInJlcXVlc3RfaWQiOiIzZjkyMmYxNC00ZTE4LTQxNjktYjkxZS1jMmRhZDRlNjNiMzgiLCJzdGF0dXNfdXJsIjoiaHR0cDpcL1wvMTAwLjEyMS4xNTUuNTU6ODAwMFwvYXBpXC92MVwvZXh0ZXJuYWxcL3JlcG9ydC1yZXF1ZXN0c1wvM2Y5MjJmMTQtNGUxOC00MTY5LWI5MWUtYzJkYWQ0ZTYzYjM4P3NpZ25hdHVyZT05Y2ZjNWE4NzJjZDQ1MGZkYzhkMmI3MjZlODM4MDg1NzJhNjgwOGVmNTY3NzUzNDEzOTU4N2ViNzJhYzUzNDM5Iiwic3RhdHVzIjoicGVuZGluZyIsImFwaV92ZXJzaW9uIjoiNC4wIiwic291cmNlX3N5c3RlbSI6InNhZmV0cmFjayIsImV2ZW50X2lkIjoiRVZULTIwMjYxMTA3LTc3MDEiLCJldmVudF9uYW1lIjoiRVZULTIwMjYxMTA3LTc3MDEiLCJzaXRpb19pZCI6IjMiLCJzaXRpb19uYW1lIjoiQWxsIFNpdGlvcyIsInNlY3Rpb25zIjpbIkkiLCJJSSIsIklWIiwiViIsIlZJIiwiVklJIl0sImZvcm1hdCI6IlBERiIsInB1cnBvc2UiOiJQb3N0LWRpc2FzdGVyIGFzc2Vzc21lbnQgYW5kIGNvb3JkaW5hdGlvbiBvZiByZXNjdWUgb3BlcmF0aW9ucyBhbmQgcmVsaWVmIGFzc2lzdGFuY2UuIiwicmVmZXJlbmNlIjpudWxsLCJwcmVwYXJlZF9ieSI6IkVtZXJnZW5jeSBPcGVyYXRpb25zIENlbnRlcjogUmVzUXBlcmF0aW9uIFN5c3RlbSIsImNyZWF0ZWRfYXQiOiIyMDI2LTExLTA3IDA2OjQ0IiwiZGVjaXNpb25fbm90ZSI6bnVsbCwiZmlsZSI6bnVsbH0seyJpZCI6IjYwYmI3Y2UxLTZlNjAtNGRiZi1hYWNiLTFiMGNhNzE4MTQxMyIsInJlcXVlc3RfaWQiOiI2MGJiN2NlMS02ZTYwLTRkYmYtYWFjYi0xYjBjYTcxODE0MTMiLCJzdGF0dXNfdXJsIjoiaHR0cDpcL1wvMTAwLjEyMS4xNTUuNTU6ODAwMFwvYXBpXC92MVwvZXh0ZXJuYWxcL3JlcG9ydC1yZXF1ZXN0c1wvNjBiYjdjZTEtNmU2MC00ZGJmLWFhY2ItMWIwY2E3MTgxNDEzP3NpZ25hdHVyZT0zZDhjNGE4MGVjYzgxOThmYjhhMWZiNTk1OTQzMzEzYjI5ODk3Y2M4N2M4YmM1NjMyOGQzYjJkYWZlZmU4MDk3Iiwic3RhdHVzIjoicGVuZGluZyIsImFwaV92ZXJzaW9uIjoiNC4wIiwic291cmNlX3N5c3RlbSI6InNhZmV0cmFjayIsImV2ZW50X2lkIjoiRVZULTIwMjYxMTA3LTc3MDEiLCJldmVudF9uYW1lIjoiRVZULTIwMjYxMTA3LTc3MDEiLCJzaXRpb19pZCI6IjMiLCJzaXRpb19uYW1lIjoiQWxsIFNpdGlvcyIsInNlY3Rpb25zIjpbIkkiLCJJSSIsIklWIiwiViIsIlZJIiwiVklJIl0sImZvcm1hdCI6IlBERiIsInB1cnBvc2UiOiJQb3N0LWRpc2FzdGVyIGFzc2Vzc21lbnQgYW5kIGNvb3JkaW5hdGlvbiBvZiByZXNjdWUgb3BlcmF0aW9ucyBhbmQgcmVsaWVmIGFzc2lzdGFuY2UuIiwicmVmZXJlbmNlIjpudWxsLCJwcmVwYXJlZF9ieSI6IkVtZXJnZW5jeSBPcGVyYXRpb25zIENlbnRlcjogUmVzUXBlcmF0aW9uIFN5c3RlbSIsImNyZWF0ZWRfYXQiOiIyMDI2LTExLTA3IDA2OjQ0IiwiZGVjaXNpb25fbm90ZSI6bnVsbCwiZmlsZSI6bnVsbH1dLCJldmF0cmFja19nZW5lcmF0ZWRfcmVwb3J0cyI6W3sicmVwb3J0X3R5cGUiOiJHZW5lcmFsIFJlcG9ydCIsImZvcm1hdCI6IlBERiIsImRvd25sb2FkX3VybCI6Imh0dHA6XC9cLzEwMC43My4xNC4xMDA6OTAwMFwvYXBpXC92MVwvZXh0ZXJuYWxcL3JlcG9ydHNcL2Rvd25sb2FkXC9nZW5lcmFsXzIwMjYxMTA3XzA2NDUwOV9OZElKWnpsYy5wZGY/ZXhwaXJlcz0xNzk0MDM1NzA5JnNpZ25hdHVyZT1jZmZhMTNjMGRiMjZhMTAwNzEzYmU3ZTI1Yjk1ZmIyMjYyMzE2MzUyZjk1ODc4NDA1ZjMwYWZmMDIzNWJiZGY3IiwiY3JlYXRlZF9hdCI6IjIwMjYtMTEtMDcgMDY6NDUifV19',1794034030);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `severity_levels`
--

DROP TABLE IF EXISTS `severity_levels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `severity_levels` (
  `severity_id` int NOT NULL,
  `severity_key` varchar(50) DEFAULT NULL,
  `severity_label` varchar(100) DEFAULT NULL,
  `severity_desc` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`severity_id`),
  UNIQUE KEY `uk_severity_levels_key` (`severity_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `severity_levels`
--

LOCK TABLES `severity_levels` WRITE;
/*!40000 ALTER TABLE `severity_levels` DISABLE KEYS */;
INSERT INTO `severity_levels` VALUES (1,'tcws_1_low','TCWS 1','39-61 km/h winds'),(2,'tcws_2_low','TCWS 2','62-88 km/h winds'),(3,'tcws_3_medium','TCWS 3','89-117 km/h winds'),(4,'tcws_4_high','TCWS 4','118-184 km/h winds'),(5,'tcws_5_critical','TCWS 5','185 km/h or higher winds'),(6,'peis_i_low','PEIS I','Scarcely Perceptible'),(7,'peis_ii_low','PEIS II','Slightly Felt'),(8,'peis_iii_low','PEIS III','Weak'),(9,'peis_iv_low','PEIS IV','Moderately Strong'),(10,'peis_v_medium','PEIS V','Strong'),(11,'peis_vi_medium','PEIS VI','Very Strong'),(12,'peis_vii_high','PEIS VII','Destructive'),(13,'peis_viii_high','PEIS VIII','Very Destructive'),(14,'peis_ix_critical','PEIS IX','Devastating'),(15,'peis_x_critical','PEIS X','Completely Devastating'),(16,'flood_alert_low','PAGASA Alert','basin assessment level (~40% full)'),(17,'flood_alarm_medium','PAGASA Alarm','basin assessment level (~60% full)'),(18,'flood_critical','PAGASA Critical','basin assessment level (100% full)'),(19,'volcano_alert_0_low','PHIVOLCS Alert Level 0','Normal'),(20,'volcano_alert_1_low','PHIVOLCS Alert Level 1','Abnormal'),(21,'volcano_alert_2_medium','PHIVOLCS Alert Level 2','Increasing unrest'),(22,'volcano_alert_3_high','PHIVOLCS Alert Level 3','Magmatic unrest'),(23,'volcano_alert_4_critical','PHIVOLCS Alert Level 4','Hazardous eruption imminent'),(24,'volcano_alert_5_critical','PHIVOLCS Alert Level 5','Hazardous eruption ongoing'),(25,'landslide_small_low','Small-scale','localized impact'),(26,'landslide_medium','Medium-scale','multi-barangay or inter-agency response'),(27,'landslide_large_high','Large-scale','widespread impact or catastrophe'),(28,'fire_small_low','Small-scale','localized impact'),(29,'fire_medium','Medium-scale','multi-barangay or inter-agency response'),(30,'fire_large_high','Large-scale','widespread impact or catastrophe'),(31,'sample_signal_no_1','signal no 1','test only'),(32,'sample_signal_no_2','signal no 2','test 2');
/*!40000 ALTER TABLE `severity_levels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sitios`
--

DROP TABLE IF EXISTS `sitios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sitios` (
  `sitio_id` int NOT NULL,
  `sitio_name` varchar(100) DEFAULT NULL,
  `barangay_id` int NOT NULL,
  PRIMARY KEY (`sitio_id`),
  KEY `idx_sitios_barangay` (`barangay_id`),
  CONSTRAINT `fk_sitios_barangay` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`barangay_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sitios`
--

LOCK TABLES `sitios` WRITE;
/*!40000 ALTER TABLE `sitios` DISABLE KEYS */;
INSERT INTO `sitios` VALUES (1,'Camansi',396),(2,'Club',396),(3,'Kawayan',396),(4,'Kolo',396),(5,'Lawis',396),(6,'Manga',396),(7,'Manggasan',396),(8,'Paglaum',396),(9,'San',396),(10,'Tromar',396),(11,'Tupas',396),(12,'Viking',396),(13,'Ybanez Compounds',396),(14,'Larima',396);
/*!40000 ALTER TABLE `sitios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `situation_report_submissions`
--

DROP TABLE IF EXISTS `situation_report_submissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `situation_report_submissions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `sit_rep_id` int NOT NULL,
  `submitted_at` timestamp NOT NULL,
  `delivered_by` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `received_by` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `recorded_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `situation_report_submissions_sit_rep_id_index` (`sit_rep_id`),
  CONSTRAINT `resq_65e805833d7f909a_fk` FOREIGN KEY (`sit_rep_id`) REFERENCES `situation_reports` (`sit_rep_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `situation_report_submissions`
--

LOCK TABLES `situation_report_submissions` WRITE;
/*!40000 ALTER TABLE `situation_report_submissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `situation_report_submissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `situation_reports`
--

DROP TABLE IF EXISTS `situation_reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `situation_reports`
--

LOCK TABLES `situation_reports` WRITE;
/*!40000 ALTER TABLE `situation_reports` DISABLE KEYS */;
INSERT INTO `situation_reports` VALUES (1,'1','EVT-20261107-7701','USR-CHAIR-0001',NULL,'{\"schema_version\":\"4.0\",\"operator_inputs\":[],\"report\":{\"supersedes\":null,\"report_number\":\"1\",\"period_start\":\"Nov 07, 2026 2:26 PM\",\"period_end\":\"Nov 08, 2026 8:45 AM\",\"prepared_by\":\"Nina Kathleen Barro\",\"reviewed_by\":null,\"approved_by\":null,\"report_type\":\"final\",\"generated_at\":\"Nov 08, 2026 8:45 AM\",\"next_report\":\"Final report filed\"},\"barangay_profile\":{\"profile_id\":null,\"barangay_id\":396,\"barangay_code\":\"BRGY-MAMBALING\",\"name\":\"Barangay Mambaling\",\"city_name\":\"Cebu City\",\"province_name\":\"Cebu\",\"office_address\":null,\"contact_number\":null,\"email\":null,\"center\":{\"latitude\":10.29025,\"longitude\":123.88325},\"bounds\":[[10.2835,123.8715],[10.297,123.895]],\"map_zoom\":15,\"weather_name\":\"Barangay Mambaling\",\"weather\":{\"latitude\":10.2922,\"longitude\":123.8763},\"source\":\"SafeTrack/shared barangays table\"},\"event\":{\"event_id\":\"EVT-20261107-7701\",\"name\":\"BAGYONG ANNA\",\"type\":\"Typhoon\",\"severity\":\"TCWS 5\",\"severity_key\":\"tcws_5_critical\",\"declared_at\":\"Nov 07, 2026 2:26 PM\",\"declared_time\":\"2:26 PM\",\"finished_at\":\"Nov 08, 2026 8:45 AM\",\"status\":\"Closed\",\"situation_status\":\"Final monitoring closed\",\"scope\":\"All registered family units in barangay scope\",\"coverage\":\"14 registered family units in scope\"},\"population_tables\":{\"affected\":[{\"sitio\":\"Camansi\",\"purok\":\"Purok 1\",\"families\":0,\"persons\":0},{\"sitio\":\"Club\",\"purok\":\"Purok 2\",\"families\":0,\"persons\":0},{\"sitio\":\"Kawayan\",\"purok\":\"Purok 3\",\"families\":0,\"persons\":0},{\"sitio\":\"Kolo\",\"purok\":\"Purok 1\",\"families\":0,\"persons\":0},{\"sitio\":\"Larima\",\"purok\":\"Purok 2\",\"families\":0,\"persons\":0},{\"sitio\":\"Lawis\",\"purok\":\"Purok 4\",\"families\":0,\"persons\":0},{\"sitio\":\"Manga\",\"purok\":\"Purok 2\",\"families\":0,\"persons\":0},{\"sitio\":\"Manggasan\",\"purok\":\"Purok 3\",\"families\":0,\"persons\":0},{\"sitio\":\"Paglaum\",\"purok\":\"Purok 1\",\"families\":0,\"persons\":0},{\"sitio\":\"San\",\"purok\":\"Purok 2\",\"families\":0,\"persons\":0},{\"sitio\":\"Tromar\",\"purok\":\"Purok 3\",\"families\":0,\"persons\":0},{\"sitio\":\"Tupas\",\"purok\":\"Purok 1\",\"families\":0,\"persons\":0},{\"sitio\":\"Viking\",\"purok\":\"Purok 2\",\"families\":0,\"persons\":0},{\"sitio\":\"Ybanez Compounds\",\"purok\":\"Purok 4\",\"families\":0,\"persons\":0}],\"displaced\":{\"inside\":[{\"sitio\":\"Camansi\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Club\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Kawayan\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Kolo\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Larima\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Lawis\",\"purok\":\"Purok 4\",\"families\":null,\"persons\":null},{\"sitio\":\"Manga\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Manggasan\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Paglaum\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"San\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Tromar\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Tupas\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Viking\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Ybanez Compounds\",\"purok\":\"Purok 4\",\"families\":null,\"persons\":null}],\"outside\":[{\"sitio\":\"Camansi\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Club\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Kawayan\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Kolo\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Larima\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Lawis\",\"purok\":\"Purok 4\",\"families\":null,\"persons\":null},{\"sitio\":\"Manga\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Manggasan\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Paglaum\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"San\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Tromar\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Tupas\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Viking\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Ybanez Compounds\",\"purok\":\"Purok 4\",\"families\":null,\"persons\":null}],\"total\":[{\"sitio\":\"Camansi\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Club\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Kawayan\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Kolo\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Larima\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Lawis\",\"purok\":\"Purok 4\",\"families\":null,\"persons\":null},{\"sitio\":\"Manga\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Manggasan\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Paglaum\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"San\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Tromar\",\"purok\":\"Purok 3\",\"families\":null,\"persons\":null},{\"sitio\":\"Tupas\",\"purok\":\"Purok 1\",\"families\":null,\"persons\":null},{\"sitio\":\"Viking\",\"purok\":\"Purok 2\",\"families\":null,\"persons\":null},{\"sitio\":\"Ybanez Compounds\",\"purok\":\"Purok 4\",\"families\":null,\"persons\":null}]},\"inside_demographics\":[[\"Male\",null],[\"Female\",null],[\"Infants (under 1)\",null],[\"Children (1\\u201317)\",null],[\"Elderly (60+)\",null],[\"PWD\",null],[\"Pregnant\",null],[\"Lactating\",null]]},\"weather\":{\"condition\":\"Rainy\",\"wind\":\"14.30 km/h NE\",\"rainfall\":\"0.20 mm\",\"temperature\":\"27 C\",\"source\":\"Open-Meteo Forecast API - 2:15 PM\",\"advisory\":\"High rainfall potential. Monitor flood-prone and low-lying puroks. Confirm official warnings through PAGASA before broadcasting.\"},\"household\":{\"total\":14,\"reported\":0,\"progress_percent\":0,\"progress_text\":\"0%\",\"progress_sub\":\"0 / 14\",\"safe_total\":0,\"safe_only\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":14,\"safe_percent\":0,\"evacuated_percent\":0,\"unsafe_percent\":0,\"unchecked_percent\":100,\"affected\":0,\"details\":[],\"puroks\":[{\"purok\":\"Purok 1\",\"sitio\":\"Camansi\",\"persons\":2,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":1,\"sitio_id\":1,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"purok\":\"Purok 2\",\"sitio\":\"Club\",\"persons\":2,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":5,\"sitio_id\":2,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"purok\":\"Purok 3\",\"sitio\":\"Kawayan\",\"persons\":2,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":10,\"sitio_id\":3,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"purok\":\"Purok 1\",\"sitio\":\"Kolo\",\"persons\":2,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":11,\"sitio_id\":4,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"purok\":\"Purok 2\",\"sitio\":\"Larima\",\"persons\":2,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":49,\"sitio_id\":14,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"purok\":\"Purok 4\",\"sitio\":\"Lawis\",\"persons\":2,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":18,\"sitio_id\":5,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"purok\":\"Purok 2\",\"sitio\":\"Manga\",\"persons\":2,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":21,\"sitio_id\":6,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"purok\":\"Purok 3\",\"sitio\":\"Manggasan\",\"persons\":2,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":26,\"sitio_id\":7,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"purok\":\"Purok 1\",\"sitio\":\"Paglaum\",\"persons\":2,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":27,\"sitio_id\":8,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"purok\":\"Purok 2\",\"sitio\":\"San\",\"persons\":2,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":32,\"sitio_id\":9,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"purok\":\"Purok 3\",\"sitio\":\"Tromar\",\"persons\":2,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":36,\"sitio_id\":10,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"purok\":\"Purok 1\",\"sitio\":\"Tupas\",\"persons\":2,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":38,\"sitio_id\":11,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"purok\":\"Purok 2\",\"sitio\":\"Viking\",\"persons\":2,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":42,\"sitio_id\":12,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"purok\":\"Purok 4\",\"sitio\":\"Ybanez Compounds\",\"persons\":2,\"affected_persons\":0,\"affected\":0,\"reported\":0,\"coverage\":\"0%\",\"purok_id\":47,\"sitio_id\":13,\"total\":1,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1}],\"sitios\":[{\"sitio\":\"Camansi\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Club\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Kawayan\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Kolo\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Larima\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Lawis\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Manga\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Manggasan\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Paglaum\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"San\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Tromar\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Tupas\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Viking\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1},{\"sitio\":\"Ybanez Compounds\",\"total\":1,\"reported\":0,\"affected\":0,\"safe\":0,\"evacuated\":0,\"unsafe\":0,\"unchecked\":1}]},\"casualties\":{\"deaths\":null,\"missing\":null,\"injured\":null,\"rescued\":null,\"unsafe\":null},\"dispatch\":{\"total\":0,\"dispatched\":0,\"on_scene\":0,\"completed\":0,\"rows\":[],\"timeline\":[{\"time\":\"Nov 07, 2026 2:26 PM\",\"title\":\"Public broadcast\",\"actor\":\"BAKWIT NA ALL ASAP\",\"detail\":\"Barangay Wide alert sent\",\"status\":\"Saved\",\"tone\":\"green\"},{\"time\":\"Nov 07, 2026 2:43 PM\",\"title\":\"Public broadcast\",\"actor\":\"BAKWIT NA ALL ASAP\",\"detail\":\"Barangay Wide alert sent\",\"status\":\"Saved\",\"tone\":\"green\"}],\"raw_outcomes\":[{\"safe_count\":null,\"evacuated_count\":null,\"unsafe_count\":null,\"injured_count\":null,\"missing_count\":null}]},\"evacuation\":{\"households\":[],\"members\":[],\"sites\":[]},\"damage\":{\"partial\":null,\"total\":null,\"cost\":null},\"resources\":{\"needs_validation\":0,\"verified\":0,\"forwarded\":0,\"returned\":0,\"rows\":[]},\"actions_text\":\"Closed active event \\\"BAGYONG ANNA\\\". Summary: 0/14 households reported; safe total 0; evacuated 0; unsafe 0; status logs 0; dispatch assignments 0; resource requests 0; weather snapshots 1; broadcasts 2; situation reports 0.\",\"included_sections\":[\"I\",\"II\",\"IV\",\"V\",\"VI\",\"VII\"]}','generated',NULL,NULL,NULL,0,'2026-11-08 08:45:52',NULL,'2026-11-08 08:45:52','4.0','final',NULL,'[]');
/*!40000 ALTER TABLE `situation_reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `status_reminders`
--

DROP TABLE IF EXISTS `status_reminders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `status_reminders`
--

LOCK TABLES `status_reminders` WRITE;
/*!40000 ALTER TABLE `status_reminders` DISABLE KEYS */;
/*!40000 ALTER TABLE `status_reminders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sync_events`
--

DROP TABLE IF EXISTS `sync_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sync_events`
--

LOCK TABLES `sync_events` WRITE;
/*!40000 ALTER TABLE `sync_events` DISABLE KEYS */;
/*!40000 ALTER TABLE `sync_events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `trip_points`
--

DROP TABLE IF EXISTS `trip_points`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `trip_points`
--

LOCK TABLES `trip_points` WRITE;
/*!40000 ALTER TABLE `trip_points` DISABLE KEYS */;
/*!40000 ALTER TABLE `trip_points` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `trusted_households`
--

DROP TABLE IF EXISTS `trusted_households`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `trusted_households`
--

LOCK TABLES `trusted_households` WRITE;
/*!40000 ALTER TABLE `trusted_households` DISABLE KEYS */;
INSERT INTO `trusted_households` VALUES ('TH-20261107-IPTH2','HH-2026-0009','HH-2026-0012','Close Friend\'s Household','validated','[]','696c4ed4-679a-4dfa-ae3e-3ccdb2a4eb05','6ac99fba-23a9-41ce-bfab-a0e3068f7dd9','2026-11-07 15:05:14','2026-11-07 15:04:29','2026-11-07 15:05:14');
/*!40000 ALTER TABLE `trusted_households` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `unit_allocations`
--

DROP TABLE IF EXISTS `unit_allocations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `unit_allocations` (
  `allocation_id` int NOT NULL AUTO_INCREMENT,
  `evacuation_id` int NOT NULL,
  `unit_id` int NOT NULL,
  `assigned_by` varchar(255) DEFAULT NULL,
  `selected_by_resident` tinyint(1) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`allocation_id`),
  KEY `idx_unit_alloc_evac` (`evacuation_id`),
  KEY `idx_unit_alloc_unit` (`unit_id`),
  KEY `idx_unit_alloc_assigned_by` (`assigned_by`),
  CONSTRAINT `fk_unit_alloc_assigned_by` FOREIGN KEY (`assigned_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_unit_alloc_evac` FOREIGN KEY (`evacuation_id`) REFERENCES `evacuation_records` (`evacuation_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_unit_alloc_unit` FOREIGN KEY (`unit_id`) REFERENCES `accommodation_units` (`unit_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `unit_allocations`
--

LOCK TABLES `unit_allocations` WRITE;
/*!40000 ALTER TABLE `unit_allocations` DISABLE KEYS */;
INSERT INTO `unit_allocations` VALUES (3,1,11,'EAD-2026-ADMIN1',0,'2026-11-08 02:49:43'),(4,9,11,'EPE-2026-JKSM7O',0,'2026-11-08 04:04:40'),(5,10,12,'EPE-2026-JKSM7O',0,'2026-11-08 04:06:53'),(6,11,13,'EPE-2026-A7ZGO8',0,'2026-11-08 04:27:13'),(7,13,5,'EPE-2026-A7ZGO8',0,'2026-11-08 11:44:12');
/*!40000 ALTER TABLE `unit_allocations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `urgency_levels`
--

DROP TABLE IF EXISTS `urgency_levels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `urgency_levels` (
  `urgency_id` int unsigned NOT NULL AUTO_INCREMENT,
  `urgency_key` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `urgency_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`urgency_id`),
  UNIQUE KEY `urgency_levels_urgency_key_unique` (`urgency_key`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `urgency_levels`
--

LOCK TABLES `urgency_levels` WRITE;
/*!40000 ALTER TABLE `urgency_levels` DISABLE KEYS */;
INSERT INTO `urgency_levels` VALUES (1,'low','Low'),(2,'medium','Medium'),(3,'high','High'),(4,'critical','Critical');
/*!40000 ALTER TABLE `urgency_levels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_notifications`
--

DROP TABLE IF EXISTS `user_notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
  CONSTRAINT `fk_user_notifications_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_notifications`
--

LOCK TABLES `user_notifications` WRITE;
/*!40000 ALTER TABLE `user_notifications` DISABLE KEYS */;
INSERT INTO `user_notifications` VALUES (1,'EPE-2026-PZYGCS','center_assignment','Evacuation Center Assignment','You have been assigned to Alaska Elementary School by Evacuation Admin.','{\"center_id\": \"EC-2026-KOR6F7\", \"assigned_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\"}',NULL,'2026-11-08 03:25:00','2026-11-08 03:25:00'),(2,'EPE-2026-A7ZGO8','center_unassignment','Center Assignment Updated','You have been unassigned from Mambaling Barangay Gymnasium / Covered Court by Evacuation Admin.','{\"assigned_by\": \"Evacuation Admin\"}',NULL,'2026-11-08 03:28:13','2026-11-08 03:28:13'),(3,'EPE-2026-A7ZGO8','center_assignment','Evacuation Center Assignment','You have been assigned to Alaska Elementary School by Evacuation Admin.','{\"center_id\": \"EC-2026-KOR6F7\", \"assigned_by\": \"Evacuation Admin\", \"center_name\": \"Alaska Elementary School\"}','2026-11-08 03:43:37','2026-11-08 03:28:18','2026-11-08 03:43:37'),(4,'EPE-2026-PERS1','center_assignment','Evacuation Center Assignment','You have been assigned to Mambaling National High School by Evacuation Admin.','{\"center_id\": \"EC-2026-ZMYOKS\", \"assigned_by\": \"Evacuation Admin\", \"center_name\": \"Mambaling National High School\"}',NULL,'2026-11-08 03:30:53','2026-11-08 03:30:53'),(5,'EPE-2026-PERS1','center_assignment','Evacuation Center Assignment','You have been assigned to Mambaling Elementary School by System Super Admin.','{\"center_id\": \"EC-2026-9M2PAG\", \"assigned_by\": \"System Super Admin\", \"center_name\": \"Mambaling Elementary School\"}',NULL,'2026-11-08 04:55:19','2026-11-08 04:55:19'),(6,'EPE-2026-PERS1','center_unassignment','Center Assignment Updated','You have been unassigned from Mambaling Elementary School by System Super Admin.','{\"assigned_by\": \"System Super Admin\"}',NULL,'2026-11-08 04:55:21','2026-11-08 04:55:21'),(7,'EPE-2026-PERS1','center_assignment','Evacuation Center Assignment','You have been assigned to Mambaling National High School by System Super Admin.','{\"center_id\": \"EC-2026-ZMYOKS\", \"assigned_by\": \"System Super Admin\", \"center_name\": \"Mambaling National High School\"}',NULL,'2026-11-08 04:55:22','2026-11-08 04:55:22'),(8,'EPE-2026-2FTUEZ','center_assignment','Evacuation Center Assignment','You have been assigned to Mambaling Barangay Hall by System Super Admin.','{\"center_id\": \"EC-2026-G7LY71\", \"assigned_by\": \"System Super Admin\", \"center_name\": \"Mambaling Barangay Hall\"}',NULL,'2026-11-08 06:35:45','2026-11-08 06:35:45'),(9,'EPE-2026-9REYER','center_assignment','Evacuation Center Assignment','You have been assigned to Mambaling Barangay Gymnasium / Covered Court by System Super Admin.','{\"center_id\": \"EC-2026-BDAARS\", \"assigned_by\": \"System Super Admin\", \"center_name\": \"Mambaling Barangay Gymnasium / Covered Court\"}',NULL,'2026-11-08 06:38:27','2026-11-08 06:38:27'),(10,'EPE-2026-O6OUOD','center_assignment','Evacuation Center Assignment','You have been assigned to Mambaling National High School by System Super Admin.','{\"center_id\": \"EC-2026-ZMYOKS\", \"assigned_by\": \"System Super Admin\", \"center_name\": \"Mambaling National High School\"}',NULL,'2026-11-08 06:39:40','2026-11-08 06:39:40');
/*!40000 ALTER TABLE `user_notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` varchar(255) NOT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `username` varchar(100) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role_id` int DEFAULT NULL,
  `contact_number` varchar(50) DEFAULT NULL,
  `assigned_center_id` varchar(255) DEFAULT NULL,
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
  `security_question_1` varchar(100) DEFAULT NULL,
  `security_answer_1` varchar(255) DEFAULT NULL,
  `security_question_2` varchar(100) DEFAULT NULL,
  `security_answer_2` varchar(255) DEFAULT NULL,
  `password_changed_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `uk_users_member` (`member_id`),
  KEY `idx_users_household` (`household_id`),
  KEY `idx_users_role` (`role_id`),
  KEY `idx_users_email` (`email`),
  KEY `idx_users_contact` (`contact_number`),
  KEY `idx_users_username` (`username`),
  KEY `idx_users_assigned_center` (`assigned_center_id`),
  KEY `idx_users_deleted` (`deleted_at`),
  CONSTRAINT `fk_users_assigned_center` FOREIGN KEY (`assigned_center_id`) REFERENCES `evacuation_centers` (`evacuation_center_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_users_household` FOREIGN KEY (`household_id`) REFERENCES `households` (`household_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_users_member` FOREIGN KEY (`member_id`) REFERENCES `household_members` (`member_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_users_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES ('085d6049-71bf-4b44-99dd-6a73e5223bfd','Pedro','Garcia Padilla','Pedro Garcia Padilla','hh_2026_0003','pedropadilla.hh03@example.com',NULL,'$2y$12$uaWeyniB6TubimwNnfmwleMZbO7J4SJXJfDpI.Ax6pq6H6FG..nyq',6,'09171234503',NULL,'HH-2026-0003',NULL,1,1,'UKMUDS85fnbq',NULL,'2026-10-31 02:46:45','2026-10-31 10:46:45',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('1372da0d-e8bb-48e9-9771-c1ec6f8db5ff','Juan','Reyes Dela Cruz','Juan Reyes Dela Cruz','hh_2026_0001','juandelacruz.hh01@example.com',NULL,'$2y$12$QDz1sx5Nd3/ArSeuFE35u.NLWbJEivhznjlEarePttFAjlHJMs42S',6,'09171234501',NULL,'HH-2026-0001',NULL,1,1,'JTU0DF82cmql',NULL,'2026-10-31 02:46:30','2026-10-31 10:46:30',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('2b994e43-606c-415f-a917-0d4fe2d486fc','Ana','Bautista Torres','Ana Bautista Torres','hh_2026_0004','anatorres.hh04@example.com',NULL,'$2y$12$1S05ExBkDMlGUAKoqjFipuQQsLKD9yZIRyXosadB31jZC2j5GWCWi',6,'09171234504',NULL,'HH-2026-0004',NULL,1,1,'OB0OT287fe8q',NULL,'2026-10-31 02:46:53','2026-10-31 10:46:53',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('305b78a9-55a6-49a1-826e-20581ab0d7a5','Patricia','Santiago Lopez','Patricia Santiago Lopez','hh_2026_0014','patricialopez.hh14@example.com',NULL,'$2y$12$Sz2tBrQlDrBeNsUszpt0ouaJt2K6S8UWYOwITCvaauDwDsB06W3Oa',6,'09171234514',NULL,'HH-2026-0014',NULL,1,1,'GKN1E612yk9m',NULL,'2026-10-31 02:48:08','2026-10-31 10:48:08',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('307fd6f6-83fb-45bf-a9d4-7d0d21723d51','Gabriel','Tan Reyes','Gabriel Tan Reyes','hh_2026_0002','gabrielreyes.hh02@example.com',NULL,'$2y$12$7GeGt4QRE/wi2ahvoddvyOnoSqzPy7p.G3N/IdVlTUh0Kn/kZv7jC',6,'09171234502',NULL,'HH-2026-0002',NULL,1,1,'YPBSB347nx9e',NULL,'2026-10-31 02:46:38','2026-10-31 10:46:38',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('450dbcd5-5da8-4898-a25c-a9fc15848b09','Marites','Gomez Castro','Marites Gomez Castro','hh_2026_0012','maritescastro.hh12@example.com',NULL,'$2y$12$dXZjEtlYMtnPbLyUZCaNAu4fVjlVfBz7RXamDynQxQyxck7sF/CsG',6,'09171234512',NULL,'HH-2026-0012',NULL,1,1,'WQ4LBO22x92r',NULL,'2026-10-31 02:47:53','2026-10-31 10:47:53',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('49eb3bec-618a-4371-8b32-29135f5785b3','Barangay','Encoder','Barangay Encoder','encoder','encoder@safetrack.com',NULL,'$2y$12$hIWHol8UAEVUXzRtIFSUKebxd8pj4AOwRpRl1flQXcHUczWSKY8Ry',5,NULL,NULL,NULL,NULL,1,0,NULL,NULL,'2026-10-31 02:01:41','2026-10-31 10:01:41',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('566dd17c-aa55-47cf-8d1a-426e5540e8d1','Luis','Castro Villanueva','Luis Castro Villanueva','hh_2026_0013','luisvillanueva.hh13@example.com',NULL,'$2y$12$9aTLFG8uT3W.Z02s5zpeoeovY5j7ZBvMStn4wVLLGSDJNKPmXl9RG',6,'09171234513',NULL,'HH-2026-0013',NULL,1,1,'AOTXBB18akjn',NULL,'2026-10-31 02:48:01','2026-10-31 10:48:01',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('58968f34-9932-4b93-8478-8fb918041441','Antonio','Cruz Salcedo','Antonio Cruz Salcedo','hh_2026_0011','antoniosalcedo.hh11@example.com',NULL,'$2y$12$6lga/1H4ZjGfwZrIpHuFW.5tCvMROzU5ea4qF8sg.axHjXdwF1jtm',6,'09171234511',NULL,'HH-2026-0011',NULL,1,1,'ZVPCG324waay',NULL,'2026-10-31 02:47:45','2026-10-31 10:47:45',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('696c4ed4-679a-4dfa-ae3e-3ccdb2a4eb05','Teresa','Del Rosario','Teresa Ramos Del Rosario','HM-0009-1',NULL,NULL,'$2y$12$SNaT3K5PoPYlBYBkvMFAd.06jheSzwZDJTictiEGXm3a6bFuFxKd.',6,NULL,NULL,'HH-2026-0009','HM-0009-1',1,0,NULL,NULL,'2026-11-07 06:57:42','2026-11-07 14:57:42',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('6ac99fba-23a9-41ce-bfab-a0e3068f7dd9','Joshua','Castro','Joshua Gomez Castro','HM-0012-2',NULL,NULL,'$2y$12$dXZjEtlYMtnPbLyUZCaNAu4fVjlVfBz7RXamDynQxQyxck7sF/CsG',6,NULL,NULL,'HH-2026-0012','HM-0012-2',1,0,NULL,NULL,'2026-11-07 06:59:09','2026-11-07 14:59:09',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('817a8f3b-ae52-4ebd-b0a8-c63fd21e72aa','Carlos','Aquino Gonzales','Carlos Aquino Gonzales','hh_2026_0008','carlosgonzales.hh08@example.com',NULL,'$2y$12$q7Q/t98mfl5x0olos66RCO/PWrnDc6EDqBT8MGUo33nWl6LJPY2PW',6,'09171234508',NULL,'HH-2026-0008',NULL,1,1,'HQWEJ872yeyn',NULL,'2026-10-31 02:47:19','2026-10-31 10:47:19',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('93b3ffc5-19bf-4489-94de-bba095b31549','Renato','Lim Navarro','Renato Lim Navarro','hh_2026_0005','renatonavarro.hh05@example.com',NULL,'$2y$12$Np0JXzbjFVqWUWwnqhehDeEDy9wcgHB6G6Eoev4QUGUBqYQlXRDD6',6,'09171234505',NULL,'HH-2026-0005',NULL,1,1,'VQVNHN57x1mj',NULL,'2026-10-31 02:47:00','2026-10-31 10:47:00',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('b914f59f-b3b4-443b-a14a-e46bb6164d2f','Rosa','Mendoza Flores','Rosa Mendoza Flores','hh_2026_0007','rosaflores.hh07@example.com',NULL,'$2y$12$s2ehtu7ltIivM4R2w5C/FOTdrkNG/yg.3habwkCXYrMdb6fOERTWu',6,'09171234507',NULL,'HH-2026-0007',NULL,1,1,'HJVXNW33vckr',NULL,'2026-10-31 02:47:13','2026-10-31 10:47:13',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('c60cf187-612d-4ea8-87f7-71a6486bb7b2','Teresa','Ramos Del Rosario','Teresa Ramos Del Rosario','hh_2026_0009','teresadelrosario.hh08@example.com',NULL,'$2y$12$SNaT3K5PoPYlBYBkvMFAd.06jheSzwZDJTictiEGXm3a6bFuFxKd.',6,'09171234509',NULL,'HH-2026-0009',NULL,1,1,'EZEMMI812k65',NULL,'2026-10-31 02:47:30','2026-10-31 10:47:30',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('c73453d7-dac7-4a3b-98fc-70d28f01ae1f','Roberto','Dizon Mercado','Roberto Dizon Mercado','hh_2026_0006','robertomercado.hh06@example.com',NULL,'$2y$12$.fH4LH19tcRGUsRHHpjLLOlIEiWB700xaelJm5LTW/bdmCqxxTn3K',6,'09171234506',NULL,'HH-2026-0006',NULL,1,1,'HWTHGC67rh7l',NULL,'2026-10-31 02:47:06','2026-10-31 10:47:06',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('d6d8cf00-3bcc-40d2-bae0-8b4e5e0783a1','Dennis','Valderama Santos','Dennis Valderama Santos','hh_2026_0010','dennissantos.hh10@example.com',NULL,'$2y$12$p6B2shVo6VupGh5ugQE/B.L/TNPcShID/AW3EwGKb4jpKVB1fB/7u',6,'09171234510',NULL,'HH-2026-0010',NULL,1,1,'AQ6VGX75s042',NULL,'2026-10-31 02:47:37','2026-10-31 10:47:37',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('EAD-2026-ADMIN1','Evacuation','Admin','Evacuation Admin',NULL,NULL,NULL,'$2y$12$wrLPvrZsjMnF7VuT4/aG1eicoxX1f/bjF7VQ4USyXTFRyOYJZa3qG',2,'09999999999',NULL,NULL,NULL,1,0,NULL,NULL,'2026-10-30 04:35:54','2026-10-30 12:31:05',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('ed0647f3-e24a-48a2-b9f6-e12bf98a24ab','Barangay','Captain','Barangay Captain','captain','captain@safetrack.com',NULL,'$2y$12$4YLV9ryjoMusKnw5CGWAG.eWyFVfwocJKWlRlH/7VVgvN75b/XNK6',4,NULL,NULL,NULL,NULL,1,0,NULL,NULL,'2026-10-31 02:01:40','2026-10-31 10:01:40',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('EPE-2026-2FTUEZ','Danica','Gelbolingo',NULL,NULL,NULL,NULL,'$2y$12$Dcaap37OYm3FXlars8XwV.3I3Ch3bUC1ynGh8hYJKknjkEsWBtONq',3,'09274481629','EC-2026-G7LY71',NULL,NULL,NULL,0,NULL,NULL,'2026-11-08 06:35:45','2026-11-08 14:35:44',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('EPE-2026-9REYER','Anna','Rebs',NULL,NULL,NULL,NULL,'$2y$12$dobNBv90niilDkJON/I8Se2QtmiY7huk2KQ.KsvBOC.d4S4ry5Q4i',3,'09462770823','EC-2026-BDAARS',NULL,NULL,NULL,0,NULL,NULL,'2026-11-08 06:38:27','2026-11-08 14:37:54',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('EPE-2026-A7ZGO8','Anna','Villadolid','Anna Villadolid',NULL,NULL,NULL,'$2y$12$JoG0fvF.siL.c3rT/TFTOuvCV7LrYpsZ94gXGJAPoWSAttGfxn1QS',3,'09649691908','EC-2026-KOR6F7',NULL,NULL,1,0,NULL,NULL,'2026-11-08 03:28:18','2026-10-30 12:35:14',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('EPE-2026-JICFBC','Kent','John Navarro','Kent John Navarro',NULL,NULL,NULL,'$2y$12$JoG0fvF.siL.c3rT/TFTOuvCV7LrYpsZ94gXGJAPoWSAttGfxn1QS',3,'09261735931','EC-2026-KOR6F7',NULL,NULL,1,0,NULL,NULL,'2026-10-30 04:35:55','2026-10-30 12:35:14',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('EPE-2026-JKSM7O','Klint','Ruales','Klint Ruales',NULL,NULL,NULL,'$2y$12$nmmAFUrCWuFKQoiX42RBheB0EUDTWjvTzFshfprKfOmpTEFHVe412',3,'09553710861','EC-2026-9M2PAG',NULL,NULL,1,0,NULL,NULL,'2026-11-06 22:23:01','2026-10-30 12:35:14',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('EPE-2026-O6OUOD','Nics','GelToms',NULL,NULL,NULL,NULL,'$2y$12$9FN09fOdX3qpEU7U0BL/Q.75OBSV61Wqp/3oUojZMSyYViBZw4x2G',3,'09089445140','EC-2026-ZMYOKS',NULL,NULL,NULL,0,NULL,NULL,'2026-11-08 06:39:40','2026-11-08 14:39:39',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('EPE-2026-PERS1','Evacuation','Personnel','Evacuation Personnel',NULL,NULL,NULL,'$2y$12$JoG0fvF.siL.c3rT/TFTOuvCV7LrYpsZ94gXGJAPoWSAttGfxn1QS',3,'09888888888','EC-2026-ZMYOKS',NULL,NULL,1,0,NULL,NULL,'2026-11-08 04:55:22','2026-10-30 12:35:14',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('EPE-2026-PZYGCS','Maria','Santos','Maria Santos',NULL,NULL,NULL,'$2y$12$JoG0fvF.siL.c3rT/TFTOuvCV7LrYpsZ94gXGJAPoWSAttGfxn1QS',3,'+639111111111','EC-2026-KOR6F7',NULL,NULL,1,0,NULL,NULL,'2026-11-08 03:25:00','2026-10-30 12:35:14',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('EPE-2026-UQBFZH','Mark','Zucker','Mark Zucker',NULL,NULL,NULL,'$2y$12$JoG0fvF.siL.c3rT/TFTOuvCV7LrYpsZ94gXGJAPoWSAttGfxn1QS',3,'09363488085','EC-2026-BDAARS',NULL,NULL,1,0,NULL,NULL,'2026-10-30 04:35:55','2026-10-30 12:35:14',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('SUP-2026-SUPER1','System','Super Admin','System Super Admin','superadmin','superadmin@safetrack.com',NULL,'$2y$12$ix7yehRxjxokCChh65o/MO9JCxrVNgzM/s2fa2iwQqviF7prn1fUm',1,'09123456789',NULL,NULL,NULL,1,0,NULL,NULL,'2026-10-31 02:01:39','2026-10-30 12:30:57',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-CHAIR-0001','Nina Kathleen','Barro','Nina Kathleen Barro','BDRRM-HQCC-11000',NULL,NULL,'$2y$12$VIdNx.JALT8m1YD2WBFcXubWKTjuQJwWRpMoFVvxGIko/Kp0zHqh.',1,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-10-31 08:39:02','2026-10-31 16:39:02',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-CWT-200000','Ryan','Aquino','Ryan D. Aquino','BDRRM-CWT-11000',NULL,NULL,'$2y$12$U18OkSIGccKlnPaEVLyxru8w3rJU.8kAgDdS6EVXwiMUUYHhzMIX2',13,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:07','2026-11-03 20:03:07',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-CWT-200001','Mae','Castillo','Mae L. Castillo','BDRRM-CWT-11001',NULL,NULL,'$2y$12$Dsah4pmNDaMGLqXTeG9ot.RdNubSUGR2f7yFW/LGoGUjdK73Z1eze',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:07','2026-11-03 20:03:07',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-CWT-200002','Gabriel','Serrano','Gabriel T. Serrano','BDRRM-CWT-11002',NULL,NULL,'$2y$12$T5cn/bjgiWEO6rQ.FUKk5uwRxeCaEuW0VE3ufVF0fIgOGOEb26tTi',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:07','2026-11-03 20:03:07',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-CWT-200003','Sofia','Delos Reyes','Sofia M. Delos Reyes','BDRRM-CWT-11003',NULL,NULL,'$2y$12$GN9C3f5HH5zQ33QkfUiVLOcsyrk3bonMUzs1PmqneXI7cCwvobQUy',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:07','2026-11-03 20:03:07',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-CWT-200004','Nathan','Villamor','Nathan C. Villamor','BDRRM-CWT-11004',NULL,NULL,'$2y$12$O9XSSuIp1YwOuOEIobreFeWxMBkRN04zWV5CEG0UjkTPU/vyqqjH.',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:08','2026-11-03 20:03:08',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-CWT-200005','Alyssa','Domingo','Alyssa P. Domingo','BDRRM-CWT-11005',NULL,NULL,'$2y$12$0p7Fa1u9gpaL2Ob/J7EsvOSVCKujZbSQijpdBuJQz5QEJE3HRmmKm',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:08','2026-11-03 20:03:08',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-ECM-200000','Hannah','Garcia','Hannah P. Garcia','BDRRM-ECM-2000',NULL,NULL,'$2y$12$3x9.KzlL7auAUkkn870FHe2NubcGdy.mtqLlxs9bwG6Ikj3Los9xG',13,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:04','2026-11-03 20:03:04',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-ECM-200001','Eric','Lopez','Eric N. Lopez','BDRRM-ECM-2001',NULL,NULL,'$2y$12$3YcC60qFJ5ENFsCSmstBqOdfKxrH5bJMgkm1znaM0AjIvPF2vtzjC',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:04','2026-11-03 20:03:04',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-ECM-200002','Samuel','Navarro','Samuel B. Navarro','BDRRM-ECM-2002',NULL,NULL,'$2y$12$bpEbnC/Rh.RwQk6VR5YPwONsN5qV.rVypfHZoDnT.ajNK9AYwvQl6',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:05','2026-11-03 20:03:05',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-ECM-200003','Kiara','Torres','Kiara F. Torres','BDRRM-ECM-2003',NULL,NULL,'$2y$12$B05DsrNBXhbUfnnAmvJvfOiDI2BGArFzcnMI/YTapxiQYNhe3773K',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:05','2026-11-03 20:03:05',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-ECM-200004','Patrick','Gonzales','Patrick C. Gonzales','BDRRM-ECM-2004',NULL,NULL,'$2y$12$LS.NjGLlAwXFc5XxMhddVOUJNYr8Q6UFdvHonLQOQAte0cYMCJ/KO',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:05','2026-11-03 20:03:05',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-ECM-200005','Liza','Mercado','Liza T. Mercado','BDRRM-ECM-2005',NULL,NULL,'$2y$12$OO7RiKx.QQZ1Lm4gTVuMZeTEAVENICWu/zeCeA/vu2kQpx86U.9e2',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:05','2026-11-03 20:03:05',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-FMT-200000','Francis','Aguilar','Francis L. Aguilar','BDRRM-FMT-5000',NULL,NULL,'$2y$12$rVzgsM75mnVxOP7GIAq58.7PWA/NOZ.elfGVY4qPGOmtGuL6Y/342',13,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:08','2026-11-03 20:03:08',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-FMT-200001','Orlando','Villacorta','Orlando P. Villacorta','BDRRM-FMT-5001',NULL,NULL,'$2y$12$RVcu6pgD05wqjup32IpEhODhsdgsw2.mU2szki64xMPigPN5lbqJm',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:08','2026-11-03 20:03:08',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-FMT-200002','Martin','Enriquez','Martin J. Enriquez','BDRRM-FMT-5002',NULL,NULL,'$2y$12$epR0VnwxJczBElPyq/Gg6On5HcPYJOBgRtvKmGYq.SlYnvIW..H/K',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:09','2026-11-03 20:03:09',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-FMT-200003','Katrina','Fuentes','Katrina S. Fuentes','BDRRM-FMT-5003',NULL,NULL,'$2y$12$ZGoBwL7yTbUjcZ4UC.GTiuiGr.a1epiye6870fFTgSH/ztk74i5cm',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:09','2026-11-03 20:03:09',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-FMT-200004','Joel','Magbanua','Joel B. Magbanua','BDRRM-FMT-5004',NULL,NULL,'$2y$12$EjbxG2mLEMQtyNeC8qNS6.8t1XGKrKjur4uJQqfnAUa2hHL7ZTxXm',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:09','2026-11-03 20:03:09',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-FMT-200005','Bianca','Manalo','Bianca R. Manalo','BDRRM-FMT-5005',NULL,NULL,'$2y$12$RIteDkDm29bARuyrHImODu3kGIOwQHqOuQ2.1ZmSMuM28xpMIwppi',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:09','2026-11-03 20:03:09',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-HFAPS-200000','Vinzon','Arellano','Vinzon D. Arellano','BDRRM-HFAPS-3000',NULL,NULL,'$2y$12$vyxU3fnsMn1lnhK41Vzts.U3YezFbYRIJxcntlJxWgXnRo.8Hwv9i',13,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:03','2026-11-03 20:03:03',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-HFAPS-200001','Lea','Santos','Lea M. Santos','BDRRM-HFAPS-3001',NULL,NULL,'$2y$12$firRPewQrqO8.AAoxMCiU.oYj4kYYz8SRTuWEigU/3kEx3TQ89mi.',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:03','2026-11-03 20:03:03',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-HFAPS-200002','Mark','Bautista','Mark J. Bautista','BDRRM-HFAPS-3002',NULL,NULL,'$2y$12$I0bn2FKEeyCq2LQsnA.lg.JuZ0JnqitR5mIssduRIUtcVPy3KhdNS',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:03','2026-11-03 20:03:03',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-HFAPS-200003','Andrea','Lim','Andrea C. Lim','BDRRM-HFAPS-3003',NULL,NULL,'$2y$12$9eHzSXx4Da2.Md3kNSchYemkOq6lY9MeGqc6tF82vh4YfbNjitQxK',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:04','2026-11-03 20:03:04',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-HFAPS-200004','Noel','Villanueva','Noel R. Villanueva','BDRRM-HFAPS-3004',NULL,NULL,'$2y$12$1rZq22fsq0OOKQ56Gq/aCOv2n6bUvmJSkGWW1LqI7zzxa59tFK63K',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:04','2026-11-03 20:03:04',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-HFAPS-200005','Patricia','Ramos','Patricia G. Ramos','BDRRM-HFAPS-3005',NULL,NULL,'$2y$12$lwOVTn8OMApwjlFQTQpRL.SsMO4x2BIVyx9/Fh52kghJRvRAxCKdq',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:04','2026-11-03 20:03:04',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-OPS-0001','Kathleen','Barro','Kathleen Barro','BDRRM-HQCC-11001',NULL,NULL,'$2y$12$w678NYPmH.VSNghpFbdMTuLwlNEI2D0ROn1Znf.IA0Dfk.FFrREy.',2,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-10-31 08:44:18','2026-10-31 16:44:18',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-RDANA-200000','Grace','Velasco','Grace N. Velasco','BDRRM-RDANA-9000',NULL,NULL,'$2y$12$hGKNauEbdEvb3aokYACHjOihAjvZoKlltQt35goW9qPDTJ3Xp70/K',13,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:10','2026-11-03 20:03:10',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-RDANA-200001','Ramon','Padilla','Ramon C. Padilla','BDRRM-RDANA-9001',NULL,NULL,'$2y$12$25cqo0xDTPf4iwBzSA7Fge5DyU3Ivwhe3VpMjLXn09gACHtyMv/Cq',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:10','2026-11-03 20:03:10',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-RDANA-200002','Nicole','Abad','Nicole F. Abad','BDRRM-RDANA-9002',NULL,NULL,'$2y$12$mU/xWIUj7LV5DDku31z2TeVrIybJtyjknIU84FRB2/HIB5GOnrQAi',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:10','2026-11-03 20:03:10',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-RDANA-200003','Anton','Cabahug','Anton M. Cabahug','BDRRM-RDANA-9003',NULL,NULL,'$2y$12$2tEyr46I0eEsJFY/S2YPPeq1iQIiPGRaFE3wbaJj4oJC2rxx69i3O',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:10','2026-11-03 20:03:10',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-RDANA-200004','Elaine','Yap','Elaine T. Yap','BDRRM-RDANA-9004',NULL,NULL,'$2y$12$qvbbzboLsSMqELnWcrupneyG9zyJhErckA9BNxyxkmLWoD6vrqOOC',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:10','2026-11-03 20:03:10',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-RDANA-200005','Julius','Ledesma','Julius R. Ledesma','BDRRM-RDANA-9005',NULL,NULL,'$2y$12$9W3SmwkD6fveRBro.RDqC.cTvx5NzgHgjKVdoHQvamgvNN6EBhT9.',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:11','2026-11-03 20:03:11',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-RDT-200000','Dennis','Uy','Dennis M. Uy','BDRRM-RDT-6000',NULL,NULL,'$2y$12$2vlyS/ZkAbkTdEwojidV2./cA8cQjEjEFylBSRk62Ff3yq7Mawfti',13,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:06','2026-11-03 20:03:06',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-RDT-200001','Marco','Tan','Marco V. Tan','BDRRM-RDT-6001',NULL,NULL,'$2y$12$cOAe1PZg18hXq/2z2pCM7eiky.rrmdF7LAb60UGZGwvR.h8jQlpCu',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:06','2026-11-03 20:03:06',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-RDT-200002','Abigail','Cruz','Abigail S. Cruz','BDRRM-RDT-6002',NULL,NULL,'$2y$12$KdHy8VqL1nxypWYk1woDBuP01HUUSPaAK19aWh8MUSmrZ.EOp5SwS',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:06','2026-11-03 20:03:06',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-RDT-200003','Harold','Ong','Harold P. Ong','BDRRM-RDT-6003',NULL,NULL,'$2y$12$y71dSgl0y/uMc/bjkq6v5.3WBt7z0QwNA2xlErkB8VhvGJghq2vbG',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:06','2026-11-03 20:03:06',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-RDT-200004','Janine','Rivera','Janine R. Rivera','BDRRM-RDT-6004',NULL,NULL,'$2y$12$PLnprkSxZwe23LTanTghjulthfghQIk6B3MSQVaLMtjBmwfpBcr6W',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:06','2026-11-03 20:03:06',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-RDT-200005','Timothy','Yu','Timothy C. Yu','BDRRM-RDT-6005',NULL,NULL,'$2y$12$V3NljVfcTar0mIi5bU5Pneabvsxl0n5j72mgzHVHeBsuZsVwxgTwe',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:07','2026-11-03 20:03:07',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-SRR-200000','Miguel','Reyes','Miguel A. Reyes','BDRRM-SRR-1000',NULL,NULL,'$2y$12$3x9.KzlL7auAUkkn870FHe2NubcGdy.mtqLlxs9bwG6Ikj3Los9xG',13,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:02','2026-11-03 20:03:02',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-SRR-200001','Vince','Pacillan','Vince A. Pacillan','BDRRM-SRR-1001',NULL,NULL,'$2y$12$3x9.KzlL7auAUkkn870FHe2NubcGdy.mtqLlxs9bwG6Ikj3Los9xG',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:02','2026-11-03 20:03:02',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-SRR-200002','Carlo','Dizon','Carlo M. Dizon','BDRRM-SRR-1002',NULL,NULL,'$2y$12$MPsC08NXlgcWEmFBgUw8X.Z7uY.SCAPOtwiPrr8HJFyrMf1rxPJsi',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:02','2026-11-03 20:03:02',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-SRR-200003','Rafael','Mendoza','Rafael T. Mendoza','BDRRM-SRR-1003',NULL,NULL,'$2y$12$9pernU/pu7N9iTb0B.GFV.9PB5k2IWqUHxFy05IA810aqA0/Z5xo2',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:02','2026-11-03 20:03:02',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-SRR-200004','Adrian','Flores','Adrian L. Flores','BDRRM-SRR-1004',NULL,NULL,'$2y$12$BF0hjOQ/gAGUkKGM9vHQPupx2MEV.n93r01DMAxAFjxWXcAagbbB2',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:02','2026-11-03 20:03:02',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-SRR-200005','Jerome','Salazar','Jerome P. Salazar','BDRRM-SRR-1005',NULL,NULL,'$2y$12$2yHuFEYZXphSyGQCQcsmE.7yxynqnNQgrUUIV1e56ygjlh.gbLlna',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:03','2026-11-03 20:03:03',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-SST-200000','Victor','Cruz','Victor P. Cruz','BDRRM-SST-4000',NULL,NULL,'$2y$12$eK1bAOgmW7Ci1WKyO5InMONuSzRSxEa5chGGubq7sqlXHuH58Hw/6',13,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:11','2026-11-03 20:03:11',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-SST-200001','Marina','Gomez','Marina L. Gomez','BDRRM-SST-4001',NULL,NULL,'$2y$12$y4wu1oMWcXrdqnrs/0EpEezSy0s5a67/3GRXeLjLrIjlzTya3ovzi',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:11','2026-11-03 20:03:11',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-SST-200002','Allan','Villarin','Allan D. Villarin','BDRRM-SST-4002',NULL,NULL,'$2y$12$LU.ozVH0Z7LlSWezHab97u25OhOoNi38GH0oN.MJrom7C.grgmPFm',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:11','2026-11-03 20:03:11',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-SST-200003','Kristine','Palma','Kristine M. Palma','BDRRM-SST-4003',NULL,NULL,'$2y$12$yYoU6hUJEJiDI3wimSL6JOoITfURkJWplvkRCP0uXy6DmEcQiY85W',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:11','2026-11-03 20:03:11',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-SST-200004','Roberto','Chan','Roberto S. Chan','BDRRM-SST-4004',NULL,NULL,'$2y$12$xlgT5YTpLWvTCoA9cODpwuytoWwFWwvf9bhHT102Xs7NTSdl1Byrm',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:12','2026-11-03 20:03:12',NULL,NULL,NULL,NULL,NULL,NULL,NULL),('USR-SST-200005','Camille','Soriano','Camille R. Soriano','BDRRM-SST-4005',NULL,NULL,'$2y$12$i4ZJVNzH2pCJEo/kB5xwMOLUp1HoQHjrpV1EZe8rimXV2mJBRy1Ra',14,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-11-03 12:03:12','2026-11-03 20:03:12',NULL,NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_household_status_board`
--

DROP TABLE IF EXISTS `v_household_status_board`;
/*!50001 DROP VIEW IF EXISTS `v_household_status_board`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_household_status_board` AS SELECT 
 1 AS `disaster_id`,
 1 AS `household_id`,
 1 AS `household_code`,
 1 AS `household_name`,
 1 AS `household_status_id`,
 1 AS `household_status_label`,
 1 AS `household_status_color`,
 1 AS `total_members`,
 1 AS `unreported`,
 1 AS `accounted_safe`,
 1 AS `needs_rescue_count`,
 1 AS `missing_count`,
 1 AS `injured_count`,
 1 AS `deceased_count`,
 1 AS `worst_severity`,
 1 AS `last_reported_at`,
 1 AS `latitude`,
 1 AS `longitude`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_member_status_monitor`
--

DROP TABLE IF EXISTS `v_member_status_monitor`;
/*!50001 DROP VIEW IF EXISTS `v_member_status_monitor`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_member_status_monitor` AS SELECT 
 1 AS `member_status_id`,
 1 AS `disaster_id`,
 1 AS `event_name`,
 1 AS `event_started_at`,
 1 AS `event_ended_at`,
 1 AS `event_is_active`,
 1 AS `household_id`,
 1 AS `household_code`,
 1 AS `household_number`,
 1 AS `household_name`,
 1 AS `household_contact`,
 1 AS `member_id`,
 1 AS `member_name`,
 1 AS `age`,
 1 AS `gender`,
 1 AS `relationship_label`,
 1 AS `is_household_head`,
 1 AS `is_pwd`,
 1 AS `is_senior`,
 1 AS `is_pregnant`,
 1 AS `account_user_id`,
 1 AS `account_username`,
 1 AS `account_email`,
 1 AS `has_account`,
 1 AS `status_id`,
 1 AS `status_key`,
 1 AS `status_label`,
 1 AS `status_color`,
 1 AS `severity_rank`,
 1 AS `needs_rescue`,
 1 AS `priority_level`,
 1 AS `previous_status_label`,
 1 AS `report_source`,
 1 AS `reported_by_user_id`,
 1 AS `reported_by_member_id`,
 1 AS `reported_by_name`,
 1 AS `latitude`,
 1 AS `longitude`,
 1 AS `location_label`,
 1 AS `location_accuracy_m`,
 1 AS `battery_level`,
 1 AS `signal_strength`,
 1 AS `evacuation_center_id`,
 1 AS `notes`,
 1 AS `is_verified`,
 1 AS `verified_at`,
 1 AS `reported_at`,
 1 AS `updated_at`,
 1 AS `minutes_since_report`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `vulnerable_groups`
--

DROP TABLE IF EXISTS `vulnerable_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vulnerable_groups` (
  `vulnerable_group_id` int NOT NULL AUTO_INCREMENT,
  `vulnerable_group_key` varchar(20) DEFAULT NULL,
  `vulnerable_group_label` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`vulnerable_group_id`),
  UNIQUE KEY `uk_vulnerable_group_key` (`vulnerable_group_key`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vulnerable_groups`
--

LOCK TABLES `vulnerable_groups` WRITE;
/*!40000 ALTER TABLE `vulnerable_groups` DISABLE KEYS */;
INSERT INTO `vulnerable_groups` VALUES (1,'elderly','Elderly'),(2,'children','Children'),(3,'pwd','PWD'),(4,'pregnant','Pregnant Women'),(5,'indigenous','Indigenous People');
/*!40000 ALTER TABLE `vulnerable_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `weather_logs`
--

DROP TABLE IF EXISTS `weather_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `weather_logs`
--

LOCK TABLES `weather_logs` WRITE;
/*!40000 ALTER TABLE `weather_logs` DISABLE KEYS */;
INSERT INTO `weather_logs` VALUES (1,NULL,'Open-Meteo Forecast API','https://api.open-meteo.com/v1/forecast','Rainy',27.00,0.30,15.40,'NE',81,'Weather monitoring snapshot','High rainfall potential. Monitor flood-prone and low-lying puroks. Confirm official warnings through PAGASA before broadcasting.','{\"daily\": {\"time\": [\"2026-11-07\", \"2026-11-08\", \"2026-11-09\"], \"weather_code\": [80, 53, 53], \"precipitation_sum\": [8.5, 6.2, 2.8], \"temperature_2m_max\": [29.2, 30, 30.7], \"temperature_2m_min\": [24.2, 24.5, 24.3], \"wind_gusts_10m_max\": [41.8, 41.4, 39.2], \"wind_speed_10m_max\": [17.6, 17.1, 17], \"precipitation_probability_max\": [95, 85, 58]}, \"hourly\": {\"time\": [\"2026-11-07T00:00\", \"2026-11-07T01:00\", \"2026-11-07T02:00\", \"2026-11-07T03:00\", \"2026-11-07T04:00\", \"2026-11-07T05:00\", \"2026-11-07T06:00\", \"2026-11-07T07:00\", \"2026-11-07T08:00\", \"2026-11-07T09:00\", \"2026-11-07T10:00\", \"2026-11-07T11:00\", \"2026-11-07T12:00\", \"2026-11-07T13:00\", \"2026-11-07T14:00\", \"2026-11-07T15:00\", \"2026-11-07T16:00\", \"2026-11-07T17:00\", \"2026-11-07T18:00\", \"2026-11-07T19:00\", \"2026-11-07T20:00\", \"2026-11-07T21:00\", \"2026-11-07T22:00\", \"2026-11-07T23:00\", \"2026-11-08T00:00\", \"2026-11-08T01:00\", \"2026-11-08T02:00\", \"2026-11-08T03:00\", \"2026-11-08T04:00\", \"2026-11-08T05:00\", \"2026-11-08T06:00\", \"2026-11-08T07:00\", \"2026-11-08T08:00\", \"2026-11-08T09:00\", \"2026-11-08T10:00\", \"2026-11-08T11:00\", \"2026-11-08T12:00\", \"2026-11-08T13:00\", \"2026-11-08T14:00\", \"2026-11-08T15:00\", \"2026-11-08T16:00\", \"2026-11-08T17:00\", \"2026-11-08T18:00\", \"2026-11-08T19:00\", \"2026-11-08T20:00\", \"2026-11-08T21:00\", \"2026-11-08T22:00\", \"2026-11-08T23:00\", \"2026-11-09T00:00\", \"2026-11-09T01:00\", \"2026-11-09T02:00\", \"2026-11-09T03:00\", \"2026-11-09T04:00\", \"2026-11-09T05:00\", \"2026-11-09T06:00\", \"2026-11-09T07:00\", \"2026-11-09T08:00\", \"2026-11-09T09:00\", \"2026-11-09T10:00\", \"2026-11-09T11:00\", \"2026-11-09T12:00\", \"2026-11-09T13:00\", \"2026-11-09T14:00\", \"2026-11-09T15:00\", \"2026-11-09T16:00\", \"2026-11-09T17:00\", \"2026-11-09T18:00\", \"2026-11-09T19:00\", \"2026-11-09T20:00\", \"2026-11-09T21:00\", \"2026-11-09T22:00\", \"2026-11-09T23:00\"], \"weather_code\": [0, 0, 2, 53, 51, 51, 51, 51, 51, 51, 53, 51, 55, 80, 55, 53, 2, 2, 51, 51, 53, 51, 51, 51, 51, 51, 51, 3, 51, 51, 51, 51, 51, 51, 51, 51, 51, 51, 53, 53, 51, 53, 51, 51, 53, 51, 51, 51, 51, 51, 51, 51, 51, 51, 1, 51, 51, 51, 51, 51, 51, 51, 53, 2, 1, 1, 2, 2, 51, 1, 1, 1], \"precipitation\": [0, 0, 0, 0.6, 0.2, 0.1, 0.1, 0.1, 0.2, 0.4, 0.9, 0.4, 1, 1.5, 1, 0.8, 0, 0, 0.1, 0.2, 0.5, 0.1, 0.2, 0.1, 0.1, 0.2, 0.1, 0, 0.1, 0.2, 0.2, 0.2, 0.3, 0.4, 0.2, 0.3, 0.2, 0.2, 0.7, 0.7, 0.2, 0.7, 0.1, 0.2, 0.6, 0.1, 0.1, 0.1, 0.1, 0.4, 0.2, 0.2, 0.1, 0.1, 0, 0.1, 0.3, 0.1, 0.1, 0.1, 0.1, 0.3, 0.5, 0, 0, 0, 0, 0, 0.1, 0, 0, 0], \"wind_gusts_10m\": [20.9, 20.5, 18.4, 28.8, 25.6, 22.3, 19.8, 25.9, 33.1, 37.1, 38.9, 39.2, 40.7, 41.8, 41.4, 35.6, 27, 27.4, 19.1, 24.1, 24.8, 20.2, 21.6, 21.2, 24.1, 23.8, 18.7, 17.3, 19.4, 20.9, 20.9, 27, 29.5, 34.2, 38.5, 39.6, 38.5, 41.4, 37.4, 36, 32.8, 28.8, 20.5, 20.9, 25.6, 22.7, 24.1, 27, 24.1, 23.8, 27, 23, 24.8, 25.6, 26.3, 31, 35.3, 36.4, 38.5, 39.2, 39.2, 38.5, 37.1, 34.9, 29.2, 28.4, 22, 23, 25.9, 25.6, 27, 25.9], \"wind_speed_10m\": [11.1, 9.9, 13.5, 13.6, 12.1, 10.7, 10.9, 11.8, 13.1, 14.1, 13, 14, 16, 17.6, 15.4, 11.7, 12.1, 9.8, 9.7, 11.7, 9.7, 11.2, 11.6, 9.4, 12.8, 10.3, 9.1, 9.2, 10.4, 11.5, 10.9, 13, 13.7, 14.2, 16.2, 16.4, 17.1, 13.5, 14.6, 15.3, 12.1, 11.1, 8.5, 11.8, 11.9, 12.3, 13, 13.2, 12.1, 12.9, 12.4, 12.2, 13.7, 13.2, 14.5, 17, 13.2, 16.4, 16.5, 16.9, 16.7, 16.1, 15.6, 12.9, 13.1, 11.7, 10.2, 12.9, 13.7, 12.4, 14, 10.4], \"precipitation_probability\": [9, 2, 4, 25, 55, 75, 74, 63, 57, 63, 73, 82, 88, 92, 94, 95, 94, 88, 73, 52, 35, 25, 20, 16, 14, 13, 16, 23, 32, 41, 47, 52, 57, 64, 72, 78, 82, 85, 84, 78, 69, 59, 49, 38, 29, 22, 17, 14, 15, 17, 18, 14, 8, 4, 2, 2, 4, 9, 16, 24, 36, 49, 57, 58, 54, 49, 42, 33, 25, 19, 15, 12]}, \"current\": {\"time\": \"2026-11-07T14:00\", \"interval\": 900, \"weather_code\": 55, \"precipitation\": 0.3, \"temperature_2m\": 27, \"wind_gusts_10m\": 41.4, \"wind_speed_10m\": 15.4, \"wind_direction_10m\": 66, \"apparent_temperature\": 30.5, \"relative_humidity_2m\": 81}, \"latitude\": 10.29877, \"timezone\": \"Asia/Manila\", \"elevation\": 12, \"longitude\": 123.84886, \"daily_units\": {\"time\": \"iso8601\", \"weather_code\": \"wmo code\", \"precipitation_sum\": \"mm\", \"temperature_2m_max\": \"°C\", \"temperature_2m_min\": \"°C\", \"wind_gusts_10m_max\": \"km/h\", \"wind_speed_10m_max\": \"km/h\", \"precipitation_probability_max\": \"%\"}, \"hourly_units\": {\"time\": \"iso8601\", \"weather_code\": \"wmo code\", \"precipitation\": \"mm\", \"wind_gusts_10m\": \"km/h\", \"wind_speed_10m\": \"km/h\", \"precipitation_probability\": \"%\"}, \"current_units\": {\"time\": \"iso8601\", \"interval\": \"seconds\", \"weather_code\": \"wmo code\", \"precipitation\": \"mm\", \"temperature_2m\": \"°C\", \"wind_gusts_10m\": \"km/h\", \"wind_speed_10m\": \"km/h\", \"wind_direction_10m\": \"°\", \"apparent_temperature\": \"°C\", \"relative_humidity_2m\": \"%\"}, \"generationtime_ms\": 0.4148483276367187, \"utc_offset_seconds\": 28800, \"timezone_abbreviation\": \"GMT+8\"}','2026-11-07 14:00:00','2026-11-07 14:01:17','2026-11-07 14:01:17'),(2,NULL,'Open-Meteo Forecast API','https://api.open-meteo.com/v1/forecast','Rainy',27.00,0.30,15.40,'NE',81,'Weather monitoring snapshot','High rainfall potential. Monitor flood-prone and low-lying puroks. Confirm official warnings through PAGASA before broadcasting.','{\"daily\": {\"time\": [\"2026-11-07\", \"2026-11-08\", \"2026-11-09\"], \"weather_code\": [80, 53, 53], \"precipitation_sum\": [8.5, 6.2, 2.8], \"temperature_2m_max\": [29.2, 30, 30.7], \"temperature_2m_min\": [24.2, 24.5, 24.3], \"wind_gusts_10m_max\": [41.8, 41.4, 39.2], \"wind_speed_10m_max\": [17.6, 17.1, 17], \"precipitation_probability_max\": [95, 85, 58]}, \"hourly\": {\"time\": [\"2026-11-07T00:00\", \"2026-11-07T01:00\", \"2026-11-07T02:00\", \"2026-11-07T03:00\", \"2026-11-07T04:00\", \"2026-11-07T05:00\", \"2026-11-07T06:00\", \"2026-11-07T07:00\", \"2026-11-07T08:00\", \"2026-11-07T09:00\", \"2026-11-07T10:00\", \"2026-11-07T11:00\", \"2026-11-07T12:00\", \"2026-11-07T13:00\", \"2026-11-07T14:00\", \"2026-11-07T15:00\", \"2026-11-07T16:00\", \"2026-11-07T17:00\", \"2026-11-07T18:00\", \"2026-11-07T19:00\", \"2026-11-07T20:00\", \"2026-11-07T21:00\", \"2026-11-07T22:00\", \"2026-11-07T23:00\", \"2026-11-08T00:00\", \"2026-11-08T01:00\", \"2026-11-08T02:00\", \"2026-11-08T03:00\", \"2026-11-08T04:00\", \"2026-11-08T05:00\", \"2026-11-08T06:00\", \"2026-11-08T07:00\", \"2026-11-08T08:00\", \"2026-11-08T09:00\", \"2026-11-08T10:00\", \"2026-11-08T11:00\", \"2026-11-08T12:00\", \"2026-11-08T13:00\", \"2026-11-08T14:00\", \"2026-11-08T15:00\", \"2026-11-08T16:00\", \"2026-11-08T17:00\", \"2026-11-08T18:00\", \"2026-11-08T19:00\", \"2026-11-08T20:00\", \"2026-11-08T21:00\", \"2026-11-08T22:00\", \"2026-11-08T23:00\", \"2026-11-09T00:00\", \"2026-11-09T01:00\", \"2026-11-09T02:00\", \"2026-11-09T03:00\", \"2026-11-09T04:00\", \"2026-11-09T05:00\", \"2026-11-09T06:00\", \"2026-11-09T07:00\", \"2026-11-09T08:00\", \"2026-11-09T09:00\", \"2026-11-09T10:00\", \"2026-11-09T11:00\", \"2026-11-09T12:00\", \"2026-11-09T13:00\", \"2026-11-09T14:00\", \"2026-11-09T15:00\", \"2026-11-09T16:00\", \"2026-11-09T17:00\", \"2026-11-09T18:00\", \"2026-11-09T19:00\", \"2026-11-09T20:00\", \"2026-11-09T21:00\", \"2026-11-09T22:00\", \"2026-11-09T23:00\"], \"weather_code\": [0, 0, 2, 53, 51, 51, 51, 51, 51, 51, 53, 51, 55, 80, 55, 53, 2, 2, 51, 51, 53, 51, 51, 51, 51, 51, 51, 3, 51, 51, 51, 51, 51, 51, 51, 51, 51, 51, 53, 53, 51, 53, 51, 51, 53, 51, 51, 51, 51, 51, 51, 51, 51, 51, 1, 51, 51, 51, 51, 51, 51, 51, 53, 2, 1, 1, 2, 2, 51, 1, 1, 1], \"precipitation\": [0, 0, 0, 0.6, 0.2, 0.1, 0.1, 0.1, 0.2, 0.4, 0.9, 0.4, 1, 1.5, 1, 0.8, 0, 0, 0.1, 0.2, 0.5, 0.1, 0.2, 0.1, 0.1, 0.2, 0.1, 0, 0.1, 0.2, 0.2, 0.2, 0.3, 0.4, 0.2, 0.3, 0.2, 0.2, 0.7, 0.7, 0.2, 0.7, 0.1, 0.2, 0.6, 0.1, 0.1, 0.1, 0.1, 0.4, 0.2, 0.2, 0.1, 0.1, 0, 0.1, 0.3, 0.1, 0.1, 0.1, 0.1, 0.3, 0.5, 0, 0, 0, 0, 0, 0.1, 0, 0, 0], \"wind_gusts_10m\": [20.9, 20.5, 18.4, 28.8, 25.6, 22.3, 19.8, 25.9, 33.1, 37.1, 38.9, 39.2, 40.7, 41.8, 41.4, 35.6, 27, 27.4, 19.1, 24.1, 24.8, 20.2, 21.6, 21.2, 24.1, 23.8, 18.7, 17.3, 19.4, 20.9, 20.9, 27, 29.5, 34.2, 38.5, 39.6, 38.5, 41.4, 37.4, 36, 32.8, 28.8, 20.5, 20.9, 25.6, 22.7, 24.1, 27, 24.1, 23.8, 27, 23, 24.8, 25.6, 26.3, 31, 35.3, 36.4, 38.5, 39.2, 39.2, 38.5, 37.1, 34.9, 29.2, 28.4, 22, 23, 25.9, 25.6, 27, 25.9], \"wind_speed_10m\": [11.1, 9.9, 13.5, 13.6, 12.1, 10.7, 10.9, 11.8, 13.1, 14.1, 13, 14, 16, 17.6, 15.4, 11.7, 12.1, 9.8, 9.7, 11.7, 9.7, 11.2, 11.6, 9.4, 12.8, 10.3, 9.1, 9.2, 10.4, 11.5, 10.9, 13, 13.7, 14.2, 16.2, 16.4, 17.1, 13.5, 14.6, 15.3, 12.1, 11.1, 8.5, 11.8, 11.9, 12.3, 13, 13.2, 12.1, 12.9, 12.4, 12.2, 13.7, 13.2, 14.5, 17, 13.2, 16.4, 16.5, 16.9, 16.7, 16.1, 15.6, 12.9, 13.1, 11.7, 10.2, 12.9, 13.7, 12.4, 14, 10.4], \"precipitation_probability\": [9, 2, 4, 25, 55, 75, 74, 63, 57, 63, 73, 82, 88, 92, 94, 95, 94, 88, 73, 52, 35, 25, 20, 16, 14, 13, 16, 23, 32, 41, 47, 52, 57, 64, 72, 78, 82, 85, 84, 78, 69, 59, 49, 38, 29, 22, 17, 14, 15, 17, 18, 14, 8, 4, 2, 2, 4, 9, 16, 24, 36, 49, 57, 58, 54, 49, 42, 33, 25, 19, 15, 12]}, \"current\": {\"time\": \"2026-11-07T14:00\", \"interval\": 900, \"weather_code\": 55, \"precipitation\": 0.3, \"temperature_2m\": 27, \"wind_gusts_10m\": 41.4, \"wind_speed_10m\": 15.4, \"wind_direction_10m\": 66, \"apparent_temperature\": 30.5, \"relative_humidity_2m\": 81}, \"latitude\": 10.29877, \"timezone\": \"Asia/Manila\", \"elevation\": 12, \"longitude\": 123.84886, \"daily_units\": {\"time\": \"iso8601\", \"weather_code\": \"wmo code\", \"precipitation_sum\": \"mm\", \"temperature_2m_max\": \"°C\", \"temperature_2m_min\": \"°C\", \"wind_gusts_10m_max\": \"km/h\", \"wind_speed_10m_max\": \"km/h\", \"precipitation_probability_max\": \"%\"}, \"hourly_units\": {\"time\": \"iso8601\", \"weather_code\": \"wmo code\", \"precipitation\": \"mm\", \"wind_gusts_10m\": \"km/h\", \"wind_speed_10m\": \"km/h\", \"precipitation_probability\": \"%\"}, \"current_units\": {\"time\": \"iso8601\", \"interval\": \"seconds\", \"weather_code\": \"wmo code\", \"precipitation\": \"mm\", \"temperature_2m\": \"°C\", \"wind_gusts_10m\": \"km/h\", \"wind_speed_10m\": \"km/h\", \"wind_direction_10m\": \"°\", \"apparent_temperature\": \"°C\", \"relative_humidity_2m\": \"%\"}, \"generationtime_ms\": 0.4447698593139648, \"utc_offset_seconds\": 28800, \"timezone_abbreviation\": \"GMT+8\"}','2026-11-07 14:00:00','2026-11-07 14:03:20','2026-11-07 14:03:20'),(3,'EVT-20261107-7701','Open-Meteo Forecast API','https://api.open-meteo.com/v1/forecast','Rainy',27.00,0.20,14.30,'NE',81,'Weather monitoring snapshot','High rainfall potential. Monitor flood-prone and low-lying puroks. Confirm official warnings through PAGASA before broadcasting.','{\"daily\": {\"time\": [\"2026-11-07\", \"2026-11-08\", \"2026-11-09\"], \"weather_code\": [80, 53, 53], \"precipitation_sum\": [8.5, 6.2, 2.8], \"temperature_2m_max\": [29.2, 30, 30.7], \"temperature_2m_min\": [24.2, 24.5, 24.3], \"wind_gusts_10m_max\": [41.8, 41.4, 39.2], \"wind_speed_10m_max\": [17.6, 17.1, 17], \"precipitation_probability_max\": [95, 85, 58]}, \"hourly\": {\"time\": [\"2026-11-07T00:00\", \"2026-11-07T01:00\", \"2026-11-07T02:00\", \"2026-11-07T03:00\", \"2026-11-07T04:00\", \"2026-11-07T05:00\", \"2026-11-07T06:00\", \"2026-11-07T07:00\", \"2026-11-07T08:00\", \"2026-11-07T09:00\", \"2026-11-07T10:00\", \"2026-11-07T11:00\", \"2026-11-07T12:00\", \"2026-11-07T13:00\", \"2026-11-07T14:00\", \"2026-11-07T15:00\", \"2026-11-07T16:00\", \"2026-11-07T17:00\", \"2026-11-07T18:00\", \"2026-11-07T19:00\", \"2026-11-07T20:00\", \"2026-11-07T21:00\", \"2026-11-07T22:00\", \"2026-11-07T23:00\", \"2026-11-08T00:00\", \"2026-11-08T01:00\", \"2026-11-08T02:00\", \"2026-11-08T03:00\", \"2026-11-08T04:00\", \"2026-11-08T05:00\", \"2026-11-08T06:00\", \"2026-11-08T07:00\", \"2026-11-08T08:00\", \"2026-11-08T09:00\", \"2026-11-08T10:00\", \"2026-11-08T11:00\", \"2026-11-08T12:00\", \"2026-11-08T13:00\", \"2026-11-08T14:00\", \"2026-11-08T15:00\", \"2026-11-08T16:00\", \"2026-11-08T17:00\", \"2026-11-08T18:00\", \"2026-11-08T19:00\", \"2026-11-08T20:00\", \"2026-11-08T21:00\", \"2026-11-08T22:00\", \"2026-11-08T23:00\", \"2026-11-09T00:00\", \"2026-11-09T01:00\", \"2026-11-09T02:00\", \"2026-11-09T03:00\", \"2026-11-09T04:00\", \"2026-11-09T05:00\", \"2026-11-09T06:00\", \"2026-11-09T07:00\", \"2026-11-09T08:00\", \"2026-11-09T09:00\", \"2026-11-09T10:00\", \"2026-11-09T11:00\", \"2026-11-09T12:00\", \"2026-11-09T13:00\", \"2026-11-09T14:00\", \"2026-11-09T15:00\", \"2026-11-09T16:00\", \"2026-11-09T17:00\", \"2026-11-09T18:00\", \"2026-11-09T19:00\", \"2026-11-09T20:00\", \"2026-11-09T21:00\", \"2026-11-09T22:00\", \"2026-11-09T23:00\"], \"weather_code\": [0, 0, 2, 53, 51, 51, 51, 51, 51, 51, 53, 51, 55, 80, 55, 53, 2, 2, 51, 51, 53, 51, 51, 51, 51, 51, 51, 3, 51, 51, 51, 51, 51, 51, 51, 51, 51, 51, 53, 53, 51, 53, 51, 51, 53, 51, 51, 51, 51, 51, 51, 51, 51, 51, 1, 51, 51, 51, 51, 51, 51, 51, 53, 2, 1, 1, 2, 2, 51, 1, 1, 1], \"precipitation\": [0, 0, 0, 0.6, 0.2, 0.1, 0.1, 0.1, 0.2, 0.4, 0.9, 0.4, 1, 1.5, 1, 0.8, 0, 0, 0.1, 0.2, 0.5, 0.1, 0.2, 0.1, 0.1, 0.2, 0.1, 0, 0.1, 0.2, 0.2, 0.2, 0.3, 0.4, 0.2, 0.3, 0.2, 0.2, 0.7, 0.7, 0.2, 0.7, 0.1, 0.2, 0.6, 0.1, 0.1, 0.1, 0.1, 0.4, 0.2, 0.2, 0.1, 0.1, 0, 0.1, 0.3, 0.1, 0.1, 0.1, 0.1, 0.3, 0.5, 0, 0, 0, 0, 0, 0.1, 0, 0, 0], \"wind_gusts_10m\": [20.9, 20.5, 18.4, 28.8, 25.6, 22.3, 19.8, 25.9, 33.1, 37.1, 38.9, 39.2, 40.7, 41.8, 41.4, 35.6, 27, 27.4, 19.1, 24.1, 24.8, 20.2, 21.6, 21.2, 24.1, 23.8, 18.7, 17.3, 19.4, 20.9, 20.9, 27, 29.5, 34.2, 38.5, 39.6, 38.5, 41.4, 37.4, 36, 32.8, 28.8, 20.5, 20.9, 25.6, 22.7, 24.1, 27, 24.1, 23.8, 27, 23, 24.8, 25.6, 26.3, 31, 35.3, 36.4, 38.5, 39.2, 39.2, 38.5, 37.1, 34.9, 29.2, 28.4, 22, 23, 25.9, 25.6, 27, 25.9], \"wind_speed_10m\": [11.1, 9.9, 13.5, 13.6, 12.1, 10.7, 10.9, 11.8, 13.1, 14.1, 13, 14, 16, 17.6, 15.4, 11.7, 12.1, 9.8, 9.7, 11.7, 9.7, 11.2, 11.6, 9.4, 12.8, 10.3, 9.1, 9.2, 10.4, 11.5, 10.9, 13, 13.7, 14.2, 16.2, 16.4, 17.1, 13.5, 14.6, 15.3, 12.1, 11.1, 8.5, 11.8, 11.9, 12.3, 13, 13.2, 12.1, 12.9, 12.4, 12.2, 13.7, 13.2, 14.5, 17, 13.2, 16.4, 16.5, 16.9, 16.7, 16.1, 15.6, 12.9, 13.1, 11.7, 10.2, 12.9, 13.7, 12.4, 14, 10.4], \"precipitation_probability\": [9, 2, 4, 25, 55, 75, 74, 63, 57, 63, 73, 82, 88, 92, 94, 95, 94, 88, 73, 52, 35, 25, 20, 16, 14, 13, 16, 23, 32, 41, 47, 52, 57, 64, 72, 78, 82, 85, 84, 78, 69, 59, 49, 38, 29, 22, 17, 14, 15, 17, 18, 14, 8, 4, 2, 2, 4, 9, 16, 24, 36, 49, 57, 58, 54, 49, 42, 33, 25, 19, 15, 12]}, \"current\": {\"time\": \"2026-11-07T14:15\", \"interval\": 900, \"weather_code\": 53, \"precipitation\": 0.2, \"temperature_2m\": 27, \"wind_gusts_10m\": 40.3, \"wind_speed_10m\": 14.3, \"wind_direction_10m\": 62, \"apparent_temperature\": 30.6, \"relative_humidity_2m\": 81}, \"latitude\": 10.29877, \"timezone\": \"Asia/Manila\", \"elevation\": 12, \"longitude\": 123.84886, \"daily_units\": {\"time\": \"iso8601\", \"weather_code\": \"wmo code\", \"precipitation_sum\": \"mm\", \"temperature_2m_max\": \"°C\", \"temperature_2m_min\": \"°C\", \"wind_gusts_10m_max\": \"km/h\", \"wind_speed_10m_max\": \"km/h\", \"precipitation_probability_max\": \"%\"}, \"hourly_units\": {\"time\": \"iso8601\", \"weather_code\": \"wmo code\", \"precipitation\": \"mm\", \"wind_gusts_10m\": \"km/h\", \"wind_speed_10m\": \"km/h\", \"precipitation_probability\": \"%\"}, \"current_units\": {\"time\": \"iso8601\", \"interval\": \"seconds\", \"weather_code\": \"wmo code\", \"precipitation\": \"mm\", \"temperature_2m\": \"°C\", \"wind_gusts_10m\": \"km/h\", \"wind_speed_10m\": \"km/h\", \"wind_direction_10m\": \"°\", \"apparent_temperature\": \"°C\", \"relative_humidity_2m\": \"%\"}, \"generationtime_ms\": 0.4450082778930664, \"utc_offset_seconds\": 28800, \"timezone_abbreviation\": \"GMT+8\"}','2026-11-07 14:15:00','2026-11-07 14:28:47','2026-11-07 14:28:47'),(4,'EVT-20261108-9791','Open-Meteo Forecast API','https://api.open-meteo.com/v1/forecast','Cloudy',26.20,0.00,8.40,'NE',88,'Weather monitoring snapshot','High rainfall potential. Monitor flood-prone and low-lying puroks. Confirm official warnings through PAGASA before broadcasting.','{\"daily\": {\"time\": [\"2026-11-08\", \"2026-11-09\", \"2026-11-10\"], \"weather_code\": [53, 53, 80], \"precipitation_sum\": [3.8, 2.6, 6.6], \"temperature_2m_max\": [31.1, 30.9, 30.8], \"temperature_2m_min\": [24.2, 24.6, 24.4], \"wind_gusts_10m_max\": [48.6, 41.4, 41], \"wind_speed_10m_max\": [21.6, 18.3, 17], \"precipitation_probability_max\": [86, 44, 82]}, \"hourly\": {\"time\": [\"2026-11-08T00:00\", \"2026-11-08T01:00\", \"2026-11-08T02:00\", \"2026-11-08T03:00\", \"2026-11-08T04:00\", \"2026-11-08T05:00\", \"2026-11-08T06:00\", \"2026-11-08T07:00\", \"2026-11-08T08:00\", \"2026-11-08T09:00\", \"2026-11-08T10:00\", \"2026-11-08T11:00\", \"2026-11-08T12:00\", \"2026-11-08T13:00\", \"2026-11-08T14:00\", \"2026-11-08T15:00\", \"2026-11-08T16:00\", \"2026-11-08T17:00\", \"2026-11-08T18:00\", \"2026-11-08T19:00\", \"2026-11-08T20:00\", \"2026-11-08T21:00\", \"2026-11-08T22:00\", \"2026-11-08T23:00\", \"2026-11-09T00:00\", \"2026-11-09T01:00\", \"2026-11-09T02:00\", \"2026-11-09T03:00\", \"2026-11-09T04:00\", \"2026-11-09T05:00\", \"2026-11-09T06:00\", \"2026-11-09T07:00\", \"2026-11-09T08:00\", \"2026-11-09T09:00\", \"2026-11-09T10:00\", \"2026-11-09T11:00\", \"2026-11-09T12:00\", \"2026-11-09T13:00\", \"2026-11-09T14:00\", \"2026-11-09T15:00\", \"2026-11-09T16:00\", \"2026-11-09T17:00\", \"2026-11-09T18:00\", \"2026-11-09T19:00\", \"2026-11-09T20:00\", \"2026-11-09T21:00\", \"2026-11-09T22:00\", \"2026-11-09T23:00\", \"2026-11-10T00:00\", \"2026-11-10T01:00\", \"2026-11-10T02:00\", \"2026-11-10T03:00\", \"2026-11-10T04:00\", \"2026-11-10T05:00\", \"2026-11-10T06:00\", \"2026-11-10T07:00\", \"2026-11-10T08:00\", \"2026-11-10T09:00\", \"2026-11-10T10:00\", \"2026-11-10T11:00\", \"2026-11-10T12:00\", \"2026-11-10T13:00\", \"2026-11-10T14:00\", \"2026-11-10T15:00\", \"2026-11-10T16:00\", \"2026-11-10T17:00\", \"2026-11-10T18:00\", \"2026-11-10T19:00\", \"2026-11-10T20:00\", \"2026-11-10T21:00\", \"2026-11-10T22:00\", \"2026-11-10T23:00\"], \"weather_code\": [1, 1, 51, 51, 51, 51, 0, 0, 0, 51, 0, 51, 53, 53, 51, 51, 51, 53, 1, 51, 1, 0, 0, 1, 2, 51, 51, 0, 2, 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 51, 51, 53, 53, 53, 51, 51, 2, 2, 3, 3, 3, 3, 3, 3, 3, 51, 51, 51, 80, 80, 51, 51, 3, 53, 55, 51, 51, 51], \"precipitation\": [0, 0, 0.3, 0.4, 0.3, 0.1, 0, 0, 0, 0.1, 0, 0.2, 0.5, 0.6, 0.1, 0.3, 0.1, 0.6, 0, 0.2, 0, 0, 0, 0, 0, 0.2, 0.1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0.1, 0.1, 0.6, 0.9, 0.6, 0.2, 0.1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0.4, 0.1, 0.1, 1.5, 1.6, 0.3, 0.1, 0, 0.7, 1, 0.2, 0.1, 0.2], \"wind_gusts_10m\": [19.4, 19.4, 25.9, 22, 21.6, 14.4, 19.8, 22, 27.4, 34.9, 36, 39.6, 44.6, 48.6, 42.1, 42.1, 37.1, 34.6, 23, 19.1, 18.7, 16.6, 19.4, 18.7, 18.4, 25.6, 30.2, 30.2, 29.2, 28.1, 24.8, 31.3, 37.8, 40.3, 41, 40.7, 41.4, 41.4, 40.7, 37.1, 33.1, 30.6, 22.7, 23.4, 25.2, 27, 32.4, 24.8, 16.6, 15.1, 16.2, 17.6, 17.6, 14, 12.2, 15.8, 30.6, 41, 40, 40.3, 38.2, 35.6, 37.4, 38.2, 29.9, 20.9, 16.9, 29.2, 28.8, 23.8, 23.4, 24.5], \"wind_speed_10m\": [10.9, 8.6, 11.8, 12, 5.8, 7.7, 11.2, 9.8, 12, 15.3, 15.9, 17.7, 21.6, 15.7, 15.8, 15.4, 14.2, 12.9, 8.4, 10.2, 8.3, 9, 10.1, 8.8, 9.9, 14.3, 16.3, 15.5, 14.9, 13.5, 12.9, 15.3, 17.6, 18.3, 18.2, 17.3, 18.3, 18, 16.4, 14.9, 14.4, 10.8, 12.4, 12.5, 13.3, 14.9, 13.7, 9.2, 7.3, 8.4, 9.1, 9.5, 7.2, 6.4, 6.5, 7.8, 14.4, 17, 13.7, 17, 13.1, 14, 14.9, 11.4, 9.6, 9, 9.4, 14.9, 12.8, 10.8, 12.9, 11.3], \"precipitation_probability\": [0, 5, 14, 28, 44, 51, 39, 19, 10, 25, 51, 71, 79, 81, 82, 85, 86, 82, 66, 44, 27, 19, 16, 14, 13, 14, 14, 12, 10, 8, 7, 7, 8, 10, 12, 16, 23, 32, 39, 42, 44, 43, 40, 36, 31, 26, 21, 18, 19, 22, 24, 21, 17, 14, 12, 11, 14, 22, 32, 43, 52, 61, 69, 76, 81, 82, 75, 62, 51, 41, 33, 27]}, \"current\": {\"time\": \"2026-11-08T18:00\", \"interval\": 900, \"weather_code\": 1, \"precipitation\": 0, \"temperature_2m\": 26.2, \"wind_gusts_10m\": 23, \"wind_speed_10m\": 8.4, \"wind_direction_10m\": 40, \"apparent_temperature\": 31.1, \"relative_humidity_2m\": 88}, \"latitude\": 10.29877, \"timezone\": \"Asia/Manila\", \"elevation\": 12, \"longitude\": 123.84886, \"daily_units\": {\"time\": \"iso8601\", \"weather_code\": \"wmo code\", \"precipitation_sum\": \"mm\", \"temperature_2m_max\": \"°C\", \"temperature_2m_min\": \"°C\", \"wind_gusts_10m_max\": \"km/h\", \"wind_speed_10m_max\": \"km/h\", \"precipitation_probability_max\": \"%\"}, \"hourly_units\": {\"time\": \"iso8601\", \"weather_code\": \"wmo code\", \"precipitation\": \"mm\", \"wind_gusts_10m\": \"km/h\", \"wind_speed_10m\": \"km/h\", \"precipitation_probability\": \"%\"}, \"current_units\": {\"time\": \"iso8601\", \"interval\": \"seconds\", \"weather_code\": \"wmo code\", \"precipitation\": \"mm\", \"temperature_2m\": \"°C\", \"wind_gusts_10m\": \"km/h\", \"wind_speed_10m\": \"km/h\", \"wind_direction_10m\": \"°\", \"apparent_temperature\": \"°C\", \"relative_humidity_2m\": \"%\"}, \"generationtime_ms\": 0.40781497955322266, \"utc_offset_seconds\": 28800, \"timezone_abbreviation\": \"GMT+8\"}','2026-11-08 18:00:00','2026-11-08 18:02:57','2026-11-08 18:02:57');
/*!40000 ALTER TABLE `weather_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_push_deliveries`
--

DROP TABLE IF EXISTS `web_push_deliveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `web_push_deliveries` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `subscription_id` bigint unsigned NOT NULL,
  `notice_hash` varchar(64) NOT NULL,
  `created_at` timestamp NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `web_push_deliveries_subscription_id_notice_hash_unique` (`subscription_id`,`notice_hash`),
  CONSTRAINT `fk_web_push_deliveries_sub` FOREIGN KEY (`subscription_id`) REFERENCES `web_push_subscriptions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_push_deliveries`
--

LOCK TABLES `web_push_deliveries` WRITE;
/*!40000 ALTER TABLE `web_push_deliveries` DISABLE KEYS */;
/*!40000 ALTER TABLE `web_push_deliveries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_push_subscriptions`
--

DROP TABLE IF EXISTS `web_push_subscriptions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_push_subscriptions`
--

LOCK TABLES `web_push_subscriptions` WRITE;
/*!40000 ALTER TABLE `web_push_subscriptions` DISABLE KEYS */;
/*!40000 ALTER TABLE `web_push_subscriptions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `zipcodes`
--

DROP TABLE IF EXISTS `zipcodes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `zipcodes` (
  `zipcode_id` int NOT NULL,
  `zipcode` varchar(10) DEFAULT NULL,
  `city_id` int NOT NULL,
  PRIMARY KEY (`zipcode_id`),
  KEY `idx_zipcodes_city` (`city_id`),
  CONSTRAINT `fk_zipcodes_city` FOREIGN KEY (`city_id`) REFERENCES `cities` (`city_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `zipcodes`
--

LOCK TABLES `zipcodes` WRITE;
/*!40000 ALTER TABLE `zipcodes` DISABLE KEYS */;
/*!40000 ALTER TABLE `zipcodes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `v_household_status_board`
--

/*!50001 DROP VIEW IF EXISTS `v_household_status_board`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`groupmate`@`%` SQL SECURITY INVOKER */
/*!50001 VIEW `v_household_status_board` AS select `mds`.`disaster_id` AS `disaster_id`,`h`.`household_id` AS `household_id`,`h`.`household_code` AS `household_code`,`h`.`household_name` AS `household_name`,`hs`.`status_id` AS `household_status_id`,`hs`.`status_label` AS `household_status_label`,`hs`.`color_hex` AS `household_status_color`,count(0) AS `total_members`,sum((`ms`.`status_key` = 'unknown')) AS `unreported`,sum((`ms`.`status_key` in ('safe','safe_at_home','evacuated'))) AS `accounted_safe`,sum((`ms`.`requires_rescue` = 1)) AS `needs_rescue_count`,sum((`ms`.`status_key` = 'missing')) AS `missing_count`,sum((`ms`.`status_key` = 'injured')) AS `injured_count`,sum((`ms`.`status_key` = 'deceased')) AS `deceased_count`,max(`mds`.`severity_rank`) AS `worst_severity`,max(`mds`.`reported_at`) AS `last_reported_at`,max(`mds`.`latitude`) AS `latitude`,max(`mds`.`longitude`) AS `longitude` from (((((`member_disaster_statuses` `mds` join `household_members` `hm` on(((`hm`.`member_id` = `mds`.`member_id`) and (`hm`.`deleted_at` is null)))) join `households` `h` on((`h`.`household_id` = `mds`.`household_id`))) join `member_statuses` `ms` on((`ms`.`status_id` = `mds`.`status_id`))) left join `household_disasters` `hd` on(((`hd`.`disaster_id` = `mds`.`disaster_id`) and (`hd`.`household_id` = `mds`.`household_id`)))) left join `household_statuses` `hs` on((`hs`.`status_id` = `hd`.`current_status_id`))) group by `mds`.`disaster_id`,`h`.`household_id`,`h`.`household_code`,`h`.`household_name`,`hs`.`status_id`,`hs`.`status_label`,`hs`.`color_hex` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_member_status_monitor`
--

/*!50001 DROP VIEW IF EXISTS `v_member_status_monitor`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`groupmate`@`%` SQL SECURITY INVOKER */
/*!50001 VIEW `v_member_status_monitor` AS select `mds`.`member_status_id` AS `member_status_id`,`mds`.`disaster_id` AS `disaster_id`,`de`.`name` AS `event_name`,`de`.`started_at` AS `event_started_at`,`de`.`ended_at` AS `event_ended_at`,(`de`.`ended_at` is null) AS `event_is_active`,`h`.`household_id` AS `household_id`,`h`.`household_code` AS `household_code`,`h`.`household_number` AS `household_number`,`h`.`household_name` AS `household_name`,`h`.`contact_number` AS `household_contact`,`hm`.`member_id` AS `member_id`,trim(concat_ws(' ',`hm`.`first_name`,`hm`.`middle_name`,`hm`.`last_name`)) AS `member_name`,timestampdiff(YEAR,`hm`.`birth_date`,curdate()) AS `age`,`g`.`gender_label` AS `gender`,`r`.`relationship_label` AS `relationship_label`,`hm`.`is_household_head` AS `is_household_head`,`hm`.`is_pwd` AS `is_pwd`,`hm`.`is_senior` AS `is_senior`,`hm`.`is_pregnant` AS `is_pregnant`,`u`.`user_id` AS `account_user_id`,`u`.`username` AS `account_username`,`u`.`email` AS `account_email`,(`u`.`user_id` is not null) AS `has_account`,`mds`.`status_id` AS `status_id`,`ms`.`status_key` AS `status_key`,`ms`.`status_label` AS `status_label`,`ms`.`color_hex` AS `status_color`,`mds`.`severity_rank` AS `severity_rank`,`mds`.`needs_rescue` AS `needs_rescue`,`mds`.`priority_level` AS `priority_level`,`prev`.`status_label` AS `previous_status_label`,`mds`.`report_source` AS `report_source`,`mds`.`reported_by_user_id` AS `reported_by_user_id`,`mds`.`reported_by_member_id` AS `reported_by_member_id`,trim(concat_ws(' ',`rep`.`first_name`,`rep`.`last_name`)) AS `reported_by_name`,`mds`.`latitude` AS `latitude`,`mds`.`longitude` AS `longitude`,`mds`.`location_label` AS `location_label`,`mds`.`location_accuracy_m` AS `location_accuracy_m`,`mds`.`battery_level` AS `battery_level`,`mds`.`signal_strength` AS `signal_strength`,`mds`.`evacuation_center_id` AS `evacuation_center_id`,`mds`.`notes` AS `notes`,`mds`.`is_verified` AS `is_verified`,`mds`.`verified_at` AS `verified_at`,`mds`.`reported_at` AS `reported_at`,`mds`.`updated_at` AS `updated_at`,timestampdiff(MINUTE,`mds`.`reported_at`,now()) AS `minutes_since_report` from (((((((((`member_disaster_statuses` `mds` join `household_members` `hm` on((`hm`.`member_id` = `mds`.`member_id`))) join `households` `h` on((`h`.`household_id` = `mds`.`household_id`))) join `member_statuses` `ms` on((`ms`.`status_id` = `mds`.`status_id`))) join `disaster_events` `de` on((`de`.`event_id` = `mds`.`disaster_id`))) left join `member_statuses` `prev` on((`prev`.`status_id` = `mds`.`previous_status_id`))) left join `relationships` `r` on((`r`.`relationship_id` = `hm`.`relationship_id`))) left join `genders` `g` on((`g`.`gender_id` = `hm`.`gender_id`))) left join `users` `u` on(((`u`.`member_id` = `hm`.`member_id`) and (`u`.`deleted_at` is null)))) left join `household_members` `rep` on((`rep`.`member_id` = `mds`.`reported_by_member_id`))) where ((`hm`.`deleted_at` is null) and (`h`.`deleted_at` is null)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-09  6:56:38
