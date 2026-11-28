-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: helpdesk_db
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `app_user`
--

DROP TABLE IF EXISTS `app_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_user` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dept_id` int NOT NULL,
  `role_id` tinyint NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`),
  KEY `fk_user_dept` (`dept_id`),
  KEY `fk_user_role` (`role_id`),
  CONSTRAINT `fk_user_dept` FOREIGN KEY (`dept_id`) REFERENCES `department` (`dept_id`),
  CONSTRAINT `fk_user_role` FOREIGN KEY (`role_id`) REFERENCES `user_role` (`role_id`),
  CONSTRAINT `chk_email` CHECK ((`email` like _utf8mb4'%@%.%'))
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_user`
--

LOCK TABLES `app_user` WRITE;
/*!40000 ALTER TABLE `app_user` DISABLE KEYS */;
INSERT INTO `app_user` VALUES (1,'Aarav Singh','aarav.singh1@corp.example','9825988000',1,2,1,'2025-01-18 09:00:00'),(2,'Priya Nair','priya.nair2@corp.example','9852880483',1,2,1,'2025-01-21 09:00:00'),(3,'Rohan Joshi','rohan.joshi3@corp.example','9877446522',1,2,1,'2025-01-24 09:00:00'),(4,'Sneha Gupta','sneha.gupta4@corp.example','9878695681',1,2,1,'2025-01-27 09:00:00'),(5,'Vikram Iyer','vikram.iyer5@corp.example','9896865468',1,2,1,'2025-01-30 09:00:00'),(6,'Ananya Reddy','ananya.reddy6@corp.example','9823775684',1,2,1,'2025-02-02 09:00:00'),(7,'Karan Verma','karan.verma7@corp.example','9839968745',1,2,1,'2025-02-05 09:00:00'),(8,'Meera Mehta','meera.mehta8@corp.example','9890668968',1,2,1,'2025-02-08 09:00:00'),(9,'Arjun Khan','arjun.khan9@corp.example','9893414184',1,2,1,'2025-02-11 09:00:00'),(10,'Diya Sharma','diya.sharma10@corp.example','9884700087',1,2,1,'2025-02-14 09:00:00'),(11,'Rahul Singh','rahul.singh11@corp.example','9866453983',1,3,1,'2025-02-17 09:00:00'),(12,'Isha Nair','isha.nair12@corp.example','9886848884',1,3,1,'2025-02-20 09:00:00'),(13,'Nikhil Joshi','nikhil.joshi13@corp.example','9883526008',1,4,1,'2025-02-23 09:00:00'),(14,'Pooja Gupta','pooja.gupta14@corp.example','9888721495',5,1,1,'2025-02-26 09:00:00'),(15,'Siddharth Iyer','siddharth.iyer15@corp.example','9842203407',5,1,1,'2025-03-01 09:00:00'),(16,'Kavya Reddy','kavya.reddy16@corp.example','9892437103',2,1,1,'2025-03-04 09:00:00'),(17,'Manish Verma','manish.verma17@corp.example','9824862807',2,1,1,'2025-03-07 09:00:00'),(18,'Neha Mehta','neha.mehta18@corp.example','9823160265',4,1,1,'2025-03-10 09:00:00'),(19,'Amit Khan','amit.khan19@corp.example','9811542004',5,1,1,'2025-03-13 09:00:00'),(20,'Riya Sharma','riya.sharma20@corp.example','9852175656',5,1,1,'2025-03-16 09:00:00'),(21,'Aarav Singh','aarav.singh21@corp.example','9863313617',3,1,1,'2025-03-19 09:00:00'),(22,'Priya Nair','priya.nair22@corp.example','9856661846',4,1,1,'2025-03-22 09:00:00'),(23,'Rohan Joshi','rohan.joshi23@corp.example','9860512102',4,1,1,'2025-03-25 09:00:00'),(24,'Sneha Gupta','sneha.gupta24@corp.example','9895592988',6,1,1,'2025-03-28 09:00:00'),(25,'Vikram Iyer','vikram.iyer25@corp.example','9855686986',2,1,1,'2025-03-31 09:00:00'),(26,'Ananya Reddy','ananya.reddy26@corp.example','9884819744',2,1,1,'2025-04-03 09:00:00'),(27,'Karan Verma','karan.verma27@corp.example','9849207934',6,1,1,'2025-04-06 09:00:00'),(28,'Meera Mehta','meera.mehta28@corp.example','9871397604',4,1,1,'2025-04-09 09:00:00'),(29,'Arjun Khan','arjun.khan29@corp.example','9896542925',3,1,1,'2025-04-12 09:00:00'),(30,'Diya Sharma','diya.sharma30@corp.example','9851473104',6,1,1,'2025-04-15 09:00:00'),(31,'Rahul Singh','rahul.singh31@corp.example','9859505484',2,1,1,'2025-04-18 09:00:00'),(32,'Isha Nair','isha.nair32@corp.example','9871884106',4,1,1,'2025-04-21 09:00:00'),(33,'Nikhil Joshi','nikhil.joshi33@corp.example','9822171427',5,1,1,'2025-04-24 09:00:00'),(34,'Pooja Gupta','pooja.gupta34@corp.example','9888613714',5,1,1,'2025-04-27 09:00:00'),(35,'Siddharth Iyer','siddharth.iyer35@corp.example','9876901508',6,1,1,'2025-04-30 09:00:00'),(36,'Kavya Reddy','kavya.reddy36@corp.example','9867102035',2,1,1,'2025-05-03 09:00:00'),(37,'Manish Verma','manish.verma37@corp.example','9890552815',6,1,1,'2025-05-06 09:00:00'),(38,'Neha Mehta','neha.mehta38@corp.example','9863438575',5,1,1,'2025-05-09 09:00:00'),(39,'Amit Khan','amit.khan39@corp.example','9844714533',6,1,1,'2025-05-12 09:00:00'),(40,'Riya Sharma','riya.sharma40@corp.example','9885698815',5,1,1,'2025-05-15 09:00:00');
/*!40000 ALTER TABLE `app_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `asset`
--

