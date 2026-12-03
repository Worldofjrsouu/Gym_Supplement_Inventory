-- Database Backup: gym_supplement_inventory
-- Generated: 2026-11-28 14:05:22

SET FOREIGN_KEY_CHECKS=0;

DROP TABLE IF EXISTS `cache`;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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

INSERT INTO `gym_settings` (`id`, `gym_name`, `contact_email`, `contact_number`, `address`, `created_at`, `updated_at`) VALUES ('1', 'Gym Supplement Inventory', NULL, NULL, NULL, '2026-11-06 04:37:06', '2026-11-06 04:37:06');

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

DROP TABLE IF EXISTS `migrations`;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('1', '0001_01_01_000000_create_users_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('2', '0001_01_01_000001_create_cache_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('3', '0001_01_01_000002_create_jobs_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('4', '2026_11_02_105224_create_products_table', '2');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('5', '2026_11_02_105355_create_suppliers_table', '3');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('6', '2026_11_02_105454_create_inventory_transactions_table', '4');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('7', '2026_11_02_105554_create_sales_table', '5');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('8', '2026_11_02_105644_create_sale_details_table', '6');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('9', '2026_11_05_135925_create_password_reset_tokens_table', '7');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('10', '2026_11_06_043040_create_gym_settings_table', '8');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('11', '2026_11_08_122905_add_role_to_users_table', '9');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('12', '2026_11_09_042524_add_position_to_users_table', '10');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('13', '2026_11_21_141500_add_status_to_users_table', '11');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('14', '2026_11_23_234000_add_supplier_id_to_products_table', '12');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('15', '2026_11_23_234001_add_audit_foreign_keys_to_inventory_transactions_table', '12');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('16', '2026_11_23_234002_add_user_id_to_sales_table', '12');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('17', '2026_11_24_171500_remove_sales_and_sale_details_tables', '13');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('18', '2026_11_25_114500_drop_supplier_column_from_products_table', '14');

DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `password_reset_tokens` (`email`, `token`, `created_at`) VALUES ('jayjasper665@gmail.com', '$2y$12$GRrZvSTk2sB2OdS0VIEN7OW86MXn/pE6EU6c0Ry/KnzXUVY8A.KVy', '2026-11-05 14:06:53');

DROP TABLE IF EXISTS `products`;
CREATE TABLE `products` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `brand` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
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

INSERT INTO `products` (`id`, `product_name`, `brand`, `category`, `supplier_id`, `purchase_price`, `selling_price`, `stock_quantity`, `low_stock_threshold`, `expiration_date`, `created_at`, `updated_at`) VALUES ('1', 'Whey Protein', 'Optimum Nutrition', 'Protein', '1', '1800.00', '2500.00', '25', '5', '2027-12-31', NULL, '2026-11-24 11:16:44');
INSERT INTO `products` (`id`, `product_name`, `brand`, `category`, `supplier_id`, `purchase_price`, `selling_price`, `stock_quantity`, `low_stock_threshold`, `expiration_date`, `created_at`, `updated_at`) VALUES ('2', 'Creatine Monohydrate', 'MuscleTech', 'Creatine', '1', '800.00', '1200.00', '15', '5', '2027-10-31', NULL, '2026-11-24 11:16:44');
INSERT INTO `products` (`id`, `product_name`, `brand`, `category`, `supplier_id`, `purchase_price`, `selling_price`, `stock_quantity`, `low_stock_threshold`, `expiration_date`, `created_at`, `updated_at`) VALUES ('3', 'BCAA Powder', 'Xtend', 'Amino Acids', '1', '1000.00', '1500.00', '3', '5', '2027-08-31', NULL, '2026-11-24 11:16:44');
INSERT INTO `products` (`id`, `product_name`, `brand`, `category`, `supplier_id`, `purchase_price`, `selling_price`, `stock_quantity`, `low_stock_threshold`, `expiration_date`, `created_at`, `updated_at`) VALUES ('4', 'Mass Gainer', 'Serious Mass', 'Protein', '1', '2000.00', '2800.00', '9', '5', '2027-11-30', NULL, '2026-11-24 11:16:44');
INSERT INTO `products` (`id`, `product_name`, `brand`, `category`, `supplier_id`, `purchase_price`, `selling_price`, `stock_quantity`, `low_stock_threshold`, `expiration_date`, `created_at`, `updated_at`) VALUES ('5', 'Pre-Workout', 'C4', 'Pre-Workout', '1', '1200.00', '1800.00', '2', '5', '2027-09-30', NULL, '2026-11-24 11:16:44');
INSERT INTO `products` (`id`, `product_name`, `brand`, `category`, `supplier_id`, `purchase_price`, `selling_price`, `stock_quantity`, `low_stock_threshold`, `expiration_date`, `created_at`, `updated_at`) VALUES ('6', 'Whey Protein', 'Optimum Nutrition', 'Protein', '1', '1800.00', '2500.00', '25', '5', '2027-12-31', NULL, '2026-11-24 11:16:44');
INSERT INTO `products` (`id`, `product_name`, `brand`, `category`, `supplier_id`, `purchase_price`, `selling_price`, `stock_quantity`, `low_stock_threshold`, `expiration_date`, `created_at`, `updated_at`) VALUES ('7', 'Creatine Monohydrate', 'MuscleTech', 'Creatine', '1', '800.00', '1200.00', '14', '5', '2027-10-31', NULL, '2026-11-24 11:16:44');
INSERT INTO `products` (`id`, `product_name`, `brand`, `category`, `supplier_id`, `purchase_price`, `selling_price`, `stock_quantity`, `low_stock_threshold`, `expiration_date`, `created_at`, `updated_at`) VALUES ('8', 'BCAA Powder', 'Xtend', 'Amino Acids', '1', '1000.00', '1500.00', '2', '5', '2027-08-31', NULL, '2026-11-24 11:16:44');
INSERT INTO `products` (`id`, `product_name`, `brand`, `category`, `supplier_id`, `purchase_price`, `selling_price`, `stock_quantity`, `low_stock_threshold`, `expiration_date`, `created_at`, `updated_at`) VALUES ('9', 'Mass Gainer', 'Serious Mass', 'Protein', '1', '2000.00', '2800.00', '10', '5', '2027-11-30', NULL, '2026-11-24 11:16:44');
INSERT INTO `products` (`id`, `product_name`, `brand`, `category`, `supplier_id`, `purchase_price`, `selling_price`, `stock_quantity`, `low_stock_threshold`, `expiration_date`, `created_at`, `updated_at`) VALUES ('10', 'Pre-Workout', 'C4', 'Pre-Workout', '1', '1200.00', '1800.00', '0', '5', '2027-09-30', NULL, '2026-11-24 11:16:44');
INSERT INTO `products` (`id`, `product_name`, `brand`, `category`, `supplier_id`, `purchase_price`, `selling_price`, `stock_quantity`, `low_stock_threshold`, `expiration_date`, `created_at`, `updated_at`) VALUES ('11', 'Whey Protein', 'Optimum Nutrition', 'Protein', '1', '1800.00', '2500.00', '25', '5', '2027-12-31', NULL, '2026-11-24 11:16:44');
INSERT INTO `products` (`id`, `product_name`, `brand`, `category`, `supplier_id`, `purchase_price`, `selling_price`, `stock_quantity`, `low_stock_threshold`, `expiration_date`, `created_at`, `updated_at`) VALUES ('12', 'Creatine Monohydrate', 'MuscleTech', 'Creatine', '1', '800.00', '1200.00', '15', '5', '2027-10-31', NULL, '2026-11-24 11:16:44');
INSERT INTO `products` (`id`, `product_name`, `brand`, `category`, `supplier_id`, `purchase_price`, `selling_price`, `stock_quantity`, `low_stock_threshold`, `expiration_date`, `created_at`, `updated_at`) VALUES ('13', 'BCAA Powder', 'Xtend', 'Amino Acids', '1', '1000.00', '1500.00', '3', '5', '2027-08-31', NULL, '2026-11-24 11:16:44');
INSERT INTO `products` (`id`, `product_name`, `brand`, `category`, `supplier_id`, `purchase_price`, `selling_price`, `stock_quantity`, `low_stock_threshold`, `expiration_date`, `created_at`, `updated_at`) VALUES ('14', 'Mass Gainer', 'Serious Mass', 'Protein', '1', '2000.00', '2800.00', '10', '5', '2027-11-30', NULL, '2026-11-24 11:16:44');
INSERT INTO `products` (`id`, `product_name`, `brand`, `category`, `supplier_id`, `purchase_price`, `selling_price`, `stock_quantity`, `low_stock_threshold`, `expiration_date`, `created_at`, `updated_at`) VALUES ('15', 'Pre-Workout', 'C4', 'Pre-Workout', '1', '1200.00', '1800.00', '2', '5', '2027-09-30', NULL, '2026-11-24 11:16:44');
INSERT INTO `products` (`id`, `product_name`, `brand`, `category`, `supplier_id`, `purchase_price`, `selling_price`, `stock_quantity`, `low_stock_threshold`, `expiration_date`, `created_at`, `updated_at`) VALUES ('16', 'Whey Protein', 'Optimum Nutrition', 'Protein', '1', '1800.00', '2500.00', '25', '5', '2027-12-31', NULL, '2026-11-24 11:16:44');
INSERT INTO `products` (`id`, `product_name`, `brand`, `category`, `supplier_id`, `purchase_price`, `selling_price`, `stock_quantity`, `low_stock_threshold`, `expiration_date`, `created_at`, `updated_at`) VALUES ('17', 'Creatine Monohydrate', 'MuscleTech', 'Creatine', '1', '800.00', '1200.00', '15', '5', '2027-10-31', NULL, '2026-11-24 11:16:44');
INSERT INTO `products` (`id`, `product_name`, `brand`, `category`, `supplier_id`, `purchase_price`, `selling_price`, `stock_quantity`, `low_stock_threshold`, `expiration_date`, `created_at`, `updated_at`) VALUES ('18', 'BCAA Powder', 'Xtend', 'Amino Acids', '1', '1000.00', '1500.00', '3', '5', '2027-08-31', NULL, '2026-11-24 11:16:44');
INSERT INTO `products` (`id`, `product_name`, `brand`, `category`, `supplier_id`, `purchase_price`, `selling_price`, `stock_quantity`, `low_stock_threshold`, `expiration_date`, `created_at`, `updated_at`) VALUES ('19', 'Mass Gainer', 'Serious Mass', 'Protein', '1', '2000.00', '2800.00', '10', '5', '2027-11-30', NULL, '2026-11-24 11:16:45');
INSERT INTO `products` (`id`, `product_name`, `brand`, `category`, `supplier_id`, `purchase_price`, `selling_price`, `stock_quantity`, `low_stock_threshold`, `expiration_date`, `created_at`, `updated_at`) VALUES ('20', 'Pre-Workout', 'C4', 'Pre-Workout', '1', '1200.00', '1800.00', '2', '5', '2027-09-30', NULL, '2026-11-24 11:16:45');
INSERT INTO `products` (`id`, `product_name`, `brand`, `category`, `supplier_id`, `purchase_price`, `selling_price`, `stock_quantity`, `low_stock_threshold`, `expiration_date`, `created_at`, `updated_at`) VALUES ('21', 'Whey Protein', 'Optimum Nutrition', 'Protein', '1', '1800.00', '2500.00', '25', '5', '2027-12-31', NULL, '2026-11-24 11:16:45');
INSERT INTO `products` (`id`, `product_name`, `brand`, `category`, `supplier_id`, `purchase_price`, `selling_price`, `stock_quantity`, `low_stock_threshold`, `expiration_date`, `created_at`, `updated_at`) VALUES ('22', 'Creatine Monohydrate', 'MuscleTech', 'Creatine', '1', '800.00', '1200.00', '15', '5', '2027-10-31', NULL, '2026-11-24 11:16:45');
INSERT INTO `products` (`id`, `product_name`, `brand`, `category`, `supplier_id`, `purchase_price`, `selling_price`, `stock_quantity`, `low_stock_threshold`, `expiration_date`, `created_at`, `updated_at`) VALUES ('23', 'BCAA Powder', 'Xtend', 'Amino Acids', '1', '1000.00', '1500.00', '2', '5', '2027-08-31', NULL, '2026-11-24 11:16:45');
INSERT INTO `products` (`id`, `product_name`, `brand`, `category`, `supplier_id`, `purchase_price`, `selling_price`, `stock_quantity`, `low_stock_threshold`, `expiration_date`, `created_at`, `updated_at`) VALUES ('24', 'Mass Gainer', 'Serious Mass', 'Protein', '1', '2000.00', '2800.00', '10', '5', '2027-11-30', NULL, '2026-11-24 11:16:45');
INSERT INTO `products` (`id`, `product_name`, `brand`, `category`, `supplier_id`, `purchase_price`, `selling_price`, `stock_quantity`, `low_stock_threshold`, `expiration_date`, `created_at`, `updated_at`) VALUES ('25', 'Pre-Workout', 'C4', 'Pre-Workout', '1', '1200.00', '1800.00', '2', '5', '2027-09-30', NULL, '2026-11-24 11:16:45');
INSERT INTO `products` (`id`, `product_name`, `brand`, `category`, `supplier_id`, `purchase_price`, `selling_price`, `stock_quantity`, `low_stock_threshold`, `expiration_date`, `created_at`, `updated_at`) VALUES ('30', 'shabu', 'Optimum Nutrition', '2313', '1', '222.00', '222.00', '10', '10', '2027-10-22', '2026-11-23 16:41:11', '2026-11-23 16:41:11');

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

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES ('097qzN9HOxbygxg2Eoow1ULxdjSJB2yMjcDJyIhs', '3', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/120.0.0.0 Safari/537.36 WorkflowAuditBot/1.0', 'eyJfdG9rZW4iOiJmbkk0UGJnTHNmNzU3cjY1UXl5TlFqdExGZE1OUjZadE92VlpsSnRkIiwidXJsIjp7ImludGVuZGVkIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2ludmVudG9yeSJ9LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL3N0YWZmXC9kYXNoYm9hcmQiLCJyb3V0ZSI6InN0YWZmLmRhc2hib2FyZCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjozLCJwYXNzd29yZF9oYXNoX3dlYiI6IjBjODFkMGI3MmQzNTc1Y2ZmYzc5Nzc2MTMwZTI2YzY5ZjI4MjA1YTdiYTNkM2ZhYTU0MmQ5OWQ5MDE5MDllNjkifQ==', '1795607675');
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES ('71RMYYPJ9AyE4oaCPEraAUJGl3BGMPgucoSGZ7LK', '4', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/120.0.0.0 Safari/537.36 WorkflowAuditBot/1.0', 'eyJfdG9rZW4iOiJRSkIzemllVnNoMXlHOVM2S0VYQTJLR09zbkdlUlZpNHdpR2pGamVJIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9hZG1pblwvc3RhZmYiLCJyb3V0ZSI6ImFkbWluLnN0YWZmLmluZGV4In0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfSwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjQsInBhc3N3b3JkX2hhc2hfd2ViIjoiYWUzNjI3NjhmZTk4NTkyZTAyYmMyZGRiZTMyZGU4ODIyOTU4YjY2NzQxOWEyOTA4MWQxZGMwMjk3MjE2ZjU3MiJ9', '1795607676');
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES ('9X7803Lc4E984Yh9dBr2DrXgAAkatsx12RkOngXb', '3', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/120.0.0.0 Safari/537.36 WorkflowAuditBot/1.0', 'eyJfdG9rZW4iOiJJWUR4RWg3alBjZW1GclFIcVd3MExDOURkZndHRm44YTc2WTNHUXpMIiwidXJsIjp7ImludGVuZGVkIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2ludmVudG9yeSJ9LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL3N0YWZmXC9kYXNoYm9hcmQiLCJyb3V0ZSI6InN0YWZmLmRhc2hib2FyZCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjozLCJwYXNzd29yZF9oYXNoX3dlYiI6IjBjODFkMGI3MmQzNTc1Y2ZmYzc5Nzc2MTMwZTI2YzY5ZjI4MjA1YTdiYTNkM2ZhYTU0MmQ5OWQ5MDE5MDllNjkifQ==', '1795607072');
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES ('b0DhU1ZabpzR3cU68ELyfn1ZtEeQHDOSiyNGyVly', '4', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/120.0.0.0 Safari/537.36 AuditBrowser/1.0', 'eyJfdG9rZW4iOiJIdUl0N0hSMGZFZU01Y2J0TFFpY0lWR0JJM2ZtN1JqWmJubWJ5YUNYIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9hZG1pblwvc3RhZmYiLCJyb3V0ZSI6ImFkbWluLnN0YWZmLmluZGV4In0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfSwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjQsInBhc3N3b3JkX2hhc2hfd2ViIjoiYWUzNjI3NjhmZTk4NTkyZTAyYmMyZGRiZTMyZGU4ODIyOTU4YjY2NzQxOWEyOTA4MWQxZGMwMjk3MjE2ZjU3MiJ9', '1795606644');
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES ('tbv4gtDIybatB69BQWcisQx5MU0XAtSaRyUMisUI', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', 'eyJfdG9rZW4iOiJNRVpqbFNTZ01QbWxnRU8yd2pXM3NyZHA1RzFHODY2SklRSWZJd3FIIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJwYXNzd29yZF9oYXNoX3dlYiI6IjJkY2VkYjdmYzM3NzM4NTUzYjYxY2FkYjVmNjRkMTZhM2E3ZjAxNWEyZTA1YWM1NWUwMDE0NzI3NjQ1MWIyY2YifQ==', '1795515388');
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES ('uDpZfxJ7z5dOqc2wPy8UStd8gxgalG9KQf4VR5vp', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.147.0 Chrome/150.0.7871.250 Electron/43.8.9 Safari/537.36', 'eyJfdG9rZW4iOiJsSmNiMWtsREIxZjZpNlBZY0RJSzFGT2VYWXdCSXBTSlBlOVVuNXBJIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOiJob21lIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', '1795515109');
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES ('VAfLnN2E1CL0tjwUsIpyizTvElc4XeiqYI5R44aU', '4', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/120.0.0.0 Safari/537.36 WorkflowAuditBot/1.0', 'eyJfdG9rZW4iOiJhMFp0RUh3YnNvMlRTV0lPMFpEaktDTmdBaWlvTHpWYkhESVNNRFUxIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9hZG1pblwvc3RhZmYiLCJyb3V0ZSI6ImFkbWluLnN0YWZmLmluZGV4In0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfSwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjQsInBhc3N3b3JkX2hhc2hfd2ViIjoiYWUzNjI3NjhmZTk4NTkyZTAyYmMyZGRiZTMyZGU4ODIyOTU4YjY2NzQxOWEyOTA4MWQxZGMwMjk3MjE2ZjU3MiJ9', '1795607073');
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES ('XEVFuTg50JJ0zMuJLHpM0aafIbetgoa6bccttht6', '3', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/120.0.0.0 Safari/537.36 AuditBrowser/1.0', 'eyJfdG9rZW4iOiJsWkFkTWFrelNKVTkwR1BPQkI0VkVuaXFuc2RyMDBaTW9EUlJobkNXIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9zdGFmZlwvZGFzaGJvYXJkIiwicm91dGUiOiJzdGFmZi5kYXNoYm9hcmQifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJ1cmwiOnsiaW50ZW5kZWQiOiJodHRwOlwvXC8xMjcuMC4wLjE6ODAwMFwvc3RhZmZcL2Rhc2hib2FyZCJ9LCJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI6MywicGFzc3dvcmRfaGFzaF93ZWIiOiIwYzgxZDBiNzJkMzU3NWNmZmM3OTc3NjEzMGUyNmM2OWYyODIwNWE3YmEzZDNmYWE1NDJkOTlkOTAxOTA5ZTY5In0=', '1795606643');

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

INSERT INTO `suppliers` (`id`, `supplier_name`, `contact_person`, `phone_number`, `email`, `address`, `created_at`, `updated_at`) VALUES ('1', 'FitSupplements PH', 'John Doe', '09123456789', 'fitsupplements@example.com', 'Pagadian City', NULL, NULL);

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

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `position`, `status`, `remember_token`, `created_at`, `updated_at`) VALUES ('1', 'Jay Jasper Manogura', 'jayjasper665@gmail.com', NULL, '$2y$12$pFv0Xi6fx2La3DiR/Oeol.xqlfAtOwfdHtQtFGeeLBqIVQF5VPaqi', 'staff', NULL, 'active', NULL, '2026-11-05 13:40:23', '2026-11-05 13:40:23');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `position`, `status`, `remember_token`, `created_at`, `updated_at`) VALUES ('2', 'Christine Molina', 'christinemolina2@gmail.com', NULL, '$2y$12$5zvpYKqbQzP.oDJpQE4ZT.1CPSkZtFDlqdb1DoH/wULUBp1PnsWfK', 'staff', NULL, 'active', NULL, '2026-11-06 07:04:13', '2026-11-06 07:04:13');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `position`, `status`, `remember_token`, `created_at`, `updated_at`) VALUES ('3', 'System Admin', 'admin@gmail.com', NULL, '$2y$12$8HxNYD.Dl.K2FMniOc3BO.QOGw4GIuBoo9IhPG1zCnmoxHz7klc.i', 'admin', NULL, 'active', NULL, '2026-11-08 12:41:10', '2026-11-08 16:05:02');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `position`, `status`, `remember_token`, `created_at`, `updated_at`) VALUES ('4', 'System Staff', 'staff@gmail.com', NULL, '$2y$12$WYNoxnZ4c16N9ryIKmwjJ.KS58DPge2.JTwJRiYTmhZw7kCDBZK8G', 'staff', NULL, 'active', NULL, '2026-11-08 12:41:10', '2026-11-08 16:05:02');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `position`, `status`, `remember_token`, `created_at`, `updated_at`) VALUES ('5', 'jasper', 'jayjasper67@gmail.com', NULL, '$2y$12$5hX/KbI/ZMGdB4VqV2frZOxjetHMC2gycb6nVrBbjI2/2bkQcC2GW', 'staff', 'testing', 'inactive', NULL, '2026-11-24 10:14:34', '2026-11-24 10:16:09');

SET FOREIGN_KEY_CHECKS=1;
