-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: gym_supplement_inventory
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gym_settings`
--

DROP TABLE IF EXISTS `gym_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gym_settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `gym_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Gym Supplement Inventory',
  `contact_email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gym_settings`
--

LOCK TABLES `gym_settings` WRITE;
/*!40000 ALTER TABLE `gym_settings` DISABLE KEYS */;
INSERT INTO `gym_settings` VALUES (1,'Gym Supplement Inventory',NULL,NULL,NULL,'2026-11-05 20:37:06','2026-11-05 20:37:06');
/*!40000 ALTER TABLE `gym_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventory_transactions`
--

DROP TABLE IF EXISTS `inventory_transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventory_transactions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint unsigned NOT NULL,
  `transaction_type` enum('stock_in','stock_out') COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` int NOT NULL,
  `remarks` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `inventory_transactions_product_id_foreign` (`product_id`),
  CONSTRAINT `inventory_transactions_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventory_transactions`
--

LOCK TABLES `inventory_transactions` WRITE;
/*!40000 ALTER TABLE `inventory_transactions` DISABLE KEYS */;
/*!40000 ALTER TABLE `inventory_transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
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
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2026_11_02_105224_create_products_table',2),(5,'2026_11_02_105355_create_suppliers_table',3),(6,'2026_11_02_105454_create_inventory_transactions_table',4),(7,'2026_11_02_105554_create_sales_table',5),(8,'2026_11_02_105644_create_sale_details_table',6),(9,'2026_11_05_135925_create_password_reset_tokens_table',7),(10,'2026_11_06_043040_create_gym_settings_table',8),(11,'2026_11_08_122905_add_role_to_users_table',9),(12,'2026_11_09_042524_add_position_to_users_table',10),(13,'2026_11_21_141500_add_status_to_users_table',11);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
INSERT INTO `password_reset_tokens` VALUES ('jayjasper665@gmail.com','$2y$12$GRrZvSTk2sB2OdS0VIEN7OW86MXn/pE6EU6c0Ry/KnzXUVY8A.KVy','2026-11-05 06:06:53');
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `brand` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `supplier` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `purchase_price` decimal(10,2) NOT NULL,
  `selling_price` decimal(10,2) NOT NULL,
  `stock_quantity` int NOT NULL DEFAULT '0',
  `low_stock_threshold` int NOT NULL DEFAULT '10',
  `expiration_date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'Whey Protein','Optimum Nutrition','Protein','FitSupplements PH',1800.00,2500.00,25,5,'2027-12-31',NULL,NULL),(2,'Creatine Monohydrate','MuscleTech','Creatine','FitSupplements PH',800.00,1200.00,15,5,'2027-10-31',NULL,NULL),(3,'BCAA Powder','Xtend','Amino Acids','FitSupplements PH',1000.00,1500.00,3,5,'2027-08-31',NULL,NULL),(4,'Mass Gainer','Serious Mass','Protein','FitSupplements PH',2000.00,2800.00,9,5,'2027-11-30',NULL,'2026-11-05 21:13:12'),(5,'Pre-Workout','C4','Pre-Workout','FitSupplements PH',1200.00,1800.00,2,5,'2027-09-30',NULL,NULL),(6,'Whey Protein','Optimum Nutrition','Protein','FitSupplements PH',1800.00,2500.00,25,5,'2027-12-31',NULL,NULL),(7,'Creatine Monohydrate','MuscleTech','Creatine','FitSupplements PH',800.00,1200.00,14,5,'2027-10-31',NULL,'2026-11-05 20:21:21'),(8,'BCAA Powder','Xtend','Amino Acids','FitSupplements PH',1000.00,1500.00,2,5,'2027-08-31',NULL,'2026-11-05 21:12:49'),(9,'Mass Gainer','Serious Mass','Protein','FitSupplements PH',2000.00,2800.00,10,5,'2027-11-30',NULL,NULL),(10,'Pre-Workout','C4','Pre-Workout','FitSupplements PH',1200.00,1800.00,0,5,'2027-09-30',NULL,'2026-11-05 22:56:51'),(11,'Whey Protein','Optimum Nutrition','Protein','FitSupplements PH',1800.00,2500.00,25,5,'2027-12-31',NULL,NULL),(12,'Creatine Monohydrate','MuscleTech','Creatine','FitSupplements PH',800.00,1200.00,15,5,'2027-10-31',NULL,NULL),(13,'BCAA Powder','Xtend','Amino Acids','FitSupplements PH',1000.00,1500.00,3,5,'2027-08-31',NULL,NULL),(14,'Mass Gainer','Serious Mass','Protein','FitSupplements PH',2000.00,2800.00,10,5,'2027-11-30',NULL,NULL),(15,'Pre-Workout','C4','Pre-Workout','FitSupplements PH',1200.00,1800.00,2,5,'2027-09-30',NULL,NULL),(16,'Whey Protein','Optimum Nutrition','Protein','FitSupplements PH',1800.00,2500.00,25,5,'2027-12-31',NULL,NULL),(17,'Creatine Monohydrate','MuscleTech','Creatine','FitSupplements PH',800.00,1200.00,15,5,'2027-10-31',NULL,NULL),(18,'BCAA Powder','Xtend','Amino Acids','FitSupplements PH',1000.00,1500.00,3,5,'2027-08-31',NULL,NULL),(19,'Mass Gainer','Serious Mass','Protein','FitSupplements PH',2000.00,2800.00,10,5,'2027-11-30',NULL,NULL),(20,'Pre-Workout','C4','Pre-Workout','FitSupplements PH',1200.00,1800.00,2,5,'2027-09-30',NULL,NULL),(21,'Whey Protein','Optimum Nutrition','Protein','FitSupplements PH',1800.00,2500.00,25,5,'2027-12-31',NULL,NULL),(22,'Creatine Monohydrate','MuscleTech','Creatine','FitSupplements PH',800.00,1200.00,15,5,'2027-10-31',NULL,NULL),(23,'BCAA Powder','Xtend','Amino Acids','FitSupplements PH',1000.00,1500.00,2,5,'2027-08-31',NULL,'2026-11-08 08:45:50'),(24,'Mass Gainer','Serious Mass','Protein','FitSupplements PH',2000.00,2800.00,10,5,'2027-11-30',NULL,NULL),(25,'Pre-Workout','C4','Pre-Workout','FitSupplements PH',1200.00,1800.00,2,5,'2027-09-30',NULL,NULL);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sale_details`
