-- ============================================================================
-- HỆ THỐNG CỨU HỘ XE MÁY & Ô TÔ 24/7 - SCHEMA KHỞI TẠO TUẦN 2 (AUTH)
-- Tương thích MySQL 5.7 / 8.0 & phpMyAdmin
-- ============================================================================

CREATE DATABASE IF NOT EXISTS `cuu_ho_xe_db`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `cuu_ho_xe_db`;

SET NAMES utf8mb4;
SET TIME_ZONE = '+07:00';
SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS `rescuer_profiles`;
DROP TABLE IF EXISTS `users`;

SET FOREIGN_KEY_CHECKS = 1;

-- 1. Bảng USERS (Khách hàng, Thợ cứu hộ / Gara, Quản trị viên)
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

-- 2. Bảng RESCUER_PROFILES (Hồ sơ Thợ cứu hộ / Gara, KYC)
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
  KEY `idx_rescuer_online_status` (`approval_status`, `is_online`),
  CONSTRAINT `fk_rescuer_profiles_user`
    FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
