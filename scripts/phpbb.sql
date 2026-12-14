/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.20-11.8.10-MariaDB, for Linux (x86_64)
--
-- Host: localhost    Database: phpbb
-- ------------------------------------------------------
-- Server version	11.8.10-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `phpbb_acl_groups`
--

DROP TABLE IF EXISTS `phpbb_acl_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_acl_groups` (
  `group_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `forum_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `auth_option_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `auth_role_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `auth_setting` tinyint(2) NOT NULL DEFAULT 0,
  KEY `group_id` (`group_id`),
  KEY `auth_opt_id` (`auth_option_id`),
  KEY `auth_role_id` (`auth_role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_acl_groups`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_acl_groups` WRITE;
/*!40000 ALTER TABLE `phpbb_acl_groups` DISABLE KEYS */;
INSERT INTO `phpbb_acl_groups` VALUES
(1,0,91,0,1),
(1,0,100,0,1),
(1,0,119,0,1),
(5,0,0,5,0),
(5,0,0,1,0),
(2,0,0,6,0),
(3,0,0,6,0),
(4,0,0,5,0),
(4,0,0,10,0),
(1,1,0,17,0),
(2,1,0,17,0),
(3,1,0,17,0),
(6,1,0,17,0),
(1,2,0,17,0),
(2,2,0,15,0),
(3,2,0,15,0),
(4,2,0,21,0),
(5,2,0,14,0),
(5,2,0,10,0),
(6,2,0,19,0),
(7,0,0,23,0),
(7,2,0,24,0),
(1,8,0,17,0),
(2,8,0,15,0),
(3,8,0,15,0),
(4,8,0,21,0),
(5,8,0,14,0),
(5,8,0,10,0),
(6,8,0,19,0),
(7,8,0,24,0),
(1,3,0,17,0),
(2,3,0,17,0),
(3,3,0,17,0),
(6,3,0,17,0),
(1,7,0,17,0),
(2,7,0,15,0),
(3,7,0,15,0),
(4,7,0,21,0),
(5,7,0,14,0),
(5,7,0,10,0),
(6,7,0,19,0),
(7,7,0,24,0),
(1,5,0,17,0),
(2,5,0,15,0),
(3,5,0,15,0),
(4,5,0,21,0),
(5,5,0,14,0),
(5,5,0,10,0),
(6,5,0,19,0),
(7,5,0,24,0),
(1,4,0,17,0),
(2,4,0,15,0),
(3,4,0,15,0),
(4,4,0,21,0),
(5,4,0,14,0),
(5,4,0,10,0),
(6,4,0,19,0),
(7,4,0,24,0),
(1,6,0,17,0),
(2,6,0,15,0),
(3,6,0,15,0),
(4,6,0,21,0),
(5,6,0,14,0),
(5,6,0,10,0),
(6,6,0,19,0),
(7,6,0,24,0),
(1,9,0,17,0),
(2,9,0,15,0),
(3,9,0,15,0),
(4,9,0,21,0),
(5,9,0,14,0),
(5,9,0,10,0),
(6,9,0,19,0),
(7,9,0,24,0),
(1,10,0,17,0),
(2,10,0,15,0),
(3,10,0,15,0),
(4,10,0,21,0),
(5,10,0,14,0),
(5,10,0,10,0),
(6,10,0,19,0),
(7,10,0,24,0),
(1,11,0,17,0),
(2,11,0,15,0),
(3,11,0,15,0),
(4,11,0,21,0),
(5,11,0,14,0),
(5,11,0,10,0),
(6,11,0,19,0),
(7,11,0,24,0),
(5,0,131,0,1);
/*!40000 ALTER TABLE `phpbb_acl_groups` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_acl_options`
--

DROP TABLE IF EXISTS `phpbb_acl_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_acl_options` (
  `auth_option_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT,
  `auth_option` varchar(50) NOT NULL DEFAULT '',
  `is_global` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `is_local` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `founder_only` tinyint(1) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`auth_option_id`),
  UNIQUE KEY `auth_option` (`auth_option`)
) ENGINE=InnoDB AUTO_INCREMENT=136 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_acl_options`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_acl_options` WRITE;
/*!40000 ALTER TABLE `phpbb_acl_options` DISABLE KEYS */;
INSERT INTO `phpbb_acl_options` VALUES
(1,'f_',0,1,0),
(2,'f_announce',0,1,0),
(3,'f_announce_global',0,1,0),
(4,'f_attach',0,1,0),
(5,'f_bbcode',0,1,0),
(6,'f_bump',0,1,0),
(7,'f_delete',0,1,0),
(8,'f_download',0,1,0),
(9,'f_edit',0,1,0),
(10,'f_email',0,1,0),
(11,'f_flash',0,1,0),
(12,'f_icons',0,1,0),
(13,'f_ignoreflood',0,1,0),
(14,'f_img',0,1,0),
(15,'f_list',0,1,0),
(16,'f_list_topics',0,1,0),
(17,'f_noapprove',0,1,0),
(18,'f_poll',0,1,0),
(19,'f_post',0,1,0),
(20,'f_postcount',0,1,0),
(21,'f_print',0,1,0),
(22,'f_read',0,1,0),
(23,'f_reply',0,1,0),
(24,'f_report',0,1,0),
(25,'f_search',0,1,0),
(26,'f_sigs',0,1,0),
(27,'f_smilies',0,1,0),
(28,'f_sticky',0,1,0),
(29,'f_subscribe',0,1,0),
(30,'f_user_lock',0,1,0),
(31,'f_vote',0,1,0),
(32,'f_votechg',0,1,0),
(33,'f_softdelete',0,1,0),
(34,'m_',1,1,0),
(35,'m_approve',1,1,0),
(36,'m_chgposter',1,1,0),
(37,'m_delete',1,1,0),
(38,'m_edit',1,1,0),
(39,'m_info',1,1,0),
(40,'m_lock',1,1,0),
(41,'m_merge',1,1,0),
(42,'m_move',1,1,0),
(43,'m_report',1,1,0),
(44,'m_split',1,1,0),
(45,'m_softdelete',1,1,0),
(46,'m_ban',1,0,0),
(47,'m_pm_report',1,0,0),
(48,'m_warn',1,0,0),
(49,'a_',1,0,0),
(50,'a_aauth',1,0,0),
(51,'a_attach',1,0,0),
(52,'a_authgroups',1,0,0),
(53,'a_authusers',1,0,0),
(54,'a_backup',1,0,0),
(55,'a_ban',1,0,0),
(56,'a_bbcode',1,0,0),
(57,'a_board',1,0,0),
(58,'a_bots',1,0,0),
(59,'a_clearlogs',1,0,0),
(60,'a_email',1,0,0),
(61,'a_extensions',1,0,0),
(62,'a_fauth',1,0,0),
(63,'a_forum',1,0,0),
(64,'a_forumadd',1,0,0),
(65,'a_forumdel',1,0,0),
(66,'a_group',1,0,0),
(67,'a_groupadd',1,0,0),
(68,'a_groupdel',1,0,0),
(69,'a_icons',1,0,0),
(70,'a_jabber',1,0,0),
(71,'a_language',1,0,0),
(72,'a_mauth',1,0,0),
(73,'a_modules',1,0,0),
(74,'a_names',1,0,0),
(75,'a_phpinfo',1,0,0),
(76,'a_profile',1,0,0),
(77,'a_prune',1,0,0),
(78,'a_ranks',1,0,0),
(79,'a_reasons',1,0,0),
(80,'a_roles',1,0,0),
(81,'a_search',1,0,0),
(82,'a_server',1,0,0),
(83,'a_styles',1,0,0),
(84,'a_switchperm',1,0,0),
(85,'a_uauth',1,0,0),
(86,'a_user',1,0,0),
(87,'a_userdel',1,0,0),
(88,'a_viewauth',1,0,0),
(89,'a_viewlogs',1,0,0),
(90,'a_words',1,0,0),
(91,'u_',1,0,0),
(92,'u_attach',1,0,0),
(93,'u_chgavatar',1,0,0),
(94,'u_chgcensors',1,0,0),
(95,'u_chgemail',1,0,0),
(96,'u_chggrp',1,0,0),
(97,'u_chgname',1,0,0),
(98,'u_chgpasswd',1,0,0),
(99,'u_chgprofileinfo',1,0,0),
(100,'u_download',1,0,0),
(101,'u_emoji',1,0,0),
(102,'u_hideonline',1,0,0),
(103,'u_ignoreflood',1,0,0),
(104,'u_masspm',1,0,0),
(105,'u_masspm_group',1,0,0),
(106,'u_pm_attach',1,0,0),
(107,'u_pm_bbcode',1,0,0),
(108,'u_pm_delete',1,0,0),
(109,'u_pm_download',1,0,0),
(110,'u_pm_edit',1,0,0),
(111,'u_pm_emailpm',1,0,0),
(112,'u_pm_flash',1,0,0),
(113,'u_pm_forward',1,0,0),
(114,'u_pm_img',1,0,0),
(115,'u_pm_printpm',1,0,0),
(116,'u_pm_smilies',1,0,0),
(117,'u_readpm',1,0,0),
(118,'u_savedrafts',1,0,0),
(119,'u_search',1,0,0),
(120,'u_sendemail',1,0,0),
(121,'u_sendim',1,0,0),
(122,'u_sendpm',1,0,0),
(123,'u_sig',1,0,0),
(124,'u_viewonline',1,0,0),
(125,'u_viewprofile',1,0,0),
(131,'a_link_accounts',1,0,0),
(132,'u_post_as_account',1,0,0),
(133,'u_view_other_users_linked_accounts',1,0,0),
(134,'u_link_accounts',1,0,0),
(135,'u_switch_accounts',1,0,0);
/*!40000 ALTER TABLE `phpbb_acl_options` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_acl_roles`
--

DROP TABLE IF EXISTS `phpbb_acl_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_acl_roles` (
  `role_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT,
  `role_name` varchar(255) NOT NULL DEFAULT '',
  `role_description` text NOT NULL,
  `role_type` varchar(10) NOT NULL DEFAULT '',
  `role_order` smallint(4) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`role_id`),
  KEY `role_type` (`role_type`),
  KEY `role_order` (`role_order`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_acl_roles`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_acl_roles` WRITE;
/*!40000 ALTER TABLE `phpbb_acl_roles` DISABLE KEYS */;
INSERT INTO `phpbb_acl_roles` VALUES
(1,'ROLE_ADMIN_STANDARD','ROLE_DESCRIPTION_ADMIN_STANDARD','a_',1),
(2,'ROLE_ADMIN_FORUM','ROLE_DESCRIPTION_ADMIN_FORUM','a_',3),
(3,'ROLE_ADMIN_USERGROUP','ROLE_DESCRIPTION_ADMIN_USERGROUP','a_',4),
(4,'ROLE_ADMIN_FULL','ROLE_DESCRIPTION_ADMIN_FULL','a_',2),
(5,'ROLE_USER_FULL','ROLE_DESCRIPTION_USER_FULL','u_',3),
(6,'ROLE_USER_STANDARD','ROLE_DESCRIPTION_USER_STANDARD','u_',1),
(7,'ROLE_USER_LIMITED','ROLE_DESCRIPTION_USER_LIMITED','u_',2),
(8,'ROLE_USER_NOPM','ROLE_DESCRIPTION_USER_NOPM','u_',4),
(9,'ROLE_USER_NOAVATAR','ROLE_DESCRIPTION_USER_NOAVATAR','u_',5),
(10,'ROLE_MOD_FULL','ROLE_DESCRIPTION_MOD_FULL','m_',3),
(11,'ROLE_MOD_STANDARD','ROLE_DESCRIPTION_MOD_STANDARD','m_',1),
(12,'ROLE_MOD_SIMPLE','ROLE_DESCRIPTION_MOD_SIMPLE','m_',2),
(13,'ROLE_MOD_QUEUE','ROLE_DESCRIPTION_MOD_QUEUE','m_',4),
(14,'ROLE_FORUM_FULL','ROLE_DESCRIPTION_FORUM_FULL','f_',7),
(15,'ROLE_FORUM_STANDARD','ROLE_DESCRIPTION_FORUM_STANDARD','f_',5),
(16,'ROLE_FORUM_NOACCESS','ROLE_DESCRIPTION_FORUM_NOACCESS','f_',1),
(17,'ROLE_FORUM_READONLY','ROLE_DESCRIPTION_FORUM_READONLY','f_',2),
(18,'ROLE_FORUM_LIMITED','ROLE_DESCRIPTION_FORUM_LIMITED','f_',3),
(19,'ROLE_FORUM_BOT','ROLE_DESCRIPTION_FORUM_BOT','f_',9),
(20,'ROLE_FORUM_ONQUEUE','ROLE_DESCRIPTION_FORUM_ONQUEUE','f_',8),
(21,'ROLE_FORUM_POLLS','ROLE_DESCRIPTION_FORUM_POLLS','f_',6),
(22,'ROLE_FORUM_LIMITED_POLLS','ROLE_DESCRIPTION_FORUM_LIMITED_POLLS','f_',4),
(23,'ROLE_USER_NEW_MEMBER','ROLE_DESCRIPTION_USER_NEW_MEMBER','u_',6),
(24,'ROLE_FORUM_NEW_MEMBER','ROLE_DESCRIPTION_FORUM_NEW_MEMBER','f_',10);
/*!40000 ALTER TABLE `phpbb_acl_roles` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_acl_roles_data`
--

DROP TABLE IF EXISTS `phpbb_acl_roles_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_acl_roles_data` (
  `role_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `auth_option_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `auth_setting` tinyint(2) NOT NULL DEFAULT 0,
  PRIMARY KEY (`role_id`,`auth_option_id`),
  KEY `ath_op_id` (`auth_option_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_acl_roles_data`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_acl_roles_data` WRITE;
/*!40000 ALTER TABLE `phpbb_acl_roles_data` DISABLE KEYS */;
INSERT INTO `phpbb_acl_roles_data` VALUES
(1,49,1),
(1,51,1),
(1,52,1),
(1,53,1),
(1,55,1),
(1,56,1),
(1,57,1),
(1,61,1),
(1,62,1),
(1,63,1),
(1,64,1),
(1,65,1),
(1,66,1),
(1,67,1),
(1,68,1),
(1,69,1),
(1,72,1),
(1,74,1),
(1,76,1),
(1,77,1),
(1,78,1),
(1,79,1),
(1,85,1),
(1,86,1),
(1,87,1),
(1,88,1),
(1,89,1),
(1,90,1),
(1,131,1),
(1,133,1),
(2,49,1),
(2,52,1),
(2,53,1),
(2,62,1),
(2,63,1),
(2,64,1),
(2,65,1),
(2,72,1),
(2,77,1),
(2,85,1),
(2,88,1),
(2,89,1),
(3,49,1),
(3,52,1),
(3,53,1),
(3,55,1),
(3,66,1),
(3,67,1),
(3,68,1),
(3,78,1),
(3,85,1),
(3,86,1),
(3,88,1),
(3,89,1),
(3,131,1),
(3,133,1),
(4,49,1),
(4,50,1),
(4,51,1),
(4,52,1),
(4,53,1),
(4,54,1),
(4,55,1),
(4,56,1),
(4,57,1),
(4,58,1),
(4,59,1),
(4,60,1),
(4,61,1),
(4,62,1),
(4,63,1),
(4,64,1),
(4,65,1),
(4,66,1),
(4,67,1),
(4,68,1),
(4,69,1),
(4,70,1),
(4,71,1),
(4,72,1),
(4,73,1),
(4,74,1),
(4,75,1),
(4,76,1),
(4,77,1),
(4,78,1),
(4,79,1),
(4,80,1),
(4,81,1),
(4,82,1),
(4,83,1),
(4,84,1),
(4,85,1),
(4,86,1),
(4,87,1),
(4,88,1),
(4,89,1),
(4,90,1),
(4,131,1),
(4,133,1),
(5,91,1),
(5,92,1),
(5,93,1),
(5,94,1),
(5,95,1),
(5,96,1),
(5,97,1),
(5,98,1),
(5,99,1),
(5,100,1),
(5,101,1),
(5,102,1),
(5,103,1),
(5,104,1),
(5,105,1),
(5,106,1),
(5,107,1),
(5,108,1),
(5,109,1),
(5,110,1),
(5,111,1),
(5,112,1),
(5,113,1),
(5,114,1),
(5,115,1),
(5,116,1),
(5,117,1),
(5,118,1),
(5,119,1),
(5,120,1),
(5,121,1),
(5,122,1),
(5,123,1),
(5,124,1),
(5,125,1),
(5,133,1),
(6,91,1),
(6,92,1),
(6,93,1),
(6,94,1),
(6,95,1),
(6,98,1),
(6,99,1),
(6,100,1),
(6,101,1),
(6,102,1),
(6,104,1),
(6,105,1),
(6,106,1),
(6,107,1),
(6,108,1),
(6,109,1),
(6,110,1),
(6,111,1),
(6,114,1),
(6,115,1),
(6,116,1),
(6,117,1),
(6,118,1),
(6,119,1),
(6,120,1),
(6,121,1),
(6,122,1),
(6,123,1),
(6,125,1),
(6,132,1),
(6,134,1),
(6,135,1),
(7,91,1),
(7,93,1),
(7,94,1),
(7,95,1),
(7,98,1),
(7,99,1),
(7,100,1),
(7,101,1),
(7,102,1),
(7,107,1),
(7,108,1),
(7,109,1),
(7,110,1),
(7,113,1),
(7,114,1),
(7,115,1),
(7,116,1),
(7,117,1),
(7,122,1),
(7,123,1),
(7,125,1),
(8,91,1),
(8,93,1),
(8,94,1),
(8,95,1),
(8,98,1),
(8,100,1),
(8,102,1),
(8,104,0),
(8,105,0),
(8,117,0),
(8,122,0),
(8,123,1),
(8,125,1),
(9,91,1),
(9,93,0),
(9,94,1),
(9,95,1),
(9,98,1),
(9,99,1),
(9,100,1),
(9,101,1),
(9,102,1),
(9,107,1),
(9,108,1),
(9,109,1),
(9,110,1),
(9,113,1),
(9,114,1),
(9,115,1),
(9,116,1),
(9,117,1),
(9,122,1),
(9,123,1),
(9,125,1),
(10,34,1),
(10,35,1),
(10,36,1),
(10,37,1),
(10,38,1),
(10,39,1),
(10,40,1),
(10,41,1),
(10,42,1),
(10,43,1),
(10,44,1),
(10,45,1),
(10,46,1),
(10,47,1),
(10,48,1),
(10,133,1),
(11,34,1),
(11,35,1),
(11,37,1),
(11,38,1),
(11,39,1),
(11,40,1),
(11,41,1),
(11,42,1),
(11,43,1),
(11,44,1),
(11,45,1),
(11,47,1),
(11,48,1),
(11,133,1),
(12,34,1),
(12,37,1),
(12,38,1),
(12,39,1),
(12,43,1),
(12,45,1),
(12,47,1),
(13,34,1),
(13,35,1),
(13,38,1),
(14,1,1),
(14,2,1),
(14,3,1),
(14,4,1),
(14,5,1),
(14,6,1),
(14,7,1),
(14,8,1),
(14,9,1),
(14,10,1),
(14,11,1),
(14,12,1),
(14,13,1),
(14,14,1),
(14,15,1),
(14,16,1),
(14,17,1),
(14,18,1),
(14,19,1),
(14,20,1),
(14,21,1),
(14,22,1),
(14,23,1),
(14,24,1),
(14,25,1),
(14,26,1),
(14,27,1),
(14,28,1),
(14,29,1),
(14,30,1),
(14,31,1),
(14,32,1),
(14,33,1),
(15,1,1),
(15,4,1),
(15,5,1),
(15,6,1),
(15,7,1),
(15,8,1),
(15,9,1),
(15,10,1),
(15,12,1),
(15,14,1),
(15,15,1),
(15,16,1),
(15,17,1),
(15,19,1),
(15,20,1),
(15,21,1),
(15,22,1),
(15,23,1),
(15,24,1),
(15,25,1),
(15,26,1),
(15,27,1),
(15,29,1),
(15,31,1),
(15,32,1),
(15,33,1),
(16,1,0),
(17,1,1),
(17,8,1),
(17,15,1),
(17,16,1),
(17,21,1),
(17,22,1),
(17,25,1),
(17,29,1),
(18,1,1),
(18,5,1),
(18,8,1),
(18,9,1),
(18,10,1),
(18,14,1),
(18,15,1),
(18,16,1),
(18,17,1),
(18,19,1),
(18,20,1),
(18,21,1),
(18,22,1),
(18,23,1),
(18,24,1),
(18,25,1),
(18,26,1),
(18,27,1),
(18,29,1),
(18,31,1),
(18,33,1),
(19,1,1),
(19,8,1),
(19,15,1),
(19,16,1),
(19,21,1),
(19,22,1),
(20,1,1),
(20,4,1),
(20,5,1),
(20,8,1),
(20,9,1),
(20,10,1),
(20,14,1),
(20,15,1),
(20,16,1),
(20,17,0),
(20,19,1),
(20,20,1),
(20,21,1),
(20,22,1),
(20,23,1),
(20,24,1),
(20,25,1),
(20,26,1),
(20,27,1),
(20,29,1),
(20,31,1),
(20,33,1),
(21,1,1),
(21,4,1),
(21,5,1),
(21,6,1),
(21,7,1),
(21,8,1),
(21,9,1),
(21,10,1),
(21,12,1),
(21,14,1),
(21,15,1),
(21,16,1),
(21,17,1),
(21,18,1),
(21,19,1),
(21,20,1),
(21,21,1),
(21,22,1),
(21,23,1),
(21,24,1),
(21,25,1),
(21,26,1),
(21,27,1),
(21,29,1),
(21,31,1),
(21,32,1),
(21,33,1),
(22,1,1),
(22,5,1),
(22,8,1),
(22,9,1),
(22,10,1),
(22,14,1),
(22,15,1),
(22,16,1),
(22,17,1),
(22,18,1),
(22,19,1),
(22,20,1),
(22,21,1),
(22,22,1),
(22,23,1),
(22,24,1),
(22,25,1),
(22,26,1),
(22,27,1),
(22,29,1),
(22,31,1),
(22,33,1),
(23,99,0),
(23,104,0),
(23,105,0),
(23,122,0),
(24,17,0);
/*!40000 ALTER TABLE `phpbb_acl_roles_data` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_acl_users`
--

DROP TABLE IF EXISTS `phpbb_acl_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_acl_users` (
  `user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `forum_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `auth_option_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `auth_role_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `auth_setting` tinyint(2) NOT NULL DEFAULT 0,
  KEY `user_id` (`user_id`),
  KEY `auth_option_id` (`auth_option_id`),
  KEY `auth_role_id` (`auth_role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_acl_users`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_acl_users` WRITE;
/*!40000 ALTER TABLE `phpbb_acl_users` DISABLE KEYS */;
INSERT INTO `phpbb_acl_users` VALUES
(2,0,0,5,0);
/*!40000 ALTER TABLE `phpbb_acl_users` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_attachments`
--

DROP TABLE IF EXISTS `phpbb_attachments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_attachments` (
  `attach_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `post_msg_id` int(10) unsigned NOT NULL DEFAULT 0,
  `topic_id` int(10) unsigned NOT NULL DEFAULT 0,
  `in_message` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `poster_id` int(10) unsigned NOT NULL DEFAULT 0,
  `is_orphan` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `physical_filename` varchar(255) NOT NULL DEFAULT '',
  `real_filename` varchar(255) NOT NULL DEFAULT '',
  `download_count` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `attach_comment` text NOT NULL,
  `extension` varchar(100) NOT NULL DEFAULT '',
  `mimetype` varchar(100) NOT NULL DEFAULT '',
  `filesize` int(20) unsigned NOT NULL DEFAULT 0,
  `filetime` int(11) unsigned NOT NULL DEFAULT 0,
  `thumbnail` tinyint(1) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`attach_id`),
  KEY `filetime` (`filetime`),
  KEY `post_msg_id` (`post_msg_id`),
  KEY `topic_id` (`topic_id`),
  KEY `poster_id` (`poster_id`),
  KEY `is_orphan` (`is_orphan`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_attachments`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_attachments` WRITE;
/*!40000 ALTER TABLE `phpbb_attachments` DISABLE KEYS */;
INSERT INTO `phpbb_attachments` VALUES
(5,0,0,0,85,1,'85_b8678c0a322b63967509850c0e4c07bd','20261129_123505.jpg',0,'','jpg','image/jpeg',2352075,1776109183,1),
(6,0,0,0,85,1,'85_e05c503a51527b6c3992878402fca29d','20261129_123616.jpg',0,'','jpg','image/jpeg',2248645,1776109195,1),
(29,67,20,0,85,0,'2_a52bc1817a6ceb64c6b0a1ce524e84dc','20261129_123505.jpg',7,'','jpg','image/jpeg',2355977,1797123085,1),
(30,67,20,0,85,0,'2_32067cb397b571d3fd95628230db5271','20261129_123616.jpg',7,'','jpg','image/jpeg',2252795,1797123085,1);
/*!40000 ALTER TABLE `phpbb_attachments` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_banlist`
--

DROP TABLE IF EXISTS `phpbb_banlist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_banlist` (
  `ban_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `ban_userid` int(10) unsigned NOT NULL DEFAULT 0,
  `ban_ip` varchar(40) NOT NULL DEFAULT '',
  `ban_email` varchar(100) NOT NULL DEFAULT '',
  `ban_start` int(11) unsigned NOT NULL DEFAULT 0,
  `ban_end` int(11) unsigned NOT NULL DEFAULT 0,
  `ban_exclude` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `ban_reason` varchar(255) NOT NULL DEFAULT '',
  `ban_give_reason` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`ban_id`),
  KEY `ban_end` (`ban_end`),
  KEY `ban_user` (`ban_userid`,`ban_exclude`),
  KEY `ban_email` (`ban_email`,`ban_exclude`),
  KEY `ban_ip` (`ban_ip`,`ban_exclude`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_banlist`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_banlist` WRITE;
/*!40000 ALTER TABLE `phpbb_banlist` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_banlist` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_bbcodes`
--

DROP TABLE IF EXISTS `phpbb_bbcodes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_bbcodes` (
  `bbcode_id` smallint(4) unsigned NOT NULL DEFAULT 0,
  `bbcode_tag` varchar(16) NOT NULL DEFAULT '',
  `bbcode_helpline` text NOT NULL,
  `display_on_posting` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `bbcode_match` text NOT NULL,
  `bbcode_tpl` mediumtext NOT NULL,
  `first_pass_match` mediumtext NOT NULL,
  `first_pass_replace` mediumtext NOT NULL,
  `second_pass_match` mediumtext NOT NULL,
  `second_pass_replace` mediumtext NOT NULL,
  PRIMARY KEY (`bbcode_id`),
  KEY `display_on_post` (`display_on_posting`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_bbcodes`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_bbcodes` WRITE;
/*!40000 ALTER TABLE `phpbb_bbcodes` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_bbcodes` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_bookmarks`
--

DROP TABLE IF EXISTS `phpbb_bookmarks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_bookmarks` (
  `topic_id` int(10) unsigned NOT NULL DEFAULT 0,
  `user_id` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`topic_id`,`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_bookmarks`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_bookmarks` WRITE;
/*!40000 ALTER TABLE `phpbb_bookmarks` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_bookmarks` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_bots`
--

DROP TABLE IF EXISTS `phpbb_bots`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_bots` (
  `bot_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `bot_active` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `bot_name` varchar(255) NOT NULL DEFAULT '',
  `user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `bot_agent` varchar(255) NOT NULL DEFAULT '',
  `bot_ip` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`bot_id`),
  KEY `bot_active` (`bot_active`)
) ENGINE=InnoDB AUTO_INCREMENT=82 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_bots`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_bots` WRITE;
/*!40000 ALTER TABLE `phpbb_bots` DISABLE KEYS */;
INSERT INTO `phpbb_bots` VALUES
(1,1,'AdsBot [Google]',3,'AdsBot-Google',''),
(2,1,'Ahrefs [Bot]',4,'AhrefsBot/',''),
(3,1,'Alexa [Bot]',5,'ia_archiver',''),
(4,1,'Alta Vista [Bot]',6,'Scooter/',''),
(5,1,'Amazon [Bot]',7,'Amazonbot/',''),
(6,1,'Ask Jeeves [Bot]',8,'Ask Jeeves',''),
(7,1,'Baidu [Spider]',9,'Baiduspider',''),
(8,1,'Bing [Bot]',10,'bingbot/',''),
(9,1,'DuckDuckGo [Bot]',11,'DuckDuckBot/',''),
(10,1,'Exabot [Bot]',12,'Exabot/',''),
(11,1,'FAST Enterprise [Crawler]',13,'FAST Enterprise Crawler',''),
(12,1,'FAST WebCrawler [Crawler]',14,'FAST-WebCrawler/',''),
(13,1,'Francis [Bot]',15,'http://www.neomo.de/',''),
(14,1,'Gigabot [Bot]',16,'Gigabot/',''),
(15,1,'Google Adsense [Bot]',17,'Mediapartners-Google',''),
(16,1,'Google Desktop',18,'Google Desktop',''),
(17,1,'Google Feedfetcher',19,'Feedfetcher-Google',''),
(18,1,'Google [Bot]',20,'Googlebot',''),
(19,1,'Heise IT-Markt [Crawler]',21,'heise-IT-Markt-Crawler',''),
(20,1,'Heritrix [Crawler]',22,'heritrix/1.',''),
(21,1,'IBM Research [Bot]',23,'ibm.com/cs/crawler',''),
(22,1,'ICCrawler - ICjobs',24,'ICCrawler - ICjobs',''),
(23,1,'ichiro [Crawler]',25,'ichiro/',''),
(24,1,'Majestic-12 [Bot]',26,'MJ12bot/',''),
(25,1,'Metager [Bot]',27,'MetagerBot/',''),
(26,1,'MSN NewsBlogs',28,'msnbot-NewsBlogs/',''),
(27,1,'MSN [Bot]',29,'msnbot/',''),
(28,1,'MSNbot Media',30,'msnbot-media/',''),
(29,1,'NG-Search [Bot]',31,'NG-Search/',''),
(30,1,'Nutch [Bot]',32,'http://lucene.apache.org/nutch/',''),
(31,1,'Nutch/CVS [Bot]',33,'NutchCVS/',''),
(32,1,'OmniExplorer [Bot]',34,'OmniExplorer_Bot/',''),
(33,1,'Online link [Validator]',35,'online link validator',''),
(34,1,'psbot [Picsearch]',36,'psbot/0',''),
(35,1,'Seekport [Bot]',37,'Seekbot/',''),
(36,1,'Semrush [Bot]',38,'SemrushBot/',''),
(37,1,'Sensis [Crawler]',39,'Sensis Web Crawler',''),
(38,1,'SEO Crawler',40,'SEO search Crawler/',''),
(39,1,'Seoma [Crawler]',41,'Seoma [SEO Crawler]',''),
(40,1,'SEOSearch [Crawler]',42,'SEOsearch/',''),
(41,1,'Snappy [Bot]',43,'Snappy/1.1 ( http://www.urltrends.com/ )',''),
(42,1,'Steeler [Crawler]',44,'http://www.tkl.iis.u-tokyo.ac.jp/~crawler/',''),
(43,1,'Synoo [Bot]',45,'SynooBot/',''),
(44,1,'Telekom [Bot]',46,'crawleradmin.t-info@telekom.de',''),
(45,1,'TurnitinBot [Bot]',47,'TurnitinBot/',''),
(46,1,'Voyager [Bot]',48,'voyager/',''),
(47,1,'W3 [Sitesearch]',49,'W3 SiteSearch Crawler',''),
(48,1,'W3C [Linkcheck]',50,'W3C-checklink/',''),
(49,1,'W3C [Validator]',51,'W3C_*Validator',''),
(50,1,'WiseNut [Bot]',52,'http://www.WISEnutbot.com',''),
(51,1,'YaCy [Bot]',53,'yacybot',''),
(52,1,'Yahoo MMCrawler [Bot]',54,'Yahoo-MMCrawler/',''),
(53,1,'Yahoo Slurp [Bot]',55,'Yahoo! DE Slurp',''),
(54,1,'Yahoo [Bot]',56,'Yahoo! Slurp',''),
(55,1,'YahooSeeker [Bot]',57,'YahooSeeker/',''),
(56,1,'OAI-SearchBot [Bot]',58,'OAI-SearchBot/',''),
(57,1,'OAI-AdsBot [Bot]',59,'OAI-AdsBot/',''),
(58,1,'GPTBot [Bot]',60,'GPTBot/',''),
(59,1,'ChatGPT-User [Bot]',61,'ChatGPT-User/',''),
(60,1,'ClaudeBot [Bot]',62,'ClaudeBot/',''),
(61,1,'Claude-User [Bot]',63,'Claude-User/',''),
(62,1,'Claude-SearchBot [Bot]',64,'Claude-SearchBot/',''),
(63,1,'Claude-Web [Bot]',65,'Claude-Web/',''),
(64,1,'Google-Extended [Bot]',66,'Google-Extended',''),
(65,1,'Google-CloudVertexBot [Bot]',67,'Google-CloudVertexBot/',''),
(66,1,'FacebookBot [Bot]',68,'FacebookBot/',''),
(67,1,'FacebookExternalHit [Bot]',69,'facebookexternalhit/',''),
(68,1,'Meta-ExternalAgent [Bot]',70,'meta-externalagent/',''),
(69,1,'Meta-ExternalAds [Bot]',71,'meta-externalads/',''),
(70,1,'Meta-ExternalFetcher [Bot]',72,'meta-externalfetcher/',''),
(71,1,'Meta-WebIndexer [Bot]',73,'meta-webindexer/',''),
(72,1,'PerplexityBot [Bot]',74,'PerplexityBot/',''),
(73,1,'Perplexity-User [Bot]',75,'Perplexity-User',''),
(74,1,'Bytespider [Bot]',76,'Bytespider',''),
(75,1,'TikTokSpider [Bot]',77,'TikTokSpider',''),
(76,1,'Applebot [Bot]',78,'Applebot/',''),
(77,1,'Applebot-Extended [Bot]',79,'Applebot-Extended',''),
(78,1,'Cohere [Bot]',80,'cohere-ai',''),
(79,1,'Cohere Training Crawler [Bot]',81,'cohere-training-data-crawler',''),
(80,1,'Diffbot [Bot]',82,'Diffbot',''),
(81,1,'CCBot [Bot]',83,'CCBot/','');
/*!40000 ALTER TABLE `phpbb_bots` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_config`
--

DROP TABLE IF EXISTS `phpbb_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_config` (
  `config_name` varchar(255) NOT NULL DEFAULT '',
  `config_value` varchar(255) NOT NULL DEFAULT '',
  `is_dynamic` tinyint(1) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`config_name`),
  KEY `is_dynamic` (`is_dynamic`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_config`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_config` WRITE;
/*!40000 ALTER TABLE `phpbb_config` DISABLE KEYS */;
INSERT INTO `phpbb_config` VALUES
('active_sessions','0',0),
('allow_attachments','1',0),
('allow_autologin','1',0),
('allow_avatar','1',0),
('allow_avatar_gravatar','0',0),
('allow_avatar_local','0',0),
('allow_avatar_remote','0',0),
('allow_avatar_remote_upload','0',0),
('allow_avatar_upload','1',0),
('allow_bbcode','1',0),
('allow_birthdays','1',0),
('allow_board_notifications','1',0),
('allow_bookmarks','1',0),
('allow_cdn','0',0),
('allow_emailreuse','1',0),
('allow_forum_notify','1',0),
('allow_live_searches','1',0),
('allow_mass_pm','1',0),
('allow_name_chars','USERNAME_CHARS_ANY',0),
('allow_namechange','0',0),
('allow_nocensors','0',0),
('allow_password_reset','1',0),
('allow_pm_attach','0',0),
('allow_pm_report','1',0),
('allow_post_flash','1',0),
('allow_post_links','1',0),
('allow_privmsg','1',0),
('allow_quick_reply','1',0),
('allow_sig','1',0),
('allow_sig_bbcode','1',0),
('allow_sig_flash','0',0),
('allow_sig_img','1',0),
('allow_sig_links','1',0),
('allow_sig_pm','1',0),
('allow_sig_smilies','1',0),
('allow_smilies','1',0),
('allow_topic_notify','1',0),
('allowed_schemes_links','http,https,ftp',0),
('assets_version','97',0),
('attachment_quota','10510925824',0),
('auth_bbcode_pm','1',0),
('auth_flash_pm','0',0),
('auth_img_pm','1',0),
('auth_method','db',0),
('auth_oauth_bitly_key','',0),
('auth_oauth_bitly_secret','',0),
('auth_oauth_facebook_key','',0),
('auth_oauth_facebook_secret','',0),
('auth_oauth_google_key','',0),
('auth_oauth_google_secret','',0),
('auth_oauth_twitter_key','',0),
('auth_oauth_twitter_secret','',0),
('auth_smilies_pm','1',0),
('avatar_filesize','6144',0),
('avatar_gallery_path','images/avatars/gallery',0),
('avatar_max_height','90',0),
('avatar_max_width','90',0),
('avatar_min_height','20',0),
('avatar_min_width','20',0),
('avatar_path','images/avatars/upload',0),
('avatar_salt','92b957e7cc634616e131dd96950c2ca4',0),
('board_contact','admin@wp.pl',0),
('board_contact_name','',0),
('board_disable','0',0),
('board_disable_msg','',0),
('board_email','admin@wp.pl',0),
('board_email_form','0',0),
('board_email_sig','Thanks, The Management',0),
('board_hide_emails','1',0),
('board_index_text','',0),
('board_startdate','1796218001',0),
('board_timezone','Europe/Warsaw',0),
('browser_check','1',0),
('bump_interval','0',0),
('bump_type','d',0),
('cache_gc','7200',0),
('cache_last_gc','1812241679',1),
('captcha_gd','1',0),
('captcha_gd_3d_noise','1',0),
('captcha_gd_fonts','1',0),
('captcha_gd_foreground_noise','0',0),
('captcha_gd_wave','0',0),
('captcha_gd_x_grid','25',0),
('captcha_gd_y_grid','25',0),
('captcha_plugin','core.captcha.plugins.gd',0),
('check_attachment_content','1',0),
('check_dnsbl','0',0),
('chg_passforce','0',0),
('confirm_refresh','1',0),
('contact_admin_form_enable','1',0),
('cookie_domain','.mdd',0),
('cookie_name','phpbb_osl',0),
('cookie_notice','0',0),
('cookie_path','/',0),
('cookie_secure','1',0),
('coppa_enable','0',0),
('coppa_fax','',0),
('coppa_mail','',0),
('cron_lock','0',1),
('database_gc','604800',0),
('database_last_gc','1812210679',1),
('dbms_version','11.8.10-MariaDB',0),
('default_dateformat','l d M Y, H:i',0),
('default_lang','pl',0),
('default_search_return_chars','300',0),
('default_style','2',0),
('delete_time','0',0),
('display_last_edited','1',0),
('display_last_subject','1',0),
('display_order','0',0),
('display_unapproved_posts','1',0),
('edit_time','0',0),
('email_check_mx','0',0),
('email_enable','',0),
('email_force_sender','0',0),
('email_max_chunk_size','50',0),
('email_package_size','20',0),
('enable_accurate_pm_button','1',0),
('enable_confirm','0',0),
('enable_mod_rewrite','0',0),
('enable_pm_icons','1',0),
('enable_post_confirm','1',0),
('enable_queue_trigger','0',0),
('enable_update_hashes','0',0),
('extension_force_unstable','0',0),
('feed_enable','1',0),
('feed_forum','1',0),
('feed_http_auth','0',0),
('feed_item_statistics','1',0),
('feed_limit','10',0),
('feed_limit_post','15',0),
('feed_limit_topic','10',0),
('feed_overall','1',0),
('feed_overall_forums','0',0),
('feed_overall_forums_limit','15',0),
('feed_overall_topics','0',0),
('feed_overall_topics_limit','15',0),
('feed_topic','1',0),
('feed_topics_active','0',0),
('feed_topics_new','1',0),
('flerex_linkedaccounts_ajax','1',0),
('flerex_linkedaccounts_max_links','0',0),
('flerex_linkedaccounts_preserve_admin_session','0',0),
('flerex_linkedaccounts_preserve_view_online_session','1',0),
('flerex_linkedaccounts_private_links','0',0),
('flerex_linkedaccounts_return_to_index','0',0),
('flood_interval','0',0),
('force_server_vars','1',0),
('form_token_lifetime','7200',0),
('form_token_mintime','0',0),
('form_token_sid_guests','1',0),
('forward_pm','1',0),
('forwarded_for_check','0',0),
('full_folder_action','2',0),
('fulltext_mysql_max_word_len','254',0),
('fulltext_mysql_min_word_len','4',0),
('fulltext_native_common_thres','5',0),
('fulltext_native_load_upd','1',0),
('fulltext_native_max_chars','14',0),
('fulltext_native_min_chars','3',0),
('fulltext_postgres_max_word_len','254',0),
('fulltext_postgres_min_word_len','4',0),
('fulltext_postgres_ts_name','simple',0),
('fulltext_sphinx_indexer_mem_limit','512',0),
('fulltext_sphinx_stopwords','0',0),
('gzip_compress','0',0),
('help_send_statistics','1',0),
('help_send_statistics_time','0',0),
('hot_threshold','25',0),
('icons_path','images/icons',0),
('img_create_thumbnail','1',0),
('img_display_inlined','1',0),
('img_link_height','0',0),
('img_link_width','0',0),
('img_max_height','0',0),
('img_max_thumb_width','400',0),
('img_max_width','0',0),
('img_min_thumb_filesize','12000',0),
('img_quality','85',0),
('img_strip_metadata','0',0),
('ip_check','0',0),
('ip_login_limit_max','50',0),
('ip_login_limit_time','21600',0),
('ip_login_limit_use_forwarded','0',0),
('jab_allow_self_signed','0',0),
('jab_enable','0',0),
('jab_host','',0),
('jab_package_size','20',0),
('jab_password','',0),
('jab_port','5222',0),
('jab_use_ssl','0',0),
('jab_username','',0),
('jab_verify_peer','1',0),
('jab_verify_peer_name','1',0),
('last_queue_run','0',1),
('ldap_base_dn','',0),
('ldap_email','',0),
('ldap_password','',0),
('ldap_port','',0),
('ldap_server','',0),
('ldap_uid','',0),
('ldap_user','',0),
('ldap_user_filter','',0),
('legend_sort_groupname','0',0),
('limit_load','0',0),
('limit_search_load','0',0),
('load_anon_lastread','0',0),
('load_birthdays','1',0),
('load_cpf_memberlist','1',0),
('load_cpf_pm','1',0),
('load_cpf_viewprofile','1',0),
('load_cpf_viewtopic','1',0),
('load_db_lastread','1',0),
('load_db_track','1',0),
('load_font_awesome_url','https://maxcdn.bootstrapcdn.com/font-awesome/4.7.0/css/font-awesome.min.css',0),
('load_jquery_url','//ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js',0),
('load_jumpbox','1',0),
('load_moderators','1',0),
('load_notifications','1',0),
('load_online','1',0),
('load_online_guests','1',0),
('load_online_time','5',0),
('load_onlinetrack','1',0),
('load_search','1',0),
('load_tplcompile','0',0),
('load_unreads_search','1',0),
('load_user_activity','1',0),
('load_user_activity_limit','5000',0),
('max_attachments','10',0),
('max_attachments_pm','1',0),
('max_autologin_time','0',0),
('max_filesize','524288000',0),
('max_filesize_pm','524288000',0),
('max_login_attempts','0',0),
('max_name_chars','20',0),
('max_num_search_keywords','10',0),
('max_poll_options','10',0),
('max_post_chars','60000',0),
('max_post_font_size','200',0),
('max_post_img_height','0',0),
('max_post_img_width','0',0),
('max_post_smilies','0',0),
('max_post_urls','0',0),
('max_quote_depth','3',0),
('max_reg_attempts','5',0),
('max_sig_chars','255',0),
('max_sig_font_size','200',0),
('max_sig_img_height','0',0),
('max_sig_img_width','0',0),
('max_sig_smilies','0',0),
('max_sig_urls','5',0),
('mime_triggers','body|head|html|img|plaintext|a href|pre|script|table|title',0),
('min_name_chars','3',0),
('min_pass_chars','3',0),
('min_post_chars','1',0),
('min_search_author_chars','3',0),
('new_member_group_default','0',0),
('new_member_post_limit','0',0),
('newest_user_colour','',1),
('newest_user_id','101',1),
('newest_username','ania',1),
('num_files','2',1),
('num_posts','18',1),
('num_topics','3',1),
('num_users','19',1),
('oauth_states_last_gc','1812241557',0),
('override_user_style','1',0),
('pass_complex','PASS_TYPE_ANY',0),
('plupload_last_gc','1812218328',1),
('plupload_salt','7aa56de6db4f67d623c7a3fbb3657155',0),
('pm_edit_time','0',0),
('pm_max_boxes','4',0),
('pm_max_msgs','50',0),
('pm_max_recipients','0',0),
('posts_per_page','10',0),
('print_pm','1',0),
('questionnaire_unique_id','3ds8yr45mrutff4d',0),
('queue_interval','60',0),
('queue_trigger_posts','3',0),
('rand_seed','0',1),
('rand_seed_last_update','0',1),
('ranks_path','images/ranks',0),
('read_notification_expire_days','30',0),
('read_notification_gc','86400',0),
('read_notification_last_gc','1812210610',1),
('recaptcha_v3_domain','google.com',0),
('recaptcha_v3_key','',0),
('recaptcha_v3_method','post',0),
('recaptcha_v3_secret','',0),
('recaptcha_v3_threshold_default','0.5',0),
('recaptcha_v3_threshold_login','0.5',0),
('recaptcha_v3_threshold_post','0.5',0),
('recaptcha_v3_threshold_register','0.5',0),
('recaptcha_v3_threshold_report','0.5',0),
('record_online_date','1796232194',1),
('record_online_users','2',1),
('referer_validation','0',0),
('remote_upload_verify','0',0),
('reparse_lock','0',1),
('require_activation','0',0),
('script_path','/',0),
('search_anonymous_interval','0',0),
('search_block_size','250',0),
('search_gc','7200',0),
('search_indexing_state','',1),
('search_interval','0',0),
('search_last_gc','1812241673',1),
('search_store_results','1800',0),
('search_type','\\phpbb\\search\\fulltext_native',0),
('secure_allow_deny','1',0),
('secure_allow_empty_referer','1',0),
('secure_downloads','0',0),
('server_name','hm-dev.labus.life',0),
('server_port','443',0),
('server_protocol','https://',0),
('session_gc','28800',0),
('session_guest_gc','28800',0),
('session_guest_last_gc','1812241676',1),
('session_guest_length','28800',0),
('session_last_gc','1812241663',1),
('session_length','28800',0),
('site_desc','Test OSL',0),
('site_home_text','',0),
('site_home_url','https://hm-dev.labus.life',0),
('sitename','Forum testowe OSL',0),
('smilies_path','images/smilies',0),
('smilies_per_page','50',0),
('smtp_allow_self_signed','0',0),
('smtp_auth_method','PLAIN',0),
('smtp_delivery','0',0),
('smtp_host','',0),
('smtp_password','',1),
('smtp_port','',0),
('smtp_username','',1),
('smtp_verify_peer','1',0),
('smtp_verify_peer_name','1',0),
('teampage_forums','1',0),
('teampage_memberships','1',0),
('text_reparser.pm_text_cron_interval','10',0),
('text_reparser.pm_text_last_cron','1812241681',0),
('text_reparser.poll_option_cron_interval','10',0),
('text_reparser.poll_option_last_cron','1812235153',0),
('text_reparser.poll_title_cron_interval','10',0),
('text_reparser.poll_title_last_cron','1796219905',0),
('text_reparser.post_text_cron_interval','10',0),
('text_reparser.post_text_last_cron','1796219906',0),
('text_reparser.user_signature_cron_interval','10',0),
('text_reparser.user_signature_last_cron','1796219898',0),
('topics_per_page','25',0),
('tpl_allow_php','0',0),
('update_hashes_last_cron','1796219905',0),
('update_hashes_lock','0',0),
('upload_dir_size','4608772',1),
('upload_icons_path','images/upload_icons',0),
('upload_path','files',0),
('use_system_cron','0',0),
('version','3.3.19',0),
('version_check_interval','60',0),
('version_check_last_cron','1812233557',0),
('viglink_ask_admin','',0),
('viglink_ask_admin_last','1812211398',0),
('warnings_expire_days','90',0),
('warnings_gc','14400',0),
('warnings_last_gc','1812225941',1);
/*!40000 ALTER TABLE `phpbb_config` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_config_text`
--

DROP TABLE IF EXISTS `phpbb_config_text`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_config_text` (
  `config_name` varchar(255) NOT NULL DEFAULT '',
  `config_value` mediumtext NOT NULL,
  PRIMARY KEY (`config_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_config_text`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_config_text` WRITE;
/*!40000 ALTER TABLE `phpbb_config_text` DISABLE KEYS */;
INSERT INTO `phpbb_config_text` VALUES
('contact_admin_info',''),
('contact_admin_info_bitfield',''),
('contact_admin_info_flags','7'),
('contact_admin_info_uid',''),
('reparser_resume','a:3:{s:28:\"text_reparser.user_signature\";a:3:{s:9:\"range-min\";i:1;s:9:\"range-max\";i:0;s:10:\"range-size\";i:100;}s:24:\"text_reparser.poll_title\";a:3:{s:9:\"range-min\";i:1;s:9:\"range-max\";i:0;s:10:\"range-size\";i:100;}s:23:\"text_reparser.post_text\";a:3:{s:9:\"range-min\";i:1;s:9:\"range-max\";i:0;s:10:\"range-size\";i:100;}}');
/*!40000 ALTER TABLE `phpbb_config_text` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_confirm`
--

DROP TABLE IF EXISTS `phpbb_confirm`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_confirm` (
  `confirm_id` char(32) NOT NULL DEFAULT '',
  `session_id` char(32) NOT NULL DEFAULT '',
  `confirm_type` tinyint(3) NOT NULL DEFAULT 0,
  `code` varchar(8) NOT NULL DEFAULT '',
  `seed` int(10) unsigned NOT NULL DEFAULT 0,
  `attempts` mediumint(8) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`session_id`,`confirm_id`),
  KEY `confirm_type` (`confirm_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_confirm`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_confirm` WRITE;
/*!40000 ALTER TABLE `phpbb_confirm` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_confirm` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_disallow`
--

DROP TABLE IF EXISTS `phpbb_disallow`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_disallow` (
  `disallow_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT,
  `disallow_username` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`disallow_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_disallow`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_disallow` WRITE;
/*!40000 ALTER TABLE `phpbb_disallow` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_disallow` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_drafts`
--

DROP TABLE IF EXISTS `phpbb_drafts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_drafts` (
  `draft_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `topic_id` int(10) unsigned NOT NULL DEFAULT 0,
  `forum_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `save_time` int(11) unsigned NOT NULL DEFAULT 0,
  `draft_subject` varchar(255) NOT NULL DEFAULT '',
  `draft_message` mediumtext NOT NULL,
  PRIMARY KEY (`draft_id`),
  KEY `save_time` (`save_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_drafts`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_drafts` WRITE;
/*!40000 ALTER TABLE `phpbb_drafts` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_drafts` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_ext`
--

DROP TABLE IF EXISTS `phpbb_ext`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_ext` (
  `ext_name` varchar(255) NOT NULL DEFAULT '',
  `ext_active` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `ext_state` text NOT NULL,
  UNIQUE KEY `ext_name` (`ext_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_ext`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_ext` WRITE;
/*!40000 ALTER TABLE `phpbb_ext` DISABLE KEYS */;
INSERT INTO `phpbb_ext` VALUES
('avathar/darcula',1,'b:0;'),
('flerex/linkedaccounts',1,'b:0;'),
('steve/langselect',1,'b:0;'),
('tennano/osl',1,'b:0;');
/*!40000 ALTER TABLE `phpbb_ext` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_extension_groups`
--

DROP TABLE IF EXISTS `phpbb_extension_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_extension_groups` (
  `group_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT,
  `group_name` varchar(255) NOT NULL DEFAULT '',
  `cat_id` tinyint(2) NOT NULL DEFAULT 0,
  `allow_group` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `download_mode` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `upload_icon` varchar(255) NOT NULL DEFAULT '',
  `max_filesize` int(20) unsigned NOT NULL DEFAULT 0,
  `allowed_forums` text NOT NULL,
  `allow_in_pm` tinyint(1) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`group_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_extension_groups`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_extension_groups` WRITE;
/*!40000 ALTER TABLE `phpbb_extension_groups` DISABLE KEYS */;
INSERT INTO `phpbb_extension_groups` VALUES
(1,'IMAGES',1,1,1,'',0,'',0),
(2,'ARCHIVES',0,1,1,'',0,'',0),
(3,'PLAIN_TEXT',0,0,1,'',0,'',0),
(4,'DOCUMENTS',0,0,1,'',0,'',0),
(5,'DOWNLOADABLE_FILES',0,0,1,'',0,'',0);
/*!40000 ALTER TABLE `phpbb_extension_groups` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_extensions`
--

DROP TABLE IF EXISTS `phpbb_extensions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_extensions` (
  `extension_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT,
  `group_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `extension` varchar(100) NOT NULL DEFAULT '',
  PRIMARY KEY (`extension_id`)
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_extensions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_extensions` WRITE;
/*!40000 ALTER TABLE `phpbb_extensions` DISABLE KEYS */;
INSERT INTO `phpbb_extensions` VALUES
(1,1,'gif'),
(2,1,'png'),
(3,1,'jpeg'),
(4,1,'jpg'),
(5,1,'tif'),
(6,1,'tiff'),
(7,1,'tga'),
(8,2,'gtar'),
(9,2,'gz'),
(10,2,'tar'),
(11,2,'zip'),
(12,2,'rar'),
(13,2,'ace'),
(14,2,'torrent'),
(15,2,'tgz'),
(16,2,'bz2'),
(17,2,'7z'),
(18,3,'txt'),
(19,3,'c'),
(20,3,'h'),
(21,3,'cpp'),
(22,3,'hpp'),
(23,3,'diz'),
(24,3,'csv'),
(25,3,'ini'),
(26,3,'log'),
(27,3,'js'),
(28,3,'xml'),
(29,4,'xls'),
(30,4,'xlsx'),
(31,4,'xlsm'),
(32,4,'xlsb'),
(33,4,'doc'),
(34,4,'docx'),
(35,4,'docm'),
(36,4,'dot'),
(37,4,'dotx'),
(38,4,'dotm'),
(39,4,'pdf'),
(40,4,'ai'),
(41,4,'ps'),
(42,4,'ppt'),
(43,4,'pptx'),
(44,4,'pptm'),
(45,4,'odg'),
(46,4,'odp'),
(47,4,'ods'),
(48,4,'odt'),
(49,4,'rtf'),
(50,5,'mp3'),
(51,5,'mpeg'),
(52,5,'mpg'),
(53,5,'ogg'),
(54,5,'ogm');
/*!40000 ALTER TABLE `phpbb_extensions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_flerex_linkedaccounts`
--

DROP TABLE IF EXISTS `phpbb_flerex_linkedaccounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_flerex_linkedaccounts` (
  `user_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `linked_user_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `created_at` int(11) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`user_id`,`linked_user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_flerex_linkedaccounts`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_flerex_linkedaccounts` WRITE;
/*!40000 ALTER TABLE `phpbb_flerex_linkedaccounts` DISABLE KEYS */;
INSERT INTO `phpbb_flerex_linkedaccounts` VALUES
(2,84,1796572403),
(2,85,1796572403),
(2,86,1796572403),
(2,87,1796572403),
(2,88,1796572403),
(2,89,1796572403),
(2,90,1796572403),
(2,91,1796572403),
(2,92,1796572403),
(2,93,1796572403),
(2,94,1796572403),
(2,95,1796572403),
(2,96,1796572403),
(2,97,1796572403),
(2,98,1796572403),
(2,99,1796572403),
(2,100,1796572403),
(2,101,1796572403);
/*!40000 ALTER TABLE `phpbb_flerex_linkedaccounts` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_forums`
--

DROP TABLE IF EXISTS `phpbb_forums`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_forums` (
  `forum_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT,
  `parent_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `left_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `right_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `forum_parents` mediumtext NOT NULL,
  `forum_name` varchar(255) NOT NULL DEFAULT '',
  `forum_desc` text NOT NULL,
  `forum_desc_bitfield` varchar(255) NOT NULL DEFAULT '',
  `forum_desc_options` int(11) unsigned NOT NULL DEFAULT 7,
  `forum_desc_uid` varchar(8) NOT NULL DEFAULT '',
  `forum_link` varchar(255) NOT NULL DEFAULT '',
  `forum_password` varchar(255) NOT NULL DEFAULT '',
  `forum_style` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `forum_image` varchar(255) NOT NULL DEFAULT '',
  `forum_rules` text NOT NULL,
  `forum_rules_link` varchar(255) NOT NULL DEFAULT '',
  `forum_rules_bitfield` varchar(255) NOT NULL DEFAULT '',
  `forum_rules_options` int(11) unsigned NOT NULL DEFAULT 7,
  `forum_rules_uid` varchar(8) NOT NULL DEFAULT '',
  `forum_topics_per_page` smallint(4) unsigned NOT NULL DEFAULT 0,
  `forum_type` tinyint(4) NOT NULL DEFAULT 0,
  `forum_status` tinyint(4) NOT NULL DEFAULT 0,
  `forum_last_post_id` int(10) unsigned NOT NULL DEFAULT 0,
  `forum_last_poster_id` int(10) unsigned NOT NULL DEFAULT 0,
  `forum_last_post_subject` varchar(255) NOT NULL DEFAULT '',
  `forum_last_post_time` int(11) unsigned NOT NULL DEFAULT 0,
  `forum_last_poster_name` varchar(255) NOT NULL DEFAULT '',
  `forum_last_poster_colour` varchar(6) NOT NULL DEFAULT '',
  `forum_flags` tinyint(4) NOT NULL DEFAULT 32,
  `display_on_index` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `enable_indexing` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `enable_icons` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `enable_prune` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `prune_next` int(11) unsigned NOT NULL DEFAULT 0,
  `prune_days` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `prune_viewed` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `prune_freq` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `display_subforum_list` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `display_subforum_limit` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `forum_options` int(20) unsigned NOT NULL DEFAULT 0,
  `enable_shadow_prune` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `prune_shadow_days` mediumint(8) unsigned NOT NULL DEFAULT 7,
  `prune_shadow_freq` mediumint(8) unsigned NOT NULL DEFAULT 1,
  `prune_shadow_next` int(11) NOT NULL DEFAULT 0,
  `forum_posts_approved` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `forum_posts_unapproved` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `forum_posts_softdeleted` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `forum_topics_approved` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `forum_topics_unapproved` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `forum_topics_softdeleted` mediumint(8) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`forum_id`),
  KEY `left_right_id` (`left_id`,`right_id`),
  KEY `forum_lastpost_id` (`forum_last_post_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_forums`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_forums` WRITE;
/*!40000 ALTER TABLE `phpbb_forums` DISABLE KEYS */;
INSERT INTO `phpbb_forums` VALUES
(1,0,1,12,'','Strzelanie ostre sportowe','','',7,'','','',0,'','','','',7,'',0,0,0,1,2,'',1796218001,'admin','AA0000',32,1,1,1,0,0,0,0,0,1,0,0,0,7,1,0,0,0,0,0,0,0),
(2,1,4,5,'a:1:{i:1;a:2:{i:0;s:25:\"Strzelanie ostre sportowe\";i:1;i:0;}}','Pistolet centralnego zapłonu','','',7,'','','',0,'','','','',7,'',0,1,0,0,0,'',0,'','',48,1,1,1,0,0,7,7,1,1,0,0,0,7,1,0,0,0,0,0,0,0),
(3,0,13,22,'','Strzelectwo pneumatyczne','','',7,'','','',0,'','','','',7,'',0,0,0,0,0,'',0,'','',32,1,1,1,0,0,7,7,1,1,0,0,0,7,1,0,0,0,0,0,0,0),
(4,3,18,19,'a:1:{i:3;a:2:{i:0;s:24:\"Strzelectwo pneumatyczne\";i:1;i:0;}}','Match','','',7,'','','',0,'','','','',7,'',0,1,0,0,0,'',0,'','',48,1,1,1,0,0,7,7,1,1,0,0,0,7,1,0,0,0,0,0,0,0),
(5,3,16,17,'a:1:{i:3;a:2:{i:0;s:24:\"Strzelectwo pneumatyczne\";i:1;i:0;}}','Air Benchrest','','',7,'','','',0,'','','','',7,'',0,1,0,67,85,'Re: Internetowa Liga Benchrest 2026/2027',1776109446,'jurek','',48,1,1,1,0,0,7,7,1,1,0,0,0,7,1,0,10,0,0,2,0,0),
(6,3,20,21,'a:1:{i:3;a:2:{i:0;s:24:\"Strzelectwo pneumatyczne\";i:1;i:0;}}','Silhouette','','',7,'','','',0,'','','','',7,'',0,1,0,65,84,'Re: Internetowa Liga Silhouette 2026/2027',1775244821,'heniek','',48,1,1,1,0,0,7,7,1,1,0,0,0,7,1,0,8,0,0,1,0,0),
(7,3,14,15,'a:1:{i:3;a:2:{i:0;s:24:\"Strzelectwo pneumatyczne\";i:1;i:0;}}','Testy sprzętu','','',7,'','','',0,'','','','',7,'',0,1,0,0,0,'',0,'','',48,1,1,1,0,0,7,7,1,1,0,0,0,7,1,0,0,0,0,0,0,0),
(8,1,6,7,'a:1:{i:1;a:2:{i:0;s:25:\"Strzelanie ostre sportowe\";i:1;i:0;}}','Pistolet bocznego zapłonu','','',7,'','','',0,'','','','',7,'',0,1,0,0,0,'',0,'','',48,1,1,1,0,0,7,7,1,1,0,0,0,7,1,0,0,0,0,0,0,0),
(9,1,2,3,'a:1:{i:1;a:2:{i:0;s:25:\"Strzelanie ostre sportowe\";i:1;i:0;}}','Strzelnice','','',7,'','','',0,'','','','',7,'',0,1,0,0,0,'',0,'','',48,1,1,1,0,0,7,7,1,1,0,0,0,7,1,0,0,0,0,0,0,0),
(10,1,8,9,'a:1:{i:1;a:2:{i:0;s:25:\"Strzelanie ostre sportowe\";i:1;i:0;}}','Karabin centralnego zapłonu','','',7,'','','',0,'','','','',7,'',0,1,0,0,0,'',0,'','',48,1,1,1,0,0,7,7,1,1,0,0,0,7,1,0,0,0,0,0,0,0),
(11,1,10,11,'a:1:{i:1;a:2:{i:0;s:25:\"Strzelanie ostre sportowe\";i:1;i:0;}}','Karabin bocznego zapłonu','','',7,'','','',0,'','','','',7,'',0,1,0,0,0,'',0,'','',48,1,1,1,0,0,7,7,1,1,0,0,0,7,1,0,0,0,0,0,0,0);
/*!40000 ALTER TABLE `phpbb_forums` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_forums_access`
--

DROP TABLE IF EXISTS `phpbb_forums_access`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_forums_access` (
  `forum_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `session_id` char(32) NOT NULL DEFAULT '',
  PRIMARY KEY (`forum_id`,`user_id`,`session_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_forums_access`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_forums_access` WRITE;
/*!40000 ALTER TABLE `phpbb_forums_access` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_forums_access` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_forums_track`
--

DROP TABLE IF EXISTS `phpbb_forums_track`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_forums_track` (
  `user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `forum_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `mark_time` int(11) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`user_id`,`forum_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_forums_track`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_forums_track` WRITE;
/*!40000 ALTER TABLE `phpbb_forums_track` DISABLE KEYS */;
INSERT INTO `phpbb_forums_track` VALUES
(2,2,1804349524),
(2,5,1812227847),
(2,6,1812241681),
(2,9,1797122991),
(84,5,1812216200),
(84,6,1804264875),
(85,5,1812216153),
(85,6,1812235282),
(87,6,1812214285),
(88,2,1804349457),
(88,5,1797017579),
(100,6,1798969520),
(101,6,1798969576);
/*!40000 ALTER TABLE `phpbb_forums_track` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_forums_watch`
--

DROP TABLE IF EXISTS `phpbb_forums_watch`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_forums_watch` (
  `forum_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `notify_status` tinyint(1) unsigned NOT NULL DEFAULT 0,
  KEY `forum_id` (`forum_id`),
  KEY `user_id` (`user_id`),
  KEY `notify_stat` (`notify_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_forums_watch`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_forums_watch` WRITE;
/*!40000 ALTER TABLE `phpbb_forums_watch` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_forums_watch` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_groups`
--

DROP TABLE IF EXISTS `phpbb_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_groups` (
  `group_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT,
  `group_type` tinyint(4) NOT NULL DEFAULT 1,
  `group_founder_manage` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `group_skip_auth` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `group_name` varchar(255) NOT NULL DEFAULT '',
  `group_desc` text NOT NULL,
  `group_desc_bitfield` varchar(255) NOT NULL DEFAULT '',
  `group_desc_options` int(11) unsigned NOT NULL DEFAULT 7,
  `group_desc_uid` varchar(8) NOT NULL DEFAULT '',
  `group_display` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `group_avatar` varchar(255) NOT NULL DEFAULT '',
  `group_avatar_type` varchar(255) NOT NULL DEFAULT '',
  `group_avatar_width` smallint(4) unsigned NOT NULL DEFAULT 0,
  `group_avatar_height` smallint(4) unsigned NOT NULL DEFAULT 0,
  `group_rank` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `group_colour` varchar(6) NOT NULL DEFAULT '',
  `group_sig_chars` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `group_receive_pm` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `group_message_limit` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `group_legend` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `group_max_recipients` mediumint(8) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`group_id`),
  KEY `group_legend_name` (`group_legend`,`group_name`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_groups`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_groups` WRITE;
/*!40000 ALTER TABLE `phpbb_groups` DISABLE KEYS */;
INSERT INTO `phpbb_groups` VALUES
(1,3,0,0,'GUESTS','','',7,'',0,'','',0,0,0,'',0,0,0,0,5),
(2,3,0,0,'REGISTERED','','',7,'',0,'','',0,0,0,'',0,0,0,0,5),
(3,3,0,0,'REGISTERED_COPPA','','',7,'',0,'','',0,0,0,'',0,0,0,0,5),
(4,3,0,0,'GLOBAL_MODERATORS','','',7,'',0,'','',0,0,0,'00AA00',0,0,0,2,0),
(5,3,1,0,'ADMINISTRATORS','','',7,'',0,'','',0,0,0,'AA0000',0,0,0,1,0),
(6,3,0,0,'BOTS','','',7,'',0,'','',0,0,0,'9E8DA7',0,0,0,0,5),
(7,3,0,0,'NEWLY_REGISTERED','','',7,'',0,'','',0,0,0,'',0,0,0,0,5),
(8,3,0,0,'AI_CRAWLERS','','',7,'',0,'','',0,0,0,'7D9EAE',0,0,0,0,5);
/*!40000 ALTER TABLE `phpbb_groups` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_icons`
--

DROP TABLE IF EXISTS `phpbb_icons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_icons` (
  `icons_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT,
  `icons_url` varchar(255) NOT NULL DEFAULT '',
  `icons_width` tinyint(4) NOT NULL DEFAULT 0,
  `icons_height` tinyint(4) NOT NULL DEFAULT 0,
  `icons_alt` varchar(255) NOT NULL DEFAULT '',
  `icons_order` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `display_on_posting` tinyint(1) unsigned NOT NULL DEFAULT 1,
  PRIMARY KEY (`icons_id`),
  KEY `display_on_posting` (`display_on_posting`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_icons`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_icons` WRITE;
/*!40000 ALTER TABLE `phpbb_icons` DISABLE KEYS */;
INSERT INTO `phpbb_icons` VALUES
(1,'misc/fire.gif',16,16,'',1,1),
(2,'smile/redface.gif',16,16,'',9,1),
(3,'smile/mrgreen.gif',16,16,'',10,1),
(4,'misc/heart.gif',16,16,'',4,1),
(5,'misc/star.gif',16,16,'',2,1),
(6,'misc/radioactive.gif',16,16,'',3,1),
(7,'misc/thinking.gif',16,16,'',5,1),
(8,'smile/info.gif',16,16,'',8,1),
(9,'smile/question.gif',16,16,'',6,1),
(10,'smile/alert.gif',16,16,'',7,1);
/*!40000 ALTER TABLE `phpbb_icons` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_lang`
--

DROP TABLE IF EXISTS `phpbb_lang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_lang` (
  `lang_id` tinyint(4) NOT NULL AUTO_INCREMENT,
  `lang_iso` varchar(30) NOT NULL DEFAULT '',
  `lang_dir` varchar(30) NOT NULL DEFAULT '',
  `lang_english_name` varchar(100) NOT NULL DEFAULT '',
  `lang_local_name` varchar(255) NOT NULL DEFAULT '',
  `lang_author` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`lang_id`),
  KEY `lang_iso` (`lang_iso`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_lang`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_lang` WRITE;
/*!40000 ALTER TABLE `phpbb_lang` DISABLE KEYS */;
INSERT INTO `phpbb_lang` VALUES
(1,'en','en','British English','British English','phpBB Limited'),
(2,'pl','pl','Polish','Polski','phpBB.pl'),
(3,'cs','cs','Czech','Čeština','WebDeal s.r.o. &amp; ameeck'),
(4,'de','de','German (Casual Honorifics)','Deutsch (Du)','phpBB.de');
/*!40000 ALTER TABLE `phpbb_lang` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_log`
--

DROP TABLE IF EXISTS `phpbb_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_log` (
  `log_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `log_type` tinyint(4) NOT NULL DEFAULT 0,
  `user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `forum_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `topic_id` int(10) unsigned NOT NULL DEFAULT 0,
  `post_id` int(10) unsigned NOT NULL DEFAULT 0,
  `reportee_id` int(10) unsigned NOT NULL DEFAULT 0,
  `log_ip` varchar(40) NOT NULL DEFAULT '',
  `log_time` int(11) unsigned NOT NULL DEFAULT 0,
  `log_operation` text NOT NULL,
  `log_data` mediumtext NOT NULL,
  PRIMARY KEY (`log_id`),
  KEY `log_type` (`log_type`),
  KEY `forum_id` (`forum_id`),
  KEY `topic_id` (`topic_id`),
  KEY `reportee_id` (`reportee_id`),
  KEY `user_id` (`user_id`),
  KEY `log_time` (`log_time`)
) ENGINE=InnoDB AUTO_INCREMENT=375 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_log`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_log` WRITE;
/*!40000 ALTER TABLE `phpbb_log` DISABLE KEYS */;
INSERT INTO `phpbb_log` VALUES
(1,0,1,0,0,0,0,'192.168.106.1',1796218002,'LOG_MODULE_ADD','a:1:{i:0;s:20:\"ACP_VIGLINK_SETTINGS\";}'),
(2,0,1,0,0,0,0,'192.168.106.1',1796218002,'LOG_EXT_ENABLE','a:1:{i:0;s:13:\"phpbb/viglink\";}'),
(3,0,2,0,0,0,0,'192.168.106.1',1796218002,'LOG_INSTALL_INSTALLED','a:1:{i:0;s:6:\"3.3.19\";}'),
(4,0,2,0,0,0,0,'192.168.106.1',1796219814,'LOG_EXT_ENABLE','a:1:{i:0;s:15:\"avathar/darcula\";}'),
(5,0,2,0,0,0,0,'192.168.106.1',1796219823,'LOG_LANGUAGE_PACK_INSTALLED','a:1:{i:0;s:6:\"Polish\";}'),
(6,0,2,0,0,0,0,'192.168.106.1',1796219866,'LOG_CONFIG_SETTINGS',''),
(7,0,2,0,0,0,0,'192.168.106.1',1796219892,'LOG_PURGE_CACHE',''),
(8,0,2,0,0,0,0,'192.168.106.1',1796219988,'LOG_STYLE_ADD','a:1:{i:0;s:10:\"Violaceous\";}'),
(9,0,2,0,0,0,0,'192.168.106.1',1796220014,'LOG_CONFIG_SETTINGS',''),
(10,0,2,0,0,0,0,'192.168.106.1',1796220448,'LOG_PURGE_CACHE',''),
(11,1,2,2,1,0,0,'192.168.106.1',1796220473,'LOG_SOFTDELETE_TOPIC','a:3:{i:0;s:17:\"Welcome to phpBB3\";i:1;s:5:\"admin\";i:2;s:0:\"\";}'),
(12,1,2,2,1,0,0,'192.168.106.1',1796220500,'LOG_DELETE_TOPIC','a:3:{i:0;s:17:\"Welcome to phpBB3\";i:1;s:5:\"admin\";i:2;s:0:\"\";}'),
(13,0,2,0,0,0,0,'192.168.106.1',1796221482,'LOG_EXT_ENABLE','a:1:{i:0;s:11:\"tennano/osl\";}'),
(14,0,2,0,0,0,0,'192.168.106.1',1796221759,'LOG_EXT_ENABLE','a:1:{i:0;s:16:\"steve/langselect\";}'),
(15,0,2,0,0,0,0,'192.168.106.1',1796221767,'LOG_PURGE_CACHE',''),
(16,0,2,0,0,0,0,'192.168.106.1',1796223200,'LOG_PURGE_CACHE',''),
(17,0,2,0,0,0,0,'192.168.106.1',1798904073,'LOG_ADMIN_AUTH_SUCCESS',''),
(18,0,2,0,0,0,0,'192.168.106.1',1798904112,'LOG_PURGE_CACHE',''),
(19,0,2,0,0,0,0,'192.168.106.1',1798904282,'LOG_MODULE_ADD','a:1:{i:0;s:19:\"ADM_LINKED_ACCOUNTS\";}'),
(20,0,2,0,0,0,0,'192.168.106.1',1798904282,'LOG_MODULE_ADD','a:1:{i:0;s:28:\"ADM_LINKED_ACCOUNTS_OVERVIEW\";}'),
(21,0,2,0,0,0,0,'192.168.106.1',1798904282,'LOG_MODULE_ADD','a:1:{i:0;s:30:\"ADM_LINKED_ACCOUNTS_MANAGEMENT\";}'),
(22,0,2,0,0,0,0,'192.168.106.1',1798904282,'LOG_MODULE_ADD','a:1:{i:0;s:28:\"ADM_LINKED_ACCOUNTS_SETTINGS\";}'),
(23,0,2,0,0,0,0,'192.168.106.1',1798904282,'LOG_MODULE_ADD','a:1:{i:0;s:30:\"ADM_LINKED_ACCOUNTS_MANAGEMENT\";}'),
(24,0,2,0,0,0,0,'192.168.106.1',1798904282,'LOG_MODULE_ADD','a:1:{i:0;s:15:\"LINKED_ACCOUNTS\";}'),
(25,0,2,0,0,0,0,'192.168.106.1',1798904282,'LOG_MODULE_ADD','a:1:{i:0;s:26:\"LINKED_ACCOUNTS_MANAGEMENT\";}'),
(26,0,2,0,0,0,0,'192.168.106.1',1798904282,'LOG_MODULE_ADD','a:1:{i:0;s:15:\"LINKING_ACCOUNT\";}'),
(27,0,2,0,0,0,0,'192.168.106.1',1798904282,'LOG_EXT_ENABLE','a:1:{i:0;s:21:\"flerex/linkedaccounts\";}'),
(28,0,2,0,0,0,0,'192.168.106.1',1798904428,'LOG_ADMIN_AUTH_SUCCESS',''),
(29,0,2,0,0,0,0,'192.168.106.1',1798904474,'LOG_FORUM_EDIT','a:1:{i:0;s:16:\"Strzelanie ostre\";}'),
(30,0,2,0,0,0,0,'192.168.106.1',1798904514,'LOG_FORUM_ADD','a:1:{i:0;s:24:\"Strzelectwo pneumatyczne\";}'),
(31,0,2,0,0,0,0,'192.168.106.1',1798904551,'LOG_FORUM_ADD','a:1:{i:0;s:5:\"Match\";}'),
(32,0,2,0,0,0,0,'192.168.106.1',1798904592,'LOG_FORUM_ADD','a:1:{i:0;s:13:\"Air Benchrest\";}'),
(33,0,2,0,0,0,0,'192.168.106.1',1798904592,'LOG_FORUM_COPIED_PERMISSIONS','a:2:{i:0;s:5:\"Match\";i:1;s:13:\"Air Benchrest\";}'),
(34,0,2,0,0,0,0,'192.168.106.1',1798904617,'LOG_FORUM_ADD','a:1:{i:0;s:10:\"Silhouette\";}'),
(35,0,2,0,0,0,0,'192.168.106.1',1798904617,'LOG_FORUM_COPIED_PERMISSIONS','a:2:{i:0;s:5:\"Match\";i:1;s:10:\"Silhouette\";}'),
(36,0,2,0,0,0,0,'192.168.106.1',1798904664,'LOG_FORUM_ADD','a:1:{i:0;s:14:\"Testy sprzętu\";}'),
(37,0,2,0,0,0,0,'192.168.106.1',1798904664,'LOG_FORUM_COPIED_PERMISSIONS','a:2:{i:0;s:5:\"Match\";i:1;s:14:\"Testy sprzętu\";}'),
(38,0,2,0,0,0,0,'192.168.106.1',1798904670,'LOG_FORUM_MOVE_UP','a:2:{i:0;s:14:\"Testy sprzętu\";i:1;s:10:\"Silhouette\";}'),
(39,0,2,0,0,0,0,'192.168.106.1',1798904672,'LOG_FORUM_MOVE_UP','a:2:{i:0;s:14:\"Testy sprzętu\";i:1;s:13:\"Air Benchrest\";}'),
(40,0,2,0,0,0,0,'192.168.106.1',1798904673,'LOG_FORUM_MOVE_UP','a:2:{i:0;s:14:\"Testy sprzętu\";i:1;s:5:\"Match\";}'),
(41,0,2,0,0,0,0,'192.168.106.1',1798904681,'LOG_FORUM_MOVE_DOWN','a:2:{i:0;s:5:\"Match\";i:1;s:13:\"Air Benchrest\";}'),
(42,0,2,0,0,0,0,'192.168.106.1',1798904741,'LOG_FORUM_EDIT','a:1:{i:0;s:29:\"Pistolet centralnego zapłonu\";}'),
(43,0,2,0,0,0,0,'192.168.106.1',1798904758,'LOG_FORUM_EDIT','a:1:{i:0;s:29:\"Pistolet centralnego zapłonu\";}'),
(44,0,2,0,0,0,0,'192.168.106.1',1798904806,'LOG_FORUM_ADD','a:1:{i:0;s:26:\"Pistolet bocznego zapłonu\";}'),
(45,0,2,0,0,0,0,'192.168.106.1',1798904806,'LOG_FORUM_COPIED_PERMISSIONS','a:2:{i:0;s:5:\"Match\";i:1;s:26:\"Pistolet bocznego zapłonu\";}'),
(46,0,2,0,0,0,0,'192.168.106.1',1798904819,'LOG_FORUM_EDIT','a:1:{i:0;s:26:\"Pistolet bocznego zapłonu\";}'),
(47,0,2,0,0,0,0,'192.168.106.1',1798904819,'LOG_FORUM_COPIED_PERMISSIONS','a:2:{i:0;s:5:\"Match\";i:1;s:26:\"Pistolet bocznego zapłonu\";}'),
(48,0,2,0,0,0,0,'192.168.106.1',1798904840,'LOG_PURGE_CACHE',''),
(49,0,2,0,0,0,0,'192.168.106.1',1798904921,'LOG_FORUM_EDIT','a:1:{i:0;s:26:\"Pistolet bocznego zapłonu\";}'),
(50,0,2,0,0,0,0,'192.168.106.1',1798904921,'LOG_FORUM_COPIED_PERMISSIONS','a:2:{i:0;s:29:\"Pistolet centralnego zapłonu\";i:1;s:26:\"Pistolet bocznego zapłonu\";}'),
(51,0,2,0,0,0,0,'192.168.106.1',1798904959,'LOG_FORUM_EDIT','a:1:{i:0;s:24:\"Strzelectwo pneumatyczne\";}'),
(52,0,2,0,0,0,0,'192.168.106.1',1798904959,'LOG_FORUM_COPIED_PERMISSIONS','a:2:{i:0;s:16:\"Strzelanie ostre\";i:1;s:24:\"Strzelectwo pneumatyczne\";}'),
(53,0,2,0,0,0,0,'192.168.106.1',1798904975,'LOG_FORUM_EDIT','a:1:{i:0;s:14:\"Testy sprzętu\";}'),
(54,0,2,0,0,0,0,'192.168.106.1',1798904975,'LOG_FORUM_COPIED_PERMISSIONS','a:2:{i:0;s:29:\"Pistolet centralnego zapłonu\";i:1;s:14:\"Testy sprzętu\";}'),
(55,0,2,0,0,0,0,'192.168.106.1',1798905000,'LOG_FORUM_EDIT','a:1:{i:0;s:13:\"Air Benchrest\";}'),
(56,0,2,0,0,0,0,'192.168.106.1',1798905000,'LOG_FORUM_COPIED_PERMISSIONS','a:2:{i:0;s:29:\"Pistolet centralnego zapłonu\";i:1;s:13:\"Air Benchrest\";}'),
(57,0,2,0,0,0,0,'192.168.106.1',1798905015,'LOG_FORUM_EDIT','a:1:{i:0;s:5:\"Match\";}'),
(58,0,2,0,0,0,0,'192.168.106.1',1798905015,'LOG_FORUM_COPIED_PERMISSIONS','a:2:{i:0;s:29:\"Pistolet centralnego zapłonu\";i:1;s:5:\"Match\";}'),
(59,0,2,0,0,0,0,'192.168.106.1',1798905036,'LOG_FORUM_EDIT','a:1:{i:0;s:10:\"Silhouette\";}'),
(60,0,2,0,0,0,0,'192.168.106.1',1798905036,'LOG_FORUM_COPIED_PERMISSIONS','a:2:{i:0;s:29:\"Pistolet centralnego zapłonu\";i:1;s:10:\"Silhouette\";}'),
(61,0,2,0,0,0,0,'192.168.106.1',1798905108,'LOG_FORUM_ADD','a:1:{i:0;s:10:\"Strzelnice\";}'),
(62,0,2,0,0,0,0,'192.168.106.1',1798905108,'LOG_FORUM_COPIED_PERMISSIONS','a:2:{i:0;s:29:\"Pistolet centralnego zapłonu\";i:1;s:10:\"Strzelnice\";}'),
(63,0,2,0,0,0,0,'192.168.106.1',1798905111,'LOG_FORUM_MOVE_UP','a:2:{i:0;s:10:\"Strzelnice\";i:1;s:26:\"Pistolet bocznego zapłonu\";}'),
(64,0,2,0,0,0,0,'192.168.106.1',1798905113,'LOG_FORUM_MOVE_UP','a:2:{i:0;s:10:\"Strzelnice\";i:1;s:29:\"Pistolet centralnego zapłonu\";}'),
(65,0,2,0,0,0,0,'192.168.106.1',1798905143,'LOG_FORUM_ADD','a:1:{i:0;s:28:\"Karabin centralnego zapłonu\";}'),
(66,0,2,0,0,0,0,'192.168.106.1',1798905143,'LOG_FORUM_COPIED_PERMISSIONS','a:2:{i:0;s:29:\"Pistolet centralnego zapłonu\";i:1;s:28:\"Karabin centralnego zapłonu\";}'),
(67,0,2,0,0,0,0,'192.168.106.1',1798905175,'LOG_FORUM_ADD','a:1:{i:0;s:25:\"Karabin bocznego zapłonu\";}'),
(68,0,2,0,0,0,0,'192.168.106.1',1798905175,'LOG_FORUM_COPIED_PERMISSIONS','a:2:{i:0;s:29:\"Pistolet centralnego zapłonu\";i:1;s:25:\"Karabin bocznego zapłonu\";}'),
(69,0,2,0,0,0,0,'192.168.106.1',1798905308,'LOG_ADMIN_AUTH_SUCCESS',''),
(70,0,2,0,0,0,0,'192.168.106.1',1796232358,'LOG_ADMIN_AUTH_SUCCESS',''),
(71,0,2,0,0,0,0,'192.168.106.1',1796232489,'LOG_CONFIG_SETTINGS',''),
(72,0,2,0,0,0,0,'192.168.106.1',1796232537,'LOG_CONFIG_SETTINGS',''),
(73,0,2,0,0,0,0,'192.168.106.1',1796232633,'LOG_ADMIN_AUTH_SUCCESS',''),
(74,0,2,0,0,0,0,'192.168.106.1',1796232677,'LOG_USERS_ADDED','a:2:{i:0;s:20:\"Moderatorzy globalni\";i:1;s:4:\"modi\";}'),
(75,0,2,0,0,0,0,'192.168.106.1',1796232861,'LOG_ADMIN_AUTH_SUCCESS',''),
(76,0,2,0,0,0,0,'192.168.106.1',1796233058,'LOG_FORUM_EDIT','a:1:{i:0;s:16:\"Strzelanie ostre\";}'),
(77,0,2,0,0,0,0,'192.168.106.1',1796233070,'LOG_FORUM_EDIT','a:1:{i:0;s:24:\"Strzelectwo pneumatyczne\";}'),
(78,0,2,0,0,0,0,'192.168.106.1',1796233771,'LOG_PURGE_CACHE',''),
(79,0,2,0,0,0,0,'192.168.106.1',1796233816,'LOG_FORUM_EDIT','a:1:{i:0;s:16:\"Strzelanie ostre\";}'),
(80,0,2,0,0,0,0,'192.168.106.1',1796233828,'LOG_FORUM_EDIT','a:1:{i:0;s:24:\"Strzelectwo pneumatyczne\";}'),
(81,0,2,0,0,0,0,'192.168.106.1',1796233833,'LOG_PURGE_CACHE',''),
(82,0,2,0,0,0,0,'192.168.106.1',1796233901,'LOG_FORUM_EDIT','a:1:{i:0;s:16:\"Strzelanie ostre\";}'),
(83,0,2,0,0,0,0,'192.168.106.1',1796233909,'LOG_FORUM_EDIT','a:1:{i:0;s:24:\"Strzelectwo pneumatyczne\";}'),
(84,0,2,0,0,0,0,'192.168.106.1',1796235189,'LOG_ADMIN_AUTH_SUCCESS',''),
(85,0,2,0,0,0,0,'192.168.106.1',1796235202,'LOG_CONFIG_SETTINGS',''),
(86,0,2,0,0,0,0,'192.168.106.1',1796236426,'LOG_CONFIG_SETTINGS',''),
(87,0,2,0,0,0,0,'192.168.106.1',1796236883,'LOG_ADMIN_AUTH_SUCCESS',''),
(88,0,2,0,0,0,0,'192.168.106.1',1796237002,'LOG_CONFIG_POST',''),
(89,1,2,6,2,0,0,'192.168.106.1',1796237105,'LOG_TOPIC_TYPE_CHANGED','a:1:{i:0;s:32:\"Internetowa Liga Silhouette 2027\";}'),
(90,1,86,6,2,2,0,'192.168.106.1',1796237133,'LOG_POST_APPROVED','a:1:{i:0;s:32:\"Internetowa Liga Silhouette 2027\";}'),
(91,0,2,0,0,0,0,'192.168.106.1',1796237165,'LOG_ADMIN_AUTH_SUCCESS',''),
(92,0,2,0,0,0,0,'192.168.106.1',1796237547,'LOG_GROUP_REMOVE','a:2:{i:0;s:32:\"Nowo zarejestrowani użytkownicy\";i:1;s:40:\"heniek, jurek, modi, ewa, adam, krzysiek\";}'),
(93,0,2,0,0,0,0,'192.168.106.1',1796237653,'LOG_CONFIG_REGISTRATION',''),
(94,0,2,0,0,0,0,'192.168.106.1',1796237993,'LOG_ADMIN_AUTH_SUCCESS',''),
(95,0,2,0,0,0,0,'192.168.106.1',1796238078,'LOG_CONFIG_REGISTRATION',''),
(96,1,85,6,2,0,0,'192.168.106.1',1796238898,'LOG_DELETE_TOPIC','a:3:{i:0;s:32:\"Internetowa Liga Silhouette 2027\";i:1;s:5:\"jurek\";i:2;s:0:\"\";}'),
(97,0,2,0,0,0,0,'192.168.106.1',1796239219,'LOG_ADMIN_AUTH_SUCCESS',''),
(98,0,2,0,0,0,0,'192.168.106.1',1796240776,'LOG_ADMIN_AUTH_SUCCESS',''),
(99,0,2,0,0,0,0,'192.168.106.1',1796240908,'LOG_CONFIG_SERVER',''),
(100,0,2,0,0,0,0,'192.168.106.1',1796241099,'LOG_ADMIN_AUTH_SUCCESS',''),
(101,0,2,0,0,0,0,'192.168.106.1',1796241273,'LOG_ADMIN_AUTH_SUCCESS',''),
(102,0,2,0,0,0,0,'192.168.106.1',1798939814,'LOG_ADMIN_AUTH_SUCCESS',''),
(103,0,2,0,0,0,0,'192.168.106.1',1798939819,'LOG_PURGE_CACHE',''),
(104,0,2,0,0,0,0,'192.168.106.1',1798940177,'LOG_PURGE_CACHE',''),
(105,0,2,0,0,0,0,'192.168.106.1',1798940357,'LOG_PURGE_CACHE',''),
(106,0,2,0,0,0,0,'192.168.106.1',1798940433,'LOG_PURGE_CACHE',''),
(107,0,2,0,0,0,0,'192.168.106.1',1798944074,'LOG_ADMIN_AUTH_SUCCESS',''),
(108,0,2,0,0,0,0,'192.168.106.1',1798944080,'LOG_PURGE_CACHE',''),
(109,0,2,0,0,0,0,'192.168.106.1',1798944307,'LOG_ADMIN_AUTH_SUCCESS',''),
(110,0,2,0,0,0,0,'192.168.106.1',1798944313,'LOG_PURGE_CACHE',''),
(111,0,2,0,0,0,0,'192.168.106.1',1798944671,'LOG_PURGE_CACHE',''),
(112,0,2,0,0,0,0,'192.168.106.1',1798946864,'LOG_PURGE_CACHE',''),
(113,0,2,0,0,0,0,'192.168.106.1',1798946983,'LOG_PURGE_CACHE',''),
(114,1,2,5,5,0,0,'192.168.106.1',1798947130,'LOG_DELETE_TOPIC','a:3:{i:0;s:10:\"Liga radzi\";i:1;s:5:\"admin\";i:2;s:0:\"\";}'),
(115,0,2,0,0,0,0,'192.168.106.1',1798968724,'LOG_ADMIN_AUTH_SUCCESS',''),
(116,0,2,0,0,0,0,'192.168.106.1',1798968806,'LOG_ADMIN_AUTH_SUCCESS',''),
(117,0,2,0,0,0,0,'192.168.106.1',1798968948,'LOG_CONFIG_LOAD',''),
(118,0,2,0,0,0,0,'192.168.106.1',1798969048,'LOG_CONFIG_LOAD',''),
(119,0,2,0,0,0,0,'192.168.106.1',1799190530,'LOG_ADMIN_AUTH_SUCCESS',''),
(120,0,2,0,0,0,0,'192.168.106.1',1799190536,'LOG_PURGE_CACHE',''),
(121,0,2,0,0,0,0,'192.168.106.1',1799190548,'LOG_EXT_DISABLE','a:1:{i:0;s:11:\"tennano/osl\";}'),
(122,0,2,0,0,0,0,'192.168.106.1',1799190553,'LOG_EXT_ENABLE','a:1:{i:0;s:11:\"tennano/osl\";}'),
(123,1,2,6,4,12,0,'192.168.106.1',1799190876,'LOG_DELETE_POST','a:3:{i:0;s:36:\"Re: Internetowa Liga Silhouette 2027\";i:1;s:5:\"admin\";i:2;s:0:\"\";}'),
(124,0,2,0,0,0,0,'192.168.106.1',1799191144,'LOG_PURGE_CACHE',''),
(125,1,2,6,6,0,0,'192.168.106.1',1799191717,'LOG_DELETE_TOPIC','a:3:{i:0;s:9:\"Test Liga\";i:1;s:5:\"jurek\";i:2;s:0:\"\";}'),
(126,1,2,6,4,0,0,'192.168.106.1',1799191765,'LOG_DELETE_TOPIC','a:3:{i:0;s:32:\"Internetowa Liga Silhouette 2027\";i:1;s:5:\"jurek\";i:2;s:0:\"\";}'),
(127,1,2,5,3,0,0,'192.168.106.1',1799191786,'LOG_DELETE_TOPIC','a:3:{i:0;s:31:\"Internetowa Liga Benchrest 2027\";i:1;s:6:\"heniek\";i:2;s:0:\"\";}'),
(128,0,2,0,0,0,0,'192.168.106.1',1799192640,'LOG_ADMIN_AUTH_SUCCESS',''),
(129,0,2,0,0,0,0,'192.168.106.1',1799192646,'LOG_PURGE_CACHE',''),
(130,0,2,0,0,0,0,'192.168.106.1',1799197288,'LOG_FORUM_EDIT','a:1:{i:0;s:25:\"Strzelanie ostre sportowe\";}'),
(131,0,2,0,0,0,0,'192.168.106.1',1796322412,'LOG_ADMIN_AUTH_SUCCESS',''),
(132,0,2,0,0,0,0,'192.168.106.1',1796322511,'LOG_CONFIG_SECURITY',''),
(133,0,2,0,0,0,0,'192.168.106.1',1796323578,'LOG_CONFIG_COOKIE',''),
(134,1,85,6,7,24,0,'192.168.106.1',1804264948,'LOG_POST_EDITED','a:3:{i:0;s:36:\"Re: Internetowa Liga Silhouette 2027\";i:1;s:6:\"heniek\";i:2;s:0:\"\";}'),
(135,1,85,6,7,24,0,'192.168.106.1',1812210471,'LOG_POST_EDITED','a:3:{i:0;s:36:\"Re: Internetowa Liga Silhouette 2027\";i:1;s:6:\"heniek\";i:2;s:0:\"\";}'),
(136,1,85,6,7,24,0,'192.168.106.1',1812210610,'LOG_POST_EDITED','a:3:{i:0;s:36:\"Re: Internetowa Liga Silhouette 2027\";i:1;s:6:\"heniek\";i:2;s:0:\"\";}'),
(137,0,2,0,0,0,0,'192.168.106.1',1812211398,'LOG_ADMIN_AUTH_SUCCESS',''),
(138,2,2,0,0,0,0,'192.168.106.1',1812211398,'LOG_VIGLINK_CHECK_FAIL','a:1:{i:0;s:25:\"Przekroczono limit czasu.\";}'),
(139,2,2,0,0,0,0,'192.168.106.1',1812211406,'LOG_VIGLINK_CHECK_FAIL','a:1:{i:0;s:25:\"Przekroczono limit czasu.\";}'),
(140,0,2,0,0,0,0,'192.168.106.1',1812211409,'LOG_PURGE_CACHE',''),
(141,1,85,6,7,24,0,'192.168.106.1',1812211509,'LOG_POST_EDITED','a:3:{i:0;s:36:\"Re: Internetowa Liga Silhouette 2027\";i:1;s:6:\"heniek\";i:2;s:0:\"\";}'),
(142,0,2,0,0,0,0,'192.168.106.1',1812212180,'LOG_ADMIN_AUTH_SUCCESS',''),
(143,2,2,0,0,0,0,'192.168.106.1',1812212181,'LOG_VIGLINK_CHECK_FAIL','a:1:{i:0;s:25:\"Przekroczono limit czasu.\";}'),
(144,0,2,0,0,0,0,'192.168.106.1',1812212185,'LOG_PURGE_CACHE',''),
(145,1,85,6,7,24,0,'192.168.106.1',1812212215,'LOG_POST_EDITED','a:3:{i:0;s:36:\"Re: Internetowa Liga Silhouette 2027\";i:1;s:6:\"heniek\";i:2;s:0:\"\";}'),
(146,1,85,6,7,24,0,'192.168.106.1',1812212366,'LOG_POST_EDITED','a:3:{i:0;s:36:\"Re: Internetowa Liga Silhouette 2027\";i:1;s:6:\"heniek\";i:2;s:0:\"\";}'),
(147,0,2,0,0,0,0,'192.168.106.1',1812213625,'LOG_ADMIN_AUTH_SUCCESS',''),
(148,2,2,0,0,0,0,'192.168.106.1',1812213626,'LOG_VIGLINK_CHECK_FAIL','a:1:{i:0;s:25:\"Przekroczono limit czasu.\";}'),
(149,0,2,0,0,0,0,'192.168.106.1',1812213630,'LOG_PURGE_CACHE',''),
(150,1,85,6,7,24,0,'192.168.106.1',1812213698,'LOG_POST_EDITED','a:3:{i:0;s:36:\"Re: Internetowa Liga Silhouette 2027\";i:1;s:6:\"heniek\";i:2;s:0:\"\";}'),
(151,0,2,0,0,0,0,'192.168.106.1',1812214168,'LOG_ADMIN_AUTH_SUCCESS',''),
(152,2,2,0,0,0,0,'192.168.106.1',1812214168,'LOG_VIGLINK_CHECK_FAIL','a:1:{i:0;s:25:\"Przekroczono limit czasu.\";}'),
(153,0,2,0,0,0,0,'192.168.106.1',1812214174,'LOG_PURGE_CACHE',''),
(154,1,85,6,7,24,0,'192.168.106.1',1812214240,'LOG_POST_EDITED','a:3:{i:0;s:36:\"Re: Internetowa Liga Silhouette 2027\";i:1;s:6:\"heniek\";i:2;s:0:\"\";}'),
(155,1,2,6,7,24,0,'192.168.106.1',1812214684,'LOG_DELETE_POST','a:3:{i:0;s:36:\"Re: Internetowa Liga Silhouette 2027\";i:1;s:6:\"heniek\";i:2;s:0:\"\";}'),
(156,1,2,6,7,25,0,'192.168.106.1',1812214696,'LOG_DELETE_POST','a:3:{i:0;s:36:\"Re: Internetowa Liga Silhouette 2027\";i:1;s:3:\"ewa\";i:2;s:0:\"\";}'),
(157,1,2,6,7,20,0,'192.168.106.1',1812215219,'LOG_SOFTDELETE_POST','a:3:{i:0;s:32:\"Internetowa Liga Silhouette 2027\";i:1;s:5:\"jurek\";i:2;s:0:\"\";}'),
(158,0,2,0,0,0,0,'192.168.106.1',1812215366,'LOG_ADMIN_AUTH_SUCCESS',''),
(159,2,2,0,0,0,0,'192.168.106.1',1812215367,'LOG_VIGLINK_CHECK_FAIL','a:1:{i:0;s:25:\"Przekroczono limit czasu.\";}'),
(160,0,2,0,0,0,0,'192.168.106.1',1812215370,'LOG_PURGE_CACHE',''),
(161,1,2,6,7,20,0,'192.168.106.1',1812215406,'LOG_POST_RESTORED','a:1:{i:0;s:32:\"Internetowa Liga Silhouette 2027\";}'),
(162,1,2,6,7,20,0,'192.168.106.1',1812215442,'LOG_SOFTDELETE_POST','a:3:{i:0;s:32:\"Internetowa Liga Silhouette 2027\";i:1;s:5:\"jurek\";i:2;s:0:\"\";}'),
(163,1,2,6,7,27,0,'192.168.106.1',1812215452,'LOG_SOFTDELETE_POST','a:3:{i:0;s:36:\"Re: Internetowa Liga Silhouette 2027\";i:1;s:5:\"jurek\";i:2;s:0:\"\";}'),
(164,1,2,6,7,26,0,'192.168.106.1',1812215459,'LOG_SOFTDELETE_POST','a:3:{i:0;s:36:\"Re: Internetowa Liga Silhouette 2027\";i:1;s:5:\"jurek\";i:2;s:0:\"\";}'),
(165,1,2,6,7,27,0,'192.168.106.1',1812215478,'LOG_POST_RESTORED','a:1:{i:0;s:36:\"Re: Internetowa Liga Silhouette 2027\";}'),
(166,1,2,6,7,26,0,'192.168.106.1',1812215488,'LOG_POST_RESTORED','a:1:{i:0;s:36:\"Re: Internetowa Liga Silhouette 2027\";}'),
(167,1,2,6,7,20,0,'192.168.106.1',1812215497,'LOG_POST_RESTORED','a:1:{i:0;s:32:\"Internetowa Liga Silhouette 2027\";}'),
(168,1,2,6,7,26,0,'192.168.106.1',1812215508,'LOG_DELETE_POST','a:3:{i:0;s:36:\"Re: Internetowa Liga Silhouette 2027\";i:1;s:5:\"jurek\";i:2;s:0:\"\";}'),
(169,1,2,6,7,20,0,'192.168.106.1',1812215517,'LOG_DELETE_POST','a:3:{i:0;s:32:\"Internetowa Liga Silhouette 2027\";i:1;s:5:\"jurek\";i:2;s:0:\"\";}'),
(170,1,2,6,7,0,0,'192.168.106.1',1812215528,'LOG_DELETE_TOPIC','a:3:{i:0;s:32:\"Internetowa Liga Silhouette 2027\";i:1;s:5:\"jurek\";i:2;s:0:\"\";}'),
(171,2,2,0,0,0,0,'192.168.106.1',1812215598,'LOG_VIGLINK_CHECK_FAIL','a:1:{i:0;s:25:\"Przekroczono limit czasu.\";}'),
(172,0,2,0,0,0,0,'192.168.106.1',1812215602,'LOG_PURGE_CACHE',''),
(173,0,2,0,0,0,0,'192.168.106.1',1812215979,'LOG_PURGE_CACHE',''),
(174,1,2,5,10,23,0,'192.168.106.1',1812216021,'LOG_POST_EDITED','a:3:{i:0;s:41:\"Air Benchrest 50m - internetowa liga 2027\";i:1;s:6:\"heniek\";i:2;s:0:\"\";}'),
(175,0,2,0,0,0,0,'192.168.106.1',1812216584,'LOG_ADMIN_AUTH_SUCCESS',''),
(176,2,2,0,0,0,0,'192.168.106.1',1812216585,'LOG_VIGLINK_CHECK_FAIL','a:1:{i:0;s:25:\"Przekroczono limit czasu.\";}'),
(177,0,2,0,0,0,0,'192.168.106.1',1812216588,'LOG_PURGE_CACHE',''),
(178,0,2,0,0,0,0,'192.168.106.1',1812218128,'LOG_ADMIN_AUTH_SUCCESS',''),
(179,2,2,0,0,0,0,'192.168.106.1',1812218128,'LOG_VIGLINK_CHECK_FAIL','a:1:{i:0;s:25:\"Przekroczono limit czasu.\";}'),
(180,0,2,0,0,0,0,'192.168.106.1',1812218238,'LOG_CONFIG_ATTACH',''),
(181,0,2,0,0,0,0,'192.168.106.1',1812218637,'LOG_ADMIN_AUTH_SUCCESS',''),
(182,2,2,0,0,0,0,'192.168.106.1',1812218637,'LOG_VIGLINK_CHECK_FAIL','a:1:{i:0;s:25:\"Przekroczono limit czasu.\";}'),
(183,0,2,0,0,0,0,'192.168.106.1',1812218658,'LOG_CONFIG_ATTACH',''),
(184,2,2,0,0,0,0,'192.168.106.1',1812218671,'LOG_VIGLINK_CHECK_FAIL','a:1:{i:0;s:25:\"Przekroczono limit czasu.\";}'),
(185,0,2,0,0,0,0,'192.168.106.1',1812218675,'LOG_PURGE_CACHE',''),
(186,1,2,5,9,30,0,'192.168.106.1',1812218717,'LOG_POST_EDITED','a:3:{i:0;s:45:\"Re: Air Benchrest 25m - internetowa liga 2027\";i:1;s:4:\"adam\";i:2;s:0:\"\";}'),
(187,1,2,5,9,30,0,'192.168.106.1',1812218738,'LOG_DELETE_POST','a:3:{i:0;s:45:\"Re: Air Benchrest 25m - internetowa liga 2027\";i:1;s:4:\"adam\";i:2;s:0:\"\";}'),
(188,0,2,0,0,0,0,'192.168.106.1',1812220215,'LOG_ADMIN_AUTH_SUCCESS',''),
(189,2,2,0,0,0,0,'192.168.106.1',1812220215,'LOG_VIGLINK_CHECK_FAIL','a:1:{i:0;s:25:\"Przekroczono limit czasu.\";}'),
(190,0,2,0,0,0,0,'192.168.106.1',1812220226,'LOG_EXT_DISABLE','a:1:{i:0;s:11:\"tennano/osl\";}'),
(191,0,2,0,0,0,0,'192.168.106.1',1812220254,'LOG_EXT_ENABLE','a:1:{i:0;s:11:\"tennano/osl\";}'),
(192,2,2,0,0,0,0,'192.168.106.1',1812220266,'LOG_VIGLINK_CHECK_FAIL','a:1:{i:0;s:25:\"Przekroczono limit czasu.\";}'),
(193,0,2,0,0,0,0,'192.168.106.1',1812220271,'LOG_PURGE_CACHE',''),
(194,1,2,5,9,22,0,'192.168.106.1',1812220545,'LOG_POST_EDITED','a:3:{i:0;s:41:\"Air Benchrest 25m - internetowa liga 2027\";i:1;s:6:\"heniek\";i:2;s:0:\"\";}'),
(195,1,2,5,9,31,0,'192.168.106.1',1812220566,'LOG_POST_EDITED','a:3:{i:0;s:45:\"Re: Air Benchrest 25m - internetowa liga 2027\";i:1;s:4:\"adam\";i:2;s:0:\"\";}'),
(196,0,2,0,0,0,0,'192.168.106.1',1812221309,'LOG_ADMIN_AUTH_SUCCESS',''),
(197,2,2,0,0,0,0,'192.168.106.1',1812221310,'LOG_VIGLINK_CHECK_FAIL','a:1:{i:0;s:25:\"Przekroczono limit czasu.\";}'),
(198,0,2,0,0,0,0,'192.168.106.1',1812221314,'LOG_PURGE_CACHE',''),
(199,0,2,0,0,0,0,'192.168.106.1',1812221339,'LOG_EXT_DISABLE','a:1:{i:0;s:13:\"phpbb/viglink\";}'),
(200,0,2,0,0,0,0,'192.168.106.1',1812221345,'LOG_EXT_PURGE','a:1:{i:0;s:13:\"phpbb/viglink\";}'),
(201,0,2,0,0,0,0,'192.168.106.1',1812221359,'LOG_PURGE_CACHE',''),
(202,0,2,0,0,0,0,'192.168.106.1',1812221922,'LOG_PURGE_CACHE',''),
(203,1,2,5,9,22,0,'192.168.106.1',1812221950,'LOG_POST_EDITED','a:3:{i:0;s:41:\"Air Benchrest 25m - internetowa liga 2027\";i:1;s:6:\"heniek\";i:2;s:0:\"\";}'),
(204,1,2,5,9,22,0,'192.168.106.1',1812222090,'LOG_POST_EDITED','a:3:{i:0;s:41:\"Air Benchrest 25m - internetowa liga 2027\";i:1;s:6:\"heniek\";i:2;s:0:\"\";}'),
(205,0,2,0,0,0,0,'192.168.106.1',1812223195,'LOG_PURGE_CACHE',''),
(206,1,2,5,9,22,0,'192.168.106.1',1812223277,'LOG_POST_EDITED','a:3:{i:0;s:41:\"Air Benchrest 25m - internetowa liga 2027\";i:1;s:6:\"heniek\";i:2;s:0:\"\";}'),
(207,1,2,5,9,22,0,'192.168.106.1',1812223320,'LOG_POST_EDITED','a:3:{i:0;s:41:\"Air Benchrest 25m - internetowa liga 2027\";i:1;s:6:\"heniek\";i:2;s:0:\"\";}'),
(208,0,2,0,0,0,0,'192.168.106.1',1812223400,'LOG_PURGE_CACHE',''),
(209,0,2,0,0,0,0,'192.168.106.1',1812223669,'LOG_PURGE_CACHE',''),
(210,1,2,5,9,22,0,'192.168.106.1',1812223724,'LOG_POST_EDITED','a:3:{i:0;s:41:\"Air Benchrest 25m - internetowa liga 2027\";i:1;s:6:\"heniek\";i:2;s:0:\"\";}'),
(211,1,2,5,9,22,0,'192.168.106.1',1812223973,'LOG_POST_EDITED','a:3:{i:0;s:41:\"Air Benchrest 25m - internetowa liga 2027\";i:1;s:6:\"heniek\";i:2;s:0:\"\";}'),
(212,1,2,5,9,22,0,'192.168.106.1',1812224101,'LOG_POST_EDITED','a:3:{i:0;s:41:\"Air Benchrest 25m - internetowa liga 2027\";i:1;s:6:\"heniek\";i:2;s:0:\"\";}'),
(213,1,2,5,9,22,0,'192.168.106.1',1812224918,'LOG_POST_EDITED','a:3:{i:0;s:41:\"Air Benchrest 25m - internetowa liga 2027\";i:1;s:6:\"heniek\";i:2;s:0:\"\";}'),
(214,0,2,0,0,0,0,'192.168.106.1',1812224969,'LOG_PURGE_CACHE',''),
(215,0,2,0,0,0,0,'192.168.106.1',1812225924,'LOG_PURGE_CACHE',''),
(216,0,2,0,0,0,0,'192.168.106.1',1812226102,'LOG_PURGE_CACHE',''),
(217,1,2,5,9,22,0,'192.168.106.1',1812226157,'LOG_POST_EDITED','a:3:{i:0;s:41:\"Air Benchrest 25m - internetowa liga 2027\";i:1;s:6:\"heniek\";i:2;s:0:\"\";}'),
(218,1,2,5,9,31,0,'192.168.106.1',1812226179,'LOG_POST_EDITED','a:3:{i:0;s:45:\"Re: Air Benchrest 25m - internetowa liga 2027\";i:1;s:4:\"adam\";i:2;s:0:\"\";}'),
(219,1,2,5,9,0,0,'192.168.106.1',1812226231,'LOG_DELETE_TOPIC','a:3:{i:0;s:41:\"Air Benchrest 25m - internetowa liga 2027\";i:1;s:6:\"heniek\";i:2;s:0:\"\";}'),
(220,0,2,0,0,0,0,'192.168.106.1',1812226473,'LOG_PURGE_CACHE',''),
(221,1,2,5,10,23,0,'192.168.106.1',1812226536,'LOG_POST_EDITED','a:3:{i:0;s:41:\"Air Benchrest 50m - internetowa liga 2027\";i:1;s:6:\"heniek\";i:2;s:0:\"\";}'),
(222,0,2,0,0,0,0,'192.168.106.1',1812227008,'LOG_ADMIN_AUTH_SUCCESS',''),
(223,0,2,0,0,0,0,'192.168.106.1',1812227017,'LOG_PURGE_CACHE',''),
(224,0,2,0,0,0,0,'192.168.106.1',1812227527,'LOG_PURGE_CACHE',''),
(225,1,2,5,10,0,0,'192.168.106.1',1812227591,'LOG_DELETE_TOPIC','a:3:{i:0;s:41:\"Air Benchrest 50m - internetowa liga 2027\";i:1;s:6:\"heniek\";i:2;s:0:\"\";}'),
(226,1,2,5,12,0,0,'192.168.106.1',1812227949,'LOG_DELETE_TOPIC','a:3:{i:0;s:4:\"Liga\";i:1;s:5:\"admin\";i:2;s:0:\"\";}'),
(227,1,2,5,8,0,0,'192.168.106.1',1812227968,'LOG_DELETE_TOPIC','a:3:{i:0;s:37:\"Air Benchrest - internetowa liga 2027\";i:1;s:6:\"heniek\";i:2;s:0:\"\";}'),
(228,1,2,6,11,0,0,'192.168.106.1',1812227989,'LOG_DELETE_TOPIC','a:3:{i:0;s:9:\"LIGA 2027\";i:1;s:5:\"jurek\";i:2;s:0:\"\";}'),
(229,0,2,0,0,0,0,'192.168.106.1',1796555226,'LOG_ADMIN_AUTH_SUCCESS',''),
(230,0,2,0,0,0,0,'192.168.106.1',1796555232,'LOG_PURGE_CACHE',''),
(231,0,2,0,0,0,0,'192.168.106.1',1796556176,'LOG_ADMIN_AUTH_SUCCESS',''),
(232,0,2,0,0,0,0,'192.168.106.1',1796556182,'LOG_PURGE_CACHE',''),
(233,0,2,0,0,0,0,'192.168.106.1',1796563962,'LOG_ADMIN_AUTH_SUCCESS',''),
(234,0,2,0,0,0,0,'192.168.106.1',1796572259,'LOG_PURGE_CACHE',''),
(235,0,2,0,0,0,0,'192.168.106.1',1796572356,'LOG_EXT_DISABLE','a:1:{i:0;s:21:\"flerex/linkedaccounts\";}'),
(236,0,2,0,0,0,0,'192.168.106.1',1796572370,'LOG_MODULE_ADD','a:1:{i:0;s:30:\"ADM_LINKED_ACCOUNTS_MANAGEMENT\";}'),
(237,0,2,0,0,0,0,'192.168.106.1',1796572370,'LOG_EXT_PURGE','a:1:{i:0;s:21:\"flerex/linkedaccounts\";}'),
(238,0,2,0,0,0,0,'192.168.106.1',1796572375,'LOG_MODULE_ADD','a:1:{i:0;s:19:\"ADM_LINKED_ACCOUNTS\";}'),
(239,0,2,0,0,0,0,'192.168.106.1',1796572375,'LOG_MODULE_ADD','a:1:{i:0;s:28:\"ADM_LINKED_ACCOUNTS_OVERVIEW\";}'),
(240,0,2,0,0,0,0,'192.168.106.1',1796572375,'LOG_MODULE_ADD','a:1:{i:0;s:30:\"ADM_LINKED_ACCOUNTS_MANAGEMENT\";}'),
(241,0,2,0,0,0,0,'192.168.106.1',1796572375,'LOG_MODULE_ADD','a:1:{i:0;s:28:\"ADM_LINKED_ACCOUNTS_SETTINGS\";}'),
(242,0,2,0,0,0,0,'192.168.106.1',1796572375,'LOG_MODULE_ADD','a:1:{i:0;s:30:\"ADM_LINKED_ACCOUNTS_MANAGEMENT\";}'),
(243,0,2,0,0,0,0,'192.168.106.1',1796572375,'LOG_MODULE_ADD','a:1:{i:0;s:15:\"LINKED_ACCOUNTS\";}'),
(244,0,2,0,0,0,0,'192.168.106.1',1796572375,'LOG_MODULE_ADD','a:1:{i:0;s:26:\"LINKED_ACCOUNTS_MANAGEMENT\";}'),
(245,0,2,0,0,0,0,'192.168.106.1',1796572375,'LOG_MODULE_ADD','a:1:{i:0;s:15:\"LINKING_ACCOUNT\";}'),
(246,0,2,0,0,0,0,'192.168.106.1',1796572375,'LOG_EXT_ENABLE','a:1:{i:0;s:21:\"flerex/linkedaccounts\";}'),
(247,1,2,2,14,0,0,'192.168.106.1',1804349539,'LOG_DELETE_TOPIC','a:3:{i:0;s:11:\"Liga PCZ10m\";i:1;s:4:\"adam\";i:2;s:0:\"\";}'),
(248,0,2,0,0,0,0,'192.168.106.1',1796579238,'LOG_ADMIN_AUTH_SUCCESS',''),
(249,0,2,0,0,0,0,'192.168.106.1',1796579243,'LOG_PURGE_CACHE',''),
(250,0,2,0,0,0,0,'192.168.106.1',1796579262,'LOG_EXT_DISABLE','a:1:{i:0;s:11:\"tennano/osl\";}'),
(251,0,2,0,0,0,0,'192.168.106.1',1796579267,'LOG_EXT_ENABLE','a:1:{i:0;s:11:\"tennano/osl\";}'),
(252,0,2,0,0,0,0,'192.168.106.1',1796579391,'LOG_EXT_DISABLE','a:1:{i:0;s:11:\"tennano/osl\";}'),
(253,0,2,0,0,0,0,'192.168.106.1',1796579412,'LOG_PURGE_CACHE',''),
(254,0,2,0,0,0,0,'192.168.106.1',1796580844,'LOG_PURGE_CACHE',''),
(255,0,2,0,0,0,0,'192.168.106.1',1796580854,'LOG_EXT_ENABLE','a:1:{i:0;s:11:\"tennano/osl\";}'),
(256,0,2,0,0,0,0,'192.168.106.1',1796580862,'LOG_PURGE_CACHE',''),
(257,1,2,6,13,0,0,'192.168.106.1',1796580878,'LOG_DELETE_TOPIC','a:3:{i:0;s:31:\"Internetowa Liga Silhoutte 2027\";i:1;s:5:\"jurek\";i:2;s:0:\"\";}'),
(258,1,85,6,15,44,0,'192.168.106.1',1796581271,'LOG_POST_EDITED','a:3:{i:0;s:36:\"Re: Internetowa LiGA Silhouette 2027\";i:1;s:6:\"heniek\";i:2;s:0:\"\";}'),
(259,0,2,0,0,0,0,'192.168.106.1',1796582477,'LOG_ADMIN_AUTH_SUCCESS',''),
(260,0,2,0,0,0,0,'192.168.106.1',1796584524,'LOG_PURGE_CACHE',''),
(261,0,2,0,0,0,0,'192.168.106.1',1796589420,'LOG_PURGE_CACHE',''),
(262,0,2,0,0,0,0,'192.168.106.1',1796594724,'LOG_CONFIG_COOKIE',''),
(263,0,2,0,0,0,0,'192.168.106.1',1796594730,'LOG_PURGE_CACHE',''),
(264,0,2,0,0,0,0,'192.168.106.1',1796594751,'LOG_PURGE_SESSIONS',''),
(265,1,2,6,15,44,0,'192.168.106.1',1796594813,'LOG_DELETE_POST','a:3:{i:0;s:36:\"Re: Internetowa LiGA Silhouette 2027\";i:1;s:6:\"heniek\";i:2;s:0:\"\";}'),
(266,1,2,6,15,0,0,'192.168.106.1',1796594827,'LOG_DELETE_TOPIC','a:3:{i:0;s:32:\"Internetowa LiGA Silhouette 2027\";i:1;s:5:\"jurek\";i:2;s:0:\"\";}'),
(267,1,2,5,16,0,0,'192.168.106.1',1796594846,'LOG_DELETE_TOPIC','a:3:{i:0;s:35:\"Internetowa Liga Air Benchrest 2027\";i:1;s:6:\"heniek\";i:2;s:0:\"\";}'),
(268,0,2,0,0,0,0,'192.168.106.1',1796594885,'LOG_ADMIN_AUTH_SUCCESS',''),
(269,0,2,0,0,0,0,'192.168.106.1',1796599998,'LOG_LANGUAGE_PACK_INSTALLED','a:1:{i:0;s:5:\"Czech\";}'),
(270,0,2,0,0,0,0,'192.168.106.1',1796600107,'LOG_LANGUAGE_PACK_INSTALLED','a:1:{i:0;s:26:\"German (Casual Honorifics)\";}'),
(271,0,2,0,0,0,0,'192.168.106.1',1796657375,'LOG_ADMIN_AUTH_SUCCESS',''),
(272,0,2,0,0,0,0,'192.168.106.1',1796657475,'LOG_PURGE_CACHE',''),
(273,0,2,0,0,0,0,'192.168.106.1',1797009246,'LOG_EXT_DISABLE','a:1:{i:0;s:11:\"tennano/osl\";}'),
(274,0,2,0,0,0,0,'192.168.106.1',1797009257,'LOG_MODULE_ADD','a:1:{i:0;s:13:\"ACP_OSL_TITLE\";}'),
(275,0,2,0,0,0,0,'192.168.106.1',1797009257,'LOG_MODULE_ADD','a:1:{i:0;s:24:\"ACP_OSL_CREATOR_OVERVIEW\";}'),
(276,0,2,0,0,0,0,'192.168.106.1',1797009257,'LOG_EXT_ENABLE','a:1:{i:0;s:11:\"tennano/osl\";}'),
(277,0,2,0,0,0,0,'192.168.106.1',1797009267,'LOG_PURGE_CACHE',''),
(278,0,2,0,0,0,0,'192.168.106.1',1797009362,'LOG_PURGE_CACHE',''),
(279,0,2,0,0,0,0,'192.168.106.1',1797009452,'LOG_EXT_DISABLE','a:1:{i:0;s:11:\"tennano/osl\";}'),
(280,0,2,0,0,0,0,'192.168.106.1',1797009461,'LOG_EXT_PURGE','a:1:{i:0;s:11:\"tennano/osl\";}'),
(281,0,2,0,0,0,0,'192.168.106.1',1797009470,'LOG_MODULE_ADD','a:1:{i:0;s:13:\"ACP_OSL_TITLE\";}'),
(282,0,2,0,0,0,0,'192.168.106.1',1797009470,'LOG_MODULE_ADD','a:1:{i:0;s:24:\"ACP_OSL_CREATOR_OVERVIEW\";}'),
(283,0,2,0,0,0,0,'192.168.106.1',1797009470,'LOG_EXT_ENABLE','a:1:{i:0;s:11:\"tennano/osl\";}'),
(284,0,2,0,0,0,0,'192.168.106.1',1797009976,'LOG_EXT_DISABLE','a:1:{i:0;s:11:\"tennano/osl\";}'),
(285,0,2,0,0,0,0,'192.168.106.1',1797009982,'LOG_EXT_PURGE','a:1:{i:0;s:11:\"tennano/osl\";}'),
(286,0,2,0,0,0,0,'192.168.106.1',1797009990,'LOG_MODULE_ADD','a:1:{i:0;s:13:\"ACP_OSL_TITLE\";}'),
(287,0,2,0,0,0,0,'192.168.106.1',1797009990,'LOG_MODULE_ADD','a:1:{i:0;s:24:\"ACP_OSL_CREATOR_OVERVIEW\";}'),
(288,0,2,0,0,0,0,'192.168.106.1',1797009990,'LOG_EXT_ENABLE','a:1:{i:0;s:11:\"tennano/osl\";}'),
(289,0,2,0,0,0,0,'192.168.106.1',1797010070,'LOG_PURGE_CACHE',''),
(290,0,2,0,0,0,0,'192.168.106.1',1797010196,'LOG_EXT_DISABLE','a:1:{i:0;s:11:\"tennano/osl\";}'),
(291,0,2,0,0,0,0,'192.168.106.1',1797010202,'LOG_EXT_ENABLE','a:1:{i:0;s:11:\"tennano/osl\";}'),
(292,0,2,0,0,0,0,'192.168.106.1',1797010298,'LOG_EXT_DISABLE','a:1:{i:0;s:11:\"tennano/osl\";}'),
(293,0,2,0,0,0,0,'192.168.106.1',1797010302,'LOG_EXT_PURGE','a:1:{i:0;s:11:\"tennano/osl\";}'),
(294,0,2,0,0,0,0,'192.168.106.1',1797010333,'LOG_MODULE_ADD','a:1:{i:0;s:13:\"ACP_OSL_TITLE\";}'),
(295,0,2,0,0,0,0,'192.168.106.1',1797010333,'LOG_MODULE_ADD','a:1:{i:0;s:24:\"ACP_OSL_CREATOR_OVERVIEW\";}'),
(296,0,2,0,0,0,0,'192.168.106.1',1797010333,'LOG_EXT_ENABLE','a:1:{i:0;s:11:\"tennano/osl\";}'),
(297,0,2,0,0,0,0,'192.168.106.1',1797010343,'LOG_PURGE_CACHE',''),
(298,0,2,0,0,0,0,'192.168.106.1',1797010747,'LOG_PURGE_CACHE',''),
(299,0,2,0,0,0,0,'192.168.106.1',1797010843,'LOG_PURGE_CACHE',''),
(300,0,2,0,0,0,0,'192.168.106.1',1797011189,'LOG_PURGE_CACHE',''),
(301,0,2,0,0,0,0,'192.168.106.1',1797011795,'LOG_EXT_DISABLE','a:1:{i:0;s:11:\"tennano/osl\";}'),
(302,0,2,0,0,0,0,'192.168.106.1',1797012300,'LOG_EXT_ENABLE','a:1:{i:0;s:11:\"tennano/osl\";}'),
(303,0,2,0,0,0,0,'192.168.106.1',1797013125,'LOG_EXT_DISABLE','a:1:{i:0;s:11:\"tennano/osl\";}'),
(304,0,2,0,0,0,0,'192.168.106.1',1797013155,'LOG_PURGE_CACHE',''),
(305,0,2,0,0,0,0,'192.168.106.1',1797013166,'LOG_EXT_ENABLE','a:1:{i:0;s:11:\"tennano/osl\";}'),
(306,0,2,0,0,0,0,'192.168.106.1',1797013196,'LOG_PURGE_CACHE',''),
(307,0,2,0,0,0,0,'192.168.106.1',1797015860,'LOG_PURGE_CACHE',''),
(308,1,84,5,18,0,0,'192.168.106.1',1797016868,'LOG_DELETE_TOPIC','a:3:{i:0;s:36:\"Internetowa Liga Benchrest 2026/2027\";i:1;s:6:\"heniek\";i:2;s:0:\"\";}'),
(309,1,88,5,19,0,0,'192.168.106.1',1797017433,'LOG_DELETE_TOPIC','a:3:{i:0;s:15:\"Liga Bench 2027\";i:1;s:4:\"adam\";i:2;s:0:\"\";}'),
(310,0,2,0,0,0,0,'192.168.106.1',1775169642,'LOG_ADMIN_AUTH_SUCCESS',''),
(311,0,2,0,0,0,0,'192.168.106.1',1775169649,'LOG_PURGE_CACHE',''),
(312,0,2,0,0,0,0,'192.168.106.1',1775169840,'LOG_PURGE_CACHE',''),
(313,0,2,0,0,0,0,'192.168.106.1',1775170105,'LOG_PURGE_CACHE',''),
(314,0,2,0,0,0,0,'192.168.106.1',1775170446,'LOG_ADMIN_AUTH_SUCCESS',''),
(315,0,2,0,0,0,0,'192.168.106.1',1775170454,'LOG_PURGE_CACHE',''),
(316,1,2,5,20,0,0,'192.168.106.1',1775171542,'LOG_TOPIC_TYPE_CHANGED','a:1:{i:0;s:36:\"Internetowa Liga Benchrest 2026/2027\";}'),
(317,1,2,5,21,0,0,'192.168.106.1',1775171619,'LOG_TOPIC_TYPE_CHANGED','a:1:{i:0;s:18:\"Liga Bench 06_2027\";}'),
(318,1,2,6,17,0,0,'192.168.106.1',1775171654,'LOG_TOPIC_TYPE_CHANGED','a:1:{i:0;s:37:\"Internetowa Liga Silhouette 2026/2027\";}'),
(319,0,2,0,0,0,0,'192.168.106.1',1775216840,'LOG_ADMIN_AUTH_SUCCESS',''),
(320,0,2,0,0,0,0,'192.168.106.1',1775216877,'LOG_CONFIG_SERVER',''),
(321,0,2,0,0,0,0,'192.168.106.1',1775216894,'LOG_CONFIG_SERVER',''),
(322,0,2,0,0,0,0,'192.168.106.1',1775216974,'LOG_CONFIG_SERVER',''),
(323,0,2,0,0,0,0,'192.168.106.1',1775216979,'LOG_PURGE_CACHE',''),
(324,0,2,0,0,0,0,'192.168.106.1',1775217035,'LOG_CONFIG_SERVER',''),
(325,0,2,0,0,0,0,'192.168.106.1',1775218618,'LOG_ADMIN_AUTH_SUCCESS',''),
(326,0,2,0,0,0,0,'192.168.106.1',1775218659,'LOG_CONFIG_SERVER',''),
(327,0,2,0,0,0,0,'192.168.106.1',1775218669,'LOG_PURGE_CACHE',''),
(328,0,2,0,0,0,0,'192.168.106.1',1775218675,'LOG_PURGE_SESSIONS',''),
(329,0,2,0,0,0,0,'192.168.106.1',1775218713,'LOG_ADMIN_AUTH_SUCCESS',''),
(330,1,2,9,22,0,0,'192.168.106.1',1775222243,'LOG_DELETE_TOPIC','a:3:{i:0;s:4:\"nowy\";i:1;s:5:\"admin\";i:2;s:0:\"\";}'),
(331,0,2,0,0,0,0,'192.168.106.1',1775240961,'LOG_CONFIG_SERVER',''),
(332,0,2,0,0,0,0,'192.168.106.1',1775241011,'LOG_CONFIG_COOKIE',''),
(333,0,2,0,0,0,0,'192.168.106.1',1775241106,'LOG_CONFIG_COOKIE',''),
(334,0,2,0,0,0,0,'192.168.106.1',1775241118,'LOG_CONFIG_SERVER',''),
(335,0,2,0,0,0,0,'192.168.106.1',1776110167,'LOG_ADMIN_AUTH_SUCCESS',''),
(336,0,2,0,0,0,0,'192.168.106.1',1776110208,'LOG_CONFIG_COOKIE',''),
(337,0,2,0,0,0,0,'192.168.106.1',1776110243,'LOG_CONFIG_SERVER',''),
(338,0,2,0,0,0,0,'192.168.106.1',1776110292,'LOG_CONFIG_SERVER',''),
(339,0,2,0,0,0,0,'192.168.106.1',1776110304,'LOG_CONFIG_COOKIE',''),
(340,0,2,0,0,0,0,'192.168.106.1',1797121016,'LOG_ADMIN_AUTH_SUCCESS',''),
(341,1,2,5,20,69,0,'192.168.106.1',1797121919,'LOG_DELETE_POST','a:3:{i:0;s:40:\"Re: Internetowa Liga Benchrest 2026/2027\";i:1;s:5:\"admin\";i:2;s:0:\"\";}'),
(342,1,2,9,23,0,0,'192.168.106.1',1797121933,'LOG_DELETE_TOPIC','a:3:{i:0;s:5:\"temat\";i:1;s:5:\"admin\";i:2;s:0:\"\";}'),
(343,0,2,0,0,0,0,'192.168.106.1',1797121955,'LOG_CONFIG_ATTACH',''),
(344,0,2,0,0,0,0,'192.168.106.1',1797122013,'LOG_PURGE_CACHE',''),
(345,1,2,5,20,67,0,'192.168.106.1',1797122061,'LOG_POST_EDITED','a:3:{i:0;s:40:\"Re: Internetowa Liga Benchrest 2026/2027\";i:1;s:5:\"jurek\";i:2;s:0:\"\";}'),
(346,1,2,5,20,67,0,'192.168.106.1',1797122111,'LOG_POST_EDITED','a:3:{i:0;s:40:\"Re: Internetowa Liga Benchrest 2026/2027\";i:1;s:5:\"jurek\";i:2;s:0:\"\";}'),
(347,1,2,5,20,67,0,'192.168.106.1',1797122171,'LOG_POST_EDITED','a:3:{i:0;s:40:\"Re: Internetowa Liga Benchrest 2026/2027\";i:1;s:5:\"jurek\";i:2;s:0:\"\";}'),
(348,0,2,0,0,0,0,'192.168.106.1',1797122282,'LOG_CONFIG_ATTACH',''),
(349,0,2,0,0,0,0,'192.168.106.1',1797122332,'LOG_CONFIG_ATTACH',''),
(350,0,2,0,0,0,0,'192.168.106.1',1797122338,'LOG_PURGE_CACHE',''),
(351,1,2,9,25,72,0,'192.168.106.1',1797122437,'LOG_DELETE_POST','a:3:{i:0;s:9:\"Re: temat\";i:1;s:5:\"admin\";i:2;s:0:\"\";}'),
(352,1,2,9,24,0,0,'192.168.106.1',1797122473,'LOG_DELETE_TOPIC','a:3:{i:0;s:5:\"temat\";i:1;s:5:\"admin\";i:2;s:0:\"\";}'),
(353,0,2,0,0,0,0,'192.168.106.1',1797122494,'LOG_CONFIG_ATTACH',''),
(354,0,2,0,0,0,0,'192.168.106.1',1797122500,'LOG_PURGE_CACHE',''),
(355,0,2,0,0,0,0,'192.168.106.1',1797122935,'LOG_CONFIG_ATTACH',''),
(356,0,2,0,0,0,0,'192.168.106.1',1797122943,'LOG_PURGE_CACHE',''),
(357,1,2,5,20,75,0,'192.168.106.1',1797123052,'LOG_DELETE_POST','a:3:{i:0;s:40:\"Re: Internetowa Liga Benchrest 2026/2027\";i:1;s:5:\"admin\";i:2;s:0:\"\";}'),
(358,1,2,5,20,73,0,'192.168.106.1',1797123061,'LOG_DELETE_POST','a:3:{i:0;s:40:\"Re: Internetowa Liga Benchrest 2026/2027\";i:1;s:5:\"admin\";i:2;s:0:\"\";}'),
(359,1,2,5,20,67,0,'192.168.106.1',1797123110,'LOG_POST_EDITED','a:3:{i:0;s:40:\"Re: Internetowa Liga Benchrest 2026/2027\";i:1;s:5:\"jurek\";i:2;s:0:\"\";}'),
(360,0,2,0,0,0,0,'192.168.106.1',1797123284,'LOG_ADMIN_AUTH_SUCCESS',''),
(361,0,2,0,0,0,0,'192.168.106.1',1797123289,'LOG_PURGE_CACHE',''),
(362,0,2,0,0,0,0,'192.168.106.1',1797125493,'LOG_PURGE_CACHE',''),
(363,0,2,0,0,0,0,'192.168.106.1',1797126509,'LOG_ADMIN_AUTH_FAIL',''),
(364,0,2,0,0,0,0,'192.168.106.1',1797126517,'LOG_ADMIN_AUTH_SUCCESS',''),
(365,1,2,9,25,0,0,'192.168.106.1',1797198754,'LOG_DELETE_TOPIC','a:3:{i:0;s:5:\"temat\";i:1;s:5:\"admin\";i:2;s:0:\"\";}'),
(366,0,2,0,0,0,0,'192.168.106.1',1797252497,'LOG_ADMIN_AUTH_SUCCESS',''),
(367,0,2,0,0,0,0,'192.168.106.1',1797252501,'LOG_PURGE_CACHE',''),
(368,0,2,0,0,0,0,'192.168.106.1',1797253202,'LOG_PURGE_CACHE',''),
(369,0,2,0,0,0,0,'192.168.106.1',1797253404,'LOG_PURGE_CACHE',''),
(370,3,2,0,0,0,2,'192.168.106.1',1797253843,'LOG_USER_NEW_PASSWORD','a:1:{i:0;s:5:\"admin\";}'),
(371,0,2,0,0,0,0,'192.168.106.1',1797254005,'LOG_CONFIG_COOKIE',''),
(372,0,2,0,0,0,0,'192.168.106.1',1797254052,'LOG_CONFIG_SERVER',''),
(373,0,2,0,0,0,0,'192.168.106.1',1797254075,'LOG_CONFIG_SETTINGS',''),
(374,0,2,0,0,0,0,'192.168.106.1',1797254093,'LOG_PURGE_CACHE','');
/*!40000 ALTER TABLE `phpbb_log` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_login_attempts`
--

DROP TABLE IF EXISTS `phpbb_login_attempts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_login_attempts` (
  `attempt_ip` varchar(40) NOT NULL DEFAULT '',
  `attempt_browser` varchar(150) NOT NULL DEFAULT '',
  `attempt_forwarded_for` varchar(255) NOT NULL DEFAULT '',
  `attempt_time` int(11) unsigned NOT NULL DEFAULT 0,
  `user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `username` varchar(255) NOT NULL DEFAULT '0',
  `username_clean` varchar(255) NOT NULL DEFAULT '0',
  KEY `att_ip` (`attempt_ip`,`attempt_time`),
  KEY `att_for` (`attempt_forwarded_for`,`attempt_time`),
  KEY `att_time` (`attempt_time`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_login_attempts`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_login_attempts` WRITE;
/*!40000 ALTER TABLE `phpbb_login_attempts` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_login_attempts` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_migrations`
--

DROP TABLE IF EXISTS `phpbb_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_migrations` (
  `migration_name` varchar(255) NOT NULL DEFAULT '',
  `migration_depends_on` text NOT NULL,
  `migration_schema_done` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `migration_data_done` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `migration_data_state` text NOT NULL,
  `migration_start_time` int(11) unsigned NOT NULL DEFAULT 0,
  `migration_end_time` int(11) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`migration_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_migrations`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_migrations` WRITE;
/*!40000 ALTER TABLE `phpbb_migrations` DISABLE KEYS */;
INSERT INTO `phpbb_migrations` VALUES
('\\flerex\\linkedaccounts\\migrations\\release_0_1_0_data','a:1:{i:0;s:55:\"\\flerex\\linkedaccounts\\migrations\\release_0_1_0_schemas\";}',1,1,'',1796572375,1796572375),
('\\flerex\\linkedaccounts\\migrations\\release_0_1_0_schemas','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v320\\v320\";}',1,1,'',1796572375,1796572375),
('\\flerex\\linkedaccounts\\migrations\\release_0_2_0_data','a:1:{i:0;s:55:\"\\flerex\\linkedaccounts\\migrations\\release_0_1_0_schemas\";}',1,1,'',1796572375,1796572375),
('\\flerex\\linkedaccounts\\migrations\\release_1_1_0_data','a:1:{i:0;s:52:\"\\flerex\\linkedaccounts\\migrations\\release_0_2_0_data\";}',1,1,'',1796572375,1796572375),
('\\flerex\\linkedaccounts\\migrations\\release_1_1_3_data','a:1:{i:0;s:52:\"\\flerex\\linkedaccounts\\migrations\\release_1_1_0_data\";}',1,1,'',1796572375,1796572375),
('\\flerex\\linkedaccounts\\migrations\\release_1_2_0_data','a:1:{i:0;s:52:\"\\flerex\\linkedaccounts\\migrations\\release_1_1_0_data\";}',1,1,'',1796572375,1796572375),
('\\flerex\\linkedaccounts\\migrations\\release_1_3_0_data','a:1:{i:0;s:52:\"\\flerex\\linkedaccounts\\migrations\\release_1_2_0_data\";}',1,1,'',1796572375,1796572375),
('\\flerex\\linkedaccounts\\migrations\\release_2_1_0_data','a:1:{i:0;s:52:\"\\flerex\\linkedaccounts\\migrations\\release_1_3_0_data\";}',1,1,'',1796572375,1796572375),
('\\flerex\\linkedaccounts\\migrations\\release_2_2_0_data','a:1:{i:0;s:52:\"\\flerex\\linkedaccounts\\migrations\\release_2_1_0_data\";}',1,1,'',1796572375,1796572375),
('\\phpbb\\db\\migration\\data\\v30x\\local_url_bbcode','a:1:{i:0;s:48:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_12_rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_0','a:0:{}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_1','a:1:{i:0;s:47:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_1_rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_10','a:1:{i:0;s:48:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_10_rc3\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_10_rc1','a:1:{i:0;s:43:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_9\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_10_rc2','a:1:{i:0;s:48:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_10_rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_10_rc3','a:1:{i:0;s:48:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_10_rc2\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_11','a:1:{i:0;s:48:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_11_rc2\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_11_rc1','a:1:{i:0;s:44:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_10\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_11_rc2','a:1:{i:0;s:48:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_11_rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_12','a:1:{i:0;s:48:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_12_rc3\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_12_rc1','a:1:{i:0;s:44:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_11\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_12_rc2','a:1:{i:0;s:48:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_12_rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_12_rc3','a:1:{i:0;s:48:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_12_rc2\";}',1,1,'',1796218002,1796218002),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_13','a:1:{i:0;s:48:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_13_rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_13_pl1','a:1:{i:0;s:44:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_13\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_13_rc1','a:1:{i:0;s:44:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_12\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_14','a:1:{i:0;s:48:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_14_rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_14_rc1','a:1:{i:0;s:44:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_13\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_1_rc1','a:1:{i:0;s:43:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_0\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_2','a:1:{i:0;s:47:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_2_rc2\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_2_rc1','a:1:{i:0;s:43:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_2_rc2','a:1:{i:0;s:47:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_2_rc1\";}',1,1,'',1796218002,1796218002),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_3','a:1:{i:0;s:47:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_3_rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_3_rc1','a:1:{i:0;s:43:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_2\";}',1,1,'',1796218002,1796218002),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_4','a:1:{i:0;s:47:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_4_rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_4_rc1','a:1:{i:0;s:43:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_3\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_5','a:1:{i:0;s:52:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_5_rc1part2\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_5_rc1','a:1:{i:0;s:43:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_4\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_5_rc1part2','a:1:{i:0;s:47:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_5_rc1\";}',1,1,'',1796218002,1796218002),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_6','a:1:{i:0;s:47:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_6_rc4\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_6_rc1','a:1:{i:0;s:43:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_5\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_6_rc2','a:1:{i:0;s:47:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_6_rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_6_rc3','a:1:{i:0;s:47:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_6_rc2\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_6_rc4','a:1:{i:0;s:47:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_6_rc3\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_7','a:1:{i:0;s:47:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_7_rc2\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_7_pl1','a:1:{i:0;s:43:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_7\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_7_rc1','a:1:{i:0;s:43:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_6\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_7_rc2','a:1:{i:0;s:47:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_7_rc1\";}',1,1,'',1796218002,1796218002),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_8','a:1:{i:0;s:47:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_8_rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_8_rc1','a:1:{i:0;s:47:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_7_pl1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_9','a:1:{i:0;s:47:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_9_rc4\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_9_rc1','a:1:{i:0;s:43:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_8\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_9_rc2','a:1:{i:0;s:47:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_9_rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_9_rc3','a:1:{i:0;s:47:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_9_rc2\";}',1,1,'',1796218002,1796218002),
('\\phpbb\\db\\migration\\data\\v30x\\release_3_0_9_rc4','a:1:{i:0;s:47:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_9_rc3\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\acp_prune_users_module','a:1:{i:0;s:35:\"\\phpbb\\db\\migration\\data\\v310\\beta1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\acp_style_components_module','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\dev\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\allow_cdn','a:1:{i:0;s:43:\"\\phpbb\\db\\migration\\data\\v310\\jquery_update\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\alpha1','a:18:{i:0;s:46:\"\\phpbb\\db\\migration\\data\\v30x\\local_url_bbcode\";i:1;s:44:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_12\";i:2;s:57:\"\\phpbb\\db\\migration\\data\\v310\\acp_style_components_module\";i:3;s:39:\"\\phpbb\\db\\migration\\data\\v310\\allow_cdn\";i:4;s:49:\"\\phpbb\\db\\migration\\data\\v310\\auth_provider_oauth\";i:5;s:37:\"\\phpbb\\db\\migration\\data\\v310\\avatars\";i:6;s:40:\"\\phpbb\\db\\migration\\data\\v310\\boardindex\";i:7;s:44:\"\\phpbb\\db\\migration\\data\\v310\\config_db_text\";i:8;s:45:\"\\phpbb\\db\\migration\\data\\v310\\forgot_password\";i:9;s:41:\"\\phpbb\\db\\migration\\data\\v310\\mod_rewrite\";i:10;s:49:\"\\phpbb\\db\\migration\\data\\v310\\mysql_fulltext_drop\";i:11;s:40:\"\\phpbb\\db\\migration\\data\\v310\\namespaces\";i:12;s:48:\"\\phpbb\\db\\migration\\data\\v310\\notifications_cron\";i:13;s:60:\"\\phpbb\\db\\migration\\data\\v310\\notification_options_reconvert\";i:14;s:38:\"\\phpbb\\db\\migration\\data\\v310\\plupload\";i:15;s:51:\"\\phpbb\\db\\migration\\data\\v310\\signature_module_auth\";i:16;s:52:\"\\phpbb\\db\\migration\\data\\v310\\softdelete_mcp_modules\";i:17;s:38:\"\\phpbb\\db\\migration\\data\\v310\\teampage\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\alpha2','a:2:{i:0;s:36:\"\\phpbb\\db\\migration\\data\\v310\\alpha1\";i:1;s:51:\"\\phpbb\\db\\migration\\data\\v310\\notifications_cron_p2\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\alpha3','a:4:{i:0;s:36:\"\\phpbb\\db\\migration\\data\\v310\\alpha2\";i:1;s:42:\"\\phpbb\\db\\migration\\data\\v310\\avatar_types\";i:2;s:39:\"\\phpbb\\db\\migration\\data\\v310\\passwords\";i:3;s:48:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_types\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\auth_provider_oauth','a:1:{i:0;s:43:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_0\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\auth_provider_oauth2','a:1:{i:0;s:49:\"\\phpbb\\db\\migration\\data\\v310\\auth_provider_oauth\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\avatar_types','a:2:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\dev\";i:1;s:37:\"\\phpbb\\db\\migration\\data\\v310\\avatars\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\avatars','a:1:{i:0;s:44:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_11\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\beta1','a:7:{i:0;s:36:\"\\phpbb\\db\\migration\\data\\v310\\alpha3\";i:1;s:42:\"\\phpbb\\db\\migration\\data\\v310\\passwords_p2\";i:2;s:52:\"\\phpbb\\db\\migration\\data\\v310\\postgres_fulltext_drop\";i:3;s:63:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_change_load_settings\";i:4;s:51:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_location\";i:5;s:54:\"\\phpbb\\db\\migration\\data\\v310\\soft_delete_mod_convert2\";i:6;s:48:\"\\phpbb\\db\\migration\\data\\v310\\ucp_popuppm_module\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\beta2','a:3:{i:0;s:35:\"\\phpbb\\db\\migration\\data\\v310\\beta1\";i:1;s:52:\"\\phpbb\\db\\migration\\data\\v310\\acp_prune_users_module\";i:2;s:59:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_location_cleanup\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\beta3','a:6:{i:0;s:35:\"\\phpbb\\db\\migration\\data\\v310\\beta2\";i:1;s:50:\"\\phpbb\\db\\migration\\data\\v310\\auth_provider_oauth2\";i:2;s:48:\"\\phpbb\\db\\migration\\data\\v310\\board_contact_name\";i:3;s:44:\"\\phpbb\\db\\migration\\data\\v310\\jquery_update2\";i:4;s:50:\"\\phpbb\\db\\migration\\data\\v310\\live_searches_config\";i:5;s:49:\"\\phpbb\\db\\migration\\data\\v310\\prune_shadow_topics\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\beta4','a:3:{i:0;s:35:\"\\phpbb\\db\\migration\\data\\v310\\beta3\";i:1;s:69:\"\\phpbb\\db\\migration\\data\\v310\\extensions_version_check_force_unstable\";i:2;s:58:\"\\phpbb\\db\\migration\\data\\v310\\reset_missing_captcha_plugin\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\board_contact_name','a:1:{i:0;s:35:\"\\phpbb\\db\\migration\\data\\v310\\beta2\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\boardindex','a:0:{}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\bot_update','a:2:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\rc6\";i:1;s:37:\"\\phpbb\\db\\migration\\data\\v310\\avatars\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\captcha_plugins','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\rc2\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\config_db_text','a:1:{i:0;s:44:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_11\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\contact_admin_acp_module','a:0:{}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\contact_admin_form','a:1:{i:0;s:44:\"\\phpbb\\db\\migration\\data\\v310\\config_db_text\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\dev','a:5:{i:0;s:40:\"\\phpbb\\db\\migration\\data\\v310\\extensions\";i:1;s:45:\"\\phpbb\\db\\migration\\data\\v310\\style_update_p2\";i:2;s:41:\"\\phpbb\\db\\migration\\data\\v310\\timezone_p2\";i:3;s:52:\"\\phpbb\\db\\migration\\data\\v310\\reported_posts_display\";i:4;s:46:\"\\phpbb\\db\\migration\\data\\v310\\migrations_table\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\extensions','a:1:{i:0;s:44:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_11\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\extensions_version_check_force_unstable','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\dev\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\forgot_password','a:1:{i:0;s:44:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_11\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\gold','a:2:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\rc6\";i:1;s:40:\"\\phpbb\\db\\migration\\data\\v310\\bot_update\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\jquery_update','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\dev\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\jquery_update2','a:1:{i:0;s:43:\"\\phpbb\\db\\migration\\data\\v310\\jquery_update\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\live_searches_config','a:0:{}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\migrations_table','a:0:{}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\mod_rewrite','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\dev\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\mysql_fulltext_drop','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\dev\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\namespaces','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\dev\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\notification_options_reconvert','a:1:{i:0;s:54:\"\\phpbb\\db\\migration\\data\\v310\\notifications_schema_fix\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\notifications','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\dev\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\notifications_cron','a:1:{i:0;s:43:\"\\phpbb\\db\\migration\\data\\v310\\notifications\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\notifications_cron_p2','a:1:{i:0;s:48:\"\\phpbb\\db\\migration\\data\\v310\\notifications_cron\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\notifications_schema_fix','a:1:{i:0;s:43:\"\\phpbb\\db\\migration\\data\\v310\\notifications\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\notifications_use_full_name','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\rc3\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\passwords','a:1:{i:0;s:44:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_11\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\passwords_convert_p1','a:1:{i:0;s:42:\"\\phpbb\\db\\migration\\data\\v310\\passwords_p2\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\passwords_convert_p2','a:1:{i:0;s:50:\"\\phpbb\\db\\migration\\data\\v310\\passwords_convert_p1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\passwords_p2','a:1:{i:0;s:39:\"\\phpbb\\db\\migration\\data\\v310\\passwords\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\plupload','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\dev\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\postgres_fulltext_drop','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\dev\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\profilefield_aol','a:1:{i:0;s:56:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_yahoo_cleanup\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\profilefield_aol_cleanup','a:1:{i:0;s:46:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_aol\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\profilefield_change_load_settings','a:1:{i:0;s:54:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_aol_cleanup\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\profilefield_cleanup','a:2:{i:0;s:52:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_interests\";i:1;s:53:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_occupation\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\profilefield_contact_field','a:1:{i:0;s:56:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_on_memberlist\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\profilefield_facebook','a:3:{i:0;s:56:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_contact_field\";i:1;s:55:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_show_novalue\";i:2;s:48:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_types\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\profilefield_field_validation_length','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\rc3\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\profilefield_googleplus','a:3:{i:0;s:56:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_contact_field\";i:1;s:55:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_show_novalue\";i:2;s:48:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_types\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\profilefield_icq','a:1:{i:0;s:56:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_contact_field\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\profilefield_icq_cleanup','a:1:{i:0;s:46:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_icq\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\profilefield_interests','a:2:{i:0;s:48:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_types\";i:1;s:55:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_show_novalue\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\profilefield_location','a:2:{i:0;s:48:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_types\";i:1;s:56:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_on_memberlist\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\profilefield_location_cleanup','a:1:{i:0;s:51:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_location\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\profilefield_occupation','a:1:{i:0;s:52:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_interests\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\profilefield_on_memberlist','a:1:{i:0;s:50:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_cleanup\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\profilefield_show_novalue','a:1:{i:0;s:48:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_types\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\profilefield_skype','a:3:{i:0;s:56:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_contact_field\";i:1;s:55:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_show_novalue\";i:2;s:48:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_types\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\profilefield_twitter','a:3:{i:0;s:56:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_contact_field\";i:1;s:55:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_show_novalue\";i:2;s:48:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_types\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\profilefield_types','a:1:{i:0;s:36:\"\\phpbb\\db\\migration\\data\\v310\\alpha2\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\profilefield_website','a:2:{i:0;s:56:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_on_memberlist\";i:1;s:54:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_icq_cleanup\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\profilefield_website_cleanup','a:1:{i:0;s:50:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_website\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\profilefield_wlm','a:1:{i:0;s:58:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_website_cleanup\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\profilefield_wlm_cleanup','a:1:{i:0;s:46:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_wlm\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\profilefield_yahoo','a:1:{i:0;s:54:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_wlm_cleanup\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\profilefield_yahoo_cleanup','a:1:{i:0;s:48:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_yahoo\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\profilefield_youtube','a:3:{i:0;s:56:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_contact_field\";i:1;s:55:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_show_novalue\";i:2;s:48:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_types\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\prune_shadow_topics','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\dev\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\rc1','a:9:{i:0;s:35:\"\\phpbb\\db\\migration\\data\\v310\\beta4\";i:1;s:54:\"\\phpbb\\db\\migration\\data\\v310\\contact_admin_acp_module\";i:2;s:48:\"\\phpbb\\db\\migration\\data\\v310\\contact_admin_form\";i:3;s:50:\"\\phpbb\\db\\migration\\data\\v310\\passwords_convert_p2\";i:4;s:51:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_facebook\";i:5;s:53:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_googleplus\";i:6;s:48:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_skype\";i:7;s:50:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_twitter\";i:8;s:50:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_youtube\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\rc2','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\rc3','a:5:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\rc2\";i:1;s:45:\"\\phpbb\\db\\migration\\data\\v310\\captcha_plugins\";i:2;s:53:\"\\phpbb\\db\\migration\\data\\v310\\rename_too_long_indexes\";i:3;s:41:\"\\phpbb\\db\\migration\\data\\v310\\search_type\";i:4;s:49:\"\\phpbb\\db\\migration\\data\\v310\\topic_sort_username\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\rc4','a:2:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\rc3\";i:1;s:57:\"\\phpbb\\db\\migration\\data\\v310\\notifications_use_full_name\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\rc5','a:3:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\rc4\";i:1;s:66:\"\\phpbb\\db\\migration\\data\\v310\\profilefield_field_validation_length\";i:2;s:53:\"\\phpbb\\db\\migration\\data\\v310\\remove_acp_styles_cache\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\rc6','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\rc5\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\remove_acp_styles_cache','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\rc4\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\rename_too_long_indexes','a:1:{i:0;s:43:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_0\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\reported_posts_display','a:1:{i:0;s:44:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_11\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\reset_missing_captcha_plugin','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\dev\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\search_type','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\dev\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\signature_module_auth','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\dev\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\soft_delete_mod_convert','a:1:{i:0;s:36:\"\\phpbb\\db\\migration\\data\\v310\\alpha3\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\soft_delete_mod_convert2','a:1:{i:0;s:53:\"\\phpbb\\db\\migration\\data\\v310\\soft_delete_mod_convert\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\softdelete_mcp_modules','a:2:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\dev\";i:1;s:43:\"\\phpbb\\db\\migration\\data\\v310\\softdelete_p2\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\softdelete_p1','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\dev\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\softdelete_p2','a:2:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\dev\";i:1;s:43:\"\\phpbb\\db\\migration\\data\\v310\\softdelete_p1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\style_update_p1','a:1:{i:0;s:44:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_11\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\style_update_p2','a:1:{i:0;s:45:\"\\phpbb\\db\\migration\\data\\v310\\style_update_p1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\teampage','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\dev\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\timezone','a:1:{i:0;s:44:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_11\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\timezone_p2','a:1:{i:0;s:38:\"\\phpbb\\db\\migration\\data\\v310\\timezone\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\topic_sort_username','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\dev\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v310\\ucp_popuppm_module','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v310\\dev\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\add_jabber_ssl_context_config_options','a:1:{i:0;s:35:\"\\phpbb\\db\\migration\\data\\v31x\\v3110\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\add_latest_topics_index','a:1:{i:0;s:35:\"\\phpbb\\db\\migration\\data\\v31x\\v3110\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\add_log_time_index','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v31x\\v319\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\add_smtp_ssl_context_config_options','a:1:{i:0;s:35:\"\\phpbb\\db\\migration\\data\\v31x\\v3110\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\increase_size_of_dateformat','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v31x\\v317\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\increase_size_of_emotion','a:1:{i:0;s:35:\"\\phpbb\\db\\migration\\data\\v31x\\v3110\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\m_pm_report','a:1:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v31x\\v316rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\m_softdelete_global','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v31x\\v311\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\plupload_last_gc_dynamic','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v31x\\v312\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\profilefield_remove_underscore_from_alpha','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v31x\\v311\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\profilefield_yahoo_update_url','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v31x\\v312\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\remove_duplicate_migrations','a:1:{i:0;s:35:\"\\phpbb\\db\\migration\\data\\v31x\\v3110\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\style_update','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v310\\gold\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\update_custom_bbcodes_with_idn','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v31x\\v312\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\update_hashes','a:1:{i:0;s:35:\"\\phpbb\\db\\migration\\data\\v31x\\v3110\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\v311','a:2:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v310\\gold\";i:1;s:42:\"\\phpbb\\db\\migration\\data\\v31x\\style_update\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\v3110','a:1:{i:0;s:38:\"\\phpbb\\db\\migration\\data\\v31x\\v3110rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\v3110rc1','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v31x\\v319\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\v3111','a:1:{i:0;s:38:\"\\phpbb\\db\\migration\\data\\v31x\\v3111rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\v3111rc1','a:8:{i:0;s:35:\"\\phpbb\\db\\migration\\data\\v31x\\v3110\";i:1;s:48:\"\\phpbb\\db\\migration\\data\\v31x\\add_log_time_index\";i:2;s:54:\"\\phpbb\\db\\migration\\data\\v31x\\increase_size_of_emotion\";i:3;s:67:\"\\phpbb\\db\\migration\\data\\v31x\\add_jabber_ssl_context_config_options\";i:4;s:65:\"\\phpbb\\db\\migration\\data\\v31x\\add_smtp_ssl_context_config_options\";i:5;s:43:\"\\phpbb\\db\\migration\\data\\v31x\\update_hashes\";i:6;s:57:\"\\phpbb\\db\\migration\\data\\v31x\\remove_duplicate_migrations\";i:7;s:53:\"\\phpbb\\db\\migration\\data\\v31x\\add_latest_topics_index\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\v3112','a:1:{i:0;s:35:\"\\phpbb\\db\\migration\\data\\v31x\\v3111\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\v312','a:1:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v31x\\v312rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\v312rc1','a:2:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v31x\\v311\";i:1;s:49:\"\\phpbb\\db\\migration\\data\\v31x\\m_softdelete_global\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\v313','a:1:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v31x\\v313rc2\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\v313rc1','a:5:{i:0;s:48:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_13_rc1\";i:1;s:54:\"\\phpbb\\db\\migration\\data\\v31x\\plupload_last_gc_dynamic\";i:2;s:71:\"\\phpbb\\db\\migration\\data\\v31x\\profilefield_remove_underscore_from_alpha\";i:3;s:59:\"\\phpbb\\db\\migration\\data\\v31x\\profilefield_yahoo_update_url\";i:4;s:60:\"\\phpbb\\db\\migration\\data\\v31x\\update_custom_bbcodes_with_idn\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\v313rc2','a:2:{i:0;s:48:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_13_pl1\";i:1;s:37:\"\\phpbb\\db\\migration\\data\\v31x\\v313rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\v314','a:2:{i:0;s:44:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_14\";i:1;s:37:\"\\phpbb\\db\\migration\\data\\v31x\\v314rc2\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\v314rc1','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v31x\\v313\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\v314rc2','a:2:{i:0;s:48:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_14_rc1\";i:1;s:37:\"\\phpbb\\db\\migration\\data\\v31x\\v314rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\v315','a:1:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v31x\\v315rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\v315rc1','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v31x\\v314\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\v316','a:1:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v31x\\v316rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\v316rc1','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v31x\\v315\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\v317','a:1:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v31x\\v317rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\v317pl1','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v31x\\v317\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\v317rc1','a:2:{i:0;s:41:\"\\phpbb\\db\\migration\\data\\v31x\\m_pm_report\";i:1;s:34:\"\\phpbb\\db\\migration\\data\\v31x\\v316\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\v318','a:1:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v31x\\v318rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\v318rc1','a:2:{i:0;s:57:\"\\phpbb\\db\\migration\\data\\v31x\\increase_size_of_dateformat\";i:1;s:37:\"\\phpbb\\db\\migration\\data\\v31x\\v317pl1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\v319','a:1:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v31x\\v319rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v31x\\v319rc1','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v31x\\v318\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v320\\add_help_phpbb','a:1:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v320\\v320rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v320\\allowed_schemes_links','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v320\\dev\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v320\\announce_global_permission','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v320\\dev\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v320\\cookie_notice','a:1:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v320\\v320rc2\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v320\\default_data_type_ids','a:2:{i:0;s:36:\"\\phpbb\\db\\migration\\data\\v320\\v320a2\";i:1;s:42:\"\\phpbb\\db\\migration\\data\\v320\\oauth_states\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v320\\dev','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v31x\\v316\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v320\\font_awesome_update','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v320\\dev\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v320\\icons_alt','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v320\\dev\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v320\\log_post_id','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v320\\dev\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v320\\notifications_board','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v320\\dev\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v320\\oauth_states','a:1:{i:0;s:49:\"\\phpbb\\db\\migration\\data\\v310\\auth_provider_oauth\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v320\\remote_upload_validation','a:1:{i:0;s:36:\"\\phpbb\\db\\migration\\data\\v320\\v320a2\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v320\\remove_outdated_media','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v320\\dev\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v320\\remove_profilefield_wlm','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v320\\dev\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v320\\report_id_auto_increment','a:1:{i:0;s:51:\"\\phpbb\\db\\migration\\data\\v320\\default_data_type_ids\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v320\\text_reparser','a:2:{i:0;s:48:\"\\phpbb\\db\\migration\\data\\v310\\contact_admin_form\";i:1;s:51:\"\\phpbb\\db\\migration\\data\\v320\\allowed_schemes_links\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v320\\v320','a:2:{i:0;s:54:\"\\phpbb\\db\\migration\\data\\v31x\\increase_size_of_emotion\";i:1;s:43:\"\\phpbb\\db\\migration\\data\\v320\\cookie_notice\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v320\\v320a1','a:9:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v320\\dev\";i:1;s:51:\"\\phpbb\\db\\migration\\data\\v320\\allowed_schemes_links\";i:2;s:56:\"\\phpbb\\db\\migration\\data\\v320\\announce_global_permission\";i:3;s:53:\"\\phpbb\\db\\migration\\data\\v320\\remove_profilefield_wlm\";i:4;s:49:\"\\phpbb\\db\\migration\\data\\v320\\font_awesome_update\";i:5;s:39:\"\\phpbb\\db\\migration\\data\\v320\\icons_alt\";i:6;s:41:\"\\phpbb\\db\\migration\\data\\v320\\log_post_id\";i:7;s:51:\"\\phpbb\\db\\migration\\data\\v320\\remove_outdated_media\";i:8;s:49:\"\\phpbb\\db\\migration\\data\\v320\\notifications_board\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v320\\v320a2','a:3:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v31x\\v317rc1\";i:1;s:43:\"\\phpbb\\db\\migration\\data\\v320\\text_reparser\";i:2;s:36:\"\\phpbb\\db\\migration\\data\\v320\\v320a1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v320\\v320b1','a:4:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v31x\\v317pl1\";i:1;s:36:\"\\phpbb\\db\\migration\\data\\v320\\v320a2\";i:2;s:57:\"\\phpbb\\db\\migration\\data\\v31x\\increase_size_of_dateformat\";i:3;s:51:\"\\phpbb\\db\\migration\\data\\v320\\default_data_type_ids\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v320\\v320b2','a:3:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v31x\\v318\";i:1;s:36:\"\\phpbb\\db\\migration\\data\\v320\\v320b1\";i:2;s:54:\"\\phpbb\\db\\migration\\data\\v320\\remote_upload_validation\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v320\\v320rc1','a:3:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v31x\\v319\";i:1;s:54:\"\\phpbb\\db\\migration\\data\\v320\\report_id_auto_increment\";i:2;s:36:\"\\phpbb\\db\\migration\\data\\v320\\v320b2\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v320\\v320rc2','a:3:{i:0;s:57:\"\\phpbb\\db\\migration\\data\\v31x\\remove_duplicate_migrations\";i:1;s:48:\"\\phpbb\\db\\migration\\data\\v31x\\add_log_time_index\";i:2;s:44:\"\\phpbb\\db\\migration\\data\\v320\\add_help_phpbb\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\add_missing_config','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v32x\\v329\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\add_plupload_config','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v32x\\v329\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\cookie_notice_p2','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v320\\v320\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\disable_remote_avatar','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v32x\\v325\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\email_force_sender','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v32x\\v321\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\enable_accurate_pm_button','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v32x\\v322\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\f_list_topics_permission_add','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v32x\\v321\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\fix_user_styles','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v320\\v320\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\font_awesome_update_cdn','a:1:{i:0;s:48:\"\\phpbb\\db\\migration\\data\\v32x\\add_missing_config\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\font_awesome_update_cdn_fix_depends_on','a:2:{i:0;s:53:\"\\phpbb\\db\\migration\\data\\v32x\\font_awesome_update_cdn\";i:1;s:48:\"\\phpbb\\db\\migration\\data\\v32x\\add_missing_config\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\forum_topics_per_page_type','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v32x\\v323\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\jquery_update','a:1:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v32x\\v325rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\load_user_activity_limit','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v320\\v320\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\merge_duplicate_bbcodes','a:0:{}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\remove_imagick','a:1:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v32x\\v324rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\smtp_dynamic_data','a:1:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v32x\\v326rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\timezone_p3','a:1:{i:0;s:38:\"\\phpbb\\db\\migration\\data\\v310\\timezone\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\update_prosilver_bitfield','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v32x\\v321\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\user_emoji_permission','a:1:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v32x\\v329rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\user_notifications_table_index_p1','a:1:{i:0;s:46:\"\\phpbb\\db\\migration\\data\\v32x\\cookie_notice_p2\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\user_notifications_table_index_p2','a:1:{i:0;s:63:\"\\phpbb\\db\\migration\\data\\v32x\\user_notifications_table_index_p1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\user_notifications_table_index_p3','a:1:{i:0;s:63:\"\\phpbb\\db\\migration\\data\\v32x\\user_notifications_table_index_p2\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\user_notifications_table_reduce_column_sizes','a:1:{i:0;s:63:\"\\phpbb\\db\\migration\\data\\v32x\\user_notifications_table_index_p3\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\user_notifications_table_remove_duplicates','a:1:{i:0;s:65:\"\\phpbb\\db\\migration\\data\\v32x\\user_notifications_table_temp_index\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\user_notifications_table_temp_index','a:1:{i:0;s:74:\"\\phpbb\\db\\migration\\data\\v32x\\user_notifications_table_reduce_column_sizes\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\user_notifications_table_unique_index','a:1:{i:0;s:72:\"\\phpbb\\db\\migration\\data\\v32x\\user_notifications_table_remove_duplicates\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\v321','a:2:{i:0;s:35:\"\\phpbb\\db\\migration\\data\\v31x\\v3111\";i:1;s:37:\"\\phpbb\\db\\migration\\data\\v32x\\v321rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\v3210','a:1:{i:0;s:38:\"\\phpbb\\db\\migration\\data\\v32x\\v3210rc2\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\v3210rc1','a:3:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v32x\\v329\";i:1;s:49:\"\\phpbb\\db\\migration\\data\\v32x\\add_plupload_config\";i:2;s:53:\"\\phpbb\\db\\migration\\data\\v32x\\font_awesome_update_cdn\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\v3210rc2','a:2:{i:0;s:68:\"\\phpbb\\db\\migration\\data\\v32x\\font_awesome_update_cdn_fix_depends_on\";i:1;s:38:\"\\phpbb\\db\\migration\\data\\v32x\\v3210rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\v3211','a:1:{i:0;s:35:\"\\phpbb\\db\\migration\\data\\v32x\\v3210\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\v321rc1','a:4:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v320\\v320\";i:1;s:38:\"\\phpbb\\db\\migration\\data\\v31x\\v3111rc1\";i:2;s:54:\"\\phpbb\\db\\migration\\data\\v32x\\load_user_activity_limit\";i:3;s:67:\"\\phpbb\\db\\migration\\data\\v32x\\user_notifications_table_unique_index\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\v322','a:2:{i:0;s:35:\"\\phpbb\\db\\migration\\data\\v31x\\v3112\";i:1;s:37:\"\\phpbb\\db\\migration\\data\\v32x\\v322rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\v322rc1','a:6:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v32x\\v321\";i:1;s:45:\"\\phpbb\\db\\migration\\data\\v32x\\fix_user_styles\";i:2;s:55:\"\\phpbb\\db\\migration\\data\\v32x\\update_prosilver_bitfield\";i:3;s:48:\"\\phpbb\\db\\migration\\data\\v32x\\email_force_sender\";i:4;s:58:\"\\phpbb\\db\\migration\\data\\v32x\\f_list_topics_permission_add\";i:5;s:53:\"\\phpbb\\db\\migration\\data\\v32x\\merge_duplicate_bbcodes\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\v323','a:1:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v32x\\v323rc2\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\v323rc1','a:2:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v32x\\v322\";i:1;s:55:\"\\phpbb\\db\\migration\\data\\v32x\\enable_accurate_pm_button\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\v323rc2','a:1:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v32x\\v323rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\v324','a:2:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v32x\\v324rc1\";i:1;s:44:\"\\phpbb\\db\\migration\\data\\v32x\\remove_imagick\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\v324rc1','a:2:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v32x\\v323\";i:1;s:56:\"\\phpbb\\db\\migration\\data\\v32x\\forum_topics_per_page_type\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\v325','a:2:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v32x\\v325rc1\";i:1;s:43:\"\\phpbb\\db\\migration\\data\\v32x\\jquery_update\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\v325rc1','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v32x\\v324\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\v326','a:3:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v32x\\v326rc1\";i:1;s:51:\"\\phpbb\\db\\migration\\data\\v32x\\disable_remote_avatar\";i:2;s:47:\"\\phpbb\\db\\migration\\data\\v32x\\smtp_dynamic_data\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\v326rc1','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v32x\\v325\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\v327','a:1:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v32x\\v327rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\v327rc1','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v32x\\v326\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\v328','a:1:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v32x\\v328rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\v328rc1','a:2:{i:0;s:41:\"\\phpbb\\db\\migration\\data\\v32x\\timezone_p3\";i:1;s:34:\"\\phpbb\\db\\migration\\data\\v32x\\v327\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\v329','a:2:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v32x\\v329rc1\";i:1;s:51:\"\\phpbb\\db\\migration\\data\\v32x\\user_emoji_permission\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v32x\\v329rc1','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v32x\\v328\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v330\\add_display_unapproved_posts_config','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v330\\dev\";}',1,1,'',1796218002,1796218002),
('\\phpbb\\db\\migration\\data\\v330\\dev','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v32x\\v327\";}',1,1,'',1796218002,1796218002),
('\\phpbb\\db\\migration\\data\\v330\\forums_legend_limit','a:1:{i:0;s:36:\"\\phpbb\\db\\migration\\data\\v330\\v330b1\";}',1,1,'',1796218002,1796218002),
('\\phpbb\\db\\migration\\data\\v330\\jquery_update','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v330\\dev\";}',1,1,'',1796218002,1796218002),
('\\phpbb\\db\\migration\\data\\v330\\remove_attachment_flash','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v330\\dev\";}',1,1,'',1796218002,1796218002),
('\\phpbb\\db\\migration\\data\\v330\\remove_email_hash','a:1:{i:0;s:43:\"\\phpbb\\db\\migration\\data\\v30x\\release_3_0_0\";}',1,1,'',1796218002,1796218002),
('\\phpbb\\db\\migration\\data\\v330\\remove_max_pass_chars','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v330\\dev\";}',1,1,'',1796218002,1796218002),
('\\phpbb\\db\\migration\\data\\v330\\reset_password','a:1:{i:0;s:33:\"\\phpbb\\db\\migration\\data\\v330\\dev\";}',1,1,'',1796218002,1796218002),
('\\phpbb\\db\\migration\\data\\v330\\v330','a:2:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v32x\\v329\";i:1;s:37:\"\\phpbb\\db\\migration\\data\\v330\\v330rc1\";}',1,1,'',1796218002,1796218002),
('\\phpbb\\db\\migration\\data\\v330\\v330b1','a:6:{i:0;s:43:\"\\phpbb\\db\\migration\\data\\v330\\jquery_update\";i:1;s:44:\"\\phpbb\\db\\migration\\data\\v330\\reset_password\";i:2;s:53:\"\\phpbb\\db\\migration\\data\\v330\\remove_attachment_flash\";i:3;s:51:\"\\phpbb\\db\\migration\\data\\v330\\remove_max_pass_chars\";i:4;s:34:\"\\phpbb\\db\\migration\\data\\v32x\\v328\";i:5;s:33:\"\\phpbb\\db\\migration\\data\\v330\\dev\";}',1,1,'',1796218002,1796218002),
('\\phpbb\\db\\migration\\data\\v330\\v330b2','a:4:{i:0;s:65:\"\\phpbb\\db\\migration\\data\\v330\\add_display_unapproved_posts_config\";i:1;s:49:\"\\phpbb\\db\\migration\\data\\v330\\forums_legend_limit\";i:2;s:47:\"\\phpbb\\db\\migration\\data\\v330\\remove_email_hash\";i:3;s:36:\"\\phpbb\\db\\migration\\data\\v330\\v330b1\";}',1,1,'',1796218002,1796218002),
('\\phpbb\\db\\migration\\data\\v330\\v330rc1','a:1:{i:0;s:36:\"\\phpbb\\db\\migration\\data\\v330\\v330b2\";}',1,1,'',1796218002,1796218002),
('\\phpbb\\db\\migration\\data\\v33x\\add_ai_crawlers_group','a:2:{i:0;s:43:\"\\phpbb\\db\\migration\\data\\v33x\\bot_update_v2\";i:1;s:50:\"\\phpbb\\db\\migration\\data\\v33x\\guest_session_config\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\add_notification_emails_table','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v330\\v330\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\add_oauth_state_time','a:1:{i:0;s:35:\"\\phpbb\\db\\migration\\data\\v33x\\v3316\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\add_resend_activation_expiration','a:1:{i:0;s:35:\"\\phpbb\\db\\migration\\data\\v33x\\v3311\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\add_user_last_active','a:1:{i:0;s:35:\"\\phpbb\\db\\migration\\data\\v33x\\v3311\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\add_version_check_cron','a:0:{}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\ai_crawler_bots','a:1:{i:0;s:51:\"\\phpbb\\db\\migration\\data\\v33x\\add_ai_crawlers_group\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\bot_update','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v330\\v330\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\bot_update_v2','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v33x\\v334\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\default_search_return_chars','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v330\\v330\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\extend_bbcode_tooltip','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v33x\\v334\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\fix_display_unapproved_posts_config','a:1:{i:0;s:65:\"\\phpbb\\db\\migration\\data\\v330\\add_display_unapproved_posts_config\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\font_awesome_5_rollback','a:1:{i:0;s:51:\"\\phpbb\\db\\migration\\data\\v33x\\font_awesome_5_update\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\font_awesome_5_update','a:2:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v330\\v330\";i:1;s:53:\"\\phpbb\\db\\migration\\data\\v32x\\font_awesome_update_cdn\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\google_recaptcha_v3','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v330\\v330\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\guest_session_config','a:1:{i:0;s:35:\"\\phpbb\\db\\migration\\data\\v33x\\v3316\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\jquery_update','a:1:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v33x\\v331rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\jquery_update_v2','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v33x\\v334\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\jquery_update_v3','a:1:{i:0;s:35:\"\\phpbb\\db\\migration\\data\\v33x\\v3311\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\profilefield_cleanup','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v330\\v330\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\profilefield_youtube_update','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v33x\\v337\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\profilefields_update','a:2:{i:0;s:35:\"\\phpbb\\db\\migration\\data\\v33x\\v3310\";i:1;s:57:\"\\phpbb\\db\\migration\\data\\v33x\\profilefield_youtube_update\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\profilefields_x_update','a:1:{i:0;s:50:\"\\phpbb\\db\\migration\\data\\v33x\\profilefields_update\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\remove_orphaned_roles','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v33x\\v335\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\remove_profilefield_aol','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v33x\\v331\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\topic_views_update','a:1:{i:0;s:35:\"\\phpbb\\db\\migration\\data\\v33x\\v3314\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v331','a:4:{i:0;s:53:\"\\phpbb\\db\\migration\\data\\v33x\\font_awesome_5_rollback\";i:1;s:43:\"\\phpbb\\db\\migration\\data\\v33x\\jquery_update\";i:2;s:35:\"\\phpbb\\db\\migration\\data\\v32x\\v3210\";i:3;s:37:\"\\phpbb\\db\\migration\\data\\v33x\\v331rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v3310','a:1:{i:0;s:38:\"\\phpbb\\db\\migration\\data\\v33x\\v3310rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v3310rc1','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v33x\\v339\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v3311','a:1:{i:0;s:50:\"\\phpbb\\db\\migration\\data\\v33x\\profilefields_update\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v3312','a:3:{i:0;s:62:\"\\phpbb\\db\\migration\\data\\v33x\\add_resend_activation_expiration\";i:1;s:50:\"\\phpbb\\db\\migration\\data\\v33x\\add_user_last_active\";i:2;s:38:\"\\phpbb\\db\\migration\\data\\v33x\\v3312rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v3312rc1','a:1:{i:0;s:46:\"\\phpbb\\db\\migration\\data\\v33x\\jquery_update_v3\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v3313','a:1:{i:0;s:38:\"\\phpbb\\db\\migration\\data\\v33x\\v3313rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v3313rc1','a:1:{i:0;s:35:\"\\phpbb\\db\\migration\\data\\v33x\\v3312\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v3314','a:1:{i:0;s:38:\"\\phpbb\\db\\migration\\data\\v33x\\v3314rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v3314rc1','a:1:{i:0;s:35:\"\\phpbb\\db\\migration\\data\\v33x\\v3313\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v3315','a:1:{i:0;s:38:\"\\phpbb\\db\\migration\\data\\v33x\\v3315rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v3315rc1','a:1:{i:0;s:48:\"\\phpbb\\db\\migration\\data\\v33x\\topic_views_update\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v3316','a:1:{i:0;s:38:\"\\phpbb\\db\\migration\\data\\v33x\\v3316rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v3316rc1','a:1:{i:0;s:35:\"\\phpbb\\db\\migration\\data\\v33x\\v3315\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v3317','a:1:{i:0;s:35:\"\\phpbb\\db\\migration\\data\\v33x\\v3316\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v3318','a:5:{i:0;s:45:\"\\phpbb\\db\\migration\\data\\v33x\\ai_crawler_bots\";i:1;s:52:\"\\phpbb\\db\\migration\\data\\v33x\\profilefields_x_update\";i:2;s:52:\"\\phpbb\\db\\migration\\data\\v33x\\add_version_check_cron\";i:3;s:35:\"\\phpbb\\db\\migration\\data\\v33x\\v3317\";i:4;s:50:\"\\phpbb\\db\\migration\\data\\v33x\\add_oauth_state_time\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v3319','a:1:{i:0;s:35:\"\\phpbb\\db\\migration\\data\\v33x\\v3318\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v331rc1','a:8:{i:0;s:59:\"\\phpbb\\db\\migration\\data\\v33x\\add_notification_emails_table\";i:1;s:65:\"\\phpbb\\db\\migration\\data\\v33x\\fix_display_unapproved_posts_config\";i:2;s:40:\"\\phpbb\\db\\migration\\data\\v33x\\bot_update\";i:3;s:51:\"\\phpbb\\db\\migration\\data\\v33x\\font_awesome_5_update\";i:4;s:50:\"\\phpbb\\db\\migration\\data\\v33x\\profilefield_cleanup\";i:5;s:49:\"\\phpbb\\db\\migration\\data\\v33x\\google_recaptcha_v3\";i:6;s:57:\"\\phpbb\\db\\migration\\data\\v33x\\default_search_return_chars\";i:7;s:38:\"\\phpbb\\db\\migration\\data\\v32x\\v3210rc2\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v332','a:2:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v33x\\v332rc1\";i:1;s:35:\"\\phpbb\\db\\migration\\data\\v32x\\v3211\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v332rc1','a:1:{i:0;s:53:\"\\phpbb\\db\\migration\\data\\v33x\\remove_profilefield_aol\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v333','a:1:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v33x\\v333rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v333rc1','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v33x\\v332\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v334','a:1:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v33x\\v334rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v334rc1','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v33x\\v333\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v335','a:1:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v33x\\v335rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v335rc1','a:3:{i:0;s:51:\"\\phpbb\\db\\migration\\data\\v33x\\extend_bbcode_tooltip\";i:1;s:43:\"\\phpbb\\db\\migration\\data\\v33x\\bot_update_v2\";i:2;s:46:\"\\phpbb\\db\\migration\\data\\v33x\\jquery_update_v2\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v336','a:1:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v33x\\v336rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v336rc1','a:1:{i:0;s:51:\"\\phpbb\\db\\migration\\data\\v33x\\remove_orphaned_roles\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v337','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v33x\\v336\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v338','a:1:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v33x\\v338rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v338rc1','a:1:{i:0;s:57:\"\\phpbb\\db\\migration\\data\\v33x\\profilefield_youtube_update\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v339','a:1:{i:0;s:37:\"\\phpbb\\db\\migration\\data\\v33x\\v339rc1\";}',1,1,'',1796218001,1796218001),
('\\phpbb\\db\\migration\\data\\v33x\\v339rc1','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v33x\\v338\";}',1,1,'',1796218001,1796218001),
('\\tennano\\osl\\migrations\\v10x\\m1_initial_schema','a:1:{i:0;s:34:\"\\phpbb\\db\\migration\\data\\v330\\v330\";}',1,1,'',1797010333,1797010333),
('\\tennano\\osl\\migrations\\v10x\\m2_result_change_actor','a:1:{i:0;s:46:\"\\tennano\\osl\\migrations\\v10x\\m1_initial_schema\";}',1,1,'',1797010333,1797010333),
('\\tennano\\osl\\migrations\\v10x\\m3_author_edit_results','a:1:{i:0;s:51:\"\\tennano\\osl\\migrations\\v10x\\m2_result_change_actor\";}',1,1,'',1797010333,1797010333),
('\\tennano\\osl\\migrations\\v10x\\m4_participant_declaration','a:1:{i:0;s:51:\"\\tennano\\osl\\migrations\\v10x\\m3_author_edit_results\";}',1,1,'',1797010333,1797010333),
('\\tennano\\osl\\migrations\\v10x\\m5_result_corrections','a:1:{i:0;s:55:\"\\tennano\\osl\\migrations\\v10x\\m4_participant_declaration\";}',1,1,'',1797010333,1797010333),
('\\tennano\\osl\\migrations\\v10x\\m6_result_markers','a:1:{i:0;s:50:\"\\tennano\\osl\\migrations\\v10x\\m5_result_corrections\";}',1,1,'',1797010333,1797010333),
('\\tennano\\osl\\migrations\\v10x\\m7_creator_overview','a:1:{i:0;s:46:\"\\tennano\\osl\\migrations\\v10x\\m6_result_markers\";}',1,1,'',1797010333,1797010333);
/*!40000 ALTER TABLE `phpbb_migrations` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_moderator_cache`
--

DROP TABLE IF EXISTS `phpbb_moderator_cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_moderator_cache` (
  `forum_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `username` varchar(255) NOT NULL DEFAULT '',
  `group_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `group_name` varchar(255) NOT NULL DEFAULT '',
  `display_on_index` tinyint(1) unsigned NOT NULL DEFAULT 1,
  KEY `disp_idx` (`display_on_index`),
  KEY `forum_id` (`forum_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_moderator_cache`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_moderator_cache` WRITE;
/*!40000 ALTER TABLE `phpbb_moderator_cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_moderator_cache` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_modules`
--

DROP TABLE IF EXISTS `phpbb_modules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_modules` (
  `module_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT,
  `module_enabled` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `module_display` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `module_basename` varchar(255) NOT NULL DEFAULT '',
  `module_class` varchar(10) NOT NULL DEFAULT '',
  `parent_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `left_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `right_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `module_langname` varchar(255) NOT NULL DEFAULT '',
  `module_mode` varchar(255) NOT NULL DEFAULT '',
  `module_auth` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`module_id`),
  KEY `left_right_id` (`left_id`,`right_id`),
  KEY `module_enabled` (`module_enabled`),
  KEY `class_left_id` (`module_class`,`left_id`)
) ENGINE=InnoDB AUTO_INCREMENT=233 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_modules`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_modules` WRITE;
/*!40000 ALTER TABLE `phpbb_modules` DISABLE KEYS */;
INSERT INTO `phpbb_modules` VALUES
(1,1,1,'','acp',0,1,66,'ACP_CAT_GENERAL','',''),
(2,1,1,'','acp',1,4,17,'ACP_QUICK_ACCESS','',''),
(3,1,1,'','acp',1,18,43,'ACP_BOARD_CONFIGURATION','',''),
(4,1,1,'','acp',1,44,51,'ACP_CLIENT_COMMUNICATION','',''),
(5,1,1,'','acp',1,52,65,'ACP_SERVER_CONFIGURATION','',''),
(6,1,1,'','acp',0,67,86,'ACP_CAT_FORUMS','',''),
(7,1,1,'','acp',6,68,73,'ACP_MANAGE_FORUMS','',''),
(8,1,1,'','acp',6,74,85,'ACP_FORUM_BASED_PERMISSIONS','',''),
(9,1,1,'','acp',0,87,114,'ACP_CAT_POSTING','',''),
(10,1,1,'','acp',9,88,101,'ACP_MESSAGES','',''),
(11,1,1,'','acp',9,102,113,'ACP_ATTACHMENTS','',''),
(12,1,1,'','acp',0,115,172,'ACP_CAT_USERGROUP','',''),
(13,1,1,'','acp',12,116,151,'ACP_CAT_USERS','',''),
(14,1,1,'','acp',12,152,161,'ACP_GROUPS','',''),
(15,1,1,'','acp',12,162,171,'ACP_USER_SECURITY','',''),
(16,1,1,'','acp',0,173,222,'ACP_CAT_PERMISSIONS','',''),
(17,1,1,'','acp',16,176,185,'ACP_GLOBAL_PERMISSIONS','',''),
(18,1,1,'','acp',16,186,197,'ACP_FORUM_BASED_PERMISSIONS','',''),
(19,1,1,'','acp',16,198,207,'ACP_PERMISSION_ROLES','',''),
(20,1,1,'','acp',16,208,221,'ACP_PERMISSION_MASKS','',''),
(21,1,1,'','acp',0,223,238,'ACP_CAT_CUSTOMISE','',''),
(22,1,1,'','acp',21,228,233,'ACP_STYLE_MANAGEMENT','',''),
(23,1,1,'','acp',21,224,227,'ACP_EXTENSION_MANAGEMENT','',''),
(24,1,1,'','acp',21,234,237,'ACP_LANGUAGE','',''),
(25,1,1,'','acp',0,239,258,'ACP_CAT_MAINTENANCE','',''),
(26,1,1,'','acp',25,240,249,'ACP_FORUM_LOGS','',''),
(27,1,1,'','acp',25,250,257,'ACP_CAT_DATABASE','',''),
(28,1,1,'','acp',0,259,282,'ACP_CAT_SYSTEM','',''),
(29,1,1,'','acp',28,260,263,'ACP_AUTOMATION','',''),
(30,1,1,'','acp',28,264,273,'ACP_GENERAL_TASKS','',''),
(31,1,1,'','acp',28,274,281,'ACP_MODULE_MANAGEMENT','',''),
(32,1,1,'','acp',0,283,296,'ACP_CAT_DOT_MODS','',''),
(33,1,1,'acp_attachments','acp',3,19,20,'ACP_ATTACHMENT_SETTINGS','attach','acl_a_attach'),
(34,1,1,'acp_attachments','acp',11,103,104,'ACP_ATTACHMENT_SETTINGS','attach','acl_a_attach'),
(35,1,1,'acp_attachments','acp',11,105,106,'ACP_MANAGE_EXTENSIONS','extensions','acl_a_attach'),
(36,1,1,'acp_attachments','acp',11,107,108,'ACP_EXTENSION_GROUPS','ext_groups','acl_a_attach'),
(37,1,1,'acp_attachments','acp',11,109,110,'ACP_ORPHAN_ATTACHMENTS','orphan','acl_a_attach'),
(38,1,1,'acp_attachments','acp',11,111,112,'ACP_MANAGE_ATTACHMENTS','manage','acl_a_attach'),
(39,1,1,'acp_ban','acp',15,163,164,'ACP_BAN_EMAILS','email','acl_a_ban'),
(40,1,1,'acp_ban','acp',15,165,166,'ACP_BAN_IPS','ip','acl_a_ban'),
(41,1,1,'acp_ban','acp',15,167,168,'ACP_BAN_USERNAMES','user','acl_a_ban'),
(42,1,1,'acp_bbcodes','acp',10,89,90,'ACP_BBCODES','bbcodes','acl_a_bbcode'),
(43,1,1,'acp_board','acp',3,21,22,'ACP_BOARD_SETTINGS','settings','acl_a_board'),
(44,1,1,'acp_board','acp',3,23,24,'ACP_BOARD_FEATURES','features','acl_a_board'),
(45,1,1,'acp_board','acp',3,25,26,'ACP_AVATAR_SETTINGS','avatar','acl_a_board'),
(46,1,1,'acp_board','acp',3,27,28,'ACP_MESSAGE_SETTINGS','message','acl_a_board'),
(47,1,1,'acp_board','acp',10,91,92,'ACP_MESSAGE_SETTINGS','message','acl_a_board'),
(48,1,1,'acp_board','acp',3,29,30,'ACP_POST_SETTINGS','post','acl_a_board'),
(49,1,1,'acp_board','acp',10,93,94,'ACP_POST_SETTINGS','post','acl_a_board'),
(50,1,1,'acp_board','acp',3,31,32,'ACP_SIGNATURE_SETTINGS','signature','acl_a_board'),
(51,1,1,'acp_board','acp',3,33,34,'ACP_FEED_SETTINGS','feed','acl_a_board'),
(52,1,1,'acp_board','acp',3,35,36,'ACP_REGISTER_SETTINGS','registration','acl_a_board'),
(53,1,1,'acp_board','acp',4,45,46,'ACP_AUTH_SETTINGS','auth','acl_a_server'),
(54,1,1,'acp_board','acp',4,47,48,'ACP_EMAIL_SETTINGS','email','acl_a_server'),
(55,1,1,'acp_board','acp',5,53,54,'ACP_COOKIE_SETTINGS','cookie','acl_a_server'),
(56,1,1,'acp_board','acp',5,55,56,'ACP_SERVER_SETTINGS','server','acl_a_server'),
(57,1,1,'acp_board','acp',5,57,58,'ACP_SECURITY_SETTINGS','security','acl_a_server'),
(58,1,1,'acp_board','acp',5,59,60,'ACP_LOAD_SETTINGS','load','acl_a_server'),
(59,1,1,'acp_bots','acp',30,265,266,'ACP_BOTS','bots','acl_a_bots'),
(60,1,1,'acp_captcha','acp',3,37,38,'ACP_VC_SETTINGS','visual','acl_a_board'),
(61,1,0,'acp_captcha','acp',3,39,40,'ACP_VC_CAPTCHA_DISPLAY','img','acl_a_board'),
(62,1,1,'acp_contact','acp',3,41,42,'ACP_CONTACT_SETTINGS','contact','acl_a_board'),
(63,1,1,'acp_database','acp',27,251,252,'ACP_BACKUP','backup','acl_a_backup'),
(64,1,1,'acp_database','acp',27,253,254,'ACP_RESTORE','restore','acl_a_backup'),
(65,1,1,'acp_disallow','acp',15,169,170,'ACP_DISALLOW_USERNAMES','usernames','acl_a_names'),
(66,1,1,'acp_email','acp',30,267,268,'ACP_MASS_EMAIL','email','acl_a_email && cfg_email_enable'),
(67,1,1,'acp_extensions','acp',23,225,226,'ACP_EXTENSIONS','main','acl_a_extensions'),
(68,1,1,'acp_forums','acp',7,69,70,'ACP_MANAGE_FORUMS','manage','acl_a_forum'),
(69,1,1,'acp_groups','acp',14,153,154,'ACP_GROUPS_MANAGE','manage','acl_a_group'),
(70,1,1,'acp_groups','acp',14,155,156,'ACP_GROUPS_POSITION','position','acl_a_group'),
(71,1,1,'acp_help_phpbb','acp',5,61,62,'ACP_HELP_PHPBB','help_phpbb','acl_a_server'),
(72,1,1,'acp_icons','acp',10,95,96,'ACP_ICONS','icons','acl_a_icons'),
(73,1,1,'acp_icons','acp',10,97,98,'ACP_SMILIES','smilies','acl_a_icons'),
(74,1,1,'acp_inactive','acp',13,117,118,'ACP_INACTIVE_USERS','list','acl_a_user'),
(75,1,1,'acp_jabber','acp',4,49,50,'ACP_JABBER_SETTINGS','settings','acl_a_jabber'),
(76,1,1,'acp_language','acp',24,235,236,'ACP_LANGUAGE_PACKS','lang_packs','acl_a_language'),
(77,1,1,'acp_logs','acp',26,241,242,'ACP_ADMIN_LOGS','admin','acl_a_viewlogs'),
(78,1,1,'acp_logs','acp',26,243,244,'ACP_MOD_LOGS','mod','acl_a_viewlogs'),
(79,1,1,'acp_logs','acp',26,245,246,'ACP_USERS_LOGS','users','acl_a_viewlogs'),
(80,1,1,'acp_logs','acp',26,247,248,'ACP_CRITICAL_LOGS','critical','acl_a_viewlogs'),
(81,1,1,'acp_main','acp',1,2,3,'ACP_INDEX','main',''),
(82,1,1,'acp_modules','acp',31,275,276,'ACP','acp','acl_a_modules'),
(83,1,1,'acp_modules','acp',31,277,278,'UCP','ucp','acl_a_modules'),
(84,1,1,'acp_modules','acp',31,279,280,'MCP','mcp','acl_a_modules'),
(85,1,1,'acp_permission_roles','acp',19,199,200,'ACP_ADMIN_ROLES','admin_roles','acl_a_roles && acl_a_aauth'),
(86,1,1,'acp_permission_roles','acp',19,201,202,'ACP_USER_ROLES','user_roles','acl_a_roles && acl_a_uauth'),
(87,1,1,'acp_permission_roles','acp',19,203,204,'ACP_MOD_ROLES','mod_roles','acl_a_roles && acl_a_mauth'),
(88,1,1,'acp_permission_roles','acp',19,205,206,'ACP_FORUM_ROLES','forum_roles','acl_a_roles && acl_a_fauth'),
(89,1,1,'acp_permissions','acp',16,174,175,'ACP_PERMISSIONS','intro','acl_a_authusers || acl_a_authgroups || acl_a_viewauth'),
(90,1,0,'acp_permissions','acp',20,209,210,'ACP_PERMISSION_TRACE','trace','acl_a_viewauth'),
(91,1,1,'acp_permissions','acp',18,187,188,'ACP_FORUM_PERMISSIONS','setting_forum_local','acl_a_fauth && (acl_a_authusers || acl_a_authgroups)'),
(92,1,1,'acp_permissions','acp',18,189,190,'ACP_FORUM_PERMISSIONS_COPY','setting_forum_copy','acl_a_fauth && acl_a_authusers && acl_a_authgroups && acl_a_mauth'),
(93,1,1,'acp_permissions','acp',18,191,192,'ACP_FORUM_MODERATORS','setting_mod_local','acl_a_mauth && (acl_a_authusers || acl_a_authgroups)'),
(94,1,1,'acp_permissions','acp',17,177,178,'ACP_USERS_PERMISSIONS','setting_user_global','acl_a_authusers && (acl_a_aauth || acl_a_mauth || acl_a_uauth)'),
(95,1,1,'acp_permissions','acp',13,121,122,'ACP_USERS_PERMISSIONS','setting_user_global','acl_a_authusers && (acl_a_aauth || acl_a_mauth || acl_a_uauth)'),
(96,1,1,'acp_permissions','acp',18,193,194,'ACP_USERS_FORUM_PERMISSIONS','setting_user_local','acl_a_authusers && (acl_a_mauth || acl_a_fauth)'),
(97,1,1,'acp_permissions','acp',13,123,124,'ACP_USERS_FORUM_PERMISSIONS','setting_user_local','acl_a_authusers && (acl_a_mauth || acl_a_fauth)'),
(98,1,1,'acp_permissions','acp',17,179,180,'ACP_GROUPS_PERMISSIONS','setting_group_global','acl_a_authgroups && (acl_a_aauth || acl_a_mauth || acl_a_uauth)'),
(99,1,1,'acp_permissions','acp',14,157,158,'ACP_GROUPS_PERMISSIONS','setting_group_global','acl_a_authgroups && (acl_a_aauth || acl_a_mauth || acl_a_uauth)'),
(100,1,1,'acp_permissions','acp',18,195,196,'ACP_GROUPS_FORUM_PERMISSIONS','setting_group_local','acl_a_authgroups && (acl_a_mauth || acl_a_fauth)'),
(101,1,1,'acp_permissions','acp',14,159,160,'ACP_GROUPS_FORUM_PERMISSIONS','setting_group_local','acl_a_authgroups && (acl_a_mauth || acl_a_fauth)'),
(102,1,1,'acp_permissions','acp',17,181,182,'ACP_ADMINISTRATORS','setting_admin_global','acl_a_aauth && (acl_a_authusers || acl_a_authgroups)'),
(103,1,1,'acp_permissions','acp',17,183,184,'ACP_GLOBAL_MODERATORS','setting_mod_global','acl_a_mauth && (acl_a_authusers || acl_a_authgroups)'),
(104,1,1,'acp_permissions','acp',20,211,212,'ACP_VIEW_ADMIN_PERMISSIONS','view_admin_global','acl_a_viewauth'),
(105,1,1,'acp_permissions','acp',20,213,214,'ACP_VIEW_USER_PERMISSIONS','view_user_global','acl_a_viewauth'),
(106,1,1,'acp_permissions','acp',20,215,216,'ACP_VIEW_GLOBAL_MOD_PERMISSIONS','view_mod_global','acl_a_viewauth'),
(107,1,1,'acp_permissions','acp',20,217,218,'ACP_VIEW_FORUM_MOD_PERMISSIONS','view_mod_local','acl_a_viewauth'),
(108,1,1,'acp_permissions','acp',20,219,220,'ACP_VIEW_FORUM_PERMISSIONS','view_forum_local','acl_a_viewauth'),
(109,1,1,'acp_php_info','acp',30,269,270,'ACP_PHP_INFO','info','acl_a_phpinfo'),
(110,1,1,'acp_profile','acp',13,125,126,'ACP_CUSTOM_PROFILE_FIELDS','profile','acl_a_profile'),
(111,1,1,'acp_prune','acp',7,71,72,'ACP_PRUNE_FORUMS','forums','acl_a_prune'),
(112,1,1,'acp_prune','acp',13,127,128,'ACP_PRUNE_USERS','users','acl_a_userdel'),
(113,1,1,'acp_ranks','acp',13,129,130,'ACP_MANAGE_RANKS','ranks','acl_a_ranks'),
(114,1,1,'acp_reasons','acp',30,271,272,'ACP_MANAGE_REASONS','main','acl_a_reasons'),
(115,1,1,'acp_search','acp',5,63,64,'ACP_SEARCH_SETTINGS','settings','acl_a_search'),
(116,1,1,'acp_search','acp',27,255,256,'ACP_SEARCH_INDEX','index','acl_a_search'),
(117,1,1,'acp_styles','acp',22,229,230,'ACP_STYLES','style','acl_a_styles'),
(118,1,1,'acp_styles','acp',22,231,232,'ACP_STYLES_INSTALL','install','acl_a_styles'),
(119,1,1,'acp_update','acp',29,261,262,'ACP_VERSION_CHECK','version_check','acl_a_board'),
(120,1,1,'acp_users','acp',13,119,120,'ACP_MANAGE_USERS','overview','acl_a_user'),
(121,1,0,'acp_users','acp',13,131,132,'ACP_USER_FEEDBACK','feedback','acl_a_user'),
(122,1,0,'acp_users','acp',13,133,134,'ACP_USER_WARNINGS','warnings','acl_a_user'),
(123,1,0,'acp_users','acp',13,135,136,'ACP_USER_PROFILE','profile','acl_a_user'),
(124,1,0,'acp_users','acp',13,137,138,'ACP_USER_PREFS','prefs','acl_a_user'),
(125,1,0,'acp_users','acp',13,139,140,'ACP_USER_AVATAR','avatar','acl_a_user'),
(126,1,0,'acp_users','acp',13,141,142,'ACP_USER_RANK','rank','acl_a_user'),
(127,1,0,'acp_users','acp',13,143,144,'ACP_USER_SIG','sig','acl_a_user'),
(128,1,0,'acp_users','acp',13,145,146,'ACP_USER_GROUPS','groups','acl_a_user && acl_a_group'),
(129,1,0,'acp_users','acp',13,147,148,'ACP_USER_PERM','perm','acl_a_user && acl_a_viewauth'),
(130,1,0,'acp_users','acp',13,149,150,'ACP_USER_ATTACH','attach','acl_a_user'),
(131,1,1,'acp_words','acp',10,99,100,'ACP_WORDS','words','acl_a_words'),
(132,1,1,'acp_users','acp',2,5,6,'ACP_MANAGE_USERS','overview','acl_a_user'),
(133,1,1,'acp_groups','acp',2,7,8,'ACP_GROUPS_MANAGE','manage','acl_a_group'),
(134,1,1,'acp_forums','acp',2,9,10,'ACP_MANAGE_FORUMS','manage','acl_a_forum'),
(135,1,1,'acp_logs','acp',2,11,12,'ACP_MOD_LOGS','mod','acl_a_viewlogs'),
(136,1,1,'acp_bots','acp',2,13,14,'ACP_BOTS','bots','acl_a_bots'),
(137,1,1,'acp_php_info','acp',2,15,16,'ACP_PHP_INFO','info','acl_a_phpinfo'),
(138,1,1,'acp_permissions','acp',8,75,76,'ACP_FORUM_PERMISSIONS','setting_forum_local','acl_a_fauth && (acl_a_authusers || acl_a_authgroups)'),
(139,1,1,'acp_permissions','acp',8,77,78,'ACP_FORUM_PERMISSIONS_COPY','setting_forum_copy','acl_a_fauth && acl_a_authusers && acl_a_authgroups && acl_a_mauth'),
(140,1,1,'acp_permissions','acp',8,79,80,'ACP_FORUM_MODERATORS','setting_mod_local','acl_a_mauth && (acl_a_authusers || acl_a_authgroups)'),
(141,1,1,'acp_permissions','acp',8,81,82,'ACP_USERS_FORUM_PERMISSIONS','setting_user_local','acl_a_authusers && (acl_a_mauth || acl_a_fauth)'),
(142,1,1,'acp_permissions','acp',8,83,84,'ACP_GROUPS_FORUM_PERMISSIONS','setting_group_local','acl_a_authgroups && (acl_a_mauth || acl_a_fauth)'),
(143,1,1,'','mcp',0,1,10,'MCP_MAIN','',''),
(144,1,1,'','mcp',0,11,22,'MCP_QUEUE','',''),
(145,1,1,'','mcp',0,23,36,'MCP_REPORTS','',''),
(146,1,1,'','mcp',0,37,42,'MCP_NOTES','',''),
(147,1,1,'','mcp',0,43,52,'MCP_WARN','',''),
(148,1,1,'','mcp',0,53,60,'MCP_LOGS','',''),
(149,1,1,'','mcp',0,61,68,'MCP_BAN','',''),
(150,1,1,'mcp_ban','mcp',149,62,63,'MCP_BAN_USERNAMES','user','acl_m_ban'),
(151,1,1,'mcp_ban','mcp',149,64,65,'MCP_BAN_IPS','ip','acl_m_ban'),
(152,1,1,'mcp_ban','mcp',149,66,67,'MCP_BAN_EMAILS','email','acl_m_ban'),
(153,1,1,'mcp_logs','mcp',148,54,55,'MCP_LOGS_FRONT','front','acl_m_ || aclf_m_'),
(154,1,1,'mcp_logs','mcp',148,56,57,'MCP_LOGS_FORUM_VIEW','forum_logs','acl_m_,$id'),
(155,1,1,'mcp_logs','mcp',148,58,59,'MCP_LOGS_TOPIC_VIEW','topic_logs','acl_m_,$id'),
(156,1,1,'mcp_main','mcp',143,2,3,'MCP_MAIN_FRONT','front',''),
(157,1,1,'mcp_main','mcp',143,4,5,'MCP_MAIN_FORUM_VIEW','forum_view','acl_m_,$id'),
(158,1,1,'mcp_main','mcp',143,6,7,'MCP_MAIN_TOPIC_VIEW','topic_view','acl_m_,$id'),
(159,1,1,'mcp_main','mcp',143,8,9,'MCP_MAIN_POST_DETAILS','post_details','acl_m_,$id || (!$id && aclf_m_)'),
(160,1,1,'mcp_notes','mcp',146,38,39,'MCP_NOTES_FRONT','front',''),
(161,1,1,'mcp_notes','mcp',146,40,41,'MCP_NOTES_USER','user_notes',''),
(162,1,1,'mcp_pm_reports','mcp',145,30,31,'MCP_PM_REPORTS_OPEN','pm_reports','acl_m_pm_report'),
(163,1,1,'mcp_pm_reports','mcp',145,32,33,'MCP_PM_REPORTS_CLOSED','pm_reports_closed','acl_m_pm_report'),
(164,1,1,'mcp_pm_reports','mcp',145,34,35,'MCP_PM_REPORT_DETAILS','pm_report_details','acl_m_pm_report'),
(165,1,1,'mcp_queue','mcp',144,12,13,'MCP_QUEUE_UNAPPROVED_TOPICS','unapproved_topics','aclf_m_approve'),
(166,1,1,'mcp_queue','mcp',144,14,15,'MCP_QUEUE_UNAPPROVED_POSTS','unapproved_posts','aclf_m_approve'),
(167,1,1,'mcp_queue','mcp',144,16,17,'MCP_QUEUE_DELETED_TOPICS','deleted_topics','aclf_m_approve'),
(168,1,1,'mcp_queue','mcp',144,18,19,'MCP_QUEUE_DELETED_POSTS','deleted_posts','aclf_m_approve'),
(169,1,1,'mcp_queue','mcp',144,20,21,'MCP_QUEUE_APPROVE_DETAILS','approve_details','acl_m_approve,$id || (!$id && aclf_m_approve)'),
(170,1,1,'mcp_reports','mcp',145,24,25,'MCP_REPORTS_OPEN','reports','aclf_m_report'),
(171,1,1,'mcp_reports','mcp',145,26,27,'MCP_REPORTS_CLOSED','reports_closed','aclf_m_report'),
(172,1,1,'mcp_reports','mcp',145,28,29,'MCP_REPORT_DETAILS','report_details','acl_m_report,$id || (!$id && aclf_m_report)'),
(173,1,1,'mcp_warn','mcp',147,44,45,'MCP_WARN_FRONT','front','aclf_m_warn'),
(174,1,1,'mcp_warn','mcp',147,46,47,'MCP_WARN_LIST','list','aclf_m_warn'),
(175,1,1,'mcp_warn','mcp',147,48,49,'MCP_WARN_USER','warn_user','aclf_m_warn'),
(176,1,1,'mcp_warn','mcp',147,50,51,'MCP_WARN_POST','warn_post','acl_m_warn && acl_f_read,$id'),
(177,1,1,'','ucp',0,1,14,'UCP_MAIN','',''),
(178,1,1,'','ucp',0,15,28,'UCP_PROFILE','',''),
(179,1,1,'','ucp',0,29,38,'UCP_PREFS','',''),
(180,1,1,'ucp_pm','ucp',0,39,48,'UCP_PM','',''),
(181,1,1,'','ucp',0,49,54,'UCP_USERGROUPS','',''),
(182,1,1,'','ucp',0,55,60,'UCP_ZEBRA','',''),
(183,1,1,'ucp_attachments','ucp',177,10,11,'UCP_MAIN_ATTACHMENTS','attachments','acl_u_attach'),
(184,1,1,'ucp_auth_link','ucp',178,26,27,'UCP_AUTH_LINK_MANAGE','auth_link','authmethod_oauth'),
(185,1,1,'ucp_groups','ucp',181,50,51,'UCP_USERGROUPS_MEMBER','membership',''),
(186,1,1,'ucp_groups','ucp',181,52,53,'UCP_USERGROUPS_MANAGE','manage',''),
(187,1,1,'ucp_main','ucp',177,2,3,'UCP_MAIN_FRONT','front',''),
(188,1,1,'ucp_main','ucp',177,4,5,'UCP_MAIN_SUBSCRIBED','subscribed',''),
(189,1,1,'ucp_main','ucp',177,6,7,'UCP_MAIN_BOOKMARKS','bookmarks','cfg_allow_bookmarks'),
(190,1,1,'ucp_main','ucp',177,8,9,'UCP_MAIN_DRAFTS','drafts',''),
(191,1,1,'ucp_notifications','ucp',179,36,37,'UCP_NOTIFICATION_OPTIONS','notification_options',''),
(192,1,1,'ucp_notifications','ucp',177,12,13,'UCP_NOTIFICATION_LIST','notification_list','cfg_allow_board_notifications'),
(193,1,0,'ucp_pm','ucp',180,40,41,'UCP_PM_VIEW','view','cfg_allow_privmsg'),
(194,1,1,'ucp_pm','ucp',180,42,43,'UCP_PM_COMPOSE','compose','cfg_allow_privmsg'),
(195,1,1,'ucp_pm','ucp',180,44,45,'UCP_PM_DRAFTS','drafts','cfg_allow_privmsg'),
(196,1,1,'ucp_pm','ucp',180,46,47,'UCP_PM_OPTIONS','options','cfg_allow_privmsg'),
(197,1,1,'ucp_prefs','ucp',179,30,31,'UCP_PREFS_PERSONAL','personal',''),
(198,1,1,'ucp_prefs','ucp',179,32,33,'UCP_PREFS_POST','post',''),
(199,1,1,'ucp_prefs','ucp',179,34,35,'UCP_PREFS_VIEW','view',''),
(200,1,1,'ucp_profile','ucp',178,16,17,'UCP_PROFILE_PROFILE_INFO','profile_info','acl_u_chgprofileinfo'),
(201,1,1,'ucp_profile','ucp',178,18,19,'UCP_PROFILE_SIGNATURE','signature','acl_u_sig'),
(202,1,1,'ucp_profile','ucp',178,20,21,'UCP_PROFILE_AVATAR','avatar','cfg_allow_avatar'),
(203,1,1,'ucp_profile','ucp',178,22,23,'UCP_PROFILE_REG_DETAILS','reg_details',''),
(204,1,1,'ucp_profile','ucp',178,24,25,'UCP_PROFILE_AUTOLOGIN_KEYS','autologin_keys',''),
(205,1,1,'ucp_zebra','ucp',182,56,57,'UCP_ZEBRA_FRIENDS','friends',''),
(206,1,1,'ucp_zebra','ucp',182,58,59,'UCP_ZEBRA_FOES','foes',''),
(217,1,1,'','acp',32,284,291,'ADM_LINKED_ACCOUNTS','',''),
(218,1,1,'\\flerex\\linkedaccounts\\acp\\main_module','acp',217,285,286,'ADM_LINKED_ACCOUNTS_OVERVIEW','overview','ext_flerex/linkedaccounts && acl_a_link_accounts'),
(220,1,1,'\\flerex\\linkedaccounts\\acp\\main_module','acp',217,287,288,'ADM_LINKED_ACCOUNTS_SETTINGS','settings','ext_flerex/linkedaccounts && acl_a_link_accounts'),
(221,1,1,'\\flerex\\linkedaccounts\\acp\\main_module','acp',217,289,290,'ADM_LINKED_ACCOUNTS_MANAGEMENT','management','ext_flerex/linkedaccounts && acl_a_link_accounts'),
(222,1,1,'','ucp',0,61,66,'LINKED_ACCOUNTS','',''),
(223,1,1,'\\flerex\\linkedaccounts\\ucp\\main_module','ucp',222,62,63,'LINKED_ACCOUNTS_MANAGEMENT','management','ext_flerex/linkedaccounts && acl_u_link_accounts'),
(224,1,1,'\\flerex\\linkedaccounts\\ucp\\main_module','ucp',222,64,65,'LINKING_ACCOUNT','link','ext_flerex/linkedaccounts && acl_u_link_accounts'),
(231,1,1,'','acp',32,292,295,'ACP_OSL_TITLE','',''),
(232,1,1,'\\tennano\\osl\\acp\\main_module','acp',231,293,294,'ACP_OSL_CREATOR_OVERVIEW','creator_overview','ext_tennano/osl && acl_a_board');
/*!40000 ALTER TABLE `phpbb_modules` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_notification_emails`
--

DROP TABLE IF EXISTS `phpbb_notification_emails`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_notification_emails` (
  `notification_type_id` smallint(4) unsigned NOT NULL DEFAULT 0,
  `item_id` int(10) unsigned NOT NULL DEFAULT 0,
  `item_parent_id` int(10) unsigned NOT NULL DEFAULT 0,
  `user_id` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`notification_type_id`,`item_id`,`item_parent_id`,`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_notification_emails`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_notification_emails` WRITE;
/*!40000 ALTER TABLE `phpbb_notification_emails` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_notification_emails` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_notification_types`
--

DROP TABLE IF EXISTS `phpbb_notification_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_notification_types` (
  `notification_type_id` smallint(4) unsigned NOT NULL AUTO_INCREMENT,
  `notification_type_name` varchar(255) NOT NULL DEFAULT '',
  `notification_type_enabled` tinyint(1) unsigned NOT NULL DEFAULT 1,
  PRIMARY KEY (`notification_type_id`),
  UNIQUE KEY `type` (`notification_type_name`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_notification_types`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_notification_types` WRITE;
/*!40000 ALTER TABLE `phpbb_notification_types` DISABLE KEYS */;
INSERT INTO `phpbb_notification_types` VALUES
(1,'notification.type.topic',1),
(2,'notification.type.approve_topic',1),
(3,'notification.type.quote',1),
(4,'notification.type.bookmark',1),
(5,'notification.type.post',1),
(6,'notification.type.approve_post',1),
(7,'notification.type.forum',1),
(8,'notification.type.post_in_queue',1),
(9,'notification.type.report_post',1),
(10,'notification.type.topic_in_queue',1),
(11,'notification.type.group_request',1);
/*!40000 ALTER TABLE `phpbb_notification_types` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_notifications`
--

DROP TABLE IF EXISTS `phpbb_notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_notifications` (
  `notification_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `notification_type_id` smallint(4) unsigned NOT NULL DEFAULT 0,
  `item_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `item_parent_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `notification_read` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `notification_time` int(11) unsigned NOT NULL DEFAULT 1,
  `notification_data` text NOT NULL,
  PRIMARY KEY (`notification_id`),
  KEY `item_ident` (`notification_type_id`,`item_id`),
  KEY `user` (`user_id`,`notification_read`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_notifications`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_notifications` WRITE;
/*!40000 ALTER TABLE `phpbb_notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_notifications` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_oauth_accounts`
--

DROP TABLE IF EXISTS `phpbb_oauth_accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_oauth_accounts` (
  `user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `provider` varchar(255) NOT NULL DEFAULT '',
  `oauth_provider_id` text NOT NULL,
  PRIMARY KEY (`user_id`,`provider`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_oauth_accounts`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_oauth_accounts` WRITE;
/*!40000 ALTER TABLE `phpbb_oauth_accounts` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_oauth_accounts` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_oauth_states`
--

DROP TABLE IF EXISTS `phpbb_oauth_states`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_oauth_states` (
  `user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `session_id` char(32) NOT NULL DEFAULT '',
  `provider` varchar(255) NOT NULL DEFAULT '',
  `oauth_state` varchar(255) NOT NULL DEFAULT '',
  `state_time` int(11) unsigned NOT NULL DEFAULT 0,
  KEY `user_id` (`user_id`),
  KEY `provider` (`provider`),
  KEY `state_time` (`state_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_oauth_states`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_oauth_states` WRITE;
/*!40000 ALTER TABLE `phpbb_oauth_states` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_oauth_states` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_oauth_tokens`
--

DROP TABLE IF EXISTS `phpbb_oauth_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_oauth_tokens` (
  `user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `session_id` char(32) NOT NULL DEFAULT '',
  `provider` varchar(255) NOT NULL DEFAULT '',
  `oauth_token` mediumtext NOT NULL,
  KEY `user_id` (`user_id`),
  KEY `provider` (`provider`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_oauth_tokens`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_oauth_tokens` WRITE;
/*!40000 ALTER TABLE `phpbb_oauth_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_oauth_tokens` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_osl_competitions`
--

DROP TABLE IF EXISTS `phpbb_osl_competitions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_osl_competitions` (
  `competition_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT,
  `league_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `title` varchar(255) NOT NULL DEFAULT '',
  `sort_order` smallint(4) unsigned NOT NULL DEFAULT 0,
  `fields_schema` text NOT NULL,
  PRIMARY KEY (`competition_id`),
  KEY `league_id` (`league_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_osl_competitions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_osl_competitions` WRITE;
/*!40000 ALTER TABLE `phpbb_osl_competitions` DISABLE KEYS */;
INSERT INTO `phpbb_osl_competitions` VALUES
(1,1,'Karabin',0,'[{\"name\":\"Seria 40 strzałów\",\"min\":0,\"max\":40}]'),
(2,1,'Pistolet',1,'[{\"name\":\"Seria 40 strzałów\",\"min\":0,\"max\":40}]'),
(7,4,'Karabin 25m',0,'[{\"name\":\"Seria 25 strzałów - tarcza I\",\"min\":0,\"max\":250,\"ten_x_enabled\":true},{\"name\":\"Seria 25 strzałów - tarcza II\",\"min\":0,\"max\":250,\"ten_x_enabled\":true}]'),
(8,4,'Karabin 50m',1,'[{\"name\":\"Seria 25 strzałów - tarcza I\",\"min\":0,\"max\":250,\"ten_x_enabled\":true},{\"name\":\"Seria 25 strzałów - tarcza II\",\"min\":0,\"max\":250,\"ten_x_enabled\":true}]'),
(9,5,'Karabin 25m',0,'[{\"name\":\"Seria 50 strzałów\",\"min\":0,\"max\":500,\"ten_x_enabled\":true}]'),
(10,5,'Karabin 50m',1,'[{\"name\":\"Seria 50 strzałów\",\"min\":0,\"max\":500,\"ten_x_enabled\":true}]');
/*!40000 ALTER TABLE `phpbb_osl_competitions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_osl_corrections`
--

DROP TABLE IF EXISTS `phpbb_osl_corrections`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_osl_corrections` (
  `correction_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT,
  `league_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `post_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `actor_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `actor_name` varchar(255) NOT NULL DEFAULT '',
  `own_result` smallint(4) unsigned NOT NULL DEFAULT 0,
  `changed_at` int(11) unsigned NOT NULL DEFAULT 0,
  `changes_data` mediumtext NOT NULL,
  PRIMARY KEY (`correction_id`),
  KEY `post_id` (`post_id`),
  KEY `league_id` (`league_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_osl_corrections`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_osl_corrections` WRITE;
/*!40000 ALTER TABLE `phpbb_osl_corrections` DISABLE KEYS */;
INSERT INTO `phpbb_osl_corrections` VALUES
(1,4,53,89,'krzysiek',1,1773257874,'[{\"label\":\"Karabin 25m\",\"before\":\"453\",\"after\":\"443\"},{\"label\":\"Karabin 25m – Seria 25 strzałów - tarcza II\",\"before\":\"231\",\"after\":\"221\"}]'),
(2,4,52,88,'adam',1,1773257933,'[{\"label\":\"Karabin 25m\",\"before\":\"424\",\"after\":\"444\"},{\"label\":\"Karabin 25m – Seria 25 strzałów - tarcza I\",\"before\":\"201\",\"after\":\"221\"}]'),
(3,4,56,100,'aga',1,1774899982,'[{\"kind\":\"marker\",\"label\":\"Karabin 25m\",\"before\":{\"label\":\"Wewnątrz\",\"color\":\"green\",\"id\":\"6710d910f2802e0d332c67886aeb173e\"},\"after\":null}]');
/*!40000 ALTER TABLE `phpbb_osl_corrections` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_osl_forum_creators`
--

DROP TABLE IF EXISTS `phpbb_osl_forum_creators`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_osl_forum_creators` (
  `assignment_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT,
  `forum_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `user_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `granted_by` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `granted_at` int(11) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`assignment_id`),
  UNIQUE KEY `forum_user` (`forum_id`,`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_osl_forum_creators`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_osl_forum_creators` WRITE;
/*!40000 ALTER TABLE `phpbb_osl_forum_creators` DISABLE KEYS */;
INSERT INTO `phpbb_osl_forum_creators` VALUES
(1,6,85,2,1797010355),
(2,5,84,2,1797010420),
(3,5,88,2,1797010424),
(4,5,2,2,1797125101);
/*!40000 ALTER TABLE `phpbb_osl_forum_creators` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_osl_leagues`
--

DROP TABLE IF EXISTS `phpbb_osl_leagues`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_osl_leagues` (
  `league_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT,
  `topic_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `league_author_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `title` varchar(255) NOT NULL DEFAULT '',
  `short_name` varchar(50) NOT NULL DEFAULT '',
  `start_date` int(11) unsigned NOT NULL DEFAULT 0,
  `duration_months` smallint(4) unsigned NOT NULL DEFAULT 12,
  `best_rounds_count` smallint(4) unsigned NOT NULL DEFAULT 12,
  `extension_days` smallint(4) unsigned NOT NULL DEFAULT 0,
  `groups_enabled` text NOT NULL,
  `reply_instructions` text NOT NULL,
  `reply_instructions_enabled` smallint(4) unsigned NOT NULL DEFAULT 2,
  `author_edit_results` smallint(4) unsigned NOT NULL DEFAULT 0,
  `declaration_enabled` smallint(4) unsigned NOT NULL DEFAULT 0,
  `declaration_text` mediumtext NOT NULL,
  `marker_options` mediumtext NOT NULL,
  PRIMARY KEY (`league_id`),
  UNIQUE KEY `topic_id` (`topic_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_osl_leagues`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_osl_leagues` WRITE;
/*!40000 ALTER TABLE `phpbb_osl_leagues` DISABLE KEYS */;
INSERT INTO `phpbb_osl_leagues` VALUES
(1,17,85,'Internetowa Liga Silhouette 2026/2027','ILS26_27',1772319600,18,10,7,'true','',1,0,0,'','[]'),
(4,20,84,'Internetowa Liga Benchrest 2026/2027','ILBench_27/28',1772319600,18,10,7,'false','',0,0,0,'','[{\"label\":\"Wewnątrz\",\"color\":\"green\",\"id\":\"6710d910f2802e0d332c67886aeb173e\"},{\"label\":\"Na zewnątrz\",\"color\":\"yellow\",\"id\":\"5870be8d54234463f608b4a8022d9930\"}]'),
(5,21,88,'Liga Bench 06_2027','ILB0627',1811800800,12,8,0,'false','',0,0,0,'','[]');
/*!40000 ALTER TABLE `phpbb_osl_leagues` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_osl_results`
--

DROP TABLE IF EXISTS `phpbb_osl_results`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_osl_results` (
  `result_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT,
  `league_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `competition_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `post_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `user_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `shooter_group` varchar(100) NOT NULL DEFAULT '',
  `round_date` int(11) unsigned NOT NULL DEFAULT 0,
  `round_index` smallint(4) unsigned NOT NULL DEFAULT 0,
  `scores_data` text NOT NULL,
  `x_scores_data` text NOT NULL,
  `total_score` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total_x` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `result_updated_at` int(11) unsigned NOT NULL DEFAULT 0,
  `result_saved_at` int(11) unsigned NOT NULL DEFAULT 0,
  `result_saved_usec` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `result_actor_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `result_change_kind` smallint(4) unsigned NOT NULL DEFAULT 0,
  `accepted_declaration` mediumtext NOT NULL,
  `result_marker` text NOT NULL,
  PRIMARY KEY (`result_id`),
  UNIQUE KEY `post_comp` (`post_id`,`competition_id`),
  UNIQUE KEY `user_period` (`league_id`,`competition_id`,`user_id`,`round_index`),
  KEY `league_id` (`league_id`),
  KEY `competition_id` (`competition_id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_osl_results`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_osl_results` WRITE;
/*!40000 ALTER TABLE `phpbb_osl_results` DISABLE KEYS */;
INSERT INTO `phpbb_osl_results` VALUES
(1,4,7,52,88,'',1772881200,1,'[221,223]','[5,6]',444.00,11,1773257933,1773257933,652667,88,2,'','{\"label\":\"Wewnątrz\",\"color\":\"green\",\"id\":\"6710d910f2802e0d332c67886aeb173e\"}'),
(2,4,8,52,88,'',1772881200,1,'[198,134]','[5,3]',332.00,8,1773257759,1773257759,437205,88,1,'','{\"label\":\"Wewnątrz\",\"color\":\"green\",\"id\":\"6710d910f2802e0d332c67886aeb173e\"}'),
(3,4,7,53,89,'',1773226800,1,'[222,221]','[7,5]',443.00,12,1773257874,1773257874,625855,89,2,'','{\"label\":\"Wewnątrz\",\"color\":\"green\",\"id\":\"6710d910f2802e0d332c67886aeb173e\"}'),
(4,4,7,54,85,'',1773658800,1,'[232,219]','[10,8]',451.00,18,1773690099,1773690099,418914,85,1,'','{\"label\":\"Wewnątrz\",\"color\":\"green\",\"id\":\"6710d910f2802e0d332c67886aeb173e\"}'),
(5,4,8,54,85,'',1773658800,1,'[207,187]','[5,3]',394.00,8,1773690099,1773690099,418914,85,1,'','{\"label\":\"Wewnątrz\",\"color\":\"green\",\"id\":\"6710d910f2802e0d332c67886aeb173e\"}'),
(6,4,7,55,87,'',1774263600,1,'[234,244]','[10,11]',478.00,21,1774295008,1774295008,828876,87,1,'','{\"label\":\"Na zewnątrz\",\"color\":\"yellow\",\"id\":\"5870be8d54234463f608b4a8022d9930\"}'),
(7,4,8,55,87,'',1774263600,1,'[225,221]','[9,8]',446.00,17,1774295008,1774295008,828876,87,1,'','{\"label\":\"Na zewnątrz\",\"color\":\"yellow\",\"id\":\"5870be8d54234463f608b4a8022d9930\"}'),
(8,4,7,56,100,'',1774864800,1,'[127,122]','[4,4]',249.00,8,1774899982,1774899982,967031,100,2,'',''),
(9,4,8,56,100,'',1774864800,1,'[135,101]','[7,3]',236.00,10,1774899959,1774899959,657649,100,1,'',''),
(10,4,8,57,101,'',1774951200,1,'[201,199]','[8,7]',400.00,15,1775166536,1775166536,809743,101,1,'',''),
(11,1,1,59,85,'',1774951200,1,'[33]','[]',33.00,0,1775244594,1775244594,83921,85,1,'',''),
(12,1,2,59,85,'',1774951200,1,'[23]','[]',23.00,0,1775244594,1775244594,83921,85,1,'',''),
(13,1,1,60,85,'',1775210400,2,'[29]','[]',29.00,0,1775244630,1775244630,368693,85,1,'',''),
(14,1,2,60,85,'',1775210400,2,'[34]','[]',34.00,0,1775244630,1775244630,368693,85,1,'',''),
(15,1,1,61,88,'GTR',1774951200,1,'[37]','[]',37.00,0,1775244687,1775244687,815768,88,1,'',''),
(16,1,1,62,88,'GTR',1775210400,2,'[33]','[]',33.00,0,1775244704,1775244704,47281,88,1,'',''),
(17,1,1,63,89,'',1774951200,1,'[21]','[]',21.00,0,1775244747,1775244747,540715,89,1,'',''),
(18,1,2,63,89,'',1774951200,1,'[18]','[]',18.00,0,1775244747,1775244747,540715,89,1,'',''),
(19,1,1,64,89,'',1775210400,2,'[24]','[]',24.00,0,1775244764,1775244764,110589,89,1,'',''),
(20,1,2,64,89,'',1775210400,2,'[22]','[]',22.00,0,1775244764,1775244764,110589,89,1,'',''),
(21,1,1,65,84,'',1774951200,1,'[27]','[]',27.00,0,1775244821,1775244821,24163,84,1,'',''),
(22,1,2,65,84,'',1774951200,1,'[20]','[]',20.00,0,1775244821,1775244821,24163,84,1,'',''),
(23,4,7,66,87,'',1775210400,2,'[201,220]','[6,7]',421.00,13,1775245046,1775245046,813111,87,1,'','{\"label\":\"Wewnątrz\",\"color\":\"green\",\"id\":\"6710d910f2802e0d332c67886aeb173e\"}'),
(24,4,8,66,87,'',1775210400,2,'[190,188]','[5,4]',378.00,9,1775245046,1775245046,813111,87,1,'','{\"label\":\"Wewnątrz\",\"color\":\"green\",\"id\":\"6710d910f2802e0d332c67886aeb173e\"}'),
(25,4,7,67,85,'',1776074400,2,'[242,243]','[3,3]',485.00,6,1776109446,1776109446,53139,85,1,'','{\"label\":\"Na zewnątrz\",\"color\":\"yellow\",\"id\":\"5870be8d54234463f608b4a8022d9930\"}');
/*!40000 ALTER TABLE `phpbb_osl_results` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_poll_options`
--

DROP TABLE IF EXISTS `phpbb_poll_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_poll_options` (
  `poll_option_id` tinyint(4) NOT NULL DEFAULT 0,
  `topic_id` int(10) unsigned NOT NULL DEFAULT 0,
  `poll_option_text` text NOT NULL,
  `poll_option_total` mediumint(8) unsigned NOT NULL DEFAULT 0,
  KEY `poll_opt_id` (`poll_option_id`),
  KEY `topic_id` (`topic_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_poll_options`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_poll_options` WRITE;
/*!40000 ALTER TABLE `phpbb_poll_options` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_poll_options` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_poll_votes`
--

DROP TABLE IF EXISTS `phpbb_poll_votes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_poll_votes` (
  `topic_id` int(10) unsigned NOT NULL DEFAULT 0,
  `poll_option_id` tinyint(4) NOT NULL DEFAULT 0,
  `vote_user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `vote_user_ip` varchar(40) NOT NULL DEFAULT '',
  KEY `topic_id` (`topic_id`),
  KEY `vote_user_id` (`vote_user_id`),
  KEY `vote_user_ip` (`vote_user_ip`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_poll_votes`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_poll_votes` WRITE;
/*!40000 ALTER TABLE `phpbb_poll_votes` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_poll_votes` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_posts`
--

DROP TABLE IF EXISTS `phpbb_posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_posts` (
  `post_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `topic_id` int(10) unsigned NOT NULL DEFAULT 0,
  `forum_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `poster_id` int(10) unsigned NOT NULL DEFAULT 0,
  `icon_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `poster_ip` varchar(40) NOT NULL DEFAULT '',
  `post_time` int(11) unsigned NOT NULL DEFAULT 0,
  `post_reported` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `enable_bbcode` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `enable_smilies` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `enable_magic_url` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `enable_sig` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `post_username` varchar(255) NOT NULL DEFAULT '',
  `post_subject` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `post_text` mediumtext NOT NULL,
  `post_checksum` varchar(32) NOT NULL DEFAULT '',
  `post_attachment` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `bbcode_bitfield` varchar(255) NOT NULL DEFAULT '',
  `bbcode_uid` varchar(8) NOT NULL DEFAULT '',
  `post_postcount` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `post_edit_time` int(11) unsigned NOT NULL DEFAULT 0,
  `post_edit_reason` varchar(255) NOT NULL DEFAULT '',
  `post_edit_user` int(10) unsigned NOT NULL DEFAULT 0,
  `post_edit_count` smallint(4) unsigned NOT NULL DEFAULT 0,
  `post_edit_locked` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `post_visibility` tinyint(3) NOT NULL DEFAULT 0,
  `post_delete_time` int(11) unsigned NOT NULL DEFAULT 0,
  `post_delete_reason` varchar(255) NOT NULL DEFAULT '',
  `post_delete_user` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`post_id`),
  KEY `forum_id` (`forum_id`),
  KEY `topic_id` (`topic_id`),
  KEY `poster_ip` (`poster_ip`),
  KEY `poster_id` (`poster_id`),
  KEY `tid_post_time` (`topic_id`,`post_time`),
  KEY `post_username` (`post_username`),
  KEY `post_visibility` (`post_visibility`)
) ENGINE=InnoDB AUTO_INCREMENT=76 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_posts`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_posts` WRITE;
/*!40000 ALTER TABLE `phpbb_posts` DISABLE KEYS */;
INSERT INTO `phpbb_posts` VALUES
(47,17,6,85,0,'192.168.106.1',1797016165,0,1,1,1,1,'','Internetowa Liga Silhouette 2026/2027','<r><SIZE size=\"150\"><s>[size=150]</s><B><s>[b]</s>REGULAMIN<e>[/b]</e></B><e>[/size]</e></SIZE><br/>\n<br/>\nTutaj jest miejsce na treść regulaminu tej Ligi <br/>\nlub link do takiego Regulaminu</r>','ccd57a31250c74518eba1edb7fcb56e2',0,'','eoa',1,0,'',0,0,0,1,0,'',0),
(50,20,5,84,0,'192.168.106.1',1797017112,0,1,1,1,1,'','Internetowa Liga Benchrest 2026/2027','<r><SIZE size=\"150\"><s>[size=150]</s><B><s>[b]</s>REGULAMIN<e>[/b]</e></B><e>[/size]</e></SIZE><br/>\n<br/>\nTutaj jest miejsce na treść regulaminu tej Ligi<br/>\nlub link do takiego Regulaminu</r>','b81b9c3a98b81dcf2c60379abff570c1',0,'','2ue',1,1775166416,'',84,1,0,1,0,'',0),
(51,21,5,88,0,'192.168.106.1',1797017579,0,1,1,1,1,'','Liga Bench 06_2027','<r><B><s>[b]</s>REGULAMIN<e>[/b]</e></B><br/>\n<br/>\nTutaj jest miejsce na treść regulaminu tej Ligi<br/>\nlub link do takiego Regulaminu</r>','d50cffac6357b062d9c581a910566763',0,'','1kf',1,0,'',0,0,0,1,0,'',0),
(52,20,5,88,0,'192.168.106.1',1773257759,0,1,1,1,1,'','Re: Internetowa Liga Benchrest 2026/2027','','d41d8cd98f00b204e9800998ecf8427e',0,'','c2xr56vn',1,1773257933,'',88,1,0,1,0,'',0),
(53,20,5,89,0,'192.168.106.1',1773257820,0,1,1,1,1,'','Re: Internetowa Liga Benchrest 2026/2027','','d41d8cd98f00b204e9800998ecf8427e',0,'','mkslii',1,0,'',0,0,0,1,0,'',0),
(54,20,5,85,0,'192.168.106.1',1773690099,0,1,1,1,1,'','Re: Internetowa Liga Benchrest 2026/2027','','d41d8cd98f00b204e9800998ecf8427e',0,'','2ixpz',1,0,'',0,0,0,1,0,'',0),
(55,20,5,87,0,'192.168.106.1',1774295008,0,1,1,1,1,'','Re: Internetowa Liga Benchrest 2026/2027','','d41d8cd98f00b204e9800998ecf8427e',0,'','4ur8p',1,0,'',0,0,0,1,0,'',0),
(56,20,5,100,0,'192.168.106.1',1774899959,0,1,1,1,1,'','Re: Internetowa Liga Benchrest 2026/2027','','d41d8cd98f00b204e9800998ecf8427e',0,'','1b2ynt8',1,0,'',0,0,0,1,0,'',0),
(57,20,5,101,0,'192.168.106.1',1775166536,0,1,1,1,1,'','Re: Internetowa Liga Benchrest 2026/2027','','d41d8cd98f00b204e9800998ecf8427e',0,'','3nr7z5',1,0,'',0,0,0,1,0,'',0),
(59,17,6,85,0,'192.168.106.1',1775244594,0,1,1,1,1,'','Re: Internetowa Liga Silhouette 2026/2027','','d41d8cd98f00b204e9800998ecf8427e',0,'','3ie01',1,0,'',0,0,0,1,0,'',0),
(60,17,6,85,0,'192.168.106.1',1775244630,0,1,1,1,1,'','Re: Internetowa Liga Silhouette 2026/2027','','d41d8cd98f00b204e9800998ecf8427e',0,'','3k5ie',1,0,'',0,0,0,1,0,'',0),
(61,17,6,88,0,'192.168.106.1',1775244687,0,1,1,1,1,'','Re: Internetowa Liga Silhouette 2026/2027','','d41d8cd98f00b204e9800998ecf8427e',0,'','154',1,0,'',0,0,0,1,0,'',0),
(62,17,6,88,0,'192.168.106.1',1775244704,0,1,1,1,1,'','Re: Internetowa Liga Silhouette 2026/2027','','d41d8cd98f00b204e9800998ecf8427e',0,'','8npm7',1,0,'',0,0,0,1,0,'',0),
(63,17,6,89,0,'192.168.106.1',1775244747,0,1,1,1,1,'','Re: Internetowa Liga Silhouette 2026/2027','','d41d8cd98f00b204e9800998ecf8427e',0,'','12rec',1,0,'',0,0,0,1,0,'',0),
(64,17,6,89,0,'192.168.106.1',1775244764,0,1,1,1,1,'','Re: Internetowa Liga Silhouette 2026/2027','','d41d8cd98f00b204e9800998ecf8427e',0,'','3whp36',1,0,'',0,0,0,1,0,'',0),
(65,17,6,84,0,'192.168.106.1',1775244821,0,1,1,1,1,'','Re: Internetowa Liga Silhouette 2026/2027','','d41d8cd98f00b204e9800998ecf8427e',0,'','14ag',1,0,'',0,0,0,1,0,'',0),
(66,20,5,87,0,'192.168.106.1',1775245046,0,1,1,1,1,'','Re: Internetowa Liga Benchrest 2026/2027','','d41d8cd98f00b204e9800998ecf8427e',0,'','t1u606',1,0,'',0,0,0,1,0,'',0),
(67,20,5,85,0,'192.168.106.1',1776109446,0,1,1,1,1,'','Re: Internetowa Liga Benchrest 2026/2027','','d41d8cd98f00b204e9800998ecf8427e',1,'','2rodvu',1,0,'',0,0,0,1,0,'',0);
/*!40000 ALTER TABLE `phpbb_posts` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_privmsgs`
--

DROP TABLE IF EXISTS `phpbb_privmsgs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_privmsgs` (
  `msg_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `root_level` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `author_id` int(10) unsigned NOT NULL DEFAULT 0,
  `icon_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `author_ip` varchar(40) NOT NULL DEFAULT '',
  `message_time` int(11) unsigned NOT NULL DEFAULT 0,
  `enable_bbcode` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `enable_smilies` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `enable_magic_url` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `enable_sig` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `message_subject` varchar(255) NOT NULL DEFAULT '',
  `message_text` mediumtext NOT NULL,
  `message_edit_reason` varchar(255) NOT NULL DEFAULT '',
  `message_edit_user` int(10) unsigned NOT NULL DEFAULT 0,
  `message_attachment` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `bbcode_bitfield` varchar(255) NOT NULL DEFAULT '',
  `bbcode_uid` varchar(8) NOT NULL DEFAULT '',
  `message_edit_time` int(11) unsigned NOT NULL DEFAULT 0,
  `message_edit_count` smallint(4) unsigned NOT NULL DEFAULT 0,
  `to_address` text NOT NULL,
  `bcc_address` text NOT NULL,
  `message_reported` tinyint(1) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`msg_id`),
  KEY `author_ip` (`author_ip`),
  KEY `message_time` (`message_time`),
  KEY `author_id` (`author_id`),
  KEY `root_level` (`root_level`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_privmsgs`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_privmsgs` WRITE;
/*!40000 ALTER TABLE `phpbb_privmsgs` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_privmsgs` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_privmsgs_folder`
--

DROP TABLE IF EXISTS `phpbb_privmsgs_folder`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_privmsgs_folder` (
  `folder_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `folder_name` varchar(255) NOT NULL DEFAULT '',
  `pm_count` mediumint(8) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`folder_id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_privmsgs_folder`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_privmsgs_folder` WRITE;
/*!40000 ALTER TABLE `phpbb_privmsgs_folder` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_privmsgs_folder` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_privmsgs_rules`
--

DROP TABLE IF EXISTS `phpbb_privmsgs_rules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_privmsgs_rules` (
  `rule_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `rule_check` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `rule_connection` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `rule_string` varchar(255) NOT NULL DEFAULT '',
  `rule_user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `rule_group_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `rule_action` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `rule_folder_id` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`rule_id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_privmsgs_rules`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_privmsgs_rules` WRITE;
/*!40000 ALTER TABLE `phpbb_privmsgs_rules` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_privmsgs_rules` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_privmsgs_to`
--

DROP TABLE IF EXISTS `phpbb_privmsgs_to`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_privmsgs_to` (
  `msg_id` int(10) unsigned NOT NULL DEFAULT 0,
  `user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `author_id` int(10) unsigned NOT NULL DEFAULT 0,
  `pm_deleted` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `pm_new` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `pm_unread` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `pm_replied` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `pm_marked` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `pm_forwarded` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `folder_id` int(11) NOT NULL DEFAULT 0,
  KEY `msg_id` (`msg_id`),
  KEY `author_id` (`author_id`),
  KEY `usr_flder_id` (`user_id`,`folder_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_privmsgs_to`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_privmsgs_to` WRITE;
/*!40000 ALTER TABLE `phpbb_privmsgs_to` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_privmsgs_to` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_profile_fields`
--

DROP TABLE IF EXISTS `phpbb_profile_fields`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_profile_fields` (
  `field_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT,
  `field_name` varchar(255) NOT NULL DEFAULT '',
  `field_type` varchar(100) NOT NULL DEFAULT '',
  `field_ident` varchar(20) NOT NULL DEFAULT '',
  `field_length` varchar(20) NOT NULL DEFAULT '',
  `field_minlen` varchar(255) NOT NULL DEFAULT '',
  `field_maxlen` varchar(255) NOT NULL DEFAULT '',
  `field_novalue` varchar(255) NOT NULL DEFAULT '',
  `field_default_value` varchar(255) NOT NULL DEFAULT '',
  `field_validation` varchar(128) NOT NULL DEFAULT '',
  `field_required` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `field_show_on_reg` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `field_hide` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `field_no_view` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `field_active` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `field_order` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `field_show_profile` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `field_show_on_vt` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `field_show_novalue` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `field_show_on_pm` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `field_show_on_ml` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `field_is_contact` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `field_contact_desc` varchar(255) NOT NULL DEFAULT '',
  `field_contact_url` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`field_id`),
  KEY `fld_type` (`field_type`),
  KEY `fld_ordr` (`field_order`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_profile_fields`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_profile_fields` WRITE;
/*!40000 ALTER TABLE `phpbb_profile_fields` DISABLE KEYS */;
INSERT INTO `phpbb_profile_fields` VALUES
(1,'phpbb_location','profilefields.type.string','phpbb_location','20','2','100','','','.*',0,0,0,0,1,1,1,1,0,1,1,0,'',''),
(2,'phpbb_website','profilefields.type.url','phpbb_website','40','12','255','','','',0,0,0,0,1,2,1,1,0,1,1,1,'VISIT_WEBSITE','%s'),
(3,'phpbb_interests','profilefields.type.text','phpbb_interests','3|30','2','500','','','.*',0,0,0,0,0,3,1,0,0,0,0,0,'',''),
(4,'phpbb_occupation','profilefields.type.text','phpbb_occupation','3|30','2','500','','','.*',0,0,0,0,0,4,1,0,0,0,0,0,'',''),
(5,'phpbb_icq','profilefields.type.string','phpbb_icq','20','3','15','','','[0-9]+',0,0,0,0,0,6,1,1,0,1,1,1,'SEND_ICQ_MESSAGE','https://www.icq.com/people/%s/'),
(6,'phpbb_yahoo','profilefields.type.string','phpbb_yahoo','40','5','255','','','.*',0,0,0,0,0,8,1,1,0,1,1,1,'SEND_YIM_MESSAGE','ymsgr:sendim?%s'),
(7,'phpbb_facebook','profilefields.type.string','phpbb_facebook','20','5','50','','','[\\w.]+',0,0,0,0,1,9,1,1,0,1,1,1,'VIEW_FACEBOOK_PROFILE','https://facebook.com/%s/'),
(8,'phpbb_twitter','profilefields.type.string','phpbb_twitter','20','1','15','','','[\\w_]+',0,0,0,0,1,10,1,1,0,1,1,1,'VIEW_TWITTER_PROFILE','https://x.com/%s'),
(9,'phpbb_skype','profilefields.type.string','phpbb_skype','20','6','32','','','[a-zA-Z][\\w\\.,\\-_]+',0,0,0,0,1,11,1,1,0,1,1,1,'VIEW_SKYPE_PROFILE','skype:%s?userinfo'),
(10,'phpbb_youtube','profilefields.type.string','phpbb_youtube','20','3','60','','','(@[a-zA-Z0-9_.-]{3,30}|c/[a-zA-Z][\\w\\.,\\-_]+|(channel|user)/[a-zA-Z][\\w\\.,\\-_]+)',0,0,0,0,1,12,1,1,0,1,1,1,'VIEW_YOUTUBE_PROFILE','https://youtube.com/%s');
/*!40000 ALTER TABLE `phpbb_profile_fields` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_profile_fields_data`
--

DROP TABLE IF EXISTS `phpbb_profile_fields_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_profile_fields_data` (
  `user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `pf_phpbb_interests` mediumtext NOT NULL,
  `pf_phpbb_occupation` mediumtext NOT NULL,
  `pf_phpbb_location` varchar(255) NOT NULL DEFAULT '',
  `pf_phpbb_skype` varchar(255) NOT NULL DEFAULT '',
  `pf_phpbb_facebook` varchar(255) NOT NULL DEFAULT '',
  `pf_phpbb_icq` varchar(255) NOT NULL DEFAULT '',
  `pf_phpbb_twitter` varchar(255) NOT NULL DEFAULT '',
  `pf_phpbb_website` varchar(255) NOT NULL DEFAULT '',
  `pf_phpbb_youtube` varchar(255) NOT NULL DEFAULT '',
  `pf_phpbb_yahoo` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_profile_fields_data`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_profile_fields_data` WRITE;
/*!40000 ALTER TABLE `phpbb_profile_fields_data` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_profile_fields_data` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_profile_fields_lang`
--

DROP TABLE IF EXISTS `phpbb_profile_fields_lang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_profile_fields_lang` (
  `field_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `lang_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `option_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `field_type` varchar(100) NOT NULL DEFAULT '',
  `lang_value` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`field_id`,`lang_id`,`option_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_profile_fields_lang`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_profile_fields_lang` WRITE;
/*!40000 ALTER TABLE `phpbb_profile_fields_lang` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_profile_fields_lang` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_profile_lang`
--

DROP TABLE IF EXISTS `phpbb_profile_lang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_profile_lang` (
  `field_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `lang_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `lang_name` varchar(255) NOT NULL DEFAULT '',
  `lang_explain` text NOT NULL,
  `lang_default_value` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`field_id`,`lang_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_profile_lang`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_profile_lang` WRITE;
/*!40000 ALTER TABLE `phpbb_profile_lang` DISABLE KEYS */;
INSERT INTO `phpbb_profile_lang` VALUES
(1,1,'LOCATION','',''),
(1,2,'LOCATION','',''),
(1,3,'LOCATION','',''),
(1,4,'LOCATION','',''),
(2,1,'WEBSITE','',''),
(2,2,'WEBSITE','',''),
(2,3,'WEBSITE','',''),
(2,4,'WEBSITE','',''),
(3,1,'INTERESTS','',''),
(3,2,'INTERESTS','',''),
(3,3,'INTERESTS','',''),
(3,4,'INTERESTS','',''),
(4,1,'OCCUPATION','',''),
(4,2,'OCCUPATION','',''),
(4,3,'OCCUPATION','',''),
(4,4,'OCCUPATION','',''),
(5,1,'ICQ','',''),
(5,2,'ICQ','',''),
(5,3,'ICQ','',''),
(5,4,'ICQ','',''),
(6,1,'YAHOO','',''),
(6,2,'YAHOO','',''),
(6,3,'YAHOO','',''),
(6,4,'YAHOO','',''),
(7,1,'FACEBOOK','',''),
(7,2,'FACEBOOK','',''),
(7,3,'FACEBOOK','',''),
(7,4,'FACEBOOK','',''),
(8,1,'TWITTER','',''),
(8,2,'TWITTER','',''),
(8,3,'TWITTER','',''),
(8,4,'TWITTER','',''),
(9,1,'SKYPE','',''),
(9,2,'SKYPE','',''),
(9,3,'SKYPE','',''),
(9,4,'SKYPE','',''),
(10,1,'YOUTUBE','',''),
(10,2,'YOUTUBE','',''),
(10,3,'YOUTUBE','',''),
(10,4,'YOUTUBE','','');
/*!40000 ALTER TABLE `phpbb_profile_lang` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_ranks`
--

DROP TABLE IF EXISTS `phpbb_ranks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_ranks` (
  `rank_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT,
  `rank_title` varchar(255) NOT NULL DEFAULT '',
  `rank_min` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `rank_special` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `rank_image` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`rank_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_ranks`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_ranks` WRITE;
/*!40000 ALTER TABLE `phpbb_ranks` DISABLE KEYS */;
INSERT INTO `phpbb_ranks` VALUES
(1,'Site Admin',0,1,'');
/*!40000 ALTER TABLE `phpbb_ranks` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_reports`
--

DROP TABLE IF EXISTS `phpbb_reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_reports` (
  `report_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `reason_id` smallint(4) unsigned NOT NULL DEFAULT 0,
  `post_id` int(10) unsigned NOT NULL DEFAULT 0,
  `user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `user_notify` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `report_closed` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `report_time` int(11) unsigned NOT NULL DEFAULT 0,
  `report_text` mediumtext NOT NULL,
  `pm_id` int(10) unsigned NOT NULL DEFAULT 0,
  `reported_post_enable_bbcode` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `reported_post_enable_smilies` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `reported_post_enable_magic_url` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `reported_post_text` mediumtext NOT NULL,
  `reported_post_uid` varchar(8) NOT NULL DEFAULT '',
  `reported_post_bitfield` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`report_id`),
  KEY `post_id` (`post_id`),
  KEY `pm_id` (`pm_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_reports`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_reports` WRITE;
/*!40000 ALTER TABLE `phpbb_reports` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_reports` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_reports_reasons`
--

DROP TABLE IF EXISTS `phpbb_reports_reasons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_reports_reasons` (
  `reason_id` smallint(4) unsigned NOT NULL AUTO_INCREMENT,
  `reason_title` varchar(255) NOT NULL DEFAULT '',
  `reason_description` mediumtext NOT NULL,
  `reason_order` smallint(4) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`reason_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_reports_reasons`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_reports_reasons` WRITE;
/*!40000 ALTER TABLE `phpbb_reports_reasons` DISABLE KEYS */;
INSERT INTO `phpbb_reports_reasons` VALUES
(1,'warez','The post contains links to illegal or pirated software.',1),
(2,'spam','The reported post has the only purpose to advertise for a website or another product.',2),
(3,'off_topic','The reported post is off topic.',3),
(4,'other','The reported post does not fit into any other category, please use the further information field.',4);
/*!40000 ALTER TABLE `phpbb_reports_reasons` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_search_results`
--

DROP TABLE IF EXISTS `phpbb_search_results`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_search_results` (
  `search_key` varchar(32) NOT NULL DEFAULT '',
  `search_time` int(11) unsigned NOT NULL DEFAULT 0,
  `search_keywords` mediumtext NOT NULL,
  `search_authors` mediumtext NOT NULL,
  PRIMARY KEY (`search_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_search_results`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_search_results` WRITE;
/*!40000 ALTER TABLE `phpbb_search_results` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_search_results` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_search_wordlist`
--

DROP TABLE IF EXISTS `phpbb_search_wordlist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_search_wordlist` (
  `word_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `word_text` varchar(255) NOT NULL DEFAULT '',
  `word_common` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `word_count` mediumint(8) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`word_id`),
  UNIQUE KEY `wrd_txt` (`word_text`),
  KEY `wrd_cnt` (`word_count`)
) ENGINE=InnoDB AUTO_INCREMENT=153 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_search_wordlist`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_search_wordlist` WRITE;
/*!40000 ALTER TABLE `phpbb_search_wordlist` DISABLE KEYS */;
INSERT INTO `phpbb_search_wordlist` VALUES
(1,'this',0,0),
(2,'is',0,0),
(3,'an',0,0),
(4,'example',0,0),
(5,'post',0,0),
(6,'in',0,0),
(7,'your',0,0),
(8,'phpbb3',0,0),
(9,'installation',0,0),
(10,'everything',0,0),
(11,'seems',0,0),
(12,'to',0,0),
(13,'be',0,0),
(14,'working',0,0),
(15,'you',0,0),
(16,'may',0,0),
(17,'delete',0,0),
(18,'if',0,0),
(19,'like',0,0),
(20,'and',0,0),
(21,'continue',0,0),
(22,'set',0,0),
(23,'up',0,0),
(24,'board',0,0),
(25,'during',0,0),
(26,'the',0,0),
(27,'process',0,0),
(28,'first',0,0),
(29,'category',0,0),
(30,'forum',0,0),
(31,'are',0,0),
(32,'assigned',0,0),
(33,'appropriate',0,0),
(34,'of',0,0),
(35,'permissions',0,0),
(36,'for',0,0),
(37,'predefined',0,0),
(38,'usergroups',0,0),
(39,'administrators',0,0),
(40,'bots',0,0),
(41,'global',0,0),
(42,'moderators',0,0),
(43,'guests',0,0),
(44,'registered',0,0),
(45,'users',0,0),
(46,'coppa',0,0),
(47,'also',0,0),
(48,'choose',0,0),
(49,'do',0,0),
(50,'not',0,0),
(51,'forget',0,0),
(52,'assign',0,0),
(53,'all',0,0),
(54,'these',0,0),
(55,'new',0,0),
(56,'categories',0,0),
(57,'forums',0,0),
(58,'create',0,0),
(59,'it',0,0),
(60,'recommended',0,0),
(61,'rename',0,0),
(62,'copy',0,0),
(63,'from',0,0),
(64,'while',0,0),
(65,'creating',0,0),
(66,'have',0,0),
(67,'fun',0,0),
(68,'welcome',0,0),
(69,'regulamin',0,3),
(70,'internetowa',0,34),
(71,'liga',0,41),
(72,'silhouette',0,18),
(73,'2027',0,37),
(74,'aaaaa',0,0),
(75,'bbbb',0,0),
(76,'ccc',0,0),
(77,'dddd',0,0),
(78,'eee',0,0),
(79,'ggggg',0,0),
(80,'hhhh',0,0),
(81,'kkkk',0,0),
(82,'lll',0,0),
(83,'ooo',0,0),
(84,'rrrr',0,0),
(85,'sss',0,0),
(86,'tttt',0,0),
(87,'uuu',0,0),
(88,'vvv',0,0),
(89,'wwwww',0,0),
(90,'benchrest',0,16),
(91,'radzi',0,0),
(92,'test',0,3),
(93,'użytkownik',0,1),
(94,'admin',0,1),
(95,'dodał',0,0),
(96,'swoją',0,1),
(97,'grupę',0,1),
(98,'moja',0,1),
(99,'dnia',0,1),
(100,'godz',0,1),
(101,'zmienił',0,0),
(102,'brrr',0,0),
(103,'25m',0,4),
(104,'50m',0,0),
(105,'air',0,5),
(106,'sdadsfcsdcdc',0,0),
(107,'sadcscdscsdc',0,0),
(108,'sdcsdcd',0,0),
(109,'dsadasda',0,0),
(110,'asd',0,0),
(111,'dsadasd',0,0),
(112,'asddasd',0,0),
(113,'asdas',0,0),
(114,'adsd',0,0),
(115,'asdsda',0,0),
(116,'dasdasd',0,0),
(117,'sferwrf',0,0),
(118,'kolejna',0,0),
(119,'korekta',0,0),
(120,'halo',0,0),
(121,'uwaga',0,0),
(122,'strzelnica',0,0),
(123,'plenerowa',0,0),
(124,'data',0,0),
(125,'strzelania',0,0),
(126,'2026',0,17),
(127,'wiatr',0,0),
(128,'wiatrówka',0,0),
(129,'steyr',0,0),
(130,'challenge',0,0),
(131,'16j',0,0),
(132,'leupold',0,0),
(133,'40x45',0,0),
(134,'silhoutte',0,0),
(135,'pcz10m',0,3),
(136,'jurek',0,0),
(137,'grr',0,0),
(138,'size',0,2),
(139,'150',0,2),
(140,'tutaj',0,3),
(141,'jest',0,3),
(142,'miejsce',0,3),
(143,'treść',0,3),
(144,'regulaminu',0,3),
(145,'tej',0,3),
(146,'ligi',0,3),
(147,'lub',0,3),
(148,'link',0,3),
(149,'takiego',0,3),
(150,'bench',0,1),
(151,'nowy',0,0),
(152,'temat',0,1);
/*!40000 ALTER TABLE `phpbb_search_wordlist` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_search_wordmatch`
--

DROP TABLE IF EXISTS `phpbb_search_wordmatch`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_search_wordmatch` (
  `post_id` int(10) unsigned NOT NULL DEFAULT 0,
  `word_id` int(10) unsigned NOT NULL DEFAULT 0,
  `title_match` tinyint(1) unsigned NOT NULL DEFAULT 0,
  UNIQUE KEY `un_mtch` (`word_id`,`post_id`,`title_match`),
  KEY `word_id` (`word_id`),
  KEY `post_id` (`post_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_search_wordmatch`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_search_wordmatch` WRITE;
/*!40000 ALTER TABLE `phpbb_search_wordmatch` DISABLE KEYS */;
INSERT INTO `phpbb_search_wordmatch` VALUES
(47,69,0),
(50,69,0),
(51,69,0),
(47,70,1),
(50,70,1),
(52,70,1),
(53,70,1),
(54,70,1),
(55,70,1),
(56,70,1),
(57,70,1),
(59,70,1),
(60,70,1),
(61,70,1),
(62,70,1),
(63,70,1),
(64,70,1),
(65,70,1),
(66,70,1),
(67,70,1),
(47,71,1),
(50,71,1),
(51,71,1),
(52,71,1),
(53,71,1),
(54,71,1),
(55,71,1),
(56,71,1),
(57,71,1),
(59,71,1),
(60,71,1),
(61,71,1),
(62,71,1),
(63,71,1),
(64,71,1),
(65,71,1),
(66,71,1),
(67,71,1),
(47,72,1),
(59,72,1),
(60,72,1),
(61,72,1),
(62,72,1),
(63,72,1),
(64,72,1),
(65,72,1),
(47,73,1),
(50,73,1),
(51,73,1),
(52,73,1),
(53,73,1),
(54,73,1),
(55,73,1),
(56,73,1),
(57,73,1),
(59,73,1),
(60,73,1),
(61,73,1),
(62,73,1),
(63,73,1),
(64,73,1),
(65,73,1),
(66,73,1),
(67,73,1),
(50,90,1),
(52,90,1),
(53,90,1),
(54,90,1),
(55,90,1),
(56,90,1),
(57,90,1),
(66,90,1),
(67,90,1),
(47,126,1),
(50,126,1),
(52,126,1),
(53,126,1),
(54,126,1),
(55,126,1),
(56,126,1),
(57,126,1),
(59,126,1),
(60,126,1),
(61,126,1),
(62,126,1),
(63,126,1),
(64,126,1),
(65,126,1),
(66,126,1),
(67,126,1),
(47,138,0),
(50,138,0),
(47,139,0),
(50,139,0),
(47,140,0),
(50,140,0),
(51,140,0),
(47,141,0),
(50,141,0),
(51,141,0),
(47,142,0),
(50,142,0),
(51,142,0),
(47,143,0),
(50,143,0),
(51,143,0),
(47,144,0),
(50,144,0),
(51,144,0),
(47,145,0),
(50,145,0),
(51,145,0),
(47,146,0),
(50,146,0),
(51,146,0),
(47,147,0),
(50,147,0),
(51,147,0),
(47,148,0),
(50,148,0),
(51,148,0),
(47,149,0),
(50,149,0),
(51,149,0),
(51,150,1);
/*!40000 ALTER TABLE `phpbb_search_wordmatch` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_sessions`
--

DROP TABLE IF EXISTS `phpbb_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_sessions` (
  `session_id` char(32) NOT NULL DEFAULT '',
  `session_user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `session_last_visit` int(11) unsigned NOT NULL DEFAULT 0,
  `session_start` int(11) unsigned NOT NULL DEFAULT 0,
  `session_time` int(11) unsigned NOT NULL DEFAULT 0,
  `session_ip` varchar(40) NOT NULL DEFAULT '',
  `session_browser` varchar(150) NOT NULL DEFAULT '',
  `session_forwarded_for` varchar(255) NOT NULL DEFAULT '',
  `session_page` varchar(255) NOT NULL DEFAULT '',
  `session_viewonline` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `session_autologin` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `session_admin` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `session_forum_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`session_id`),
  KEY `session_time` (`session_time`),
  KEY `session_user_id` (`session_user_id`),
  KEY `session_fid` (`session_forum_id`),
  KEY `session_user_time` (`session_user_id`,`session_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_sessions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_sessions` WRITE;
/*!40000 ALTER TABLE `phpbb_sessions` DISABLE KEYS */;
INSERT INTO `phpbb_sessions` VALUES
('75bd10340702c2f2df31542276ebe4d0',1,1776110338,1776110338,1776110573,'192.168.106.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','','index.php',1,0,0,0),
('a0608e340d92f5ef21fd47e19a3553dc',87,1774295008,1775244931,1775245046,'192.168.106.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:133.0) Gecko/20100101 Firefox/133.0','','viewtopic.php?p=66',1,0,0,5),
('b52cedacc3d8511b7a3eb2dc8b2bb721',2,1797126477,1797252497,1797254090,'192.168.106.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:133.0) Gecko/20100101 Firefox/133.0','','adm/index.php?i=1',1,0,1,0),
('dbf851ce259292ac65c6cbd375b2c05e',1,1797267485,1797267485,1797267485,'192.168.106.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:133.0) Gecko/20100101 Firefox/133.0','','index.php',1,0,0,0);
/*!40000 ALTER TABLE `phpbb_sessions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_sessions_keys`
--

DROP TABLE IF EXISTS `phpbb_sessions_keys`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_sessions_keys` (
  `key_id` char(32) NOT NULL DEFAULT '',
  `user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `last_ip` varchar(40) NOT NULL DEFAULT '',
  `last_login` int(11) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`key_id`,`user_id`),
  KEY `last_login` (`last_login`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_sessions_keys`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_sessions_keys` WRITE;
/*!40000 ALTER TABLE `phpbb_sessions_keys` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_sessions_keys` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_sitelist`
--

DROP TABLE IF EXISTS `phpbb_sitelist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_sitelist` (
  `site_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT,
  `site_ip` varchar(40) NOT NULL DEFAULT '',
  `site_hostname` varchar(255) NOT NULL DEFAULT '',
  `ip_exclude` tinyint(1) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_sitelist`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_sitelist` WRITE;
/*!40000 ALTER TABLE `phpbb_sitelist` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_sitelist` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_smilies`
--

DROP TABLE IF EXISTS `phpbb_smilies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_smilies` (
  `smiley_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(50) NOT NULL DEFAULT '',
  `emotion` varchar(255) NOT NULL DEFAULT '',
  `smiley_url` varchar(50) NOT NULL DEFAULT '',
  `smiley_width` smallint(4) unsigned NOT NULL DEFAULT 0,
  `smiley_height` smallint(4) unsigned NOT NULL DEFAULT 0,
  `smiley_order` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `display_on_posting` tinyint(1) unsigned NOT NULL DEFAULT 1,
  PRIMARY KEY (`smiley_id`),
  KEY `display_on_post` (`display_on_posting`)
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_smilies`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_smilies` WRITE;
/*!40000 ALTER TABLE `phpbb_smilies` DISABLE KEYS */;
INSERT INTO `phpbb_smilies` VALUES
(1,':D','Very Happy','icon_e_biggrin.gif',15,17,1,1),
(2,':-D','Very Happy','icon_e_biggrin.gif',15,17,2,1),
(3,':grin:','Very Happy','icon_e_biggrin.gif',15,17,3,1),
(4,':)','Smile','icon_e_smile.gif',15,17,4,1),
(5,':-)','Smile','icon_e_smile.gif',15,17,5,1),
(6,':smile:','Smile','icon_e_smile.gif',15,17,6,1),
(7,';)','Wink','icon_e_wink.gif',15,17,7,1),
(8,';-)','Wink','icon_e_wink.gif',15,17,8,1),
(9,':wink:','Wink','icon_e_wink.gif',15,17,9,1),
(10,':(','Sad','icon_e_sad.gif',15,17,10,1),
(11,':-(','Sad','icon_e_sad.gif',15,17,11,1),
(12,':sad:','Sad','icon_e_sad.gif',15,17,12,1),
(13,':o','Surprised','icon_e_surprised.gif',15,17,13,1),
(14,':-o','Surprised','icon_e_surprised.gif',15,17,14,1),
(15,':eek:','Surprised','icon_e_surprised.gif',15,17,15,1),
(16,':shock:','Shocked','icon_eek.gif',15,17,16,1),
(17,':?','Confused','icon_e_confused.gif',15,17,17,1),
(18,':-?','Confused','icon_e_confused.gif',15,17,18,1),
(19,':???:','Confused','icon_e_confused.gif',15,17,19,1),
(20,'8-)','Cool','icon_cool.gif',15,17,20,1),
(21,':cool:','Cool','icon_cool.gif',15,17,21,1),
(22,':lol:','Laughing','icon_lol.gif',15,17,22,1),
(23,':x','Mad','icon_mad.gif',15,17,23,1),
(24,':-x','Mad','icon_mad.gif',15,17,24,1),
(25,':mad:','Mad','icon_mad.gif',15,17,25,1),
(26,':P','Razz','icon_razz.gif',15,17,26,1),
(27,':-P','Razz','icon_razz.gif',15,17,27,1),
(28,':razz:','Razz','icon_razz.gif',15,17,28,1),
(29,':oops:','Embarrassed','icon_redface.gif',15,17,29,1),
(30,':cry:','Crying or Very Sad','icon_cry.gif',15,17,30,1),
(31,':evil:','Evil or Very Mad','icon_evil.gif',15,17,31,1),
(32,':twisted:','Twisted Evil','icon_twisted.gif',15,17,32,1),
(33,':roll:','Rolling Eyes','icon_rolleyes.gif',15,17,33,1),
(34,':!:','Exclamation','icon_exclaim.gif',15,17,34,1),
(35,':?:','Question','icon_question.gif',15,17,35,1),
(36,':idea:','Idea','icon_idea.gif',15,17,36,1),
(37,':arrow:','Arrow','icon_arrow.gif',15,17,37,1),
(38,':|','Neutral','icon_neutral.gif',15,17,38,1),
(39,':-|','Neutral','icon_neutral.gif',15,17,39,1),
(40,':mrgreen:','Mr. Green','icon_mrgreen.gif',15,17,40,1),
(41,':geek:','Geek','icon_e_geek.gif',17,17,41,1),
(42,':ugeek:','Uber Geek','icon_e_ugeek.gif',17,18,42,1);
/*!40000 ALTER TABLE `phpbb_smilies` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_styles`
--

DROP TABLE IF EXISTS `phpbb_styles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_styles` (
  `style_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT,
  `style_name` varchar(255) NOT NULL DEFAULT '',
  `style_copyright` varchar(255) NOT NULL DEFAULT '',
  `style_active` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `style_path` varchar(100) NOT NULL DEFAULT '',
  `bbcode_bitfield` varchar(255) NOT NULL DEFAULT 'kNg=',
  `style_parent_id` int(4) unsigned NOT NULL DEFAULT 0,
  `style_parent_tree` text NOT NULL,
  PRIMARY KEY (`style_id`),
  UNIQUE KEY `style_name` (`style_name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_styles`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_styles` WRITE;
/*!40000 ALTER TABLE `phpbb_styles` DISABLE KEYS */;
INSERT INTO `phpbb_styles` VALUES
(1,'prosilver','&copy; phpBB Limited',1,'prosilver','//g=',0,''),
(2,'Violaceous','© Prosk8er, 2026',1,'Violaceous','//g=',1,'prosilver');
/*!40000 ALTER TABLE `phpbb_styles` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_teampage`
--

DROP TABLE IF EXISTS `phpbb_teampage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_teampage` (
  `teampage_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT,
  `group_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `teampage_name` varchar(255) NOT NULL DEFAULT '',
  `teampage_position` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `teampage_parent` mediumint(8) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`teampage_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_teampage`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_teampage` WRITE;
/*!40000 ALTER TABLE `phpbb_teampage` DISABLE KEYS */;
INSERT INTO `phpbb_teampage` VALUES
(1,5,'',1,0),
(2,4,'',2,0);
/*!40000 ALTER TABLE `phpbb_teampage` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_topics`
--

DROP TABLE IF EXISTS `phpbb_topics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_topics` (
  `topic_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `forum_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `icon_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `topic_attachment` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `topic_reported` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `topic_title` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `topic_poster` int(10) unsigned NOT NULL DEFAULT 0,
  `topic_time` int(11) unsigned NOT NULL DEFAULT 0,
  `topic_time_limit` int(11) unsigned NOT NULL DEFAULT 0,
  `topic_views` int(10) unsigned NOT NULL DEFAULT 0,
  `topic_status` tinyint(3) NOT NULL DEFAULT 0,
  `topic_type` tinyint(3) NOT NULL DEFAULT 0,
  `topic_first_post_id` int(10) unsigned NOT NULL DEFAULT 0,
  `topic_first_poster_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '',
  `topic_first_poster_colour` varchar(6) NOT NULL DEFAULT '',
  `topic_last_post_id` int(10) unsigned NOT NULL DEFAULT 0,
  `topic_last_poster_id` int(10) unsigned NOT NULL DEFAULT 0,
  `topic_last_poster_name` varchar(255) NOT NULL DEFAULT '',
  `topic_last_poster_colour` varchar(6) NOT NULL DEFAULT '',
  `topic_last_post_subject` varchar(255) NOT NULL DEFAULT '',
  `topic_last_post_time` int(11) unsigned NOT NULL DEFAULT 0,
  `topic_last_view_time` int(11) unsigned NOT NULL DEFAULT 0,
  `topic_moved_id` int(10) unsigned NOT NULL DEFAULT 0,
  `topic_bumped` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `topic_bumper` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `poll_title` varchar(255) NOT NULL DEFAULT '',
  `poll_start` int(11) unsigned NOT NULL DEFAULT 0,
  `poll_length` int(11) unsigned NOT NULL DEFAULT 0,
  `poll_max_options` tinyint(4) NOT NULL DEFAULT 1,
  `poll_last_vote` int(11) unsigned NOT NULL DEFAULT 0,
  `poll_vote_change` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `topic_visibility` tinyint(3) NOT NULL DEFAULT 0,
  `topic_delete_time` int(11) unsigned NOT NULL DEFAULT 0,
  `topic_delete_reason` varchar(255) NOT NULL DEFAULT '',
  `topic_delete_user` int(10) unsigned NOT NULL DEFAULT 0,
  `topic_posts_approved` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `topic_posts_unapproved` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `topic_posts_softdeleted` mediumint(8) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`topic_id`),
  KEY `forum_id` (`forum_id`),
  KEY `forum_id_type` (`forum_id`,`topic_type`),
  KEY `last_post_time` (`topic_last_post_time`),
  KEY `fid_time_moved` (`forum_id`,`topic_last_post_time`,`topic_moved_id`),
  KEY `topic_visibility` (`topic_visibility`),
  KEY `forum_vis_last` (`forum_id`,`topic_visibility`,`topic_last_post_id`),
  KEY `latest_topics` (`forum_id`,`topic_last_post_time`,`topic_last_post_id`,`topic_moved_id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_topics`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_topics` WRITE;
/*!40000 ALTER TABLE `phpbb_topics` DISABLE KEYS */;
INSERT INTO `phpbb_topics` VALUES
(17,6,0,0,0,'Internetowa Liga Silhouette 2026/2027',85,1797016165,0,17,0,1,47,'jurek','',65,84,'heniek','','Re: Internetowa Liga Silhouette 2026/2027',1775244821,1797253256,0,0,0,'',0,0,1,0,0,1,0,'',0,8,0,0),
(20,5,0,1,0,'Internetowa Liga Benchrest 2026/2027',84,1797017112,0,66,0,2,50,'heniek','',67,85,'jurek','','Re: Internetowa Liga Benchrest 2026/2027',1776109446,1797253413,0,0,0,'',0,0,1,0,0,1,0,'',0,9,0,0),
(21,5,0,0,0,'Liga Bench 06_2027',88,1797017579,0,8,0,2,51,'adam','',51,88,'adam','','Liga Bench 06_2027',1797017579,1797126311,0,0,0,'',0,0,1,0,0,1,0,'',0,1,0,0);
/*!40000 ALTER TABLE `phpbb_topics` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_topics_posted`
--

DROP TABLE IF EXISTS `phpbb_topics_posted`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_topics_posted` (
  `user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `topic_id` int(10) unsigned NOT NULL DEFAULT 0,
  `topic_posted` tinyint(1) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`user_id`,`topic_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_topics_posted`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_topics_posted` WRITE;
/*!40000 ALTER TABLE `phpbb_topics_posted` DISABLE KEYS */;
INSERT INTO `phpbb_topics_posted` VALUES
(84,17,1),
(84,20,1),
(85,17,1),
(85,20,1),
(87,20,1),
(88,17,1),
(88,20,1),
(88,21,1),
(89,17,1),
(89,20,1),
(100,20,1),
(101,20,1);
/*!40000 ALTER TABLE `phpbb_topics_posted` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_topics_track`
--

DROP TABLE IF EXISTS `phpbb_topics_track`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_topics_track` (
  `user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `topic_id` int(10) unsigned NOT NULL DEFAULT 0,
  `forum_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `mark_time` int(11) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`user_id`,`topic_id`),
  KEY `forum_id` (`forum_id`),
  KEY `topic_id` (`topic_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_topics_track`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_topics_track` WRITE;
/*!40000 ALTER TABLE `phpbb_topics_track` DISABLE KEYS */;
INSERT INTO `phpbb_topics_track` VALUES
(2,20,5,1797123110),
(84,17,6,1775244821),
(84,20,5,1797017112),
(85,17,6,1797016165),
(85,20,5,1776109446),
(87,20,5,1775245046),
(88,17,6,1775244704),
(88,20,5,1773257933),
(88,21,5,1797017579),
(89,17,6,1775244764),
(89,20,5,1773257874),
(100,20,5,1774899982),
(101,20,5,1775166536);
/*!40000 ALTER TABLE `phpbb_topics_track` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_topics_watch`
--

DROP TABLE IF EXISTS `phpbb_topics_watch`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_topics_watch` (
  `topic_id` int(10) unsigned NOT NULL DEFAULT 0,
  `user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `notify_status` tinyint(1) unsigned NOT NULL DEFAULT 0,
  KEY `topic_id` (`topic_id`),
  KEY `user_id` (`user_id`),
  KEY `notify_stat` (`notify_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_topics_watch`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_topics_watch` WRITE;
/*!40000 ALTER TABLE `phpbb_topics_watch` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_topics_watch` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_user_group`
--

DROP TABLE IF EXISTS `phpbb_user_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_user_group` (
  `group_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `group_leader` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `user_pending` tinyint(1) unsigned NOT NULL DEFAULT 1,
  KEY `group_id` (`group_id`),
  KEY `user_id` (`user_id`),
  KEY `group_leader` (`group_leader`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_user_group`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_user_group` WRITE;
/*!40000 ALTER TABLE `phpbb_user_group` DISABLE KEYS */;
INSERT INTO `phpbb_user_group` VALUES
(1,1,0,0),
(2,2,0,0),
(4,2,0,0),
(5,2,1,0),
(6,3,0,0),
(6,4,0,0),
(6,5,0,0),
(6,6,0,0),
(6,7,0,0),
(6,8,0,0),
(6,9,0,0),
(6,10,0,0),
(6,11,0,0),
(6,12,0,0),
(6,13,0,0),
(6,14,0,0),
(6,15,0,0),
(6,16,0,0),
(6,17,0,0),
(6,18,0,0),
(6,19,0,0),
(6,20,0,0),
(6,21,0,0),
(6,22,0,0),
(6,23,0,0),
(6,24,0,0),
(6,25,0,0),
(6,26,0,0),
(6,27,0,0),
(6,28,0,0),
(6,29,0,0),
(6,30,0,0),
(6,31,0,0),
(6,32,0,0),
(6,33,0,0),
(6,34,0,0),
(6,35,0,0),
(6,36,0,0),
(6,37,0,0),
(6,38,0,0),
(6,39,0,0),
(6,40,0,0),
(6,41,0,0),
(6,42,0,0),
(6,43,0,0),
(6,44,0,0),
(6,45,0,0),
(6,46,0,0),
(6,47,0,0),
(6,48,0,0),
(6,49,0,0),
(6,50,0,0),
(6,51,0,0),
(6,52,0,0),
(6,53,0,0),
(6,54,0,0),
(6,55,0,0),
(6,56,0,0),
(6,57,0,0),
(8,58,0,0),
(8,59,0,0),
(8,60,0,0),
(8,61,0,0),
(8,62,0,0),
(8,63,0,0),
(8,64,0,0),
(8,65,0,0),
(8,66,0,0),
(8,67,0,0),
(8,68,0,0),
(8,69,0,0),
(8,70,0,0),
(8,71,0,0),
(8,72,0,0),
(8,73,0,0),
(8,74,0,0),
(8,75,0,0),
(8,76,0,0),
(8,77,0,0),
(8,78,0,0),
(8,79,0,0),
(8,80,0,0),
(8,81,0,0),
(8,82,0,0),
(8,83,0,0),
(2,84,0,0),
(2,85,0,0),
(2,86,0,0),
(4,86,0,0),
(2,87,0,0),
(2,88,0,0),
(2,89,0,0),
(2,90,0,0),
(2,91,0,0),
(2,92,0,0),
(2,93,0,0),
(2,94,0,0),
(2,95,0,0),
(2,96,0,0),
(2,97,0,0),
(2,98,0,0),
(2,99,0,0),
(2,100,0,0),
(2,101,0,0);
/*!40000 ALTER TABLE `phpbb_user_group` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_user_notifications`
--

DROP TABLE IF EXISTS `phpbb_user_notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_user_notifications` (
  `item_type` varchar(165) NOT NULL DEFAULT '',
  `item_id` int(10) unsigned NOT NULL DEFAULT 0,
  `user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `method` varchar(165) NOT NULL DEFAULT '',
  `notify` tinyint(1) unsigned NOT NULL DEFAULT 1,
  UNIQUE KEY `itm_usr_mthd` (`item_type`,`item_id`,`user_id`,`method`),
  KEY `user_id` (`user_id`),
  KEY `uid_itm_id` (`user_id`,`item_id`),
  KEY `usr_itm_tpe` (`user_id`,`item_type`,`item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_user_notifications`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_user_notifications` WRITE;
/*!40000 ALTER TABLE `phpbb_user_notifications` DISABLE KEYS */;
INSERT INTO `phpbb_user_notifications` VALUES
('notification.type.forum',0,2,'notification.method.board',1),
('notification.type.forum',0,2,'notification.method.email',1),
('notification.type.post',0,2,'notification.method.board',1),
('notification.type.post',0,2,'notification.method.email',1),
('notification.type.post',0,3,'notification.method.email',1),
('notification.type.post',0,4,'notification.method.email',1),
('notification.type.post',0,5,'notification.method.email',1),
('notification.type.post',0,6,'notification.method.email',1),
('notification.type.post',0,7,'notification.method.email',1),
('notification.type.post',0,8,'notification.method.email',1),
('notification.type.post',0,9,'notification.method.email',1),
('notification.type.post',0,10,'notification.method.email',1),
('notification.type.post',0,11,'notification.method.email',1),
('notification.type.post',0,12,'notification.method.email',1),
('notification.type.post',0,13,'notification.method.email',1),
('notification.type.post',0,14,'notification.method.email',1),
('notification.type.post',0,15,'notification.method.email',1),
('notification.type.post',0,16,'notification.method.email',1),
('notification.type.post',0,17,'notification.method.email',1),
('notification.type.post',0,18,'notification.method.email',1),
('notification.type.post',0,19,'notification.method.email',1),
('notification.type.post',0,20,'notification.method.email',1),
('notification.type.post',0,21,'notification.method.email',1),
('notification.type.post',0,22,'notification.method.email',1),
('notification.type.post',0,23,'notification.method.email',1),
('notification.type.post',0,24,'notification.method.email',1),
('notification.type.post',0,25,'notification.method.email',1),
('notification.type.post',0,26,'notification.method.email',1),
('notification.type.post',0,27,'notification.method.email',1),
('notification.type.post',0,28,'notification.method.email',1),
('notification.type.post',0,29,'notification.method.email',1),
('notification.type.post',0,30,'notification.method.email',1),
('notification.type.post',0,31,'notification.method.email',1),
('notification.type.post',0,32,'notification.method.email',1),
('notification.type.post',0,33,'notification.method.email',1),
('notification.type.post',0,34,'notification.method.email',1),
('notification.type.post',0,35,'notification.method.email',1),
('notification.type.post',0,36,'notification.method.email',1),
('notification.type.post',0,37,'notification.method.email',1),
('notification.type.post',0,38,'notification.method.email',1),
('notification.type.post',0,39,'notification.method.email',1),
('notification.type.post',0,40,'notification.method.email',1),
('notification.type.post',0,41,'notification.method.email',1),
('notification.type.post',0,42,'notification.method.email',1),
('notification.type.post',0,43,'notification.method.email',1),
('notification.type.post',0,44,'notification.method.email',1),
('notification.type.post',0,45,'notification.method.email',1),
('notification.type.post',0,46,'notification.method.email',1),
('notification.type.post',0,47,'notification.method.email',1),
('notification.type.post',0,48,'notification.method.email',1),
('notification.type.post',0,49,'notification.method.email',1),
('notification.type.post',0,50,'notification.method.email',1),
('notification.type.post',0,51,'notification.method.email',1),
('notification.type.post',0,52,'notification.method.email',1),
('notification.type.post',0,53,'notification.method.email',1),
('notification.type.post',0,54,'notification.method.email',1),
('notification.type.post',0,55,'notification.method.email',1),
('notification.type.post',0,56,'notification.method.email',1),
('notification.type.post',0,57,'notification.method.email',1),
('notification.type.post',0,58,'notification.method.email',1),
('notification.type.post',0,59,'notification.method.email',1),
('notification.type.post',0,60,'notification.method.email',1),
('notification.type.post',0,61,'notification.method.email',1),
('notification.type.post',0,62,'notification.method.email',1),
('notification.type.post',0,63,'notification.method.email',1),
('notification.type.post',0,64,'notification.method.email',1),
('notification.type.post',0,65,'notification.method.email',1),
('notification.type.post',0,66,'notification.method.email',1),
('notification.type.post',0,67,'notification.method.email',1),
('notification.type.post',0,68,'notification.method.email',1),
('notification.type.post',0,69,'notification.method.email',1),
('notification.type.post',0,70,'notification.method.email',1),
('notification.type.post',0,71,'notification.method.email',1),
('notification.type.post',0,72,'notification.method.email',1),
('notification.type.post',0,73,'notification.method.email',1),
('notification.type.post',0,74,'notification.method.email',1),
('notification.type.post',0,75,'notification.method.email',1),
('notification.type.post',0,76,'notification.method.email',1),
('notification.type.post',0,77,'notification.method.email',1),
('notification.type.post',0,78,'notification.method.email',1),
('notification.type.post',0,79,'notification.method.email',1),
('notification.type.post',0,80,'notification.method.email',1),
('notification.type.post',0,81,'notification.method.email',1),
('notification.type.post',0,82,'notification.method.email',1),
('notification.type.post',0,83,'notification.method.email',1),
('notification.type.post',0,84,'notification.method.email',1),
('notification.type.post',0,85,'notification.method.email',1),
('notification.type.post',0,86,'notification.method.email',1),
('notification.type.post',0,87,'notification.method.email',1),
('notification.type.post',0,88,'notification.method.email',1),
('notification.type.post',0,89,'notification.method.email',1),
('notification.type.post',0,90,'notification.method.email',1),
('notification.type.post',0,91,'notification.method.email',1),
('notification.type.post',0,92,'notification.method.email',1),
('notification.type.post',0,93,'notification.method.email',1),
('notification.type.post',0,94,'notification.method.email',1),
('notification.type.post',0,95,'notification.method.email',1),
('notification.type.post',0,96,'notification.method.email',1),
('notification.type.post',0,97,'notification.method.email',1),
('notification.type.post',0,98,'notification.method.email',1),
('notification.type.post',0,99,'notification.method.email',1),
('notification.type.post',0,100,'notification.method.email',1),
('notification.type.post',0,101,'notification.method.email',1),
('notification.type.topic',0,2,'notification.method.board',1),
('notification.type.topic',0,2,'notification.method.email',1),
('notification.type.topic',0,3,'notification.method.email',1),
('notification.type.topic',0,4,'notification.method.email',1),
('notification.type.topic',0,5,'notification.method.email',1),
('notification.type.topic',0,6,'notification.method.email',1),
('notification.type.topic',0,7,'notification.method.email',1),
('notification.type.topic',0,8,'notification.method.email',1),
('notification.type.topic',0,9,'notification.method.email',1),
('notification.type.topic',0,10,'notification.method.email',1),
('notification.type.topic',0,11,'notification.method.email',1),
('notification.type.topic',0,12,'notification.method.email',1),
('notification.type.topic',0,13,'notification.method.email',1),
('notification.type.topic',0,14,'notification.method.email',1),
('notification.type.topic',0,15,'notification.method.email',1),
('notification.type.topic',0,16,'notification.method.email',1),
('notification.type.topic',0,17,'notification.method.email',1),
('notification.type.topic',0,18,'notification.method.email',1),
('notification.type.topic',0,19,'notification.method.email',1),
('notification.type.topic',0,20,'notification.method.email',1),
('notification.type.topic',0,21,'notification.method.email',1),
('notification.type.topic',0,22,'notification.method.email',1),
('notification.type.topic',0,23,'notification.method.email',1),
('notification.type.topic',0,24,'notification.method.email',1),
('notification.type.topic',0,25,'notification.method.email',1),
('notification.type.topic',0,26,'notification.method.email',1),
('notification.type.topic',0,27,'notification.method.email',1),
('notification.type.topic',0,28,'notification.method.email',1),
('notification.type.topic',0,29,'notification.method.email',1),
('notification.type.topic',0,30,'notification.method.email',1),
('notification.type.topic',0,31,'notification.method.email',1),
('notification.type.topic',0,32,'notification.method.email',1),
('notification.type.topic',0,33,'notification.method.email',1),
('notification.type.topic',0,34,'notification.method.email',1),
('notification.type.topic',0,35,'notification.method.email',1),
('notification.type.topic',0,36,'notification.method.email',1),
('notification.type.topic',0,37,'notification.method.email',1),
('notification.type.topic',0,38,'notification.method.email',1),
('notification.type.topic',0,39,'notification.method.email',1),
('notification.type.topic',0,40,'notification.method.email',1),
('notification.type.topic',0,41,'notification.method.email',1),
('notification.type.topic',0,42,'notification.method.email',1),
('notification.type.topic',0,43,'notification.method.email',1),
('notification.type.topic',0,44,'notification.method.email',1),
('notification.type.topic',0,45,'notification.method.email',1),
('notification.type.topic',0,46,'notification.method.email',1),
('notification.type.topic',0,47,'notification.method.email',1),
('notification.type.topic',0,48,'notification.method.email',1),
('notification.type.topic',0,49,'notification.method.email',1),
('notification.type.topic',0,50,'notification.method.email',1),
('notification.type.topic',0,51,'notification.method.email',1),
('notification.type.topic',0,52,'notification.method.email',1),
('notification.type.topic',0,53,'notification.method.email',1),
('notification.type.topic',0,54,'notification.method.email',1),
('notification.type.topic',0,55,'notification.method.email',1),
('notification.type.topic',0,56,'notification.method.email',1),
('notification.type.topic',0,57,'notification.method.email',1),
('notification.type.topic',0,58,'notification.method.email',1),
('notification.type.topic',0,59,'notification.method.email',1),
('notification.type.topic',0,60,'notification.method.email',1),
('notification.type.topic',0,61,'notification.method.email',1),
('notification.type.topic',0,62,'notification.method.email',1),
('notification.type.topic',0,63,'notification.method.email',1),
('notification.type.topic',0,64,'notification.method.email',1),
('notification.type.topic',0,65,'notification.method.email',1),
('notification.type.topic',0,66,'notification.method.email',1),
('notification.type.topic',0,67,'notification.method.email',1),
('notification.type.topic',0,68,'notification.method.email',1),
('notification.type.topic',0,69,'notification.method.email',1),
('notification.type.topic',0,70,'notification.method.email',1),
('notification.type.topic',0,71,'notification.method.email',1),
('notification.type.topic',0,72,'notification.method.email',1),
('notification.type.topic',0,73,'notification.method.email',1),
('notification.type.topic',0,74,'notification.method.email',1),
('notification.type.topic',0,75,'notification.method.email',1),
('notification.type.topic',0,76,'notification.method.email',1),
('notification.type.topic',0,77,'notification.method.email',1),
('notification.type.topic',0,78,'notification.method.email',1),
('notification.type.topic',0,79,'notification.method.email',1),
('notification.type.topic',0,80,'notification.method.email',1),
('notification.type.topic',0,81,'notification.method.email',1),
('notification.type.topic',0,82,'notification.method.email',1),
('notification.type.topic',0,83,'notification.method.email',1),
('notification.type.topic',0,84,'notification.method.email',1),
('notification.type.topic',0,85,'notification.method.email',1),
('notification.type.topic',0,86,'notification.method.email',1),
('notification.type.topic',0,87,'notification.method.email',1),
('notification.type.topic',0,88,'notification.method.email',1),
('notification.type.topic',0,89,'notification.method.email',1),
('notification.type.topic',0,90,'notification.method.email',1),
('notification.type.topic',0,91,'notification.method.email',1),
('notification.type.topic',0,92,'notification.method.email',1),
('notification.type.topic',0,93,'notification.method.email',1),
('notification.type.topic',0,94,'notification.method.email',1),
('notification.type.topic',0,95,'notification.method.email',1),
('notification.type.topic',0,96,'notification.method.email',1),
('notification.type.topic',0,97,'notification.method.email',1),
('notification.type.topic',0,98,'notification.method.email',1),
('notification.type.topic',0,99,'notification.method.email',1),
('notification.type.topic',0,100,'notification.method.email',1),
('notification.type.topic',0,101,'notification.method.email',1),
('notification.type.update_maintenance',0,2,'notification.method.email',1);
/*!40000 ALTER TABLE `phpbb_user_notifications` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_users`
--

DROP TABLE IF EXISTS `phpbb_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_users` (
  `user_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_type` tinyint(2) NOT NULL DEFAULT 0,
  `group_id` mediumint(8) unsigned NOT NULL DEFAULT 3,
  `user_permissions` mediumtext NOT NULL,
  `user_perm_from` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `user_ip` varchar(40) NOT NULL DEFAULT '',
  `user_regdate` int(11) unsigned NOT NULL DEFAULT 0,
  `username` varchar(255) NOT NULL DEFAULT '',
  `username_clean` varchar(255) NOT NULL DEFAULT '',
  `user_password` varchar(255) NOT NULL DEFAULT '',
  `user_passchg` int(11) unsigned NOT NULL DEFAULT 0,
  `user_email` varchar(100) NOT NULL DEFAULT '',
  `user_birthday` varchar(10) NOT NULL DEFAULT '',
  `user_lastvisit` int(11) unsigned NOT NULL DEFAULT 0,
  `user_last_active` int(11) unsigned NOT NULL DEFAULT 0,
  `user_lastmark` int(11) unsigned NOT NULL DEFAULT 0,
  `user_lastpost_time` int(11) unsigned NOT NULL DEFAULT 0,
  `user_lastpage` varchar(200) NOT NULL DEFAULT '',
  `user_last_confirm_key` varchar(10) NOT NULL DEFAULT '',
  `user_last_search` int(11) unsigned NOT NULL DEFAULT 0,
  `user_warnings` tinyint(4) NOT NULL DEFAULT 0,
  `user_last_warning` int(11) unsigned NOT NULL DEFAULT 0,
  `user_login_attempts` tinyint(4) NOT NULL DEFAULT 0,
  `user_inactive_reason` tinyint(2) NOT NULL DEFAULT 0,
  `user_inactive_time` int(11) unsigned NOT NULL DEFAULT 0,
  `user_posts` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `user_lang` varchar(30) NOT NULL DEFAULT '',
  `user_timezone` varchar(100) NOT NULL DEFAULT '',
  `user_dateformat` varchar(64) NOT NULL DEFAULT 'd M Y H:i',
  `user_style` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `user_rank` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `user_colour` varchar(6) NOT NULL DEFAULT '',
  `user_new_privmsg` int(4) NOT NULL DEFAULT 0,
  `user_unread_privmsg` int(4) NOT NULL DEFAULT 0,
  `user_last_privmsg` int(11) unsigned NOT NULL DEFAULT 0,
  `user_message_rules` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `user_full_folder` int(11) NOT NULL DEFAULT -3,
  `user_emailtime` int(11) unsigned NOT NULL DEFAULT 0,
  `user_topic_show_days` smallint(4) unsigned NOT NULL DEFAULT 0,
  `user_topic_sortby_type` varchar(1) NOT NULL DEFAULT 't',
  `user_topic_sortby_dir` varchar(1) NOT NULL DEFAULT 'd',
  `user_post_show_days` smallint(4) unsigned NOT NULL DEFAULT 0,
  `user_post_sortby_type` varchar(1) NOT NULL DEFAULT 't',
  `user_post_sortby_dir` varchar(1) NOT NULL DEFAULT 'a',
  `user_notify` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `user_notify_pm` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `user_notify_type` tinyint(4) NOT NULL DEFAULT 0,
  `user_allow_pm` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `user_allow_viewonline` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `user_allow_viewemail` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `user_allow_massemail` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `user_options` int(11) unsigned NOT NULL DEFAULT 230271,
  `user_avatar` varchar(255) NOT NULL DEFAULT '',
  `user_avatar_type` varchar(255) NOT NULL DEFAULT '',
  `user_avatar_width` smallint(4) unsigned NOT NULL DEFAULT 0,
  `user_avatar_height` smallint(4) unsigned NOT NULL DEFAULT 0,
  `user_sig` mediumtext NOT NULL,
  `user_sig_bbcode_uid` varchar(8) NOT NULL DEFAULT '',
  `user_sig_bbcode_bitfield` varchar(255) NOT NULL DEFAULT '',
  `user_jabber` varchar(255) NOT NULL DEFAULT '',
  `user_actkey` varchar(32) NOT NULL DEFAULT '',
  `user_actkey_expiration` int(11) unsigned NOT NULL DEFAULT 0,
  `reset_token` varchar(64) NOT NULL DEFAULT '',
  `reset_token_expiration` int(11) unsigned NOT NULL DEFAULT 0,
  `user_newpasswd` varchar(255) NOT NULL DEFAULT '',
  `user_form_salt` varchar(32) NOT NULL DEFAULT '',
  `user_new` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `user_reminded` tinyint(4) NOT NULL DEFAULT 0,
  `user_reminded_time` int(11) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `username_clean` (`username_clean`),
  KEY `user_birthday` (`user_birthday`),
  KEY `user_type` (`user_type`),
  KEY `user_email` (`user_email`)
) ENGINE=InnoDB AUTO_INCREMENT=102 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_users`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_users` WRITE;
/*!40000 ALTER TABLE `phpbb_users` DISABLE KEYS */;
INSERT INTO `phpbb_users` VALUES
(1,2,1,'00000000000g13ydmo000000\nhwby9w000000\nhwby9w000000\nhwby9w000000\nhwby9w000000\nhwby9w000000\nhwby9w000000\nhwby9w000000\nhwby9w000000\nhwby9w000000\nhwby9w000000\nhwby9w000000',0,'',1796218001,'Anonymous','anonymous','',0,'','',0,1797267485,0,0,'','',0,0,0,0,0,0,0,'en','','d M Y H:i',2,0,'',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,1,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','',1,0,0),
(2,3,5,'',0,'192.168.106.1',1796218001,'admin','admin','$2y$10$jY.Y5UPXyPO9berVsPByhOtbCDxMMRDFERd4vTKzTY9u0DTmtzfMa',1797253843,'admin@wp.pl','',1797253808,1797254075,0,1797123034,'ucp.php?i=ucp_profile&mode=reg_details','',0,0,0,0,0,0,0,'pl','Europe/Warsaw','l d M Y, H:i',2,1,'AA0000',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,1,1,1,1,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','bzryt6iyfet6t5fg',0,0,0),
(3,2,6,'',0,'',1796218001,'AdsBot [Google]','adsbot [google]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','im5wepplmbdoy9qz',0,0,0),
(4,2,6,'',0,'',1796218001,'Ahrefs [Bot]','ahrefs [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','tpz2989ufl169rey',0,0,0),
(5,2,6,'',0,'',1796218001,'Alexa [Bot]','alexa [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','et35kx87kkh6zxv0',0,0,0),
(6,2,6,'',0,'',1796218001,'Alta Vista [Bot]','alta vista [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','jt5diejouj5bbavs',0,0,0),
(7,2,6,'',0,'',1796218001,'Amazon [Bot]','amazon [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','wzzinhggmlnz3iyz',0,0,0),
(8,2,6,'',0,'',1796218001,'Ask Jeeves [Bot]','ask jeeves [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','inpkevwm5mzvr5u7',0,0,0),
(9,2,6,'',0,'',1796218001,'Baidu [Spider]','baidu [spider]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','4qtasucvuedpbn0u',0,0,0),
(10,2,6,'',0,'',1796218001,'Bing [Bot]','bing [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','rmfmmv3iwvy2scrf',0,0,0),
(11,2,6,'',0,'',1796218001,'DuckDuckGo [Bot]','duckduckgo [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','9xsbnhaaenimpisf',0,0,0),
(12,2,6,'',0,'',1796218001,'Exabot [Bot]','exabot [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','oyh5271qxy9hbyzx',0,0,0),
(13,2,6,'',0,'',1796218001,'FAST Enterprise [Crawler]','fast enterprise [crawler]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','c7hjh8snqgewryhx',0,0,0),
(14,2,6,'',0,'',1796218001,'FAST WebCrawler [Crawler]','fast webcrawler [crawler]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','81unbohpd83egrx1',0,0,0),
(15,2,6,'',0,'',1796218001,'Francis [Bot]','francis [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','l1doam4dpu2dq2f7',0,0,0),
(16,2,6,'',0,'',1796218001,'Gigabot [Bot]','gigabot [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','zsdqcidukexuwqo4',0,0,0),
(17,2,6,'',0,'',1796218001,'Google Adsense [Bot]','google adsense [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','f3hxpi2bh7grptmz',0,0,0),
(18,2,6,'',0,'',1796218001,'Google Desktop','google desktop','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','yyo97mmrq3oqbhe9',0,0,0),
(19,2,6,'',0,'',1796218001,'Google Feedfetcher','google feedfetcher','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','muup64k29lr5chuj',0,0,0),
(20,2,6,'',0,'',1796218001,'Google [Bot]','google [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','3yb9vgi64h5ao7ch',0,0,0),
(21,2,6,'',0,'',1796218001,'Heise IT-Markt [Crawler]','heise it-markt [crawler]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','kwie4ochhcfxem67',0,0,0),
(22,2,6,'',0,'',1796218001,'Heritrix [Crawler]','heritrix [crawler]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','qdwtp3dg8gta35pt',0,0,0),
(23,2,6,'',0,'',1796218001,'IBM Research [Bot]','ibm research [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','xmjc8mt54x61l5gw',0,0,0),
(24,2,6,'',0,'',1796218001,'ICCrawler - ICjobs','iccrawler - icjobs','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','liopd8cr359kw3qz',0,0,0),
(25,2,6,'',0,'',1796218001,'ichiro [Crawler]','ichiro [crawler]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','3y5jakm47addu7ze',0,0,0),
(26,2,6,'',0,'',1796218001,'Majestic-12 [Bot]','majestic-12 [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','e40wzbytf0ws11dw',0,0,0),
(27,2,6,'',0,'',1796218001,'Metager [Bot]','metager [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','hkey6i3jidbxvl40',0,0,0),
(28,2,6,'',0,'',1796218001,'MSN NewsBlogs','msn newsblogs','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','gv5kd01e7aza2399',0,0,0),
(29,2,6,'',0,'',1796218001,'MSN [Bot]','msn [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','cv8qiyatrlsze911',0,0,0),
(30,2,6,'',0,'',1796218001,'MSNbot Media','msnbot media','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','ccyyfd0gbgy2b9i9',0,0,0),
(31,2,6,'',0,'',1796218001,'NG-Search [Bot]','ng-search [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','u3a8ao55ji14pjet',0,0,0),
(32,2,6,'',0,'',1796218001,'Nutch [Bot]','nutch [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','rc0l0stnuvs6ba2i',0,0,0),
(33,2,6,'',0,'',1796218001,'Nutch/CVS [Bot]','nutch/cvs [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','o0gxj70fweggraeq',0,0,0),
(34,2,6,'',0,'',1796218001,'OmniExplorer [Bot]','omniexplorer [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','os1z8hvubzbt4nmv',0,0,0),
(35,2,6,'',0,'',1796218001,'Online link [Validator]','online link [validator]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','f6vvmb441x0qxxnq',0,0,0),
(36,2,6,'',0,'',1796218001,'psbot [Picsearch]','psbot [picsearch]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','4r4j150kvbmwqbt7',0,0,0),
(37,2,6,'',0,'',1796218001,'Seekport [Bot]','seekport [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','le1hjyn4d5jyws5v',0,0,0),
(38,2,6,'',0,'',1796218001,'Semrush [Bot]','semrush [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','v4uxry6bga1awake',0,0,0),
(39,2,6,'',0,'',1796218001,'Sensis [Crawler]','sensis [crawler]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','jcj4izpzbtxz7bin',0,0,0),
(40,2,6,'',0,'',1796218001,'SEO Crawler','seo crawler','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','3915cexdqtiz534i',0,0,0),
(41,2,6,'',0,'',1796218001,'Seoma [Crawler]','seoma [crawler]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','4bzi6fq31w7hgkz1',0,0,0),
(42,2,6,'',0,'',1796218001,'SEOSearch [Crawler]','seosearch [crawler]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','h9zq34sp35kz2btn',0,0,0),
(43,2,6,'',0,'',1796218001,'Snappy [Bot]','snappy [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','625zkj7do13ia8i8',0,0,0),
(44,2,6,'',0,'',1796218001,'Steeler [Crawler]','steeler [crawler]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','68m2ct76hdgdtqdy',0,0,0),
(45,2,6,'',0,'',1796218001,'Synoo [Bot]','synoo [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','nkldr0z9274aeu3a',0,0,0),
(46,2,6,'',0,'',1796218001,'Telekom [Bot]','telekom [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','rnd96cq3qd4jx9vj',0,0,0),
(47,2,6,'',0,'',1796218001,'TurnitinBot [Bot]','turnitinbot [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','73zk1m8rb5pndy7k',0,0,0),
(48,2,6,'',0,'',1796218001,'Voyager [Bot]','voyager [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','upd3vj3h1u1og55e',0,0,0),
(49,2,6,'',0,'',1796218001,'W3 [Sitesearch]','w3 [sitesearch]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','4g7f9vmy6gze860l',0,0,0),
(50,2,6,'',0,'',1796218001,'W3C [Linkcheck]','w3c [linkcheck]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','nixej3usvg7hnv2o',0,0,0),
(51,2,6,'',0,'',1796218001,'W3C [Validator]','w3c [validator]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','i5y9d1azvvn19db6',0,0,0),
(52,2,6,'',0,'',1796218001,'WiseNut [Bot]','wisenut [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','z91sqy0jkrtv7gsz',0,0,0),
(53,2,6,'',0,'',1796218001,'YaCy [Bot]','yacy [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','lti0xtswl5k8nxkw',0,0,0),
(54,2,6,'',0,'',1796218001,'Yahoo MMCrawler [Bot]','yahoo mmcrawler [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','0em96dy3e7ziwvg0',0,0,0),
(55,2,6,'',0,'',1796218001,'Yahoo Slurp [Bot]','yahoo slurp [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','cl66v22llk6jdopj',0,0,0),
(56,2,6,'',0,'',1796218001,'Yahoo [Bot]','yahoo [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','t146ezo7fk00q93q',0,0,0),
(57,2,6,'',0,'',1796218001,'YahooSeeker [Bot]','yahooseeker [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'9E8DA7',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','ptpicymi3yzdu2cx',0,0,0),
(58,2,8,'',0,'',1796218001,'OAI-SearchBot [Bot]','oai-searchbot [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'7D9EAE',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','s87nh1s04h0inljt',0,0,0),
(59,2,8,'',0,'',1796218001,'OAI-AdsBot [Bot]','oai-adsbot [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'7D9EAE',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','ebtycbbuaegesx7l',0,0,0),
(60,2,8,'',0,'',1796218001,'GPTBot [Bot]','gptbot [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'7D9EAE',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','i0s09urqq8dr80bq',0,0,0),
(61,2,8,'',0,'',1796218001,'ChatGPT-User [Bot]','chatgpt-user [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'7D9EAE',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','0tbcw88qwpmwlxrh',0,0,0),
(62,2,8,'',0,'',1796218001,'ClaudeBot [Bot]','claudebot [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'7D9EAE',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','zpohp0s785tfwsyv',0,0,0),
(63,2,8,'',0,'',1796218001,'Claude-User [Bot]','claude-user [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'7D9EAE',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','r7vttralt085qs7e',0,0,0),
(64,2,8,'',0,'',1796218001,'Claude-SearchBot [Bot]','claude-searchbot [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'7D9EAE',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','vs11jo0koal8jbtt',0,0,0),
(65,2,8,'',0,'',1796218001,'Claude-Web [Bot]','claude-web [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'7D9EAE',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','jpc2m4ghmcwm2en5',0,0,0),
(66,2,8,'',0,'',1796218001,'Google-Extended [Bot]','google-extended [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'7D9EAE',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','ore9eaw8691i7nhp',0,0,0),
(67,2,8,'',0,'',1796218001,'Google-CloudVertexBot [Bot]','google-cloudvertexbot [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'7D9EAE',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','rqyzowomrd9254az',0,0,0),
(68,2,8,'',0,'',1796218001,'FacebookBot [Bot]','facebookbot [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'7D9EAE',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','8g6qjcomln3wsjqg',0,0,0),
(69,2,8,'',0,'',1796218001,'FacebookExternalHit [Bot]','facebookexternalhit [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'7D9EAE',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','1x7e5exs9syddgzx',0,0,0),
(70,2,8,'',0,'',1796218001,'Meta-ExternalAgent [Bot]','meta-externalagent [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'7D9EAE',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','j12obj4edqh4vphe',0,0,0),
(71,2,8,'',0,'',1796218001,'Meta-ExternalAds [Bot]','meta-externalads [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'7D9EAE',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','6csdood5323a21xi',0,0,0),
(72,2,8,'',0,'',1796218001,'Meta-ExternalFetcher [Bot]','meta-externalfetcher [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'7D9EAE',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','31pedkouuo7bws4r',0,0,0),
(73,2,8,'',0,'',1796218001,'Meta-WebIndexer [Bot]','meta-webindexer [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'7D9EAE',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','ay5cx15ej4jeawja',0,0,0),
(74,2,8,'',0,'',1796218001,'PerplexityBot [Bot]','perplexitybot [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'7D9EAE',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','8dcj1ycx6275tv0c',0,0,0),
(75,2,8,'',0,'',1796218001,'Perplexity-User [Bot]','perplexity-user [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'7D9EAE',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','lrcj6rirh2ixhjsa',0,0,0),
(76,2,8,'',0,'',1796218001,'Bytespider [Bot]','bytespider [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'7D9EAE',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','icbpqcdggcffisj1',0,0,0),
(77,2,8,'',0,'',1796218001,'TikTokSpider [Bot]','tiktokspider [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'7D9EAE',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','0i2f6b62yg18mhtx',0,0,0),
(78,2,8,'',0,'',1796218001,'Applebot [Bot]','applebot [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'7D9EAE',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','s04n63ekh3ji4sp7',0,0,0),
(79,2,8,'',0,'',1796218001,'Applebot-Extended [Bot]','applebot-extended [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'7D9EAE',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','vxwgxocpvzm3gz0a',0,0,0),
(80,2,8,'',0,'',1796218001,'Cohere [Bot]','cohere [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'7D9EAE',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','xlpvmz6q5h5ngive',0,0,0),
(81,2,8,'',0,'',1796218001,'Cohere Training Crawler [Bot]','cohere training crawler [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'7D9EAE',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','4isl1dak47do69mx',0,0,0),
(82,2,8,'',0,'',1796218001,'Diffbot [Bot]','diffbot [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'7D9EAE',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','l6poaoz850typljv',0,0,0),
(83,2,8,'',0,'',1796218001,'CCBot [Bot]','ccbot [bot]','',1796218001,'','',0,0,1796218001,0,'','',0,0,0,0,0,0,0,'en','UTC','D M d, Y g:i a',1,0,'7D9EAE',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,0,1,1,0,230271,'','',0,0,'<t></t>','','','','',0,'',0,'','muqgrpqpsu8ct0ds',0,0,0),
(84,0,2,'',0,'192.168.106.1',1798904399,'heniek','heniek','$2y$10$O36JSNunkO2d6wn9MQTaC.pAXeHd64zGQyTD94m4/oCNjHlZpS59i',1798904399,'heniek@wp.pl','',1797126487,1797126487,1798904399,1775244821,'posting.php?f=5&mode=post','',0,0,0,0,0,0,2,'pl','Europe/Warsaw','l d M Y, H:i',2,0,'',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,1,1,1,1,230271,'','',0,0,'','','','','',1798990799,'',0,'','7nqd88it0dzrut1z',0,0,0),
(85,0,2,'',0,'192.168.106.1',1798905283,'jurek','jurek','$2y$10$yvMNaKL.Cpzwsf9atFd67u8HW0jpOqTE8yGTz6C/QZunNpNPwXIgy',1798905283,'jurek@wp.pl','',1797126450,1797126450,1798905283,1776109446,'','Z7VKQGLKQQ',0,0,0,0,0,0,5,'pl','Europe/Warsaw','l d M Y, H:i',2,0,'',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,1,1,1,1,230271,'','',0,0,'','','','','',1798991683,'',0,'','i95cp2pfr89f4sem',0,0,0),
(86,0,2,'',0,'192.168.106.1',1796232603,'modi','modi','$2y$10$sOziKlQnYSXYqSWsVteKaOGq7BaWiioOghltxBq/h/u8cMq0JKR8G',1796232603,'modi@wp.pl','',1796572686,1796572679,1796232603,0,'','',0,0,0,0,0,0,0,'pl','Europe/Warsaw','l d M Y, H:i',2,0,'',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,1,1,1,1,230271,'','',0,0,'','','','','',1796319003,'',0,'','se2c11lkgmaj9xzw',0,0,0),
(87,0,2,'',0,'192.168.106.1',1796232764,'ewa','ewa','$2y$10$9cZg0cJGewiEXRaICOkvxep5zKuFkv1AoE3jHaqhdJlyonA7VaE.G',1796232764,'ewa@wp.pl','',1774295008,1775245046,1796232764,1775245046,'','',0,0,0,0,0,0,2,'pl','Europe/Warsaw','l d M Y, H:i',2,0,'',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,1,1,1,1,230271,'','',0,0,'','','','','',1796319164,'',0,'','h2i0z4uqb7i2i88o',0,0,0),
(88,0,2,'',0,'192.168.106.1',1796232803,'adam','adam','$2y$10$JSsVi3rQP1vAnyoOgAWrv.rFV/UVM6SqGDR.LtRN/15Vz93QneU7O',1796232803,'adam@wp.pl','',1775244704,1775244721,1796232803,1775244704,'','',0,0,0,0,0,0,4,'pl','Europe/Warsaw','l d M Y, H:i',2,0,'',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,1,1,1,1,230271,'','',0,0,'','','','','',1796319203,'',0,'','m1cgqekc3vfsuo5c',0,0,0),
(89,0,2,'',0,'192.168.106.1',1796232834,'krzysiek','krzysiek','$2y$10$wu7yZqQTQuZjGL47g4Jrh.hxhgXKLlT0rxmZPucItLCpjozd33KiK',1796232834,'krzysiek@wp.pl','',1797126473,1797126473,1796232834,1775244764,'','',0,0,0,0,0,0,3,'pl','Europe/Warsaw','l d M Y, H:i',2,0,'',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,1,1,1,1,230271,'','',0,0,'','','','','',1796319234,'',0,'','7gevo72yj0frbw3o',0,0,0),
(90,0,2,'',0,'192.168.106.1',1796238146,'u01','u01','$2y$10$3MoJL42ddm9oCPYuiVN7ru0r2lIfz7LxR7PUnjm5dAqTuCuRJ62p.',1796238146,'user@wp.pl','',1796238146,1796238146,1796238146,0,'','',0,0,0,0,0,0,0,'pl','Europe/Warsaw','l d M Y, H:i',2,0,'',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,1,1,1,1,230271,'','',0,0,'','','','','',1796324546,'',0,'','g1483dph2xe8gvqa',0,0,0),
(91,0,2,'',0,'192.168.106.1',1796239281,'u02','u02','$2y$10$0Kti9xBxakNoI1L1EfHvaer7Ajav3oUSnLf.zbYbU/Q9bpl1KhIIS',1796239281,'user@wp.pl','',1796239281,1796239281,1796239281,0,'','',0,0,0,0,0,0,0,'pl','Europe/Warsaw','l d M Y, H:i',2,0,'',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,1,1,1,1,230271,'','',0,0,'','','','','',1796325681,'',0,'','1hbcsu5l3ljdk7fu',0,0,0),
(92,0,2,'',0,'192.168.106.1',1796239299,'u03','u03','$2y$10$yyV.Zah5Mbzy312sBLQf7.s494ofSPaJIlHS2tbvKmUz5/g6cy4cO',1796239299,'user@wp.pl','',1796239299,1796239299,1796239299,0,'','',0,0,0,0,0,0,0,'pl','Europe/Warsaw','l d M Y, H:i',2,0,'',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,1,1,1,1,230271,'','',0,0,'','','','','',1796325699,'',0,'','nya02afel2p02nq1',0,0,0),
(93,0,2,'',0,'192.168.106.1',1796239317,'u04','u04','$2y$10$X4rfqDjyGFHW4ZLGAInQNeXph1BU7x6yN3YaL01UOMGyW7zfXFWpK',1796239317,'user@wp.pl','',1796239317,1796239465,1796239317,0,'','',0,0,0,0,0,0,0,'pl','Europe/Warsaw','l d M Y, H:i',2,0,'',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,1,1,1,1,230271,'','',0,0,'','','','','',1796325717,'',0,'','034upij3di4i50ll',0,0,0),
(94,0,2,'',0,'192.168.106.1',1796241037,'u05','u05','$2y$10$0D3oLKBARUFanWNa4MUHGe.VBBKHsM1js.hYq7DVxHWBx9Q.76THu',1796241037,'user@wp.pl','',1796241037,1796241037,1796241037,0,'','',0,0,0,0,0,0,0,'pl','Europe/Warsaw','l d M Y, H:i',2,0,'',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,1,1,1,1,230271,'','',0,0,'','','','','',1796327437,'',0,'','361ncl43fndmied4',0,0,0),
(95,0,2,'',0,'192.168.106.1',1796241058,'u06','u06','$2y$10$OkNA5nuToK44.NMQrCzMrOP4e6ESJvhD4Ef5o1PI8Gnw9C5zkODZy',1796241058,'user@wp.pl','',1796241058,1796241058,1796241058,0,'','',0,0,0,0,0,0,0,'pl','Europe/Warsaw','l d M Y, H:i',2,0,'',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,1,1,1,1,230271,'','',0,0,'','','','','',1796327458,'',0,'','ihoffol4weyocx3g',0,0,0),
(96,0,2,'',0,'192.168.106.1',1796241081,'u07','u07','$2y$10$O5btggRVhmCPRdxjISJvQuvIvYreF9S0tPDAr1YIBl1Y6MdeNFXOO',1796241081,'user@wp.pl','',1796241081,1796241081,1796241081,0,'','',0,0,0,0,0,0,0,'pl','Europe/Warsaw','l d M Y, H:i',2,0,'',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,1,1,1,1,230271,'','',0,0,'','','','','',1796327481,'',0,'','idauvhorgcik2ayi',0,0,0),
(97,0,2,'',0,'192.168.106.1',1796241196,'u08','u08','$2y$10$KAebllKAhtk.Z6iu3Jcb1u3zCl.xCjZVXD9SfYvv53YnjTgVcaYCm',1796241196,'user@wp.pl','',1796241196,1796241196,1796241196,0,'','',0,0,0,0,0,0,0,'pl','Europe/Warsaw','l d M Y, H:i',2,0,'',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,1,1,1,1,230271,'','',0,0,'','','','','',1796327596,'',0,'','5lxlydpd5xmufv9s',0,0,0),
(98,0,2,'',0,'192.168.106.1',1796241217,'u09','u09','$2y$10$vIQAQ4EbQuP2un3EIs93v.sh47HBE6KdWvs6GXy7q99uYhFznXsxi',1796241217,'user@wp.pl','',1796241217,1796241217,1796241217,0,'','',0,0,0,0,0,0,0,'pl','Europe/Warsaw','l d M Y, H:i',2,0,'',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,1,1,1,1,230271,'','',0,0,'','','','','',1796327617,'',0,'','mdbhia2xsjseoys8',0,0,0),
(99,0,2,'',0,'192.168.106.1',1796241236,'u10','u10','$2y$10$rgzwonK8W5FVfJ/jbflRUuX7d8tF9f4xZmCrEUBh2d05e84KQuhiS',1796241236,'user@wp.pl','',1796241235,1796241235,1796241236,0,'','',0,0,0,0,0,0,0,'pl','Europe/Warsaw','l d M Y, H:i',2,0,'',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,1,1,1,1,230271,'','',0,0,'','','','','',1796327636,'',0,'','d868blaf1fikv4li',0,0,0),
(100,0,2,'',0,'192.168.106.1',1798969495,'aga','aga','$2y$10$9qFpy7cc.7O2HJmkcc9hgeoosvb9ohwAFDjH7fRxy345Rg5eGsqTC',1798969495,'aga@wp.pl','',1775166431,1775166428,1798969495,1774899959,'','',0,0,0,0,0,0,1,'pl','Europe/Warsaw','l d M Y, H:i',2,0,'',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,1,1,1,1,230271,'','',0,0,'','','','','',1799055895,'',0,'','y6bym7as7xncgm13',0,0,0),
(101,0,2,'',0,'192.168.106.1',1798969554,'ania','ania','$2y$10$TlAfzt.Y9SOo/0SG4Qh.3.1FG1JSYK6l6/ZWNhUFBET3kRnNHZeTW',1798969554,'ania@wp.pl','',1775169623,1775169623,1798969554,1775166536,'','',0,0,0,0,0,0,1,'pl','Europe/Warsaw','l d M Y, H:i',2,0,'',0,0,0,0,-3,0,0,'t','d',0,'t','a',0,1,0,1,1,1,1,230271,'','',0,0,'','','','','',1799055954,'',0,'','n9ynxzwjwvua3jsv',0,0,0);
/*!40000 ALTER TABLE `phpbb_users` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_warnings`
--

DROP TABLE IF EXISTS `phpbb_warnings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_warnings` (
  `warning_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `post_id` int(10) unsigned NOT NULL DEFAULT 0,
  `log_id` int(10) unsigned NOT NULL DEFAULT 0,
  `warning_time` int(11) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`warning_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_warnings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_warnings` WRITE;
/*!40000 ALTER TABLE `phpbb_warnings` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_warnings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_words`
--

DROP TABLE IF EXISTS `phpbb_words`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_words` (
  `word_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `word` varchar(255) NOT NULL DEFAULT '',
  `replacement` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`word_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_words`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_words` WRITE;
/*!40000 ALTER TABLE `phpbb_words` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_words` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `phpbb_zebra`
--

DROP TABLE IF EXISTS `phpbb_zebra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `phpbb_zebra` (
  `user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `zebra_id` int(10) unsigned NOT NULL DEFAULT 0,
  `friend` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `foe` tinyint(1) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`user_id`,`zebra_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phpbb_zebra`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `phpbb_zebra` WRITE;
/*!40000 ALTER TABLE `phpbb_zebra` DISABLE KEYS */;
/*!40000 ALTER TABLE `phpbb_zebra` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-12-14 18:04:42
