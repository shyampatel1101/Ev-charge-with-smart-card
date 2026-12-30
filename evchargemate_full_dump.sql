/*M!999999\- enable the sandbox mode */ 

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

/*!40000 DROP DATABASE IF EXISTS `evchargemate`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `evchargemate` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `evchargemate`;
DROP TABLE IF EXISTS `accounts_otp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts_otp` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `code` varchar(6) NOT NULL,
  `purpose` varchar(20) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `expires_at` datetime(6) NOT NULL,
  `is_used` tinyint(1) NOT NULL,
  `attempts` int(10) unsigned NOT NULL CHECK (`attempts` >= 0),
  `user_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `accounts_otp_user_id_7275536e_fk_accounts_user_id` (`user_id`),
  CONSTRAINT `accounts_otp_user_id_7275536e_fk_accounts_user_id` FOREIGN KEY (`user_id`) REFERENCES `accounts_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `accounts_otp` WRITE;
/*!40000 ALTER TABLE `accounts_otp` DISABLE KEYS */;
/*!40000 ALTER TABLE `accounts_otp` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `accounts_ratelimitlog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts_ratelimitlog` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `action` varchar(50) NOT NULL,
  `timestamp` datetime(6) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `accounts_ra_user_id_f14acb_idx` (`user_id`,`action`,`timestamp`),
  CONSTRAINT `accounts_ratelimitlog_user_id_31478fb4_fk_accounts_user_id` FOREIGN KEY (`user_id`) REFERENCES `accounts_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `accounts_ratelimitlog` WRITE;
/*!40000 ALTER TABLE `accounts_ratelimitlog` DISABLE KEYS */;
/*!40000 ALTER TABLE `accounts_ratelimitlog` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `accounts_rfidcard`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts_rfidcard` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `card_number` varchar(19) NOT NULL,
  `card_uid` uuid NOT NULL,
  `status` varchar(10) NOT NULL,
  `issued_at` datetime(6) NOT NULL,
  `failed_attempts` int(10) unsigned NOT NULL CHECK (`failed_attempts` >= 0),
  `locked_at` datetime(6) DEFAULT NULL,
  `lock_reason` varchar(255) NOT NULL,
  `wallet_balance` decimal(10,2) NOT NULL,
  `last_topped_up` datetime(6) DEFAULT NULL,
  `owner_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `card_number` (`card_number`),
  UNIQUE KEY `card_uid` (`card_uid`),
  UNIQUE KEY `owner_id` (`owner_id`),
  CONSTRAINT `accounts_rfidcard_owner_id_6e32c7db_fk_accounts_user_id` FOREIGN KEY (`owner_id`) REFERENCES `accounts_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `accounts_rfidcard` WRITE;
/*!40000 ALTER TABLE `accounts_rfidcard` DISABLE KEYS */;
INSERT INTO `accounts_rfidcard` VALUES
(1,'8252-9234-0370-4462','47b6f003-1e76-44f8-a61e-27fd50d455d0','active','2026-08-29 00:21:33.666609',0,NULL,'',80.00,'2026-08-29 00:21:33.667645',3),
(2,'4479-2500-6811-7745','8c4e3904-fbe3-47f9-862e-b75c66aba4f8','active','2026-08-29 00:21:34.096363',0,NULL,'',25.00,'2026-08-29 00:21:34.097224',4);
/*!40000 ALTER TABLE `accounts_rfidcard` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `accounts_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts_user` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  `role` varchar(20) NOT NULL,
  `phone_number` varchar(15) DEFAULT NULL,
  `is_phone_verified` tinyint(1) NOT NULL,
  `is_email_verified` tinyint(1) NOT NULL,
  `profile_photo` varchar(100) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `failed_login_attempts` int(10) unsigned NOT NULL CHECK (`failed_login_attempts` >= 0),
  `locked_until` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `phone_number` (`phone_number`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `accounts_user` WRITE;
/*!40000 ALTER TABLE `accounts_user` DISABLE KEYS */;
INSERT INTO `accounts_user` VALUES
(1,'pbkdf2_sha256$1500000$fL0oR91eAK2wvJRgjIswAH$mTlt8FZgi+6G9WtFOJis8j65U+kDAbeQ6wIwFLeYOAg=',NULL,1,'admin','','','admin@evchargemate.com.au',1,1,'2026-08-29 00:21:32.393709','super_admin',NULL,0,1,'','2026-08-29 00:21:32.816077',0,NULL),
(2,'pbkdf2_sha256$1500000$Wx5DLGHZOYMIxxbJSn7dvK$ZR197ccbr5wmDR1MnaSXrZt9+j4bI7GbXvQeY5bTBF0=',NULL,0,'owner_demo','Olivia','Nguyen','owner@evchargemate.com.au',0,1,'2026-08-29 00:21:32.818896','station_owner','+61412345678',0,1,'','2026-08-29 00:21:33.238127',0,NULL),
(3,'pbkdf2_sha256$1500000$lYfCNHMiCcIo8XFgQaJ2Kp$wNnnKrIXmJILACyQ0RgbgJwfpj0cL6t7dgHmpS1Qu00=',NULL,0,'ev_demo','Jack','Mitchell','evuser@evchargemate.com.au',0,1,'2026-08-29 00:21:33.240826','ev_user','+61423456789',0,1,'','2026-08-29 00:21:33.662625',0,NULL),
(4,'pbkdf2_sha256$1500000$DXluuoepFFd2J1PFTDmtUc$1FrsJ0V1ZBK3NQjhcMyArV1PB/2HEAu3sJuEOvC1pDE=',NULL,0,'ev_demo2','Chloe','Baker','evuser2@evchargemate.com.au',0,1,'2026-08-29 00:21:33.669301','ev_user','+61434567890',0,1,'','2026-08-29 00:21:34.093308',0,NULL);
/*!40000 ALTER TABLE `accounts_user` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `accounts_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts_user_groups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `accounts_user_groups_user_id_group_id_59c0b32f_uniq` (`user_id`,`group_id`),
  KEY `accounts_user_groups_group_id_bd11a704_fk_auth_group_id` (`group_id`),
  CONSTRAINT `accounts_user_groups_group_id_bd11a704_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `accounts_user_groups_user_id_52b62117_fk_accounts_user_id` FOREIGN KEY (`user_id`) REFERENCES `accounts_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `accounts_user_groups` WRITE;
/*!40000 ALTER TABLE `accounts_user_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `accounts_user_groups` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `accounts_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts_user_user_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `accounts_user_user_permi_user_id_permission_id_2ab516c2_uniq` (`user_id`,`permission_id`),
  KEY `accounts_user_user_p_permission_id_113bb443_fk_auth_perm` (`permission_id`),
  CONSTRAINT `accounts_user_user_p_permission_id_113bb443_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `accounts_user_user_p_user_id_e4f0a161_fk_accounts_` FOREIGN KEY (`user_id`) REFERENCES `accounts_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `accounts_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `accounts_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `accounts_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES
(1,'Can add log entry',1,'add_logentry'),
(2,'Can change log entry',1,'change_logentry'),
(3,'Can delete log entry',1,'delete_logentry'),
(4,'Can view log entry',1,'view_logentry'),
(5,'Can add permission',3,'add_permission'),
(6,'Can change permission',3,'change_permission'),
(7,'Can delete permission',3,'delete_permission'),
(8,'Can view permission',3,'view_permission'),
(9,'Can add group',2,'add_group'),
(10,'Can change group',2,'change_group'),
(11,'Can delete group',2,'delete_group'),
(12,'Can view group',2,'view_group'),
(13,'Can add content type',4,'add_contenttype'),
(14,'Can change content type',4,'change_contenttype'),
(15,'Can delete content type',4,'delete_contenttype'),
(16,'Can view content type',4,'view_contenttype'),
(17,'Can add session',5,'add_session'),
(18,'Can change session',5,'change_session'),
(19,'Can delete session',5,'delete_session'),
(20,'Can view session',5,'view_session'),
(21,'Can add user',9,'add_user'),
(22,'Can change user',9,'change_user'),
(23,'Can delete user',9,'delete_user'),
(24,'Can view user',9,'view_user'),
(25,'Can add otp',6,'add_otp'),
(26,'Can change otp',6,'change_otp'),
(27,'Can delete otp',6,'delete_otp'),
(28,'Can view otp',6,'view_otp'),
(29,'Can add rfid card',8,'add_rfidcard'),
(30,'Can change rfid card',8,'change_rfidcard'),
(31,'Can delete rfid card',8,'delete_rfidcard'),
(32,'Can view rfid card',8,'view_rfidcard'),
(33,'Can add rate limit log',7,'add_ratelimitlog'),
(34,'Can change rate limit log',7,'change_ratelimitlog'),
(35,'Can delete rate limit log',7,'delete_ratelimitlog'),
(36,'Can view rate limit log',7,'view_ratelimitlog'),
(37,'Can add charging station',11,'add_chargingstation'),
(38,'Can change charging station',11,'change_chargingstation'),
(39,'Can delete charging station',11,'delete_chargingstation'),
(40,'Can view charging station',11,'view_chargingstation'),
(41,'Can add charging slot',10,'add_chargingslot'),
(42,'Can change charging slot',10,'change_chargingslot'),
(43,'Can delete charging slot',10,'delete_chargingslot'),
(44,'Can view charging slot',10,'view_chargingslot'),
(45,'Can add booking',12,'add_booking'),
(46,'Can change booking',12,'change_booking'),
(47,'Can delete booking',12,'delete_booking'),
(48,'Can view booking',12,'view_booking'),
(49,'Can add transaction',13,'add_transaction'),
(50,'Can change transaction',13,'change_transaction'),
(51,'Can delete transaction',13,'delete_transaction'),
(52,'Can view transaction',13,'view_transaction'),
(53,'Can add wallet top up',14,'add_wallettopup'),
(54,'Can change wallet top up',14,'change_wallettopup'),
(55,'Can delete wallet top up',14,'delete_wallettopup'),
(56,'Can view wallet top up',14,'view_wallettopup');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `bookings_booking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `bookings_booking` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `start_time` datetime(6) NOT NULL,
  `end_time` datetime(6) NOT NULL,
  `booked_at` datetime(6) NOT NULL,
  `estimated_kwh` decimal(6,2) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `penalty_amount` decimal(10,2) NOT NULL,
  `status` varchar(20) NOT NULL,
  `arrival_confirmed_at` datetime(6) DEFAULT NULL,
  `charging_started_at` datetime(6) DEFAULT NULL,
  `charging_completed_at` datetime(6) DEFAULT NULL,
  `cancelled_at` datetime(6) DEFAULT NULL,
  `cancellation_reason` varchar(255) NOT NULL,
  `slot_id` bigint(20) NOT NULL,
  `station_id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `bookings_booking_station_id_4de720de_fk_stations_` (`station_id`),
  KEY `bookings_booking_user_id_834dfc23_fk_accounts_user_id` (`user_id`),
  KEY `bookings_bo_status_3c2736_idx` (`status`,`start_time`),
  KEY `bookings_bo_slot_id_b05dec_idx` (`slot_id`,`status`),
  CONSTRAINT `bookings_booking_slot_id_53c8e8ac_fk_stations_chargingslot_id` FOREIGN KEY (`slot_id`) REFERENCES `stations_chargingslot` (`id`),
  CONSTRAINT `bookings_booking_station_id_4de720de_fk_stations_` FOREIGN KEY (`station_id`) REFERENCES `stations_chargingstation` (`id`),
  CONSTRAINT `bookings_booking_user_id_834dfc23_fk_accounts_user_id` FOREIGN KEY (`user_id`) REFERENCES `accounts_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `bookings_booking` WRITE;
/*!40000 ALTER TABLE `bookings_booking` DISABLE KEYS */;
INSERT INTO `bookings_booking` VALUES
(1,'2026-08-27 21:21:34.134314','2026-08-27 22:21:34.134314','2026-08-29 00:21:34.136667',25.00,15.50,0.00,'completed','2026-08-27 21:23:34.134314','2026-08-27 21:23:34.134314','2026-08-27 22:21:34.134314',NULL,'',1,1,3),
(2,'2026-08-29 00:01:34.134314','2026-08-29 01:01:34.134314','2026-08-29 00:21:34.140559',30.00,17.40,0.00,'in_progress','2026-08-29 00:04:34.134314','2026-08-29 00:04:34.134314',NULL,NULL,'',5,2,3),
(3,'2026-08-29 02:21:34.134314','2026-08-29 03:21:34.134314','2026-08-29 00:21:34.143836',18.00,8.10,0.00,'confirmed',NULL,NULL,NULL,NULL,'',11,3,3),
(4,'2026-08-29 03:21:34.134314','2026-08-29 04:51:34.134314','2026-08-29 00:21:34.147054',22.00,9.90,0.00,'confirmed',NULL,NULL,NULL,NULL,'',12,3,4),
(5,'2026-08-29 05:21:34.134314','2026-08-29 06:21:34.134314','2026-08-29 00:21:34.150142',12.00,8.00,0.00,'cancelled',NULL,NULL,NULL,'2026-08-28 23:21:34.134314','Cancelled by user.',23,5,4),
(6,'2026-08-28 20:21:34.134314','2026-08-28 21:21:34.134314','2026-08-29 00:21:34.152601',15.00,9.00,0.90,'no_show',NULL,NULL,NULL,'2026-08-28 20:26:34.134314','No-show: did not arrive within 5 min grace period.',25,6,3);
/*!40000 ALTER TABLE `bookings_booking` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) unsigned NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_accounts_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_accounts_user_id` FOREIGN KEY (`user_id`) REFERENCES `accounts_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES
(6,'accounts','otp'),
(7,'accounts','ratelimitlog'),
(8,'accounts','rfidcard'),
(9,'accounts','user'),
(1,'admin','logentry'),
(2,'auth','group'),
(3,'auth','permission'),
(12,'bookings','booking'),
(4,'contenttypes','contenttype'),
(13,'payments','transaction'),
(14,'payments','wallettopup'),
(5,'sessions','session'),
(10,'stations','chargingslot'),
(11,'stations','chargingstation');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES
(1,'contenttypes','0001_initial','2026-08-29 00:21:25.046710'),
(2,'contenttypes','0002_remove_content_type_name','2026-08-29 00:21:25.058295'),
(3,'auth','0001_initial','2026-08-29 00:21:25.099087'),
(4,'auth','0002_alter_permission_name_max_length','2026-08-29 00:21:25.109584'),
(5,'auth','0003_alter_user_email_max_length','2026-08-29 00:21:25.114913'),
(6,'auth','0004_alter_user_username_opts','2026-08-29 00:21:25.120337'),
(7,'auth','0005_alter_user_last_login_null','2026-08-29 00:21:25.126859'),
(8,'auth','0006_require_contenttypes_0002','2026-08-29 00:21:25.127929'),
(9,'auth','0007_alter_validators_add_error_messages','2026-08-29 00:21:25.132019'),
(10,'auth','0008_alter_user_username_max_length','2026-08-29 00:21:25.135949'),
(11,'auth','0009_alter_user_last_name_max_length','2026-08-29 00:21:25.139733'),
(12,'auth','0010_alter_group_name_max_length','2026-08-29 00:21:25.145926'),
(13,'auth','0011_update_proxy_permissions','2026-08-29 00:21:25.150670'),
(14,'auth','0012_alter_user_first_name_max_length','2026-08-29 00:21:25.155348'),
(15,'accounts','0001_initial','2026-08-29 00:21:25.246257'),
(16,'admin','0001_initial','2026-08-29 00:21:25.267618'),
(17,'admin','0002_logentry_remove_auto_add','2026-08-29 00:21:25.274577'),
(18,'admin','0003_logentry_add_action_flag_choices','2026-08-29 00:21:25.282238'),
(19,'stations','0001_initial','2026-08-29 00:21:25.318672'),
(20,'bookings','0001_initial','2026-08-29 00:21:25.354610'),
(21,'payments','0001_initial','2026-08-29 00:21:25.391907'),
(22,'sessions','0001_initial','2026-08-29 00:21:25.398244');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `payments_transaction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments_transaction` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `amount` decimal(10,2) NOT NULL,
  `method` varchar(15) NOT NULL,
  `status` varchar(10) NOT NULL,
  `session_token` uuid NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `completed_at` datetime(6) DEFAULT NULL,
  `booking_id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `session_token` (`session_token`),
  UNIQUE KEY `booking_id` (`booking_id`),
  KEY `payments_transaction_user_id_ca456f41_fk_accounts_user_id` (`user_id`),
  CONSTRAINT `payments_transaction_booking_id_7f5ff443_fk_bookings_booking_id` FOREIGN KEY (`booking_id`) REFERENCES `bookings_booking` (`id`),
  CONSTRAINT `payments_transaction_user_id_ca456f41_fk_accounts_user_id` FOREIGN KEY (`user_id`) REFERENCES `accounts_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `payments_transaction` WRITE;
/*!40000 ALTER TABLE `payments_transaction` DISABLE KEYS */;
INSERT INTO `payments_transaction` VALUES
(1,15.50,'rfid_wallet','success','0c063d56-0429-4578-bee0-8e78b6cc2107','2026-08-29 00:21:34.137693','2026-08-27 21:23:34.134314',1,3),
(2,17.40,'rfid_wallet','success','5a3658d0-dbb8-4088-baf4-1ed2c24dbf6c','2026-08-29 00:21:34.141499','2026-08-29 00:04:34.134314',2,3),
(3,8.10,'rfid_wallet','success','1ba71c9c-89a7-46f4-aa3a-a92a00e1668a','2026-08-29 00:21:34.144811','2026-08-29 00:21:34.134314',3,3),
(4,9.90,'rfid_wallet','success','121a5463-d8e0-4a9f-bf94-76bfab6f22aa','2026-08-29 00:21:34.147899','2026-08-29 00:21:34.134314',4,4);
/*!40000 ALTER TABLE `payments_transaction` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `payments_wallettopup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments_wallettopup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `amount` decimal(10,2) NOT NULL,
  `method` varchar(20) NOT NULL,
  `note` varchar(255) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `card_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `payments_wallettopup_card_id_8cf06fc0_fk_accounts_rfidcard_id` (`card_id`),
  CONSTRAINT `payments_wallettopup_card_id_8cf06fc0_fk_accounts_rfidcard_id` FOREIGN KEY (`card_id`) REFERENCES `accounts_rfidcard` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `payments_wallettopup` WRITE;
/*!40000 ALTER TABLE `payments_wallettopup` DISABLE KEYS */;
/*!40000 ALTER TABLE `payments_wallettopup` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `stations_chargingslot`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `stations_chargingslot` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `slot_number` int(10) unsigned NOT NULL CHECK (`slot_number` >= 0),
  `connector_type` varchar(50) NOT NULL,
  `power_kw` decimal(6,2) NOT NULL,
  `is_operational` tinyint(1) NOT NULL,
  `station_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `stations_chargingslot_station_id_slot_number_484f3db6_uniq` (`station_id`,`slot_number`),
  CONSTRAINT `stations_chargingslo_station_id_22057690_fk_stations_` FOREIGN KEY (`station_id`) REFERENCES `stations_chargingstation` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `stations_chargingslot` WRITE;
/*!40000 ALTER TABLE `stations_chargingslot` DISABLE KEYS */;
INSERT INTO `stations_chargingslot` VALUES
(1,1,'',7.40,1,1),
(2,2,'',7.40,1,1),
(3,3,'',7.40,1,1),
(4,4,'',7.40,1,1),
(5,1,'',7.40,1,2),
(6,2,'',7.40,1,2),
(7,3,'',7.40,1,2),
(8,4,'',7.40,1,2),
(9,5,'',7.40,1,2),
(10,6,'',7.40,1,2),
(11,1,'',7.40,1,3),
(12,2,'',7.40,1,3),
(13,3,'',7.40,1,3),
(14,4,'',7.40,1,3),
(15,5,'',7.40,1,3),
(16,6,'',7.40,1,3),
(17,7,'',7.40,1,3),
(18,8,'',7.40,1,3),
(19,1,'',7.40,1,4),
(20,2,'',7.40,1,4),
(21,3,'',7.40,1,4),
(22,4,'',7.40,1,4),
(23,1,'',7.40,1,5),
(24,2,'',7.40,1,5),
(25,1,'',7.40,1,6),
(26,2,'',7.40,1,6),
(27,3,'',7.40,1,6);
/*!40000 ALTER TABLE `stations_chargingslot` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `stations_chargingstation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `stations_chargingstation` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `address` varchar(300) NOT NULL,
  `city` varchar(100) NOT NULL,
  `state` varchar(100) NOT NULL,
  `postal_code` varchar(20) NOT NULL,
  `country` varchar(100) NOT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `formatted_address` varchar(300) NOT NULL,
  `google_place_id` varchar(255) NOT NULL,
  `connector_type` varchar(50) NOT NULL,
  `total_slots` int(10) unsigned NOT NULL CHECK (`total_slots` >= 0),
  `price_per_kwh` decimal(8,2) NOT NULL,
  `price_per_hour` decimal(8,2) DEFAULT NULL,
  `status` varchar(10) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `amenities` varchar(300) NOT NULL,
  `operating_hours` varchar(100) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `owner_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `stations_chargingstation_owner_id_08c1b5a6_fk_accounts_user_id` (`owner_id`),
  CONSTRAINT `stations_chargingstation_owner_id_08c1b5a6_fk_accounts_user_id` FOREIGN KEY (`owner_id`) REFERENCES `accounts_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `stations_chargingstation` WRITE;
/*!40000 ALTER TABLE `stations_chargingstation` DISABLE KEYS */;
INSERT INTO `stations_chargingstation` VALUES
(1,'Circular Quay EV Hub','2 Alfred Street','Sydney','NSW','2000','Australia',-33.8610000,151.2103000,'2 Alfred Street, Sydney, NSW 2000, Australia','','Type 2 (AC) / CCS2 (DC)',4,0.62,NULL,'approved',1,'Cafe, WiFi, Harbour View, Restroom','24/7','2026-08-29 00:21:34.099727','2026-08-29 00:21:34.100517',2),
(2,'Bondi Junction Charging Station','500 Oxford Street','Bondi Junction','NSW','2022','Australia',-33.8915000,151.2478000,'500 Oxford Street, Bondi Junction, NSW 2022, Australia','','CCS2 (DC Fast)',6,0.58,NULL,'approved',1,'Shopping Centre, Restroom, Cafe','6:00 AM - 11:00 PM','2026-08-29 00:21:34.105121','2026-08-29 00:21:34.105758',2),
(3,'Parramatta Westfield Chargers','159-175 Church Street','Parramatta','NSW','2150','Australia',-33.8151000,151.0011000,'159-175 Church Street, Parramatta, NSW 2150, Australia','','Type 2 (AC) / CCS2 (DC)',8,0.45,NULL,'approved',1,'Shopping Centre, Food Court, Restroom, WiFi','24/7','2026-08-29 00:21:34.110785','2026-08-29 00:21:34.111567',2),
(4,'Chatswood Chase Fast Charge','345 Victoria Avenue','Chatswood','NSW','2067','Australia',-33.7969000,151.1830000,'345 Victoria Avenue, Chatswood, NSW 2067, Australia','','CCS2 (DC Fast)',4,0.65,NULL,'approved',1,'Shopping Centre, Cafe, Restroom','7:00 AM - 10:00 PM','2026-08-29 00:21:34.118168','2026-08-29 00:21:34.118864',2),
(5,'Newtown King Street EV Point','280 King Street','Newtown','NSW','2042','Australia',-33.8977000,151.1794000,'280 King Street, Newtown, NSW 2042, Australia','','Type 2 (AC)',2,0.48,8.00,'approved',1,'Cafe, Street Parking','24/7','2026-08-29 00:21:34.122539','2026-08-29 00:21:34.123140',2),
(6,'Manly Beachside Charging Hub','55 North Steyne','Manly','NSW','2095','Australia',-33.7969000,151.2879000,'55 North Steyne, Manly, NSW 2095, Australia','','Type 2 (AC) / CCS2 (DC)',3,0.60,NULL,'approved',1,'Beach Access, Cafe, Restroom','6:00 AM - 9:00 PM','2026-08-29 00:21:34.125860','2026-08-29 00:21:34.126457',2);
/*!40000 ALTER TABLE `stations_chargingstation` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

