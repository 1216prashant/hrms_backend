-- --------------------------------------------------------
-- Host:                         193.203.184.175
-- Server version:               11.8.3-MariaDB-log - MariaDB Server
-- Server OS:                    Linux
-- HeidiSQL Version:             12.12.0.7122
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for u565561609_prago_hrms
CREATE DATABASE IF NOT EXISTS `u565561609_prago_hrms` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `u565561609_prago_hrms`;

-- Dumping structure for table u565561609_prago_hrms.candidates
CREATE TABLE IF NOT EXISTS `candidates` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `full_name` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `industry` varchar(150) DEFAULT NULL,
  `source` enum('LinkedIn','Naukri','Shine','Referral','Other') DEFAULT NULL,
  `skills` longtext DEFAULT NULL,
  `highest_education` varchar(150) DEFAULT NULL,
  `current_position` varchar(150) DEFAULT NULL,
  `notice_period` varchar(150) DEFAULT NULL,
  `experience_years` decimal(4,1) DEFAULT NULL,
  `current_company` varchar(150) DEFAULT NULL,
  `work_type` enum('FULL-TIME','PART-TIME') DEFAULT NULL,
  `employment_type` enum('PERMANENT','CONTRACTUAL') DEFAULT NULL,
  `work_mode` enum('WFH','WFO','HYBRID') DEFAULT NULL,
  `current_ctc` decimal(12,2) DEFAULT NULL,
  `expected_ctc` decimal(12,2) DEFAULT NULL,
  `cv_url` text DEFAULT NULL,
  `hr_remarks` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data exporting was unselected.

-- Dumping structure for table u565561609_prago_hrms.candidate_stages
CREATE TABLE IF NOT EXISTS `candidate_stages` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `sequence` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data exporting was unselected.

