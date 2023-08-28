-- MariaDB dump 10.19  Distrib 10.9.4-MariaDB, for Linux (x86_64)
--
-- Host: localhost    Database: idp_audit_beta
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

CREATE DATABASE IF NOT EXISTS `idp_audit_local`;

USE `idp_audit_local`;

--
-- Table structure for table `sys_log_access_request`
--

DROP TABLE IF EXISTS `sys_log_access_request`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_log_access_request` (
  `request_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `access_id` bigint(20) NOT NULL,
  `module` varchar(100) DEFAULT NULL,
  `method` varchar(100) DEFAULT NULL,
  `request_data` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`request_id`),
  KEY `access_id` (`access_id`),
  CONSTRAINT `sys_log_access_request_ibfk_1` FOREIGN KEY (`access_id`) REFERENCES `sys_log_access` (`log_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `sys_log_access`
--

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
  `response_status` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`log_id`)
) ENGINE=InnoDB AUTO_INCREMENT=123469 DEFAULT CHARSET=utf8;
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
) ENGINE=MyISAM AUTO_INCREMENT=51647 DEFAULT CHARSET=utf8;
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

--
-- Table structure for table `sys_log_access_response`
--

DROP TABLE IF EXISTS `sys_log_access_response`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_log_access_response` (
  `response_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `access_id` bigint(20) DEFAULT NULL,
  `success` tinyint(4) DEFAULT NULL,
  `code` varchar(50) DEFAULT NULL,
  `message` varchar(100) DEFAULT NULL,
  `response_data` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`response_id`),
  KEY `access_id` (`access_id`),
  CONSTRAINT `sys_log_access_response_ibfk_1` FOREIGN KEY (`access_id`) REFERENCES `sys_log_access` (`log_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=latin1;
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
) ENGINE=InnoDB AUTO_INCREMENT=34187 DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Master Table - Users';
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
) ENGINE=InnoDB AUTO_INCREMENT=27976 DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Master Table - Users';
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
) ENGINE=InnoDB AUTO_INCREMENT=315 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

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
) ENGINE=InnoDB AUTO_INCREMENT=1679 DEFAULT CHARSET=utf8 CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC COMMENT='Master Table - Users';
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
) ENGINE=InnoDB AUTO_INCREMENT=45330 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2022-12-08 18:47:57
