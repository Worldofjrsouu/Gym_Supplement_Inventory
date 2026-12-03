-- Gym Supplement Inventory Full MySQL Database Backup
-- Generated: 2026-11-25 11:49:51 PST
-- Database: gym_supplement_inventory

SET FOREIGN_KEY_CHECKS=0;
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";

-- --------------------------------------------------------
-- Table structure for table `cache`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `cache`;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Table structure for table `cache_locks`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Table structure for table `failed_jobs`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `failed_jobs`;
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

-- --------------------------------------------------------
-- Table structure for table `gym_settings`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `gym_settings`;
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

-- Dumping data for table `gym_settings`
-- --------------------------------------------------------

INSERT INTO `gym_settings` (`id`, `gym_name`, `contact_email`, `contact_number`, `address`, `created_at`, `updated_at`) VALUES 
(1,'Gym Supplement Inventory',NULL,NULL,NULL,'2026-11-06 04:37:06','2026-11-06 04:37:06');

-- --------------------------------------------------------
-- Table structure for table `inventory_transactions`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `inventory_transactions`;
CREATE TABLE `inventory_transactions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `supplier_id` bigint unsigned DEFAULT NULL,
  `transaction_type` enum('stock_in','stock_out') COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` int NOT NULL,
  `remarks` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `inventory_transactions_product_id_foreign` (`product_id`),
  KEY `inventory_transactions_user_id_foreign` (`user_id`),
  KEY `inventory_transactions_supplier_id_foreign` (`supplier_id`),
  CONSTRAINT `inventory_transactions_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  CONSTRAINT `inventory_transactions_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE SET NULL,
  CONSTRAINT `inventory_transactions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Table structure for table `job_batches`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `job_batches`;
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

-- --------------------------------------------------------
-- Table structure for table `jobs`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `jobs`;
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

-- --------------------------------------------------------
-- Table structure for table `migrations`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `migrations`;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `migrations`
-- --------------------------------------------------------

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES 
(1,'0001_01_01_000000_create_users_table',1),
(2,'0001_01_01_000001_create_cache_table',1),
(3,'0001_01_01_000002_create_jobs_table',1),
(4,'2026_11_02_105224_create_products_table',2),
(5,'2026_11_02_105355_create_suppliers_table',3),
(6,'2026_11_02_105454_create_inventory_transactions_table',4),
(7,'2026_11_02_105554_create_sales_table',5),
(8,'2026_11_02_105644_create_sale_details_table',6),
(9,'2026_11_05_135925_create_password_reset_tokens_table',7),
(10,'2026_11_06_043040_create_gym_settings_table',8),
(11,'2026_11_08_122905_add_role_to_users_table',9),
(12,'2026_11_09_042524_add_position_to_users_table',10),
(13,'2026_11_21_141500_add_status_to_users_table',11),
(14,'2026_11_23_234000_add_supplier_id_to_products_table',12),
(15,'2026_11_23_234001_add_audit_foreign_keys_to_inventory_transactions_table',12),
(16,'2026_11_23_234002_add_user_id_to_sales_table',12),
(17,'2026_11_24_171500_remove_sales_and_sale_details_tables',13);

-- --------------------------------------------------------
-- Table structure for table `password_reset_tokens`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `password_reset_tokens`
-- --------------------------------------------------------

INSERT INTO `password_reset_tokens` (`email`, `token`, `created_at`) VALUES 
('jayjasper665@gmail.com','$2y$12$GRrZvSTk2sB2OdS0VIEN7OW86MXn/pE6EU6c0Ry/KnzXUVY8A.KVy','2026-11-05 14:06:53');

-- --------------------------------------------------------
-- Table structure for table `products`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `products`;
CREATE TABLE `products` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `brand` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `supplier` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `supplier_id` bigint unsigned DEFAULT NULL,
  `purchase_price` decimal(10,2) NOT NULL,
  `selling_price` decimal(10,2) NOT NULL,
  `stock_quantity` int NOT NULL DEFAULT '0',
  `low_stock_threshold` int NOT NULL DEFAULT '10',
  `expiration_date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `products_supplier_id_foreign` (`supplier_id`),
  CONSTRAINT `products_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `products`
-- --------------------------------------------------------

INSERT INTO `products` (`id`, `product_name`, `brand`, `category`, `supplier`, `supplier_id`, `purchase_price`, `selling_price`, `stock_quantity`, `low_stock_threshold`, `expiration_date`, `created_at`, `updated_at`) VALUES 
(1,'Whey Protein','Optimum Nutrition','Protein','FitSupplements PH',1,1800.00,2500.00,25,5,'2027-12-31',NULL,'2026-11-24 11:16:44'),
(2,'Creatine Monohydrate','MuscleTech','Creatine','FitSupplements PH',1,800.00,1200.00,15,5,'2027-10-31',NULL,'2026-11-24 11:16:44'),
(3,'BCAA Powder','Xtend','Amino Acids','FitSupplements PH',1,1000.00,1500.00,3,5,'2027-08-31',NULL,'2026-11-24 11:16:44'),
(4,'Mass Gainer','Serious Mass','Protein','FitSupplements PH',1,2000.00,2800.00,9,5,'2027-11-30',NULL,'2026-11-24 11:16:44'),
(5,'Pre-Workout','C4','Pre-Workout','FitSupplements PH',1,1200.00,1800.00,2,5,'2027-09-30',NULL,'2026-11-24 11:16:44'),
(6,'Whey Protein','Optimum Nutrition','Protein','FitSupplements PH',1,1800.00,2500.00,25,5,'2027-12-31',NULL,'2026-11-24 11:16:44'),
(7,'Creatine Monohydrate','MuscleTech','Creatine','FitSupplements PH',1,800.00,1200.00,14,5,'2027-10-31',NULL,'2026-11-24 11:16:44'),
(8,'BCAA Powder','Xtend','Amino Acids','FitSupplements PH',1,1000.00,1500.00,2,5,'2027-08-31',NULL,'2026-11-24 11:16:44'),
(9,'Mass Gainer','Serious Mass','Protein','FitSupplements PH',1,2000.00,2800.00,10,5,'2027-11-30',NULL,'2026-11-24 11:16:44'),
(10,'Pre-Workout','C4','Pre-Workout','FitSupplements PH',1,1200.00,1800.00,'0',5,'2027-09-30',NULL,'2026-11-24 11:16:44'),
(11,'Whey Protein','Optimum Nutrition','Protein','FitSupplements PH',1,1800.00,2500.00,25,5,'2027-12-31',NULL,'2026-11-24 11:16:44'),
(12,'Creatine Monohydrate','MuscleTech','Creatine','FitSupplements PH',1,800.00,1200.00,15,5,'2027-10-31',NULL,'2026-11-24 11:16:44'),
(13,'BCAA Powder','Xtend','Amino Acids','FitSupplements PH',1,1000.00,1500.00,3,5,'2027-08-31',NULL,'2026-11-24 11:16:44'),
(14,'Mass Gainer','Serious Mass','Protein','FitSupplements PH',1,2000.00,2800.00,10,5,'2027-11-30',NULL,'2026-11-24 11:16:44'),
(15,'Pre-Workout','C4','Pre-Workout','FitSupplements PH',1,1200.00,1800.00,2,5,'2027-09-30',NULL,'2026-11-24 11:16:44'),
(16,'Whey Protein','Optimum Nutrition','Protein','FitSupplements PH',1,1800.00,2500.00,25,5,'2027-12-31',NULL,'2026-11-24 11:16:44'),
(17,'Creatine Monohydrate','MuscleTech','Creatine','FitSupplements PH',1,800.00,1200.00,15,5,'2027-10-31',NULL,'2026-11-24 11:16:44'),
(18,'BCAA Powder','Xtend','Amino Acids','FitSupplements PH',1,1000.00,1500.00,3,5,'2027-08-31',NULL,'2026-11-24 11:16:44'),
(19,'Mass Gainer','Serious Mass','Protein','FitSupplements PH',1,2000.00,2800.00,10,5,'2027-11-30',NULL,'2026-11-24 11:16:45'),
(20,'Pre-Workout','C4','Pre-Workout','FitSupplements PH',1,1200.00,1800.00,2,5,'2027-09-30',NULL,'2026-11-24 11:16:45'),
(21,'Whey Protein','Optimum Nutrition','Protein','FitSupplements PH',1,1800.00,2500.00,25,5,'2027-12-31',NULL,'2026-11-24 11:16:45'),
(22,'Creatine Monohydrate','MuscleTech','Creatine','FitSupplements PH',1,800.00,1200.00,15,5,'2027-10-31',NULL,'2026-11-24 11:16:45'),
(23,'BCAA Powder','Xtend','Amino Acids','FitSupplements PH',1,1000.00,1500.00,2,5,'2027-08-31',NULL,'2026-11-24 11:16:45'),
(24,'Mass Gainer','Serious Mass','Protein','FitSupplements PH',1,2000.00,2800.00,10,5,'2027-11-30',NULL,'2026-11-24 11:16:45'),
(25,'Pre-Workout','C4','Pre-Workout','FitSupplements PH',1,1200.00,1800.00,2,5,'2027-09-30',NULL,'2026-11-24 11:16:45'),
(30,'shabu','Optimum Nutrition',2313,'FitSupplements PH',1,222.00,222.00,10,10,'2027-10-22','2026-11-23 16:41:11','2026-11-23 16:41:11');

-- --------------------------------------------------------
-- Table structure for table `sessions`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `sessions`;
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

-- Dumping data for table `sessions`
-- --------------------------------------------------------

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES 
('tbv4gtDIybatB69BQWcisQx5MU0XAtSaRyUMisUI',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0','eyJfdG9rZW4iOiJNRVpqbFNTZ01QbWxnRU8yd2pXM3NyZHA1RzFHODY2SklRSWZJd3FIIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJwYXNzd29yZF9oYXNoX3dlYiI6IjJkY2VkYjdmYzM3NzM4NTUzYjYxY2FkYjVmNjRkMTZhM2E3ZjAxNWEyZTA1YWM1NWUwMDE0NzI3NjQ1MWIyY2YifQ==',1795515388),
('uDpZfxJ7z5dOqc2wPy8UStd8gxgalG9KQf4VR5vp',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.147.0 Chrome/150.0.7871.250 Electron/43.8.9 Safari/537.36','eyJfdG9rZW4iOiJsSmNiMWtsREIxZjZpNlBZY0RJSzFGT2VYWXdCSXBTSlBlOVVuNXBJIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOiJob21lIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=',1795515109);

-- --------------------------------------------------------
-- Table structure for table `suppliers`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `suppliers`;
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

-- Dumping data for table `suppliers`
-- --------------------------------------------------------

INSERT INTO `suppliers` (`id`, `supplier_name`, `contact_person`, `phone_number`, `email`, `address`, `created_at`, `updated_at`) VALUES 
(1,'FitSupplements PH','John Doe','09123456789','fitsupplements@example.com','Pagadian City',NULL,NULL);

-- --------------------------------------------------------
-- Table structure for table `users`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `users`;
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
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `users`
-- --------------------------------------------------------

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `position`, `status`, `remember_token`, `created_at`, `updated_at`) VALUES 
(1,'Jay Jasper Manogura','jayjasper665@gmail.com',NULL,'$2y$12$pFv0Xi6fx2La3DiR/Oeol.xqlfAtOwfdHtQtFGeeLBqIVQF5VPaqi','staff',NULL,'active',NULL,'2026-11-05 13:40:23','2026-11-05 13:40:23'),
(2,'Christine Molina','christinemolina2@gmail.com',NULL,'$2y$12$5zvpYKqbQzP.oDJpQE4ZT.1CPSkZtFDlqdb1DoH/wULUBp1PnsWfK','staff',NULL,'active',NULL,'2026-11-06 07:04:13','2026-11-06 07:04:13'),
(3,'System Admin','admin@gmail.com',NULL,'$2y$12$8HxNYD.Dl.K2FMniOc3BO.QOGw4GIuBoo9IhPG1zCnmoxHz7klc.i','admin',NULL,'active',NULL,'2026-11-08 12:41:10','2026-11-08 16:05:02'),
(4,'System Staff','staff@gmail.com',NULL,'$2y$12$WYNoxnZ4c16N9ryIKmwjJ.KS58DPge2.JTwJRiYTmhZw7kCDBZK8G','staff',NULL,'active',NULL,'2026-11-08 12:41:10','2026-11-08 16:05:02'),
(5,'jasper','jayjasper67@gmail.com',NULL,'$2y$12$5hX/KbI/ZMGdB4VqV2frZOxjetHMC2gycb6nVrBbjI2/2bkQcC2GW','staff','testing','inactive',NULL,'2026-11-24 10:14:34','2026-11-24 10:16:09');

SET FOREIGN_KEY_CHECKS=1;
