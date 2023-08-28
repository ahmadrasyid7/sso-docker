-- MariaDB dump 10.19  Distrib 10.9.4-MariaDB, for Linux (x86_64)
--
-- Host: localhost    Database: idp_beta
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

USE `idp_local`;

--
-- Table structure for table `tmst_product_user_role`
--

DROP TABLE IF EXISTS `tmst_product_user_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tmst_product_user_role` (
  `prod_usr_role_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '[PK] Product User Role ID',
  `product_id` int(11) NOT NULL COMMENT '[FK] Product ID (tmst_product.product_id)',
  `prod_usr_role_guid` varchar(50) NOT NULL COMMENT 'Product User Role GUID',
  `prod_usr_role_code` varchar(50) NOT NULL COMMENT 'Product User Role Code',
  `prod_usr_role_name` varchar(200) NOT NULL COMMENT 'Product User Role Name',
  `prod_usr_role_description` varchar(500) DEFAULT NULL COMMENT 'Product User Role Description',
  `prod_usr_role_is_active` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Record Status (1=Active,0=InActive)',
  `prod_usr_role_real_id` varchar(50) NOT NULL COMMENT 'Product User Role Real Id (in Application)',
  `prod_usr_role_can_be_requested` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Is Role Can Be Requested (1=Can Be Requested,0=Cann''t be Requested)',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestampi',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is  Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Log Audit ID',
  PRIMARY KEY (`prod_usr_role_id`),
  UNIQUE KEY `prod_usr_role_guid` (`prod_usr_role_guid`),
  UNIQUE KEY `prod_usr_role_code` (`prod_usr_role_code`),
  KEY `FK_tmst_product_user_role_tmst_product` (`product_id`),
  KEY `prod_usr_role_name` (`prod_usr_role_name`),
  CONSTRAINT `FK_tmst_product_user_role_tmst_product` FOREIGN KEY (`product_id`) REFERENCES `tmst_product` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='Table - Master Product User Role';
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tmst_product_user_role_bi` BEFORE INSERT ON `tmst_product_user_role` FOR EACH ROW BEGIN
	
	IF (new.prod_usr_role_guid IS NULL) or (length(new.prod_usr_role_guid)=0) THEN
		SET new.prod_usr_role_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
	END IF;
	SET new.sys_entry_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tmst_product_user_role_bu` BEFORE UPDATE ON `tmst_product_user_role` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tmst_user_sso`
--

DROP TABLE IF EXISTS `tmst_user_sso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tmst_user_sso` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK - User ID (Auto Increment)',
  `user_guid` varchar(50) NOT NULL COMMENT 'User GUID',
  `user_email` varchar(100) DEFAULT NULL COMMENT 'Email',
  `user_password` varchar(50) DEFAULT NULL,
  `user_is_active` int(11) NOT NULL DEFAULT '0' COMMENT 'User Active Staus ( 1=Active, 0=InActive )',
  `sys_entry_user` varchar(50) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestamp',
  `sys_update_user` varchar(50) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is Data Deleted',
  `sys_delete_user` varchar(50) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Audit Log ID',
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1061 DEFAULT CHARSET=utf8 COMMENT='Master Table - Users';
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_user_sso_bi` BEFORE INSERT ON `tmst_user_sso` FOR EACH ROW BEGIN
	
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_sys_tmst_user_sso_bu` BEFORE UPDATE ON `tmst_user_sso` FOR EACH ROW BEGIN
	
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
-- Table structure for table `tref_client_type`
--

DROP TABLE IF EXISTS `tref_client_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tref_client_type` (
  `client_type_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '[PK] Client ENGINE ID',
  `client_type_guid` varchar(50) NOT NULL COMMENT '[UK] Client ENGINE GUID',
  `client_type_code` varchar(50) NOT NULL COMMENT '[UK] Client ENGINE Code',
  `client_type_name` varchar(200) NOT NULL COMMENT 'Client ENGINE Name',
  `client_type_description` varchar(500) DEFAULT NULL COMMENT 'Client ENGINE Description',
  `client_type_is_active` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Record Status (1=Active,0=InActive)',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestampi',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is  Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Log Audit ID',
  PRIMARY KEY (`client_type_id`),
  UNIQUE KEY `client_type_guid` (`client_type_guid`),
  UNIQUE KEY `client_type_code` (`client_type_code`),
  KEY `client_type_name` (`client_type_name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='Table - Reference Client Type';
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tref_client_type_bi` BEFORE INSERT ON `tref_client_type` FOR EACH ROW BEGIN
	
	IF (new.client_type_guid IS NULL) or (length(new.client_type_guid)=0) THEN
		SET new.client_type_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
	END IF;
	SET new.sys_entry_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tref_client_type_bu` BEFORE UPDATE ON `tref_client_type` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tran_configs`
--

DROP TABLE IF EXISTS `tran_configs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tran_configs` (
  `config_id` bigint(20) NOT NULL COMMENT '[PK] Config ID',
  `config_group` varchar(255) NOT NULL COMMENT 'Config Group',
  `config_code` varchar(255) NOT NULL COMMENT 'Config Code',
  `config_desc` varchar(1000) DEFAULT NULL COMMENT 'Config Desc',
  `config_value` varchar(1000) DEFAULT NULL COMMENT 'Config Value',
  PRIMARY KEY (`config_id`),
  UNIQUE KEY `config_group_config_code` (`config_group`,`config_code`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COMMENT='Table - Transaction Cofigurations';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tref_client_status`
--

DROP TABLE IF EXISTS `tref_client_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tref_client_status` (
  `client_status_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '[PK] Client Status ID',
  `client_status_guid` varchar(50) NOT NULL COMMENT '[UK] Client Status GUID',
  `client_status_code` varchar(50) NOT NULL COMMENT '[UK] Client Status Code',
  `client_status_name` varchar(200) NOT NULL COMMENT 'Client Status Name',
  `client_status_description` varchar(500) DEFAULT NULL COMMENT 'Client Status Description',
  `client_status_is_active` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Record Status (1=Active,0=InActive)',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestampi',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is  Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Log Audit ID',
  PRIMARY KEY (`client_status_id`),
  UNIQUE KEY `client_status_guid` (`client_status_guid`),
  UNIQUE KEY `client_status_code` (`client_status_code`),
  KEY `client_status_name` (`client_status_name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8 COMMENT='Table - Reference Client Status';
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tref_client_status_bi` BEFORE INSERT ON `tref_client_status` FOR EACH ROW BEGIN
	
	IF (new.client_status_guid IS NULL) or (length(new.client_status_guid)=0) THEN
		SET new.client_status_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
	END IF;
	SET new.sys_entry_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tref_client_status_bu` BEFORE UPDATE ON `tref_client_status` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `mdm_tref_state`
--

DROP TABLE IF EXISTS `mdm_tref_state`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mdm_tref_state` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `abbreviation` varchar(200) DEFAULT NULL,
  `country` varchar(200) DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  `sort` int(11) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `occupied` varchar(255) DEFAULT NULL,
  `notes` varchar(255) DEFAULT NULL,
  `fips_state` varchar(255) DEFAULT NULL,
  `assoc_press` varchar(255) DEFAULT NULL,
  `standard_federal_region` varchar(255) DEFAULT NULL,
  `census_region` varchar(255) DEFAULT NULL,
  `census_region_name` varchar(255) DEFAULT NULL,
  `census_division` varchar(255) DEFAULT NULL,
  `census_division_name` varchar(255) DEFAULT NULL,
  `circuit_court` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `abbreviation` (`abbreviation`),
  KEY `country` (`country`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='Master Data Management: Table - Reference State ';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tref_cp_app_stage`
--

DROP TABLE IF EXISTS `tref_cp_app_stage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tref_cp_app_stage` (
  `cp_app_stage_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '[PK] CP Application Stage ID',
  `cp_app_stage_guid` varchar(50) NOT NULL COMMENT '[UK] CP Application Stage GUID',
  `cp_app_stage_code` varchar(50) NOT NULL COMMENT '[UK] CP Application Stage Code',
  `cp_app_stage_name` varchar(200) NOT NULL COMMENT 'CP Application Stage Name',
  `cp_app_stage_description` varchar(500) DEFAULT NULL COMMENT 'CP Application Stage Description',
  `cp_app_stage_is_active` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Record Status (1=Active,0=InActive)',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestampi',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is  Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Log Audit ID',
  PRIMARY KEY (`cp_app_stage_id`),
  UNIQUE KEY `cp_app_stage_guid` (`cp_app_stage_guid`),
  UNIQUE KEY `cp_app_stage_code` (`cp_app_stage_code`),
  KEY `cp_app_stage_name` (`cp_app_stage_name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COMMENT='Table - Reference Client Product (CP) Application Stage';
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tref_cp_app_stage_bi` BEFORE INSERT ON `tref_cp_app_stage` FOR EACH ROW BEGIN
	
	IF (new.cp_app_stage_guid IS NULL) or (length(new.cp_app_stage_guid)=0) THEN
		SET new.cp_app_stage_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
	END IF;
	SET new.sys_entry_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tref_cp_app_stage_bu` BEFORE UPDATE ON `tref_cp_app_stage` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tref_table_identifier_info`
--

DROP TABLE IF EXISTS `tref_table_identifier_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tref_table_identifier_info` (
  `identifier_info_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '[PK] Identifier Info ID',
  `table_name` varchar(200) NOT NULL COMMENT 'Table Name (MySQL Table Name inside this DB)',
  `identifier_info_guid` varchar(50) NOT NULL COMMENT 'Identifier Info GUID',
  `identifier_info_code` varchar(50) NOT NULL COMMENT 'Identifier Info Code',
  `identifier_info_name` varchar(200) NOT NULL COMMENT 'Identifier Info Name',
  `identifier_info_description` varchar(500) DEFAULT NULL COMMENT 'Identifier Info Description',
  `identified_info_is_active` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Record Status (1=Active,0=InActive)',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestampi',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is  Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Log Audit ID',
  PRIMARY KEY (`identifier_info_id`),
  UNIQUE KEY `identifier_info_guid` (`identifier_info_guid`),
  UNIQUE KEY `table_name_identifier_info_code` (`table_name`,`identifier_info_code`),
  KEY `identifier_info_name` (`identifier_info_name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8 COMMENT='Table - Reference Table Identifier Info';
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tref_table_identifier_info_bi` BEFORE INSERT ON `tref_table_identifier_info` FOR EACH ROW BEGIN
	
	IF (new.identifier_info_guid IS NULL) or (length(new.identifier_info_guid)=0) THEN
		SET new.identifier_info_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
	END IF;
	SET new.sys_entry_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tref_table_identifier_info_bu` BEFORE UPDATE ON `tref_table_identifier_info` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tmst_update_email_backup`
--

DROP TABLE IF EXISTS `tmst_update_email_backup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tmst_update_email_backup` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `product_id` int(11) DEFAULT NULL,
  `db_name` varchar(255) DEFAULT NULL,
  `table_name` varchar(255) DEFAULT NULL,
  `query_restore` text,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=184 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tmst_merged_sso_account`
--

DROP TABLE IF EXISTS `tmst_merged_sso_account`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tmst_merged_sso_account` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `merge_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `is_verified` tinyint(1) DEFAULT '0',
  `is_active` tinyint(1) DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `merge_id` (`merge_id`),
  CONSTRAINT `tmst_merged_sso_account_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `tmst_user_sso` (`user_id`) ON DELETE SET NULL,
  CONSTRAINT `tmst_merged_sso_account_ibfk_2` FOREIGN KEY (`merge_id`) REFERENCES `tmst_merged_sso_account` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `update_email_sso_logs`
--

DROP TABLE IF EXISTS `update_email_sso_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `update_email_sso_logs` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `note` text,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tran_user_saml_history`
--

DROP TABLE IF EXISTS `tran_user_saml_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tran_user_saml_history` (
  `usr_saml_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK - User ID (Auto Increment)',
  `usr_saml_timestamp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `usr_saml_username` varchar(50) NOT NULL COMMENT 'User GUID',
  `usr_saml_owner_uuid` varchar(50) DEFAULT NULL COMMENT 'Email',
  `usr_saml_sp_key` varchar(50) DEFAULT NULL,
  `usr_saml_status` varchar(50) DEFAULT NULL,
  `usr_saml_message` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`usr_saml_id`)
) ENGINE=InnoDB AUTO_INCREMENT=27968 DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Master Table - Users';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tran_client_product_backup`
--

DROP TABLE IF EXISTS `tran_client_product_backup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tran_client_product_backup` (
  `cp_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '[PK] Client Product ID',
  `parent_cp_id` bigint(20) NOT NULL DEFAULT '0' COMMENT 'Parent Client Product ID',
  `cp_guid` varchar(50) NOT NULL COMMENT '[UK] Client Product GUID',
  `client_id` bigint(20) NOT NULL COMMENT '[FK] Client ID (tmst_client.client_id)',
  `product_id` int(11) NOT NULL COMMENT '[FK] Product ID (tmst_product.product_id)',
  `prod_cat_id` int(11) NOT NULL DEFAULT '0' COMMENT '[FK] Product Category ID (tmst_product_category.prod_cat_id)',
  `cp_name` varchar(255) NOT NULL COMMENT 'Client Product Name',
  `cp_alias` varchar(255) DEFAULT NULL COMMENT 'Client Product Alias',
  `cp_description` varchar(500) DEFAULT NULL COMMENT 'Client Product Description',
  `cp_app_stage_id` int(11) NOT NULL COMMENT '[FK] Client Product Application Stage ID (tref_cp_app_stage.cp_app_stage_id)',
  `cp_app_stage_note` varchar(500) NOT NULL COMMENT 'Client Product Application Stage Note',
  `cp_url_1` varchar(300) NOT NULL COMMENT 'Client Product URL',
  `cp_url_1_params` varchar(500) DEFAULT NULL COMMENT 'Client Product URL Parameters',
  `cp_url_2` varchar(300) DEFAULT NULL COMMENT 'Client Product URL',
  `cp_url_2_params` varchar(500) DEFAULT NULL COMMENT 'Client Product URL Parameters',
  `cp_url_3` varchar(300) DEFAULT NULL COMMENT 'Client Product URL',
  `cp_url_3_params` varchar(500) DEFAULT NULL COMMENT 'Client Product URL Parameters',
  `cp_url_acs` varchar(300) DEFAULT NULL,
  `cp_url_acs_params` varchar(500) DEFAULT NULL,
  `cp_status_id` int(11) NOT NULL COMMENT '[FK] Client Product Status ID (tref_cp_status.cp_status_id)',
  `cp_status_note` varchar(500) DEFAULT NULL COMMENT 'Client Product Status Note',
  `cp_contact_name` varchar(100) NOT NULL COMMENT 'Client Product Contact - Name',
  `cp_contact_job_title` varchar(100) DEFAULT NULL COMMENT 'Client Product Contact - Job Title',
  `cp_contact_phone_1` varchar(100) NOT NULL COMMENT 'Client Product Contact - Phone 1',
  `cp_contact_phone_2` varchar(100) DEFAULT NULL COMMENT 'Client Product Contact - Phone 2',
  `cp_contact_email_1` varchar(100) NOT NULL COMMENT 'Client Product Contact - Email 1',
  `cp_contact_email_2` varchar(100) DEFAULT NULL COMMENT 'Client Product Contact - Email 2',
  `cp_access_type` tinyint(1) DEFAULT '1',
  `cp_is_active` tinyint(1) DEFAULT '0' COMMENT 'Record Status (1=Active, 0=InActive)',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestampi',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is  Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Log Audit ID'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='Table - Transaction Client Product';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tran_user_client_product_reg`
--

DROP TABLE IF EXISTS `tran_user_client_product_reg`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tran_user_client_product_reg` (
  `usr_cp_reg_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '[PK] User Client Product Registration ID',
  `usr_cp_reg_guid` varchar(50) NOT NULL COMMENT 'User Client Product Registration GUID',
  `usr_cp_reg_sso_user_name` varchar(100) NOT NULL COMMENT 'SSO User Name',
  `usr_cp_custom_name` varchar(255) DEFAULT NULL,
  `ip_user_id` bigint(20) NOT NULL COMMENT 'Identity Portal User ID',
  `usr_cp_reg_type_id` int(11) DEFAULT NULL COMMENT '[FK] User Client Product Registration ENGINE ID (tref_user_client_prod_reg_type.usr_cp_reg_type_id)',
  `usr_cp_reg_type_code` varchar(50) NOT NULL COMMENT 'User Client Product Registration ENGINE Code',
  `usr_cp_reg_type_note` varchar(500) DEFAULT NULL COMMENT 'User Client Product Registration ENGINE Note',
  `cp_id` bigint(20) NOT NULL COMMENT '[FK] Client Product ID (tmst_client_product.cp_id)',
  `cp_guid` varchar(50) NOT NULL COMMENT 'Client Product GUID',
  `cp_url` varchar(200) DEFAULT NULL COMMENT 'Client Product URL',
  `prod_usr_role_id` int(11) DEFAULT NULL COMMENT '[FK] Product User Role ID (tmst_product_role.prod_usr_role_id)',
  `prod_user_role_code` varchar(50) NOT NULL COMMENT 'Product User Role Code',
  `prod_user_role_note` varchar(500) DEFAULT NULL COMMENT 'Product User Role Note',
  `prod_user_permissions` text,
  `usr_cp_reg_user_id` varchar(100) DEFAULT NULL,
  `usr_cp_reg_datetime` timestamp NULL DEFAULT NULL COMMENT 'Register TimeStamp',
  `usr_cp_reg_user_name` varchar(100) DEFAULT NULL COMMENT 'User Client Product Registration - User Name ( equal sso email if new credential request or existing username if existing credential access request)',
  `usr_cp_reg_status_code` varchar(200) NOT NULL COMMENT 'User Client Product Registration Status Code',
  `usr_cp_reg_status_note` varchar(500) DEFAULT NULL COMMENT 'User Client Product Registration Status Note',
  `usr_cp_reg_description` varchar(500) DEFAULT NULL COMMENT 'User Client Product Registration Status Description',
  `usr_cp_reg_params` varchar(500) DEFAULT NULL COMMENT 'User Client Product Registration Status Parameters',
  `usr_cp_reg_school_id` varchar(100) DEFAULT NULL,
  `usr_cp_reg_is_approved` int(1) NOT NULL DEFAULT '0' COMMENT 'Is Request Approved (1=Approved, 0=Denied)',
  `usr_cp_reg_secondary_email` varchar(255) DEFAULT NULL COMMENT 'User Client Product Secondary Email',
  `usr_cp_approver` varchar(100) DEFAULT NULL COMMENT 'Response Approver',
  `usr_cp_response_datetime` timestamp NULL DEFAULT '0000-00-00 00:00:00' COMMENT 'Response TimeStamp',
  `usr_cp_response_code` varchar(50) DEFAULT NULL COMMENT 'Response Code',
  `usr_cp_response_note` varchar(500) DEFAULT NULL COMMENT 'Response Note',
  `usr_cp_response_description` varchar(500) DEFAULT NULL COMMENT 'Response Description',
  `usr_cp_sp_url` varchar(500) DEFAULT NULL COMMENT 'Service Provider SSO URL',
  `usr_cp_sp_url_params` varchar(500) DEFAULT NULL COMMENT 'Service Provider SSO URL Params',
  `usr_cp_reg_is_active` int(1) DEFAULT '0' COMMENT 'Record Status (1=Active,0=InActive)',
  `usr_cp_reg_changed_email` varchar(500) DEFAULT NULL,
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestampi',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is  Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Log Audit ID',
  PRIMARY KEY (`usr_cp_reg_id`),
  KEY `usr_cp_reg_guid` (`usr_cp_reg_guid`),
  KEY `FK_tran_user_client_product_reg_tran_client_product` (`cp_id`),
  KEY `FK_tran_user_client_product_reg_tmst_product_user_role` (`prod_usr_role_id`),
  KEY `FK_tran_user_client_product_reg_tref_user_client_prod_reg_type` (`usr_cp_reg_type_id`),
  KEY `usr_cp_reg_is_approved` (`usr_cp_reg_is_approved`),
  KEY `usr_cp_approver` (`usr_cp_approver`),
  KEY `usr_cp_reg_user_name` (`usr_cp_reg_user_name`),
  KEY `usr_cp_reg_sso_user_name` (`usr_cp_reg_sso_user_name`),
  KEY `ip_user_id` (`ip_user_id`),
  KEY `prod_user_role_code` (`prod_user_role_code`),
  KEY `sys_timestamp` (`sys_timestamp`),
  CONSTRAINT `FK_tran_user_client_product_reg_tmst_product_user_role` FOREIGN KEY (`prod_usr_role_id`) REFERENCES `tmst_product_user_role` (`prod_usr_role_id`),
  CONSTRAINT `FK_tran_user_client_product_reg_tran_client_product` FOREIGN KEY (`cp_id`) REFERENCES `tran_client_product` (`cp_id`),
  CONSTRAINT `FK_tran_user_client_product_reg_tref_user_client_prod_reg_type` FOREIGN KEY (`usr_cp_reg_type_id`) REFERENCES `tref_user_client_prod_reg_type` (`usr_cp_reg_type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3458 DEFAULT CHARSET=utf8 COMMENT='Table - Transaction User Client Product Registration';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tran_user_login_history`
--

DROP TABLE IF EXISTS `tran_user_login_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tran_user_login_history` (
  `usr_login_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK - User ID (Auto Increment)',
  `usr_login_timestamp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `usr_login_email` varchar(50) NOT NULL COMMENT 'User GUID',
  `usr_login_owner_uuid` varchar(50) DEFAULT NULL COMMENT 'Email',
  `usr_login_client_uuid` varchar(50) DEFAULT NULL,
  `usr_login_client_url` varchar(50) DEFAULT NULL,
  `usr_login_username` varchar(50) DEFAULT NULL,
  `usr_login_password` varchar(50) DEFAULT NULL,
  `usr_login_success` varchar(10) DEFAULT NULL,
  `usr_login_code` varchar(25) DEFAULT NULL,
  `usr_login_response` varchar(200) DEFAULT NULL,
  `sys_entry_user` varchar(50) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestamp',
  `sys_update_user` varchar(50) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is Data Deleted',
  PRIMARY KEY (`usr_login_id`)
) ENGINE=InnoDB AUTO_INCREMENT=34185 DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Master Table - Users';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tref_cp_status`
--

DROP TABLE IF EXISTS `tref_cp_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tref_cp_status` (
  `cp_status_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '[PK] CP Status ID',
  `cp_status_guid` varchar(50) NOT NULL COMMENT '[UK] CP Status GUID',
  `cp_status_code` varchar(50) NOT NULL COMMENT '[UK] CP Status Code',
  `cp_status_name` varchar(200) NOT NULL COMMENT 'CP Status Name',
  `cp_status_description` varchar(500) DEFAULT NULL COMMENT 'CP Status Description',
  `cp_status_is_active` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Record Status (1=Active,0=InActive)',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestampi',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is  Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Log Audit ID',
  PRIMARY KEY (`cp_status_id`),
  UNIQUE KEY `cp_status_guid` (`cp_status_guid`),
  UNIQUE KEY `cp_status_code` (`cp_status_code`),
  KEY `cp_status_name` (`cp_status_name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='Table - Reference Client (CP) Product Status';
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tref_cp_status_bi` BEFORE INSERT ON `tref_cp_status` FOR EACH ROW BEGIN
	
	IF (new.cp_status_guid IS NULL) or (length(new.cp_status_guid)=0) THEN
		SET new.cp_status_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
	END IF;
	SET new.sys_entry_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tref_cp_status_bu` BEFORE UPDATE ON `tref_cp_status` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tmst_product_category`
--

DROP TABLE IF EXISTS `tmst_product_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tmst_product_category` (
  `prod_cat_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '[PK] Product Category ID',
  `product_id` int(11) NOT NULL COMMENT '[FK] Product ID (tmst_product.product_id)',
  `prod_cat_guid` varchar(50) NOT NULL COMMENT '[UK] Product Category GUID',
  `prod_cat_code` varchar(50) NOT NULL COMMENT '[UK] Product Category Code',
  `prod_cat_global_code` varchar(50) NOT NULL COMMENT 'Product Category Global Code',
  `prod_cat_name` varchar(200) NOT NULL COMMENT 'Product Category Name',
  `prod_cat_description` varchar(500) DEFAULT NULL COMMENT 'Product Category Description',
  `prod_cat_is_active` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Record Status (1=Active, 0=InActive)',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestampi',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is  Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Log Audit ID',
  PRIMARY KEY (`prod_cat_id`),
  UNIQUE KEY `prod_cat_guid` (`prod_cat_guid`),
  UNIQUE KEY `prod_cat_code` (`prod_cat_code`),
  KEY `prod_cat_name` (`prod_cat_name`),
  KEY `FK_tmst_product_category_tmst_product` (`product_id`),
  CONSTRAINT `FK_tmst_product_category_tmst_product` FOREIGN KEY (`product_id`) REFERENCES `tmst_product` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='Table - Master (for Reference) Product Category';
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tmst_product_category_bi` BEFORE INSERT ON `tmst_product_category` FOR EACH ROW BEGIN
	
	IF (new.prod_cat_guid IS NULL) or (length(new.prod_cat_guid)=0) THEN
		SET new.prod_cat_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
	END IF;
	SET new.sys_entry_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tmst_product_category_bu` BEFORE UPDATE ON `tmst_product_category` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tref_product_status`
--

DROP TABLE IF EXISTS `tref_product_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tref_product_status` (
  `product_status_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '[PK] Product Status ID',
  `product_status_guid` varchar(50) NOT NULL COMMENT '[UK] Product Status GUID',
  `product_status_code` varchar(50) NOT NULL COMMENT '[UK] Product Status Code',
  `product_status_name` varchar(200) NOT NULL COMMENT 'Product Status Name',
  `product_status_description` varchar(500) DEFAULT NULL COMMENT 'Product Status Description',
  `product_status_is_active` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Record Status (1=Active,0=InActive)',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestampi',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is  Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Log Audit ID',
  PRIMARY KEY (`product_status_id`),
  UNIQUE KEY `product_status_guid` (`product_status_guid`),
  UNIQUE KEY `product_status_code` (`product_status_code`),
  KEY `product_status_name` (`product_status_name`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8 COMMENT='Table - Reference Product Status';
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tref_product_status_bi` BEFORE INSERT ON `tref_product_status` FOR EACH ROW BEGIN
	
	IF (new.product_status_guid IS NULL) or (length(new.product_status_guid)=0) THEN
		SET new.product_status_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
	END IF;
	SET new.sys_entry_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tref_product_status_bu` BEFORE UPDATE ON `tref_product_status` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tmst_client`
--

DROP TABLE IF EXISTS `tmst_client`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tmst_client` (
  `client_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '[PK] Client ID',
  `client_guid` varchar(50) NOT NULL COMMENT '[UK] Client GUID',
  `client_code` varchar(50) NOT NULL COMMENT '[UK] Client Code',
  `client_name` varchar(255) NOT NULL COMMENT 'Client Name',
  `client_alias` varchar(255) DEFAULT NULL COMMENT 'Client Alias',
  `client_description` varchar(500) DEFAULT NULL COMMENT 'Client Description',
  `client_maddress_country` varchar(200) DEFAULT NULL COMMENT 'Client Mail Address - Country',
  `client_maddress_state` varchar(200) DEFAULT NULL COMMENT 'Client Mail Address - State',
  `client_maddress_city` varchar(200) DEFAULT NULL COMMENT 'Client Mail Address - City',
  `client_maddress_street` varchar(255) DEFAULT NULL COMMENT 'Client Mail Address - Street',
  `client_maddress_zip` varchar(20) DEFAULT NULL COMMENT 'Client Mail Address - Zip',
  `client_office_phone` varchar(20) DEFAULT NULL COMMENT 'Client Office Phone',
  `client_type_id` int(11) NOT NULL COMMENT '[FK] Client ENGINE ID (tref_client_type.client_type_id)',
  `client_type_note` varchar(500) DEFAULT NULL COMMENT 'Client ENGINE Note',
  `client_category_id` int(11) NOT NULL COMMENT '[FK] Client Category ID (tref_client_category.client_category_id)',
  `client_product_id` int(11) DEFAULT NULL,
  `client_category_note` varchar(500) DEFAULT NULL COMMENT 'Client Category Note',
  `client_status_id` int(11) NOT NULL COMMENT '[FK] Client Status ID (tref_client_status.client_status_id)',
  `client_status_note` varchar(500) DEFAULT NULL COMMENT 'Client Status Note',
  `client_contact_name` varchar(255) DEFAULT NULL COMMENT 'Client Contact name',
  `client_contact_as` varchar(255) DEFAULT NULL COMMENT 'Client Contact "as" ...',
  `client_contact_phone_1` varchar(50) DEFAULT NULL COMMENT 'Client Contact Phone 1',
  `client_contact_phone_2` varchar(50) DEFAULT NULL COMMENT 'Client Contact Phone 2',
  `client_contact_email_1` varchar(200) DEFAULT NULL COMMENT 'Client Email 1',
  `client_contact_email_2` varchar(200) DEFAULT NULL COMMENT 'Client Email 2',
  `client_mapping_entity` varchar(50) DEFAULT NULL COMMENT 'Client Mapping Entity (eg. NCES_SCHOOL, NCES_DISTRICT)',
  `client_mapping_attribute` varchar(50) DEFAULT NULL COMMENT 'Client Mapping Attribute (e.g: NCES <entity> ID)',
  `client_mapping_value` varchar(50) DEFAULT NULL COMMENT 'Client Mapping Value',
  `client_mapping_internal_value` bigint(20) DEFAULT NULL COMMENT 'Client Mapping Internal Value',
  `cp_count` int(11) DEFAULT '0' COMMENT 'Client Product Count',
  `client_is_active` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Record Status (1=Active, 0=InActive)',
  `client_app_account` varchar(150) DEFAULT NULL COMMENT 'Client App Account',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestampi',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is  Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Log Audit ID',
  PRIMARY KEY (`client_id`),
  UNIQUE KEY `client_guid` (`client_guid`),
  UNIQUE KEY `client_code` (`client_code`),
  KEY `client_name` (`client_name`),
  KEY `FK_tmst_client_tref_client_type` (`client_type_id`),
  KEY `FK_tmst_client_tref_client_category` (`client_category_id`),
  KEY `FK_tmst_client_tref_client_status` (`client_status_id`),
  KEY `client_mapping_entity` (`client_mapping_entity`),
  KEY `client_mapping_attribute` (`client_mapping_attribute`),
  KEY `client_mapping_value` (`client_mapping_value`),
  KEY `client_mapping_internal_value` (`client_mapping_internal_value`),
  KEY `client_maddress_country` (`client_maddress_country`),
  KEY `client_maddress_state` (`client_maddress_state`),
  CONSTRAINT `FK_tmst_client_tref_client_category` FOREIGN KEY (`client_category_id`) REFERENCES `tref_client_category` (`client_category_id`),
  CONSTRAINT `FK_tmst_client_tref_client_status` FOREIGN KEY (`client_status_id`) REFERENCES `tref_client_status` (`client_status_id`),
  CONSTRAINT `FK_tmst_client_tref_client_type` FOREIGN KEY (`client_type_id`) REFERENCES `tref_client_type` (`client_type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8 COMMENT='Table - Master DWC Client';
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tmst_client_bi` BEFORE INSERT ON `tmst_client` FOR EACH ROW BEGIN
	
	IF (new.client_guid IS NULL) or (length(new.client_guid)=0) THEN
		SET new.client_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
	END IF;
	SET new.sys_entry_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tmst_client_bu` BEFORE UPDATE ON `tmst_client` FOR EACH ROW BEGIN
   
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
	END IF;
	
   
	SET new.cp_count = (select count(*) from tran_client_product cp where cp.client_id = new.client_id);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tref_app_status`
--

DROP TABLE IF EXISTS `tref_app_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tref_app_status` (
  `app_status_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '[PK] Applicatio Status ID',
  `app_status_guid` varchar(50) NOT NULL COMMENT '[UK] Application Status GUID',
  `app_status_code` varchar(50) NOT NULL COMMENT '[UK] Applicatio Status Code',
  `app_status_name` varchar(200) NOT NULL COMMENT 'Application  Status Name',
  `app_status_description` varchar(500) DEFAULT NULL COMMENT 'Application Status Description',
  `app_status_is_active` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Record Status (1=Active,0=InActive)',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestampi',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is  Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Log Audit ID',
  PRIMARY KEY (`app_status_id`),
  UNIQUE KEY `app_status_guid` (`app_status_guid`),
  UNIQUE KEY `app_status_code` (`app_status_code`),
  KEY `app_status_name` (`app_status_name`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT COMMENT='Table - Reference Application Status';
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tref_app_status_bi` BEFORE INSERT ON `tref_app_status` FOR EACH ROW BEGIN
	
	IF (new.app_status_guid IS NULL) or (length(new.app_status_guid)=0) THEN
		SET new.app_status_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
	END IF;
	SET new.sys_entry_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tref_app_status_bu` BEFORE UPDATE ON `tref_app_status` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `as_school`
--

DROP TABLE IF EXISTS `as_school`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `as_school` (
  `genie` int(20) DEFAULT NULL,
  `conf_name` varchar(255) DEFAULT NULL,
  `school_id` int(20) DEFAULT NULL,
  `school_name` varchar(255) DEFAULT NULL,
  `school_name_central` varchar(255) DEFAULT NULL,
  `school_info` int(20) DEFAULT NULL,
  `school_url` varchar(255) DEFAULT NULL,
  `school_addr` varchar(255) DEFAULT NULL,
  `school_city` varchar(100) DEFAULT NULL,
  `school_state` varchar(100) DEFAULT NULL,
  `school_zip` varchar(100) DEFAULT NULL,
  `school_phone` varchar(100) DEFAULT NULL,
  `school_fax` varchar(100) DEFAULT NULL,
  `school_status` enum('active','not_active') DEFAULT 'active',
  `fs_db` varchar(100) DEFAULT NULL,
  `fs_host` varchar(100) DEFAULT NULL,
  `fs_user` varchar(100) DEFAULT NULL,
  `fs_pass` varchar(100) DEFAULT NULL,
  `xml_url` varchar(100) DEFAULT NULL,
  `xml_templete` varchar(100) DEFAULT NULL,
  `tz_off_school` varchar(10) DEFAULT NULL,
  `tz_off_conf` varchar(10) DEFAULT NULL,
  `roster_status` varchar(10) DEFAULT NULL,
  `score_status` varchar(10) DEFAULT NULL,
  `image` varchar(128) DEFAULT NULL,
  `nces_id` varchar(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tran_user_reset_password_history`
--

DROP TABLE IF EXISTS `tran_user_reset_password_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tran_user_reset_password_history` (
  `usr_rp_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '[PK] User Sign Up History ID',
  `usr_rp_guid` varchar(50) DEFAULT NULL,
  `usr_rp_sys_datetime` datetime NOT NULL COMMENT 'User Sign Up History Datetime',
  `usr_rp_email` varchar(200) NOT NULL COMMENT 'User Sign Up History Email / UserName',
  `usr_rp_redirect_url` varchar(200) DEFAULT NULL,
  `usr_rp_confirm_status` varchar(50) DEFAULT NULL,
  `usr_rp_confirm_note` varchar(200) DEFAULT NULL,
  `usr_rp_expired_date` datetime DEFAULT NULL,
  `usr_rp_is_active` tinyint(1) DEFAULT '1' COMMENT 'Record Status (1=Active,0=InActive)',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestampi',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is  Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Log Audit ID',
  PRIMARY KEY (`usr_rp_id`)
) ENGINE=InnoDB AUTO_INCREMENT=135 DEFAULT CHARSET=utf8 COMMENT='Table - TransactionHistory of Sign Up User';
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tran_user_reset_password_history_bi` BEFORE INSERT ON `tran_user_reset_password_history` FOR EACH ROW BEGIN
	
	IF (new.usr_rp_guid IS NULL) or (length(new.usr_rp_guid)=0) THEN
		SET new.usr_rp_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
	END IF;
	SET new.sys_entry_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tran_user_reset_password_history_bu` BEFORE UPDATE ON `tran_user_reset_password_history` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tref_client_category`
--

DROP TABLE IF EXISTS `tref_client_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tref_client_category` (
  `client_category_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '[PK] Client Category ID',
  `parent_category_id` int(11) NOT NULL DEFAULT '0' COMMENT 'Parent of Client Category ID',
  `client_category_guid` varchar(50) NOT NULL COMMENT '[UK] Client Category GUID',
  `client_category_code` varchar(50) NOT NULL COMMENT '[UK] Client Category Code',
  `client_category_name` varchar(200) NOT NULL COMMENT 'Client Category Name',
  `client_category_description` varchar(500) DEFAULT NULL COMMENT 'Client Category Description',
  `client_category_is_active` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Record Status (1=Active,0=InActive)',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestampi',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is  Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Log Audit ID',
  PRIMARY KEY (`client_category_id`),
  UNIQUE KEY `client_category_guid` (`client_category_guid`),
  UNIQUE KEY `client_category_code` (`client_category_code`),
  KEY `client_category_name` (`client_category_name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8 COMMENT='Table - Reference Client Category';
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tref_client_category_bi` BEFORE INSERT ON `tref_client_category` FOR EACH ROW BEGIN
	
	IF (new.client_category_guid IS NULL) or (length(new.client_category_guid)=0) THEN
		SET new.client_category_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
	END IF;
	SET new.sys_entry_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tref_client_category_bu` BEFORE UPDATE ON `tref_client_category` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tref_user_client_prod_reg_type`
--

DROP TABLE IF EXISTS `tref_user_client_prod_reg_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tref_user_client_prod_reg_type` (
  `usr_cp_reg_type_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '[PK] User Client Product Reg. ENGINE ID',
  `usr_cp_reg_type_guid` varchar(50) NOT NULL COMMENT '[UK] User Client Product Reg. ENGINE GUID',
  `usr_cp_reg_type_code` varchar(50) NOT NULL COMMENT '[UK] User Client Product Reg. ENGINE Code',
  `usr_cp_reg_type_name` varchar(200) NOT NULL COMMENT 'User Client Product Reg. ENGINE Name',
  `usr_cp_reg_type_description` varchar(500) DEFAULT NULL COMMENT 'User Client Product Reg. ENGINE Description',
  `usr_cp_reg_type_is_active` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Record Status (1=Active,0=InActive)',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestampi',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is  Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Log Audit ID',
  PRIMARY KEY (`usr_cp_reg_type_id`),
  UNIQUE KEY `client_status_guid` (`usr_cp_reg_type_guid`),
  UNIQUE KEY `client_status_code` (`usr_cp_reg_type_code`),
  KEY `client_status_name` (`usr_cp_reg_type_name`),
  KEY `usr_cp_reg_type_code` (`usr_cp_reg_type_code`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT COMMENT='Table - Reference User Client Produck Registration Type';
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tref_user_client_prod_reg_type_bi` BEFORE INSERT ON `tref_user_client_prod_reg_type` FOR EACH ROW BEGIN
	
	IF (new.usr_cp_reg_type_guid IS NULL) or (length(new.usr_cp_reg_type_guid)=0) THEN
		SET new.usr_cp_reg_type_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
	END IF;
	SET new.sys_entry_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tref_user_client_prod_reg_type_bu` BEFORE UPDATE ON `tref_user_client_prod_reg_type` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tmst_product`
--

DROP TABLE IF EXISTS `tmst_product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tmst_product` (
  `product_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '[PK] Product ID',
  `parent_product_id` int(11) NOT NULL DEFAULT '0' COMMENT 'Parent Product ID',
  `product_current_app_id` int(11) NOT NULL COMMENT '[FK] Application ID (tmst_application.app_id)',
  `product_type_id` int(11) NOT NULL COMMENT '[FK] Product ENGINE ID (tref_product_type.product_type_id)',
  `product_guid` varchar(50) NOT NULL COMMENT '[UK] Product GUID',
  `product_code` varchar(50) NOT NULL COMMENT '[UK] Product Code',
  `product_abbr` varchar(50) NOT NULL COMMENT 'Product Abbreviation',
  `product_name` varchar(255) NOT NULL COMMENT 'Product Name',
  `product_alias` varchar(255) DEFAULT NULL COMMENT 'Product Alias',
  `product_description` varchar(255) DEFAULT NULL COMMENT 'Product Description',
  `product_version` varchar(255) DEFAULT NULL COMMENT 'Product (Last) Version',
  `product_logo` varchar(255) DEFAULT NULL COMMENT 'Product Logo File Name',
  `product_image` varchar(200) DEFAULT NULL COMMENT 'Product Image File Name',
  `product_color` varchar(10) DEFAULT NULL COMMENT 'Product Color Graphic',
  `product_info_url` varchar(255) DEFAULT NULL COMMENT 'Product URL',
  `product_status_id` int(11) NOT NULL COMMENT '[FK] Product Status ID (tref_product_status.product_status_id)',
  `product_status_note` varchar(500) DEFAULT NULL COMMENT 'Product Status Note',
  `product_sso_supported` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Product SSO is Supperted (1=Supperted, 0=UnSuppoted)',
  `product_is_publish` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Product Publish Status (1=Published, 0=UnPublish)',
  `product_is_active` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Record Status (1=Active, 0=InActive)',
  `product_show_dashboard` tinyint(1) DEFAULT NULL COMMENT 'Product Show On Dashboard Status (1=Show, 0=Hide)',
  `product_type` tinyint(1) DEFAULT NULL COMMENT 'Product Type (1=Main, 2=Support)',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestampi',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is  Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Log Audit ID',
  PRIMARY KEY (`product_id`),
  UNIQUE KEY `product_guid` (`product_guid`),
  UNIQUE KEY `product_code` (`product_code`),
  KEY `product_abbr` (`product_abbr`),
  KEY `product_name` (`product_name`),
  KEY `FK_tmst_product_tref_product_status` (`product_status_id`),
  KEY `FK_tmst_product_tref_product_type` (`product_type_id`),
  KEY `FK_tmst_product_tmst_application` (`product_current_app_id`),
  CONSTRAINT `FK_tmst_product_tmst_application` FOREIGN KEY (`product_current_app_id`) REFERENCES `tmst_application` (`app_id`),
  CONSTRAINT `FK_tmst_product_tref_product_status` FOREIGN KEY (`product_status_id`) REFERENCES `tref_product_status` (`product_status_id`),
  CONSTRAINT `FK_tmst_product_tref_product_type` FOREIGN KEY (`product_type_id`) REFERENCES `tref_product_type` (`product_type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8 COMMENT='Table - Master Product';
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tmst_product_bi` BEFORE INSERT ON `tmst_product` FOR EACH ROW BEGIN
	
	IF (new.product_guid IS NULL) OR (LENGTH(new.product_guid)=0) THEN
		SET new.product_guid = UUID();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) OR (LENGTH(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
	END IF;
	SET new.sys_entry_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_update_user IS NULL) OR (LENGTH(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user IS NULL) OR (LENGTH(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tmst_product_bu` BEFORE UPDATE ON `tmst_product` FOR EACH ROW BEGIN
   
	IF (new.sys_update_user IS NULL) OR (LENGTH(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user IS NULL) OR (LENGTH(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
	END IF;
	
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tmst_client_identifier_info`
--

DROP TABLE IF EXISTS `tmst_client_identifier_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tmst_client_identifier_info` (
  `client_id_info_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '[PK] Client Identifier Info ID',
  `client_id` bigint(20) NOT NULL COMMENT '[FK] Client ID (tmst_client.client_id)',
  `client_id_info_guid` varchar(50) NOT NULL COMMENT 'Client Identified Info GUID',
  `client_id_info_identifier_id` int(11) NOT NULL COMMENT '[FK] Table Identifier Info ID (tref_table_identifier_info.identifier_info_id)',
  `client_id_info_value` varchar(200) DEFAULT NULL COMMENT 'Client Identifier Info Value',
  `client_id_info_description` varchar(500) DEFAULT NULL COMMENT 'Client Identified Info Description',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestampi',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is  Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Log Audit ID',
  PRIMARY KEY (`client_id_info_id`),
  UNIQUE KEY `client_id_info_guid` (`client_id_info_guid`),
  KEY `FK_tmst_client_identifier_info_tmst_client` (`client_id`),
  KEY `FK_tmst_client_identifier_info_tref_table_idenfier_info` (`client_id_info_identifier_id`),
  CONSTRAINT `FK_tmst_client_identifier_info_tmst_client` FOREIGN KEY (`client_id`) REFERENCES `tmst_client` (`client_id`),
  CONSTRAINT `FK_tmst_client_identifier_info_tref_table_idenfier_info` FOREIGN KEY (`client_id_info_identifier_id`) REFERENCES `tref_table_identifier_info` (`identifier_info_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='Table - Master Client Identifier Info';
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tmst_client_identifier_info_bi` BEFORE INSERT ON `tmst_client_identifier_info` FOR EACH ROW BEGIN
	
	IF (new.client_id_info_guid IS NULL) or (length(new.client_id_info_guid)=0) THEN
		SET new.client_id_info_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
	END IF;
	SET new.sys_entry_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tmst_client_identifier_info_bu` BEFORE UPDATE ON `tmst_client_identifier_info` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tref_product_type`
--

DROP TABLE IF EXISTS `tref_product_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tref_product_type` (
  `product_type_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '[PK] Product ENGINE ID',
  `product_type_guid` varchar(50) NOT NULL COMMENT '[UK] Product ENGINE GUID',
  `product_type_code` varchar(50) NOT NULL COMMENT '[UK] Product Code',
  `product_type_name` varchar(200) NOT NULL COMMENT 'Product ENGINE Name',
  `product_type_description` varchar(500) DEFAULT NULL COMMENT 'Product ENGINE Description',
  `product_type_is_active` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Record Status (1=Active,0=InActive)',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestampi',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is  Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Log Audit ID',
  PRIMARY KEY (`product_type_id`),
  UNIQUE KEY `product_type_guid` (`product_type_guid`),
  UNIQUE KEY `product_type_code` (`product_type_code`),
  KEY `product_type_name` (`product_type_name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8 COMMENT='Table - Reference Product Type';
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tref_product_type_bi` BEFORE INSERT ON `tref_product_type` FOR EACH ROW BEGIN
	
	IF (new.product_type_guid IS NULL) or (length(new.product_type_guid)=0) THEN
		SET new.product_type_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
	END IF;
	SET new.sys_entry_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tref_product_type_bu` BEFORE UPDATE ON `tref_product_type` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tran_client_product`
--

DROP TABLE IF EXISTS `tran_client_product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tran_client_product` (
  `cp_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '[PK] Client Product ID',
  `parent_cp_id` bigint(20) NOT NULL DEFAULT '0' COMMENT 'Parent Client Product ID',
  `cp_guid` varchar(50) NOT NULL COMMENT '[UK] Client Product GUID',
  `client_id` bigint(20) NOT NULL COMMENT '[FK] Client ID (tmst_client.client_id)',
  `product_id` int(11) NOT NULL COMMENT '[FK] Product ID (tmst_product.product_id)',
  `prod_cat_id` int(11) NOT NULL DEFAULT '0' COMMENT '[FK] Product Category ID (tmst_product_category.prod_cat_id)',
  `cp_name` varchar(255) NOT NULL COMMENT 'Client Product Name',
  `cp_alias` varchar(255) DEFAULT NULL COMMENT 'Client Product Alias',
  `cp_description` varchar(500) DEFAULT NULL COMMENT 'Client Product Description',
  `cp_app_stage_id` int(11) NOT NULL COMMENT '[FK] Client Product Application Stage ID (tref_cp_app_stage.cp_app_stage_id)',
  `cp_app_stage_note` varchar(500) NOT NULL COMMENT 'Client Product Application Stage Note',
  `cp_url_1` varchar(300) NOT NULL COMMENT 'Client Product URL',
  `cp_url_1_params` varchar(500) DEFAULT NULL COMMENT 'Client Product URL Parameters',
  `cp_url_2` varchar(300) DEFAULT NULL COMMENT 'Client Product URL',
  `cp_url_2_params` varchar(500) DEFAULT NULL COMMENT 'Client Product URL Parameters',
  `cp_url_3` varchar(300) DEFAULT NULL COMMENT 'Client Product URL',
  `cp_url_3_params` varchar(500) DEFAULT NULL COMMENT 'Client Product URL Parameters',
  `cp_url_acs` varchar(300) DEFAULT NULL,
  `cp_url_acs_params` varchar(500) DEFAULT NULL,
  `cp_status_id` int(11) NOT NULL COMMENT '[FK] Client Product Status ID (tref_cp_status.cp_status_id)',
  `cp_status_note` varchar(500) DEFAULT NULL COMMENT 'Client Product Status Note',
  `cp_contact_name` varchar(100) NOT NULL COMMENT 'Client Product Contact - Name',
  `cp_contact_job_title` varchar(100) DEFAULT NULL COMMENT 'Client Product Contact - Job Title',
  `cp_contact_phone_1` varchar(100) NOT NULL COMMENT 'Client Product Contact - Phone 1',
  `cp_contact_phone_2` varchar(100) DEFAULT NULL COMMENT 'Client Product Contact - Phone 2',
  `cp_contact_email_1` varchar(100) NOT NULL COMMENT 'Client Product Contact - Email 1',
  `cp_contact_email_2` varchar(100) DEFAULT NULL COMMENT 'Client Product Contact - Email 2',
  `cp_access_type` varchar(20) DEFAULT 'acs_normal',
  `cp_is_active` tinyint(1) DEFAULT '0' COMMENT 'Record Status (1=Active, 0=InActive)',
  `sys_entry_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestampi',
  `sys_update_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is  Data Deleted',
  `sys_delete_user` varchar(100) DEFAULT NULL COMMENT '[Simple Audit] Delete User',
  `sys_delete_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Delete Timestamp',
  `sys_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '[Simple Audit] Last Modified',
  `sys_id_log_audit` bigint(20) DEFAULT NULL COMMENT '[Audit Trail ] Log Audit ID',
  PRIMARY KEY (`cp_id`),
  UNIQUE KEY `cp_guid` (`cp_guid`),
  KEY `FK_tran_client_product_tmst_client` (`client_id`),
  KEY `FK_tran_client_product_tmst_product` (`product_id`),
  KEY `FK_tran_client_product_tref_cp_status` (`cp_status_id`),
  KEY `FK_tran_client_product_tref_cp_app_stage` (`cp_app_stage_id`),
  KEY `FK_tran_client_product_tmst_product_category` (`prod_cat_id`),
  CONSTRAINT `FK_tran_client_product_tmst_client` FOREIGN KEY (`client_id`) REFERENCES `tmst_client` (`client_id`),
  CONSTRAINT `FK_tran_client_product_tmst_product` FOREIGN KEY (`product_id`) REFERENCES `tmst_product` (`product_id`),
  CONSTRAINT `FK_tran_client_product_tref_cp_app_stage` FOREIGN KEY (`cp_app_stage_id`) REFERENCES `tref_cp_app_stage` (`cp_app_stage_id`),
  CONSTRAINT `FK_tran_client_product_tref_cp_status` FOREIGN KEY (`cp_status_id`) REFERENCES `tref_cp_status` (`cp_status_id`)
) ENGINE=InnoDB AUTO_INCREMENT=340 DEFAULT CHARSET=utf8 COMMENT='Table - Transaction Client Product';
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tran_client_product_bi` BEFORE INSERT ON `tran_client_product` FOR EACH ROW BEGIN
	
	IF (new.cp_guid IS NULL) or (length(new.cp_guid)=0) THEN
		SET new.cp_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
	END IF;
	SET new.sys_entry_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tran_client_product_bu` BEFORE UPDATE ON `tran_client_product` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
	END IF;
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
  `sp_owner_id` int(11) DEFAULT NULL,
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
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Master Table - Users';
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
-- Table structure for table `tran_user_register_history`
--

DROP TABLE IF EXISTS `tran_user_register_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tran_user_register_history` (
  `usr_register_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK - User ID (Auto Increment)',
  `usr_register_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `usr_register_email` varchar(50) NOT NULL COMMENT 'User GUID',
  `usr_register_owner_uuid` varchar(50) DEFAULT NULL COMMENT 'Email',
  `usr_register_client_uuid` varchar(50) DEFAULT NULL,
  `usr_register_client_url` varchar(50) DEFAULT NULL,
  `usr_register_password` varchar(50) DEFAULT NULL,
  `usr_register_success` varchar(10) DEFAULT NULL,
  `usr_register_code` varchar(25) DEFAULT NULL,
  `usr_register_response` varchar(200) DEFAULT NULL,
  `sys_entry_user` varchar(50) DEFAULT NULL COMMENT '[Simple Audit] Entry User',
  `sys_entry_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Entry Timestamp',
  `sys_update_user` varchar(50) DEFAULT NULL COMMENT '[Simple Audit] Update User',
  `sys_update_date` timestamp NULL DEFAULT NULL COMMENT '[Simple Audit] Update Timestamp',
  `sys_soft_delete` int(1) DEFAULT '0' COMMENT '[Simple Audit] Is Data Deleted',
  PRIMARY KEY (`usr_register_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1678 DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Master Table - Users';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tmst_application`
--

DROP TABLE IF EXISTS `tmst_application`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tmst_application` (
  `app_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '[PK] Application ID',
  `app_guid` varchar(50) NOT NULL COMMENT '[UK] Application GUID',
  `app_code` varchar(50) NOT NULL COMMENT '[UK] Application Code',
  `app_name` varchar(255) NOT NULL COMMENT 'Application Name',
  `app_abbreviation` varchar(50) DEFAULT NULL COMMENT 'Application Abbreviation',
  `app_alias` varchar(255) DEFAULT NULL COMMENT 'Application Alias',
  `app_version` varchar(200) NOT NULL COMMENT 'Application Versions',
  `app_description` varchar(500) DEFAULT NULL COMMENT 'Application Description',
  `app_status_id` int(11) NOT NULL COMMENT '[FK] Application Status ID (tref_app_status.app_status_id)',
  `app_status_note` varchar(500) DEFAULT NULL COMMENT 'Application Status Note',
  `app_is_active` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Record Status (1=Active, 0=InActive)',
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
  KEY `app_guid` (`app_guid`),
  KEY `app_name` (`app_name`),
  KEY `FK_tmst_application_tref_app_status` (`app_status_id`),
  CONSTRAINT `FK_tmst_application_tref_app_status` FOREIGN KEY (`app_status_id`) REFERENCES `tref_app_status` (`app_status_id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8 COMMENT='Table - Master DWC Application (Code)';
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tmst_application_bi` BEFORE INSERT ON `tmst_application` FOR EACH ROW BEGIN
	
	IF (new.app_guid IS NULL) or (length(new.app_guid)=0) THEN
		SET new.app_guid = uuid();
	END IF;
	
	
	IF (new.sys_entry_user IS NULL) or (length(new.sys_entry_user)=0) THEN
		SET new.sys_entry_user = USER();
	END IF;
	SET new.sys_entry_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_update_user IS NULL) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
		SET new.sys_update_date = CURRENT_TIMESTAMP();
	END IF;
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `trg_tmst_application_bu` BEFORE UPDATE ON `tmst_application` FOR EACH ROW BEGIN
	
	IF (new.sys_update_user is null) or (length(new.sys_update_user)=0) THEN
		SET new.sys_update_user = USER();
	END IF;
	SET new.sys_update_date = CURRENT_TIMESTAMP();
	
	IF (new.sys_soft_delete = 1) THEN
		IF (new.sys_delete_user is null) OR (length(new.sys_delete_user)=0) THEN 
			SET new.sys_delete_user = USER();
		END IF;
		SET new.sys_delete_date = CURRENT_TIMESTAMP();
	END IF;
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

-- Dump completed on 2022-12-08 19:06:33