DROP TABLE IF EXISTS `asset`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `asset` (
  `asset_id` int NOT NULL AUTO_INCREMENT,
  `asset_tag` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `asset_type` enum('Laptop','Desktop','Printer','Server','Router','Switch') COLLATE utf8mb4_unicode_ci NOT NULL,
  `model` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `assigned_user_id` int DEFAULT NULL,
  `purchase_date` date DEFAULT NULL,
  `asset_status` enum('Active','Under Repair','Retired') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  PRIMARY KEY (`asset_id`),
  UNIQUE KEY `asset_tag` (`asset_tag`),
  KEY `fk_asset_user` (`assigned_user_id`),
  CONSTRAINT `fk_asset_user` FOREIGN KEY (`assigned_user_id`) REFERENCES `app_user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `asset`
--

LOCK TABLES `asset` WRITE;
/*!40000 ALTER TABLE `asset` DISABLE KEYS */;
INSERT INTO `asset` VALUES (1,'AST-0001','Laptop','Lenovo ThinkPad T14',29,'2024-11-26','Active'),(2,'AST-0002','Laptop','Dell Latitude 5440',32,'2022-09-22','Active'),(3,'AST-0003','Laptop','Lenovo ThinkPad T14',36,'2022-07-30','Active'),(4,'AST-0004','Laptop','HP EliteBook 840',27,'2022-10-19','Active'),(5,'AST-0005','Laptop','Dell Latitude 5440',21,'2024-07-24','Active'),(6,'AST-0006','Laptop','Lenovo ThinkPad T14',36,'2023-05-30','Active'),(7,'AST-0007','Laptop','HP EliteBook 840',35,'2024-10-24','Active'),(8,'AST-0008','Laptop','HP EliteBook 840',39,'2024-06-05','Active'),(9,'AST-0009','Laptop','HP EliteBook 840',40,'2022-01-19','Active'),(10,'AST-0010','Laptop','Lenovo ThinkPad T14',34,'2024-07-27','Active'),(11,'AST-0011','Laptop','HP EliteBook 840',29,'2023-02-14','Active'),(12,'AST-0012','Laptop','HP EliteBook 840',29,'2024-11-13','Active'),(13,'AST-0013','Desktop','HP ProDesk 400',29,'2022-03-10','Active'),(14,'AST-0014','Desktop','HP ProDesk 400',24,'2022-07-21','Active'),(15,'AST-0015','Desktop','HP ProDesk 400',36,'2024-07-16','Under Repair'),(16,'AST-0016','Desktop','HP ProDesk 400',19,'2024-09-08','Under Repair'),(17,'AST-0017','Desktop','HP ProDesk 400',34,'2024-10-17','Active'),(18,'AST-0018','Desktop','HP ProDesk 400',20,'2022-10-27','Active'),(19,'AST-0019','Printer','HP LaserJet Pro M404',NULL,'2022-07-08','Active'),(20,'AST-0020','Printer','HP LaserJet Pro M404',NULL,'2023-02-12','Active'),(21,'AST-0021','Printer','HP LaserJet Pro M404',NULL,'2023-07-04','Active'),(22,'AST-0022','Printer','Canon iR2625',NULL,'2022-11-13','Active'),(23,'AST-0023','Server','HPE ProLiant DL380',NULL,'2022-10-04','Active'),(24,'AST-0024','Server','HPE ProLiant DL380',NULL,'2022-09-26','Retired'),(25,'AST-0025','Server','HPE ProLiant DL380',NULL,'2022-06-22','Active'),(26,'AST-0026','Router','Cisco ISR 4331',NULL,'2022-10-05','Active'),(27,'AST-0027','Router','Cisco ISR 4331',NULL,'2024-11-05','Active'),(28,'AST-0028','Switch','Cisco Catalyst 9200',NULL,'2024-12-01','Active'),(29,'AST-0029','Switch','Cisco Catalyst 9200',NULL,'2022-01-29','Retired'),(30,'AST-0030','Switch','Cisco Catalyst 9200',NULL,'2022-05-31','Active');
/*!40000 ALTER TABLE `asset` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `audit_log`
--

DROP TABLE IF EXISTS `audit_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audit_log` (
  `audit_id` bigint NOT NULL AUTO_INCREMENT,
  `table_name` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `record_id` int NOT NULL,
  `action` enum('INSERT','UPDATE','DELETE') COLLATE utf8mb4_unicode_ci NOT NULL,
  `old_value` text COLLATE utf8mb4_unicode_ci,
  `new_value` text COLLATE utf8mb4_unicode_ci,
  `db_user` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `event_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`audit_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audit_log`
--

LOCK TABLES `audit_log` WRITE;
/*!40000 ALTER TABLE `audit_log` DISABLE KEYS */;
INSERT INTO `audit_log` VALUES (1,'incident',1,'UPDATE','status=2','status=3','agent@localhost','2026-11-14 10:00:00'),(2,'incident',2,'UPDATE','status=2','status=3','agent@localhost','2026-11-13 10:00:00'),(3,'incident',3,'UPDATE','status=2','status=3','agent@localhost','2026-11-12 10:00:00'),(4,'incident',4,'UPDATE','status=2','status=3','agent@localhost','2026-11-11 10:00:00'),(5,'incident',5,'UPDATE','status=2','status=3','agent@localhost','2026-11-10 10:00:00'),(6,'incident',6,'UPDATE','status=2','status=3','agent@localhost','2026-11-09 10:00:00'),(7,'incident',7,'UPDATE','status=2','status=3','agent@localhost','2026-11-08 10:00:00'),(8,'incident',8,'UPDATE','status=2','status=3','agent@localhost','2026-11-07 10:00:00'),(9,'incident',61,'INSERT',NULL,'priority=2;status=1','root@localhost','2026-11-24 14:32:44'),(10,'incident',62,'INSERT',NULL,'priority=2;status=1','root@localhost','2026-11-25 12:03:29'),(11,'incident',63,'INSERT',NULL,'priority=3;status=1','root@localhost','2026-11-25 12:18:40'),(12,'incident',63,'UPDATE','status=1;tech=NULL;priority=3','status=2;tech=1;priority=3','root@localhost','2026-11-25 12:19:47'),(13,'incident',63,'UPDATE','status=2;tech=1;priority=3','status=5;tech=1;priority=3','root@localhost','2026-11-25 12:20:41'),(14,'incident',64,'INSERT',NULL,'priority=3;status=1','root@localhost','2026-11-25 12:32:42'),(15,'incident',64,'UPDATE','status=1;tech=NULL;priority=3','status=2;tech=7;priority=3','root@localhost','2026-11-25 12:33:17'),(16,'incident',65,'INSERT',NULL,'priority=2;status=1','root@localhost','2026-11-26 11:24:37');
/*!40000 ALTER TABLE `audit_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `department`
--

DROP TABLE IF EXISTS `department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `department` (
  `dept_id` int NOT NULL AUTO_INCREMENT,
  `dept_name` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`dept_id`),
  UNIQUE KEY `dept_name` (`dept_name`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `department`
--

LOCK TABLES `department` WRITE;
/*!40000 ALTER TABLE `department` DISABLE KEYS */;
INSERT INTO `department` VALUES (1,'IT Operations','Block A'),(2,'Human Resources','Block B'),(3,'Finance','Block B'),(4,'Sales & Marketing','Block C'),(5,'Engineering','Block D'),(6,'Administration','Block A');
/*!40000 ALTER TABLE `department` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `escalation`
--

DROP TABLE IF EXISTS `escalation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `escalation` (
  `escalation_id` int NOT NULL AUTO_INCREMENT,
  `incident_id` int NOT NULL,
  `escalated_from_team` int NOT NULL,
  `escalated_to_team` int NOT NULL,
  `reason` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `escalation_level` tinyint NOT NULL DEFAULT '1',
  `escalated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`escalation_id`),
  UNIQUE KEY `uq_esc_level` (`incident_id`,`escalation_level`),
  KEY `fk_esc_from` (`escalated_from_team`),
  KEY `fk_esc_to` (`escalated_to_team`),
  CONSTRAINT `fk_esc_from` FOREIGN KEY (`escalated_from_team`) REFERENCES `support_team` (`team_id`),
  CONSTRAINT `fk_esc_inc` FOREIGN KEY (`incident_id`) REFERENCES `incident` (`incident_id`),
  CONSTRAINT `fk_esc_to` FOREIGN KEY (`escalated_to_team`) REFERENCES `support_team` (`team_id`),
  CONSTRAINT `escalation_chk_1` CHECK ((`escalation_level` between 1 and 3))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `escalation`
--

LOCK TABLES `escalation` WRITE;
/*!40000 ALTER TABLE `escalation` DISABLE KEYS */;
INSERT INTO `escalation` VALUES (1,19,1,5,'SLA nearly breached',1,'2026-08-26 18:01:00'),(2,32,3,5,'Root cause in infrastructure',1,'2026-10-17 23:54:00'),(3,34,1,5,'Needs Tier-2 expertise',1,'2026-11-14 16:41:00'),(4,39,3,5,'SLA nearly breached',1,'2026-11-12 00:41:00'),(5,42,2,5,'SLA nearly breached',1,'2026-08-17 16:44:00'),(6,58,1,5,'SLA nearly breached',1,'2026-11-12 16:21:00');
/*!40000 ALTER TABLE `escalation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feedback`
--

DROP TABLE IF EXISTS `feedback`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `feedback` (
  `feedback_id` int NOT NULL AUTO_INCREMENT,
  `incident_id` int NOT NULL,
  `rating` tinyint NOT NULL,
  `comments` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `submitted_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`feedback_id`),
  UNIQUE KEY `incident_id` (`incident_id`),
  CONSTRAINT `fk_fb_inc` FOREIGN KEY (`incident_id`) REFERENCES `incident` (`incident_id`),
  CONSTRAINT `chk_rating` CHECK ((`rating` between 1 and 5))
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feedback`
--

LOCK TABLES `feedback` WRITE;
/*!40000 ALTER TABLE `feedback` DISABLE KEYS */;
INSERT INTO `feedback` VALUES (1,1,5,'Took longer than expected','2026-11-05 22:56:00'),(2,2,5,'Took longer than expected','2026-08-30 05:30:00'),(3,3,3,'Issue fixed','2026-10-20 08:42:00'),(4,4,5,'Problem recurred later','2026-10-24 01:03:00'),(5,5,3,'Problem recurred later','2026-10-12 14:00:00'),(6,6,2,'Issue fixed','2026-08-20 05:02:00'),(7,10,3,'Issue fixed','2026-10-18 19:46:00'),(8,11,4,'Excellent support','2026-08-29 14:30:00'),(9,16,5,'Agent was very helpful','2026-10-02 14:11:00'),(10,19,5,'Took longer than expected','2026-08-28 17:08:00'),(11,21,5,'Had to follow up twice','2026-09-15 00:36:00'),(12,23,5,'Took longer than expected','2026-08-16 02:54:00'),(13,26,4,'Agent was very helpful','2026-10-26 16:11:00'),(14,27,5,'Issue fixed','2026-08-19 19:15:00'),(15,28,4,'Took longer than expected','2026-08-31 21:34:00'),(16,29,5,'Agent was very helpful','2026-10-26 02:57:00'),(17,31,5,'Had to follow up twice','2026-10-23 03:25:00'),(18,32,3,'Problem recurred later','2026-10-18 13:14:00'),(19,35,4,'Agent was very helpful','2026-11-07 01:06:00'),(20,36,5,'Had to follow up twice','2026-09-13 17:25:00'),(21,37,5,'Took longer than expected','2026-09-01 15:54:00'),(22,38,4,'Problem recurred later','2026-10-29 15:13:00'),(23,40,4,'Had to follow up twice','2026-10-22 01:28:00'),(24,42,3,'Excellent support','2026-08-19 04:45:00'),(25,43,4,'Quick resolution, thanks!','2026-08-31 13:38:00'),(26,47,5,'Quick resolution, thanks!','2026-10-07 12:01:00'),(27,51,4,'Had to follow up twice','2026-09-18 00:48:00'),(28,54,5,'Agent was very helpful','2026-09-08 10:29:00'),(29,57,4,'Excellent support','2026-10-25 18:12:00');
/*!40000 ALTER TABLE `feedback` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incident`
--

DROP TABLE IF EXISTS `incident`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incident` (
  `incident_id` int NOT NULL AUTO_INCREMENT,
  `ticket_no` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `reporter_id` int NOT NULL,
  `category_id` int NOT NULL,
  `priority_id` tinyint NOT NULL,
  `status_id` tinyint NOT NULL DEFAULT '1',
  `team_id` int NOT NULL,
  `assigned_tech_id` int DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `assigned_at` datetime DEFAULT NULL,
  `resolved_at` datetime DEFAULT NULL,
  `closed_at` datetime DEFAULT NULL,
  `row_version` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`incident_id`),
  UNIQUE KEY `ticket_no` (`ticket_no`),
  KEY `fk_inc_category` (`category_id`),
  KEY `fk_inc_priority` (`priority_id`),
  KEY `fk_inc_team` (`team_id`),
  KEY `idx_incident_status_priority` (`status_id`,`priority_id`),
  KEY `idx_incident_assignee_status` (`assigned_tech_id`,`status_id`),
  KEY `idx_incident_created` (`created_at`),
  KEY `idx_incident_reporter` (`reporter_id`),
  CONSTRAINT `fk_inc_category` FOREIGN KEY (`category_id`) REFERENCES `incident_category` (`category_id`),
  CONSTRAINT `fk_inc_priority` FOREIGN KEY (`priority_id`) REFERENCES `priority` (`priority_id`),
  CONSTRAINT `fk_inc_reporter` FOREIGN KEY (`reporter_id`) REFERENCES `app_user` (`user_id`),
  CONSTRAINT `fk_inc_status` FOREIGN KEY (`status_id`) REFERENCES `incident_status` (`status_id`),
  CONSTRAINT `fk_inc_team` FOREIGN KEY (`team_id`) REFERENCES `support_team` (`team_id`),
  CONSTRAINT `fk_inc_tech` FOREIGN KEY (`assigned_tech_id`) REFERENCES `technician` (`tech_id`),
  CONSTRAINT `chk_inc_closed` CHECK (((`closed_at` is null) or (`resolved_at` is not null))),
  CONSTRAINT `chk_inc_resolved` CHECK (((`resolved_at` is null) or (`resolved_at` >= `created_at`)))
) ENGINE=InnoDB AUTO_INCREMENT=66 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incident`
--

LOCK TABLES `incident` WRITE;
/*!40000 ALTER TABLE `incident` DISABLE KEYS */;
INSERT INTO `incident` VALUES (1,'INC-2026-00001','Cannot connect to VPN','Reported by user 14: VPN disconnects frequently. Please investigate.',14,8,3,6,2,4,'2026-11-02 16:35:00','2026-11-02 17:21:00','2026-11-03 19:56:00','2026-11-05 03:56:00',0),(2,'INC-2026-00002','Wi-Fi keeps dropping','Reported by user 16: Wi-Fi authentication failed. Please investigate.',16,9,3,6,2,3,'2026-08-27 20:23:00','2026-08-27 20:53:00','2026-08-28 22:30:00','2026-08-29 13:30:00',0),(3,'INC-2026-00003','HRMS portal timeout','Reported by user 18: ERP report throws error. Please investigate.',18,12,4,6,3,5,'2026-10-16 11:26:00','2026-10-16 12:20:00','2026-10-18 02:42:00','2026-10-19 16:42:00',0),(4,'INC-2026-00004','Wi-Fi keeps dropping','Reported by user 28: Wi-Fi keeps dropping. Please investigate.',28,9,2,6,2,4,'2026-10-21 16:01:00','2026-10-21 16:18:00','2026-10-22 03:03:00','2026-10-22 21:03:00',0),(5,'INC-2026-00005','VPN very slow','Reported by user 31: Cannot connect to VPN. Please investigate.',31,8,3,6,2,4,'2026-10-10 06:16:00','2026-10-10 07:32:00','2026-10-11 12:00:00','2026-10-12 05:00:00',0),(6,'INC-2026-00006','Laptop not booting','Reported by user 19: Laptop battery draining fast. Please investigate.',19,6,4,6,1,1,'2026-08-15 12:30:00','2026-08-15 13:39:00','2026-08-17 08:02:00','2026-08-19 01:02:00',0),(7,'INC-2026-00007','Laptop screen flickering','Reported by user 17: Laptop screen flickering. Please investigate.',17,6,1,1,1,NULL,'2026-11-14 18:12:00',NULL,NULL,NULL,0),(8,'INC-2026-00008','HRMS portal timeout','Reported by user 36: HRMS portal timeout. Please investigate.',36,12,3,6,3,6,'2026-08-20 08:43:00','2026-08-20 09:28:00','2026-08-21 09:28:00','2026-08-23 03:28:00',0),(9,'INC-2026-00009','VPN disconnects frequently','Reported by user 37: Cannot connect to VPN. Please investigate.',37,8,4,5,2,4,'2026-09-12 09:12:00','2026-09-12 09:59:00','2026-09-14 02:13:00',NULL,0),(10,'INC-2026-00010','Printer offline','Reported by user 17: Printer prints blank pages. Please investigate.',17,7,3,6,1,1,'2026-10-16 12:53:00','2026-10-16 13:13:00','2026-10-16 17:46:00','2026-10-18 06:46:00',0),(11,'INC-2026-00011','HRMS portal timeout','Reported by user 35: Intranet page not loading. Please investigate.',35,12,2,6,3,6,'2026-08-28 10:40:00','2026-08-28 11:03:00','2026-08-28 14:30:00','2026-08-28 19:30:00',0),(12,'INC-2026-00012','Unknown pop-ups on desktop','Reported by user 40: Suspicious phishing email received. Please investigate.',40,11,4,6,4,8,'2026-10-03 22:23:00','2026-10-03 22:35:00','2026-10-07 05:51:00','2026-10-07 09:51:00',0),(13,'INC-2026-00013','HRMS portal timeout','Reported by user 39: HRMS portal timeout. Please investigate.',39,12,3,6,3,6,'2026-10-07 14:50:00','2026-10-07 15:38:00','2026-10-09 00:24:00','2026-10-10 03:24:00',0),(14,'INC-2026-00014','Wi-Fi authentication failed','Reported by user 25: No Wi-Fi in meeting room. Please investigate.',25,9,2,6,2,3,'2026-08-31 20:04:00','2026-08-31 20:19:00','2026-09-01 00:44:00','2026-09-02 14:44:00',0),(15,'INC-2026-00015','Account locked','Reported by user 31: Account locked. Please investigate.',31,10,1,5,3,5,'2026-08-31 12:01:00','2026-08-31 12:06:00','2026-08-31 13:26:00',NULL,0),(16,'INC-2026-00016','Suspicious phishing email received','Reported by user 19: Unknown pop-ups on desktop. Please investigate.',19,11,3,6,4,8,'2026-09-29 23:56:00','2026-09-30 00:46:00','2026-09-30 08:11:00','2026-10-01 12:11:00',0),(17,'INC-2026-00017','Account locked','Reported by user 18: Account locked. Please investigate.',18,10,1,5,3,5,'2026-10-17 09:02:00','2026-10-17 09:31:00','2026-10-17 11:48:00',NULL,0),(18,'INC-2026-00018','Account locked','Reported by user 24: Account locked. Please investigate.',24,10,2,3,3,5,'2026-11-12 12:51:00','2026-11-12 13:05:00',NULL,NULL,0),(19,'INC-2026-00019','Laptop not booting','Reported by user 17: Laptop not booting. Please investigate.',17,6,2,6,5,2,'2026-08-26 16:18:00','2026-08-26 17:21:00','2026-08-27 04:08:00','2026-08-28 06:08:00',0),(20,'INC-2026-00020','Antivirus detected malware','Reported by user 24: Antivirus detected malware. Please investigate.',24,11,3,5,4,8,'2026-10-15 03:18:00','2026-10-15 03:51:00','2026-10-16 13:00:00',NULL,0),(21,'INC-2026-00021','No Wi-Fi in meeting room','Reported by user 18: Wi-Fi keeps dropping. Please investigate.',18,9,3,6,2,4,'2026-09-12 00:52:00','2026-09-12 01:12:00','2026-09-12 15:36:00','2026-09-13 23:36:00',0),(22,'INC-2026-00022','Unknown pop-ups on desktop','Reported by user 36: Antivirus detected malware. Please investigate.',36,11,3,1,4,NULL,'2026-11-13 10:04:00',NULL,NULL,NULL,0),(23,'INC-2026-00023','ERP report throws error','Reported by user 34: HRMS portal timeout. Please investigate.',34,12,4,6,3,5,'2026-08-12 15:21:00','2026-08-12 16:20:00','2026-08-14 14:54:00','2026-08-15 15:54:00',0),(24,'INC-2026-00024','HRMS portal timeout','Reported by user 15: HRMS portal timeout. Please investigate.',15,12,4,5,3,5,'2026-10-08 12:17:00','2026-10-08 13:46:00','2026-10-12 16:01:00',NULL,0),(25,'INC-2026-00025','VPN disconnects frequently','Reported by user 31: Cannot connect to VPN. Please investigate.',31,8,3,5,2,3,'2026-10-12 15:37:00','2026-10-12 15:54:00','2026-10-13 00:38:00',NULL,0),(26,'INC-2026-00026','Unknown pop-ups on desktop','Reported by user 18: Unknown pop-ups on desktop. Please investigate.',18,11,3,6,4,8,'2026-10-24 09:03:00','2026-10-24 10:01:00','2026-10-24 14:11:00','2026-10-26 05:11:00',0),(27,'INC-2026-00027','No Wi-Fi in meeting room','Reported by user 15: No Wi-Fi in meeting room. Please investigate.',15,9,4,6,2,3,'2026-08-15 17:17:00','2026-08-15 17:24:00','2026-08-18 06:15:00','2026-08-19 09:15:00',0),(28,'INC-2026-00028','Unknown pop-ups on desktop','Reported by user 35: Unknown pop-ups on desktop. Please investigate.',35,11,3,6,4,8,'2026-08-29 23:49:00','2026-08-30 01:12:00','2026-08-30 06:34:00','2026-08-31 18:34:00',0),(29,'INC-2026-00029','HRMS portal timeout','Reported by user 34: Intranet page not loading. Please investigate.',34,12,3,6,3,5,'2026-10-23 13:13:00','2026-10-23 13:21:00','2026-10-24 08:57:00','2026-10-25 01:57:00',0),(30,'INC-2026-00030','Intranet page not loading','Reported by user 34: ERP report throws error. Please investigate.',34,12,4,5,3,5,'2026-09-16 15:50:00','2026-09-16 16:14:00','2026-09-19 17:58:00',NULL,0),(31,'INC-2026-00031','VPN very slow','Reported by user 19: VPN disconnects frequently. Please investigate.',19,8,4,6,2,4,'2026-10-20 00:53:00','2026-10-20 01:14:00','2026-10-22 11:25:00','2026-10-23 02:25:00',0),(32,'INC-2026-00032','Account locked','Reported by user 27: Password expired - cannot login. Please investigate.',27,10,1,6,5,5,'2026-10-17 22:56:00','2026-10-17 23:14:00','2026-10-18 00:14:00','2026-10-18 10:14:00',0),(33,'INC-2026-00033','Wi-Fi authentication failed','Reported by user 21: No Wi-Fi in meeting room. Please investigate.',21,9,2,6,2,3,'2026-10-08 11:25:00','2026-10-08 12:17:00','2026-10-08 14:27:00','2026-10-09 21:27:00',0),(34,'INC-2026-00034','Laptop screen flickering','Reported by user 20: Laptop screen flickering. Please investigate.',20,6,4,4,5,1,'2026-11-14 15:11:00','2026-11-14 16:01:00',NULL,NULL,0),(35,'INC-2026-00035','Antivirus detected malware','Reported by user 27: Antivirus detected malware. Please investigate.',27,11,3,6,4,7,'2026-11-02 15:20:00','2026-11-02 16:47:00','2026-11-04 02:06:00','2026-11-05 22:06:00',0),(36,'INC-2026-00036','Laptop screen flickering','Reported by user 25: Laptop not booting. Please investigate.',25,6,4,6,1,1,'2026-09-08 21:08:00','2026-09-08 22:38:00','2026-09-11 18:25:00','2026-09-12 14:25:00',0),(37,'INC-2026-00037','Cannot connect to VPN','Reported by user 16: VPN very slow. Please investigate.',16,8,1,6,2,4,'2026-08-30 18:34:00','2026-08-30 19:02:00','2026-08-30 22:54:00','2026-09-01 14:54:00',0),(38,'INC-2026-00038','ERP report throws error','Reported by user 37: HRMS portal timeout. Please investigate.',37,12,2,6,3,6,'2026-10-27 13:28:00','2026-10-27 13:52:00','2026-10-27 18:13:00','2026-10-29 04:13:00',0),(39,'INC-2026-00039','Account locked','Reported by user 17: Account locked. Please investigate.',17,10,2,4,5,6,'2026-11-11 22:41:00','2026-11-12 00:01:00',NULL,NULL,0),(40,'INC-2026-00040','Wi-Fi authentication failed','Reported by user 39: Wi-Fi authentication failed. Please investigate.',39,9,3,6,2,3,'2026-10-19 23:57:00','2026-10-20 01:08:00','2026-10-20 14:28:00','2026-10-21 21:28:00',0),(41,'INC-2026-00041','Account locked','Reported by user 17: Forgot password. Please investigate.',17,10,2,5,3,5,'2026-10-23 19:49:00','2026-10-23 20:25:00','2026-10-23 23:17:00',NULL,0),(42,'INC-2026-00042','VPN very slow','Reported by user 20: Cannot connect to VPN. Please investigate.',20,8,2,6,5,4,'2026-08-17 14:49:00','2026-08-17 16:04:00','2026-08-17 23:45:00','2026-08-19 01:45:00',0),(43,'INC-2026-00043','Antivirus detected malware','Reported by user 16: Suspicious phishing email received. Please investigate.',16,11,1,6,4,7,'2026-08-29 04:17:00','2026-08-29 04:35:00','2026-08-29 09:38:00','2026-08-30 23:38:00',0),(44,'INC-2026-00044','Antivirus detected malware','Reported by user 19: Antivirus detected malware. Please investigate.',19,11,3,3,4,7,'2026-11-12 02:40:00','2026-11-12 03:49:00',NULL,NULL,0),(45,'INC-2026-00045','Laptop battery draining fast','Reported by user 38: Laptop screen flickering. Please investigate.',38,6,1,2,1,1,'2026-11-14 13:13:00','2026-11-14 13:42:00',NULL,NULL,0),(46,'INC-2026-00046','Wi-Fi authentication failed','Reported by user 40: No Wi-Fi in meeting room. Please investigate.',40,9,3,3,2,3,'2026-11-13 03:11:00','2026-11-13 04:19:00',NULL,NULL,0),(47,'INC-2026-00047','Laptop screen flickering','Reported by user 34: Laptop screen flickering. Please investigate.',34,6,3,6,1,1,'2026-10-05 01:53:00','2026-10-05 02:46:00','2026-10-06 12:01:00','2026-10-07 11:01:00',0),(48,'INC-2026-00048','Wi-Fi keeps dropping','Reported by user 29: Wi-Fi authentication failed. Please investigate.',29,9,3,5,2,4,'2026-10-16 13:17:00','2026-10-16 13:36:00','2026-10-16 19:13:00',NULL,0),(49,'INC-2026-00049','Password expired - cannot login','Reported by user 34: Forgot password. Please investigate.',34,10,2,3,3,5,'2026-11-11 17:38:00','2026-11-11 18:39:00',NULL,NULL,0),(50,'INC-2026-00050','HRMS portal timeout','Reported by user 26: HRMS portal timeout. Please investigate.',26,12,2,6,3,6,'2026-10-01 19:02:00','2026-10-01 19:39:00','2026-10-02 01:24:00','2026-10-03 20:24:00',0),(51,'INC-2026-00051','Printer offline','Reported by user 36: Printer jammed on floor. Please investigate.',36,7,2,6,1,2,'2026-09-16 02:20:00','2026-09-16 02:46:00','2026-09-16 12:48:00','2026-09-17 06:48:00',0),(52,'INC-2026-00052','HRMS portal timeout','Reported by user 30: Intranet page not loading. Please investigate.',30,12,4,5,3,5,'2026-09-29 08:44:00','2026-09-29 09:27:00','2026-09-30 13:15:00',NULL,0),(53,'INC-2026-00053','Unknown pop-ups on desktop','Reported by user 23: Antivirus detected malware. Please investigate.',23,11,3,2,4,7,'2026-11-11 02:16:00','2026-11-11 03:37:00',NULL,NULL,0),(54,'INC-2026-00054','Printer jammed on floor','Reported by user 31: Printer jammed on floor. Please investigate.',31,7,4,6,1,2,'2026-09-02 00:16:00','2026-09-02 01:05:00','2026-09-05 17:29:00','2026-09-07 06:29:00',0),(55,'INC-2026-00055','HRMS portal timeout','Reported by user 20: HRMS portal timeout. Please investigate.',20,12,4,3,3,6,'2026-11-14 07:08:00','2026-11-14 08:32:00',NULL,NULL,0),(56,'INC-2026-00056','Forgot password','Reported by user 16: Forgot password. Please investigate.',16,10,2,1,3,NULL,'2026-11-14 17:09:00',NULL,NULL,NULL,0),(57,'INC-2026-00057','Wi-Fi keeps dropping','Reported by user 34: Wi-Fi keeps dropping. Please investigate.',34,9,3,6,2,3,'2026-10-24 19:48:00','2026-10-24 20:34:00','2026-10-25 10:12:00','2026-10-25 14:12:00',0),(58,'INC-2026-00058','Laptop battery draining fast','Reported by user 28: Laptop not booting. Please investigate.',28,6,1,4,5,1,'2026-11-12 15:21:00','2026-11-12 15:41:00',NULL,NULL,0),(59,'INC-2026-00059','Laptop battery draining fast','Reported by user 29: Laptop not booting. Please investigate.',29,6,3,2,1,1,'2026-11-13 07:01:00','2026-11-13 07:12:00',NULL,NULL,0),(60,'INC-2026-00060','Antivirus detected malware','Reported by user 17: Antivirus detected malware. Please investigate.',17,11,3,5,4,7,'2026-09-23 04:15:00','2026-09-23 04:38:00','2026-09-24 04:49:00',NULL,0),(61,'INC-2026-00061','Outlook keeps crashing','Crashes when opening attachments',20,12,2,1,3,NULL,'2026-11-24 14:32:44',NULL,NULL,NULL,1),(62,'INC-2026-00062','vscode','Created from web app',14,6,2,1,1,NULL,'2026-11-25 12:03:29',NULL,NULL,NULL,1),(63,'INC-2026-00063','Laptop slow hai ','Created from web app',14,6,3,5,1,1,'2026-11-25 12:18:40','2026-11-25 12:19:47','2026-11-25 12:20:41',NULL,3),(64,'INC-2026-00064','wifi problem','Created from web app',14,9,3,2,2,7,'2026-11-25 12:32:42','2026-11-25 12:33:17',NULL,NULL,2),(65,'INC-2026-00065','password bhool gaya ','Created from web app',14,10,2,1,3,NULL,'2026-11-26 11:24:37',NULL,NULL,NULL,1);
/*!40000 ALTER TABLE `incident` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incident_asset`
--

DROP TABLE IF EXISTS `incident_asset`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incident_asset` (
  `incident_id` int NOT NULL,
  `asset_id` int NOT NULL,
  PRIMARY KEY (`incident_id`,`asset_id`),
  KEY `fk_ia_asset` (`asset_id`),
  CONSTRAINT `fk_ia_asset` FOREIGN KEY (`asset_id`) REFERENCES `asset` (`asset_id`),
  CONSTRAINT `fk_ia_inc` FOREIGN KEY (`incident_id`) REFERENCES `incident` (`incident_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incident_asset`
--

LOCK TABLES `incident_asset` WRITE;
/*!40000 ALTER TABLE `incident_asset` DISABLE KEYS */;
INSERT INTO `incident_asset` VALUES (34,1),(58,1),(45,2),(6,3),(47,3),(19,4),(59,4),(7,5),(36,5),(22,15),(35,15),(44,15),(20,16),(43,16),(16,17),(26,17),(28,17),(53,17),(12,18),(60,18),(54,20),(51,21),(10,22),(2,26),(5,26),(14,26),(21,26),(37,26),(4,27),(25,27),(27,27),(48,27),(57,27),(31,28),(33,28),(42,28),(1,30),(9,30),(40,30),(46,30);
/*!40000 ALTER TABLE `incident_asset` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incident_category`
--

DROP TABLE IF EXISTS `incident_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incident_category` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_category_id` int DEFAULT NULL,
  `default_team_id` int NOT NULL,
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `category_name` (`category_name`),
  KEY `fk_cat_parent` (`parent_category_id`),
  KEY `fk_cat_team` (`default_team_id`),
  CONSTRAINT `fk_cat_parent` FOREIGN KEY (`parent_category_id`) REFERENCES `incident_category` (`category_id`),
  CONSTRAINT `fk_cat_team` FOREIGN KEY (`default_team_id`) REFERENCES `support_team` (`team_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incident_category`
--

LOCK TABLES `incident_category` WRITE;
/*!40000 ALTER TABLE `incident_category` DISABLE KEYS */;
INSERT INTO `incident_category` VALUES (1,'Hardware',NULL,1),(2,'Software',NULL,3),(3,'Network',NULL,2),(4,'Access Management',NULL,3),(5,'Security',NULL,4),(6,'Laptop Failure',1,1),(7,'Printer Issue',1,1),(8,'VPN Issue',3,2),(9,'Wi-Fi Issue',3,2),(10,'Password Reset',4,3),(11,'Malware / Phishing',5,4),(12,'Application Error',2,3);
/*!40000 ALTER TABLE `incident_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incident_history`
--

DROP TABLE IF EXISTS `incident_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incident_history` (
  `history_id` bigint NOT NULL AUTO_INCREMENT,
  `incident_id` int NOT NULL,
  `old_status_id` tinyint DEFAULT NULL,
  `new_status_id` tinyint NOT NULL,
  `old_tech_id` int DEFAULT NULL,
  `new_tech_id` int DEFAULT NULL,
  `changed_by` int DEFAULT NULL,
  `change_note` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `changed_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`history_id`),
  KEY `fk_hist_old` (`old_status_id`),
  KEY `fk_hist_new` (`new_status_id`),
  KEY `fk_hist_by` (`changed_by`),
  KEY `idx_history_incident_time` (`incident_id`,`changed_at`),
  CONSTRAINT `fk_hist_by` FOREIGN KEY (`changed_by`) REFERENCES `app_user` (`user_id`),
  CONSTRAINT `fk_hist_inc` FOREIGN KEY (`incident_id`) REFERENCES `incident` (`incident_id`),
  CONSTRAINT `fk_hist_new` FOREIGN KEY (`new_status_id`) REFERENCES `incident_status` (`status_id`),
  CONSTRAINT `fk_hist_old` FOREIGN KEY (`old_status_id`) REFERENCES `incident_status` (`status_id`)
) ENGINE=InnoDB AUTO_INCREMENT=267 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incident_history`
--

LOCK TABLES `incident_history` WRITE;
/*!40000 ALTER TABLE `incident_history` DISABLE KEYS */;
INSERT INTO `incident_history` VALUES (1,1,NULL,1,NULL,NULL,14,'Ticket created','2026-11-02 16:35:00'),(2,1,1,2,NULL,4,4,'Assigned to technician','2026-11-02 17:21:00'),(3,1,2,3,4,4,4,'Work started','2026-11-02 17:31:00'),(4,1,3,5,4,4,4,'Resolved','2026-11-03 19:56:00'),(5,1,5,6,4,4,4,'Closed after confirmation','2026-11-05 03:56:00'),(6,2,NULL,1,NULL,NULL,16,'Ticket created','2026-08-27 20:23:00'),(7,2,1,2,NULL,3,3,'Assigned to technician','2026-08-27 20:53:00'),(8,2,2,3,3,3,3,'Work started','2026-08-27 21:03:00'),(9,2,3,5,3,3,3,'Resolved','2026-08-28 22:30:00'),(10,2,5,6,3,3,3,'Closed after confirmation','2026-08-29 13:30:00'),(11,3,NULL,1,NULL,NULL,18,'Ticket created','2026-10-16 11:26:00'),(12,3,1,2,NULL,5,5,'Assigned to technician','2026-10-16 12:20:00'),(13,3,2,3,5,5,5,'Work started','2026-10-16 12:30:00'),(14,3,3,5,5,5,5,'Resolved','2026-10-18 02:42:00'),(15,3,5,6,5,5,5,'Closed after confirmation','2026-10-19 16:42:00'),(16,4,NULL,1,NULL,NULL,28,'Ticket created','2026-10-21 16:01:00'),(17,4,1,2,NULL,4,4,'Assigned to technician','2026-10-21 16:18:00'),(18,4,2,3,4,4,4,'Work started','2026-10-21 16:28:00'),(19,4,3,5,4,4,4,'Resolved','2026-10-22 03:03:00'),(20,4,5,6,4,4,4,'Closed after confirmation','2026-10-22 21:03:00'),(21,5,NULL,1,NULL,NULL,31,'Ticket created','2026-10-10 06:16:00'),(22,5,1,2,NULL,4,4,'Assigned to technician','2026-10-10 07:32:00'),(23,5,2,3,4,4,4,'Work started','2026-10-10 07:42:00'),(24,5,3,5,4,4,4,'Resolved','2026-10-11 12:00:00'),(25,5,5,6,4,4,4,'Closed after confirmation','2026-10-12 05:00:00'),(26,6,NULL,1,NULL,NULL,19,'Ticket created','2026-08-15 12:30:00'),(27,6,1,2,NULL,1,1,'Assigned to technician','2026-08-15 13:39:00'),(28,6,2,3,1,1,1,'Work started','2026-08-15 13:49:00'),(29,6,3,5,1,1,1,'Resolved','2026-08-17 08:02:00'),(30,6,5,6,1,1,1,'Closed after confirmation','2026-08-19 01:02:00'),(31,7,NULL,1,NULL,NULL,17,'Ticket created','2026-11-14 18:12:00'),(32,8,NULL,1,NULL,NULL,36,'Ticket created','2026-08-20 08:43:00'),(33,8,1,2,NULL,6,6,'Assigned to technician','2026-08-20 09:28:00'),(34,8,2,3,6,6,6,'Work started','2026-08-20 09:38:00'),(35,8,3,5,6,6,6,'Resolved','2026-08-21 09:28:00'),(36,8,5,6,6,6,6,'Closed after confirmation','2026-08-23 03:28:00'),(37,9,NULL,1,NULL,NULL,37,'Ticket created','2026-09-12 09:12:00'),(38,9,1,2,NULL,4,4,'Assigned to technician','2026-09-12 09:59:00'),(39,9,2,3,4,4,4,'Work started','2026-09-12 10:09:00'),(40,9,3,5,4,4,4,'Resolved','2026-09-14 02:13:00'),(41,10,NULL,1,NULL,NULL,17,'Ticket created','2026-10-16 12:53:00'),(42,10,1,2,NULL,1,1,'Assigned to technician','2026-10-16 13:13:00'),(43,10,2,3,1,1,1,'Work started','2026-10-16 13:23:00'),(44,10,3,5,1,1,1,'Resolved','2026-10-16 17:46:00'),(45,10,5,6,1,1,1,'Closed after confirmation','2026-10-18 06:46:00'),(46,11,NULL,1,NULL,NULL,35,'Ticket created','2026-08-28 10:40:00'),(47,11,1,2,NULL,6,6,'Assigned to technician','2026-08-28 11:03:00'),(48,11,2,3,6,6,6,'Work started','2026-08-28 11:13:00'),(49,11,3,5,6,6,6,'Resolved','2026-08-28 14:30:00'),(50,11,5,6,6,6,6,'Closed after confirmation','2026-08-28 19:30:00'),(51,12,NULL,1,NULL,NULL,40,'Ticket created','2026-10-03 22:23:00'),(52,12,1,2,NULL,8,8,'Assigned to technician','2026-10-03 22:35:00'),(53,12,2,3,8,8,8,'Work started','2026-10-03 22:45:00'),(54,12,3,5,8,8,8,'Resolved','2026-10-07 05:51:00'),(55,12,5,6,8,8,8,'Closed after confirmation','2026-10-07 09:51:00'),(56,13,NULL,1,NULL,NULL,39,'Ticket created','2026-10-07 14:50:00'),(57,13,1,2,NULL,6,6,'Assigned to technician','2026-10-07 15:38:00'),(58,13,2,3,6,6,6,'Work started','2026-10-07 15:48:00'),(59,13,3,5,6,6,6,'Resolved','2026-10-09 00:24:00'),(60,13,5,6,6,6,6,'Closed after confirmation','2026-10-10 03:24:00'),(61,14,NULL,1,NULL,NULL,25,'Ticket created','2026-08-31 20:04:00'),(62,14,1,2,NULL,3,3,'Assigned to technician','2026-08-31 20:19:00'),(63,14,2,3,3,3,3,'Work started','2026-08-31 20:29:00'),(64,14,3,5,3,3,3,'Resolved','2026-09-01 00:44:00'),(65,14,5,6,3,3,3,'Closed after confirmation','2026-09-02 14:44:00'),(66,15,NULL,1,NULL,NULL,31,'Ticket created','2026-08-31 12:01:00'),(67,15,1,2,NULL,5,5,'Assigned to technician','2026-08-31 12:06:00'),(68,15,2,3,5,5,5,'Work started','2026-08-31 12:16:00'),(69,15,3,5,5,5,5,'Resolved','2026-08-31 13:26:00'),(70,16,NULL,1,NULL,NULL,19,'Ticket created','2026-09-29 23:56:00'),(71,16,1,2,NULL,8,8,'Assigned to technician','2026-09-30 00:46:00'),(72,16,2,3,8,8,8,'Work started','2026-09-30 00:56:00'),(73,16,3,5,8,8,8,'Resolved','2026-09-30 08:11:00'),(74,16,5,6,8,8,8,'Closed after confirmation','2026-10-01 12:11:00'),(75,17,NULL,1,NULL,NULL,18,'Ticket created','2026-10-17 09:02:00'),(76,17,1,2,NULL,5,5,'Assigned to technician','2026-10-17 09:31:00'),(77,17,2,3,5,5,5,'Work started','2026-10-17 09:41:00'),(78,17,3,5,5,5,5,'Resolved','2026-10-17 11:48:00'),(79,18,NULL,1,NULL,NULL,24,'Ticket created','2026-11-12 12:51:00'),(80,18,1,2,NULL,5,5,'Assigned to technician','2026-11-12 13:05:00'),(81,18,2,3,5,5,5,'Work started','2026-11-12 13:15:00'),(82,19,NULL,1,NULL,NULL,17,'Ticket created','2026-08-26 16:18:00'),(83,19,1,2,NULL,2,2,'Assigned to technician','2026-08-26 17:21:00'),(84,19,2,3,2,2,2,'Work started','2026-08-26 17:31:00'),(85,19,3,4,2,2,2,'Escalated to Tier-2','2026-08-26 18:01:00'),(86,19,4,5,2,2,2,'Resolved','2026-08-27 04:08:00'),(87,19,5,6,2,2,2,'Closed after confirmation','2026-08-28 06:08:00'),(88,20,NULL,1,NULL,NULL,24,'Ticket created','2026-10-15 03:18:00'),(89,20,1,2,NULL,8,8,'Assigned to technician','2026-10-15 03:51:00'),(90,20,2,3,8,8,8,'Work started','2026-10-15 04:01:00'),(91,20,3,5,8,8,8,'Resolved','2026-10-16 13:00:00'),(92,21,NULL,1,NULL,NULL,18,'Ticket created','2026-09-12 00:52:00'),(93,21,1,2,NULL,4,4,'Assigned to technician','2026-09-12 01:12:00'),(94,21,2,3,4,4,4,'Work started','2026-09-12 01:22:00'),(95,21,3,5,4,4,4,'Resolved','2026-09-12 15:36:00'),(96,21,5,6,4,4,4,'Closed after confirmation','2026-09-13 23:36:00'),(97,22,NULL,1,NULL,NULL,36,'Ticket created','2026-11-13 10:04:00'),(98,23,NULL,1,NULL,NULL,34,'Ticket created','2026-08-12 15:21:00'),(99,23,1,2,NULL,5,5,'Assigned to technician','2026-08-12 16:20:00'),(100,23,2,3,5,5,5,'Work started','2026-08-12 16:30:00'),(101,23,3,5,5,5,5,'Resolved','2026-08-14 14:54:00'),(102,23,5,6,5,5,5,'Closed after confirmation','2026-08-15 15:54:00'),(103,24,NULL,1,NULL,NULL,15,'Ticket created','2026-10-08 12:17:00'),(104,24,1,2,NULL,5,5,'Assigned to technician','2026-10-08 13:46:00'),(105,24,2,3,5,5,5,'Work started','2026-10-08 13:56:00'),(106,24,3,5,5,5,5,'Resolved','2026-10-12 16:01:00'),(107,25,NULL,1,NULL,NULL,31,'Ticket created','2026-10-12 15:37:00'),(108,25,1,2,NULL,3,3,'Assigned to technician','2026-10-12 15:54:00'),(109,25,2,3,3,3,3,'Work started','2026-10-12 16:04:00'),(110,25,3,5,3,3,3,'Resolved','2026-10-13 00:38:00'),(111,26,NULL,1,NULL,NULL,18,'Ticket created','2026-10-24 09:03:00'),(112,26,1,2,NULL,8,8,'Assigned to technician','2026-10-24 10:01:00'),(113,26,2,3,8,8,8,'Work started','2026-10-24 10:11:00'),(114,26,3,5,8,8,8,'Resolved','2026-10-24 14:11:00'),(115,26,5,6,8,8,8,'Closed after confirmation','2026-10-26 05:11:00'),(116,27,NULL,1,NULL,NULL,15,'Ticket created','2026-08-15 17:17:00'),(117,27,1,2,NULL,3,3,'Assigned to technician','2026-08-15 17:24:00'),(118,27,2,3,3,3,3,'Work started','2026-08-15 17:34:00'),(119,27,3,5,3,3,3,'Resolved','2026-08-18 06:15:00'),(120,27,5,6,3,3,3,'Closed after confirmation','2026-08-19 09:15:00'),(121,28,NULL,1,NULL,NULL,35,'Ticket created','2026-08-29 23:49:00'),(122,28,1,2,NULL,8,8,'Assigned to technician','2026-08-30 01:12:00'),(123,28,2,3,8,8,8,'Work started','2026-08-30 01:22:00'),(124,28,3,5,8,8,8,'Resolved','2026-08-30 06:34:00'),(125,28,5,6,8,8,8,'Closed after confirmation','2026-08-31 18:34:00'),(126,29,NULL,1,NULL,NULL,34,'Ticket created','2026-10-23 13:13:00'),(127,29,1,2,NULL,5,5,'Assigned to technician','2026-10-23 13:21:00'),(128,29,2,3,5,5,5,'Work started','2026-10-23 13:31:00'),(129,29,3,5,5,5,5,'Resolved','2026-10-24 08:57:00'),(130,29,5,6,5,5,5,'Closed after confirmation','2026-10-25 01:57:00'),(131,30,NULL,1,NULL,NULL,34,'Ticket created','2026-09-16 15:50:00'),(132,30,1,2,NULL,5,5,'Assigned to technician','2026-09-16 16:14:00'),(133,30,2,3,5,5,5,'Work started','2026-09-16 16:24:00'),(134,30,3,5,5,5,5,'Resolved','2026-09-19 17:58:00'),(135,31,NULL,1,NULL,NULL,19,'Ticket created','2026-10-20 00:53:00'),(136,31,1,2,NULL,4,4,'Assigned to technician','2026-10-20 01:14:00'),(137,31,2,3,4,4,4,'Work started','2026-10-20 01:24:00'),(138,31,3,5,4,4,4,'Resolved','2026-10-22 11:25:00'),(139,31,5,6,4,4,4,'Closed after confirmation','2026-10-23 02:25:00'),(140,32,NULL,1,NULL,NULL,27,'Ticket created','2026-10-17 22:56:00'),(141,32,1,2,NULL,5,5,'Assigned to technician','2026-10-17 23:14:00'),(142,32,2,3,5,5,5,'Work started','2026-10-17 23:24:00'),(143,32,3,4,5,5,5,'Escalated to Tier-2','2026-10-17 23:54:00'),(144,32,4,5,5,5,5,'Resolved','2026-10-18 00:14:00'),(145,32,5,6,5,5,5,'Closed after confirmation','2026-10-18 10:14:00'),(146,33,NULL,1,NULL,NULL,21,'Ticket created','2026-10-08 11:25:00'),(147,33,1,2,NULL,3,3,'Assigned to technician','2026-10-08 12:17:00'),(148,33,2,3,3,3,3,'Work started','2026-10-08 12:27:00'),(149,33,3,5,3,3,3,'Resolved','2026-10-08 14:27:00'),(150,33,5,6,3,3,3,'Closed after confirmation','2026-10-09 21:27:00'),(151,34,NULL,1,NULL,NULL,20,'Ticket created','2026-11-14 15:11:00'),(152,34,1,2,NULL,1,1,'Assigned to technician','2026-11-14 16:01:00'),(153,34,2,3,1,1,1,'Work started','2026-11-14 16:11:00'),(154,34,3,4,1,1,1,'Escalated to Tier-2','2026-11-14 16:41:00'),(155,35,NULL,1,NULL,NULL,27,'Ticket created','2026-11-02 15:20:00'),(156,35,1,2,NULL,7,7,'Assigned to technician','2026-11-02 16:47:00'),(157,35,2,3,7,7,7,'Work started','2026-11-02 16:57:00'),(158,35,3,5,7,7,7,'Resolved','2026-11-04 02:06:00'),(159,35,5,6,7,7,7,'Closed after confirmation','2026-11-05 22:06:00'),(160,36,NULL,1,NULL,NULL,25,'Ticket created','2026-09-08 21:08:00'),(161,36,1,2,NULL,1,1,'Assigned to technician','2026-09-08 22:38:00'),(162,36,2,3,1,1,1,'Work started','2026-09-08 22:48:00'),(163,36,3,5,1,1,1,'Resolved','2026-09-11 18:25:00'),(164,36,5,6,1,1,1,'Closed after confirmation','2026-09-12 14:25:00'),(165,37,NULL,1,NULL,NULL,16,'Ticket created','2026-08-30 18:34:00'),(166,37,1,2,NULL,4,4,'Assigned to technician','2026-08-30 19:02:00'),(167,37,2,3,4,4,4,'Work started','2026-08-30 19:12:00'),(168,37,3,5,4,4,4,'Resolved','2026-08-30 22:54:00'),(169,37,5,6,4,4,4,'Closed after confirmation','2026-09-01 14:54:00'),(170,38,NULL,1,NULL,NULL,37,'Ticket created','2026-10-27 13:28:00'),(171,38,1,2,NULL,6,6,'Assigned to technician','2026-10-27 13:52:00'),(172,38,2,3,6,6,6,'Work started','2026-10-27 14:02:00'),(173,38,3,5,6,6,6,'Resolved','2026-10-27 18:13:00'),(174,38,5,6,6,6,6,'Closed after confirmation','2026-10-29 04:13:00'),(175,39,NULL,1,NULL,NULL,17,'Ticket created','2026-11-11 22:41:00'),(176,39,1,2,NULL,6,6,'Assigned to technician','2026-11-12 00:01:00'),(177,39,2,3,6,6,6,'Work started','2026-11-12 00:11:00'),(178,39,3,4,6,6,6,'Escalated to Tier-2','2026-11-12 00:41:00'),(179,40,NULL,1,NULL,NULL,39,'Ticket created','2026-10-19 23:57:00'),(180,40,1,2,NULL,3,3,'Assigned to technician','2026-10-20 01:08:00'),(181,40,2,3,3,3,3,'Work started','2026-10-20 01:18:00'),(182,40,3,5,3,3,3,'Resolved','2026-10-20 14:28:00'),(183,40,5,6,3,3,3,'Closed after confirmation','2026-10-21 21:28:00'),(184,41,NULL,1,NULL,NULL,17,'Ticket created','2026-10-23 19:49:00'),(185,41,1,2,NULL,5,5,'Assigned to technician','2026-10-23 20:25:00'),(186,41,2,3,5,5,5,'Work started','2026-10-23 20:35:00'),(187,41,3,5,5,5,5,'Resolved','2026-10-23 23:17:00'),(188,42,NULL,1,NULL,NULL,20,'Ticket created','2026-08-17 14:49:00'),(189,42,1,2,NULL,4,4,'Assigned to technician','2026-08-17 16:04:00'),(190,42,2,3,4,4,4,'Work started','2026-08-17 16:14:00'),(191,42,3,4,4,4,4,'Escalated to Tier-2','2026-08-17 16:44:00'),(192,42,4,5,4,4,4,'Resolved','2026-08-17 23:45:00'),(193,42,5,6,4,4,4,'Closed after confirmation','2026-08-19 01:45:00'),(194,43,NULL,1,NULL,NULL,16,'Ticket created','2026-08-29 04:17:00'),(195,43,1,2,NULL,7,7,'Assigned to technician','2026-08-29 04:35:00'),(196,43,2,3,7,7,7,'Work started','2026-08-29 04:45:00'),(197,43,3,5,7,7,7,'Resolved','2026-08-29 09:38:00'),(198,43,5,6,7,7,7,'Closed after confirmation','2026-08-30 23:38:00'),(199,44,NULL,1,NULL,NULL,19,'Ticket created','2026-11-12 02:40:00'),(200,44,1,2,NULL,7,7,'Assigned to technician','2026-11-12 03:49:00'),(201,44,2,3,7,7,7,'Work started','2026-11-12 03:59:00'),(202,45,NULL,1,NULL,NULL,38,'Ticket created','2026-11-14 13:13:00'),(203,45,1,2,NULL,1,1,'Assigned to technician','2026-11-14 13:42:00'),(204,46,NULL,1,NULL,NULL,40,'Ticket created','2026-11-13 03:11:00'),(205,46,1,2,NULL,3,3,'Assigned to technician','2026-11-13 04:19:00'),(206,46,2,3,3,3,3,'Work started','2026-11-13 04:29:00'),(207,47,NULL,1,NULL,NULL,34,'Ticket created','2026-10-05 01:53:00'),(208,47,1,2,NULL,1,1,'Assigned to technician','2026-10-05 02:46:00'),(209,47,2,3,1,1,1,'Work started','2026-10-05 02:56:00'),(210,47,3,5,1,1,1,'Resolved','2026-10-06 12:01:00'),(211,47,5,6,1,1,1,'Closed after confirmation','2026-10-07 11:01:00'),(212,48,NULL,1,NULL,NULL,29,'Ticket created','2026-10-16 13:17:00'),(213,48,1,2,NULL,4,4,'Assigned to technician','2026-10-16 13:36:00'),(214,48,2,3,4,4,4,'Work started','2026-10-16 13:46:00'),(215,48,3,5,4,4,4,'Resolved','2026-10-16 19:13:00'),(216,49,NULL,1,NULL,NULL,34,'Ticket created','2026-11-11 17:38:00'),(217,49,1,2,NULL,5,5,'Assigned to technician','2026-11-11 18:39:00'),(218,49,2,3,5,5,5,'Work started','2026-11-11 18:49:00'),(219,50,NULL,1,NULL,NULL,26,'Ticket created','2026-10-01 19:02:00'),(220,50,1,2,NULL,6,6,'Assigned to technician','2026-10-01 19:39:00'),(221,50,2,3,6,6,6,'Work started','2026-10-01 19:49:00'),(222,50,3,5,6,6,6,'Resolved','2026-10-02 01:24:00'),(223,50,5,6,6,6,6,'Closed after confirmation','2026-10-03 20:24:00'),(224,51,NULL,1,NULL,NULL,36,'Ticket created','2026-09-16 02:20:00'),(225,51,1,2,NULL,2,2,'Assigned to technician','2026-09-16 02:46:00'),(226,51,2,3,2,2,2,'Work started','2026-09-16 02:56:00'),(227,51,3,5,2,2,2,'Resolved','2026-09-16 12:48:00'),(228,51,5,6,2,2,2,'Closed after confirmation','2026-09-17 06:48:00'),(229,52,NULL,1,NULL,NULL,30,'Ticket created','2026-09-29 08:44:00'),(230,52,1,2,NULL,5,5,'Assigned to technician','2026-09-29 09:27:00'),(231,52,2,3,5,5,5,'Work started','2026-09-29 09:37:00'),(232,52,3,5,5,5,5,'Resolved','2026-09-30 13:15:00'),(233,53,NULL,1,NULL,NULL,23,'Ticket created','2026-11-11 02:16:00'),(234,53,1,2,NULL,7,7,'Assigned to technician','2026-11-11 03:37:00'),(235,54,NULL,1,NULL,NULL,31,'Ticket created','2026-09-02 00:16:00'),(236,54,1,2,NULL,2,2,'Assigned to technician','2026-09-02 01:05:00'),(237,54,2,3,2,2,2,'Work started','2026-09-02 01:15:00'),(238,54,3,5,2,2,2,'Resolved','2026-09-05 17:29:00'),(239,54,5,6,2,2,2,'Closed after confirmation','2026-09-07 06:29:00'),(240,55,NULL,1,NULL,NULL,20,'Ticket created','2026-11-14 07:08:00'),(241,55,1,2,NULL,6,6,'Assigned to technician','2026-11-14 08:32:00'),(242,55,2,3,6,6,6,'Work started','2026-11-14 08:42:00'),(243,56,NULL,1,NULL,NULL,16,'Ticket created','2026-11-14 17:09:00'),(244,57,NULL,1,NULL,NULL,34,'Ticket created','2026-10-24 19:48:00'),(245,57,1,2,NULL,3,3,'Assigned to technician','2026-10-24 20:34:00'),(246,57,2,3,3,3,3,'Work started','2026-10-24 20:44:00'),(247,57,3,5,3,3,3,'Resolved','2026-10-25 10:12:00'),(248,57,5,6,3,3,3,'Closed after confirmation','2026-10-25 14:12:00'),(249,58,NULL,1,NULL,NULL,28,'Ticket created','2026-11-12 15:21:00'),(250,58,1,2,NULL,1,1,'Assigned to technician','2026-11-12 15:41:00'),(251,58,2,3,1,1,1,'Work started','2026-11-12 15:51:00'),(252,58,3,4,1,1,1,'Escalated to Tier-2','2026-11-12 16:21:00'),(253,59,NULL,1,NULL,NULL,29,'Ticket created','2026-11-13 07:01:00'),(254,59,1,2,NULL,1,1,'Assigned to technician','2026-11-13 07:12:00'),(255,60,NULL,1,NULL,NULL,17,'Ticket created','2026-09-23 04:15:00'),(256,60,1,2,NULL,7,7,'Assigned to technician','2026-09-23 04:38:00'),(257,60,2,3,7,7,7,'Work started','2026-09-23 04:48:00'),(258,60,3,5,7,7,7,'Resolved','2026-09-24 04:49:00'),(259,61,NULL,1,NULL,NULL,20,'Ticket created','2026-11-24 14:32:44'),(260,62,NULL,1,NULL,NULL,14,'Ticket created','2026-11-25 12:03:29'),(261,63,NULL,1,NULL,NULL,14,'Ticket created','2026-11-25 12:18:40'),(262,63,1,2,NULL,1,1,'Assignment changed','2026-11-25 12:19:47'),(263,63,2,5,1,1,1,'Status changed','2026-11-25 12:20:41'),(264,64,NULL,1,NULL,NULL,14,'Ticket created','2026-11-25 12:32:42'),(265,64,1,2,NULL,7,1,'Assignment changed','2026-11-25 12:33:17'),(266,65,NULL,1,NULL,NULL,14,'Ticket created','2026-11-26 11:24:37');
/*!40000 ALTER TABLE `incident_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incident_problem`
--

DROP TABLE IF EXISTS `incident_problem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incident_problem` (
  `incident_id` int NOT NULL,
  `problem_id` int NOT NULL,
  PRIMARY KEY (`incident_id`,`problem_id`),
  KEY `fk_ip_prb` (`problem_id`),
  CONSTRAINT `fk_ip_inc` FOREIGN KEY (`incident_id`) REFERENCES `incident` (`incident_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_ip_prb` FOREIGN KEY (`problem_id`) REFERENCES `problem` (`problem_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incident_problem`
--

LOCK TABLES `incident_problem` WRITE;
/*!40000 ALTER TABLE `incident_problem` DISABLE KEYS */;
INSERT INTO `incident_problem` VALUES (10,1),(51,1),(1,2),(5,2),(25,2),(31,2),(37,2),(42,2),(2,3),(14,3),(21,3),(33,3),(40,3),(48,3),(57,3),(34,4),(45,4),(58,4),(11,5),(13,5),(29,5),(38,5),(50,5);
/*!40000 ALTER TABLE `incident_problem` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incident_service`
--

DROP TABLE IF EXISTS `incident_service`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incident_service` (
  `incident_id` int NOT NULL,
  `service_id` int NOT NULL,
  PRIMARY KEY (`incident_id`,`service_id`),
  KEY `fk_is_svc` (`service_id`),
  CONSTRAINT `fk_is_inc` FOREIGN KEY (`incident_id`) REFERENCES `incident` (`incident_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_is_svc` FOREIGN KEY (`service_id`) REFERENCES `service` (`service_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incident_service`
--

LOCK TABLES `incident_service` WRITE;
/*!40000 ALTER TABLE `incident_service` DISABLE KEYS */;
INSERT INTO `incident_service` VALUES (12,1),(15,1),(16,1),(17,1),(18,1),(20,1),(22,1),(26,1),(28,1),(32,1),(35,1),(39,1),(41,1),(43,1),(44,1),(49,1),(53,1),(56,1),(60,1),(1,2),(5,2),(9,2),(25,2),(31,2),(37,2),(42,2),(11,3),(13,3),(29,3),(30,3),(38,3),(50,3),(3,4),(8,4),(23,4),(52,4),(55,4),(8,5),(13,5),(24,5),(30,5),(50,5),(2,6),(4,6),(14,6),(21,6),(27,6),(33,6),(40,6),(46,6),(48,6),(57,6),(3,7),(11,7),(23,7),(24,7),(29,7),(38,7),(52,7),(55,7);
/*!40000 ALTER TABLE `incident_service` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incident_status`
--

DROP TABLE IF EXISTS `incident_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incident_status` (
  `status_id` tinyint NOT NULL,
  `status_name` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_final` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`status_id`),
  UNIQUE KEY `status_name` (`status_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incident_status`
--

LOCK TABLES `incident_status` WRITE;
/*!40000 ALTER TABLE `incident_status` DISABLE KEYS */;
INSERT INTO `incident_status` VALUES (1,'New',0),(2,'Assigned',0),(3,'In Progress',0),(4,'Escalated',0),(5,'Resolved',0),(6,'Closed',1);
/*!40000 ALTER TABLE `incident_status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `priority`
--

DROP TABLE IF EXISTS `priority`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `priority` (
  `priority_id` tinyint NOT NULL,
  `priority_name` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rank_level` tinyint NOT NULL,
  PRIMARY KEY (`priority_id`),
  UNIQUE KEY `priority_name` (`priority_name`),
  UNIQUE KEY `rank_level` (`rank_level`),
  CONSTRAINT `priority_chk_1` CHECK ((`rank_level` between 1 and 10))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `priority`
--

LOCK TABLES `priority` WRITE;
/*!40000 ALTER TABLE `priority` DISABLE KEYS */;
INSERT INTO `priority` VALUES (1,'Critical',1),(2,'High',2),(3,'Medium',3),(4,'Low',4);
/*!40000 ALTER TABLE `priority` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `problem`
--

DROP TABLE IF EXISTS `problem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `problem` (
  `problem_id` int NOT NULL AUTO_INCREMENT,
  `problem_title` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `root_cause` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `problem_status` enum('Open','Under Investigation','Known Error','Resolved') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Open',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`problem_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `problem`
--

LOCK TABLES `problem` WRITE;
/*!40000 ALTER TABLE `problem` DISABLE KEYS */;
INSERT INTO `problem` VALUES (1,'Printer driver crash after OS update','Faulty universal print driver v3.2','Known Error','2026-11-23 22:34:54'),(2,'VPN drops under load','Memory leak in VPN gateway firmware','Under Investigation','2026-11-23 22:34:54'),(3,'Wi-Fi disconnects on floor 3','Access point firmware bug','Under Investigation','2026-11-23 22:34:54'),(4,'Laptop battery swelling (batch 2023-B)','Defective battery batch from vendor','Resolved','2026-11-23 22:34:54'),(5,'ERP timeouts at month-end','Unindexed report query on ERP DB','Known Error','2026-11-23 22:34:54');
/*!40000 ALTER TABLE `problem` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `resolution`
--

DROP TABLE IF EXISTS `resolution`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resolution` (
  `resolution_id` int NOT NULL AUTO_INCREMENT,
  `incident_id` int NOT NULL,
  `resolved_by_tech_id` int NOT NULL,
  `resolution_text` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `resolution_code` enum('Fixed','Workaround','Replaced Hardware','User Training','Config Change') COLLATE utf8mb4_unicode_ci NOT NULL,
  `resolved_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`resolution_id`),
  UNIQUE KEY `incident_id` (`incident_id`),
  KEY `fk_res_tech` (`resolved_by_tech_id`),
  CONSTRAINT `fk_res_inc` FOREIGN KEY (`incident_id`) REFERENCES `incident` (`incident_id`),
  CONSTRAINT `fk_res_tech` FOREIGN KEY (`resolved_by_tech_id`) REFERENCES `technician` (`tech_id`)
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `resolution`
--

LOCK TABLES `resolution` WRITE;
/*!40000 ALTER TABLE `resolution` DISABLE KEYS */;
INSERT INTO `resolution` VALUES (1,1,4,'User Training applied for: Cannot connect to VPN','User Training','2026-11-03 19:56:00'),(2,2,3,'Config Change applied for: Wi-Fi keeps dropping','Fixed','2026-08-28 22:30:00'),(3,3,5,'User Training applied for: HRMS portal timeout','Replaced Hardware','2026-10-18 02:42:00'),(4,4,4,'User Training applied for: Wi-Fi keeps dropping','Replaced Hardware','2026-10-22 03:03:00'),(5,5,4,'Config Change applied for: VPN very slow','Replaced Hardware','2026-10-11 12:00:00'),(6,6,1,'Replaced Hardware applied for: Laptop not booting','Workaround','2026-08-17 08:02:00'),(7,8,6,'Fixed applied for: HRMS portal timeout','Replaced Hardware','2026-08-21 09:28:00'),(8,9,4,'User Training applied for: VPN disconnects frequently','Replaced Hardware','2026-09-14 02:13:00'),(9,10,1,'Replaced Hardware applied for: Printer offline','Fixed','2026-10-16 17:46:00'),(10,11,6,'User Training applied for: HRMS portal timeout','User Training','2026-08-28 14:30:00'),(11,12,8,'User Training applied for: Unknown pop-ups on desktop','Fixed','2026-10-07 05:51:00'),(12,13,6,'User Training applied for: HRMS portal timeout','Config Change','2026-10-09 00:24:00'),(13,14,3,'Workaround applied for: Wi-Fi authentication failed','Fixed','2026-09-01 00:44:00'),(14,15,5,'Config Change applied for: Account locked','Replaced Hardware','2026-08-31 13:26:00'),(15,16,8,'Fixed applied for: Suspicious phishing email received','Config Change','2026-09-30 08:11:00'),(16,17,5,'Workaround applied for: Account locked','Config Change','2026-10-17 11:48:00'),(17,19,2,'User Training applied for: Laptop not booting','Replaced Hardware','2026-08-27 04:08:00'),(18,20,8,'User Training applied for: Antivirus detected malware','Config Change','2026-10-16 13:00:00'),(19,21,4,'Config Change applied for: No Wi-Fi in meeting room','Replaced Hardware','2026-09-12 15:36:00'),(20,23,5,'Workaround applied for: ERP report throws error','Fixed','2026-08-14 14:54:00'),(21,24,5,'Fixed applied for: HRMS portal timeout','Workaround','2026-10-12 16:01:00'),(22,25,3,'Workaround applied for: VPN disconnects frequently','Config Change','2026-10-13 00:38:00'),(23,26,8,'Workaround applied for: Unknown pop-ups on desktop','User Training','2026-10-24 14:11:00'),(24,27,3,'Workaround applied for: No Wi-Fi in meeting room','Replaced Hardware','2026-08-18 06:15:00'),(25,28,8,'Replaced Hardware applied for: Unknown pop-ups on desktop','User Training','2026-08-30 06:34:00'),(26,29,5,'Config Change applied for: HRMS portal timeout','Workaround','2026-10-24 08:57:00'),(27,30,5,'Workaround applied for: Intranet page not loading','Workaround','2026-09-19 17:58:00'),(28,31,4,'Workaround applied for: VPN very slow','Workaround','2026-10-22 11:25:00'),(29,32,5,'Replaced Hardware applied for: Account locked','Fixed','2026-10-18 00:14:00'),(30,33,3,'User Training applied for: Wi-Fi authentication failed','Replaced Hardware','2026-10-08 14:27:00'),(31,35,7,'Replaced Hardware applied for: Antivirus detected malware','User Training','2026-11-04 02:06:00'),(32,36,1,'User Training applied for: Laptop screen flickering','User Training','2026-09-11 18:25:00'),(33,37,4,'User Training applied for: Cannot connect to VPN','Config Change','2026-08-30 22:54:00'),(34,38,6,'User Training applied for: ERP report throws error','Workaround','2026-10-27 18:13:00'),(35,40,3,'Fixed applied for: Wi-Fi authentication failed','Replaced Hardware','2026-10-20 14:28:00'),(36,41,5,'Config Change applied for: Account locked','Replaced Hardware','2026-10-23 23:17:00'),(37,42,4,'Workaround applied for: VPN very slow','User Training','2026-08-17 23:45:00'),(38,43,7,'Config Change applied for: Antivirus detected malware','User Training','2026-08-29 09:38:00'),(39,47,1,'Config Change applied for: Laptop screen flickering','Config Change','2026-10-06 12:01:00'),(40,48,4,'Config Change applied for: Wi-Fi keeps dropping','Replaced Hardware','2026-10-16 19:13:00'),(41,50,6,'Replaced Hardware applied for: HRMS portal timeout','Replaced Hardware','2026-10-02 01:24:00'),(42,51,2,'Config Change applied for: Printer offline','Replaced Hardware','2026-09-16 12:48:00'),(43,52,5,'Config Change applied for: HRMS portal timeout','Workaround','2026-09-30 13:15:00'),(44,54,2,'User Training applied for: Printer jammed on floor','Config Change','2026-09-05 17:29:00'),(45,57,3,'Replaced Hardware applied for: Wi-Fi keeps dropping','Workaround','2026-10-25 10:12:00'),(46,60,7,'User Training applied for: Antivirus detected malware','Fixed','2026-09-24 04:49:00'),(47,63,1,'Fixed, Workaround, etc','Fixed','2026-11-25 12:20:41');
/*!40000 ALTER TABLE `resolution` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service`
--

DROP TABLE IF EXISTS `service`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service` (
  `service_id` int NOT NULL AUTO_INCREMENT,
  `service_name` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner_team_id` int NOT NULL,
  `criticality` enum('Low','Medium','High') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Medium',
  PRIMARY KEY (`service_id`),
  UNIQUE KEY `service_name` (`service_name`),
  KEY `fk_service_team` (`owner_team_id`),
  CONSTRAINT `fk_service_team` FOREIGN KEY (`owner_team_id`) REFERENCES `support_team` (`team_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service`
--

LOCK TABLES `service` WRITE;
/*!40000 ALTER TABLE `service` DISABLE KEYS */;
INSERT INTO `service` VALUES (1,'Corporate Email',3,'High'),(2,'VPN Gateway',2,'High'),(3,'ERP System',3,'High'),(4,'HRMS Portal',3,'Medium'),(5,'Intranet',3,'Low'),(6,'Corporate Wi-Fi',2,'High'),(7,'Payroll System',3,'High'),(8,'File Server',5,'Medium');
/*!40000 ALTER TABLE `service` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sla`
--

DROP TABLE IF EXISTS `sla`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sla` (
  `sla_id` int NOT NULL AUTO_INCREMENT,
  `sla_name` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `priority_id` tinyint NOT NULL,
  `response_minutes` int NOT NULL,
  `resolution_minutes` int NOT NULL,
  PRIMARY KEY (`sla_id`),
  UNIQUE KEY `sla_name` (`sla_name`),
  UNIQUE KEY `priority_id` (`priority_id`),
  CONSTRAINT `fk_sla_priority` FOREIGN KEY (`priority_id`) REFERENCES `priority` (`priority_id`),
  CONSTRAINT `chk_sla_times` CHECK ((`resolution_minutes` > `response_minutes`)),
  CONSTRAINT `sla_chk_1` CHECK ((`response_minutes` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sla`
--

LOCK TABLES `sla` WRITE;
/*!40000 ALTER TABLE `sla` DISABLE KEYS */;
INSERT INTO `sla` VALUES (1,'SLA-Critical',1,15,240),(2,'SLA-High',2,30,480),(3,'SLA-Medium',3,120,1440),(4,'SLA-Low',4,480,4320);
/*!40000 ALTER TABLE `sla` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sla_tracking`
--

DROP TABLE IF EXISTS `sla_tracking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sla_tracking` (
  `tracking_id` int NOT NULL AUTO_INCREMENT,
  `incident_id` int NOT NULL,
  `sla_id` int NOT NULL,
  `response_due` datetime NOT NULL,
  `resolution_due` datetime NOT NULL,
  `responded_at` datetime DEFAULT NULL,
  `response_breached` tinyint(1) NOT NULL DEFAULT '0',
  `resolution_breached` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`tracking_id`),
  UNIQUE KEY `incident_id` (`incident_id`),
  KEY `fk_slat_sla` (`sla_id`),
  KEY `idx_sla_resolution_due` (`resolution_due`),
  CONSTRAINT `fk_slat_inc` FOREIGN KEY (`incident_id`) REFERENCES `incident` (`incident_id`),
  CONSTRAINT `fk_slat_sla` FOREIGN KEY (`sla_id`) REFERENCES `sla` (`sla_id`),
  CONSTRAINT `chk_sla_due` CHECK ((`resolution_due` > `response_due`))
) ENGINE=InnoDB AUTO_INCREMENT=66 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sla_tracking`
--

LOCK TABLES `sla_tracking` WRITE;
/*!40000 ALTER TABLE `sla_tracking` DISABLE KEYS */;
INSERT INTO `sla_tracking` VALUES (1,1,3,'2026-11-02 18:35:00','2026-11-03 16:35:00','2026-11-02 17:21:00',0,1),(2,2,3,'2026-08-27 22:23:00','2026-08-28 20:23:00','2026-08-27 20:53:00',0,1),(3,3,4,'2026-10-16 19:26:00','2026-10-19 11:26:00','2026-10-16 12:20:00',0,0),(4,4,2,'2026-10-21 16:31:00','2026-10-22 00:01:00','2026-10-21 16:18:00',0,1),(5,5,3,'2026-10-10 08:16:00','2026-10-11 06:16:00','2026-10-10 07:32:00',0,1),(6,6,4,'2026-08-15 20:30:00','2026-08-18 12:30:00','2026-08-15 13:39:00',0,0),(7,7,1,'2026-11-14 18:27:00','2026-11-14 22:12:00',NULL,1,1),(8,8,3,'2026-08-20 10:43:00','2026-08-21 08:43:00','2026-08-20 09:28:00',0,1),(9,9,4,'2026-09-12 17:12:00','2026-09-15 09:12:00','2026-09-12 09:59:00',0,0),(10,10,3,'2026-10-16 14:53:00','2026-10-17 12:53:00','2026-10-16 13:13:00',0,0),(11,11,2,'2026-08-28 11:10:00','2026-08-28 18:40:00','2026-08-28 11:03:00',0,0),(12,12,4,'2026-10-04 06:23:00','2026-10-06 22:23:00','2026-10-03 22:35:00',0,1),(13,13,3,'2026-10-07 16:50:00','2026-10-08 14:50:00','2026-10-07 15:38:00',0,1),(14,14,2,'2026-08-31 20:34:00','2026-09-01 04:04:00','2026-08-31 20:19:00',0,0),(15,15,1,'2026-08-31 12:16:00','2026-08-31 16:01:00','2026-08-31 12:06:00',0,0),(16,16,3,'2026-09-30 01:56:00','2026-09-30 23:56:00','2026-09-30 00:46:00',0,0),(17,17,1,'2026-10-17 09:17:00','2026-10-17 13:02:00','2026-10-17 09:31:00',1,0),(18,18,2,'2026-11-12 13:21:00','2026-11-12 20:51:00','2026-11-12 13:05:00',0,1),(19,19,2,'2026-08-26 16:48:00','2026-08-27 00:18:00','2026-08-26 17:21:00',1,1),(20,20,3,'2026-10-15 05:18:00','2026-10-16 03:18:00','2026-10-15 03:51:00',0,1),(21,21,3,'2026-09-12 02:52:00','2026-09-13 00:52:00','2026-09-12 01:12:00',0,0),(22,22,3,'2026-11-13 12:04:00','2026-11-14 10:04:00',NULL,1,1),(23,23,4,'2026-08-12 23:21:00','2026-08-15 15:21:00','2026-08-12 16:20:00',0,0),(24,24,4,'2026-10-08 20:17:00','2026-10-11 12:17:00','2026-10-08 13:46:00',0,1),(25,25,3,'2026-10-12 17:37:00','2026-10-13 15:37:00','2026-10-12 15:54:00',0,0),(26,26,3,'2026-10-24 11:03:00','2026-10-25 09:03:00','2026-10-24 10:01:00',0,0),(27,27,4,'2026-08-16 01:17:00','2026-08-18 17:17:00','2026-08-15 17:24:00',0,0),(28,28,3,'2026-08-30 01:49:00','2026-08-30 23:49:00','2026-08-30 01:12:00',0,0),(29,29,3,'2026-10-23 15:13:00','2026-10-24 13:13:00','2026-10-23 13:21:00',0,0),(30,30,4,'2026-09-16 23:50:00','2026-09-19 15:50:00','2026-09-16 16:14:00',0,1),(31,31,4,'2026-10-20 08:53:00','2026-10-23 00:53:00','2026-10-20 01:14:00',0,0),(32,32,1,'2026-10-17 23:11:00','2026-10-18 02:56:00','2026-10-17 23:14:00',1,0),(33,33,2,'2026-10-08 11:55:00','2026-10-08 19:25:00','2026-10-08 12:17:00',1,0),(34,34,4,'2026-11-14 23:11:00','2026-11-17 15:11:00','2026-11-14 16:01:00',0,0),(35,35,3,'2026-11-02 17:20:00','2026-11-03 15:20:00','2026-11-02 16:47:00',0,1),(36,36,4,'2026-09-09 05:08:00','2026-09-11 21:08:00','2026-09-08 22:38:00',0,0),(37,37,1,'2026-08-30 18:49:00','2026-08-30 22:34:00','2026-08-30 19:02:00',1,1),(38,38,2,'2026-10-27 13:58:00','2026-10-27 21:28:00','2026-10-27 13:52:00',0,0),(39,39,2,'2026-11-11 23:11:00','2026-11-12 06:41:00','2026-11-12 00:01:00',1,1),(40,40,3,'2026-10-20 01:57:00','2026-10-20 23:57:00','2026-10-20 01:08:00',0,0),(41,41,2,'2026-10-23 20:19:00','2026-10-24 03:49:00','2026-10-23 20:25:00',1,0),(42,42,2,'2026-08-17 15:19:00','2026-08-17 22:49:00','2026-08-17 16:04:00',1,1),(43,43,1,'2026-08-29 04:32:00','2026-08-29 08:17:00','2026-08-29 04:35:00',1,1),(44,44,3,'2026-11-12 04:40:00','2026-11-13 02:40:00','2026-11-12 03:49:00',0,1),(45,45,1,'2026-11-14 13:28:00','2026-11-14 17:13:00','2026-11-14 13:42:00',1,1),(46,46,3,'2026-11-13 05:11:00','2026-11-14 03:11:00','2026-11-13 04:19:00',0,1),(47,47,3,'2026-10-05 03:53:00','2026-10-06 01:53:00','2026-10-05 02:46:00',0,1),(48,48,3,'2026-10-16 15:17:00','2026-10-17 13:17:00','2026-10-16 13:36:00',0,0),(49,49,2,'2026-11-11 18:08:00','2026-11-12 01:38:00','2026-11-11 18:39:00',1,1),(50,50,2,'2026-10-01 19:32:00','2026-10-02 03:02:00','2026-10-01 19:39:00',1,0),(51,51,2,'2026-09-16 02:50:00','2026-09-16 10:20:00','2026-09-16 02:46:00',0,1),(52,52,4,'2026-09-29 16:44:00','2026-10-02 08:44:00','2026-09-29 09:27:00',0,0),(53,53,3,'2026-11-11 04:16:00','2026-11-12 02:16:00','2026-11-11 03:37:00',0,1),(54,54,4,'2026-09-02 08:16:00','2026-09-05 00:16:00','2026-09-02 01:05:00',0,1),(55,55,4,'2026-11-14 15:08:00','2026-11-17 07:08:00','2026-11-14 08:32:00',0,0),(56,56,2,'2026-11-14 17:39:00','2026-11-15 01:09:00',NULL,1,1),(57,57,3,'2026-10-24 21:48:00','2026-10-25 19:48:00','2026-10-24 20:34:00',0,0),(58,58,1,'2026-11-12 15:36:00','2026-11-12 19:21:00','2026-11-12 15:41:00',1,1),(59,59,3,'2026-11-13 09:01:00','2026-11-14 07:01:00','2026-11-13 07:12:00',0,1),(60,60,3,'2026-09-23 06:15:00','2026-09-24 04:15:00','2026-09-23 04:38:00',0,1),(61,61,2,'2026-11-24 15:02:44','2026-11-24 22:32:44',NULL,0,0),(62,62,2,'2026-11-25 12:33:29','2026-11-25 20:03:29',NULL,0,0),(63,63,3,'2026-11-25 14:18:40','2026-11-26 12:18:40','2026-11-25 12:19:47',0,0),(64,64,3,'2026-11-25 14:32:42','2026-11-26 12:32:42','2026-11-25 12:33:17',0,0),(65,65,2,'2026-11-26 11:54:37','2026-11-26 19:24:37',NULL,0,0);
/*!40000 ALTER TABLE `sla_tracking` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `support_team`
--

DROP TABLE IF EXISTS `support_team`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `support_team` (
  `team_id` int NOT NULL AUTO_INCREMENT,
  `team_name` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`team_id`),
  UNIQUE KEY `team_name` (`team_name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `support_team`
--

LOCK TABLES `support_team` WRITE;
/*!40000 ALTER TABLE `support_team` DISABLE KEYS */;
INSERT INTO `support_team` VALUES (1,'Desktop Support','Laptops, desktops, printers'),(2,'Network Operations','LAN, Wi-Fi, VPN'),(3,'Application Support','Business apps, email, access'),(4,'Security Operations','Malware, phishing, access abuse'),(5,'Infrastructure Tier-2','Escalation team: servers, complex faults');
/*!40000 ALTER TABLE `support_team` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `technician`
--

DROP TABLE IF EXISTS `technician`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `technician` (
  `tech_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `team_id` int NOT NULL,
  `skill_level` enum('L1','L2','L3') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'L1',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`tech_id`),
  UNIQUE KEY `user_id` (`user_id`),
  KEY `fk_tech_team` (`team_id`),
  CONSTRAINT `fk_tech_team` FOREIGN KEY (`team_id`) REFERENCES `support_team` (`team_id`),
  CONSTRAINT `fk_tech_user` FOREIGN KEY (`user_id`) REFERENCES `app_user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `technician`
--

LOCK TABLES `technician` WRITE;
/*!40000 ALTER TABLE `technician` DISABLE KEYS */;
INSERT INTO `technician` VALUES (1,1,1,'L1',1),(2,2,1,'L2',1),(3,3,2,'L1',1),(4,4,2,'L2',1),(5,5,3,'L1',1),(6,6,3,'L2',1),(7,7,4,'L1',1),(8,8,4,'L2',1),(9,9,5,'L3',1),(10,10,5,'L3',1);
/*!40000 ALTER TABLE `technician` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_role`
--

DROP TABLE IF EXISTS `user_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_role` (
  `role_id` tinyint NOT NULL,
  `role_name` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`role_id`),
  UNIQUE KEY `role_name` (`role_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_role`
--

LOCK TABLES `user_role` WRITE;
/*!40000 ALTER TABLE `user_role` DISABLE KEYS */;
INSERT INTO `user_role` VALUES (4,'Administrator'),(1,'End User'),(2,'Helpdesk Agent'),(3,'IT Manager');
/*!40000 ALTER TABLE `user_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_my_incidents`
--

DROP TABLE IF EXISTS `v_my_incidents`;
/*!50001 DROP VIEW IF EXISTS `v_my_incidents`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_my_incidents` AS SELECT 
 1 AS `ticket_no`,
 1 AS `title`,
 1 AS `status_name`,
 1 AS `priority_name`,
 1 AS `created_at`,
 1 AS `resolved_at`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_open_incidents`
--

DROP TABLE IF EXISTS `v_open_incidents`;
/*!50001 DROP VIEW IF EXISTS `v_open_incidents`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_open_incidents` AS SELECT 
 1 AS `incident_id`,
 1 AS `ticket_no`,
 1 AS `title`,
 1 AS `priority_name`,
 1 AS `status_name`,
 1 AS `team_name`,
 1 AS `reporter`,
 1 AS `technician`,
 1 AS `created_at`,
 1 AS `resolution_due`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_sla_breaches`
--

DROP TABLE IF EXISTS `v_sla_breaches`;
/*!50001 DROP VIEW IF EXISTS `v_sla_breaches`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_sla_breaches` AS SELECT 
 1 AS `incident_id`,
 1 AS `ticket_no`,
 1 AS `priority_name`,
 1 AS `status_id`,
 1 AS `resolution_due`,
 1 AS `resolved_at`,
 1 AS `minutes_over_sla`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_technician_workload`
--

DROP TABLE IF EXISTS `v_technician_workload`;
/*!50001 DROP VIEW IF EXISTS `v_technician_workload`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_technician_workload` AS SELECT 
 1 AS `tech_id`,
 1 AS `full_name`,
 1 AS `team_name`,
 1 AS `open_tickets`,
 1 AS `resolved_tickets`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_unresolved_high_priority`
--

DROP TABLE IF EXISTS `v_unresolved_high_priority`;
/*!50001 DROP VIEW IF EXISTS `v_unresolved_high_priority`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_unresolved_high_priority` AS SELECT 
 1 AS `incident_id`,
 1 AS `ticket_no`,
 1 AS `title`,
 1 AS `priority_name`,
 1 AS `status_name`,
 1 AS `created_at`,
 1 AS `age_hours`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `v_my_incidents`
--

/*!50001 DROP VIEW IF EXISTS `v_my_incidents`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY INVOKER */
/*!50001 VIEW `v_my_incidents` AS select `i`.`ticket_no` AS `ticket_no`,`i`.`title` AS `title`,`s`.`status_name` AS `status_name`,`p`.`priority_name` AS `priority_name`,`i`.`created_at` AS `created_at`,`i`.`resolved_at` AS `resolved_at` from (((`incident` `i` join `app_user` `u` on((`u`.`user_id` = `i`.`reporter_id`))) join `incident_status` `s` on((`s`.`status_id` = `i`.`status_id`))) join `priority` `p` on((`p`.`priority_id` = `i`.`priority_id`))) where (substring_index(`u`.`email`,'@',1) = substring_index(user(),'@',1)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_open_incidents`
--

/*!50001 DROP VIEW IF EXISTS `v_open_incidents`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY INVOKER */
/*!50001 VIEW `v_open_incidents` AS select `i`.`incident_id` AS `incident_id`,`i`.`ticket_no` AS `ticket_no`,`i`.`title` AS `title`,`p`.`priority_name` AS `priority_name`,`s`.`status_name` AS `status_name`,`t`.`team_name` AS `team_name`,`u`.`full_name` AS `reporter`,`tu`.`full_name` AS `technician`,`i`.`created_at` AS `created_at`,`st`.`resolution_due` AS `resolution_due` from (((((((`incident` `i` join `priority` `p` on((`p`.`priority_id` = `i`.`priority_id`))) join `incident_status` `s` on((`s`.`status_id` = `i`.`status_id`))) join `support_team` `t` on((`t`.`team_id` = `i`.`team_id`))) join `app_user` `u` on((`u`.`user_id` = `i`.`reporter_id`))) left join `technician` `te` on((`te`.`tech_id` = `i`.`assigned_tech_id`))) left join `app_user` `tu` on((`tu`.`user_id` = `te`.`user_id`))) left join `sla_tracking` `st` on((`st`.`incident_id` = `i`.`incident_id`))) where (`i`.`status_id` in (1,2,3,4)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_sla_breaches`
--

/*!50001 DROP VIEW IF EXISTS `v_sla_breaches`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY INVOKER */
/*!50001 VIEW `v_sla_breaches` AS select `i`.`incident_id` AS `incident_id`,`i`.`ticket_no` AS `ticket_no`,`p`.`priority_name` AS `priority_name`,`i`.`status_id` AS `status_id`,`st`.`resolution_due` AS `resolution_due`,`i`.`resolved_at` AS `resolved_at`,(case when (`i`.`resolved_at` is null) then timestampdiff(MINUTE,`st`.`resolution_due`,now()) else timestampdiff(MINUTE,`st`.`resolution_due`,`i`.`resolved_at`) end) AS `minutes_over_sla` from ((`incident` `i` join `sla_tracking` `st` on((`st`.`incident_id` = `i`.`incident_id`))) join `priority` `p` on((`p`.`priority_id` = `i`.`priority_id`))) where (((`i`.`resolved_at` is null) and (now() > `st`.`resolution_due`)) or (`i`.`resolved_at` > `st`.`resolution_due`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_technician_workload`
--

/*!50001 DROP VIEW IF EXISTS `v_technician_workload`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY INVOKER */
/*!50001 VIEW `v_technician_workload` AS select `te`.`tech_id` AS `tech_id`,`u`.`full_name` AS `full_name`,`t`.`team_name` AS `team_name`,count((case when (`i`.`status_id` in (1,2,3,4)) then 1 end)) AS `open_tickets`,count((case when (`i`.`status_id` in (5,6)) then 1 end)) AS `resolved_tickets` from (((`technician` `te` join `app_user` `u` on((`u`.`user_id` = `te`.`user_id`))) join `support_team` `t` on((`t`.`team_id` = `te`.`team_id`))) left join `incident` `i` on((`i`.`assigned_tech_id` = `te`.`tech_id`))) group by `te`.`tech_id`,`u`.`full_name`,`t`.`team_name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_unresolved_high_priority`
--

/*!50001 DROP VIEW IF EXISTS `v_unresolved_high_priority`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY INVOKER */
/*!50001 VIEW `v_unresolved_high_priority` AS select `i`.`incident_id` AS `incident_id`,`i`.`ticket_no` AS `ticket_no`,`i`.`title` AS `title`,`p`.`priority_name` AS `priority_name`,`s`.`status_name` AS `status_name`,`i`.`created_at` AS `created_at`,timestampdiff(HOUR,`i`.`created_at`,now()) AS `age_hours` from ((`incident` `i` join `priority` `p` on((`p`.`priority_id` = `i`.`priority_id`))) join `incident_status` `s` on((`s`.`status_id` = `i`.`status_id`))) where ((`i`.`priority_id` in (1,2)) and (`i`.`status_id` in (1,2,3,4))) */;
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

-- Dump completed on 2026-11-28 18:18:09
