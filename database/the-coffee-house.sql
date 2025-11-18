-- MySQL dump 10.13  Distrib 8.0.36, for Linux (x86_64)
--
-- Host: 139.180.213.183    Database: the-coffee-house
-- ------------------------------------------------------
-- Server version	8.0.40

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
-- Table structure for table `admins`
--

DROP TABLE IF EXISTS `admins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admins` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `avatar` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `birthday` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `gender` tinyint NOT NULL,
  `phone_number` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `level` int NOT NULL,
  `status` tinyint NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `admins_email_unique` (`email`),
  UNIQUE KEY `admins_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admins`
--

LOCK TABLES `admins` WRITE;
/*!40000 ALTER TABLE `admins` DISABLE KEYS */;
INSERT INTO `admins` VALUES (1,'157202302220191026000342g6LFGCz0rHPe8DIkAnwD4QBmgw1UFu4LQn1JAPoK.jpeg','Giám đốc','2023-01-01',1,'19001900','Ha Noi','admin123@gmail.com','$2y$10$4edleQ7FIcS8PthADtoE.uiy3SBXgEcRg0cNNLMbJKRudJkVsRMC2',NULL,1,1,'2024-10-07 14:22:00','2024-10-07 14:22:00'),(2,'157202302220191026000342g6LFGCz0rHPe8DIkAnwD4QBmgw1UFu4LQn1JAPoK.jpeg','Nhân viên kinh doanh','1997-01-08',0,'0987654321','1197 Giải Phóng','nvkinhdoanh@gmail.com','$2y$10$4edleQ7FIcS8PthADtoE.uiy3SBXgEcRg0cNNLMbJKRudJkVsRMC2',NULL,0,1,'2024-11-08 02:26:25','2024-11-08 02:26:25'),(3,'157202302220191026000342g6LFGCz0rHPe8DIkAnwD4QBmgw1UFu4LQn1JAPoK.jpeg','Nhân viên giao hàng','1997-02-04',0,'0123456789','Hà Nội','nvgiaohang@gmail.com','$2y$10$4edleQ7FIcS8PthADtoE.uiy3SBXgEcRg0cNNLMbJKRudJkVsRMC2',NULL,2,1,'2024-11-23 08:52:39','2024-11-23 08:52:39'),(4,'157202302220191026000342g6LFGCz0rHPe8DIkAnwD4QBmgw1UFu4LQn1JAPoK.jpeg','Nguyễn Thị Huệ','1997-04-15',0,'0963852741','Hà Nội','nguyenhue154@gmail.com','$2y$10$I0qnNB8CqbEqKwmwEZLDeuhE7XUzsFy41tKmIuwWLp6GV.N6Erh9a',NULL,0,1,'2024-11-24 01:13:35','2024-11-24 01:13:35'),(5,'157202302220191026000342g6LFGCz0rHPe8DIkAnwD4QBmgw1UFu4LQn1JAPoK.jpeg','Trần Thị Hằng','1994-07-01',0,'0147852369','Hà Nội','tranhang190194@gmail.com','$2y$10$Y.R.Yv.jRyWRskBXyzaiC.TXgMlj81zHFzL4I7kYcaCo3IyFewDuO',NULL,0,1,'2024-01-30 07:03:22','2024-01-30 07:03:22'),(6,'157202302220191026000342g6LFGCz0rHPe8DIkAnwD4QBmgw1UFu4LQn1JAPoK.jpeg','Nguyễn Thị Duyên','1997-04-10',0,'0159753842','Khu đô thị Đại Thanh, Thanh Trì, Hà Nội','ntduyen1004@gmail.com','$2y$10$QjX3hz0.UFQzRM2reXPYAubvSpyw6adOvAulQ9BB36jAX8pthH6Li',NULL,0,1,'2024-07-06 08:25:58','2024-06-05 17:53:42');
/*!40000 ALTER TABLE `admins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contacts`
--

DROP TABLE IF EXISTS `contacts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contacts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `phone_number` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `content` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `status` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contacts`
--

LOCK TABLES `contacts` WRITE;
/*!40000 ALTER TABLE `contacts` DISABLE KEYS */;
INSERT INTO `contacts` VALUES (1,'Lan Anh Hoàng','0383053095','sssss',0,'2024-06-08 04:29:23','2024-06-08 04:29:32'),(2,'huệ','0383053095','quá chán',1,'2024-06-08 04:54:51','2024-06-09 04:17:45'),(3,'Duy','083249293','rất tốt',0,'2024-06-09 17:44:57','2024-06-09 17:44:57'),(4,'Bảo Trâm','039292299','nhân viên ko nhiệt tình',1,'2024-06-09 17:45:25','2024-06-09 17:47:31'),(5,'Alex Sanda','0398629809','siêu siêu tốt',0,'2024-06-09 17:45:52','2024-06-09 17:45:52'),(6,'Chi','032942028','quá đắt',0,'2024-06-09 17:47:20','2024-06-09 17:47:20'),(7,'Chi','032942028','quá đắt',0,'2024-06-09 17:47:46','2024-06-09 17:47:46'),(8,'Chi','032942028','quá đắt',0,'2024-06-09 17:47:46','2024-06-09 17:47:46');
/*!40000 ALTER TABLE `contacts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `birthday` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `gender` tinyint NOT NULL,
  `phone_number` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `score_awards` double(8,2) NOT NULL DEFAULT '0.00',
  `money_payment_transactions` double(8,2) NOT NULL DEFAULT '0.00',
  `remember_token` varchar(100) COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `status` tinyint NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`,`phone_number`),
  UNIQUE KEY `customers_phone_number_unique` (`phone_number`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'Lan Anh Hoàng','1990-08-30',0,'0383053095','Thanh Xuân Hà Nội','$2y$10$DE9JwXur90qTb3F3zzFTkutCcEt.iYiNfYM6Se7vrk.Ats./CFTAW',153.00,7707.00,'J1WvYmeJH5ZVO3bFUPQKcHUoghgI0mYkEfcToA5hP76694DKitERagAyi2Oy',1,'2024-06-03 03:40:16','2024-06-08 18:34:18'),(2,'Tien Le','2005-02-11',0,'0987654321','HN','$2y$10$DJRvgQaUFgs.A/YGX0ez1uQd.U1klUhwPF5TpJI5jJu4rHIZyFqzy',6.00,325.00,'6bmI2ULUo59nv8xSqrSseIMJga0gcBQlptS8XCyFJEpEQy1gfDEC1FqfwNzY',1,'2024-06-03 03:46:19','2024-06-08 18:37:00'),(3,'Lê Hiền','2004-08-09',0,'0987543672','20 Xuân Thủy HN','$2y$10$IT.i8Osz0fZgJm.qOIRpKuvUgvjaW53GextR.GC2g3D7R/CgaJKoa',21.00,1050.00,'EV6EqtbkbXZtIdlK6NheW2MyRsFzcH0qZTFb14zFfMMoy8BOkPX8cgP5Zbrp',1,'2024-06-03 03:48:10','2024-06-03 03:55:59'),(4,'Alex Sanda','1990-08-30',0,'0398629809','HN','$2y$10$WkW6ZmAj42ze2kDkP4IgX.FeP0mHkzu4DKxodfmEYSxQFuUUWDUwK',2.00,125.00,'FgMXQmEF4Ct81OkrnsVZA9BIKLwGNZBUrOAUhN9iWcwLeKAojV5ee1qn2rAz',1,'2024-06-03 03:53:21','2024-06-08 18:35:28'),(5,'Elizabeth','1990-08-30',0,'08263483090','Ha Noi','$2y$10$ieJ4kHJW1qaIj.VBrBR/vuZG1s40bYxgplJ.tDHhtzHME/Jbjn2gq',0.00,0.00,'KpXWsi9QxXNatqqntSp5CPVeYfEZhgtSbxuRSdiyAHcf55VxlamglF0Cuugp',1,'2024-06-03 03:57:03','2024-06-03 03:57:03'),(6,'Nga','2003-08-06',0,'09387473836','HaNoi','$2y$10$bKBMbJAA8wmUy.96Osa9U.lF6JKSqrfn4X55zOlEdhEhwZor/Ixf.',30.00,1585.00,'sfUUertIyS9SCRsJZxsiDRxKBo5mM1gV75CVZ6sOs8hMG5RIhHakFvIRxVZj',1,'2024-06-03 03:59:22','2024-06-08 18:36:59'),(7,'Peter UK','1990-08-30',0,'03456789765','HCM','$2y$10$c2RtHLg6sSse2ltJ7D7qvuiR/jZpdLoqa.SouJMZHX0o.RsXMs9CW',5.00,298.00,'z414X3QSgJqPhZKx7jaFIRAMiP4IIDXAgNU8PKCjhm6tKz93OWPRmJLxPC0F',1,'2024-06-03 07:44:12','2024-06-08 18:36:56'),(8,'Bảo Hoàng','1990-08-30',1,'0373284375','Tây Hồ','$2y$10$rjQUpDM91pAPGsrk71XB5uZV.cOfYzgrLWoysqA8cNw0UPbC9FYQa',34.00,1755.00,'N0jfJxRWYP5zlwrdoMAwyvyfONCpSmComtKtQLKaNAyx6dce7eUs2AHT78Oc',1,'2024-06-03 12:07:24','2024-06-12 17:12:50'),(9,'Lê Thị Thủy','1990-08-30',0,'09345843957','Cầu Giấy, Hà Nội','$2y$10$A4isZOTHSRbV1UFkq6lPWuA8eDx7wVH.V0Za0WyCJ9NV4o9jWWube',23.00,1233.00,'UmNLisICeLWGV6ntoDbfzaFcMlcltHlymFe4fWc9yt58O9YJ4HBCbYKaFNnZ',1,'2024-06-03 12:09:29','2024-06-08 18:36:53'),(10,'Son Tung','1990-08-30',1,'0378349823','Triều Khúc, HN','$2y$10$ry3UUt0rpuYAhSJX7ohy/uBqczwtULbUQeXVy5LIFOF3yNCiEQIxy',0.00,0.00,'XBGNoCbp1aOJYc60hwngzWJyfcUSXUNM7lxCmswHcDJZHS5kqp9c3ngi28Ep',1,'2024-06-09 17:12:43','2024-06-09 17:12:43'),(11,'Hải Tú','2006-06-05',0,'038723488','Thái Bình','$2y$10$ULmX9qkVH9qCPaBtviMTKu3I8EOMA8wjuvHauml5ZBShXnpiEtcIG',0.00,0.00,'nkTbYOm2dwVLrFRUQ8bPCt25ETQoEPqhWlbPz7NPzgJ4Kj3CAN7t5wqlDoJ0',1,'2024-06-09 17:16:12','2024-06-09 17:16:12'),(12,'Min','2000-05-09',0,'0834954938','Cầu Giấy, Hà Nội','$2y$10$PMyLsVSYMqFUGpdTA0rJ9eFJ6PbIbP0SIL7koZli8ENhDuXM4SNTS',0.00,0.00,'CJyBd2TRQxrpp0siPRFmoaK8Kjnq2PiDQW7IwUXRhArimcJY2F7BTlUz8pgG',1,'2024-06-09 17:31:49','2024-06-09 17:31:49'),(13,'Thảo','1990-08-30',0,'038272638','Hà Đông','$2y$10$H2lrekAzR1Qnt6yElfz6COvtiYSrUL0Bt66jfNSX28AItT8/12Mtm',0.00,0.00,'bSwVulc1lTlkZbXFOjNfMDYsge1ECSr0P8ruPmzq6kDGHfU72r0PM3lUj6tg',1,'2024-06-09 17:36:06','2024-06-09 17:36:06'),(14,'Bảo Trâm','2002-10-30',0,'039292299','Hoàng Mai','$2y$10$gj/BUmD.awePOenUPjII8O4ylg/eheRkI7Sr1h446yTSoZ26iya3O',0.00,0.00,'sw3FVR7YoEmkk488GvLeFrjYioR9r4vAJFUfDx4vnIgaNpFU9LjWEG1nbsWU',1,'2024-06-09 17:38:27','2024-06-09 17:38:27'),(15,'Uyên','2002-02-22',0,'0389434739','Giáp Bát HN','$2y$10$n71rAotesK0jA6TciWsKH.blFGduTKXuKTeEe45SKZfHXtyRE7HZO',0.00,0.00,'foQID9vWHqNf2JLROi0WVLrPAy12oHKj8wgg8ovug2xpDbVQk1qRIowr7rT3',1,'2024-06-09 17:39:41','2024-06-09 17:39:41'),(16,'Trang','2008-01-04',0,'034893490','Hà Nội','$2y$10$8BB4bgKN9VxUnqg7RLZAROYHFyv9hyDVMdcrbb.nhlwM4wKBd6lKi',0.00,0.00,'mXy3qxSA9Z8yA2DANzQx0tpVXYYNzO7ssIjyy6bvl2bqRmlewqOiVEkam7nV',1,'2024-06-09 17:40:44','2024-06-09 17:40:44'),(17,'Chi','1999-02-05',0,'032942028','Hà Nội','$2y$10$CS2Kub1R.ue2Lmdgw1v1uuGXB1BEfYfLZiskvoP0UdZO11Y.E6biW',0.00,0.00,'VN1xWpDMbBUppuJH07VoN1gIBh24Aj1aU88TiCSsSjFxQxKEMYu3SU6uhhzp',1,'2024-06-09 17:41:56','2024-06-09 17:41:56'),(18,'Duy','1995-02-03',0,'083249293','Thái Bình','$2y$10$wHLIm.rTPRvDfaKZ0yfcne24S2xbyEnmuMfSB9cuiTkATxKDCk9GW',0.00,0.00,'MIVtWndBrzE2PtMdVTAhX8oSRs1naAckYhQhZq8DfAOIHpPYyl0P3qIFu7rh',1,'2024-06-09 17:43:03','2024-06-09 17:43:03'),(19,'Lê Hằng','2000-06-13',0,'0384834765','Triều Khúc, HN','$2y$10$jyuXX8OQYukNtpDy/FIZSu5gq/0I5AX484L0wfmAwTY0rN2HxkUtW',0.00,0.00,'BrAfzkZSpffHcWjvFAEDW2py57k6d9TfAYG2NiJN95IpbqtlEuUQnmykhxAO',1,'2024-06-12 11:10:06','2024-06-12 11:17:11');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `product_id` int unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `code` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `quantity` int NOT NULL DEFAULT '0',
  `price` double(8,2) NOT NULL,
  `price_sale` double(8,2) NOT NULL,
  `status` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (43,'ORD20250605213001AAU',27,'Espresso Nóng','espresso-nong-1749133373','SP004',1,45.00,45.00,1,'2025-06-05 21:30:01','2025-06-05 21:30:01');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `post_categories`
--

DROP TABLE IF EXISTS `post_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `post_categories` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `sort_id` tinyint NOT NULL DEFAULT '0',
  `slug` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `post_categories_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `post_categories`
--

LOCK TABLES `post_categories` WRITE;
/*!40000 ALTER TABLE `post_categories` DISABLE KEYS */;
/*!40000 ALTER TABLE `post_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `post_tags`
--

DROP TABLE IF EXISTS `post_tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `post_tags` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `post_id` int unsigned NOT NULL,
  `tag_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `post_id` (`post_id`),
  KEY `post_tags_ibfk_2` (`tag_id`),
  CONSTRAINT `post_tags_ibfk_1` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`),
  CONSTRAINT `post_tags_ibfk_2` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `post_tags`
--

LOCK TABLES `post_tags` WRITE;
/*!40000 ALTER TABLE `post_tags` DISABLE KEYS */;
/*!40000 ALTER TABLE `post_tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `posts`
--

DROP TABLE IF EXISTS `posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `posts` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `thumbnail` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `description` longtext COLLATE utf8mb3_unicode_ci,
  `content` longtext COLLATE utf8mb3_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `admin_name` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `post_category_id` int unsigned NOT NULL,
  `view_count` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `posts_slug_unique` (`slug`),
  KEY `admin_name` (`admin_name`),
  KEY `posts_ibfk_1` (`post_category_id`),
  CONSTRAINT `posts_ibfk_1` FOREIGN KEY (`post_category_id`) REFERENCES `post_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `posts_ibfk_2` FOREIGN KEY (`admin_name`) REFERENCES `admins` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=58 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `posts`
--

LOCK TABLES `posts` WRITE;
/*!40000 ALTER TABLE `posts` DISABLE KEYS */;
/*!40000 ALTER TABLE `posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_categories`
--

DROP TABLE IF EXISTS `product_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_categories` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` longtext COLLATE utf8mb3_unicode_ci NOT NULL,
  `slug` longtext COLLATE utf8mb3_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_categories`
--

LOCK TABLES `product_categories` WRITE;
/*!40000 ALTER TABLE `product_categories` DISABLE KEYS */;
INSERT INTO `product_categories` VALUES (1,'Cà phê','ca-phe','2024-05-25 09:50:50','2024-09-18 16:25:02'),(2,'Trái cây xay','trai-cay-xay','2024-06-23 02:52:17','2024-06-23 02:54:11'),(3,'Trà trái cây','tra-trai-cay','2024-06-23 02:55:02','2024-06-23 02:56:12'),(4,'Trà sữa','tra-sua','2024-06-23 02:55:59','2024-09-18 14:55:00');
/*!40000 ALTER TABLE `product_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` text COLLATE utf8mb3_unicode_ci NOT NULL,
  `slug` text COLLATE utf8mb3_unicode_ci NOT NULL,
  `code` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `product_category_id` int unsigned NOT NULL,
  `description` longtext COLLATE utf8mb3_unicode_ci,
  `image` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `price` double(8,2) NOT NULL,
  `price_sale` double(8,2) NOT NULL,
  `admin_id` int unsigned NOT NULL,
  `bought` int NOT NULL DEFAULT '0',
  `view_count` int NOT NULL DEFAULT '0',
  `status` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `admin_id` (`admin_id`),
  KEY `products_ibfk_1` (`product_category_id`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`product_category_id`) REFERENCES `product_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `products_ibfk_4` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (24,'Latte Almond','latte-almond-1749133246','SP001',1,'<p>Latte Almond l&agrave; sự kết hợp giữa Espresso đậm đ&agrave;, sữa tươi b&eacute;o ngậy, v&agrave; syrup hạnh nh&acirc;n thơm lừng, mang đến một hương vị ngọt nhẹ, b&eacute;o ngậy v&agrave; m&aacute;t lạnh. Thức uống n&agrave;y tạo n&ecirc;n sự h&ograve;a quyện tuyệt vời giữa c&agrave; ph&ecirc; v&agrave; vị hạnh nh&acirc;n đặc trưng, đem lại cảm gi&aacute;c dễ chịu v&agrave; độc đ&aacute;o.</p>','174913324620250605212046C37tHyLOso0W2plfb866fUe3Sp6J96XbeB28EZvv.webp',59.00,59.00,1,0,0,1,'2025-06-05 21:20:46','2025-06-05 21:20:46'),(25,'Caramel Macchiato Nóng','caramel-macchiato-nong-1749133309','SP002',1,'<p>Caramel Macchiato sẽ mang đến một sự ngạc nhi&ecirc;n th&uacute; vị khi vị thơm b&eacute;o của bọt sữa, sữa tươi, vị đắng thanh tho&aacute;t của c&agrave; ph&ecirc; Espresso hảo hạng v&agrave; vị ngọt đậm của sốt caramel được g&oacute;i gọn trong một t&aacute;ch c&agrave; ph&ecirc;.</p>','174913330920250605212149MvC19yZHuLYjve6WZ5PIErMpmd4j3AcbdiBmzZk8.webp',55.00,55.00,1,0,0,1,'2025-06-05 21:21:49','2025-06-05 21:21:49'),(26,'Caramel Macchiato Đá','caramel-macchiato-da-1749133339','SP003',1,'<p>Khuấy đều trước khi sử dụng Caramel Macchiato sẽ mang đến một sự ngạc nhi&ecirc;n th&uacute; vị khi vị thơm b&eacute;o của bọt sữa, sữa tươi, vị đắng thanh tho&aacute;t của c&agrave; ph&ecirc; Espresso hảo hạng v&agrave; vị ngọt đậm của sốt caramel được g&oacute;i gọn trong một t&aacute;ch c&agrave; ph&ecirc;.</p>','174913333920250605212219skeZvIXFsCbiL367uqesryU7aqaiSIyODvOvEAE7.webp',65.00,65.00,1,0,0,1,'2025-06-05 21:22:19','2025-06-05 21:22:19'),(27,'Espresso Nóng','espresso-nong-1749133373','SP004',1,'<p>Một t&aacute;ch Espresso nguy&ecirc;n bản được bắt đầu bởi những hạt Arabica chất lượng, phối trộn với tỉ lệ c&acirc;n đối hạt Robusta, cho ra vị ngọt caramel, vị chua dịu v&agrave; s&aacute;nh đặc.</p>','174913337320250605212253MKumydDfugCIklzaFmDiUUBzZRs6jc2u17NILNNx.webp',45.00,45.00,1,1,0,1,'2025-06-05 21:22:53','2025-06-05 21:22:53');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tags`
--

DROP TABLE IF EXISTS `tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tags` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tags_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tags`
--

LOCK TABLES `tags` WRITE;
/*!40000 ALTER TABLE `tags` DISABLE KEYS */;
/*!40000 ALTER TABLE `tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transactions`
--

DROP TABLE IF EXISTS `transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `customer_id` int unsigned DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `phone_number` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `customer_notes` longtext COLLATE utf8mb3_unicode_ci,
  `notes` longtext COLLATE utf8mb3_unicode_ci,
  `amount` double(8,2) NOT NULL,
  `score_awards` double(8,2) NOT NULL DEFAULT '0.00',
  `admin_id_status_shipped` int unsigned DEFAULT NULL,
  `admin_id_status_delivered` int unsigned DEFAULT NULL,
  `admin_id_status_cancel` int unsigned DEFAULT NULL,
  `status` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `order_id_unique` (`order_id`),
  KEY `customer_id` (`customer_id`),
  KEY `admin_id_status_shipped` (`admin_id_status_shipped`),
  KEY `admin_id_status_delivered` (`admin_id_status_delivered`),
  KEY `admin_id_status_cancel` (`admin_id_status_cancel`),
  CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`),
  CONSTRAINT `transactions_ibfk_3` FOREIGN KEY (`admin_id_status_shipped`) REFERENCES `admins` (`id`),
  CONSTRAINT `transactions_ibfk_4` FOREIGN KEY (`admin_id_status_delivered`) REFERENCES `admins` (`id`),
  CONSTRAINT `transactions_ibfk_5` FOREIGN KEY (`admin_id_status_cancel`) REFERENCES `admins` (`id`),
  CONSTRAINT `transactions_ibfk_6` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions`
--

LOCK TABLES `transactions` WRITE;
/*!40000 ALTER TABLE `transactions` DISABLE KEYS */;
INSERT INTO `transactions` VALUES (23,'ORD20250605213001AAU',NULL,'Kiểm thử','0987654321','Kiểm thử','Kiểm thử',NULL,45.00,0.00,1,1,NULL,2,'2025-06-05 21:30:16','2025-06-05 21:34:52');
/*!40000 ALTER TABLE `transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wishlists`
--

DROP TABLE IF EXISTS `wishlists`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wishlists` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `customer_id` int unsigned NOT NULL,
  `product_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `product_id` (`product_id`),
  KEY `wishlists_ibfk_1` (`customer_id`),
  CONSTRAINT `wishlists_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `wishlists_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wishlists`
--

LOCK TABLES `wishlists` WRITE;
/*!40000 ALTER TABLE `wishlists` DISABLE KEYS */;
/*!40000 ALTER TABLE `wishlists` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-06-05 21:50:53
