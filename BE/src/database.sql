-- ============================================================================
-- HỆ THỐNG CỨU HỘ XE MÁY & Ô TÔ 24/7 - SCHEMA TUẦN 3 (AUTH, VEHICLES, CATALOG)
-- Tương thích MySQL 5.7 / 8.0 & phpMyAdmin
-- ============================================================================

CREATE DATABASE IF NOT EXISTS `cuu_ho_xe_db`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `cuu_ho_xe_db`;

SET NAMES utf8mb4;
SET TIME_ZONE = '+07:00';
SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS `service_pricings`;
DROP TABLE IF EXISTS `incident_categories`;
DROP TABLE IF EXISTS `rescuer_profiles`;
DROP TABLE IF EXISTS `user_vehicles`;
DROP TABLE IF EXISTS `vehicle_types`;
DROP TABLE IF EXISTS `users`;

SET FOREIGN_KEY_CHECKS = 1;

-- 1. Bảng USERS
CREATE TABLE `users` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `full_name` VARCHAR(120) NOT NULL,
  `phone` VARCHAR(20) NOT NULL,
  `email` VARCHAR(150) NULL,
  `password_hash` VARCHAR(255) NOT NULL,
  `role` ENUM('CUSTOMER', 'RESCUER', 'ADMIN') NOT NULL DEFAULT 'CUSTOMER',
  `avatar_url` VARCHAR(500) NULL,
  `fcm_token` VARCHAR(500) NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `last_login_at` DATETIME NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_users_phone` (`phone`),
  UNIQUE KEY `uq_users_email` (`email`),
  KEY `idx_users_role_active` (`role`, `is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 2. Bảng VEHICLE_TYPES
CREATE TABLE `vehicle_types` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `code` VARCHAR(50) NOT NULL,
  `name` VARCHAR(100) NOT NULL,
  `description` VARCHAR(255) NULL,
  `icon_url` VARCHAR(500) NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_vehicle_types_code` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 3. Bảng USER_VEHICLES
CREATE TABLE `user_vehicles` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` BIGINT UNSIGNED NOT NULL,
  `vehicle_type_id` BIGINT UNSIGNED NOT NULL,
  `license_plate` VARCHAR(30) NOT NULL,
  `brand` VARCHAR(80) NOT NULL,
  `model` VARCHAR(100) NOT NULL,
  `color` VARCHAR(50) NULL,
  `manufacture_year` SMALLINT UNSIGNED NULL,
  `is_default` TINYINT(1) NOT NULL DEFAULT 0,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_user_vehicles_user` (`user_id`),
  CONSTRAINT `fk_user_vehicles_user`
    FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_user_vehicles_type`
    FOREIGN KEY (`vehicle_type_id`) REFERENCES `vehicle_types` (`id`)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 4. Bảng RESCUER_PROFILES
CREATE TABLE `rescuer_profiles` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` BIGINT UNSIGNED NOT NULL,
  `garage_name` VARCHAR(150) NOT NULL,
  `address` VARCHAR(255) NOT NULL,
  `supported_vehicle_types` VARCHAR(255) NOT NULL DEFAULT 'MOTORCYCLE,CAR',
  `identity_card_number` VARCHAR(30) NOT NULL,
  `identity_card_image` VARCHAR(500) NULL,
  `business_license_number` VARCHAR(50) NULL,
  `business_license_image` VARCHAR(500) NULL,
  `driver_license_number` VARCHAR(50) NULL,
  `driver_license_image` VARCHAR(500) NULL,
  `approval_status` ENUM('PENDING', 'APPROVED', 'REJECTED') NOT NULL DEFAULT 'PENDING',
  `rejection_reason` VARCHAR(255) NULL,
  `is_online` TINYINT(1) NOT NULL DEFAULT 0,
  `current_lat` DECIMAL(10,7) NULL,
  `current_lng` DECIMAL(10,7) NULL,
  `service_radius_km` DECIMAL(5,2) NOT NULL DEFAULT 15.00,
  `commission_rate` DECIMAL(5,2) NOT NULL DEFAULT 15.00,
  `rating_avg` DECIMAL(3,2) NOT NULL DEFAULT 5.00,
  `total_completed_jobs` INT UNSIGNED NOT NULL DEFAULT 0,
  `approved_by` BIGINT UNSIGNED NULL,
  `approved_at` DATETIME NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_rescuer_profiles_user` (`user_id`),
  CONSTRAINT `fk_rescuer_profiles_user`
    FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 5. Bảng INCIDENT_CATEGORIES
CREATE TABLE `incident_categories` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `code` VARCHAR(50) NOT NULL,
  `name` VARCHAR(120) NOT NULL,
  `description` VARCHAR(255) NULL,
  `icon_url` VARCHAR(500) NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_incident_categories_code` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 6. Bảng SERVICE_PRICINGS
CREATE TABLE `service_pricings` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `vehicle_type_id` BIGINT UNSIGNED NOT NULL,
  `incident_category_id` BIGINT UNSIGNED NOT NULL,
  `base_price` DECIMAL(12,2) NOT NULL DEFAULT 0.00,
  `price_per_km` DECIMAL(12,2) NOT NULL DEFAULT 0.00,
  `night_surcharge` DECIMAL(12,2) NOT NULL DEFAULT 0.00,
  `estimated_duration_min` INT UNSIGNED NOT NULL DEFAULT 30,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_pricing_vehicle_incident` (`vehicle_type_id`, `incident_category_id`),
  CONSTRAINT `fk_pricing_vehicle_type`
    FOREIGN KEY (`vehicle_type_id`) REFERENCES `vehicle_types` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_pricing_incident_cat`
    FOREIGN KEY (`incident_category_id`) REFERENCES `incident_categories` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Seed danh mục cơ bản
INSERT INTO `vehicle_types` (`code`, `name`, `description`) VALUES
('MOTORCYCLE', 'Xe máy / Mô tô', 'Xe tay ga, xe số, xe côn tay'),
('CAR_4_7', 'Ô tô 4 - 7 chỗ', 'Xe du lịch 4 chỗ, 5 chỗ, 7 chỗ'),
('TRUCK_LIGHT', 'Xe bán tải / Tải nhẹ', 'Xe bán tải và xe tải dưới 2.5 tấn');

INSERT INTO `incident_categories` (`code`, `name`, `description`) VALUES
('FLAT_TIRE', 'Vá vỏ / Thay lốp', 'Thủng lốp, bể bánh giữa đường'),
('BATTERY', 'Kích bình ắc quy', 'Hết bình, không đề nổ được máy'),
('OUT_OF_FUEL', 'Tiếp xăng khẩn cấp', 'Hết nhiên liệu giữa đường'),
('ENGINE_STOP', 'Chết máy giữa đường', 'Xe ngập nước hoặc lỗi động cơ'),
('TOWING', 'Xe cẩu / Kéo xe', 'Cần cứu hộ kéo về Gara'),
('KEY_LOCK', 'Mở khóa / Mất chìa', 'Hỏng ổ khóa, mất smartkey');
