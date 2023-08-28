-- MariaDB dump 10.19  Distrib 10.9.4-MariaDB, for Linux (x86_64)
--
-- Host: localhost    Database: idp_waf_beta
-- ------------------------------------------------------
-- Server version	5.7.38-log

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

--
-- Table structure for table `sys_log_access`
--

CREATE DATABASE IF NOT EXISTS `idp_waf_local`;

USE `idp_waf_local`;

DROP TABLE IF EXISTS `sys_log_access`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_log_access` (
  `log_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `access_timestamp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `app_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `client_ip_address` varchar(100) DEFAULT NULL,
  `app_username` varchar(100) DEFAULT NULL,
  `app_access_type` varchar(100) DEFAULT NULL,
  `app_module_path` varchar(100) DEFAULT NULL,
  `app_module` varchar(100) DEFAULT NULL,
  `app_action` varchar(100) DEFAULT NULL,
  `request_message` mediumtext,
  `response_status` varchar(100) DEFAULT NULL,
  `response_message` mediumtext,
  PRIMARY KEY (`log_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3322 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `sys_tref_access_type`
--

DROP TABLE IF EXISTS `sys_tref_access_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_tref_access_type` (
  `access_type_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK -  (Module) Access ENGINE ID (Auto Increment)',
  `access_type_guid` varchar(50) NOT NULL COMMENT 'Access ENGINE GUID',
  `access_type_app_id` int(11) NOT NULL COMMENT 'FK - App. ID (REF=sys_tmst_application.app_id)',
  `access_type_code` varchar(20) NOT NULL COMMENT 'Access ENGINE Code',
  `access_type_name` varchar(100) NOT NULL COMMENT 'Access ENGINE Name',
  `access_type_description` varchar(500) DEFAULT NULL COMMENT 'Access ENGINE Description',
  `access_type_is_active` int(11) NOT NULL DEFAULT '1' COMMENT 'Access ENGINE Active Status  ( 1=Active, 0=NonActive )',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestamp',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Audit Log ID',
  PRIMARY KEY (`access_type_id`),
  UNIQUE KEY `access_type_app_id_access_type_code` (`access_type_app_id`,`access_type_code`),
  UNIQUE KEY `access_type_guid` (`access_type_guid`),
  KEY `FK_sys_tref_access_type_2app` (`access_type_app_id`),
  CONSTRAINT `FK_sys_tref_access_type_2app` FOREIGN KEY (`access_type_app_id`) REFERENCES `sys_tmst_application` (`app_id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Ref. Table - Access Type';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tref_access_type_bi` BEFORE INSERT ON `sys_tref_access_type` FOR EACH ROW BEGIN
	
	IF (new.access_type_guid IS NULL) or (length(new.access_type_guid)=0) THEN
		SET new.access_type_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
		SET new.sys_entry_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
			SET new.sys_delete_date = CURRENT_TIMESTAMP();
		END IF;
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tref_access_type_bu` BEFORE UPDATE ON `sys_tref_access_type` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `sys_zlog_ttrx_ci3_sessions`
--

DROP TABLE IF EXISTS `sys_zlog_ttrx_ci3_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_zlog_ttrx_ci3_sessions` (
  `log_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `id` varchar(40) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `timestamp` int(10) unsigned NOT NULL DEFAULT '0',
  `data` blob NOT NULL,
  `first_access` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `app_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`log_id`)
) ENGINE=InnoDB AUTO_INCREMENT=98553 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `sys_log_users`
--

DROP TABLE IF EXISTS `sys_log_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_log_users` (
  `id_log` bigint(20) NOT NULL AUTO_INCREMENT,
  `access_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `sso_username` varchar(100) DEFAULT NULL,
  `client_uuid` varchar(50) DEFAULT NULL,
  `client_url` varchar(100) DEFAULT NULL,
  `owner_uuid` varchar(50) DEFAULT NULL,
  `owner_name` varchar(100) DEFAULT NULL,
  `product_uuid` varchar(50) DEFAULT NULL,
  `product_name` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_log`)
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `sys_log_change_password`
--

DROP TABLE IF EXISTS `sys_log_change_password`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_log_change_password` (
  `id_log` int(12) NOT NULL AUTO_INCREMENT,
  `sso_username` varchar(100) CHARACTER SET utf8 DEFAULT NULL,
  `new_password` varchar(100) CHARACTER SET utf8 DEFAULT NULL,
  `created_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `change_status` varchar(100) DEFAULT NULL,
  `modul_type` varchar(100) DEFAULT NULL,
  `admin_username` varchar(100) CHARACTER SET utf8 DEFAULT NULL,
  `message` mediumtext,
  PRIMARY KEY (`id_log`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `sys_tmst_role_menu`
--

DROP TABLE IF EXISTS `sys_tmst_role_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_tmst_role_menu` (
  `role_id` int(11) NOT NULL COMMENT 'PK-C1-FK-Role ID (REF=sys_tmst_role.role_id)',
  `menu_id` int(11) NOT NULL COMMENT 'PK-C2-FK-Menu ID (REF=sys_tmst_menu.menu_id)',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestamp',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simpe Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Audit Log ID',
  PRIMARY KEY (`role_id`,`menu_id`),
  KEY `FK_sys_tmst_role_menu_2menu` (`menu_id`),
  CONSTRAINT `FK_sys_tmst_role_menu_sys_tmst_menu` FOREIGN KEY (`menu_id`) REFERENCES `sys_tmst_menu` (`menu_id`),
  CONSTRAINT `FK_sys_tmst_role_menu_sys_tmst_role` FOREIGN KEY (`role_id`) REFERENCES `sys_tmst_role` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Master Table - Role''s Menus';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_role_menu_bi` BEFORE INSERT ON `sys_tmst_role_menu` FOR EACH ROW BEGIN
	
	IF (new.sys_entry_user is null) OR (length(new.sys_entry_user)=0) THEN 
		SET new.sys_entry_user = USER();
		SET new.sys_entry_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_update_user is NULL) OR (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_role_menu_bu` BEFORE UPDATE ON `sys_tmst_role_menu` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `sys_tmst_sp`
--

DROP TABLE IF EXISTS `sys_tmst_sp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_tmst_sp` (
  `sp_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK - User ID (Auto Increment)',
  `sp_guid` varchar(50) NOT NULL COMMENT 'User GUID',
  `sp_name` varchar(500) DEFAULT NULL,
  `sp_key` varchar(500) DEFAULT NULL,
  `sp_url_acs` varchar(500) DEFAULT NULL,
  `sp_url_logout` varchar(500) DEFAULT NULL,
  `sp_is_active` tinyint(1) DEFAULT NULL,
  `sys_entry_user` varchar(50) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestamp',
  `sys_update_user` varchar(50) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is Data Deleted',
  `sys_delete_user` varchar(50) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Audit Log ID',
  PRIMARY KEY (`sp_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Master Table - Users';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_sp_bi` BEFORE INSERT ON `sys_tmst_sp` FOR EACH ROW BEGIN
	
	IF (new.sp_guid IS NULL) or (length(new.sp_guid)=0) THEN
		SET new.sp_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
		SET new.sys_entry_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
			SET new.sys_delete_date = CURRENT_TIMESTAMP();
		END IF;
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_sp_bu` BEFORE UPDATE ON `sys_tmst_sp` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `sys_tmst_group_department`
--

DROP TABLE IF EXISTS `sys_tmst_group_department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_tmst_group_department` (
  `group_id` int(11) NOT NULL COMMENT 'PK-C1-FK-Group ID (REF=sys_tmst_group.group_id)',
  `department_id` int(11) NOT NULL COMMENT 'PK-C2-FK-Department ID (REF=sys_tmst_department.department_id)',
  `groupdep_is_active` int(11) NOT NULL DEFAULT '1' COMMENT 'Group Department Active Status  ( 1=Active,0=InActive )',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestamp',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT NULL COMMENT '[Simple Audit] Is Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Audit Log ID',
  PRIMARY KEY (`group_id`,`department_id`),
  KEY `FK_sys_tmst_group_department_2dept` (`department_id`),
  CONSTRAINT `FK_sys_tmst_group_department_2dept` FOREIGN KEY (`department_id`) REFERENCES `sys_tmst_department` (`department_id`) ON UPDATE CASCADE,
  CONSTRAINT `FK_sys_tmst_group_department_2group` FOREIGN KEY (`group_id`) REFERENCES `sys_tmst_group` (`group_id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Master Table - Group''s Department (Group has department)';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_group_department_bi` BEFORE INSERT ON `sys_tmst_group_department` FOR EACH ROW BEGIN
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
		SET new.sys_entry_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
			SET new.sys_delete_date = CURRENT_TIMESTAMP();
		END IF;
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_group_department_bu` BEFORE UPDATE ON `sys_tmst_group_department` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `simple_saml_kvstore`
--

DROP TABLE IF EXISTS `simple_saml_kvstore`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `simple_saml_kvstore` (
  `_type` varchar(30) NOT NULL,
  `_key` varchar(50) NOT NULL,
  `_value` text NOT NULL,
  `_expire` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`_key`,`_type`),
  KEY `simple_saml_kvstore_expire` (`_expire`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `simple_saml_tableversion`
--

DROP TABLE IF EXISTS `simple_saml_tableversion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `simple_saml_tableversion` (
  `_name` varchar(30) NOT NULL,
  `_version` int(11) NOT NULL,
  UNIQUE KEY `_name` (`_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `sys_zlog_ttrx_ci_sessions`
--

DROP TABLE IF EXISTS `sys_zlog_ttrx_ci_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_zlog_ttrx_ci_sessions` (
  `log_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'PK - Log ID',
  `session_id` varchar(100) NOT NULL DEFAULT '0' COMMENT 'Session ID',
  `ip_address` varchar(50) NOT NULL DEFAULT '0' COMMENT 'User IP Address',
  `user_agent` varchar(500) NOT NULL COMMENT 'User Agent',
  `last_activity` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'Uset Last Activity (Unix Timestamp)',
  `user_data` mediumtext NOT NULL COMMENT 'User Session Data',
  `first_access` timestamp NULL DEFAULT NULL COMMENT 'First Time Access',
  `app_id` int(10) DEFAULT NULL COMMENT 'Application ID',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simpe Audit] Last Modified',
  PRIMARY KEY (`log_id`)
) ENGINE=MyISAM AUTO_INCREMENT=84718 DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='Log. Table - CI Sessions Log';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `sys_tmst_module_action`
--

DROP TABLE IF EXISTS `sys_tmst_module_action`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_tmst_module_action` (
  `modact_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK - Module Action ID (Auto Increment)',
  `modact_guid` varchar(50) NOT NULL COMMENT 'Module Action GUID',
  `modact_module_id` int(11) NOT NULL COMMENT 'FK - Module ID ( REF=sys_tmst_module.module_id)',
  `modact_code` varchar(50) NOT NULL COMMENT 'Module Action Code',
  `modact_name` varchar(255) NOT NULL COMMENT 'Module Action Name',
  `modact_version` varchar(20) NOT NULL COMMENT 'Module Action Version',
  `modact_description` varchar(500) DEFAULT NULL COMMENT 'Module Action Description',
  `modact_action_type_id` int(11) NOT NULL COMMENT 'FK - Module Action ENGINE ID ( REF=sys_tref_action_type.action_type_id)',
  `modact_is_active` int(11) NOT NULL DEFAULT '1' COMMENT 'Module Action Active Status ( 1=Active, 0=InActive f)',
  `modact_privilege_id` int(11) NOT NULL DEFAULT '1' COMMENT 'FK - Module Action Priviledge ID ( REF=sys_tref_privilege.privilege_id )',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestamp',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Log Audit ID',
  PRIMARY KEY (`modact_id`),
  UNIQUE KEY `uk_sys_tmst_module_action_1` (`modact_module_id`,`modact_code`),
  UNIQUE KEY `modact_guid` (`modact_guid`),
  KEY `FK_sys_tmst_module_action_2action_type` (`modact_action_type_id`),
  KEY `FK_sys_tmst_module_action_2privilege_type` (`modact_privilege_id`),
  CONSTRAINT `FK_sys_tmst_module_action_2action_type` FOREIGN KEY (`modact_action_type_id`) REFERENCES `sys_tref_action_type` (`action_type_id`) ON UPDATE CASCADE,
  CONSTRAINT `FK_sys_tmst_module_action_2module` FOREIGN KEY (`modact_module_id`) REFERENCES `sys_tmst_module` (`module_id`) ON UPDATE CASCADE,
  CONSTRAINT `FK_sys_tmst_module_action_2privilege_type` FOREIGN KEY (`modact_privilege_id`) REFERENCES `sys_tref_privilege_type` (`privilege_id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=569 DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Master Table - Application Module Action (Module Functionality)';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_module_action_bi` BEFORE INSERT ON `sys_tmst_module_action` FOR EACH ROW BEGIN
	IF (new.modact_guid is null) OR (length(new.modact_guid)=0) THEN 
		SET new.modact_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user is null) OR (length(new.sys_entry_user)=0) THEN 
		SET new.sys_entry_user = USER();
		SET new.sys_entry_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_update_user is NULL) OR (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
			SET new.sys_delete_date = CURRENT_TIMESTAMP();
		END IF;
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_module_action_bu` BEFORE UPDATE ON `sys_tmst_module_action` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `sys_tref_documentation`
--

DROP TABLE IF EXISTS `sys_tref_documentation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_tref_documentation` (
  `docs_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK - Mail Template ID (Auto Increment)',
  `docs_guid` varchar(50) NOT NULL COMMENT 'Menu ENGINE GUID',
  `docs_parent_id` int(11) NOT NULL DEFAULT '0',
  `docs_order` int(4) DEFAULT NULL,
  `docs_url` varchar(50) DEFAULT NULL,
  `docs_title` varchar(300) NOT NULL COMMENT 'FK - App. ID (REF=tmst_application.app_id)',
  `docs_content` text NOT NULL COMMENT 'Menu ENGINE Code',
  `docs_is_active` tinyint(1) DEFAULT '1',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestamp',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simpe Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Id Log Audit',
  PRIMARY KEY (`docs_id`)
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Ref. Table - Menu Type';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tref_documenation_bi` BEFORE INSERT ON `sys_tref_documentation` FOR EACH ROW BEGIN
	
	IF (new.docs_guid IS NULL) OR (LENGTH(new.docs_guid)=0) THEN
		SET new.docs_guid = UUID();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) OR (LENGTH(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
		SET new.sys_entry_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_update_user IS NULL) OR (LENGTH(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user IS NULL) OR (LENGTH(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
			SET new.sys_delete_date = CURRENT_TIMESTAMP();
		END IF;
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tref_documenation_bu` BEFORE UPDATE ON `sys_tref_documentation` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `sys_tmst_user_department`
--

DROP TABLE IF EXISTS `sys_tmst_user_department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_tmst_user_department` (
  `user_id` int(11) NOT NULL COMMENT 'PK-C1-FK-User ID (REF=sys_tmst_user.user_id)',
  `department_id` int(11) NOT NULL COMMENT 'PK-C2-FK-Department ID (REF=sys_tmst_department.departement_id)',
  `userdep_is_active` int(11) NOT NULL DEFAULT '1' COMMENT 'User Department Active Status ( 1=Active, 0=InActive )',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestamp',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Audit Log ID',
  PRIMARY KEY (`user_id`,`department_id`),
  KEY `FK_sys_tmst_user_department_2dept` (`department_id`),
  CONSTRAINT `FK_sys_tmst_user_department_2dept` FOREIGN KEY (`department_id`) REFERENCES `sys_tmst_department` (`department_id`) ON UPDATE CASCADE,
  CONSTRAINT `FK_sys_tmst_user_department_2user` FOREIGN KEY (`user_id`) REFERENCES `sys_tmst_user` (`user_id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Master Table - User''s Department (User hasDepartment)';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_user_department_bi` BEFORE INSERT ON `sys_tmst_user_department` FOR EACH ROW BEGIN
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
		SET new.sys_entry_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
			SET new.sys_delete_date = CURRENT_TIMESTAMP();
		END IF;
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_user_department_bu` BEFORE UPDATE ON `sys_tmst_user_department` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `sys_tmst_module`
--

DROP TABLE IF EXISTS `sys_tmst_module`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_tmst_module` (
  `module_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK - Module ID (Auto Increment)',
  `module_guid` varchar(50) NOT NULL COMMENT 'Module GUID',
  `module_code` varchar(50) NOT NULL COMMENT 'Module Code',
  `module_app_id` int(11) NOT NULL COMMENT 'FK - App. ID ( REF=sys_tmst_application.app_id)',
  `module_name` varchar(255) NOT NULL COMMENT 'Module Name',
  `module_version` varchar(20) NOT NULL COMMENT 'Module Version',
  `module_description` varchar(500) DEFAULT NULL COMMENT 'Module Description',
  `module_is_active` int(11) NOT NULL DEFAULT '1' COMMENT 'Module Active Status ( 1=Active, 0=InActive ) ',
  `module_access_type_id` int(11) NOT NULL COMMENT 'FK - Module Access ENGINE ID ( REF=sys_tref_access_type.access_type_id)',
  `module_parent_id` int(11) NOT NULL DEFAULT '0' COMMENT 'Module Parent ID',
  `module_is_core` int(11) NOT NULL DEFAULT '0' COMMENT 'Module Is Core ( should not be deleted ) - ( 1=Core, 0=NonCore )',
  `module_path` varchar(200) DEFAULT NULL COMMENT 'Module Path',
  `module_privilege_id` int(11) NOT NULL DEFAULT '1' COMMENT 'FK - Module Priviledge ID ( REF=sys_tref_privilege.privilege_id )',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestamp',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Audit Log ID',
  PRIMARY KEY (`module_id`),
  UNIQUE KEY `module_guid` (`module_guid`),
  UNIQUE KEY `module_code_module_app_id` (`module_code`,`module_app_id`),
  KEY `FK_sys_tmst_module_2app` (`module_app_id`),
  KEY `FK_sys_tmst_module_2access_type` (`module_access_type_id`),
  KEY `FK_sys_tmst_module_2privilege_type` (`module_privilege_id`),
  CONSTRAINT `FK_sys_tmst_module_2access_type` FOREIGN KEY (`module_access_type_id`) REFERENCES `sys_tref_access_type` (`access_type_id`) ON UPDATE CASCADE,
  CONSTRAINT `FK_sys_tmst_module_2app` FOREIGN KEY (`module_app_id`) REFERENCES `sys_tmst_application` (`app_id`) ON UPDATE CASCADE,
  CONSTRAINT `FK_sys_tmst_module_2privilege_type` FOREIGN KEY (`module_privilege_id`) REFERENCES `sys_tref_privilege_type` (`privilege_id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=94 DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Master Table - Application Modules';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_module_bi` BEFORE INSERT ON `sys_tmst_module` FOR EACH ROW BEGIN
	IF (new.module_guid is null) OR (length(new.module_guid)=0) THEN 
		SET new.module_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user is null) OR (length(new.sys_entry_user)=0) THEN 
		SET new.sys_entry_user = USER();
		SET new.sys_entry_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_update_user is NULL) OR (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
			SET new.sys_delete_date = CURRENT_TIMESTAMP();
		END IF;
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_module_bu` BEFORE UPDATE ON `sys_tmst_module` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `sys_tref_menu_type`
--

DROP TABLE IF EXISTS `sys_tref_menu_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_tref_menu_type` (
  `menu_type_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK - Menu Tipe ID (Auto Increment)',
  `menu_type_guid` varchar(50) NOT NULL COMMENT 'Menu ENGINE GUID',
  `menu_type_app_id` int(11) NOT NULL COMMENT 'FK - App. ID (REF=tmst_application.app_id)',
  `menu_type_code` varchar(20) NOT NULL COMMENT 'Menu ENGINE Code',
  `menu_type_name` varchar(100) NOT NULL COMMENT 'Menu ENGINE Name',
  `menu_type_description` varchar(500) DEFAULT NULL COMMENT 'Menu ENGINE Description',
  `menu_type_is_active` int(11) NOT NULL DEFAULT '1' COMMENT 'Menu ENGINE Active Status (1=Active, 0=InActive )',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestamp',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simpe Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Id Log Audit',
  PRIMARY KEY (`menu_type_id`),
  UNIQUE KEY `menu_type_app_id_menu_type_code` (`menu_type_app_id`,`menu_type_code`),
  UNIQUE KEY `menu_type_guid` (`menu_type_guid`),
  KEY `FK_sys_tref_menu_type_2app` (`menu_type_app_id`),
  CONSTRAINT `FK_sys_tref_menu_type_2app` FOREIGN KEY (`menu_type_app_id`) REFERENCES `sys_tmst_application` (`app_id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Ref. Table - Menu Type';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tref_menu_type_bi` BEFORE INSERT ON `sys_tref_menu_type` FOR EACH ROW BEGIN
	
	IF (new.menu_type_guid IS NULL) or (length(new.menu_type_guid)=0) THEN
		SET new.menu_type_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
		SET new.sys_entry_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
			SET new.sys_delete_date = CURRENT_TIMESTAMP();
		END IF;
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tref_menu_type_bu` BEFORE UPDATE ON `sys_tref_menu_type` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `sys_tref_action_type`
--

DROP TABLE IF EXISTS `sys_tref_action_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_tref_action_type` (
  `action_type_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK - (Module Action)  ENGINE ID (Auto Increment)',
  `action_type_guid` varchar(50) NOT NULL COMMENT 'Action ENGINE GUID',
  `action_type_app_id` int(11) NOT NULL COMMENT 'FK - App. ID (REF=sys_tmst_application.app_id)',
  `action_type_code` varchar(20) NOT NULL COMMENT 'Action ENGINE Code',
  `action_type_name` varchar(100) NOT NULL COMMENT 'Action ENGINE Name',
  `action_type_description` varchar(500) DEFAULT NULL COMMENT 'Action ENGINE Description',
  `action_type_is_active` int(11) NOT NULL DEFAULT '1' COMMENT 'Action ENGINE Active Status ( 1=Active, 0=InActive )',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestamp',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Audit Log ID',
  PRIMARY KEY (`action_type_id`),
  UNIQUE KEY `action_type_app_id_action_type_code` (`action_type_app_id`,`action_type_code`),
  UNIQUE KEY `action_type_guid` (`action_type_guid`),
  KEY `FK_sys_tref_action_type_2app` (`action_type_app_id`),
  CONSTRAINT `FK_sys_tref_action_type_2app` FOREIGN KEY (`action_type_app_id`) REFERENCES `sys_tmst_application` (`app_id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Ref. Table - (Modul) Action Type ';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tref_action_type_bi` BEFORE INSERT ON `sys_tref_action_type` FOR EACH ROW BEGIN
	
	IF (new.action_type_guid IS NULL) or (length(new.action_type_guid)=0) THEN
		SET new.action_type_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
		SET new.sys_entry_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
			SET new.sys_delete_date = CURRENT_TIMESTAMP();
		END IF;
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tref_action_type_bu` BEFORE UPDATE ON `sys_tref_action_type` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `sys_tref_menu_position`
--

DROP TABLE IF EXISTS `sys_tref_menu_position`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_tref_menu_position` (
  `menu_position_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK - Menu Position ID (Auto Increment)',
  `menu_position_guid` varchar(50) NOT NULL COMMENT 'Menu Position GUID',
  `menu_position_app_id` int(11) NOT NULL COMMENT 'FK - App. ID (REF=sys_tmst_application.app_id)',
  `menu_position_code` varchar(50) NOT NULL COMMENT 'Menu Position Code',
  `menu_position_name` varchar(100) NOT NULL COMMENT 'Menu Position Name',
  `menu_position_description` varchar(500) DEFAULT NULL COMMENT 'Menu Position Description',
  `menu_position_is_active` int(11) NOT NULL DEFAULT '1' COMMENT 'Menu Position Active Status ( 1=Active, 0=InActive )',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestamp',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Audit Log ID',
  PRIMARY KEY (`menu_position_id`),
  UNIQUE KEY `menu_position_guid` (`menu_position_guid`),
  UNIQUE KEY `menu_position_app_id_menu_position_code` (`menu_position_app_id`,`menu_position_code`),
  KEY `FK_sys_tref_menu_position_2app` (`menu_position_app_id`),
  CONSTRAINT `FK_sys_tref_menu_position_2app` FOREIGN KEY (`menu_position_app_id`) REFERENCES `sys_tmst_application` (`app_id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Ref. Table - Menu Position';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tref_menu_position_bi` BEFORE INSERT ON `sys_tref_menu_position` FOR EACH ROW BEGIN
	
	IF (new.menu_position_guid IS NULL) or (length(new.menu_position_guid)=0) THEN
		SET new.menu_position_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
		SET new.sys_entry_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
			SET new.sys_delete_date = CURRENT_TIMESTAMP();
		END IF;
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tref_menu_position_bu` BEFORE UPDATE ON `sys_tref_menu_position` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `sys_tmst_group_role`
--

DROP TABLE IF EXISTS `sys_tmst_group_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_tmst_group_role` (
  `group_id` int(11) NOT NULL COMMENT 'PK-C1-FK-Group ID (REF=sys_tmst_group.group_id)',
  `role_id` int(11) NOT NULL COMMENT 'PK-C2-FK-Role ID (REF=sys_tmst_role.role_id)',
  `group_role_is_active` int(11) NOT NULL DEFAULT '1' COMMENT 'Group Role Active Status ( 1=Active, 0=InActive )',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestamp',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Id Log Audit',
  PRIMARY KEY (`group_id`,`role_id`),
  KEY `FK_sys_tmst_group_role_2role` (`role_id`),
  CONSTRAINT `FK_sys_tmst_group_role_2group` FOREIGN KEY (`group_id`) REFERENCES `sys_tmst_group` (`group_id`) ON UPDATE CASCADE,
  CONSTRAINT `FK_sys_tmst_group_role_2role` FOREIGN KEY (`role_id`) REFERENCES `sys_tmst_role` (`role_id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Master Table - Group''s Role (Group has role)';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_group_role_bi` BEFORE INSERT ON `sys_tmst_group_role` FOR EACH ROW BEGIN
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
		SET new.sys_entry_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
			SET new.sys_delete_date = CURRENT_TIMESTAMP();
		END IF;
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_group_role_bu` BEFORE UPDATE ON `sys_tmst_group_role` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `sys_tref_mail_template`
--

DROP TABLE IF EXISTS `sys_tref_mail_template`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_tref_mail_template` (
  `mail_template_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK - Mail Template ID (Auto Increment)',
  `mail_template_guid` varchar(50) NOT NULL COMMENT 'Menu ENGINE GUID',
  `mail_template_type` int(11) NOT NULL COMMENT 'FK - App. ID (REF=tmst_application.app_id)',
  `mail_template_subject` varchar(300) NOT NULL COMMENT 'Menu ENGINE Code',
  `mail_template_header` varchar(100) DEFAULT NULL,
  `mail_template_body` text NOT NULL COMMENT 'Menu ENGINE Name',
  `mail_template_footer` varchar(500) DEFAULT NULL COMMENT 'Menu ENGINE Description',
  `mail_template_is_active` int(11) NOT NULL DEFAULT '1' COMMENT 'Menu ENGINE Active Status (1=Active, 0=InActive )',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestamp',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT NULL COMMENT '[Simple Audit] Is Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simpe Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Id Log Audit',
  PRIMARY KEY (`mail_template_id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Ref. Table - Menu Type';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tref_mail_template_bi` BEFORE INSERT ON `sys_tref_mail_template` FOR EACH ROW BEGIN
	
	IF (new.mail_template_guid IS NULL) or (length(new.mail_template_guid)=0) THEN
		SET new.mail_template_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
		SET new.sys_entry_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
			SET new.sys_delete_date = CURRENT_TIMESTAMP();
		END IF;
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tref_mail_template_bu` BEFORE UPDATE ON `sys_tref_mail_template` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `sys_tmst_role_module_action`
--

DROP TABLE IF EXISTS `sys_tmst_role_module_action`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_tmst_role_module_action` (
  `role_id` int(11) NOT NULL COMMENT 'PK-C1-FK-Role ID (REF=sys_tmst_role.role_id)',
  `modact_id` int(11) NOT NULL COMMENT 'PK-C2-FK-Module Action ID (REF=sys_tmst_module_action.modact_id)',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestamp',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Audit Log ID',
  PRIMARY KEY (`role_id`,`modact_id`),
  KEY `FK_sys_tmst_role_module_action_2modact` (`modact_id`),
  CONSTRAINT `FK_sys_tmst_role_module_action_2modact` FOREIGN KEY (`modact_id`) REFERENCES `sys_tmst_module_action` (`modact_id`) ON UPDATE CASCADE,
  CONSTRAINT `FK_sys_tmst_role_module_action_2role` FOREIGN KEY (`role_id`) REFERENCES `sys_tmst_role` (`role_id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Master Table - Role''s Module Actions';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_role_module_action_bi` BEFORE INSERT ON `sys_tmst_role_module_action` FOR EACH ROW BEGIN
	
	IF (new.sys_entry_user is null) OR (length(new.sys_entry_user)=0) THEN 
		SET new.sys_entry_user = USER();
		SET new.sys_entry_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_update_user is NULL) OR (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_role_module_action_bu` BEFORE UPDATE ON `sys_tmst_role_module_action` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `simplesamlphp_kvstore`
--

DROP TABLE IF EXISTS `simplesamlphp_kvstore`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `simplesamlphp_kvstore` (
  `_type` varchar(30) NOT NULL,
  `_key` varchar(50) NOT NULL,
  `_value` longtext NOT NULL,
  `_expire` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`_key`,`_type`),
  KEY `SimpleSAMLphp_kvstore_expire` (`_expire`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `sys_tmst_role`
--

DROP TABLE IF EXISTS `sys_tmst_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_tmst_role` (
  `role_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK - Role ID (Auto Increment)',
  `role_guid` varchar(50) NOT NULL COMMENT 'Role GUID',
  `role_app_id` int(11) NOT NULL COMMENT 'FK - App. ID  (REF=sys_tmst_application.app_id)',
  `role_app_code` varchar(20) NOT NULL COMMENT 'Role Code',
  `role_app_name` varchar(100) NOT NULL COMMENT 'Role Name',
  `role_app_description` varchar(500) DEFAULT NULL COMMENT 'Role Description',
  `role_is_active` int(11) NOT NULL DEFAULT '1' COMMENT 'Role Active Status ( 1=Active, 0=InActive )',
  `role_parent_id` int(11) NOT NULL DEFAULT '0' COMMENT 'Role Parent ID (REF=sys_tmst_role.role_id)',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestamp',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Log Audit ID',
  PRIMARY KEY (`role_id`),
  UNIQUE KEY `role_app_id_role_app_code` (`role_app_id`,`role_app_code`),
  UNIQUE KEY `role_guid` (`role_guid`),
  KEY `FK_sys_tmst_role_2app` (`role_app_id`),
  CONSTRAINT `FK_sys_tmst_role_2app` FOREIGN KEY (`role_app_id`) REFERENCES `sys_tmst_application` (`app_id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Master Table - Application Roles';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_role_bi` BEFORE INSERT ON `sys_tmst_role` FOR EACH ROW BEGIN
	IF (new.role_guid is null) OR (length(new.role_guid)=0) THEN 
		SET new.role_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user is null) OR (length(new.sys_entry_user)=0) THEN 
		SET new.sys_entry_user = USER();
		SET new.sys_entry_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_update_user is NULL) OR (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
			SET new.sys_delete_date = CURRENT_TIMESTAMP();
		END IF;
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_role_bu` BEFORE UPDATE ON `sys_tmst_role` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `sys_ttrx_ci3_sessions`
--

DROP TABLE IF EXISTS `sys_ttrx_ci3_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_ttrx_ci3_sessions` (
  `id` varchar(40) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `timestamp` int(10) unsigned NOT NULL DEFAULT '0',
  `data` blob NOT NULL,
  `first_access` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `app_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ci3_sessions_id_ip` (`id`,`ip_address`),
  KEY `ci3_sessions_timestamp` (`timestamp`),
  KEY `app_id` (`app_id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_zlog_ttrx_ci3_sessions_bd` BEFORE DELETE ON `sys_ttrx_ci3_sessions` FOR EACH ROW BEGIN
		
	INSERT INTO sys_zlog_ttrx_ci3_sessions (log_id, id, ip_address, timestamp, data, first_access, app_id, user_id) 
	VALUES (null, old.id, old.ip_address, old.timestamp, old.data, old.first_access, old.app_id, old.user_id);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `sys_tmst_application`
--

DROP TABLE IF EXISTS `sys_tmst_application`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_tmst_application` (
  `app_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK - Application ID (Auto Increment)',
  `app_guid` varchar(50) NOT NULL COMMENT 'Application GUID',
  `app_code` varchar(20) NOT NULL COMMENT 'Application Code',
  `app_name` varchar(255) NOT NULL COMMENT 'Application Name',
  `app_version` varchar(20) NOT NULL COMMENT 'Application (Current) Version',
  `app_description` varchar(500) DEFAULT NULL COMMENT 'App. Version',
  `app_title` varchar(255) DEFAULT NULL COMMENT 'App. Title',
  `app_subtitle` varchar(255) DEFAULT NULL COMMENT 'App. Sub Title',
  `app_is_active` int(1) NOT NULL DEFAULT '1' COMMENT 'App. Active Status ( 1 = Active, 0 = InActive)',
  `app_is_down` int(1) NOT NULL DEFAULT '0' COMMENT 'App. Status if Down ( 1 = Down, 0 = Up)',
  `app_down_description` varchar(500) DEFAULT NULL COMMENT 'Description of Down',
  `app_url` varchar(100) DEFAULT NULL COMMENT 'Application URL',
  `app_url_update` varchar(100) DEFAULT NULL COMMENT 'Application Update Repository Url',
  `app_url_doc` varchar(100) DEFAULT NULL COMMENT 'Application Documentation Url',
  `app_email` varchar(100) DEFAULT NULL COMMENT 'Application Support Email',
  `app_pic_name` varchar(100) DEFAULT NULL COMMENT 'Personal In Charge/Official Technical Support',
  `app_release_date` date DEFAULT NULL COMMENT 'Application Release Data',
  `app_release_build_version` varchar(20) DEFAULT NULL COMMENT 'Minor Version',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestampi',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is  Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Log Audit ID',
  PRIMARY KEY (`app_id`),
  UNIQUE KEY `app_code` (`app_code`),
  UNIQUE KEY `app_guid` (`app_guid`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Master Table - Applications';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_application_bi` BEFORE INSERT ON `sys_tmst_application` FOR EACH ROW BEGIN
	
	IF (new.app_guid IS NULL) or (length(new.app_guid)=0) THEN
		SET new.app_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
		SET new.sys_entry_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
			SET new.sys_delete_date = CURRENT_TIMESTAMP();
		END IF;
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_application_bu` BEFORE UPDATE ON `sys_tmst_application` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `sys_tmst_group_app`
--

DROP TABLE IF EXISTS `sys_tmst_group_app`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_tmst_group_app` (
  `group_id` int(11) NOT NULL COMMENT 'PK-C1-FK-Group Id (REF=sys_tmst_group.group_id)',
  `app_id` int(11) NOT NULL COMMENT 'PK-C2-FK-App. ID (REF=sys_tmst_application.app_id)',
  `group_app_is_active` int(11) NOT NULL DEFAULT '1' COMMENT 'Group App. Active Status  ( 1=Active, 0=InActive )',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestamp',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Audit Log ID',
  PRIMARY KEY (`group_id`,`app_id`),
  KEY `FK_sys_tmst_group_app_2app` (`app_id`),
  CONSTRAINT `FK_sys_tmst_group_app_2app` FOREIGN KEY (`app_id`) REFERENCES `sys_tmst_application` (`app_id`) ON UPDATE CASCADE,
  CONSTRAINT `FK_sys_tmst_group_app_2group` FOREIGN KEY (`group_id`) REFERENCES `sys_tmst_group` (`group_id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Master Table - Group''s Application (Group can access Apps)';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_group_app_bi` BEFORE INSERT ON `sys_tmst_group_app` FOR EACH ROW BEGIN
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
		SET new.sys_entry_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
			SET new.sys_delete_date = CURRENT_TIMESTAMP();
		END IF;
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_group_app_bu` BEFORE UPDATE ON `sys_tmst_group_app` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `sys_tref_privilege_type`
--

DROP TABLE IF EXISTS `sys_tref_privilege_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_tref_privilege_type` (
  `privilege_id` int(10) NOT NULL AUTO_INCREMENT COMMENT 'PK - Priviledge ENGINE ID (Autoincrement)',
  `privilege_guid` varchar(50) NOT NULL COMMENT 'Priviledge ENGINE GUID',
  `privilege_code` varchar(20) NOT NULL COMMENT 'Priviledge ENGINE Code',
  `privlege_name` varchar(50) NOT NULL COMMENT 'Priviledge ENGINE Name',
  `privilege_description` varchar(500) DEFAULT NULL COMMENT 'Priviledge ENGINE Description',
  `privilege_is_active` int(1) NOT NULL DEFAULT '1' COMMENT 'Priviledge ENGINE Active Status ( 1=Active, 0=InActive )',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestamp',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Detele Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Audit Log ID',
  PRIMARY KEY (`privilege_id`),
  UNIQUE KEY `privilege_code` (`privilege_code`),
  UNIQUE KEY `privilege_guid` (`privilege_guid`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8 COMMENT='Ref. Table - Priviledge Type';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tref_privilege_type_bi` BEFORE INSERT ON `sys_tref_privilege_type` FOR EACH ROW BEGIN
	
	IF (new.privilege_guid IS NULL) or (length(new.privilege_guid)=0) THEN
		SET new.privilege_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
		SET new.sys_entry_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
			SET new.sys_delete_date = CURRENT_TIMESTAMP();
		END IF;
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tref_privilege_type_bu` BEFORE UPDATE ON `sys_tref_privilege_type` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `sys_tmst_user`
--

DROP TABLE IF EXISTS `sys_tmst_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_tmst_user` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK - User ID (Auto Increment)',
  `user_guid` varchar(50) NOT NULL COMMENT 'User GUID',
  `user_name` varchar(100) NOT NULL COMMENT 'Unique - User Name',
  `user_login_method` varchar(20) NOT NULL DEFAULT 'INTERNAL' COMMENT 'Login methodology (INTERNAL, LDAP, SSO)',
  `user_password` varchar(255) NOT NULL COMMENT 'Password',
  `user_password_salt` varchar(255) DEFAULT NULL COMMENT 'Password Salt (IF Saved in DB)',
  `user_is_active` int(11) NOT NULL DEFAULT '0' COMMENT 'User Active Staus ( 1=Active, 0=InActive )',
  `user_email` varchar(100) DEFAULT NULL COMMENT 'Email',
  `sys_entry_user` varchar(50) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestamp',
  `sys_update_user` varchar(50) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is Data Deleted',
  `sys_delete_user` varchar(50) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Audit Log ID',
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `user_code` (`user_name`),
  UNIQUE KEY `user_guid` (`user_guid`)
) ENGINE=InnoDB AUTO_INCREMENT=234 DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Master Table - Users';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_user_bi` BEFORE INSERT ON `sys_tmst_user` FOR EACH ROW BEGIN
	
	IF (new.user_guid IS NULL) or (length(new.user_guid)=0) THEN
		SET new.user_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
		SET new.sys_entry_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
			SET new.sys_delete_date = CURRENT_TIMESTAMP();
		END IF;
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_user_bu` BEFORE UPDATE ON `sys_tmst_user` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `simple_saml_saml_logoutstore`
--

DROP TABLE IF EXISTS `simple_saml_saml_logoutstore`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `simple_saml_saml_logoutstore` (
  `_authSource` varchar(30) NOT NULL,
  `_nameId` varchar(40) NOT NULL,
  `_sessionIndex` varchar(50) NOT NULL,
  `_expire` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `_sessionId` varchar(50) NOT NULL,
  UNIQUE KEY `_authSource` (`_authSource`,`_nameId`,`_sessionIndex`),
  KEY `simple_saml_saml_LogoutStore_expire` (`_expire`),
  KEY `simple_saml_saml_LogoutStore_nameId` (`_authSource`,`_nameId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `sys_log_audit_table`
--

DROP TABLE IF EXISTS `sys_log_audit_table`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_log_audit_table` (
  `id_log` bigint(20) NOT NULL AUTO_INCREMENT,
  `table_schema` varchar(50) DEFAULT NULL,
  `user_database` varchar(100) DEFAULT NULL,
  `user_application` varchar(50) DEFAULT NULL,
  `table_action` varchar(50) DEFAULT NULL,
  `table_name` varchar(200) DEFAULT NULL,
  `sql_action` text,
  `date_audit` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `sql_data` text,
  `app_id` int(10) DEFAULT NULL,
  `user_id` int(10) DEFAULT NULL,
  PRIMARY KEY (`id_log`)
) ENGINE=MyISAM AUTO_INCREMENT=3033 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `sys_tref_menu_open_type`
--

DROP TABLE IF EXISTS `sys_tref_menu_open_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_tref_menu_open_type` (
  `menu_open_type_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK - Open Menu ENGINE ID (Auto Increment)',
  `menu_open_type_guid` varchar(50) NOT NULL COMMENT 'Open Menu ENGINE GUID',
  `menu_open_type_app_id` int(11) NOT NULL COMMENT 'FK - App. ID (REF=sys_tmst_application.app_id)',
  `menu_open_type_code` varchar(20) NOT NULL COMMENT 'Open Menu ENGINE Code',
  `menu_open_type_name` varchar(100) NOT NULL COMMENT 'Open Menu ENGINE Name',
  `menu_open_type_description` varchar(500) DEFAULT NULL COMMENT 'Open Menu ENGINE Description',
  `menu_open_type_is_active` int(11) NOT NULL DEFAULT '1' COMMENT 'OPen Menu ENGINE Active Status (1=Active,0=InActive )',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestamp',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Audit Log ID',
  PRIMARY KEY (`menu_open_type_id`),
  UNIQUE KEY `menu_open_type_app_id_menu_open_type_code` (`menu_open_type_app_id`,`menu_open_type_code`),
  UNIQUE KEY `menu_open_type_guid` (`menu_open_type_guid`),
  KEY `FK_sys_tref_menu_open_type_2app` (`menu_open_type_app_id`),
  CONSTRAINT `FK_sys_tref_menu_open_type_2app` FOREIGN KEY (`menu_open_type_app_id`) REFERENCES `sys_tmst_application` (`app_id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Ref. Table - Open Menu Type';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tref_menu_open_type_bi` BEFORE INSERT ON `sys_tref_menu_open_type` FOR EACH ROW BEGIN
	
	IF (new.menu_open_type_guid IS NULL) or (length(new.menu_open_type_guid)=0) THEN
		SET new.menu_open_type_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
		SET new.sys_entry_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
			SET new.sys_delete_date = CURRENT_TIMESTAMP();
		END IF;
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tref_menu_open_type_bu` BEFORE UPDATE ON `sys_tref_menu_open_type` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `simplesamlphp_tableversion`
--

DROP TABLE IF EXISTS `simplesamlphp_tableversion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `simplesamlphp_tableversion` (
  `_name` varchar(30) NOT NULL,
  `_version` int(11) NOT NULL,
  UNIQUE KEY `_name` (`_name`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ref_fa_icon`
--

DROP TABLE IF EXISTS `ref_fa_icon`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ref_fa_icon` (
  `class` varchar(255) NOT NULL,
  `class_full` varchar(255) NOT NULL,
  `code` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `sys_ttrx_ci_sessions`
--

DROP TABLE IF EXISTS `sys_ttrx_ci_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_ttrx_ci_sessions` (
  `session_id` varchar(100) NOT NULL DEFAULT '0' COMMENT 'PK - Session ID',
  `ip_address` varchar(50) NOT NULL DEFAULT '0' COMMENT 'User IP Address',
  `user_agent` varchar(500) NOT NULL COMMENT 'User Agent',
  `last_activity` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'Last Activity (Unix Timestamp)',
  `user_data` mediumtext NOT NULL COMMENT 'User Session Data',
  `first_access` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'First Access',
  `app_id` int(10) NOT NULL DEFAULT '0' COMMENT 'Application ID',
  PRIMARY KEY (`session_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COMMENT='Trans. Table - CI Sessions';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_ttrx_ci_sessions_bd` BEFORE DELETE ON `sys_ttrx_ci_sessions` FOR EACH ROW BEGIN
		
	insert into sys_zlog_ttrx_ci_sessions 
			 (log_id, session_id, ip_address, user_agent, last_activity, user_data, first_access, app_id)
	values (null, old.session_id, old.ip_address, old.user_agent, old.last_activity, old.user_data, old.first_access, old.app_id);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `simple_saml_saml_logoutstore`
--

DROP TABLE IF EXISTS `simple_saml_saml_logoutstore`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `simple_saml_saml_logoutstore` (
  `_authSource` varchar(30) NOT NULL,
  `_nameId` varchar(40) NOT NULL,
  `_sessionIndex` varchar(50) NOT NULL,
  `_expire` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `_sessionId` varchar(50) NOT NULL,
  UNIQUE KEY `_authSource` (`_authSource`,`_nameId`,`_sessionIndex`),
  KEY `simple_saml_saml_LogoutStore_expire` (`_expire`),
  KEY `simple_saml_saml_LogoutStore_nameId` (`_authSource`,`_nameId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `sys_tran_dynamic_field`
--

DROP TABLE IF EXISTS `sys_tran_dynamic_field`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_tran_dynamic_field` (
  `dyn_field_key_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK - Dynamic Field ID',
  `dyn_field_app_id` int(11) NOT NULL DEFAULT '1' COMMENT 'sys_tmst_application_id.app_id',
  `dyn_field_owner` varchar(100) DEFAULT NULL COMMENT 'user id (sys_tmst_user.user_id)',
  `dyn_field_meta` varchar(100) DEFAULT NULL COMMENT 'category parameter',
  `dyn_field_table` varchar(100) DEFAULT NULL COMMENT 'table source parameter',
  `dyn_field_column` varchar(100) DEFAULT NULL COMMENT 'field source parameter',
  `dyn_field_type` varchar(50) DEFAULT NULL COMMENT 'data ENGINE field',
  `dyn_field_type_ref` varchar(255) DEFAULT NULL COMMENT 'title parameter',
  `dyn_field_length` decimal(10,0) DEFAULT NULL COMMENT 'length',
  `dyn_field_value` varchar(255) DEFAULT NULL COMMENT 'value',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestamp',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Audit Log ID',
  PRIMARY KEY (`dyn_field_key_id`),
  KEY `dyn_field_app_id` (`dyn_field_app_id`),
  CONSTRAINT `sys_tran_dynamic_field_ibfk_1` FOREIGN KEY (`dyn_field_app_id`) REFERENCES `sys_tmst_application` (`app_id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='Trans. Table - Dynamic Field (User attribute) ( Still IDEA )';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `simplesamlphp_saml_logoutstore`
--

DROP TABLE IF EXISTS `simplesamlphp_saml_logoutstore`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `simplesamlphp_saml_logoutstore` (
  `_authSource` varchar(30) NOT NULL,
  `_nameId` varchar(40) NOT NULL,
  `_sessionIndex` varchar(50) NOT NULL,
  `_expire` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `_sessionId` varchar(50) NOT NULL,
  UNIQUE KEY `_authSource` (`_authSource`,`_nameId`,`_sessionIndex`),
  KEY `SimpleSAMLphp_saml_LogoutStore_expire` (`_expire`),
  KEY `SimpleSAMLphp_saml_LogoutStore_nameId` (`_authSource`,`_nameId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `sys_log_tables`
--

DROP TABLE IF EXISTS `sys_log_tables`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_log_tables` (
  `table_schema` varchar(30) NOT NULL,
  `table_name` varchar(50) NOT NULL,
  `table_comment` varchar(200) NOT NULL,
  `table_is_active` int(1) NOT NULL DEFAULT '1',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`table_schema`,`table_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='List of tables';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `sys_tmst_menu`
--

DROP TABLE IF EXISTS `sys_tmst_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_tmst_menu` (
  `menu_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK - Menu ID (Auto Increment)',
  `menu_guid` varchar(50) NOT NULL COMMENT 'Menu GUID',
  `menu_code` varchar(30) NOT NULL COMMENT 'Menu Code',
  `menu_app_id` int(11) NOT NULL COMMENT 'FK - App. ID (REF = sys_tmst_application.app_id)',
  `menu_title` varchar(100) NOT NULL COMMENT 'Menu Title',
  `menu_subtitle` varchar(255) NOT NULL COMMENT 'Menu Sub Title',
  `menu_parent_id` int(11) NOT NULL DEFAULT '0' COMMENT 'Menu Parent ID',
  `menu_description` varchar(500) DEFAULT NULL COMMENT 'Menu Description',
  `menu_type_id` int(11) NOT NULL DEFAULT '1' COMMENT 'FK - Menu ENGINE ID ( REF= sys_tref_menu_type.menu_type_id)',
  `menu_open_type_id` int(11) NOT NULL DEFAULT '1' COMMENT 'FK - Open Menu ENGINE ID ( REF = sys_tref_menu_open_type.menu_open_type_id)',
  `menu_params` varchar(500) DEFAULT NULL COMMENT 'Menu Parameters',
  `menu_is_active` int(11) NOT NULL DEFAULT '1' COMMENT 'Menu Active Status ( 1= Active, 0=InActive )',
  `menu_style` varchar(255) DEFAULT NULL COMMENT 'Menu Stype (css)',
  `menu_icon` varchar(255) DEFAULT NULL COMMENT 'Menu Icon (image)',
  `menu_order` int(11) NOT NULL DEFAULT '0' COMMENT 'Menu Order',
  `menu_is_hidden` int(11) NOT NULL DEFAULT '0' COMMENT 'Menu Hidden Status ( 1 = Hidden, 0 = Show )',
  `menu_module_action_id` int(11) DEFAULT NULL COMMENT 'FK - Module Action ID ( REF = sys_tmst_module_action.modact_id), IF having a link to module action',
  `menu_position_id` int(11) NOT NULL DEFAULT '1' COMMENT 'FK - Menu Position ID  ( REF = sys_tref_menu_pisition.menu_position_id)',
  `menu_is_parent` int(11) NOT NULL DEFAULT '0' COMMENT 'Menu is Header ( 1 = Header, 0 = Child )',
  `menu_fa_icon` varchar(50) DEFAULT NULL COMMENT 'Menu Icon Based On Font Awesome Format',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestamp',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simpe Audit] Is Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Log Audit ID',
  PRIMARY KEY (`menu_id`),
  UNIQUE KEY `menu_guid` (`menu_guid`),
  UNIQUE KEY `menu_code_menu_app_id` (`menu_code`,`menu_app_id`),
  KEY `FK_sys_tmst_menu_2app` (`menu_app_id`),
  KEY `FK_sys_tmst_menu_2open_type` (`menu_open_type_id`),
  KEY `FK_sys_tmst_menu_2position` (`menu_position_id`),
  KEY `FK_sys_tmst_menu_2menu_type` (`menu_type_id`),
  KEY `FK_sys_tmst_menu_2modact` (`menu_module_action_id`),
  CONSTRAINT `FK_sys_tmst_menu_2app` FOREIGN KEY (`menu_app_id`) REFERENCES `sys_tmst_application` (`app_id`) ON UPDATE CASCADE,
  CONSTRAINT `FK_sys_tmst_menu_2menu_type` FOREIGN KEY (`menu_type_id`) REFERENCES `sys_tref_menu_type` (`menu_type_id`) ON UPDATE CASCADE,
  CONSTRAINT `FK_sys_tmst_menu_2modact` FOREIGN KEY (`menu_module_action_id`) REFERENCES `sys_tmst_module_action` (`modact_id`) ON UPDATE CASCADE,
  CONSTRAINT `FK_sys_tmst_menu_2open_type` FOREIGN KEY (`menu_open_type_id`) REFERENCES `sys_tref_menu_open_type` (`menu_open_type_id`) ON UPDATE CASCADE,
  CONSTRAINT `FK_sys_tmst_menu_2position` FOREIGN KEY (`menu_position_id`) REFERENCES `sys_tref_menu_position` (`menu_position_id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=84 DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=COMPACT COMMENT='Master Table - Application Menus';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_menu_bi` BEFORE INSERT ON `sys_tmst_menu` FOR EACH ROW BEGIN
	
	IF (new.menu_guid IS NULL) OR (LENGTH(new.menu_guid)=0) THEN
		SET new.menu_guid = UUID();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) OR (LENGTH(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
		SET new.sys_entry_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_update_user IS NULL) OR (LENGTH(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user IS NULL) OR (LENGTH(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
			SET new.sys_delete_date = CURRENT_TIMESTAMP();
		END IF;
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_menu_bu` BEFORE UPDATE ON `sys_tmst_menu` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `sys_tmst_user_copy`
--

DROP TABLE IF EXISTS `sys_tmst_user_copy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_tmst_user_copy` (
  `user_id` int(11) NOT NULL DEFAULT '0' COMMENT 'PK - User ID (Auto Increment)',
  `user_guid` varchar(50) NOT NULL COMMENT 'User GUID',
  `user_name` varchar(100) NOT NULL COMMENT 'Unique - User Name',
  `user_login_method` varchar(20) NOT NULL DEFAULT 'INTERNAL' COMMENT 'Login methodology (INTERNAL, LDAP, SSO)',
  `user_password` varchar(255) NOT NULL COMMENT 'Password',
  `user_password_salt` varchar(255) DEFAULT NULL COMMENT 'Password Salt (IF Saved in DB)',
  `user_is_active` int(11) NOT NULL DEFAULT '0' COMMENT 'User Active Staus ( 1=Active, 0=InActive )',
  `user_email` varchar(100) DEFAULT NULL COMMENT 'Email',
  `sys_entry_user` varchar(50) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestamp',
  `sys_update_user` varchar(50) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is Data Deleted',
  `sys_delete_user` varchar(50) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Audit Log ID'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Master Table - Users';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `sys_tcfg_system`
--

DROP TABLE IF EXISTS `sys_tcfg_system`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_tcfg_system` (
  `consys_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK - SysConf ID (Auto Increment)',
  `consys_app_id` int(11) NOT NULL COMMENT 'FK - App. ID ( Ref = sys_tmst_application.app_id)',
  `consys_group_code` varchar(50) NOT NULL COMMENT 'Sys. Conf. Code',
  `consys_group_name` varchar(100) NOT NULL COMMENT 'Sys. Conf. Name',
  `consys_value` varchar(500) NOT NULL COMMENT 'Sys. Conf. Value',
  `consys_description` varchar(500) DEFAULT NULL COMMENT 'Sys. Conf. Description',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestamp',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Audit Log ID',
  PRIMARY KEY (`consys_id`),
  UNIQUE KEY `consys_app_id_consys_group_code` (`consys_app_id`,`consys_group_code`),
  KEY `FK_sys_tcfg_system_2app` (`consys_app_id`),
  CONSTRAINT `FK_sys_tcfg_system_2app` FOREIGN KEY (`consys_app_id`) REFERENCES `sys_tmst_application` (`app_id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Conf. Table - System Configuration';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tcfg_system_bi` BEFORE INSERT ON `sys_tcfg_system` FOR EACH ROW BEGIN
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
		SET new.sys_entry_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
			SET new.sys_delete_date = CURRENT_TIMESTAMP();
		END IF;
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tcfg_system_bu` BEFORE UPDATE ON `sys_tcfg_system` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `sys_tmst_user_group`
--

DROP TABLE IF EXISTS `sys_tmst_user_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_tmst_user_group` (
  `user_id` int(11) NOT NULL COMMENT 'PK-C1-FK-User ID (REF=sys_tmst_user.user_id)',
  `group_id` int(11) NOT NULL COMMENT 'PK-C2-FK-Group ID (REF=sys_tmst_group.group_id)',
  `user_group_is_active` int(11) NOT NULL DEFAULT '1' COMMENT 'User Group Active Status ( 1 = Active, 0=InActive )',
  `user_group_is_default` int(11) NOT NULL DEFAULT '0' COMMENT 'User Group Default Status ( 1 = Default, 0=NonDefault )',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestamp',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Audit Log ID',
  PRIMARY KEY (`user_id`,`group_id`),
  KEY `FK_sys_tmst_user_group_2group` (`group_id`),
  CONSTRAINT `FK_sys_tmst_user_group_2group` FOREIGN KEY (`group_id`) REFERENCES `sys_tmst_group` (`group_id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Master Table - User''s Group (User Has Groups)';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `simple_saml_tableversion`
--

DROP TABLE IF EXISTS `simple_saml_tableversion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `simple_saml_tableversion` (
  `_name` varchar(30) NOT NULL,
  `_version` int(11) NOT NULL,
  UNIQUE KEY `_name` (`_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `sys_tmst_department`
--

DROP TABLE IF EXISTS `sys_tmst_department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_tmst_department` (
  `department_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK - Department ID (Auto Increment)',
  `department_guid` varchar(50) NOT NULL COMMENT 'Department GUID',
  `department_app_id` int(11) NOT NULL COMMENT 'FK - App. ID (REF=sys_tmst_application.app_id)',
  `department_code` varchar(50) NOT NULL COMMENT 'Department Code',
  `department_name` varchar(100) NOT NULL COMMENT 'Department Name',
  `department_parent_id` int(11) NOT NULL DEFAULT '0' COMMENT 'Department Parent ID (REF=sys_tmst_department.department_id)',
  `department_description` varchar(500) DEFAULT NULL COMMENT 'Department Description',
  `department_is_active` int(11) NOT NULL DEFAULT '1' COMMENT 'Department Active Status ( 1=Active, 0=InActive )',
  `department_manager_code` varchar(20) DEFAULT NULL COMMENT 'Department Manager Code (eg: ERP Employee Code)',
  `department_related_key` varchar(20) DEFAULT NULL COMMENT 'Department Related Key (eg: ERP Department Code)',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestamp',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Audit Log ID',
  PRIMARY KEY (`department_id`),
  UNIQUE KEY `department_guid` (`department_guid`),
  UNIQUE KEY `department_app_id_department_code` (`department_app_id`,`department_code`),
  KEY `FK_sys_tmst_department_2app` (`department_app_id`),
  CONSTRAINT `FK_sys_tmst_department_2app` FOREIGN KEY (`department_app_id`) REFERENCES `sys_tmst_application` (`app_id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Master Table - Departments';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_department_bi` BEFORE INSERT ON `sys_tmst_department` FOR EACH ROW BEGIN
	
	IF (new.department_guid IS NULL) or (length(new.department_guid)=0) THEN
		SET new.department_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
		SET new.sys_entry_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
			SET new.sys_delete_date = CURRENT_TIMESTAMP();
		END IF;
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_department_bu` BEFORE UPDATE ON `sys_tmst_department` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `sys_tmst_group`
--

DROP TABLE IF EXISTS `sys_tmst_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_tmst_group` (
  `group_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK - Group ID (Auto Increment)',
  `group_guid` varchar(50) NOT NULL COMMENT 'Group GUID',
  `group_code` varchar(50) NOT NULL COMMENT 'Group Code',
  `group_name` varchar(100) NOT NULL COMMENT 'Group Name',
  `group_description` varchar(500) DEFAULT NULL COMMENT 'Group Description',
  `group_is_active` int(11) NOT NULL DEFAULT '1' COMMENT 'Group Active Status ( 1=Active, 0=InActive )',
  `group_default_department_id` int(11) DEFAULT NULL COMMENT 'FK - Default Departemen Id (REF=sys_tmst_department.department_id)',
  `group_parent_id` int(11) NOT NULL DEFAULT '0' COMMENT 'Group Parent ID ( REF=sys_tmst_group.group_id )',
  `group_app_id` int(11) NOT NULL COMMENT 'FK - Default App. Id (REF=sys_tmst_application.app_id)',
  `group_is_core` int(11) NOT NULL DEFAULT '0' COMMENT 'Group is Core ( if core should not be deleted) ( 1 = Core, 0=NonCore )',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestamp',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Log Audit ID',
  PRIMARY KEY (`group_id`),
  UNIQUE KEY `group_code` (`group_code`),
  UNIQUE KEY `group_guid` (`group_guid`),
  KEY `FK_sys_tmst_group_2app` (`group_app_id`),
  KEY `FK_sys_tmst_group_2dept` (`group_default_department_id`),
  CONSTRAINT `FK_sys_tmst_group_2app` FOREIGN KEY (`group_app_id`) REFERENCES `sys_tmst_application` (`app_id`) ON UPDATE CASCADE,
  CONSTRAINT `FK_sys_tmst_group_2dept` FOREIGN KEY (`group_default_department_id`) REFERENCES `sys_tmst_department` (`department_id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Master Table - Groups ( User Groups )';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_group_bi` BEFORE INSERT ON `sys_tmst_group` FOR EACH ROW BEGIN
	
	IF (new.group_guid IS NULL) or (length(new.group_guid)=0) THEN
		SET new.group_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
		SET new.sys_entry_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
			SET new.sys_delete_date = CURRENT_TIMESTAMP();
		END IF;
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_group_bu` BEFORE UPDATE ON `sys_tmst_group` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2022-12-08 19:03:30