--

DROP TABLE IF EXISTS `sale_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sale_details` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `sale_id` bigint unsigned NOT NULL,
  `product_id` bigint unsigned NOT NULL,
  `quantity` int NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `sale_details_sale_id_foreign` (`sale_id`),
  KEY `sale_details_product_id_foreign` (`product_id`),
  CONSTRAINT `sale_details_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `sale_details_sale_id_foreign` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sale_details`
--

LOCK TABLES `sale_details` WRITE;
/*!40000 ALTER TABLE `sale_details` DISABLE KEYS */;
INSERT INTO `sale_details` VALUES (1,11,7,1,1200.00,1200.00,'2026-11-05 20:21:21','2026-11-05 20:21:21'),(2,12,8,1,1500.00,1500.00,'2026-11-05 21:12:49','2026-11-05 21:12:49'),(3,13,4,1,2800.00,2800.00,'2026-11-05 21:13:12','2026-11-05 21:13:12'),(4,14,10,2,1800.00,3600.00,'2026-11-05 22:56:51','2026-11-05 22:56:51'),(5,15,23,1,1500.00,1500.00,'2026-11-08 08:45:50','2026-11-08 08:45:50');
/*!40000 ALTER TABLE `sale_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales`
--

DROP TABLE IF EXISTS `sales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `customer_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `payment_method` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'cash',
  `sale_date` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales`
--

LOCK TABLES `sales` WRITE;
/*!40000 ALTER TABLE `sales` DISABLE KEYS */;
INSERT INTO `sales` VALUES (1,'Alex Santos',3500.00,'cash','2026-11-02 19:54:54','2026-11-02 11:54:54','2026-11-02 11:54:54'),(2,'Mark Reyes',2200.00,'gcash','2026-11-02 19:54:54','2026-11-02 11:54:54','2026-11-02 11:54:54'),(3,'John Cruz',1800.00,'cash','2026-11-02 19:54:54','2026-11-02 11:54:54','2026-11-02 11:54:54'),(4,'Kevin Garcia',4500.00,'gcash','2026-11-02 19:54:54','2026-11-02 11:54:54','2026-11-02 11:54:54'),(5,'Daniel Lopez',1200.00,'cash','2026-11-02 19:54:54','2026-11-02 11:54:54','2026-11-02 11:54:54'),(6,'Marcel Mapa',3500.00,'cash','2026-11-02 19:56:18','2026-11-02 11:56:18','2026-11-02 11:56:18'),(7,'Brian Saavedra',2200.00,'gcash','2026-11-02 19:56:18','2026-11-02 11:56:18','2026-11-02 11:56:18'),(8,'Darius serita',1800.00,'cash','2026-11-02 19:56:18','2026-11-02 11:56:18','2026-11-02 11:56:18'),(9,'Kevin durant',4500.00,'gcash','2026-11-02 19:56:18','2026-11-02 11:56:18','2026-11-02 11:56:18'),(10,'Justine javier',1200.00,'cash','2026-11-02 19:56:18','2026-11-02 11:56:18','2026-11-02 11:56:18'),(11,'Jay',1200.00,'cash','2026-11-06 04:21:21','2026-11-05 20:21:21','2026-11-05 20:21:21'),(12,'shesh',1500.00,'gcash','2026-11-06 05:12:49','2026-11-05 21:12:49','2026-11-05 21:12:49'),(13,'hasta',2800.00,'card','2026-11-06 05:13:12','2026-11-05 21:13:12','2026-11-05 21:13:12'),(14,'jasper',3600.00,'cash','2026-11-06 06:56:51','2026-11-05 22:56:51','2026-11-05 22:56:51'),(15,'Jay',1500.00,'gcash','2026-11-08 16:45:50','2026-11-08 08:45:50','2026-11-08 08:45:50');
/*!40000 ALTER TABLE `sales` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES ('6eyquXrQFUyPEC9tM8RvjFp17nPGGrEYnRfqyqvh',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/157.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJRTFp5dWQzSGNuWVZlWEpYYTFzVUJybkVIeW1TVFVadDF3NmRvWWNTIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9sb2dpbiIsInJvdXRlIjoibG9naW4ifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==',1795338571),('E33O3PaTzPzVUc1noAlUvTc8Exnq5tjSsOf5LLea',3,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/157.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJ0OW9peHczSU9XcW01YzVTVGd1VGFtQU5vZXllNFFDYVJtWW9QRVRYIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9kYXNoYm9hcmQiLCJyb3V0ZSI6ImRhc2hib2FyZCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjozLCJwYXNzd29yZF9oYXNoX3dlYiI6IjBjODFkMGI3MmQzNTc1Y2ZmYzc5Nzc2MTMwZTI2YzY5ZjI4MjA1YTdiYTNkM2ZhYTU0MmQ5OWQ5MDE5MDllNjkifQ==',1795341114),('GdRMqO76fqUnQ83RqrMe1zrsxN7BXijHMyts4dZV',3,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/157.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJaZnNpTFVlcTRrdFRuZ0Q2aVZPeUlmWUdic2pYV3lEb2xJdWdQajZQIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9kYXNoYm9hcmQiLCJyb3V0ZSI6ImRhc2hib2FyZCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjozLCJwYXNzd29yZF9oYXNoX3dlYiI6IjBjODFkMGI3MmQzNTc1Y2ZmYzc5Nzc2MTMwZTI2YzY5ZjI4MjA1YTdiYTNkM2ZhYTU0MmQ5OWQ5MDE5MDllNjkifQ==',1795341171),('gQFCzAowq6qAdh7SZipFkNsC3mz6I9ZV4H82zfvA',NULL,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','eyJfdG9rZW4iOiJWc3Rxd2JvVHVSbkNxeTJxeUJFdU1wQ0FVSlRUOEdwbldrN0lHbWpqIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9fQ==',1795345270),('hElCxxugu98RYJvoleYSrY8xo4PGSzfPUsvEsxVI',NULL,'127.0.0.1','node','eyJfdG9rZW4iOiJzbkdFbTJuMFV1eUN0N2NZODJPZk0zaEZnSjVsQklhNzRzeE5xTFRjIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9sb2dpbiIsInJvdXRlIjoibG9naW4ifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==',1795338737),('jhjpeBNciagJpjrgYCF63dPpe6g7F8yni37W0bg1',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/157.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJESzl0MVhkY1dWejFSd1JIZGdCNzlTRzY1Zkg3c2JOZUg3THl6dkp2IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9zdGFmZlwvc2V0dGluZ3MiLCJyb3V0ZSI6InN0YWZmLnNldHRpbmdzLmluZGV4In0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfSwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjQsInBhc3N3b3JkX2hhc2hfd2ViIjoiYWUzNjI3NjhmZTk4NTkyZTAyYmMyZGRiZTMyZGU4ODIyOTU4YjY2NzQxOWEyOTA4MWQxZGMwMjk3MjE2ZjU3MiJ9',1795338918),('LcNqdnAHtPDZEHp0ZD3er7pzWoJbZI7gtb911W3O',3,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/157.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJpN0J4dTBJUE10bVVSR0gwUDIzWUFhQmlObE5NaEw3MnV0Um12MFRnIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9kYXNoYm9hcmQiLCJyb3V0ZSI6ImRhc2hib2FyZCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjozLCJwYXNzd29yZF9oYXNoX3dlYiI6IjBjODFkMGI3MmQzNTc1Y2ZmYzc5Nzc2MTMwZTI2YzY5ZjI4MjA1YTdiYTNkM2ZhYTU0MmQ5OWQ5MDE5MDllNjkifQ==',1795341051),('puDlx9OlOYGvOUPwys8phEGQUok72yhwoy27cfKn',3,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0','eyJfdG9rZW4iOiJ4VG5uZk05c1JnSllVNGNZVWdnS0hmUnNjcU9tUTNTbkxlS3BNQVBrIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2Rhc2hib2FyZCIsInJvdXRlIjoiZGFzaGJvYXJkIn0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjozLCJwYXNzd29yZF9oYXNoX3dlYiI6IjBjODFkMGI3MmQzNTc1Y2ZmYzc5Nzc2MTMwZTI2YzY5ZjI4MjA1YTdiYTNkM2ZhYTU0MmQ5OWQ5MDE5MDllNjkifQ==',1795345426),('RyoGy5rqaYuAv7VCyJ6w1mTZO5C8LtGerfE91KQr',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.147.0 Chrome/150.0.7871.250 Electron/43.8.9 Safari/537.36','eyJfdG9rZW4iOiJpZllNaTR5OWZwdGd3blJ2RFpyQXYxZ3RQcnVzcnR2a0V6aVc3NDYxIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOiJob21lIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=',1795339093),('tnTDDWf4ZHnqda9YXtOqvAWTv1NmHkFCicBIBlUv',3,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/157.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJobGtxYWVyVUZTYnlSSmd1blo0WHJ0bUprdDRJRlhWZGFDbTlVa282IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9kYXNoYm9hcmQiLCJyb3V0ZSI6ImRhc2hib2FyZCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjozLCJwYXNzd29yZF9oYXNoX3dlYiI6IjBjODFkMGI3MmQzNTc1Y2ZmYzc5Nzc2MTMwZTI2YzY5ZjI4MjA1YTdiYTNkM2ZhYTU0MmQ5OWQ5MDE5MDllNjkifQ==',1795340853),('YIvqiaijlbgYW9yIQ5mBvBA8yXlqBmshDcTNtZRN',NULL,'127.0.0.1','node','eyJfdG9rZW4iOiJ5aE95S3NOWUxTWDVwZWpFTzQ4WDBCU3piY09wMTNTMWNycGJPSUhOIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9sb2dpbiIsInJvdXRlIjoibG9naW4ifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==',1795338569),('zT3If8QHRivNDFauD7phypUQ01LvRNBRb28S3LpT',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.147.0 Chrome/150.0.7871.250 Electron/43.8.9 Safari/537.36','eyJfdG9rZW4iOiJ2UXNIc0hFbWtUVU1TQUpNcTF3dDdzWkJlUTBYMFhtOVF4MzBzUjgxIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9sb2dpbiIsInJvdXRlIjoibG9naW4ifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==',1795347388);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `suppliers`
--

DROP TABLE IF EXISTS `suppliers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `suppliers` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `supplier_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_person` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `suppliers`
--

LOCK TABLES `suppliers` WRITE;
/*!40000 ALTER TABLE `suppliers` DISABLE KEYS */;
INSERT INTO `suppliers` VALUES (1,'FitSupplements PH','John Doe','09123456789','fitsupplements@example.com','Pagadian City',NULL,NULL);
/*!40000 ALTER TABLE `suppliers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'staff',
  `position` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Staff job position/title e.g. Inventory Manager, Stockroom Clerk',
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Jay Jasper Manogura','jayjasper665@gmail.com',NULL,'$2y$12$pFv0Xi6fx2La3DiR/Oeol.xqlfAtOwfdHtQtFGeeLBqIVQF5VPaqi','staff',NULL,'active',NULL,'2026-11-05 05:40:23','2026-11-05 05:40:23'),(2,'Christine Molina','christinemolina2@gmail.com',NULL,'$2y$12$5zvpYKqbQzP.oDJpQE4ZT.1CPSkZtFDlqdb1DoH/wULUBp1PnsWfK','staff',NULL,'active',NULL,'2026-11-05 23:04:13','2026-11-05 23:04:13'),(3,'System Admin','admin@gmail.com',NULL,'$2y$12$8HxNYD.Dl.K2FMniOc3BO.QOGw4GIuBoo9IhPG1zCnmoxHz7klc.i','admin',NULL,'active',NULL,'2026-11-08 04:41:10','2026-11-08 08:05:02'),(4,'System Staff','staff@gmail.com',NULL,'$2y$12$WYNoxnZ4c16N9ryIKmwjJ.KS58DPge2.JTwJRiYTmhZw7kCDBZK8G','staff',NULL,'active',NULL,'2026-11-08 04:41:10','2026-11-08 08:05:02');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'gym_supplement_inventory'
--

--
-- Dumping routines for database 'gym_supplement_inventory'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-24  0:14:48