-- Dumping structure for table u565561609_prago_hrms.clients
CREATE TABLE IF NOT EXISTS `clients` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `company_name` varchar(255) NOT NULL,
  `legal_name` varchar(255) DEFAULT NULL,
  `industry` varchar(150) DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL,
  `linkedin_url` varchar(255) DEFAULT NULL,
  `primary_phone` varchar(50) DEFAULT NULL,
  `primary_email` varchar(255) DEFAULT NULL,
  `billing_address` text DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `state` varchar(100) DEFAULT NULL,
  `country` varchar(100) DEFAULT NULL,
  `pincode` varchar(20) DEFAULT NULL,
  `account_manager_id` int(10) unsigned DEFAULT NULL,
  `client_type` enum('STARTUP','SME','ENTERPRISE','MNC') DEFAULT NULL,
  `source` enum('REFERRAL','COLD_CALL','EMAIL','OTHER') DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `is_blacklisted` tinyint(1) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `account_manager_id` (`account_manager_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Data exporting was unselected.

-- Dumping structure for table u565561609_prago_hrms.client_agreements
CREATE TABLE IF NOT EXISTS `client_agreements` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `client_id` int(10) unsigned NOT NULL,
  `agreement_name` varchar(255) NOT NULL,
  `agreement_type` enum('CONTINGENCY','RETAINER','CONTRACTUAL') DEFAULT 'CONTINGENCY',
  `billing_model` enum('FIXED','PERCENTAGE','HYBRID') NOT NULL,
  `percentage_fee` decimal(5,2) DEFAULT NULL,
  `fixed_fee` decimal(12,2) DEFAULT NULL,
  `replacement_days` int(11) DEFAULT 90,
  `notice_period_days` int(11) DEFAULT NULL,
  `revenue_sharing_percentage` decimal(5,2) DEFAULT NULL,
  `credit_period_days` int(11) DEFAULT 30,
  `effective_from` date NOT NULL,
  `effective_to` date DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `client_id` (`client_id`),
  CONSTRAINT `client_agreements_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Data exporting was unselected.

-- Dumping structure for table u565561609_prago_hrms.client_finance_details
CREATE TABLE IF NOT EXISTS `client_finance_details` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `client_id` int(10) unsigned NOT NULL,
  `gst_number` varchar(50) DEFAULT NULL,
  `pan_number` varchar(50) DEFAULT NULL,
  `billing_email` varchar(255) DEFAULT NULL,
  `accounts_contact_name` varchar(150) DEFAULT NULL,
  `accounts_contact_phone` varchar(50) DEFAULT NULL,
  `credit_period_days` int(11) DEFAULT 30,
  `default_currency` varchar(10) DEFAULT 'INR',
  `tax_percentage` decimal(5,2) DEFAULT 0.00,
  `bank_name` varchar(150) DEFAULT NULL,
  `bank_account_number` varchar(100) DEFAULT NULL,
  `ifsc_code` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_client_finance` (`client_id`),
  CONSTRAINT `client_finance_details_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Data exporting was unselected.

-- Dumping structure for table u565561609_prago_hrms.client_spocs
CREATE TABLE IF NOT EXISTS `client_spocs` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `client_id` int(10) unsigned NOT NULL,
  `name` varchar(150) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `designation` varchar(150) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `client_id` (`client_id`),
  CONSTRAINT `client_spocs_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data exporting was unselected.

-- Dumping structure for table u565561609_prago_hrms.invoices
CREATE TABLE IF NOT EXISTS `invoices` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `requirement_id` int(10) unsigned NOT NULL,
  `candidate_id` int(10) unsigned NOT NULL,
  `invoice_number` varchar(100) NOT NULL,
  `billing_model` enum('FIXED','PERCENTAGE') NOT NULL,
  `base_ctc` decimal(12,2) DEFAULT NULL,
  `fee_percentage` decimal(5,2) DEFAULT NULL,
  `fixed_fee` decimal(12,2) DEFAULT NULL,
  `amount_before_tax` decimal(12,2) NOT NULL,
  `gst_amount` decimal(12,2) NOT NULL,
  `total_amount` decimal(12,2) NOT NULL,
  `invoice_date` date NOT NULL,
  `due_date` date NOT NULL,
  `status` enum('RAISED','PAID','OVERDUE') NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `invoice_number` (`invoice_number`),
  KEY `requirement_id` (`requirement_id`),
  KEY `candidate_id` (`candidate_id`),
  CONSTRAINT `invoices_ibfk_1` FOREIGN KEY (`requirement_id`) REFERENCES `requirements` (`id`) ON DELETE CASCADE,
  CONSTRAINT `invoices_ibfk_2` FOREIGN KEY (`candidate_id`) REFERENCES `candidates` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data exporting was unselected.

-- Dumping structure for table u565561609_prago_hrms.payments
CREATE TABLE IF NOT EXISTS `payments` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `invoice_id` int(10) unsigned NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `payment_date` date NOT NULL,
  `payment_mode` varchar(50) DEFAULT NULL,
  `transaction_reference` varchar(150) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `invoice_id` (`invoice_id`),
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data exporting was unselected.

-- Dumping structure for table u565561609_prago_hrms.requirements
CREATE TABLE IF NOT EXISTS `requirements` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `client_id` int(10) unsigned NOT NULL,
  `agreement_id` int(10) unsigned DEFAULT NULL,
  `override_billing_model` enum('FIXED','PERCENTAGE') DEFAULT NULL,
  `override_percentage` decimal(5,2) DEFAULT NULL,
  `override_fixed_fee` decimal(12,2) DEFAULT NULL,
  `spoc_id` int(10) unsigned NOT NULL,
  `job_title` varchar(255) NOT NULL,
  `job_description` text DEFAULT NULL,
  `industry` varchar(150) DEFAULT NULL,
  `primary_skills` varchar(150) DEFAULT NULL,
  `total_positions` int(11) NOT NULL,
  `budget` int(11) NOT NULL,
  `location` varchar(50) NOT NULL DEFAULT '',
  `pg_percentage` varchar(50) NOT NULL DEFAULT '',
  `ug_percentage` varchar(50) NOT NULL DEFAULT '',
  `ssc_percentage` varchar(50) NOT NULL DEFAULT '',
  `gender` enum('MALE','FEMALE','ANY') NOT NULL DEFAULT 'MALE',
  `employment_type` enum('PERMANENT','CONTRACTUAL') NOT NULL DEFAULT 'PERMANENT',
  `work_mode` enum('WFH','WFO','HYBRID') NOT NULL DEFAULT 'WFO',
  `experience` varchar(50) NOT NULL DEFAULT '',
  `joining_period` enum('IMMEDIATE','0-30_DAYS','30-60_DAYS','90_DAYS') DEFAULT 'IMMEDIATE',
  `assigned_hr_id` int(10) unsigned DEFAULT NULL,
  `billing_model` enum('FIXED','PERCENTAGE') NOT NULL,
  `fixed_fee` decimal(12,2) DEFAULT NULL,
  `percentage_fee` decimal(5,2) DEFAULT NULL,
  `clawback_period` int(11) DEFAULT 90,
  `replacement_days` int(11) DEFAULT 90,
  `due_date` date DEFAULT NULL,
  `status` enum('OPEN','PARTIALLY_CLOSED','CLOSED','REOPENED') NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `client_id` (`client_id`),
  KEY `spoc_id` (`spoc_id`),
  KEY `assigned_hr_id` (`assigned_hr_id`),
  KEY `idx_agreement_id` (`agreement_id`),
  CONSTRAINT `fk_requirement_agreement` FOREIGN KEY (`agreement_id`) REFERENCES `client_agreements` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `requirements_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `requirements_ibfk_2` FOREIGN KEY (`spoc_id`) REFERENCES `client_spocs` (`id`) ON DELETE CASCADE,
  CONSTRAINT `requirements_ibfk_3` FOREIGN KEY (`assigned_hr_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data exporting was unselected.

-- Dumping structure for table u565561609_prago_hrms.requirement_candidates
CREATE TABLE IF NOT EXISTS `requirement_candidates` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `requirement_id` int(10) unsigned NOT NULL,
  `candidate_id` int(10) unsigned NOT NULL,
  `stage_id` int(10) unsigned NOT NULL,
  `offered_ctc` decimal(12,2) DEFAULT NULL,
  `final_ctc` decimal(12,2) DEFAULT NULL,
  `joining_date` date DEFAULT NULL,
  `status` enum('ACTIVE','IN_PROCESS','SELECTED','JOINED','REJECTED','DROPPED') DEFAULT NULL,
  `replacement_flag` tinyint(1) DEFAULT 0,
  `replacement_due_date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_requirement_candidate` (`requirement_id`,`candidate_id`),
  KEY `requirement_id` (`requirement_id`),
  KEY `candidate_id` (`candidate_id`),
  KEY `stage_id` (`stage_id`),
  CONSTRAINT `requirement_candidates_ibfk_1` FOREIGN KEY (`requirement_id`) REFERENCES `requirements` (`id`) ON DELETE CASCADE,
  CONSTRAINT `requirement_candidates_ibfk_2` FOREIGN KEY (`candidate_id`) REFERENCES `candidates` (`id`) ON DELETE CASCADE,
  CONSTRAINT `requirement_candidates_ibfk_3` FOREIGN KEY (`stage_id`) REFERENCES `candidate_stages` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data exporting was unselected.

-- Dumping structure for table u565561609_prago_hrms.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('ADMIN','HR','FINANCE') NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data exporting was unselected.

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
