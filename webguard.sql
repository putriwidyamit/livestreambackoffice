/*
 Navicat Premium Dump SQL

 Source Server         : mysql_local
 Source Server Type    : MySQL
 Source Server Version : 80030 (8.0.30)
 Source Host           : localhost:3306
 Source Schema         : webguard

 Target Server Type    : MySQL
 Target Server Version : 80030 (8.0.30)
 File Encoding         : 65001

 Date: 22/08/2025 17:49:43
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for wg_activity
-- ----------------------------
DROP TABLE IF EXISTS `wg_activity`;
CREATE TABLE `wg_activity`  (
  `id_activity` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `level` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `event` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `os` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `browser` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `detail` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_activity`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 46 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wg_activity
-- ----------------------------
INSERT INTO `wg_activity` VALUES (1, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '::1', 'Windows 10', 'Chrome 138.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-29 06:02:59', '2025-07-29 06:02:59');
INSERT INTO `wg_activity` VALUES (2, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '::1', 'Windows 10', 'Chrome 138.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-30 00:11:50', '2025-07-30 00:11:50');
INSERT INTO `wg_activity` VALUES (3, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '::1', 'Windows 10', 'Chrome 138.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-30 01:18:23', '2025-07-30 01:18:23');
INSERT INTO `wg_activity` VALUES (4, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '::1', 'Windows 10', 'Chrome 138.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-30 01:27:35', '2025-07-30 01:27:35');
INSERT INTO `wg_activity` VALUES (5, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '::1', 'Windows 10', 'Chrome 138.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-30 01:37:31', '2025-07-30 01:37:31');
INSERT INTO `wg_activity` VALUES (6, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '::1', 'Windows 10', 'Chrome 138.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-30 01:45:23', '2025-07-30 01:45:23');
INSERT INTO `wg_activity` VALUES (7, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '::1', 'Windows 10', 'Chrome 138.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-30 01:46:49', '2025-07-30 01:46:49');
INSERT INTO `wg_activity` VALUES (8, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '::1', 'Windows 10', 'Chrome 138.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-30 01:47:10', '2025-07-30 01:47:10');
INSERT INTO `wg_activity` VALUES (9, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '::1', 'Windows 10', 'Chrome 138.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-30 01:47:26', '2025-07-30 01:47:26');
INSERT INTO `wg_activity` VALUES (10, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 138.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-30 01:58:34', '2025-07-30 01:58:34');
INSERT INTO `wg_activity` VALUES (11, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 138.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-30 03:39:02', '2025-07-30 03:39:02');
INSERT INTO `wg_activity` VALUES (12, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 138.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-30 03:43:58', '2025-07-30 03:43:58');
INSERT INTO `wg_activity` VALUES (13, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 138.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-30 03:50:01', '2025-07-30 03:50:01');
INSERT INTO `wg_activity` VALUES (14, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 138.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-30 03:50:10', '2025-07-30 03:50:10');
INSERT INTO `wg_activity` VALUES (15, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 138.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-30 04:21:22', '2025-07-30 04:21:22');
INSERT INTO `wg_activity` VALUES (16, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 138.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-30 05:42:58', '2025-07-30 05:42:58');
INSERT INTO `wg_activity` VALUES (17, '2701e9267c83821dc11367261cf2f114', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 138.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-30 05:45:28', '2025-07-30 05:45:28');
INSERT INTO `wg_activity` VALUES (18, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 138.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-30 05:45:46', '2025-07-30 05:45:46');
INSERT INTO `wg_activity` VALUES (19, '2701e9267c83821dc11367261cf2f114', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 138.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-30 05:47:39', '2025-07-30 05:47:39');
INSERT INTO `wg_activity` VALUES (20, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 138.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-30 05:48:00', '2025-07-30 05:48:00');
INSERT INTO `wg_activity` VALUES (22, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 138.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-30 05:49:16', '2025-07-30 05:49:16');
INSERT INTO `wg_activity` VALUES (23, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '::1', 'Windows 10', 'Chrome 138.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-30 05:52:57', '2025-07-30 05:52:57');
INSERT INTO `wg_activity` VALUES (24, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 138.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-30 05:54:57', '2025-07-30 05:54:57');
INSERT INTO `wg_activity` VALUES (26, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 138.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-30 05:55:42', '2025-07-30 05:55:42');
INSERT INTO `wg_activity` VALUES (27, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 138.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-30 06:04:24', '2025-07-30 06:04:24');
INSERT INTO `wg_activity` VALUES (28, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '::1', 'Windows 10', 'Chrome 138.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-31 04:14:50', '2025-07-31 04:14:50');
INSERT INTO `wg_activity` VALUES (29, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 138.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-31 23:52:06', '2025-07-31 23:52:06');
INSERT INTO `wg_activity` VALUES (30, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 138.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-08-04 04:57:06', '2025-08-04 04:57:06');
INSERT INTO `wg_activity` VALUES (31, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 138.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-08-11 00:00:39', '2025-08-11 00:00:39');
INSERT INTO `wg_activity` VALUES (32, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 139.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', '2025-08-20 02:15:32', '2025-08-20 02:15:32');
INSERT INTO `wg_activity` VALUES (33, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 139.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', '2025-08-21 01:42:09', '2025-08-21 01:42:09');
INSERT INTO `wg_activity` VALUES (34, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 139.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', '2025-08-21 03:45:44', '2025-08-21 03:45:44');
INSERT INTO `wg_activity` VALUES (36, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 139.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', '2025-08-21 04:33:37', '2025-08-21 04:33:37');
INSERT INTO `wg_activity` VALUES (37, '2701e9267c83821dc11367261cf2f114', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 139.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', '2025-08-21 04:34:19', '2025-08-21 04:34:19');
INSERT INTO `wg_activity` VALUES (38, '2701e9267c83821dc11367261cf2f114', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 139.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', '2025-08-21 04:38:28', '2025-08-21 04:38:28');
INSERT INTO `wg_activity` VALUES (39, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 139.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', '2025-08-21 04:50:19', '2025-08-21 04:50:19');
INSERT INTO `wg_activity` VALUES (40, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 139.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', '2025-08-21 04:52:19', '2025-08-21 04:52:19');
INSERT INTO `wg_activity` VALUES (41, '2701e9267c83821dc11367261cf2f114', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 139.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', '2025-08-21 05:25:48', '2025-08-21 05:25:48');
INSERT INTO `wg_activity` VALUES (42, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 139.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', '2025-08-21 05:26:13', '2025-08-21 05:26:13');
INSERT INTO `wg_activity` VALUES (43, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 139.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', '2025-08-21 09:03:57', '2025-08-21 09:03:57');
INSERT INTO `wg_activity` VALUES (44, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 139.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', '2025-08-22 03:31:52', '2025-08-22 03:31:52');
INSERT INTO `wg_activity` VALUES (45, '7e89b4eb08688f1629c81175afe16848', 'information', 'login-authenticate', '127.0.0.1', 'Windows 10', 'Chrome 139.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', '2025-08-22 07:31:39', '2025-08-22 07:31:39');

-- ----------------------------
-- Table structure for wg_backup
-- ----------------------------
DROP TABLE IF EXISTS `wg_backup`;
CREATE TABLE `wg_backup`  (
  `id_backup` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `error` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_backup`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wg_backup
-- ----------------------------

-- ----------------------------
-- Table structure for wg_blocked_ip
-- ----------------------------
DROP TABLE IF EXISTS `wg_blocked_ip`;
CREATE TABLE `wg_blocked_ip`  (
  `id_blocked` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `reason` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_blocked`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wg_blocked_ip
-- ----------------------------

-- ----------------------------
-- Table structure for wg_confirmation_token
-- ----------------------------
DROP TABLE IF EXISTS `wg_confirmation_token`;
CREATE TABLE `wg_confirmation_token`  (
  `id_confirmation` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `token` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `confirmed` tinyint(1) NOT NULL DEFAULT 0,
  `type` enum('email','sms') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'email',
  `created_at` timestamp NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_confirmation`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wg_confirmation_token
-- ----------------------------

-- ----------------------------
-- Table structure for wg_countries
-- ----------------------------
DROP TABLE IF EXISTS `wg_countries`;
CREATE TABLE `wg_countries`  (
  `id_country` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `phone` int NOT NULL,
  `code` char(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `name` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `symbol` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `capital` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `currency` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `continent` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `continent_code` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `alpha_3` char(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `data_lang` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id_country`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 757 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wg_countries
-- ----------------------------
INSERT INTO `wg_countries` VALUES (1, 93, 'AF', 'Afeganistão', '؋', 'Kabul', 'AFN', 'Asia', 'AS', 'AFG', 'pt');
INSERT INTO `wg_countries` VALUES (2, 358, 'AX', 'Ilhas Aland', '€', 'Mariehamn', 'EUR', 'Europe', 'EU', 'ALA', 'pt');
INSERT INTO `wg_countries` VALUES (3, 355, 'AL', 'Albânia', 'Lek', 'Tirana', 'ALL', 'Europe', 'EU', 'ALB', 'pt');
INSERT INTO `wg_countries` VALUES (4, 213, 'DZ', 'Argélia', 'دج', 'Algiers', 'DZD', 'Africa', 'AF', 'DZA', 'pt');
INSERT INTO `wg_countries` VALUES (5, 1684, 'AS', 'Samoa Americana', '$', 'Pago Pago', 'USD', 'Oceania', 'OC', 'ASM', 'pt');
INSERT INTO `wg_countries` VALUES (6, 376, 'AD', 'Andorra', '€', 'Andorra la Vella', 'EUR', 'Europe', 'EU', 'AND', 'pt');
INSERT INTO `wg_countries` VALUES (7, 244, 'AO', 'Angola', 'Kz', 'Luanda', 'AOA', 'Africa', 'AF', 'AGO', 'pt');
INSERT INTO `wg_countries` VALUES (8, 1264, 'AI', 'Anguilla', '$', 'The Valley', 'XCD', 'North America', 'NA', 'AIA', 'pt');
INSERT INTO `wg_countries` VALUES (9, 672, 'AQ', 'Antártica', '$', 'Antarctica', 'AAD', 'Antarctica', 'AN', 'ATA', 'pt');
INSERT INTO `wg_countries` VALUES (10, 1268, 'AG', 'Antigua e Barbuda', '$', 'St. John\'s', 'XCD', 'North America', 'NA', 'ATG', 'pt');
INSERT INTO `wg_countries` VALUES (11, 54, 'AR', 'Argentina', '$', 'Buenos Aires', 'ARS', 'South America', 'SA', 'ARG', 'pt');
INSERT INTO `wg_countries` VALUES (12, 374, 'AM', 'Armênia', '֏', 'Yerevan', 'AMD', 'Asia', 'AS', 'ARM', 'pt');
INSERT INTO `wg_countries` VALUES (13, 297, 'AW', 'Aruba', 'ƒ', 'Oranjestad', 'AWG', 'North America', 'NA', 'ABW', 'pt');
INSERT INTO `wg_countries` VALUES (14, 61, 'AU', 'Austrália', '$', 'Canberra', 'AUD', 'Oceania', 'OC', 'AUS', 'pt');
INSERT INTO `wg_countries` VALUES (15, 43, 'AT', 'Áustria', '€', 'Vienna', 'EUR', 'Europe', 'EU', 'AUT', 'pt');
INSERT INTO `wg_countries` VALUES (16, 994, 'AZ', 'Azerbaijão', 'm', 'Baku', 'AZN', 'Asia', 'AS', 'AZE', 'pt');
INSERT INTO `wg_countries` VALUES (17, 1242, 'BS', 'Bahamas', 'B$', 'Nassau', 'BSD', 'North America', 'NA', 'BHS', 'pt');
INSERT INTO `wg_countries` VALUES (18, 973, 'BH', 'Bahrain', '.د.ب', 'Manama', 'BHD', 'Asia', 'AS', 'BHR', 'pt');
INSERT INTO `wg_countries` VALUES (19, 880, 'BD', 'Bangladesh', '৳', 'Dhaka', 'BDT', 'Asia', 'AS', 'BGD', 'pt');
INSERT INTO `wg_countries` VALUES (20, 1246, 'BB', 'Barbados', 'Bds$', 'Bridgetown', 'BBD', 'North America', 'NA', 'BRB', 'pt');
INSERT INTO `wg_countries` VALUES (21, 375, 'BY', 'Bielo-Rússia', 'Br', 'Minsk', 'BYN', 'Europe', 'EU', 'BLR', 'pt');
INSERT INTO `wg_countries` VALUES (22, 32, 'BE', 'Bélgica', '€', 'Brussels', 'EUR', 'Europe', 'EU', 'BEL', 'pt');
INSERT INTO `wg_countries` VALUES (23, 501, 'BZ', 'Belize', '$', 'Belmopan', 'BZD', 'North America', 'NA', 'BLZ', 'pt');
INSERT INTO `wg_countries` VALUES (24, 229, 'BJ', 'Benin', 'CFA', 'Porto-Novo', 'XOF', 'Africa', 'AF', 'BEN', 'pt');
INSERT INTO `wg_countries` VALUES (25, 1441, 'BM', 'Bermudas', '$', 'Hamilton', 'BMD', 'North America', 'NA', 'BMU', 'pt');
INSERT INTO `wg_countries` VALUES (26, 975, 'BT', 'Butão', 'Nu.', 'Thimphu', 'BTN', 'Asia', 'AS', 'BTN', 'pt');
INSERT INTO `wg_countries` VALUES (27, 591, 'BO', 'Bolívia', 'Bs.', 'Sucre', 'BOB', 'South America', 'SA', 'BOL', 'pt');
INSERT INTO `wg_countries` VALUES (28, 599, 'BQ', 'Bonaire, Sint Eustatius e Saba', '$', 'Kralendijk', 'USD', 'North America', 'NA', 'BES', 'pt');
INSERT INTO `wg_countries` VALUES (29, 387, 'BA', 'Bósnia e Herzegovina', 'KM', 'Sarajevo', 'BAM', 'Europe', 'EU', 'BIH', 'pt');
INSERT INTO `wg_countries` VALUES (30, 267, 'BW', 'Botswana', 'P', 'Gaborone', 'BWP', 'Africa', 'AF', 'BWA', 'pt');
INSERT INTO `wg_countries` VALUES (31, 55, 'BV', 'Ilha Bouvet', 'kr', '', 'NOK', 'Antarctica', 'AN', 'BVT', 'pt');
INSERT INTO `wg_countries` VALUES (32, 55, 'BR', 'Brasil', 'R$', 'Brasilia', 'BRL', 'South America', 'SA', 'BRA', 'pt');
INSERT INTO `wg_countries` VALUES (33, 246, 'IO', 'Território Britânico do Oceano Índico', '$', 'Diego Garcia', 'USD', 'Asia', 'AS', 'IOT', 'pt');
INSERT INTO `wg_countries` VALUES (34, 673, 'BN', 'Brunei Darussalam', 'B$', 'Bandar Seri Begawan', 'BND', 'Asia', 'AS', 'BRN', 'pt');
INSERT INTO `wg_countries` VALUES (35, 359, 'BG', 'Bulgária', 'Лв.', 'Sofia', 'BGN', 'Europe', 'EU', 'BGR', 'pt');
INSERT INTO `wg_countries` VALUES (36, 226, 'BF', 'Burkina Faso', 'CFA', 'Ouagadougou', 'XOF', 'Africa', 'AF', 'BFA', 'pt');
INSERT INTO `wg_countries` VALUES (37, 257, 'BI', 'Burundi', 'FBu', 'Bujumbura', 'BIF', 'Africa', 'AF', 'BDI', 'pt');
INSERT INTO `wg_countries` VALUES (38, 855, 'KH', 'Camboja', 'KHR', 'Phnom Penh', 'KHR', 'Asia', 'AS', 'KHM', 'pt');
INSERT INTO `wg_countries` VALUES (39, 237, 'CM', 'Camarões', 'FCFA', 'Yaounde', 'XAF', 'Africa', 'AF', 'CMR', 'pt');
INSERT INTO `wg_countries` VALUES (40, 1, 'CA', 'Canadá', '$', 'Ottawa', 'CAD', 'North America', 'NA', 'CAN', 'pt');
INSERT INTO `wg_countries` VALUES (41, 238, 'CV', 'cabo Verde', '$', 'Praia', 'CVE', 'Africa', 'AF', 'CPV', 'pt');
INSERT INTO `wg_countries` VALUES (42, 1345, 'KY', 'Ilhas Cayman', '$', 'George Town', 'KYD', 'North America', 'NA', 'CYM', 'pt');
INSERT INTO `wg_countries` VALUES (43, 236, 'CF', 'República Centro-Africana', 'FCFA', 'Bangui', 'XAF', 'Africa', 'AF', 'CAF', 'pt');
INSERT INTO `wg_countries` VALUES (44, 235, 'TD', 'Chade', 'FCFA', 'N\'Djamena', 'XAF', 'Africa', 'AF', 'TCD', 'pt');
INSERT INTO `wg_countries` VALUES (45, 56, 'CL', 'Chile', '$', 'Santiago', 'CLP', 'South America', 'SA', 'CHL', 'pt');
INSERT INTO `wg_countries` VALUES (46, 86, 'CN', 'China', '¥', 'Beijing', 'CNY', 'Asia', 'AS', 'CHN', 'pt');
INSERT INTO `wg_countries` VALUES (47, 61, 'CX', 'Ilha do Natal', '$', 'Flying Fish Cove', 'AUD', 'Asia', 'AS', 'CXR', 'pt');
INSERT INTO `wg_countries` VALUES (48, 672, 'CC', 'Ilhas Cocos (Keeling)', '$', 'West Island', 'AUD', 'Asia', 'AS', 'CCK', 'pt');
INSERT INTO `wg_countries` VALUES (49, 57, 'CO', 'Colômbia', '$', 'Bogota', 'COP', 'South America', 'SA', 'COL', 'pt');
INSERT INTO `wg_countries` VALUES (50, 269, 'KM', 'Comores', 'CF', 'Moroni', 'KMF', 'Africa', 'AF', 'COM', 'pt');
INSERT INTO `wg_countries` VALUES (51, 242, 'CG', 'Congo', 'FC', 'Brazzaville', 'XAF', 'Africa', 'AF', 'COG', 'pt');
INSERT INTO `wg_countries` VALUES (52, 242, 'CD', 'Congo, República Democrática do Congo', 'FC', 'Kinshasa', 'CDF', 'Africa', 'AF', 'COD', 'pt');
INSERT INTO `wg_countries` VALUES (53, 682, 'CK', 'Ilhas Cook', '$', 'Avarua', 'NZD', 'Oceania', 'OC', 'COK', 'pt');
INSERT INTO `wg_countries` VALUES (54, 506, 'CR', 'Costa Rica', '₡', 'San Jose', 'CRC', 'North America', 'NA', 'CRI', 'pt');
INSERT INTO `wg_countries` VALUES (55, 225, 'CI', 'Cote D\'Ivoire', 'CFA', 'Yamoussoukro', 'XOF', 'Africa', 'AF', 'CIV', 'pt');
INSERT INTO `wg_countries` VALUES (56, 385, 'HR', 'Croácia', 'kn', 'Zagreb', 'HRK', 'Europe', 'EU', 'HRV', 'pt');
INSERT INTO `wg_countries` VALUES (57, 53, 'CU', 'Cuba', '$', 'Havana', 'CUP', 'North America', 'NA', 'CUB', 'pt');
INSERT INTO `wg_countries` VALUES (58, 599, 'CW', 'Curaçao', 'ƒ', 'Willemstad', 'ANG', 'North America', 'NA', 'CUW', 'pt');
INSERT INTO `wg_countries` VALUES (59, 357, 'CY', 'Chipre', '€', 'Nicosia', 'EUR', 'Asia', 'AS', 'CYP', 'pt');
INSERT INTO `wg_countries` VALUES (60, 420, 'CZ', 'República Checa', 'Kč', 'Prague', 'CZK', 'Europe', 'EU', 'CZE', 'pt');
INSERT INTO `wg_countries` VALUES (61, 45, 'DK', 'Dinamarca', 'Kr.', 'Copenhagen', 'DKK', 'Europe', 'EU', 'DNK', 'pt');
INSERT INTO `wg_countries` VALUES (62, 253, 'DJ', 'Djibouti', 'Fdj', 'Djibouti', 'DJF', 'Africa', 'AF', 'DJI', 'pt');
INSERT INTO `wg_countries` VALUES (63, 1767, 'DM', 'Dominica', '$', 'Roseau', 'XCD', 'North America', 'NA', 'DMA', 'pt');
INSERT INTO `wg_countries` VALUES (64, 1809, 'DO', 'República Dominicana', '$', 'Santo Domingo', 'DOP', 'North America', 'NA', 'DOM', 'pt');
INSERT INTO `wg_countries` VALUES (65, 593, 'EC', 'Equador', '$', 'Quito', 'USD', 'South America', 'SA', 'ECU', 'pt');
INSERT INTO `wg_countries` VALUES (66, 20, 'EG', 'Egito', 'ج.م', 'Cairo', 'EGP', 'Africa', 'AF', 'EGY', 'pt');
INSERT INTO `wg_countries` VALUES (67, 503, 'SV', 'El Salvador', '$', 'San Salvador', 'USD', 'North America', 'NA', 'SLV', 'pt');
INSERT INTO `wg_countries` VALUES (68, 240, 'GQ', 'Guiné Equatorial', 'FCFA', 'Malabo', 'XAF', 'Africa', 'AF', 'GNQ', 'pt');
INSERT INTO `wg_countries` VALUES (69, 291, 'ER', 'Eritreia', 'Nfk', 'Asmara', 'ERN', 'Africa', 'AF', 'ERI', 'pt');
INSERT INTO `wg_countries` VALUES (70, 372, 'EE', 'Estônia', '€', 'Tallinn', 'EUR', 'Europe', 'EU', 'EST', 'pt');
INSERT INTO `wg_countries` VALUES (71, 251, 'ET', 'Etiópia', 'Nkf', 'Addis Ababa', 'ETB', 'Africa', 'AF', 'ETH', 'pt');
INSERT INTO `wg_countries` VALUES (72, 500, 'FK', 'Ilhas Falkland (Malvinas)', '£', 'Stanley', 'FKP', 'South America', 'SA', 'FLK', 'pt');
INSERT INTO `wg_countries` VALUES (73, 298, 'FO', 'ilhas Faroe', 'Kr.', 'Torshavn', 'DKK', 'Europe', 'EU', 'FRO', 'pt');
INSERT INTO `wg_countries` VALUES (74, 679, 'FJ', 'Fiji', 'FJ$', 'Suva', 'FJD', 'Oceania', 'OC', 'FJI', 'pt');
INSERT INTO `wg_countries` VALUES (75, 358, 'FI', 'Finlândia', '€', 'Helsinki', 'EUR', 'Europe', 'EU', 'FIN', 'pt');
INSERT INTO `wg_countries` VALUES (76, 33, 'FR', 'França', '€', 'Paris', 'EUR', 'Europe', 'EU', 'FRA', 'pt');
INSERT INTO `wg_countries` VALUES (77, 594, 'GF', 'Guiana Francesa', '€', 'Cayenne', 'EUR', 'South America', 'SA', 'GUF', 'pt');
INSERT INTO `wg_countries` VALUES (78, 689, 'PF', 'Polinésia Francesa', '₣', 'Papeete', 'XPF', 'Oceania', 'OC', 'PYF', 'pt');
INSERT INTO `wg_countries` VALUES (79, 262, 'TF', 'Territórios Franceses do Sul', '€', 'Port-aux-Francais', 'EUR', 'Antarctica', 'AN', 'ATF', 'pt');
INSERT INTO `wg_countries` VALUES (80, 241, 'GA', 'Gabão', 'FCFA', 'Libreville', 'XAF', 'Africa', 'AF', 'GAB', 'pt');
INSERT INTO `wg_countries` VALUES (81, 220, 'GM', 'Gâmbia', 'D', 'Banjul', 'GMD', 'Africa', 'AF', 'GMB', 'pt');
INSERT INTO `wg_countries` VALUES (82, 995, 'GE', 'Georgia', 'ლ', 'Tbilisi', 'GEL', 'Asia', 'AS', 'GEO', 'pt');
INSERT INTO `wg_countries` VALUES (83, 49, 'DE', 'Alemanha', '€', 'Berlin', 'EUR', 'Europe', 'EU', 'DEU', 'pt');
INSERT INTO `wg_countries` VALUES (84, 233, 'GH', 'Gana', 'GH₵', 'Accra', 'GHS', 'Africa', 'AF', 'GHA', 'pt');
INSERT INTO `wg_countries` VALUES (85, 350, 'GI', 'Gibraltar', '£', 'Gibraltar', 'GIP', 'Europe', 'EU', 'GIB', 'pt');
INSERT INTO `wg_countries` VALUES (86, 30, 'GR', 'Grécia', '€', 'Athens', 'EUR', 'Europe', 'EU', 'GRC', 'pt');
INSERT INTO `wg_countries` VALUES (87, 299, 'GL', 'Groenlândia', 'Kr.', 'Nuuk', 'DKK', 'North America', 'NA', 'GRL', 'pt');
INSERT INTO `wg_countries` VALUES (88, 1473, 'GD', 'Grenada', '$', 'St. George\'s', 'XCD', 'North America', 'NA', 'GRD', 'pt');
INSERT INTO `wg_countries` VALUES (89, 590, 'GP', 'Guadalupe', '€', 'Basse-Terre', 'EUR', 'North America', 'NA', 'GLP', 'pt');
INSERT INTO `wg_countries` VALUES (90, 1671, 'GU', 'Guam', '$', 'Hagatna', 'USD', 'Oceania', 'OC', 'GUM', 'pt');
INSERT INTO `wg_countries` VALUES (91, 502, 'GT', 'Guatemala', 'Q', 'Guatemala City', 'GTQ', 'North America', 'NA', 'GTM', 'pt');
INSERT INTO `wg_countries` VALUES (92, 44, 'GG', 'Guernsey', '£', 'St Peter Port', 'GBP', 'Europe', 'EU', 'GGY', 'pt');
INSERT INTO `wg_countries` VALUES (93, 224, 'GN', 'Guiné', 'FG', 'Conakry', 'GNF', 'Africa', 'AF', 'GIN', 'pt');
INSERT INTO `wg_countries` VALUES (94, 245, 'GW', 'Guinea-bissau', 'CFA', 'Bissau', 'XOF', 'Africa', 'AF', 'GNB', 'pt');
INSERT INTO `wg_countries` VALUES (95, 592, 'GY', 'Guiana', '$', 'Georgetown', 'GYD', 'South America', 'SA', 'GUY', 'pt');
INSERT INTO `wg_countries` VALUES (96, 509, 'HT', 'Haiti', 'G', 'Port-au-Prince', 'HTG', 'North America', 'NA', 'HTI', 'pt');
INSERT INTO `wg_countries` VALUES (97, 0, 'HM', 'Ilha Heard e Ilhas McDonald', '$', '', 'AUD', 'Antarctica', 'AN', 'HMD', 'pt');
INSERT INTO `wg_countries` VALUES (98, 39, 'VA', 'Santa Sé (Estado da Cidade do Vaticano)', '€', 'Vatican City', 'EUR', 'Europe', 'EU', 'VAT', 'pt');
INSERT INTO `wg_countries` VALUES (99, 504, 'HN', 'Honduras', 'L', 'Tegucigalpa', 'HNL', 'North America', 'NA', 'HND', 'pt');
INSERT INTO `wg_countries` VALUES (100, 852, 'HK', 'Hong Kong', '$', 'Hong Kong', 'HKD', 'Asia', 'AS', 'HKG', 'pt');
INSERT INTO `wg_countries` VALUES (101, 36, 'HU', 'Hungria', 'Ft', 'Budapest', 'HUF', 'Europe', 'EU', 'HUN', 'pt');
INSERT INTO `wg_countries` VALUES (102, 354, 'IS', 'Islândia', 'kr', 'Reykjavik', 'ISK', 'Europe', 'EU', 'ISL', 'pt');
INSERT INTO `wg_countries` VALUES (103, 91, 'IN', 'Índia', '₹', 'New Delhi', 'INR', 'Asia', 'AS', 'IND', 'pt');
INSERT INTO `wg_countries` VALUES (104, 62, 'ID', 'Indonésia', 'Rp', 'Jakarta', 'IDR', 'Asia', 'AS', 'IDN', 'pt');
INSERT INTO `wg_countries` VALUES (105, 98, 'IR', 'Irã (Republic Islâmica do Irã', '﷼', 'Tehran', 'IRR', 'Asia', 'AS', 'IRN', 'pt');
INSERT INTO `wg_countries` VALUES (106, 964, 'IQ', 'Iraque', 'د.ع', 'Baghdad', 'IQD', 'Asia', 'AS', 'IRQ', 'pt');
INSERT INTO `wg_countries` VALUES (107, 353, 'IE', 'Irlanda', '€', 'Dublin', 'EUR', 'Europe', 'EU', 'IRL', 'pt');
INSERT INTO `wg_countries` VALUES (108, 44, 'IM', 'Ilha de Man', '£', 'Douglas, Isle of Man', 'GBP', 'Europe', 'EU', 'IMN', 'pt');
INSERT INTO `wg_countries` VALUES (109, 972, 'IL', 'Israel', '₪', 'Jerusalem', 'ILS', 'Asia', 'AS', 'ISR', 'pt');
INSERT INTO `wg_countries` VALUES (110, 39, 'IT', 'Itália', '€', 'Rome', 'EUR', 'Europe', 'EU', 'ITA', 'pt');
INSERT INTO `wg_countries` VALUES (111, 1876, 'JM', 'Jamaica', 'J$', 'Kingston', 'JMD', 'North America', 'NA', 'JAM', 'pt');
INSERT INTO `wg_countries` VALUES (112, 81, 'JP', 'Japão', '¥', 'Tokyo', 'JPY', 'Asia', 'AS', 'JPN', 'pt');
INSERT INTO `wg_countries` VALUES (113, 44, 'JE', 'Jersey', '£', 'Saint Helier', 'GBP', 'Europe', 'EU', 'JEY', 'pt');
INSERT INTO `wg_countries` VALUES (114, 962, 'JO', 'Jordânia', 'ا.د', 'Amman', 'JOD', 'Asia', 'AS', 'JOR', 'pt');
INSERT INTO `wg_countries` VALUES (115, 7, 'KZ', 'Cazaquistão', 'лв', 'Astana', 'KZT', 'Asia', 'AS', 'KAZ', 'pt');
INSERT INTO `wg_countries` VALUES (116, 254, 'KE', 'Quênia', 'KSh', 'Nairobi', 'KES', 'Africa', 'AF', 'KEN', 'pt');
INSERT INTO `wg_countries` VALUES (117, 686, 'KI', 'Kiribati', '$', 'Tarawa', 'AUD', 'Oceania', 'OC', 'KIR', 'pt');
INSERT INTO `wg_countries` VALUES (118, 850, 'KP', 'Coréia, República Popular Democrática da', '₩', 'Pyongyang', 'KPW', 'Asia', 'AS', 'PRK', 'pt');
INSERT INTO `wg_countries` VALUES (119, 82, 'KR', 'Republica da Coréia', '₩', 'Seoul', 'KRW', 'Asia', 'AS', 'KOR', 'pt');
INSERT INTO `wg_countries` VALUES (120, 381, 'XK', 'Kosovo', '€', 'Pristina', 'EUR', 'Europe', 'EU', 'XKX', 'pt');
INSERT INTO `wg_countries` VALUES (121, 965, 'KW', 'Kuwait', 'ك.د', 'Kuwait City', 'KWD', 'Asia', 'AS', 'KWT', 'pt');
INSERT INTO `wg_countries` VALUES (122, 996, 'KG', 'Quirguistão', 'лв', 'Bishkek', 'KGS', 'Asia', 'AS', 'KGZ', 'pt');
INSERT INTO `wg_countries` VALUES (123, 856, 'LA', 'República Democrática Popular do Laos', '₭', 'Vientiane', 'LAK', 'Asia', 'AS', 'LAO', 'pt');
INSERT INTO `wg_countries` VALUES (124, 371, 'LV', 'Letônia', '€', 'Riga', 'EUR', 'Europe', 'EU', 'LVA', 'pt');
INSERT INTO `wg_countries` VALUES (125, 961, 'LB', 'Líbano', '£', 'Beirut', 'LBP', 'Asia', 'AS', 'LBN', 'pt');
INSERT INTO `wg_countries` VALUES (126, 266, 'LS', 'Lesoto', 'L', 'Maseru', 'LSL', 'Africa', 'AF', 'LSO', 'pt');
INSERT INTO `wg_countries` VALUES (127, 231, 'LR', 'Libéria', '$', 'Monrovia', 'LRD', 'Africa', 'AF', 'LBR', 'pt');
INSERT INTO `wg_countries` VALUES (128, 218, 'LY', 'Jamahiriya Árabe da Líbia', 'د.ل', 'Tripolis', 'LYD', 'Africa', 'AF', 'LBY', 'pt');
INSERT INTO `wg_countries` VALUES (129, 423, 'LI', 'Liechtenstein', 'CHf', 'Vaduz', 'CHF', 'Europe', 'EU', 'LIE', 'pt');
INSERT INTO `wg_countries` VALUES (130, 370, 'LT', 'Lituânia', '€', 'Vilnius', 'EUR', 'Europe', 'EU', 'LTU', 'pt');
INSERT INTO `wg_countries` VALUES (131, 352, 'LU', 'Luxemburgo', '€', 'Luxembourg', 'EUR', 'Europe', 'EU', 'LUX', 'pt');
INSERT INTO `wg_countries` VALUES (132, 853, 'MO', 'Macau', '$', 'Macao', 'MOP', 'Asia', 'AS', 'MAC', 'pt');
INSERT INTO `wg_countries` VALUES (133, 389, 'MK', 'Macedônia, Antiga República Iugoslava da', 'ден', 'Skopje', 'MKD', 'Europe', 'EU', 'MKD', 'pt');
INSERT INTO `wg_countries` VALUES (134, 261, 'MG', 'Madagáscar', 'Ar', 'Antananarivo', 'MGA', 'Africa', 'AF', 'MDG', 'pt');
INSERT INTO `wg_countries` VALUES (135, 265, 'MW', 'Malawi', 'MK', 'Lilongwe', 'MWK', 'Africa', 'AF', 'MWI', 'pt');
INSERT INTO `wg_countries` VALUES (136, 60, 'MY', 'Malásia', 'RM', 'Kuala Lumpur', 'MYR', 'Asia', 'AS', 'MYS', 'pt');
INSERT INTO `wg_countries` VALUES (137, 960, 'MV', 'Maldivas', 'Rf', 'Male', 'MVR', 'Asia', 'AS', 'MDV', 'pt');
INSERT INTO `wg_countries` VALUES (138, 223, 'ML', 'Mali', 'CFA', 'Bamako', 'XOF', 'Africa', 'AF', 'MLI', 'pt');
INSERT INTO `wg_countries` VALUES (139, 356, 'MT', 'Malta', '€', 'Valletta', 'EUR', 'Europe', 'EU', 'MLT', 'pt');
INSERT INTO `wg_countries` VALUES (140, 692, 'MH', 'Ilhas Marshall', '$', 'Majuro', 'USD', 'Oceania', 'OC', 'MHL', 'pt');
INSERT INTO `wg_countries` VALUES (141, 596, 'MQ', 'Martinica', '€', 'Fort-de-France', 'EUR', 'North America', 'NA', 'MTQ', 'pt');
INSERT INTO `wg_countries` VALUES (142, 222, 'MR', 'Mauritânia', 'MRU', 'Nouakchott', 'MRO', 'Africa', 'AF', 'MRT', 'pt');
INSERT INTO `wg_countries` VALUES (143, 230, 'MU', 'Maurício', '₨', 'Port Louis', 'MUR', 'Africa', 'AF', 'MUS', 'pt');
INSERT INTO `wg_countries` VALUES (144, 269, 'YT', 'Mayotte', '€', 'Mamoudzou', 'EUR', 'Africa', 'AF', 'MYT', 'pt');
INSERT INTO `wg_countries` VALUES (145, 52, 'MX', 'México', '$', 'Mexico City', 'MXN', 'North America', 'NA', 'MEX', 'pt');
INSERT INTO `wg_countries` VALUES (146, 691, 'FM', 'Micronésia, Estados Federados da', '$', 'Palikir', 'USD', 'Oceania', 'OC', 'FSM', 'pt');
INSERT INTO `wg_countries` VALUES (147, 373, 'MD', 'Moldávia, República da', 'L', 'Chisinau', 'MDL', 'Europe', 'EU', 'MDA', 'pt');
INSERT INTO `wg_countries` VALUES (148, 377, 'MC', 'Mônaco', '€', 'Monaco', 'EUR', 'Europe', 'EU', 'MCO', 'pt');
INSERT INTO `wg_countries` VALUES (149, 976, 'MN', 'Mongólia', '₮', 'Ulan Bator', 'MNT', 'Asia', 'AS', 'MNG', 'pt');
INSERT INTO `wg_countries` VALUES (150, 382, 'ME', 'Montenegro', '€', 'Podgorica', 'EUR', 'Europe', 'EU', 'MNE', 'pt');
INSERT INTO `wg_countries` VALUES (151, 1664, 'MS', 'Montserrat', '$', 'Plymouth', 'XCD', 'North America', 'NA', 'MSR', 'pt');
INSERT INTO `wg_countries` VALUES (152, 212, 'MA', 'Marrocos', 'DH', 'Rabat', 'MAD', 'Africa', 'AF', 'MAR', 'pt');
INSERT INTO `wg_countries` VALUES (153, 258, 'MZ', 'Moçambique', 'MT', 'Maputo', 'MZN', 'Africa', 'AF', 'MOZ', 'pt');
INSERT INTO `wg_countries` VALUES (154, 95, 'MM', 'Myanmar', 'K', 'Nay Pyi Taw', 'MMK', 'Asia', 'AS', 'MMR', 'pt');
INSERT INTO `wg_countries` VALUES (155, 264, 'NA', 'Namibia', '$', 'Windhoek', 'NAD', 'Africa', 'AF', 'NAM', 'pt');
INSERT INTO `wg_countries` VALUES (156, 674, 'NR', 'Nauru', '$', 'Yaren', 'AUD', 'Oceania', 'OC', 'NRU', 'pt');
INSERT INTO `wg_countries` VALUES (157, 977, 'NP', 'Nepal', '₨', 'Kathmandu', 'NPR', 'Asia', 'AS', 'NPL', 'pt');
INSERT INTO `wg_countries` VALUES (158, 31, 'NL', 'Países Baixos', '€', 'Amsterdam', 'EUR', 'Europe', 'EU', 'NLD', 'pt');
INSERT INTO `wg_countries` VALUES (159, 599, 'AN', 'Antilhas Holandesas', 'NAf', 'Willemstad', 'ANG', 'North America', 'NA', 'ANT', 'pt');
INSERT INTO `wg_countries` VALUES (160, 687, 'NC', 'Nova Caledônia', '₣', 'Noumea', 'XPF', 'Oceania', 'OC', 'NCL', 'pt');
INSERT INTO `wg_countries` VALUES (161, 64, 'NZ', 'Nova Zelândia', '$', 'Wellington', 'NZD', 'Oceania', 'OC', 'NZL', 'pt');
INSERT INTO `wg_countries` VALUES (162, 505, 'NI', 'Nicarágua', 'C$', 'Managua', 'NIO', 'North America', 'NA', 'NIC', 'pt');
INSERT INTO `wg_countries` VALUES (163, 227, 'NE', 'Níger', 'CFA', 'Niamey', 'XOF', 'Africa', 'AF', 'NER', 'pt');
INSERT INTO `wg_countries` VALUES (164, 234, 'NG', 'Nigéria', '₦', 'Abuja', 'NGN', 'Africa', 'AF', 'NGA', 'pt');
INSERT INTO `wg_countries` VALUES (165, 683, 'NU', 'Niue', '$', 'Alofi', 'NZD', 'Oceania', 'OC', 'NIU', 'pt');
INSERT INTO `wg_countries` VALUES (166, 672, 'NF', 'Ilha Norfolk', '$', 'Kingston', 'AUD', 'Oceania', 'OC', 'NFK', 'pt');
INSERT INTO `wg_countries` VALUES (167, 1670, 'MP', 'Ilhas Marianas do Norte', '$', 'Saipan', 'USD', 'Oceania', 'OC', 'MNP', 'pt');
INSERT INTO `wg_countries` VALUES (168, 47, 'NO', 'Noruega', 'kr', 'Oslo', 'NOK', 'Europe', 'EU', 'NOR', 'pt');
INSERT INTO `wg_countries` VALUES (169, 968, 'OM', 'Omã', '.ع.ر', 'Muscat', 'OMR', 'Asia', 'AS', 'OMN', 'pt');
INSERT INTO `wg_countries` VALUES (170, 92, 'PK', 'Paquistão', '₨', 'Islamabad', 'PKR', 'Asia', 'AS', 'PAK', 'pt');
INSERT INTO `wg_countries` VALUES (171, 680, 'PW', 'Palau', '$', 'Melekeok', 'USD', 'Oceania', 'OC', 'PLW', 'pt');
INSERT INTO `wg_countries` VALUES (172, 970, 'PS', 'Território Palestino, Ocupado', '₪', 'East Jerusalem', 'ILS', 'Asia', 'AS', 'PSE', 'pt');
INSERT INTO `wg_countries` VALUES (173, 507, 'PA', 'Panamá', 'B/.', 'Panama City', 'PAB', 'North America', 'NA', 'PAN', 'pt');
INSERT INTO `wg_countries` VALUES (174, 675, 'PG', 'Papua Nova Guiné', 'K', 'Port Moresby', 'PGK', 'Oceania', 'OC', 'PNG', 'pt');
INSERT INTO `wg_countries` VALUES (175, 595, 'PY', 'Paraguai', '₲', 'Asuncion', 'PYG', 'South America', 'SA', 'PRY', 'pt');
INSERT INTO `wg_countries` VALUES (176, 51, 'PE', 'Peru', 'S/.', 'Lima', 'PEN', 'South America', 'SA', 'PER', 'pt');
INSERT INTO `wg_countries` VALUES (177, 63, 'PH', 'Filipinas', '₱', 'Manila', 'PHP', 'Asia', 'AS', 'PHL', 'pt');
INSERT INTO `wg_countries` VALUES (178, 64, 'PN', 'Pitcairn', '$', 'Adamstown', 'NZD', 'Oceania', 'OC', 'PCN', 'pt');
INSERT INTO `wg_countries` VALUES (179, 48, 'PL', 'Polônia', 'zł', 'Warsaw', 'PLN', 'Europe', 'EU', 'POL', 'pt');
INSERT INTO `wg_countries` VALUES (180, 351, 'PT', 'Portugal', '€', 'Lisbon', 'EUR', 'Europe', 'EU', 'PRT', 'pt');
INSERT INTO `wg_countries` VALUES (181, 1787, 'PR', 'Porto Rico', '$', 'San Juan', 'USD', 'North America', 'NA', 'PRI', 'pt');
INSERT INTO `wg_countries` VALUES (182, 974, 'QA', 'Catar', 'ق.ر', 'Doha', 'QAR', 'Asia', 'AS', 'QAT', 'pt');
INSERT INTO `wg_countries` VALUES (183, 262, 'RE', 'Reunião', '€', 'Saint-Denis', 'EUR', 'Africa', 'AF', 'REU', 'pt');
INSERT INTO `wg_countries` VALUES (184, 40, 'RO', 'Romênia', 'lei', 'Bucharest', 'RON', 'Europe', 'EU', 'ROM', 'pt');
INSERT INTO `wg_countries` VALUES (185, 70, 'RU', 'Federação Russa', '₽', 'Moscow', 'RUB', 'Asia', 'AS', 'RUS', 'pt');
INSERT INTO `wg_countries` VALUES (186, 250, 'RW', 'Ruanda', 'FRw', 'Kigali', 'RWF', 'Africa', 'AF', 'RWA', 'pt');
INSERT INTO `wg_countries` VALUES (187, 590, 'BL', 'São Bartolomeu', '€', 'Gustavia', 'EUR', 'North America', 'NA', 'BLM', 'pt');
INSERT INTO `wg_countries` VALUES (188, 290, 'SH', 'Santa Helena', '£', 'Jamestown', 'SHP', 'Africa', 'AF', 'SHN', 'pt');
INSERT INTO `wg_countries` VALUES (189, 1869, 'KN', 'São Cristóvão e Neves', '$', 'Basseterre', 'XCD', 'North America', 'NA', 'KNA', 'pt');
INSERT INTO `wg_countries` VALUES (190, 1758, 'LC', 'Santa Lúcia', '$', 'Castries', 'XCD', 'North America', 'NA', 'LCA', 'pt');
INSERT INTO `wg_countries` VALUES (191, 590, 'MF', 'são Martinho', '€', 'Marigot', 'EUR', 'North America', 'NA', 'MAF', 'pt');
INSERT INTO `wg_countries` VALUES (192, 508, 'PM', 'São Pedro e Miquelão', '€', 'Saint-Pierre', 'EUR', 'North America', 'NA', 'SPM', 'pt');
INSERT INTO `wg_countries` VALUES (193, 1784, 'VC', 'São Vicente e Granadinas', '$', 'Kingstown', 'XCD', 'North America', 'NA', 'VCT', 'pt');
INSERT INTO `wg_countries` VALUES (194, 684, 'WS', 'Samoa', 'SAT', 'Apia', 'WST', 'Oceania', 'OC', 'WSM', 'pt');
INSERT INTO `wg_countries` VALUES (195, 378, 'SM', 'San Marino', '€', 'San Marino', 'EUR', 'Europe', 'EU', 'SMR', 'pt');
INSERT INTO `wg_countries` VALUES (196, 239, 'ST', 'São Tomé e Príncipe', 'Db', 'Sao Tome', 'STD', 'Africa', 'AF', 'STP', 'pt');
INSERT INTO `wg_countries` VALUES (197, 966, 'SA', 'Arábia Saudita', '﷼', 'Riyadh', 'SAR', 'Asia', 'AS', 'SAU', 'pt');
INSERT INTO `wg_countries` VALUES (198, 221, 'SN', 'Senegal', 'CFA', 'Dakar', 'XOF', 'Africa', 'AF', 'SEN', 'pt');
INSERT INTO `wg_countries` VALUES (199, 381, 'RS', 'Sérvia', 'din', 'Belgrade', 'RSD', 'Europe', 'EU', 'SRB', 'pt');
INSERT INTO `wg_countries` VALUES (200, 381, 'CS', 'Sérvia e Montenegro', 'din', 'Belgrade', 'RSD', 'Europe', 'EU', 'SCG', 'pt');
INSERT INTO `wg_countries` VALUES (201, 248, 'SC', 'Seychelles', 'SRe', 'Victoria', 'SCR', 'Africa', 'AF', 'SYC', 'pt');
INSERT INTO `wg_countries` VALUES (202, 232, 'SL', 'Serra Leoa', 'Le', 'Freetown', 'SLL', 'Africa', 'AF', 'SLE', 'pt');
INSERT INTO `wg_countries` VALUES (203, 65, 'SG', 'Cingapura', '$', 'Singapur', 'SGD', 'Asia', 'AS', 'SGP', 'pt');
INSERT INTO `wg_countries` VALUES (204, 1, 'SX', 'St Martin', 'ƒ', 'Philipsburg', 'ANG', 'North America', 'NA', 'SXM', 'pt');
INSERT INTO `wg_countries` VALUES (205, 421, 'SK', 'Eslováquia', '€', 'Bratislava', 'EUR', 'Europe', 'EU', 'SVK', 'pt');
INSERT INTO `wg_countries` VALUES (206, 386, 'SI', 'Eslovênia', '€', 'Ljubljana', 'EUR', 'Europe', 'EU', 'SVN', 'pt');
INSERT INTO `wg_countries` VALUES (207, 677, 'SB', 'Ilhas Salomão', 'Si$', 'Honiara', 'SBD', 'Oceania', 'OC', 'SLB', 'pt');
INSERT INTO `wg_countries` VALUES (208, 252, 'SO', 'Somália', 'Sh.so.', 'Mogadishu', 'SOS', 'Africa', 'AF', 'SOM', 'pt');
INSERT INTO `wg_countries` VALUES (209, 27, 'ZA', 'África do Sul', 'R', 'Pretoria', 'ZAR', 'Africa', 'AF', 'ZAF', 'pt');
INSERT INTO `wg_countries` VALUES (210, 500, 'GS', 'Geórgia do Sul e Ilhas Sandwich do Sul', '£', 'Grytviken', 'GBP', 'Antarctica', 'AN', 'SGS', 'pt');
INSERT INTO `wg_countries` VALUES (211, 211, 'SS', 'Sudão do Sul', '£', 'Juba', 'SSP', 'Africa', 'AF', 'SSD', 'pt');
INSERT INTO `wg_countries` VALUES (212, 34, 'ES', 'Espanha', '€', 'Madrid', 'EUR', 'Europe', 'EU', 'ESP', 'pt');
INSERT INTO `wg_countries` VALUES (213, 94, 'LK', 'Sri Lanka', 'Rs', 'Colombo', 'LKR', 'Asia', 'AS', 'LKA', 'pt');
INSERT INTO `wg_countries` VALUES (214, 249, 'SD', 'Sudão', '.س.ج', 'Khartoum', 'SDG', 'Africa', 'AF', 'SDN', 'pt');
INSERT INTO `wg_countries` VALUES (215, 597, 'SR', 'Suriname', '$', 'Paramaribo', 'SRD', 'South America', 'SA', 'SUR', 'pt');
INSERT INTO `wg_countries` VALUES (216, 47, 'SJ', 'Svalbard e Jan Mayen', 'kr', 'Longyearbyen', 'NOK', 'Europe', 'EU', 'SJM', 'pt');
INSERT INTO `wg_countries` VALUES (217, 268, 'SZ', 'Suazilândia', 'E', 'Mbabane', 'SZL', 'Africa', 'AF', 'SWZ', 'pt');
INSERT INTO `wg_countries` VALUES (218, 46, 'SE', 'Suécia', 'kr', 'Stockholm', 'SEK', 'Europe', 'EU', 'SWE', 'pt');
INSERT INTO `wg_countries` VALUES (219, 41, 'CH', 'Suíça', 'CHf', 'Berne', 'CHF', 'Europe', 'EU', 'CHE', 'pt');
INSERT INTO `wg_countries` VALUES (220, 963, 'SY', 'República Árabe da Síria', 'LS', 'Damascus', 'SYP', 'Asia', 'AS', 'SYR', 'pt');
INSERT INTO `wg_countries` VALUES (221, 886, 'TW', 'Taiwan, província da China', '$', 'Taipei', 'TWD', 'Asia', 'AS', 'TWN', 'pt');
INSERT INTO `wg_countries` VALUES (222, 992, 'TJ', 'Tajiquistão', 'SM', 'Dushanbe', 'TJS', 'Asia', 'AS', 'TJK', 'pt');
INSERT INTO `wg_countries` VALUES (223, 255, 'TZ', 'Tanzânia, República Unida da', 'TSh', 'Dodoma', 'TZS', 'Africa', 'AF', 'TZA', 'pt');
INSERT INTO `wg_countries` VALUES (224, 66, 'TH', 'Tailândia', '฿', 'Bangkok', 'THB', 'Asia', 'AS', 'THA', 'pt');
INSERT INTO `wg_countries` VALUES (225, 670, 'TL', 'Timor-Leste', '$', 'Dili', 'USD', 'Asia', 'AS', 'TLS', 'pt');
INSERT INTO `wg_countries` VALUES (226, 228, 'TG', 'Ir', 'CFA', 'Lome', 'XOF', 'Africa', 'AF', 'TGO', 'pt');
INSERT INTO `wg_countries` VALUES (227, 690, 'TK', 'Tokelau', '$', '', 'NZD', 'Oceania', 'OC', 'TKL', 'pt');
INSERT INTO `wg_countries` VALUES (228, 676, 'TO', 'Tonga', '$', 'Nuku\'alofa', 'TOP', 'Oceania', 'OC', 'TON', 'pt');
INSERT INTO `wg_countries` VALUES (229, 1868, 'TT', 'Trinidad e Tobago', '$', 'Port of Spain', 'TTD', 'North America', 'NA', 'TTO', 'pt');
INSERT INTO `wg_countries` VALUES (230, 216, 'TN', 'Tunísia', 'ت.د', 'Tunis', 'TND', 'Africa', 'AF', 'TUN', 'pt');
INSERT INTO `wg_countries` VALUES (231, 90, 'TR', 'Peru', '₺', 'Ankara', 'TRY', 'Asia', 'AS', 'TUR', 'pt');
INSERT INTO `wg_countries` VALUES (232, 7370, 'TM', 'Turcomenistão', 'T', 'Ashgabat', 'TMT', 'Asia', 'AS', 'TKM', 'pt');
INSERT INTO `wg_countries` VALUES (233, 1649, 'TC', 'Ilhas Turcas e Caicos', '$', 'Cockburn Town', 'USD', 'North America', 'NA', 'TCA', 'pt');
INSERT INTO `wg_countries` VALUES (234, 688, 'TV', 'Tuvalu', '$', 'Funafuti', 'AUD', 'Oceania', 'OC', 'TUV', 'pt');
INSERT INTO `wg_countries` VALUES (235, 256, 'UG', 'Uganda', 'USh', 'Kampala', 'UGX', 'Africa', 'AF', 'UGA', 'pt');
INSERT INTO `wg_countries` VALUES (236, 380, 'UA', 'Ucrânia', '₴', 'Kiev', 'UAH', 'Europe', 'EU', 'UKR', 'pt');
INSERT INTO `wg_countries` VALUES (237, 971, 'AE', 'Emirados Árabes Unidos', 'إ.د', 'Abu Dhabi', 'AED', 'Asia', 'AS', 'ARE', 'pt');
INSERT INTO `wg_countries` VALUES (238, 44, 'GB', 'Reino Unido', '£', 'London', 'GBP', 'Europe', 'EU', 'GBR', 'pt');
INSERT INTO `wg_countries` VALUES (239, 1, 'US', 'Estados Unidos', '$', 'Washington', 'USD', 'North America', 'NA', 'USA', 'pt');
INSERT INTO `wg_countries` VALUES (240, 1, 'UM', 'Ilhas Menores Distantes dos Estados Unidos', '$', '', 'USD', 'North America', 'NA', 'UMI', 'pt');
INSERT INTO `wg_countries` VALUES (241, 598, 'UY', 'Uruguai', '$', 'Montevideo', 'UYU', 'South America', 'SA', 'URY', 'pt');
INSERT INTO `wg_countries` VALUES (242, 998, 'UZ', 'Uzbequistão', 'лв', 'Tashkent', 'UZS', 'Asia', 'AS', 'UZB', 'pt');
INSERT INTO `wg_countries` VALUES (243, 678, 'VU', 'Vanuatu', 'VT', 'Port Vila', 'VUV', 'Oceania', 'OC', 'VUT', 'pt');
INSERT INTO `wg_countries` VALUES (244, 58, 'VE', 'Venezuela', 'Bs', 'Caracas', 'VEF', 'South America', 'SA', 'VEN', 'pt');
INSERT INTO `wg_countries` VALUES (245, 84, 'VN', 'Viet Nam', '₫', 'Hanoi', 'VND', 'Asia', 'AS', 'VNM', 'pt');
INSERT INTO `wg_countries` VALUES (246, 1284, 'VG', 'Ilhas Virgens Britânicas', '$', 'Road Town', 'USD', 'North America', 'NA', 'VGB', 'pt');
INSERT INTO `wg_countries` VALUES (247, 1340, 'VI', 'Ilhas Virgens, EUA', '$', 'Charlotte Amalie', 'USD', 'North America', 'NA', 'VIR', 'pt');
INSERT INTO `wg_countries` VALUES (248, 681, 'WF', 'Wallis e Futuna', '₣', 'Mata Utu', 'XPF', 'Oceania', 'OC', 'WLF', 'pt');
INSERT INTO `wg_countries` VALUES (249, 212, 'EH', 'Saara Ocidental', 'MAD', 'El-Aaiun', 'MAD', 'Africa', 'AF', 'ESH', 'pt');
INSERT INTO `wg_countries` VALUES (250, 967, 'YE', 'Iémen', '﷼', 'Sanaa', 'YER', 'Asia', 'AS', 'YEM', 'pt');
INSERT INTO `wg_countries` VALUES (251, 260, 'ZM', 'Zâmbia', 'ZK', 'Lusaka', 'ZMW', 'Africa', 'AF', 'ZMB', 'pt');
INSERT INTO `wg_countries` VALUES (252, 263, 'ZW', 'Zimbábue', '$', 'Harare', 'ZWL', 'Africa', 'AF', 'ZWE', 'pt');
INSERT INTO `wg_countries` VALUES (253, 93, 'AF', 'Afghanistan', '؋', 'Kabul', 'AFN', 'Asia', 'AS', 'AFG', 'en');
INSERT INTO `wg_countries` VALUES (254, 358, 'AX', 'Aland Islands', '€', 'Mariehamn', 'EUR', 'Europe', 'EU', 'ALA', 'en');
INSERT INTO `wg_countries` VALUES (255, 355, 'AL', 'Albania', 'Lek', 'Tirana', 'ALL', 'Europe', 'EU', 'ALB', 'en');
INSERT INTO `wg_countries` VALUES (256, 213, 'DZ', 'Algeria', 'دج', 'Algiers', 'DZD', 'Africa', 'AF', 'DZA', 'en');
INSERT INTO `wg_countries` VALUES (257, 1684, 'AS', 'American Samoa', '$', 'Pago Pago', 'USD', 'Oceania', 'OC', 'ASM', 'en');
INSERT INTO `wg_countries` VALUES (258, 376, 'AD', 'Andorra', '€', 'Andorra la Vella', 'EUR', 'Europe', 'EU', 'AND', 'en');
INSERT INTO `wg_countries` VALUES (259, 244, 'AO', 'Angola', 'Kz', 'Luanda', 'AOA', 'Africa', 'AF', 'AGO', 'en');
INSERT INTO `wg_countries` VALUES (260, 1264, 'AI', 'Anguilla', '$', 'The Valley', 'XCD', 'North America', 'NA', 'AIA', 'en');
INSERT INTO `wg_countries` VALUES (261, 672, 'AQ', 'Antarctica', '$', 'Antarctica', 'AAD', 'Antarctica', 'AN', 'ATA', 'en');
INSERT INTO `wg_countries` VALUES (262, 1268, 'AG', 'Antigua and Barbuda', '$', 'St. John\'s', 'XCD', 'North America', 'NA', 'ATG', 'en');
INSERT INTO `wg_countries` VALUES (263, 54, 'AR', 'Argentina', '$', 'Buenos Aires', 'ARS', 'South America', 'SA', 'ARG', 'en');
INSERT INTO `wg_countries` VALUES (264, 374, 'AM', 'Armenia', '֏', 'Yerevan', 'AMD', 'Asia', 'AS', 'ARM', 'en');
INSERT INTO `wg_countries` VALUES (265, 297, 'AW', 'Aruba', 'ƒ', 'Oranjestad', 'AWG', 'North America', 'NA', 'ABW', 'en');
INSERT INTO `wg_countries` VALUES (266, 61, 'AU', 'Australia', '$', 'Canberra', 'AUD', 'Oceania', 'OC', 'AUS', 'en');
INSERT INTO `wg_countries` VALUES (267, 43, 'AT', 'Austria', '€', 'Vienna', 'EUR', 'Europe', 'EU', 'AUT', 'en');
INSERT INTO `wg_countries` VALUES (268, 994, 'AZ', 'Azerbaijan', 'm', 'Baku', 'AZN', 'Asia', 'AS', 'AZE', 'en');
INSERT INTO `wg_countries` VALUES (269, 1242, 'BS', 'Bahamas', 'B$', 'Nassau', 'BSD', 'North America', 'NA', 'BHS', 'en');
INSERT INTO `wg_countries` VALUES (270, 973, 'BH', 'Bahrain', '.د.ب', 'Manama', 'BHD', 'Asia', 'AS', 'BHR', 'en');
INSERT INTO `wg_countries` VALUES (271, 880, 'BD', 'Bangladesh', '৳', 'Dhaka', 'BDT', 'Asia', 'AS', 'BGD', 'en');
INSERT INTO `wg_countries` VALUES (272, 1246, 'BB', 'Barbados', 'Bds$', 'Bridgetown', 'BBD', 'North America', 'NA', 'BRB', 'en');
INSERT INTO `wg_countries` VALUES (273, 375, 'BY', 'Belarus', 'Br', 'Minsk', 'BYN', 'Europe', 'EU', 'BLR', 'en');
INSERT INTO `wg_countries` VALUES (274, 32, 'BE', 'Belgium', '€', 'Brussels', 'EUR', 'Europe', 'EU', 'BEL', 'en');
INSERT INTO `wg_countries` VALUES (275, 501, 'BZ', 'Belize', '$', 'Belmopan', 'BZD', 'North America', 'NA', 'BLZ', 'en');
INSERT INTO `wg_countries` VALUES (276, 229, 'BJ', 'Benin', 'CFA', 'Porto-Novo', 'XOF', 'Africa', 'AF', 'BEN', 'en');
INSERT INTO `wg_countries` VALUES (277, 1441, 'BM', 'Bermuda', '$', 'Hamilton', 'BMD', 'North America', 'NA', 'BMU', 'en');
INSERT INTO `wg_countries` VALUES (278, 975, 'BT', 'Bhutan', 'Nu.', 'Thimphu', 'BTN', 'Asia', 'AS', 'BTN', 'en');
INSERT INTO `wg_countries` VALUES (279, 591, 'BO', 'Bolivia', 'Bs.', 'Sucre', 'BOB', 'South America', 'SA', 'BOL', 'en');
INSERT INTO `wg_countries` VALUES (280, 599, 'BQ', 'Bonaire, Sint Eustatius and Saba', '$', 'Kralendijk', 'USD', 'North America', 'NA', 'BES', 'en');
INSERT INTO `wg_countries` VALUES (281, 387, 'BA', 'Bosnia and Herzegovina', 'KM', 'Sarajevo', 'BAM', 'Europe', 'EU', 'BIH', 'en');
INSERT INTO `wg_countries` VALUES (282, 267, 'BW', 'Botswana', 'P', 'Gaborone', 'BWP', 'Africa', 'AF', 'BWA', 'en');
INSERT INTO `wg_countries` VALUES (283, 55, 'BV', 'Bouvet Island', 'kr', '', 'NOK', 'Antarctica', 'AN', 'BVT', 'en');
INSERT INTO `wg_countries` VALUES (284, 55, 'BR', 'Brazil', 'R$', 'Brasilia', 'BRL', 'South America', 'SA', 'BRA', 'en');
INSERT INTO `wg_countries` VALUES (285, 246, 'IO', 'British Indian Ocean Territory', '$', 'Diego Garcia', 'USD', 'Asia', 'AS', 'IOT', 'en');
INSERT INTO `wg_countries` VALUES (286, 673, 'BN', 'Brunei Darussalam', 'B$', 'Bandar Seri Begawan', 'BND', 'Asia', 'AS', 'BRN', 'en');
INSERT INTO `wg_countries` VALUES (287, 359, 'BG', 'Bulgaria', 'Лв.', 'Sofia', 'BGN', 'Europe', 'EU', 'BGR', 'en');
INSERT INTO `wg_countries` VALUES (288, 226, 'BF', 'Burkina Faso', 'CFA', 'Ouagadougou', 'XOF', 'Africa', 'AF', 'BFA', 'en');
INSERT INTO `wg_countries` VALUES (289, 257, 'BI', 'Burundi', 'FBu', 'Bujumbura', 'BIF', 'Africa', 'AF', 'BDI', 'en');
INSERT INTO `wg_countries` VALUES (290, 855, 'KH', 'Cambodia', 'KHR', 'Phnom Penh', 'KHR', 'Asia', 'AS', 'KHM', 'en');
INSERT INTO `wg_countries` VALUES (291, 237, 'CM', 'Cameroon', 'FCFA', 'Yaounde', 'XAF', 'Africa', 'AF', 'CMR', 'en');
INSERT INTO `wg_countries` VALUES (292, 1, 'CA', 'Canada', '$', 'Ottawa', 'CAD', 'North America', 'NA', 'CAN', 'en');
INSERT INTO `wg_countries` VALUES (293, 238, 'CV', 'Cape Verde', '$', 'Praia', 'CVE', 'Africa', 'AF', 'CPV', 'en');
INSERT INTO `wg_countries` VALUES (294, 1345, 'KY', 'Cayman Islands', '$', 'George Town', 'KYD', 'North America', 'NA', 'CYM', 'en');
INSERT INTO `wg_countries` VALUES (295, 236, 'CF', 'Central African Republic', 'FCFA', 'Bangui', 'XAF', 'Africa', 'AF', 'CAF', 'en');
INSERT INTO `wg_countries` VALUES (296, 235, 'TD', 'Chad', 'FCFA', 'N\'Djamena', 'XAF', 'Africa', 'AF', 'TCD', 'en');
INSERT INTO `wg_countries` VALUES (297, 56, 'CL', 'Chile', '$', 'Santiago', 'CLP', 'South America', 'SA', 'CHL', 'en');
INSERT INTO `wg_countries` VALUES (298, 86, 'CN', 'China', '¥', 'Beijing', 'CNY', 'Asia', 'AS', 'CHN', 'en');
INSERT INTO `wg_countries` VALUES (299, 61, 'CX', 'Christmas Island', '$', 'Flying Fish Cove', 'AUD', 'Asia', 'AS', 'CXR', 'en');
INSERT INTO `wg_countries` VALUES (300, 672, 'CC', 'Cocos (Keeling) Islands', '$', 'West Island', 'AUD', 'Asia', 'AS', 'CCK', 'en');
INSERT INTO `wg_countries` VALUES (301, 57, 'CO', 'Colombia', '$', 'Bogota', 'COP', 'South America', 'SA', 'COL', 'en');
INSERT INTO `wg_countries` VALUES (302, 269, 'KM', 'Comoros', 'CF', 'Moroni', 'KMF', 'Africa', 'AF', 'COM', 'en');
INSERT INTO `wg_countries` VALUES (303, 242, 'CG', 'Congo', 'FC', 'Brazzaville', 'XAF', 'Africa', 'AF', 'COG', 'en');
INSERT INTO `wg_countries` VALUES (304, 242, 'CD', 'Congo, Democratic Republic of the Congo', 'FC', 'Kinshasa', 'CDF', 'Africa', 'AF', 'COD', 'en');
INSERT INTO `wg_countries` VALUES (305, 682, 'CK', 'Cook Islands', '$', 'Avarua', 'NZD', 'Oceania', 'OC', 'COK', 'en');
INSERT INTO `wg_countries` VALUES (306, 506, 'CR', 'Costa Rica', '₡', 'San Jose', 'CRC', 'North America', 'NA', 'CRI', 'en');
INSERT INTO `wg_countries` VALUES (307, 225, 'CI', 'Cote D\'Ivoire', 'CFA', 'Yamoussoukro', 'XOF', 'Africa', 'AF', 'CIV', 'en');
INSERT INTO `wg_countries` VALUES (308, 385, 'HR', 'Croatia', 'kn', 'Zagreb', 'HRK', 'Europe', 'EU', 'HRV', 'en');
INSERT INTO `wg_countries` VALUES (309, 53, 'CU', 'Cuba', '$', 'Havana', 'CUP', 'North America', 'NA', 'CUB', 'en');
INSERT INTO `wg_countries` VALUES (310, 599, 'CW', 'Curacao', 'ƒ', 'Willemstad', 'ANG', 'North America', 'NA', 'CUW', 'en');
INSERT INTO `wg_countries` VALUES (311, 357, 'CY', 'Cyprus', '€', 'Nicosia', 'EUR', 'Asia', 'AS', 'CYP', 'en');
INSERT INTO `wg_countries` VALUES (312, 420, 'CZ', 'Czech Republic', 'Kč', 'Prague', 'CZK', 'Europe', 'EU', 'CZE', 'en');
INSERT INTO `wg_countries` VALUES (313, 45, 'DK', 'Denmark', 'Kr.', 'Copenhagen', 'DKK', 'Europe', 'EU', 'DNK', 'en');
INSERT INTO `wg_countries` VALUES (314, 253, 'DJ', 'Djibouti', 'Fdj', 'Djibouti', 'DJF', 'Africa', 'AF', 'DJI', 'en');
INSERT INTO `wg_countries` VALUES (315, 1767, 'DM', 'Dominica', '$', 'Roseau', 'XCD', 'North America', 'NA', 'DMA', 'en');
INSERT INTO `wg_countries` VALUES (316, 1809, 'DO', 'Dominican Republic', '$', 'Santo Domingo', 'DOP', 'North America', 'NA', 'DOM', 'en');
INSERT INTO `wg_countries` VALUES (317, 593, 'EC', 'Ecuador', '$', 'Quito', 'USD', 'South America', 'SA', 'ECU', 'en');
INSERT INTO `wg_countries` VALUES (318, 20, 'EG', 'Egypt', 'ج.م', 'Cairo', 'EGP', 'Africa', 'AF', 'EGY', 'en');
INSERT INTO `wg_countries` VALUES (319, 503, 'SV', 'El Salvador', '$', 'San Salvador', 'USD', 'North America', 'NA', 'SLV', 'en');
INSERT INTO `wg_countries` VALUES (320, 240, 'GQ', 'Equatorial Guinea', 'FCFA', 'Malabo', 'XAF', 'Africa', 'AF', 'GNQ', 'en');
INSERT INTO `wg_countries` VALUES (321, 291, 'ER', 'Eritrea', 'Nfk', 'Asmara', 'ERN', 'Africa', 'AF', 'ERI', 'en');
INSERT INTO `wg_countries` VALUES (322, 372, 'EE', 'Estonia', '€', 'Tallinn', 'EUR', 'Europe', 'EU', 'EST', 'en');
INSERT INTO `wg_countries` VALUES (323, 251, 'ET', 'Ethiopia', 'Nkf', 'Addis Ababa', 'ETB', 'Africa', 'AF', 'ETH', 'en');
INSERT INTO `wg_countries` VALUES (324, 500, 'FK', 'Falkland Islands (Malvinas)', '£', 'Stanley', 'FKP', 'South America', 'SA', 'FLK', 'en');
INSERT INTO `wg_countries` VALUES (325, 298, 'FO', 'Faroe Islands', 'Kr.', 'Torshavn', 'DKK', 'Europe', 'EU', 'FRO', 'en');
INSERT INTO `wg_countries` VALUES (326, 679, 'FJ', 'Fiji', 'FJ$', 'Suva', 'FJD', 'Oceania', 'OC', 'FJI', 'en');
INSERT INTO `wg_countries` VALUES (327, 358, 'FI', 'Finland', '€', 'Helsinki', 'EUR', 'Europe', 'EU', 'FIN', 'en');
INSERT INTO `wg_countries` VALUES (328, 33, 'FR', 'France', '€', 'Paris', 'EUR', 'Europe', 'EU', 'FRA', 'en');
INSERT INTO `wg_countries` VALUES (329, 594, 'GF', 'French Guiana', '€', 'Cayenne', 'EUR', 'South America', 'SA', 'GUF', 'en');
INSERT INTO `wg_countries` VALUES (330, 689, 'PF', 'French Polynesia', '₣', 'Papeete', 'XPF', 'Oceania', 'OC', 'PYF', 'en');
INSERT INTO `wg_countries` VALUES (331, 262, 'TF', 'French Southern Territories', '€', 'Port-aux-Francais', 'EUR', 'Antarctica', 'AN', 'ATF', 'en');
INSERT INTO `wg_countries` VALUES (332, 241, 'GA', 'Gabon', 'FCFA', 'Libreville', 'XAF', 'Africa', 'AF', 'GAB', 'en');
INSERT INTO `wg_countries` VALUES (333, 220, 'GM', 'Gambia', 'D', 'Banjul', 'GMD', 'Africa', 'AF', 'GMB', 'en');
INSERT INTO `wg_countries` VALUES (334, 995, 'GE', 'Georgia', 'ლ', 'Tbilisi', 'GEL', 'Asia', 'AS', 'GEO', 'en');
INSERT INTO `wg_countries` VALUES (335, 49, 'DE', 'Germany', '€', 'Berlin', 'EUR', 'Europe', 'EU', 'DEU', 'en');
INSERT INTO `wg_countries` VALUES (336, 233, 'GH', 'Ghana', 'GH₵', 'Accra', 'GHS', 'Africa', 'AF', 'GHA', 'en');
INSERT INTO `wg_countries` VALUES (337, 350, 'GI', 'Gibraltar', '£', 'Gibraltar', 'GIP', 'Europe', 'EU', 'GIB', 'en');
INSERT INTO `wg_countries` VALUES (338, 30, 'GR', 'Greece', '€', 'Athens', 'EUR', 'Europe', 'EU', 'GRC', 'en');
INSERT INTO `wg_countries` VALUES (339, 299, 'GL', 'Greenland', 'Kr.', 'Nuuk', 'DKK', 'North America', 'NA', 'GRL', 'en');
INSERT INTO `wg_countries` VALUES (340, 1473, 'GD', 'Grenada', '$', 'St. George\'s', 'XCD', 'North America', 'NA', 'GRD', 'en');
INSERT INTO `wg_countries` VALUES (341, 590, 'GP', 'Guadeloupe', '€', 'Basse-Terre', 'EUR', 'North America', 'NA', 'GLP', 'en');
INSERT INTO `wg_countries` VALUES (342, 1671, 'GU', 'Guam', '$', 'Hagatna', 'USD', 'Oceania', 'OC', 'GUM', 'en');
INSERT INTO `wg_countries` VALUES (343, 502, 'GT', 'Guatemala', 'Q', 'Guatemala City', 'GTQ', 'North America', 'NA', 'GTM', 'en');
INSERT INTO `wg_countries` VALUES (344, 44, 'GG', 'Guernsey', '£', 'St Peter Port', 'GBP', 'Europe', 'EU', 'GGY', 'en');
INSERT INTO `wg_countries` VALUES (345, 224, 'GN', 'Guinea', 'FG', 'Conakry', 'GNF', 'Africa', 'AF', 'GIN', 'en');
INSERT INTO `wg_countries` VALUES (346, 245, 'GW', 'Guinea-Bissau', 'CFA', 'Bissau', 'XOF', 'Africa', 'AF', 'GNB', 'en');
INSERT INTO `wg_countries` VALUES (347, 592, 'GY', 'Guyana', '$', 'Georgetown', 'GYD', 'South America', 'SA', 'GUY', 'en');
INSERT INTO `wg_countries` VALUES (348, 509, 'HT', 'Haiti', 'G', 'Port-au-Prince', 'HTG', 'North America', 'NA', 'HTI', 'en');
INSERT INTO `wg_countries` VALUES (349, 0, 'HM', 'Heard Island and McDonald Islands', '$', '', 'AUD', 'Antarctica', 'AN', 'HMD', 'en');
INSERT INTO `wg_countries` VALUES (350, 39, 'VA', 'Holy See (Vatican City State)', '€', 'Vatican City', 'EUR', 'Europe', 'EU', 'VAT', 'en');
INSERT INTO `wg_countries` VALUES (351, 504, 'HN', 'Honduras', 'L', 'Tegucigalpa', 'HNL', 'North America', 'NA', 'HND', 'en');
INSERT INTO `wg_countries` VALUES (352, 852, 'HK', 'Hong Kong', '$', 'Hong Kong', 'HKD', 'Asia', 'AS', 'HKG', 'en');
INSERT INTO `wg_countries` VALUES (353, 36, 'HU', 'Hungary', 'Ft', 'Budapest', 'HUF', 'Europe', 'EU', 'HUN', 'en');
INSERT INTO `wg_countries` VALUES (354, 354, 'IS', 'Iceland', 'kr', 'Reykjavik', 'ISK', 'Europe', 'EU', 'ISL', 'en');
INSERT INTO `wg_countries` VALUES (355, 91, 'IN', 'India', '₹', 'New Delhi', 'INR', 'Asia', 'AS', 'IND', 'en');
INSERT INTO `wg_countries` VALUES (356, 62, 'ID', 'Indonesia', 'Rp', 'Jakarta', 'IDR', 'Asia', 'AS', 'IDN', 'en');
INSERT INTO `wg_countries` VALUES (357, 98, 'IR', 'Iran, Islamic Republic of', '﷼', 'Tehran', 'IRR', 'Asia', 'AS', 'IRN', 'en');
INSERT INTO `wg_countries` VALUES (358, 964, 'IQ', 'Iraq', 'د.ع', 'Baghdad', 'IQD', 'Asia', 'AS', 'IRQ', 'en');
INSERT INTO `wg_countries` VALUES (359, 353, 'IE', 'Ireland', '€', 'Dublin', 'EUR', 'Europe', 'EU', 'IRL', 'en');
INSERT INTO `wg_countries` VALUES (360, 44, 'IM', 'Isle of Man', '£', 'Douglas, Isle of Man', 'GBP', 'Europe', 'EU', 'IMN', 'en');
INSERT INTO `wg_countries` VALUES (361, 972, 'IL', 'Israel', '₪', 'Jerusalem', 'ILS', 'Asia', 'AS', 'ISR', 'en');
INSERT INTO `wg_countries` VALUES (362, 39, 'IT', 'Italy', '€', 'Rome', 'EUR', 'Europe', 'EU', 'ITA', 'en');
INSERT INTO `wg_countries` VALUES (363, 1876, 'JM', 'Jamaica', 'J$', 'Kingston', 'JMD', 'North America', 'NA', 'JAM', 'en');
INSERT INTO `wg_countries` VALUES (364, 81, 'JP', 'Japan', '¥', 'Tokyo', 'JPY', 'Asia', 'AS', 'JPN', 'en');
INSERT INTO `wg_countries` VALUES (365, 44, 'JE', 'Jersey', '£', 'Saint Helier', 'GBP', 'Europe', 'EU', 'JEY', 'en');
INSERT INTO `wg_countries` VALUES (366, 962, 'JO', 'Jordan', 'ا.د', 'Amman', 'JOD', 'Asia', 'AS', 'JOR', 'en');
INSERT INTO `wg_countries` VALUES (367, 7, 'KZ', 'Kazakhstan', 'лв', 'Astana', 'KZT', 'Asia', 'AS', 'KAZ', 'en');
INSERT INTO `wg_countries` VALUES (368, 254, 'KE', 'Kenya', 'KSh', 'Nairobi', 'KES', 'Africa', 'AF', 'KEN', 'en');
INSERT INTO `wg_countries` VALUES (369, 686, 'KI', 'Kiribati', '$', 'Tarawa', 'AUD', 'Oceania', 'OC', 'KIR', 'en');
INSERT INTO `wg_countries` VALUES (370, 850, 'KP', 'Korea, Democratic People\'s Republic of', '₩', 'Pyongyang', 'KPW', 'Asia', 'AS', 'PRK', 'en');
INSERT INTO `wg_countries` VALUES (371, 82, 'KR', 'Korea, Republic of', '₩', 'Seoul', 'KRW', 'Asia', 'AS', 'KOR', 'en');
INSERT INTO `wg_countries` VALUES (372, 381, 'XK', 'Kosovo', '€', 'Pristina', 'EUR', 'Europe', 'EU', 'XKX', 'en');
INSERT INTO `wg_countries` VALUES (373, 965, 'KW', 'Kuwait', 'ك.د', 'Kuwait City', 'KWD', 'Asia', 'AS', 'KWT', 'en');
INSERT INTO `wg_countries` VALUES (374, 996, 'KG', 'Kyrgyzstan', 'лв', 'Bishkek', 'KGS', 'Asia', 'AS', 'KGZ', 'en');
INSERT INTO `wg_countries` VALUES (375, 856, 'LA', 'Lao People\'s Democratic Republic', '₭', 'Vientiane', 'LAK', 'Asia', 'AS', 'LAO', 'en');
INSERT INTO `wg_countries` VALUES (376, 371, 'LV', 'Latvia', '€', 'Riga', 'EUR', 'Europe', 'EU', 'LVA', 'en');
INSERT INTO `wg_countries` VALUES (377, 961, 'LB', 'Lebanon', '£', 'Beirut', 'LBP', 'Asia', 'AS', 'LBN', 'en');
INSERT INTO `wg_countries` VALUES (378, 266, 'LS', 'Lesotho', 'L', 'Maseru', 'LSL', 'Africa', 'AF', 'LSO', 'en');
INSERT INTO `wg_countries` VALUES (379, 231, 'LR', 'Liberia', '$', 'Monrovia', 'LRD', 'Africa', 'AF', 'LBR', 'en');
INSERT INTO `wg_countries` VALUES (380, 218, 'LY', 'Libyan Arab Jamahiriya', 'د.ل', 'Tripolis', 'LYD', 'Africa', 'AF', 'LBY', 'en');
INSERT INTO `wg_countries` VALUES (381, 423, 'LI', 'Liechtenstein', 'CHf', 'Vaduz', 'CHF', 'Europe', 'EU', 'LIE', 'en');
INSERT INTO `wg_countries` VALUES (382, 370, 'LT', 'Lithuania', '€', 'Vilnius', 'EUR', 'Europe', 'EU', 'LTU', 'en');
INSERT INTO `wg_countries` VALUES (383, 352, 'LU', 'Luxembourg', '€', 'Luxembourg', 'EUR', 'Europe', 'EU', 'LUX', 'en');
INSERT INTO `wg_countries` VALUES (384, 853, 'MO', 'Macao', '$', 'Macao', 'MOP', 'Asia', 'AS', 'MAC', 'en');
INSERT INTO `wg_countries` VALUES (385, 389, 'MK', 'Macedonia, the Former Yugoslav Republic of', 'ден', 'Skopje', 'MKD', 'Europe', 'EU', 'MKD', 'en');
INSERT INTO `wg_countries` VALUES (386, 261, 'MG', 'Madagascar', 'Ar', 'Antananarivo', 'MGA', 'Africa', 'AF', 'MDG', 'en');
INSERT INTO `wg_countries` VALUES (387, 265, 'MW', 'Malawi', 'MK', 'Lilongwe', 'MWK', 'Africa', 'AF', 'MWI', 'en');
INSERT INTO `wg_countries` VALUES (388, 60, 'MY', 'Malaysia', 'RM', 'Kuala Lumpur', 'MYR', 'Asia', 'AS', 'MYS', 'en');
INSERT INTO `wg_countries` VALUES (389, 960, 'MV', 'Maldives', 'Rf', 'Male', 'MVR', 'Asia', 'AS', 'MDV', 'en');
INSERT INTO `wg_countries` VALUES (390, 223, 'ML', 'Mali', 'CFA', 'Bamako', 'XOF', 'Africa', 'AF', 'MLI', 'en');
INSERT INTO `wg_countries` VALUES (391, 356, 'MT', 'Malta', '€', 'Valletta', 'EUR', 'Europe', 'EU', 'MLT', 'en');
INSERT INTO `wg_countries` VALUES (392, 692, 'MH', 'Marshall Islands', '$', 'Majuro', 'USD', 'Oceania', 'OC', 'MHL', 'en');
INSERT INTO `wg_countries` VALUES (393, 596, 'MQ', 'Martinique', '€', 'Fort-de-France', 'EUR', 'North America', 'NA', 'MTQ', 'en');
INSERT INTO `wg_countries` VALUES (394, 222, 'MR', 'Mauritania', 'MRU', 'Nouakchott', 'MRO', 'Africa', 'AF', 'MRT', 'en');
INSERT INTO `wg_countries` VALUES (395, 230, 'MU', 'Mauritius', '₨', 'Port Louis', 'MUR', 'Africa', 'AF', 'MUS', 'en');
INSERT INTO `wg_countries` VALUES (396, 269, 'YT', 'Mayotte', '€', 'Mamoudzou', 'EUR', 'Africa', 'AF', 'MYT', 'en');
INSERT INTO `wg_countries` VALUES (397, 52, 'MX', 'Mexico', '$', 'Mexico City', 'MXN', 'North America', 'NA', 'MEX', 'en');
INSERT INTO `wg_countries` VALUES (398, 691, 'FM', 'Micronesia, Federated States of', '$', 'Palikir', 'USD', 'Oceania', 'OC', 'FSM', 'en');
INSERT INTO `wg_countries` VALUES (399, 373, 'MD', 'Moldova, Republic of', 'L', 'Chisinau', 'MDL', 'Europe', 'EU', 'MDA', 'en');
INSERT INTO `wg_countries` VALUES (400, 377, 'MC', 'Monaco', '€', 'Monaco', 'EUR', 'Europe', 'EU', 'MCO', 'en');
INSERT INTO `wg_countries` VALUES (401, 976, 'MN', 'Mongolia', '₮', 'Ulan Bator', 'MNT', 'Asia', 'AS', 'MNG', 'en');
INSERT INTO `wg_countries` VALUES (402, 382, 'ME', 'Montenegro', '€', 'Podgorica', 'EUR', 'Europe', 'EU', 'MNE', 'en');
INSERT INTO `wg_countries` VALUES (403, 1664, 'MS', 'Montserrat', '$', 'Plymouth', 'XCD', 'North America', 'NA', 'MSR', 'en');
INSERT INTO `wg_countries` VALUES (404, 212, 'MA', 'Morocco', 'DH', 'Rabat', 'MAD', 'Africa', 'AF', 'MAR', 'en');
INSERT INTO `wg_countries` VALUES (405, 258, 'MZ', 'Mozambique', 'MT', 'Maputo', 'MZN', 'Africa', 'AF', 'MOZ', 'en');
INSERT INTO `wg_countries` VALUES (406, 95, 'MM', 'Myanmar', 'K', 'Nay Pyi Taw', 'MMK', 'Asia', 'AS', 'MMR', 'en');
INSERT INTO `wg_countries` VALUES (407, 264, 'NA', 'Namibia', '$', 'Windhoek', 'NAD', 'Africa', 'AF', 'NAM', 'en');
INSERT INTO `wg_countries` VALUES (408, 674, 'NR', 'Nauru', '$', 'Yaren', 'AUD', 'Oceania', 'OC', 'NRU', 'en');
INSERT INTO `wg_countries` VALUES (409, 977, 'NP', 'Nepal', '₨', 'Kathmandu', 'NPR', 'Asia', 'AS', 'NPL', 'en');
INSERT INTO `wg_countries` VALUES (410, 31, 'NL', 'Netherlands', '€', 'Amsterdam', 'EUR', 'Europe', 'EU', 'NLD', 'en');
INSERT INTO `wg_countries` VALUES (411, 599, 'AN', 'Netherlands Antilles', 'NAf', 'Willemstad', 'ANG', 'North America', 'NA', 'ANT', 'en');
INSERT INTO `wg_countries` VALUES (412, 687, 'NC', 'New Caledonia', '₣', 'Noumea', 'XPF', 'Oceania', 'OC', 'NCL', 'en');
INSERT INTO `wg_countries` VALUES (413, 64, 'NZ', 'New Zealand', '$', 'Wellington', 'NZD', 'Oceania', 'OC', 'NZL', 'en');
INSERT INTO `wg_countries` VALUES (414, 505, 'NI', 'Nicaragua', 'C$', 'Managua', 'NIO', 'North America', 'NA', 'NIC', 'en');
INSERT INTO `wg_countries` VALUES (415, 227, 'NE', 'Niger', 'CFA', 'Niamey', 'XOF', 'Africa', 'AF', 'NER', 'en');
INSERT INTO `wg_countries` VALUES (416, 234, 'NG', 'Nigeria', '₦', 'Abuja', 'NGN', 'Africa', 'AF', 'NGA', 'en');
INSERT INTO `wg_countries` VALUES (417, 683, 'NU', 'Niue', '$', 'Alofi', 'NZD', 'Oceania', 'OC', 'NIU', 'en');
INSERT INTO `wg_countries` VALUES (418, 672, 'NF', 'Norfolk Island', '$', 'Kingston', 'AUD', 'Oceania', 'OC', 'NFK', 'en');
INSERT INTO `wg_countries` VALUES (419, 1670, 'MP', 'Northern Mariana Islands', '$', 'Saipan', 'USD', 'Oceania', 'OC', 'MNP', 'en');
INSERT INTO `wg_countries` VALUES (420, 47, 'NO', 'Norway', 'kr', 'Oslo', 'NOK', 'Europe', 'EU', 'NOR', 'en');
INSERT INTO `wg_countries` VALUES (421, 968, 'OM', 'Oman', '.ع.ر', 'Muscat', 'OMR', 'Asia', 'AS', 'OMN', 'en');
INSERT INTO `wg_countries` VALUES (422, 92, 'PK', 'Pakistan', '₨', 'Islamabad', 'PKR', 'Asia', 'AS', 'PAK', 'en');
INSERT INTO `wg_countries` VALUES (423, 680, 'PW', 'Palau', '$', 'Melekeok', 'USD', 'Oceania', 'OC', 'PLW', 'en');
INSERT INTO `wg_countries` VALUES (424, 970, 'PS', 'Palestinian Territory, Occupied', '₪', 'East Jerusalem', 'ILS', 'Asia', 'AS', 'PSE', 'en');
INSERT INTO `wg_countries` VALUES (425, 507, 'PA', 'Panama', 'B/.', 'Panama City', 'PAB', 'North America', 'NA', 'PAN', 'en');
INSERT INTO `wg_countries` VALUES (426, 675, 'PG', 'Papua New Guinea', 'K', 'Port Moresby', 'PGK', 'Oceania', 'OC', 'PNG', 'en');
INSERT INTO `wg_countries` VALUES (427, 595, 'PY', 'Paraguay', '₲', 'Asuncion', 'PYG', 'South America', 'SA', 'PRY', 'en');
INSERT INTO `wg_countries` VALUES (428, 51, 'PE', 'Peru', 'S/.', 'Lima', 'PEN', 'South America', 'SA', 'PER', 'en');
INSERT INTO `wg_countries` VALUES (429, 63, 'PH', 'Philippines', '₱', 'Manila', 'PHP', 'Asia', 'AS', 'PHL', 'en');
INSERT INTO `wg_countries` VALUES (430, 64, 'PN', 'Pitcairn', '$', 'Adamstown', 'NZD', 'Oceania', 'OC', 'PCN', 'en');
INSERT INTO `wg_countries` VALUES (431, 48, 'PL', 'Poland', 'zł', 'Warsaw', 'PLN', 'Europe', 'EU', 'POL', 'en');
INSERT INTO `wg_countries` VALUES (432, 351, 'PT', 'Portugal', '€', 'Lisbon', 'EUR', 'Europe', 'EU', 'PRT', 'en');
INSERT INTO `wg_countries` VALUES (433, 1787, 'PR', 'Puerto Rico', '$', 'San Juan', 'USD', 'North America', 'NA', 'PRI', 'en');
INSERT INTO `wg_countries` VALUES (434, 974, 'QA', 'Qatar', 'ق.ر', 'Doha', 'QAR', 'Asia', 'AS', 'QAT', 'en');
INSERT INTO `wg_countries` VALUES (435, 262, 'RE', 'Reunion', '€', 'Saint-Denis', 'EUR', 'Africa', 'AF', 'REU', 'en');
INSERT INTO `wg_countries` VALUES (436, 40, 'RO', 'Romania', 'lei', 'Bucharest', 'RON', 'Europe', 'EU', 'ROM', 'en');
INSERT INTO `wg_countries` VALUES (437, 70, 'RU', 'Russian Federation', '₽', 'Moscow', 'RUB', 'Asia', 'AS', 'RUS', 'en');
INSERT INTO `wg_countries` VALUES (438, 250, 'RW', 'Rwanda', 'FRw', 'Kigali', 'RWF', 'Africa', 'AF', 'RWA', 'en');
INSERT INTO `wg_countries` VALUES (439, 590, 'BL', 'Saint Barthelemy', '€', 'Gustavia', 'EUR', 'North America', 'NA', 'BLM', 'en');
INSERT INTO `wg_countries` VALUES (440, 290, 'SH', 'Saint Helena', '£', 'Jamestown', 'SHP', 'Africa', 'AF', 'SHN', 'en');
INSERT INTO `wg_countries` VALUES (441, 1869, 'KN', 'Saint Kitts and Nevis', '$', 'Basseterre', 'XCD', 'North America', 'NA', 'KNA', 'en');
INSERT INTO `wg_countries` VALUES (442, 1758, 'LC', 'Saint Lucia', '$', 'Castries', 'XCD', 'North America', 'NA', 'LCA', 'en');
INSERT INTO `wg_countries` VALUES (443, 590, 'MF', 'Saint Martin', '€', 'Marigot', 'EUR', 'North America', 'NA', 'MAF', 'en');
INSERT INTO `wg_countries` VALUES (444, 508, 'PM', 'Saint Pierre and Miquelon', '€', 'Saint-Pierre', 'EUR', 'North America', 'NA', 'SPM', 'en');
INSERT INTO `wg_countries` VALUES (445, 1784, 'VC', 'Saint Vincent and the Grenadines', '$', 'Kingstown', 'XCD', 'North America', 'NA', 'VCT', 'en');
INSERT INTO `wg_countries` VALUES (446, 684, 'WS', 'Samoa', 'SAT', 'Apia', 'WST', 'Oceania', 'OC', 'WSM', 'en');
INSERT INTO `wg_countries` VALUES (447, 378, 'SM', 'San Marino', '€', 'San Marino', 'EUR', 'Europe', 'EU', 'SMR', 'en');
INSERT INTO `wg_countries` VALUES (448, 239, 'ST', 'Sao Tome and Principe', 'Db', 'Sao Tome', 'STD', 'Africa', 'AF', 'STP', 'en');
INSERT INTO `wg_countries` VALUES (449, 966, 'SA', 'Saudi Arabia', '﷼', 'Riyadh', 'SAR', 'Asia', 'AS', 'SAU', 'en');
INSERT INTO `wg_countries` VALUES (450, 221, 'SN', 'Senegal', 'CFA', 'Dakar', 'XOF', 'Africa', 'AF', 'SEN', 'en');
INSERT INTO `wg_countries` VALUES (451, 381, 'RS', 'Serbia', 'din', 'Belgrade', 'RSD', 'Europe', 'EU', 'SRB', 'en');
INSERT INTO `wg_countries` VALUES (452, 381, 'CS', 'Serbia and Montenegro', 'din', 'Belgrade', 'RSD', 'Europe', 'EU', 'SCG', 'en');
INSERT INTO `wg_countries` VALUES (453, 248, 'SC', 'Seychelles', 'SRe', 'Victoria', 'SCR', 'Africa', 'AF', 'SYC', 'en');
INSERT INTO `wg_countries` VALUES (454, 232, 'SL', 'Sierra Leone', 'Le', 'Freetown', 'SLL', 'Africa', 'AF', 'SLE', 'en');
INSERT INTO `wg_countries` VALUES (455, 65, 'SG', 'Singapore', '$', 'Singapur', 'SGD', 'Asia', 'AS', 'SGP', 'en');
INSERT INTO `wg_countries` VALUES (456, 1, 'SX', 'St Martin', 'ƒ', 'Philipsburg', 'ANG', 'North America', 'NA', 'SXM', 'en');
INSERT INTO `wg_countries` VALUES (457, 421, 'SK', 'Slovakia', '€', 'Bratislava', 'EUR', 'Europe', 'EU', 'SVK', 'en');
INSERT INTO `wg_countries` VALUES (458, 386, 'SI', 'Slovenia', '€', 'Ljubljana', 'EUR', 'Europe', 'EU', 'SVN', 'en');
INSERT INTO `wg_countries` VALUES (459, 677, 'SB', 'Solomon Islands', 'Si$', 'Honiara', 'SBD', 'Oceania', 'OC', 'SLB', 'en');
INSERT INTO `wg_countries` VALUES (460, 252, 'SO', 'Somalia', 'Sh.so.', 'Mogadishu', 'SOS', 'Africa', 'AF', 'SOM', 'en');
INSERT INTO `wg_countries` VALUES (461, 27, 'ZA', 'South Africa', 'R', 'Pretoria', 'ZAR', 'Africa', 'AF', 'ZAF', 'en');
INSERT INTO `wg_countries` VALUES (462, 500, 'GS', 'South Georgia and the South Sandwich Islands', '£', 'Grytviken', 'GBP', 'Antarctica', 'AN', 'SGS', 'en');
INSERT INTO `wg_countries` VALUES (463, 211, 'SS', 'South Sudan', '£', 'Juba', 'SSP', 'Africa', 'AF', 'SSD', 'en');
INSERT INTO `wg_countries` VALUES (464, 34, 'ES', 'Spain', '€', 'Madrid', 'EUR', 'Europe', 'EU', 'ESP', 'en');
INSERT INTO `wg_countries` VALUES (465, 94, 'LK', 'Sri Lanka', 'Rs', 'Colombo', 'LKR', 'Asia', 'AS', 'LKA', 'en');
INSERT INTO `wg_countries` VALUES (466, 249, 'SD', 'Sudan', '.س.ج', 'Khartoum', 'SDG', 'Africa', 'AF', 'SDN', 'en');
INSERT INTO `wg_countries` VALUES (467, 597, 'SR', 'Suriname', '$', 'Paramaribo', 'SRD', 'South America', 'SA', 'SUR', 'en');
INSERT INTO `wg_countries` VALUES (468, 47, 'SJ', 'Svalbard and Jan Mayen', 'kr', 'Longyearbyen', 'NOK', 'Europe', 'EU', 'SJM', 'en');
INSERT INTO `wg_countries` VALUES (469, 268, 'SZ', 'Swaziland', 'E', 'Mbabane', 'SZL', 'Africa', 'AF', 'SWZ', 'en');
INSERT INTO `wg_countries` VALUES (470, 46, 'SE', 'Sweden', 'kr', 'Stockholm', 'SEK', 'Europe', 'EU', 'SWE', 'en');
INSERT INTO `wg_countries` VALUES (471, 41, 'CH', 'Switzerland', 'CHf', 'Berne', 'CHF', 'Europe', 'EU', 'CHE', 'en');
INSERT INTO `wg_countries` VALUES (472, 963, 'SY', 'Syrian Arab Republic', 'LS', 'Damascus', 'SYP', 'Asia', 'AS', 'SYR', 'en');
INSERT INTO `wg_countries` VALUES (473, 886, 'TW', 'Taiwan, Province of China', '$', 'Taipei', 'TWD', 'Asia', 'AS', 'TWN', 'en');
INSERT INTO `wg_countries` VALUES (474, 992, 'TJ', 'Tajikistan', 'SM', 'Dushanbe', 'TJS', 'Asia', 'AS', 'TJK', 'en');
INSERT INTO `wg_countries` VALUES (475, 255, 'TZ', 'Tanzania, United Republic of', 'TSh', 'Dodoma', 'TZS', 'Africa', 'AF', 'TZA', 'en');
INSERT INTO `wg_countries` VALUES (476, 66, 'TH', 'Thailand', '฿', 'Bangkok', 'THB', 'Asia', 'AS', 'THA', 'en');
INSERT INTO `wg_countries` VALUES (477, 670, 'TL', 'Timor-Leste', '$', 'Dili', 'USD', 'Asia', 'AS', 'TLS', 'en');
INSERT INTO `wg_countries` VALUES (478, 228, 'TG', 'Togo', 'CFA', 'Lome', 'XOF', 'Africa', 'AF', 'TGO', 'en');
INSERT INTO `wg_countries` VALUES (479, 690, 'TK', 'Tokelau', '$', '', 'NZD', 'Oceania', 'OC', 'TKL', 'en');
INSERT INTO `wg_countries` VALUES (480, 676, 'TO', 'Tonga', '$', 'Nuku\'alofa', 'TOP', 'Oceania', 'OC', 'TON', 'en');
INSERT INTO `wg_countries` VALUES (481, 1868, 'TT', 'Trinidad and Tobago', '$', 'Port of Spain', 'TTD', 'North America', 'NA', 'TTO', 'en');
INSERT INTO `wg_countries` VALUES (482, 216, 'TN', 'Tunisia', 'ت.د', 'Tunis', 'TND', 'Africa', 'AF', 'TUN', 'en');
INSERT INTO `wg_countries` VALUES (483, 90, 'TR', 'Turkey', '₺', 'Ankara', 'TRY', 'Asia', 'AS', 'TUR', 'en');
INSERT INTO `wg_countries` VALUES (484, 7370, 'TM', 'Turkmenistan', 'T', 'Ashgabat', 'TMT', 'Asia', 'AS', 'TKM', 'en');
INSERT INTO `wg_countries` VALUES (485, 1649, 'TC', 'Turks and Caicos Islands', '$', 'Cockburn Town', 'USD', 'North America', 'NA', 'TCA', 'en');
INSERT INTO `wg_countries` VALUES (486, 688, 'TV', 'Tuvalu', '$', 'Funafuti', 'AUD', 'Oceania', 'OC', 'TUV', 'en');
INSERT INTO `wg_countries` VALUES (487, 256, 'UG', 'Uganda', 'USh', 'Kampala', 'UGX', 'Africa', 'AF', 'UGA', 'en');
INSERT INTO `wg_countries` VALUES (488, 380, 'UA', 'Ukraine', '₴', 'Kiev', 'UAH', 'Europe', 'EU', 'UKR', 'en');
INSERT INTO `wg_countries` VALUES (489, 971, 'AE', 'United Arab Emirates', 'إ.د', 'Abu Dhabi', 'AED', 'Asia', 'AS', 'ARE', 'en');
INSERT INTO `wg_countries` VALUES (490, 44, 'GB', 'United Kingdom', '£', 'London', 'GBP', 'Europe', 'EU', 'GBR', 'en');
INSERT INTO `wg_countries` VALUES (491, 1, 'US', 'United States', '$', 'Washington', 'USD', 'North America', 'NA', 'USA', 'en');
INSERT INTO `wg_countries` VALUES (492, 1, 'UM', 'United States Minor Outlying Islands', '$', '', 'USD', 'North America', 'NA', 'UMI', 'en');
INSERT INTO `wg_countries` VALUES (493, 598, 'UY', 'Uruguay', '$', 'Montevideo', 'UYU', 'South America', 'SA', 'URY', 'en');
INSERT INTO `wg_countries` VALUES (494, 998, 'UZ', 'Uzbekistan', 'лв', 'Tashkent', 'UZS', 'Asia', 'AS', 'UZB', 'en');
INSERT INTO `wg_countries` VALUES (495, 678, 'VU', 'Vanuatu', 'VT', 'Port Vila', 'VUV', 'Oceania', 'OC', 'VUT', 'en');
INSERT INTO `wg_countries` VALUES (496, 58, 'VE', 'Venezuela', 'Bs', 'Caracas', 'VEF', 'South America', 'SA', 'VEN', 'en');
INSERT INTO `wg_countries` VALUES (497, 84, 'VN', 'Viet Nam', '₫', 'Hanoi', 'VND', 'Asia', 'AS', 'VNM', 'en');
INSERT INTO `wg_countries` VALUES (498, 1284, 'VG', 'Virgin Islands, British', '$', 'Road Town', 'USD', 'North America', 'NA', 'VGB', 'en');
INSERT INTO `wg_countries` VALUES (499, 1340, 'VI', 'Virgin Islands, U.s.', '$', 'Charlotte Amalie', 'USD', 'North America', 'NA', 'VIR', 'en');
INSERT INTO `wg_countries` VALUES (500, 681, 'WF', 'Wallis and Futuna', '₣', 'Mata Utu', 'XPF', 'Oceania', 'OC', 'WLF', 'en');
INSERT INTO `wg_countries` VALUES (501, 212, 'EH', 'Western Sahara', 'MAD', 'El-Aaiun', 'MAD', 'Africa', 'AF', 'ESH', 'en');
INSERT INTO `wg_countries` VALUES (502, 967, 'YE', 'Yemen', '﷼', 'Sanaa', 'YER', 'Asia', 'AS', 'YEM', 'en');
INSERT INTO `wg_countries` VALUES (503, 260, 'ZM', 'Zambia', 'ZK', 'Lusaka', 'ZMW', 'Africa', 'AF', 'ZMB', 'en');
INSERT INTO `wg_countries` VALUES (504, 263, 'ZW', 'Zimbabwe', '$', 'Harare', 'ZWL', 'Africa', 'AF', 'ZWE', 'en');
INSERT INTO `wg_countries` VALUES (505, 93, 'AF', 'Afganistán', '؋', 'Kabul', 'AFN', 'Asia', 'AS', 'AFG', 'es');
INSERT INTO `wg_countries` VALUES (506, 358, 'AX', 'Islas Aland', '€', 'Mariehamn', 'EUR', 'Europe', 'EU', 'ALA', 'es');
INSERT INTO `wg_countries` VALUES (507, 355, 'AL', 'Albania', 'Lek', 'Tirana', 'ALL', 'Europe', 'EU', 'ALB', 'es');
INSERT INTO `wg_countries` VALUES (508, 213, 'DZ', 'Argelia', 'دج', 'Algiers', 'DZD', 'Africa', 'AF', 'DZA', 'es');
INSERT INTO `wg_countries` VALUES (509, 1684, 'AS', 'Samoa Americana', '$', 'Pago Pago', 'USD', 'Oceania', 'OC', 'ASM', 'es');
INSERT INTO `wg_countries` VALUES (510, 376, 'AD', 'Andorra', '€', 'Andorra la Vella', 'EUR', 'Europe', 'EU', 'AND', 'es');
INSERT INTO `wg_countries` VALUES (511, 244, 'AO', 'Angola', 'Kz', 'Luanda', 'AOA', 'Africa', 'AF', 'AGO', 'es');
INSERT INTO `wg_countries` VALUES (512, 1264, 'AI', 'Anguila', '$', 'The Valley', 'XCD', 'North America', 'NA', 'AIA', 'es');
INSERT INTO `wg_countries` VALUES (513, 672, 'AQ', 'Antártida', '$', 'Antarctica', 'AAD', 'Antarctica', 'AN', 'ATA', 'es');
INSERT INTO `wg_countries` VALUES (514, 1268, 'AG', 'Antigua y Barbuda', '$', 'St. John\'s', 'XCD', 'North America', 'NA', 'ATG', 'es');
INSERT INTO `wg_countries` VALUES (515, 54, 'AR', 'Argentina', '$', 'Buenos Aires', 'ARS', 'South America', 'SA', 'ARG', 'es');
INSERT INTO `wg_countries` VALUES (516, 374, 'AM', 'Armenia', '֏', 'Yerevan', 'AMD', 'Asia', 'AS', 'ARM', 'es');
INSERT INTO `wg_countries` VALUES (517, 297, 'AW', 'Aruba', 'ƒ', 'Oranjestad', 'AWG', 'North America', 'NA', 'ABW', 'es');
INSERT INTO `wg_countries` VALUES (518, 61, 'AU', 'Australia', '$', 'Canberra', 'AUD', 'Oceania', 'OC', 'AUS', 'es');
INSERT INTO `wg_countries` VALUES (519, 43, 'AT', 'Austria', '€', 'Vienna', 'EUR', 'Europe', 'EU', 'AUT', 'es');
INSERT INTO `wg_countries` VALUES (520, 994, 'AZ', 'Azerbaiyán', 'm', 'Baku', 'AZN', 'Asia', 'AS', 'AZE', 'es');
INSERT INTO `wg_countries` VALUES (521, 1242, 'BS', 'Bahamas', 'B$', 'Nassau', 'BSD', 'North America', 'NA', 'BHS', 'es');
INSERT INTO `wg_countries` VALUES (522, 973, 'BH', 'Bahréin', '.د.ب', 'Manama', 'BHD', 'Asia', 'AS', 'BHR', 'es');
INSERT INTO `wg_countries` VALUES (523, 880, 'BD', 'Bangladesh', '৳', 'Dhaka', 'BDT', 'Asia', 'AS', 'BGD', 'es');
INSERT INTO `wg_countries` VALUES (524, 1246, 'BB', 'Barbados', 'Bds$', 'Bridgetown', 'BBD', 'North America', 'NA', 'BRB', 'es');
INSERT INTO `wg_countries` VALUES (525, 375, 'BY', 'Bielorrusia', 'Br', 'Minsk', 'BYN', 'Europe', 'EU', 'BLR', 'es');
INSERT INTO `wg_countries` VALUES (526, 32, 'BE', 'Bélgica', '€', 'Brussels', 'EUR', 'Europe', 'EU', 'BEL', 'es');
INSERT INTO `wg_countries` VALUES (527, 501, 'BZ', 'Belice', '$', 'Belmopan', 'BZD', 'North America', 'NA', 'BLZ', 'es');
INSERT INTO `wg_countries` VALUES (528, 229, 'BJ', 'Benin', 'CFA', 'Porto-Novo', 'XOF', 'Africa', 'AF', 'BEN', 'es');
INSERT INTO `wg_countries` VALUES (529, 1441, 'BM', 'islas Bermudas', '$', 'Hamilton', 'BMD', 'North America', 'NA', 'BMU', 'es');
INSERT INTO `wg_countries` VALUES (530, 975, 'BT', 'Bután', 'Nu.', 'Thimphu', 'BTN', 'Asia', 'AS', 'BTN', 'es');
INSERT INTO `wg_countries` VALUES (531, 591, 'BO', 'Bolivia', 'Bs.', 'Sucre', 'BOB', 'South America', 'SA', 'BOL', 'es');
INSERT INTO `wg_countries` VALUES (532, 599, 'BQ', 'Bonaire, Sint Eustatius y Saba', '$', 'Kralendijk', 'USD', 'North America', 'NA', 'BES', 'es');
INSERT INTO `wg_countries` VALUES (533, 387, 'BA', 'Bosnia y Herzegovina', 'KM', 'Sarajevo', 'BAM', 'Europe', 'EU', 'BIH', 'es');
INSERT INTO `wg_countries` VALUES (534, 267, 'BW', 'Botswana', 'P', 'Gaborone', 'BWP', 'Africa', 'AF', 'BWA', 'es');
INSERT INTO `wg_countries` VALUES (535, 55, 'BV', 'Isla Bouvet', 'kr', '', 'NOK', 'Antarctica', 'AN', 'BVT', 'es');
INSERT INTO `wg_countries` VALUES (536, 55, 'BR', 'Brasil', 'R$', 'Brasilia', 'BRL', 'South America', 'SA', 'BRA', 'es');
INSERT INTO `wg_countries` VALUES (537, 246, 'IO', 'Territorio Británico del Océano Índico', '$', 'Diego Garcia', 'USD', 'Asia', 'AS', 'IOT', 'es');
INSERT INTO `wg_countries` VALUES (538, 673, 'BN', 'Brunei Darussalam', 'B$', 'Bandar Seri Begawan', 'BND', 'Asia', 'AS', 'BRN', 'es');
INSERT INTO `wg_countries` VALUES (539, 359, 'BG', 'Bulgaria', 'Лв.', 'Sofia', 'BGN', 'Europe', 'EU', 'BGR', 'es');
INSERT INTO `wg_countries` VALUES (540, 226, 'BF', 'Burkina Faso', 'CFA', 'Ouagadougou', 'XOF', 'Africa', 'AF', 'BFA', 'es');
INSERT INTO `wg_countries` VALUES (541, 257, 'BI', 'Burundi', 'FBu', 'Bujumbura', 'BIF', 'Africa', 'AF', 'BDI', 'es');
INSERT INTO `wg_countries` VALUES (542, 855, 'KH', 'Camboya', 'KHR', 'Phnom Penh', 'KHR', 'Asia', 'AS', 'KHM', 'es');
INSERT INTO `wg_countries` VALUES (543, 237, 'CM', 'Camerún', 'FCFA', 'Yaounde', 'XAF', 'Africa', 'AF', 'CMR', 'es');
INSERT INTO `wg_countries` VALUES (544, 1, 'CA', 'Canadá', '$', 'Ottawa', 'CAD', 'North America', 'NA', 'CAN', 'es');
INSERT INTO `wg_countries` VALUES (545, 238, 'CV', 'Cabo Verde', '$', 'Praia', 'CVE', 'Africa', 'AF', 'CPV', 'es');
INSERT INTO `wg_countries` VALUES (546, 1345, 'KY', 'Islas Caimán', '$', 'George Town', 'KYD', 'North America', 'NA', 'CYM', 'es');
INSERT INTO `wg_countries` VALUES (547, 236, 'CF', 'República Centroafricana', 'FCFA', 'Bangui', 'XAF', 'Africa', 'AF', 'CAF', 'es');
INSERT INTO `wg_countries` VALUES (548, 235, 'TD', 'Chad', 'FCFA', 'N\'Djamena', 'XAF', 'Africa', 'AF', 'TCD', 'es');
INSERT INTO `wg_countries` VALUES (549, 56, 'CL', 'Chile', '$', 'Santiago', 'CLP', 'South America', 'SA', 'CHL', 'es');
INSERT INTO `wg_countries` VALUES (550, 86, 'CN', 'porcelana', '¥', 'Beijing', 'CNY', 'Asia', 'AS', 'CHN', 'es');
INSERT INTO `wg_countries` VALUES (551, 61, 'CX', 'Isla de Navidad', '$', 'Flying Fish Cove', 'AUD', 'Asia', 'AS', 'CXR', 'es');
INSERT INTO `wg_countries` VALUES (552, 672, 'CC', 'Islas Cocos (Keeling)', '$', 'West Island', 'AUD', 'Asia', 'AS', 'CCK', 'es');
INSERT INTO `wg_countries` VALUES (553, 57, 'CO', 'Colombia', '$', 'Bogota', 'COP', 'South America', 'SA', 'COL', 'es');
INSERT INTO `wg_countries` VALUES (554, 269, 'KM', 'Comoras', 'CF', 'Moroni', 'KMF', 'Africa', 'AF', 'COM', 'es');
INSERT INTO `wg_countries` VALUES (555, 242, 'CG', 'Congo', 'FC', 'Brazzaville', 'XAF', 'Africa', 'AF', 'COG', 'es');
INSERT INTO `wg_countries` VALUES (556, 242, 'CD', 'Congo, República Democrática del Congo', 'FC', 'Kinshasa', 'CDF', 'Africa', 'AF', 'COD', 'es');
INSERT INTO `wg_countries` VALUES (557, 682, 'CK', 'Islas Cook', '$', 'Avarua', 'NZD', 'Oceania', 'OC', 'COK', 'es');
INSERT INTO `wg_countries` VALUES (558, 506, 'CR', 'Costa Rica', '₡', 'San Jose', 'CRC', 'North America', 'NA', 'CRI', 'es');
INSERT INTO `wg_countries` VALUES (559, 225, 'CI', 'Costa de Marfil', 'CFA', 'Yamoussoukro', 'XOF', 'Africa', 'AF', 'CIV', 'es');
INSERT INTO `wg_countries` VALUES (560, 385, 'HR', 'Croacia', 'kn', 'Zagreb', 'HRK', 'Europe', 'EU', 'HRV', 'es');
INSERT INTO `wg_countries` VALUES (561, 53, 'CU', 'Cuba', '$', 'Havana', 'CUP', 'North America', 'NA', 'CUB', 'es');
INSERT INTO `wg_countries` VALUES (562, 599, 'CW', 'Curazao', 'ƒ', 'Willemstad', 'ANG', 'North America', 'NA', 'CUW', 'es');
INSERT INTO `wg_countries` VALUES (563, 357, 'CY', 'Chipre', '€', 'Nicosia', 'EUR', 'Asia', 'AS', 'CYP', 'es');
INSERT INTO `wg_countries` VALUES (564, 420, 'CZ', 'Republica checa', 'Kč', 'Prague', 'CZK', 'Europe', 'EU', 'CZE', 'es');
INSERT INTO `wg_countries` VALUES (565, 45, 'DK', 'Dinamarca', 'Kr.', 'Copenhagen', 'DKK', 'Europe', 'EU', 'DNK', 'es');
INSERT INTO `wg_countries` VALUES (566, 253, 'DJ', 'Djibouti', 'Fdj', 'Djibouti', 'DJF', 'Africa', 'AF', 'DJI', 'es');
INSERT INTO `wg_countries` VALUES (567, 1767, 'DM', 'Dominica', '$', 'Roseau', 'XCD', 'North America', 'NA', 'DMA', 'es');
INSERT INTO `wg_countries` VALUES (568, 1809, 'DO', 'República Dominicana', '$', 'Santo Domingo', 'DOP', 'North America', 'NA', 'DOM', 'es');
INSERT INTO `wg_countries` VALUES (569, 593, 'EC', 'Ecuador', '$', 'Quito', 'USD', 'South America', 'SA', 'ECU', 'es');
INSERT INTO `wg_countries` VALUES (570, 20, 'EG', 'Egipto', 'ج.م', 'Cairo', 'EGP', 'Africa', 'AF', 'EGY', 'es');
INSERT INTO `wg_countries` VALUES (571, 503, 'SV', 'El Salvador', '$', 'San Salvador', 'USD', 'North America', 'NA', 'SLV', 'es');
INSERT INTO `wg_countries` VALUES (572, 240, 'GQ', 'Guinea Ecuatorial', 'FCFA', 'Malabo', 'XAF', 'Africa', 'AF', 'GNQ', 'es');
INSERT INTO `wg_countries` VALUES (573, 291, 'ER', 'Eritrea', 'Nfk', 'Asmara', 'ERN', 'Africa', 'AF', 'ERI', 'es');
INSERT INTO `wg_countries` VALUES (574, 372, 'EE', 'Estonia', '€', 'Tallinn', 'EUR', 'Europe', 'EU', 'EST', 'es');
INSERT INTO `wg_countries` VALUES (575, 251, 'ET', 'Etiopía', 'Nkf', 'Addis Ababa', 'ETB', 'Africa', 'AF', 'ETH', 'es');
INSERT INTO `wg_countries` VALUES (576, 500, 'FK', 'Islas Falkland (Malvinas)', '£', 'Stanley', 'FKP', 'South America', 'SA', 'FLK', 'es');
INSERT INTO `wg_countries` VALUES (577, 298, 'FO', 'Islas Faroe', 'Kr.', 'Torshavn', 'DKK', 'Europe', 'EU', 'FRO', 'es');
INSERT INTO `wg_countries` VALUES (578, 679, 'FJ', 'Fiyi', 'FJ$', 'Suva', 'FJD', 'Oceania', 'OC', 'FJI', 'es');
INSERT INTO `wg_countries` VALUES (579, 358, 'FI', 'Finlandia', '€', 'Helsinki', 'EUR', 'Europe', 'EU', 'FIN', 'es');
INSERT INTO `wg_countries` VALUES (580, 33, 'FR', 'Francia', '€', 'Paris', 'EUR', 'Europe', 'EU', 'FRA', 'es');
INSERT INTO `wg_countries` VALUES (581, 594, 'GF', 'Guayana Francesa', '€', 'Cayenne', 'EUR', 'South America', 'SA', 'GUF', 'es');
INSERT INTO `wg_countries` VALUES (582, 689, 'PF', 'Polinesia francés', '₣', 'Papeete', 'XPF', 'Oceania', 'OC', 'PYF', 'es');
INSERT INTO `wg_countries` VALUES (583, 262, 'TF', 'Territorios Franceses del Sur', '€', 'Port-aux-Francais', 'EUR', 'Antarctica', 'AN', 'ATF', 'es');
INSERT INTO `wg_countries` VALUES (584, 241, 'GA', 'Gabón', 'FCFA', 'Libreville', 'XAF', 'Africa', 'AF', 'GAB', 'es');
INSERT INTO `wg_countries` VALUES (585, 220, 'GM', 'Gambia', 'D', 'Banjul', 'GMD', 'Africa', 'AF', 'GMB', 'es');
INSERT INTO `wg_countries` VALUES (586, 995, 'GE', 'Georgia', 'ლ', 'Tbilisi', 'GEL', 'Asia', 'AS', 'GEO', 'es');
INSERT INTO `wg_countries` VALUES (587, 49, 'DE', 'Alemania', '€', 'Berlin', 'EUR', 'Europe', 'EU', 'DEU', 'es');
INSERT INTO `wg_countries` VALUES (588, 233, 'GH', 'Ghana', 'GH₵', 'Accra', 'GHS', 'Africa', 'AF', 'GHA', 'es');
INSERT INTO `wg_countries` VALUES (589, 350, 'GI', 'Gibraltar', '£', 'Gibraltar', 'GIP', 'Europe', 'EU', 'GIB', 'es');
INSERT INTO `wg_countries` VALUES (590, 30, 'GR', 'Grecia', '€', 'Athens', 'EUR', 'Europe', 'EU', 'GRC', 'es');
INSERT INTO `wg_countries` VALUES (591, 299, 'GL', 'Groenlandia', 'Kr.', 'Nuuk', 'DKK', 'North America', 'NA', 'GRL', 'es');
INSERT INTO `wg_countries` VALUES (592, 1473, 'GD', 'Granada', '$', 'St. George\'s', 'XCD', 'North America', 'NA', 'GRD', 'es');
INSERT INTO `wg_countries` VALUES (593, 590, 'GP', 'Guadalupe', '€', 'Basse-Terre', 'EUR', 'North America', 'NA', 'GLP', 'es');
INSERT INTO `wg_countries` VALUES (594, 1671, 'GU', 'Guam', '$', 'Hagatna', 'USD', 'Oceania', 'OC', 'GUM', 'es');
INSERT INTO `wg_countries` VALUES (595, 502, 'GT', 'Guatemala', 'Q', 'Guatemala City', 'GTQ', 'North America', 'NA', 'GTM', 'es');
INSERT INTO `wg_countries` VALUES (596, 44, 'GG', 'Guernsey', '£', 'St Peter Port', 'GBP', 'Europe', 'EU', 'GGY', 'es');
INSERT INTO `wg_countries` VALUES (597, 224, 'GN', 'Guinea', 'FG', 'Conakry', 'GNF', 'Africa', 'AF', 'GIN', 'es');
INSERT INTO `wg_countries` VALUES (598, 245, 'GW', 'Guinea-Bissau', 'CFA', 'Bissau', 'XOF', 'Africa', 'AF', 'GNB', 'es');
INSERT INTO `wg_countries` VALUES (599, 592, 'GY', 'Guayana', '$', 'Georgetown', 'GYD', 'South America', 'SA', 'GUY', 'es');
INSERT INTO `wg_countries` VALUES (600, 509, 'HT', 'Haití', 'G', 'Port-au-Prince', 'HTG', 'North America', 'NA', 'HTI', 'es');
INSERT INTO `wg_countries` VALUES (601, 0, 'HM', 'Islas Heard y McDonald', '$', '', 'AUD', 'Antarctica', 'AN', 'HMD', 'es');
INSERT INTO `wg_countries` VALUES (602, 39, 'VA', 'Santa Sede (Estado de la Ciudad del Vaticano)', '€', 'Vatican City', 'EUR', 'Europe', 'EU', 'VAT', 'es');
INSERT INTO `wg_countries` VALUES (603, 504, 'HN', 'Honduras', 'L', 'Tegucigalpa', 'HNL', 'North America', 'NA', 'HND', 'es');
INSERT INTO `wg_countries` VALUES (604, 852, 'HK', 'Hong Kong', '$', 'Hong Kong', 'HKD', 'Asia', 'AS', 'HKG', 'es');
INSERT INTO `wg_countries` VALUES (605, 36, 'HU', 'Hungría', 'Ft', 'Budapest', 'HUF', 'Europe', 'EU', 'HUN', 'es');
INSERT INTO `wg_countries` VALUES (606, 354, 'IS', 'Islandia', 'kr', 'Reykjavik', 'ISK', 'Europe', 'EU', 'ISL', 'es');
INSERT INTO `wg_countries` VALUES (607, 91, 'IN', 'India', '₹', 'New Delhi', 'INR', 'Asia', 'AS', 'IND', 'es');
INSERT INTO `wg_countries` VALUES (608, 62, 'ID', 'Indonesia', 'Rp', 'Jakarta', 'IDR', 'Asia', 'AS', 'IDN', 'es');
INSERT INTO `wg_countries` VALUES (609, 98, 'IR', 'Irán (República Islámica de', '﷼', 'Tehran', 'IRR', 'Asia', 'AS', 'IRN', 'es');
INSERT INTO `wg_countries` VALUES (610, 964, 'IQ', 'Irak', 'د.ع', 'Baghdad', 'IQD', 'Asia', 'AS', 'IRQ', 'es');
INSERT INTO `wg_countries` VALUES (611, 353, 'IE', 'Irlanda', '€', 'Dublin', 'EUR', 'Europe', 'EU', 'IRL', 'es');
INSERT INTO `wg_countries` VALUES (612, 44, 'IM', 'Isla del hombre', '£', 'Douglas, Isle of Man', 'GBP', 'Europe', 'EU', 'IMN', 'es');
INSERT INTO `wg_countries` VALUES (613, 972, 'IL', 'Israel', '₪', 'Jerusalem', 'ILS', 'Asia', 'AS', 'ISR', 'es');
INSERT INTO `wg_countries` VALUES (614, 39, 'IT', 'Italia', '€', 'Rome', 'EUR', 'Europe', 'EU', 'ITA', 'es');
INSERT INTO `wg_countries` VALUES (615, 1876, 'JM', 'Jamaica', 'J$', 'Kingston', 'JMD', 'North America', 'NA', 'JAM', 'es');
INSERT INTO `wg_countries` VALUES (616, 81, 'JP', 'Japón', '¥', 'Tokyo', 'JPY', 'Asia', 'AS', 'JPN', 'es');
INSERT INTO `wg_countries` VALUES (617, 44, 'JE', 'Jersey', '£', 'Saint Helier', 'GBP', 'Europe', 'EU', 'JEY', 'es');
INSERT INTO `wg_countries` VALUES (618, 962, 'JO', 'Jordán', 'ا.د', 'Amman', 'JOD', 'Asia', 'AS', 'JOR', 'es');
INSERT INTO `wg_countries` VALUES (619, 7, 'KZ', 'Kazajstán', 'лв', 'Astana', 'KZT', 'Asia', 'AS', 'KAZ', 'es');
INSERT INTO `wg_countries` VALUES (620, 254, 'KE', 'Kenia', 'KSh', 'Nairobi', 'KES', 'Africa', 'AF', 'KEN', 'es');
INSERT INTO `wg_countries` VALUES (621, 686, 'KI', 'Kiribati', '$', 'Tarawa', 'AUD', 'Oceania', 'OC', 'KIR', 'es');
INSERT INTO `wg_countries` VALUES (622, 850, 'KP', 'República de Corea, Popular Democrática de', '₩', 'Pyongyang', 'KPW', 'Asia', 'AS', 'PRK', 'es');
INSERT INTO `wg_countries` VALUES (623, 82, 'KR', 'Corea, república de', '₩', 'Seoul', 'KRW', 'Asia', 'AS', 'KOR', 'es');
INSERT INTO `wg_countries` VALUES (624, 381, 'XK', 'Kosovo', '€', 'Pristina', 'EUR', 'Europe', 'EU', 'XKX', 'es');
INSERT INTO `wg_countries` VALUES (625, 965, 'KW', 'Kuwait', 'ك.د', 'Kuwait City', 'KWD', 'Asia', 'AS', 'KWT', 'es');
INSERT INTO `wg_countries` VALUES (626, 996, 'KG', 'Kirguistán', 'лв', 'Bishkek', 'KGS', 'Asia', 'AS', 'KGZ', 'es');
INSERT INTO `wg_countries` VALUES (627, 856, 'LA', 'República Democrática Popular Lao', '₭', 'Vientiane', 'LAK', 'Asia', 'AS', 'LAO', 'es');
INSERT INTO `wg_countries` VALUES (628, 371, 'LV', 'Letonia', '€', 'Riga', 'EUR', 'Europe', 'EU', 'LVA', 'es');
INSERT INTO `wg_countries` VALUES (629, 961, 'LB', 'Líbano', '£', 'Beirut', 'LBP', 'Asia', 'AS', 'LBN', 'es');
INSERT INTO `wg_countries` VALUES (630, 266, 'LS', 'Lesoto', 'L', 'Maseru', 'LSL', 'Africa', 'AF', 'LSO', 'es');
INSERT INTO `wg_countries` VALUES (631, 231, 'LR', 'Liberia', '$', 'Monrovia', 'LRD', 'Africa', 'AF', 'LBR', 'es');
INSERT INTO `wg_countries` VALUES (632, 218, 'LY', 'Jamahiriya Arabe Libia', 'د.ل', 'Tripolis', 'LYD', 'Africa', 'AF', 'LBY', 'es');
INSERT INTO `wg_countries` VALUES (633, 423, 'LI', 'Liechtenstein', 'CHf', 'Vaduz', 'CHF', 'Europe', 'EU', 'LIE', 'es');
INSERT INTO `wg_countries` VALUES (634, 370, 'LT', 'Lituania', '€', 'Vilnius', 'EUR', 'Europe', 'EU', 'LTU', 'es');
INSERT INTO `wg_countries` VALUES (635, 352, 'LU', 'Luxemburgo', '€', 'Luxembourg', 'EUR', 'Europe', 'EU', 'LUX', 'es');
INSERT INTO `wg_countries` VALUES (636, 853, 'MO', 'Macao', '$', 'Macao', 'MOP', 'Asia', 'AS', 'MAC', 'es');
INSERT INTO `wg_countries` VALUES (637, 389, 'MK', 'Macedonia, la ex República Yugoslava de', 'ден', 'Skopje', 'MKD', 'Europe', 'EU', 'MKD', 'es');
INSERT INTO `wg_countries` VALUES (638, 261, 'MG', 'Madagascar', 'Ar', 'Antananarivo', 'MGA', 'Africa', 'AF', 'MDG', 'es');
INSERT INTO `wg_countries` VALUES (639, 265, 'MW', 'Malawi', 'MK', 'Lilongwe', 'MWK', 'Africa', 'AF', 'MWI', 'es');
INSERT INTO `wg_countries` VALUES (640, 60, 'MY', 'Malasia', 'RM', 'Kuala Lumpur', 'MYR', 'Asia', 'AS', 'MYS', 'es');
INSERT INTO `wg_countries` VALUES (641, 960, 'MV', 'Maldivas', 'Rf', 'Male', 'MVR', 'Asia', 'AS', 'MDV', 'es');
INSERT INTO `wg_countries` VALUES (642, 223, 'ML', 'Mali', 'CFA', 'Bamako', 'XOF', 'Africa', 'AF', 'MLI', 'es');
INSERT INTO `wg_countries` VALUES (643, 356, 'MT', 'Malta', '€', 'Valletta', 'EUR', 'Europe', 'EU', 'MLT', 'es');
INSERT INTO `wg_countries` VALUES (644, 692, 'MH', 'Islas Marshall', '$', 'Majuro', 'USD', 'Oceania', 'OC', 'MHL', 'es');
INSERT INTO `wg_countries` VALUES (645, 596, 'MQ', 'Martinica', '€', 'Fort-de-France', 'EUR', 'North America', 'NA', 'MTQ', 'es');
INSERT INTO `wg_countries` VALUES (646, 222, 'MR', 'Mauritania', 'MRU', 'Nouakchott', 'MRO', 'Africa', 'AF', 'MRT', 'es');
INSERT INTO `wg_countries` VALUES (647, 230, 'MU', 'Mauricio', '₨', 'Port Louis', 'MUR', 'Africa', 'AF', 'MUS', 'es');
INSERT INTO `wg_countries` VALUES (648, 269, 'YT', 'Mayotte', '€', 'Mamoudzou', 'EUR', 'Africa', 'AF', 'MYT', 'es');
INSERT INTO `wg_countries` VALUES (649, 52, 'MX', 'México', '$', 'Mexico City', 'MXN', 'North America', 'NA', 'MEX', 'es');
INSERT INTO `wg_countries` VALUES (650, 691, 'FM', 'Micronesia, Estados Federados de', '$', 'Palikir', 'USD', 'Oceania', 'OC', 'FSM', 'es');
INSERT INTO `wg_countries` VALUES (651, 373, 'MD', 'Moldavia, República de', 'L', 'Chisinau', 'MDL', 'Europe', 'EU', 'MDA', 'es');
INSERT INTO `wg_countries` VALUES (652, 377, 'MC', 'Mónaco', '€', 'Monaco', 'EUR', 'Europe', 'EU', 'MCO', 'es');
INSERT INTO `wg_countries` VALUES (653, 976, 'MN', 'Mongolia', '₮', 'Ulan Bator', 'MNT', 'Asia', 'AS', 'MNG', 'es');
INSERT INTO `wg_countries` VALUES (654, 382, 'ME', 'Montenegro', '€', 'Podgorica', 'EUR', 'Europe', 'EU', 'MNE', 'es');
INSERT INTO `wg_countries` VALUES (655, 1664, 'MS', 'Montserrat', '$', 'Plymouth', 'XCD', 'North America', 'NA', 'MSR', 'es');
INSERT INTO `wg_countries` VALUES (656, 212, 'MA', 'Marruecos', 'DH', 'Rabat', 'MAD', 'Africa', 'AF', 'MAR', 'es');
INSERT INTO `wg_countries` VALUES (657, 258, 'MZ', 'Mozambique', 'MT', 'Maputo', 'MZN', 'Africa', 'AF', 'MOZ', 'es');
INSERT INTO `wg_countries` VALUES (658, 95, 'MM', 'Myanmar', 'K', 'Nay Pyi Taw', 'MMK', 'Asia', 'AS', 'MMR', 'es');
INSERT INTO `wg_countries` VALUES (659, 264, 'NA', 'Namibia', '$', 'Windhoek', 'NAD', 'Africa', 'AF', 'NAM', 'es');
INSERT INTO `wg_countries` VALUES (660, 674, 'NR', 'Nauru', '$', 'Yaren', 'AUD', 'Oceania', 'OC', 'NRU', 'es');
INSERT INTO `wg_countries` VALUES (661, 977, 'NP', 'Nepal', '₨', 'Kathmandu', 'NPR', 'Asia', 'AS', 'NPL', 'es');
INSERT INTO `wg_countries` VALUES (662, 31, 'NL', 'Países Bajos', '€', 'Amsterdam', 'EUR', 'Europe', 'EU', 'NLD', 'es');
INSERT INTO `wg_countries` VALUES (663, 599, 'AN', 'Antillas Holandesas', 'NAf', 'Willemstad', 'ANG', 'North America', 'NA', 'ANT', 'es');
INSERT INTO `wg_countries` VALUES (664, 687, 'NC', 'Nueva Caledonia', '₣', 'Noumea', 'XPF', 'Oceania', 'OC', 'NCL', 'es');
INSERT INTO `wg_countries` VALUES (665, 64, 'NZ', 'Nueva Zelanda', '$', 'Wellington', 'NZD', 'Oceania', 'OC', 'NZL', 'es');
INSERT INTO `wg_countries` VALUES (666, 505, 'NI', 'Nicaragua', 'C$', 'Managua', 'NIO', 'North America', 'NA', 'NIC', 'es');
INSERT INTO `wg_countries` VALUES (667, 227, 'NE', 'Níger', 'CFA', 'Niamey', 'XOF', 'Africa', 'AF', 'NER', 'es');
INSERT INTO `wg_countries` VALUES (668, 234, 'NG', 'Nigeria', '₦', 'Abuja', 'NGN', 'Africa', 'AF', 'NGA', 'es');
INSERT INTO `wg_countries` VALUES (669, 683, 'NU', 'Niue', '$', 'Alofi', 'NZD', 'Oceania', 'OC', 'NIU', 'es');
INSERT INTO `wg_countries` VALUES (670, 672, 'NF', 'Isla Norfolk', '$', 'Kingston', 'AUD', 'Oceania', 'OC', 'NFK', 'es');
INSERT INTO `wg_countries` VALUES (671, 1670, 'MP', 'Islas Marianas del Norte', '$', 'Saipan', 'USD', 'Oceania', 'OC', 'MNP', 'es');
INSERT INTO `wg_countries` VALUES (672, 47, 'NO', 'Noruega', 'kr', 'Oslo', 'NOK', 'Europe', 'EU', 'NOR', 'es');
INSERT INTO `wg_countries` VALUES (673, 968, 'OM', 'Omán', '.ع.ر', 'Muscat', 'OMR', 'Asia', 'AS', 'OMN', 'es');
INSERT INTO `wg_countries` VALUES (674, 92, 'PK', 'Pakistán', '₨', 'Islamabad', 'PKR', 'Asia', 'AS', 'PAK', 'es');
INSERT INTO `wg_countries` VALUES (675, 680, 'PW', 'Palau', '$', 'Melekeok', 'USD', 'Oceania', 'OC', 'PLW', 'es');
INSERT INTO `wg_countries` VALUES (676, 970, 'PS', 'Territorio Palestino, Ocupado', '₪', 'East Jerusalem', 'ILS', 'Asia', 'AS', 'PSE', 'es');
INSERT INTO `wg_countries` VALUES (677, 507, 'PA', 'Panamá', 'B/.', 'Panama City', 'PAB', 'North America', 'NA', 'PAN', 'es');
INSERT INTO `wg_countries` VALUES (678, 675, 'PG', 'Papúa Nueva Guinea', 'K', 'Port Moresby', 'PGK', 'Oceania', 'OC', 'PNG', 'es');
INSERT INTO `wg_countries` VALUES (679, 595, 'PY', 'Paraguay', '₲', 'Asuncion', 'PYG', 'South America', 'SA', 'PRY', 'es');
INSERT INTO `wg_countries` VALUES (680, 51, 'PE', 'Perú', 'S/.', 'Lima', 'PEN', 'South America', 'SA', 'PER', 'es');
INSERT INTO `wg_countries` VALUES (681, 63, 'PH', 'Filipinas', '₱', 'Manila', 'PHP', 'Asia', 'AS', 'PHL', 'es');
INSERT INTO `wg_countries` VALUES (682, 64, 'PN', 'Pitcairn', '$', 'Adamstown', 'NZD', 'Oceania', 'OC', 'PCN', 'es');
INSERT INTO `wg_countries` VALUES (683, 48, 'PL', 'Polonia', 'zł', 'Warsaw', 'PLN', 'Europe', 'EU', 'POL', 'es');
INSERT INTO `wg_countries` VALUES (684, 351, 'PT', 'Portugal', '€', 'Lisbon', 'EUR', 'Europe', 'EU', 'PRT', 'es');
INSERT INTO `wg_countries` VALUES (685, 1787, 'PR', 'Puerto Rico', '$', 'San Juan', 'USD', 'North America', 'NA', 'PRI', 'es');
INSERT INTO `wg_countries` VALUES (686, 974, 'QA', 'Katar', 'ق.ر', 'Doha', 'QAR', 'Asia', 'AS', 'QAT', 'es');
INSERT INTO `wg_countries` VALUES (687, 262, 'RE', 'Reunión', '€', 'Saint-Denis', 'EUR', 'Africa', 'AF', 'REU', 'es');
INSERT INTO `wg_countries` VALUES (688, 40, 'RO', 'Rumania', 'lei', 'Bucharest', 'RON', 'Europe', 'EU', 'ROM', 'es');
INSERT INTO `wg_countries` VALUES (689, 70, 'RU', 'Federación Rusa', '₽', 'Moscow', 'RUB', 'Asia', 'AS', 'RUS', 'es');
INSERT INTO `wg_countries` VALUES (690, 250, 'RW', 'Ruanda', 'FRw', 'Kigali', 'RWF', 'Africa', 'AF', 'RWA', 'es');
INSERT INTO `wg_countries` VALUES (691, 590, 'BL', 'San Bartolomé', '€', 'Gustavia', 'EUR', 'North America', 'NA', 'BLM', 'es');
INSERT INTO `wg_countries` VALUES (692, 290, 'SH', 'Santa elena', '£', 'Jamestown', 'SHP', 'Africa', 'AF', 'SHN', 'es');
INSERT INTO `wg_countries` VALUES (693, 1869, 'KN', 'Saint Kitts y Nevis', '$', 'Basseterre', 'XCD', 'North America', 'NA', 'KNA', 'es');
INSERT INTO `wg_countries` VALUES (694, 1758, 'LC', 'Santa Lucía', '$', 'Castries', 'XCD', 'North America', 'NA', 'LCA', 'es');
INSERT INTO `wg_countries` VALUES (695, 590, 'MF', 'San Martín', '€', 'Marigot', 'EUR', 'North America', 'NA', 'MAF', 'es');
INSERT INTO `wg_countries` VALUES (696, 508, 'PM', 'San Pedro y Miquelón', '€', 'Saint-Pierre', 'EUR', 'North America', 'NA', 'SPM', 'es');
INSERT INTO `wg_countries` VALUES (697, 1784, 'VC', 'San Vicente y las Granadinas', '$', 'Kingstown', 'XCD', 'North America', 'NA', 'VCT', 'es');
INSERT INTO `wg_countries` VALUES (698, 684, 'WS', 'Samoa', 'SAT', 'Apia', 'WST', 'Oceania', 'OC', 'WSM', 'es');
INSERT INTO `wg_countries` VALUES (699, 378, 'SM', 'San Marino', '€', 'San Marino', 'EUR', 'Europe', 'EU', 'SMR', 'es');
INSERT INTO `wg_countries` VALUES (700, 239, 'ST', 'Santo Tomé y Príncipe', 'Db', 'Sao Tome', 'STD', 'Africa', 'AF', 'STP', 'es');
INSERT INTO `wg_countries` VALUES (701, 966, 'SA', 'Arabia Saudita', '﷼', 'Riyadh', 'SAR', 'Asia', 'AS', 'SAU', 'es');
INSERT INTO `wg_countries` VALUES (702, 221, 'SN', 'Senegal', 'CFA', 'Dakar', 'XOF', 'Africa', 'AF', 'SEN', 'es');
INSERT INTO `wg_countries` VALUES (703, 381, 'RS', 'Serbia', 'din', 'Belgrade', 'RSD', 'Europe', 'EU', 'SRB', 'es');
INSERT INTO `wg_countries` VALUES (704, 381, 'CS', 'Serbia y Montenegro', 'din', 'Belgrade', 'RSD', 'Europe', 'EU', 'SCG', 'es');
INSERT INTO `wg_countries` VALUES (705, 248, 'SC', 'Seychelles', 'SRe', 'Victoria', 'SCR', 'Africa', 'AF', 'SYC', 'es');
INSERT INTO `wg_countries` VALUES (706, 232, 'SL', 'Sierra Leona', 'Le', 'Freetown', 'SLL', 'Africa', 'AF', 'SLE', 'es');
INSERT INTO `wg_countries` VALUES (707, 65, 'SG', 'Singapur', '$', 'Singapur', 'SGD', 'Asia', 'AS', 'SGP', 'es');
INSERT INTO `wg_countries` VALUES (708, 1, 'SX', 'San Martín', 'ƒ', 'Philipsburg', 'ANG', 'North America', 'NA', 'SXM', 'es');
INSERT INTO `wg_countries` VALUES (709, 421, 'SK', 'Eslovaquia', '€', 'Bratislava', 'EUR', 'Europe', 'EU', 'SVK', 'es');
INSERT INTO `wg_countries` VALUES (710, 386, 'SI', 'Eslovenia', '€', 'Ljubljana', 'EUR', 'Europe', 'EU', 'SVN', 'es');
INSERT INTO `wg_countries` VALUES (711, 677, 'SB', 'Islas Salomón', 'Si$', 'Honiara', 'SBD', 'Oceania', 'OC', 'SLB', 'es');
INSERT INTO `wg_countries` VALUES (712, 252, 'SO', 'Somalia', 'Sh.so.', 'Mogadishu', 'SOS', 'Africa', 'AF', 'SOM', 'es');
INSERT INTO `wg_countries` VALUES (713, 27, 'ZA', 'Sudáfrica', 'R', 'Pretoria', 'ZAR', 'Africa', 'AF', 'ZAF', 'es');
INSERT INTO `wg_countries` VALUES (714, 500, 'GS', 'Georgia del sur y las islas Sandwich del sur', '£', 'Grytviken', 'GBP', 'Antarctica', 'AN', 'SGS', 'es');
INSERT INTO `wg_countries` VALUES (715, 211, 'SS', 'Sudán del Sur', '£', 'Juba', 'SSP', 'Africa', 'AF', 'SSD', 'es');
INSERT INTO `wg_countries` VALUES (716, 34, 'ES', 'España', '€', 'Madrid', 'EUR', 'Europe', 'EU', 'ESP', 'es');
INSERT INTO `wg_countries` VALUES (717, 94, 'LK', 'Sri Lanka', 'Rs', 'Colombo', 'LKR', 'Asia', 'AS', 'LKA', 'es');
INSERT INTO `wg_countries` VALUES (718, 249, 'SD', 'Sudán', '.س.ج', 'Khartoum', 'SDG', 'Africa', 'AF', 'SDN', 'es');
INSERT INTO `wg_countries` VALUES (719, 597, 'SR', 'Surinam', '$', 'Paramaribo', 'SRD', 'South America', 'SA', 'SUR', 'es');
INSERT INTO `wg_countries` VALUES (720, 47, 'SJ', 'Svalbard y Jan Mayen', 'kr', 'Longyearbyen', 'NOK', 'Europe', 'EU', 'SJM', 'es');
INSERT INTO `wg_countries` VALUES (721, 268, 'SZ', 'Swazilandia', 'E', 'Mbabane', 'SZL', 'Africa', 'AF', 'SWZ', 'es');
INSERT INTO `wg_countries` VALUES (722, 46, 'SE', 'Suecia', 'kr', 'Stockholm', 'SEK', 'Europe', 'EU', 'SWE', 'es');
INSERT INTO `wg_countries` VALUES (723, 41, 'CH', 'Suiza', 'CHf', 'Berne', 'CHF', 'Europe', 'EU', 'CHE', 'es');
INSERT INTO `wg_countries` VALUES (724, 963, 'SY', 'República Árabe Siria', 'LS', 'Damascus', 'SYP', 'Asia', 'AS', 'SYR', 'es');
INSERT INTO `wg_countries` VALUES (725, 886, 'TW', 'Taiwan, provincia de China', '$', 'Taipei', 'TWD', 'Asia', 'AS', 'TWN', 'es');
INSERT INTO `wg_countries` VALUES (726, 992, 'TJ', 'Tayikistán', 'SM', 'Dushanbe', 'TJS', 'Asia', 'AS', 'TJK', 'es');
INSERT INTO `wg_countries` VALUES (727, 255, 'TZ', 'Tanzania, República Unida de', 'TSh', 'Dodoma', 'TZS', 'Africa', 'AF', 'TZA', 'es');
INSERT INTO `wg_countries` VALUES (728, 66, 'TH', 'Tailandia', '฿', 'Bangkok', 'THB', 'Asia', 'AS', 'THA', 'es');
INSERT INTO `wg_countries` VALUES (729, 670, 'TL', 'Timor-Leste', '$', 'Dili', 'USD', 'Asia', 'AS', 'TLS', 'es');
INSERT INTO `wg_countries` VALUES (730, 228, 'TG', 'Para llevar', 'CFA', 'Lome', 'XOF', 'Africa', 'AF', 'TGO', 'es');
INSERT INTO `wg_countries` VALUES (731, 690, 'TK', 'Tokelau', '$', '', 'NZD', 'Oceania', 'OC', 'TKL', 'es');
INSERT INTO `wg_countries` VALUES (732, 676, 'TO', 'Tonga', '$', 'Nuku\'alofa', 'TOP', 'Oceania', 'OC', 'TON', 'es');
INSERT INTO `wg_countries` VALUES (733, 1868, 'TT', 'Trinidad y Tobago', '$', 'Port of Spain', 'TTD', 'North America', 'NA', 'TTO', 'es');
INSERT INTO `wg_countries` VALUES (734, 216, 'TN', 'Túnez', 'ت.د', 'Tunis', 'TND', 'Africa', 'AF', 'TUN', 'es');
INSERT INTO `wg_countries` VALUES (735, 90, 'TR', 'pavo', '₺', 'Ankara', 'TRY', 'Asia', 'AS', 'TUR', 'es');
INSERT INTO `wg_countries` VALUES (736, 7370, 'TM', 'Turkmenistán', 'T', 'Ashgabat', 'TMT', 'Asia', 'AS', 'TKM', 'es');
INSERT INTO `wg_countries` VALUES (737, 1649, 'TC', 'Islas Turcas y Caicos', '$', 'Cockburn Town', 'USD', 'North America', 'NA', 'TCA', 'es');
INSERT INTO `wg_countries` VALUES (738, 688, 'TV', 'Tuvalu', '$', 'Funafuti', 'AUD', 'Oceania', 'OC', 'TUV', 'es');
INSERT INTO `wg_countries` VALUES (739, 256, 'UG', 'Uganda', 'USh', 'Kampala', 'UGX', 'Africa', 'AF', 'UGA', 'es');
INSERT INTO `wg_countries` VALUES (740, 380, 'UA', 'Ucrania', '₴', 'Kiev', 'UAH', 'Europe', 'EU', 'UKR', 'es');
INSERT INTO `wg_countries` VALUES (741, 971, 'AE', 'Emiratos Árabes Unidos', 'إ.د', 'Abu Dhabi', 'AED', 'Asia', 'AS', 'ARE', 'es');
INSERT INTO `wg_countries` VALUES (742, 44, 'GB', 'Reino Unido', '£', 'London', 'GBP', 'Europe', 'EU', 'GBR', 'es');
INSERT INTO `wg_countries` VALUES (743, 1, 'US', 'Estados Unidos', '$', 'Washington', 'USD', 'North America', 'NA', 'USA', 'es');
INSERT INTO `wg_countries` VALUES (744, 1, 'UM', 'Islas menores alejadas de los Estados Unidos', '$', '', 'USD', 'North America', 'NA', 'UMI', 'es');
INSERT INTO `wg_countries` VALUES (745, 598, 'UY', 'Uruguay', '$', 'Montevideo', 'UYU', 'South America', 'SA', 'URY', 'es');
INSERT INTO `wg_countries` VALUES (746, 998, 'UZ', 'Uzbekistan', 'лв', 'Tashkent', 'UZS', 'Asia', 'AS', 'UZB', 'es');
INSERT INTO `wg_countries` VALUES (747, 678, 'VU', 'Vanuatu', 'VT', 'Port Vila', 'VUV', 'Oceania', 'OC', 'VUT', 'es');
INSERT INTO `wg_countries` VALUES (748, 58, 'VE', 'Venezuela', 'Bs', 'Caracas', 'VEF', 'South America', 'SA', 'VEN', 'es');
INSERT INTO `wg_countries` VALUES (749, 84, 'VN', 'Vietnam', '₫', 'Hanoi', 'VND', 'Asia', 'AS', 'VNM', 'es');
INSERT INTO `wg_countries` VALUES (750, 1284, 'VG', 'Islas Vírgenes Británicas', '$', 'Road Town', 'USD', 'North America', 'NA', 'VGB', 'es');
INSERT INTO `wg_countries` VALUES (751, 1340, 'VI', 'Islas Vírgenes, EE. UU.', '$', 'Charlotte Amalie', 'USD', 'North America', 'NA', 'VIR', 'es');
INSERT INTO `wg_countries` VALUES (752, 681, 'WF', 'Wallis y Futuna', '₣', 'Mata Utu', 'XPF', 'Oceania', 'OC', 'WLF', 'es');
INSERT INTO `wg_countries` VALUES (753, 212, 'EH', 'Sahara Occidental', 'MAD', 'El-Aaiun', 'MAD', 'Africa', 'AF', 'ESH', 'es');
INSERT INTO `wg_countries` VALUES (754, 967, 'YE', 'Yemen', '﷼', 'Sanaa', 'YER', 'Asia', 'AS', 'YEM', 'es');
INSERT INTO `wg_countries` VALUES (755, 260, 'ZM', 'Zambia', 'ZK', 'Lusaka', 'ZMW', 'Africa', 'AF', 'ZMB', 'es');
INSERT INTO `wg_countries` VALUES (756, 263, 'ZW', 'Zimbabue', '$', 'Harare', 'ZWL', 'Africa', 'AF', 'ZWE', 'es');

-- ----------------------------
-- Table structure for wg_crontab_history
-- ----------------------------
DROP TABLE IF EXISTS `wg_crontab_history`;
CREATE TABLE `wg_crontab_history`  (
  `id_crontab` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `routine` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `error` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_crontab`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wg_crontab_history
-- ----------------------------

-- ----------------------------
-- Table structure for wg_currency
-- ----------------------------
DROP TABLE IF EXISTS `wg_currency`;
CREATE TABLE `wg_currency`  (
  `id_currency` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `code` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `data_lang` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id_currency`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 165 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wg_currency
-- ----------------------------
INSERT INTO `wg_currency` VALUES (1, 'AFA', 'Afghan Afghani', 'en');
INSERT INTO `wg_currency` VALUES (2, 'ALL', 'Albanian Lek', 'en');
INSERT INTO `wg_currency` VALUES (3, 'DZD', 'Algerian Dinar', 'en');
INSERT INTO `wg_currency` VALUES (4, 'AOA', 'Angolan Kwanza', 'en');
INSERT INTO `wg_currency` VALUES (5, 'ARS', 'Argentine Peso', 'en');
INSERT INTO `wg_currency` VALUES (6, 'AMD', 'Armenian Dram', 'en');
INSERT INTO `wg_currency` VALUES (7, 'AWG', 'Aruban Florin', 'en');
INSERT INTO `wg_currency` VALUES (8, 'AUD', 'Australian Dollar', 'en');
INSERT INTO `wg_currency` VALUES (9, 'AZN', 'Azerbaijani Manat', 'en');
INSERT INTO `wg_currency` VALUES (10, 'BSD', 'Bahamian Dollar', 'en');
INSERT INTO `wg_currency` VALUES (11, 'BHD', 'Bahraini Dinar', 'en');
INSERT INTO `wg_currency` VALUES (12, 'BDT', 'Bangladeshi Taka', 'en');
INSERT INTO `wg_currency` VALUES (13, 'BBD', 'Barbadian Dollar', 'en');
INSERT INTO `wg_currency` VALUES (14, 'BYR', 'Belarusian Ruble', 'en');
INSERT INTO `wg_currency` VALUES (15, 'BEF', 'Belgian Franc', 'en');
INSERT INTO `wg_currency` VALUES (16, 'BZD', 'Belize Dollar', 'en');
INSERT INTO `wg_currency` VALUES (17, 'BMD', 'Bermudan Dollar', 'en');
INSERT INTO `wg_currency` VALUES (18, 'BTN', 'Bhutanese Ngultrum', 'en');
INSERT INTO `wg_currency` VALUES (19, 'BTC', 'Bitcoin', 'en');
INSERT INTO `wg_currency` VALUES (20, 'BOB', 'Bolivian Boliviano', 'en');
INSERT INTO `wg_currency` VALUES (21, 'BAM', 'Bosnia-Herzegovina Convertible Mark', 'en');
INSERT INTO `wg_currency` VALUES (22, 'BWP', 'Botswanan Pula', 'en');
INSERT INTO `wg_currency` VALUES (23, 'BRL', 'Brazilian Real', 'en');
INSERT INTO `wg_currency` VALUES (24, 'GBP', 'British Pound Sterling', 'en');
INSERT INTO `wg_currency` VALUES (25, 'BND', 'Brunei Dollar', 'en');
INSERT INTO `wg_currency` VALUES (26, 'BGN', 'Bulgarian Lev', 'en');
INSERT INTO `wg_currency` VALUES (27, 'BIF', 'Burundian Franc', 'en');
INSERT INTO `wg_currency` VALUES (28, 'KHR', 'Cambodian Riel', 'en');
INSERT INTO `wg_currency` VALUES (29, 'CAD', 'Canadian Dollar', 'en');
INSERT INTO `wg_currency` VALUES (30, 'CVE', 'Cape Verdean Escudo', 'en');
INSERT INTO `wg_currency` VALUES (31, 'KYD', 'Cayman Islands Dollar', 'en');
INSERT INTO `wg_currency` VALUES (32, 'XOF', 'CFA Franc BCEAO', 'en');
INSERT INTO `wg_currency` VALUES (33, 'XAF', 'CFA Franc BEAC', 'en');
INSERT INTO `wg_currency` VALUES (34, 'XPF', 'CFP Franc', 'en');
INSERT INTO `wg_currency` VALUES (35, 'CLP', 'Chilean Peso', 'en');
INSERT INTO `wg_currency` VALUES (36, 'CNY', 'Chinese Yuan', 'en');
INSERT INTO `wg_currency` VALUES (37, 'COP', 'Colombian Peso', 'en');
INSERT INTO `wg_currency` VALUES (38, 'KMF', 'Comorian Franc', 'en');
INSERT INTO `wg_currency` VALUES (39, 'CDF', 'Congolese Franc', 'en');
INSERT INTO `wg_currency` VALUES (40, 'CRC', 'Costa Rican ColÃ³n', 'en');
INSERT INTO `wg_currency` VALUES (41, 'HRK', 'Croatian Kuna', 'en');
INSERT INTO `wg_currency` VALUES (42, 'CUC', 'Cuban Convertible Peso', 'en');
INSERT INTO `wg_currency` VALUES (43, 'CZK', 'Czech Republic Koruna', 'en');
INSERT INTO `wg_currency` VALUES (44, 'DKK', 'Danish Krone', 'en');
INSERT INTO `wg_currency` VALUES (45, 'DJF', 'Djiboutian Franc', 'en');
INSERT INTO `wg_currency` VALUES (46, 'DOP', 'Dominican Peso', 'en');
INSERT INTO `wg_currency` VALUES (47, 'XCD', 'East Caribbean Dollar', 'en');
INSERT INTO `wg_currency` VALUES (48, 'EGP', 'Egyptian Pound', 'en');
INSERT INTO `wg_currency` VALUES (49, 'ERN', 'Eritrean Nakfa', 'en');
INSERT INTO `wg_currency` VALUES (50, 'EEK', 'Estonian Kroon', 'en');
INSERT INTO `wg_currency` VALUES (51, 'ETB', 'Ethiopian Birr', 'en');
INSERT INTO `wg_currency` VALUES (52, 'EUR', 'Euro', 'en');
INSERT INTO `wg_currency` VALUES (53, 'FKP', 'Falkland Islands Pound', 'en');
INSERT INTO `wg_currency` VALUES (54, 'FJD', 'Fijian Dollar', 'en');
INSERT INTO `wg_currency` VALUES (55, 'GMD', 'Gambian Dalasi', 'en');
INSERT INTO `wg_currency` VALUES (56, 'GEL', 'Georgian Lari', 'en');
INSERT INTO `wg_currency` VALUES (57, 'DEM', 'German Mark', 'en');
INSERT INTO `wg_currency` VALUES (58, 'GHS', 'Ghanaian Cedi', 'en');
INSERT INTO `wg_currency` VALUES (59, 'GIP', 'Gibraltar Pound', 'en');
INSERT INTO `wg_currency` VALUES (60, 'GRD', 'Greek Drachma', 'en');
INSERT INTO `wg_currency` VALUES (61, 'GTQ', 'Guatemalan Quetzal', 'en');
INSERT INTO `wg_currency` VALUES (62, 'GNF', 'Guinean Franc', 'en');
INSERT INTO `wg_currency` VALUES (63, 'GYD', 'Guyanaese Dollar', 'en');
INSERT INTO `wg_currency` VALUES (64, 'HTG', 'Haitian Gourde', 'en');
INSERT INTO `wg_currency` VALUES (65, 'HNL', 'Honduran Lempira', 'en');
INSERT INTO `wg_currency` VALUES (66, 'HKD', 'Hong Kong Dollar', 'en');
INSERT INTO `wg_currency` VALUES (67, 'HUF', 'Hungarian Forint', 'en');
INSERT INTO `wg_currency` VALUES (68, 'ISK', 'Icelandic KrÃ³na', 'en');
INSERT INTO `wg_currency` VALUES (69, 'INR', 'Indian Rupee', 'en');
INSERT INTO `wg_currency` VALUES (70, 'IDR', 'Indonesian Rupiah', 'en');
INSERT INTO `wg_currency` VALUES (71, 'IRR', 'Iranian Rial', 'en');
INSERT INTO `wg_currency` VALUES (72, 'IQD', 'Iraqi Dinar', 'en');
INSERT INTO `wg_currency` VALUES (73, 'ILS', 'Israeli New Sheqel', 'en');
INSERT INTO `wg_currency` VALUES (74, 'ITL', 'Italian Lira', 'en');
INSERT INTO `wg_currency` VALUES (75, 'JMD', 'Jamaican Dollar', 'en');
INSERT INTO `wg_currency` VALUES (76, 'JPY', 'Japanese Yen', 'en');
INSERT INTO `wg_currency` VALUES (77, 'JOD', 'Jordanian Dinar', 'en');
INSERT INTO `wg_currency` VALUES (78, 'KZT', 'Kazakhstani Tenge', 'en');
INSERT INTO `wg_currency` VALUES (79, 'KES', 'Kenyan Shilling', 'en');
INSERT INTO `wg_currency` VALUES (80, 'KWD', 'Kuwaiti Dinar', 'en');
INSERT INTO `wg_currency` VALUES (81, 'KGS', 'Kyrgystani Som', 'en');
INSERT INTO `wg_currency` VALUES (82, 'LAK', 'Laotian Kip', 'en');
INSERT INTO `wg_currency` VALUES (83, 'LVL', 'Latvian Lats', 'en');
INSERT INTO `wg_currency` VALUES (84, 'LBP', 'Lebanese Pound', 'en');
INSERT INTO `wg_currency` VALUES (85, 'LSL', 'Lesotho Loti', 'en');
INSERT INTO `wg_currency` VALUES (86, 'LRD', 'Liberian Dollar', 'en');
INSERT INTO `wg_currency` VALUES (87, 'LYD', 'Libyan Dinar', 'en');
INSERT INTO `wg_currency` VALUES (88, 'LTL', 'Lithuanian Litas', 'en');
INSERT INTO `wg_currency` VALUES (89, 'MOP', 'Macanese Pataca', 'en');
INSERT INTO `wg_currency` VALUES (90, 'MKD', 'Macedonian Denar', 'en');
INSERT INTO `wg_currency` VALUES (91, 'MGA', 'Malagasy Ariary', 'en');
INSERT INTO `wg_currency` VALUES (92, 'MWK', 'Malawian Kwacha', 'en');
INSERT INTO `wg_currency` VALUES (93, 'MYR', 'Malaysian Ringgit', 'en');
INSERT INTO `wg_currency` VALUES (94, 'MVR', 'Maldivian Rufiyaa', 'en');
INSERT INTO `wg_currency` VALUES (95, 'MRO', 'Mauritanian Ouguiya', 'en');
INSERT INTO `wg_currency` VALUES (96, 'MUR', 'Mauritian Rupee', 'en');
INSERT INTO `wg_currency` VALUES (97, 'MXN', 'Mexican Peso', 'en');
INSERT INTO `wg_currency` VALUES (98, 'MDL', 'Moldovan Leu', 'en');
INSERT INTO `wg_currency` VALUES (99, 'MNT', 'Mongolian Tugrik', 'en');
INSERT INTO `wg_currency` VALUES (100, 'MAD', 'Moroccan Dirham', 'en');
INSERT INTO `wg_currency` VALUES (101, 'MZM', 'Mozambican Metical', 'en');
INSERT INTO `wg_currency` VALUES (102, 'MMK', 'Myanmar Kyat', 'en');
INSERT INTO `wg_currency` VALUES (103, 'NAD', 'Namibian Dollar', 'en');
INSERT INTO `wg_currency` VALUES (104, 'NPR', 'Nepalese Rupee', 'en');
INSERT INTO `wg_currency` VALUES (105, 'ANG', 'Netherlands Antillean Guilder', 'en');
INSERT INTO `wg_currency` VALUES (106, 'TWD', 'New Taiwan Dollar', 'en');
INSERT INTO `wg_currency` VALUES (107, 'NZD', 'New Zealand Dollar', 'en');
INSERT INTO `wg_currency` VALUES (108, 'NIO', 'Nicaraguan CÃ³rdoba', 'en');
INSERT INTO `wg_currency` VALUES (109, 'NGN', 'Nigerian Naira', 'en');
INSERT INTO `wg_currency` VALUES (110, 'KPW', 'North Korean Won', 'en');
INSERT INTO `wg_currency` VALUES (111, 'NOK', 'Norwegian Krone', 'en');
INSERT INTO `wg_currency` VALUES (112, 'OMR', 'Omani Rial', 'en');
INSERT INTO `wg_currency` VALUES (113, 'PKR', 'Pakistani Rupee', 'en');
INSERT INTO `wg_currency` VALUES (114, 'PAB', 'Panamanian Balboa', 'en');
INSERT INTO `wg_currency` VALUES (115, 'PGK', 'Papua New Guinean Kina', 'en');
INSERT INTO `wg_currency` VALUES (116, 'PYG', 'Paraguayan Guarani', 'en');
INSERT INTO `wg_currency` VALUES (117, 'PEN', 'Peruvian Nuevo Sol', 'en');
INSERT INTO `wg_currency` VALUES (118, 'PHP', 'Philippine Peso', 'en');
INSERT INTO `wg_currency` VALUES (119, 'PLN', 'Polish Zloty', 'en');
INSERT INTO `wg_currency` VALUES (120, 'QAR', 'Qatari Rial', 'en');
INSERT INTO `wg_currency` VALUES (121, 'RON', 'Romanian Leu', 'en');
INSERT INTO `wg_currency` VALUES (122, 'RUB', 'Russian Ruble', 'en');
INSERT INTO `wg_currency` VALUES (123, 'RWF', 'Rwandan Franc', 'en');
INSERT INTO `wg_currency` VALUES (124, 'SVC', 'Salvadoran ColÃ³n', 'en');
INSERT INTO `wg_currency` VALUES (125, 'WST', 'Samoan Tala', 'en');
INSERT INTO `wg_currency` VALUES (126, 'SAR', 'Saudi Riyal', 'en');
INSERT INTO `wg_currency` VALUES (127, 'RSD', 'Serbian Dinar', 'en');
INSERT INTO `wg_currency` VALUES (128, 'SCR', 'Seychellois Rupee', 'en');
INSERT INTO `wg_currency` VALUES (129, 'SLL', 'Sierra Leonean Leone', 'en');
INSERT INTO `wg_currency` VALUES (130, 'SGD', 'Singapore Dollar', 'en');
INSERT INTO `wg_currency` VALUES (131, 'SKK', 'Slovak Koruna', 'en');
INSERT INTO `wg_currency` VALUES (132, 'SBD', 'Solomon Islands Dollar', 'en');
INSERT INTO `wg_currency` VALUES (133, 'SOS', 'Somali Shilling', 'en');
INSERT INTO `wg_currency` VALUES (134, 'ZAR', 'South African Rand', 'en');
INSERT INTO `wg_currency` VALUES (135, 'KRW', 'South Korean Won', 'en');
INSERT INTO `wg_currency` VALUES (136, 'XDR', 'Special Drawing Rights', 'en');
INSERT INTO `wg_currency` VALUES (137, 'LKR', 'Sri Lankan Rupee', 'en');
INSERT INTO `wg_currency` VALUES (138, 'SHP', 'St. Helena Pound', 'en');
INSERT INTO `wg_currency` VALUES (139, 'SDG', 'Sudanese Pound', 'en');
INSERT INTO `wg_currency` VALUES (140, 'SRD', 'Surinamese Dollar', 'en');
INSERT INTO `wg_currency` VALUES (141, 'SZL', 'Swazi Lilangeni', 'en');
INSERT INTO `wg_currency` VALUES (142, 'SEK', 'Swedish Krona', 'en');
INSERT INTO `wg_currency` VALUES (143, 'CHF', 'Swiss Franc', 'en');
INSERT INTO `wg_currency` VALUES (144, 'SYP', 'Syrian Pound', 'en');
INSERT INTO `wg_currency` VALUES (145, 'STD', 'São Tomé and Príncipe Dobra', 'en');
INSERT INTO `wg_currency` VALUES (146, 'TJS', 'Tajikistani Somoni', 'en');
INSERT INTO `wg_currency` VALUES (147, 'TZS', 'Tanzanian Shilling', 'en');
INSERT INTO `wg_currency` VALUES (148, 'THB', 'Thai Baht', 'en');
INSERT INTO `wg_currency` VALUES (149, 'TOP', 'Tongan pa\'anga', 'en');
INSERT INTO `wg_currency` VALUES (150, 'TTD', 'Trinidad & Tobago Dollar', 'en');
INSERT INTO `wg_currency` VALUES (151, 'TND', 'Tunisian Dinar', 'en');
INSERT INTO `wg_currency` VALUES (152, 'TRY', 'Turkish Lira', 'en');
INSERT INTO `wg_currency` VALUES (153, 'TMT', 'Turkmenistani Manat', 'en');
INSERT INTO `wg_currency` VALUES (154, 'UGX', 'Ugandan Shilling', 'en');
INSERT INTO `wg_currency` VALUES (155, 'UAH', 'Ukrainian Hryvnia', 'en');
INSERT INTO `wg_currency` VALUES (156, 'AED', 'United Arab Emirates Dirham', 'en');
INSERT INTO `wg_currency` VALUES (157, 'UYU', 'Uruguayan Peso', 'en');
INSERT INTO `wg_currency` VALUES (158, 'USD', 'US Dollar', 'en');
INSERT INTO `wg_currency` VALUES (159, 'UZS', 'Uzbekistan Som', 'en');
INSERT INTO `wg_currency` VALUES (160, 'VUV', 'Vanuatu Vatu', 'en');
INSERT INTO `wg_currency` VALUES (161, 'VEF', 'Venezuelan BolÃ­var', 'en');
INSERT INTO `wg_currency` VALUES (162, 'VND', 'Vietnamese Dong', 'en');
INSERT INTO `wg_currency` VALUES (163, 'YER', 'Yemeni Rial', 'en');
INSERT INTO `wg_currency` VALUES (164, 'ZMK', 'Zambian Kwacha', 'en');

-- ----------------------------
-- Table structure for wg_migrations
-- ----------------------------
DROP TABLE IF EXISTS `wg_migrations`;
CREATE TABLE `wg_migrations`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `version` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `class` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `group` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `namespace` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `time` int NOT NULL,
  `batch` int UNSIGNED NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wg_migrations
-- ----------------------------
INSERT INTO `wg_migrations` VALUES (1, '2023-10-21-201016', 'App\\Database\\Migrations\\CreateActivityTable', 'default', 'App', 1753779431, 1);
INSERT INTO `wg_migrations` VALUES (2, '2023-10-21-201124', 'App\\Database\\Migrations\\CreateBackupTable', 'default', 'App', 1753779431, 1);
INSERT INTO `wg_migrations` VALUES (3, '2023-10-21-201148', 'App\\Database\\Migrations\\CreateConfirmationTable', 'default', 'App', 1753779431, 1);
INSERT INTO `wg_migrations` VALUES (4, '2023-10-21-201218', 'App\\Database\\Migrations\\CreateCountriesTable', 'default', 'App', 1753779431, 1);
INSERT INTO `wg_migrations` VALUES (5, '2023-10-21-201232', 'App\\Database\\Migrations\\CreateCrontabTable', 'default', 'App', 1753779431, 1);
INSERT INTO `wg_migrations` VALUES (6, '2023-10-21-201242', 'App\\Database\\Migrations\\CreateCurrencyTable', 'default', 'App', 1753779431, 1);
INSERT INTO `wg_migrations` VALUES (7, '2023-10-21-201252', 'App\\Database\\Migrations\\CreateNotificationTable', 'default', 'App', 1753779431, 1);
INSERT INTO `wg_migrations` VALUES (8, '2023-10-21-201307', 'App\\Database\\Migrations\\CreateRecoveryTable', 'default', 'App', 1753779431, 1);
INSERT INTO `wg_migrations` VALUES (9, '2023-10-21-201318', 'App\\Database\\Migrations\\CreateSettingsTable', 'default', 'App', 1753779431, 1);
INSERT INTO `wg_migrations` VALUES (10, '2023-10-21-201332', 'App\\Database\\Migrations\\CreateOauthTable', 'default', 'App', 1753779431, 1);
INSERT INTO `wg_migrations` VALUES (11, '2023-10-21-201341', 'App\\Database\\Migrations\\CreateTemplateTable', 'default', 'App', 1753779431, 1);
INSERT INTO `wg_migrations` VALUES (12, '2023-10-21-201350', 'App\\Database\\Migrations\\CreateThemeTable', 'default', 'App', 1753779431, 1);
INSERT INTO `wg_migrations` VALUES (13, '2023-10-21-201403', 'App\\Database\\Migrations\\CreateTimezoneTable', 'default', 'App', 1753779431, 1);
INSERT INTO `wg_migrations` VALUES (14, '2023-10-21-201412', 'App\\Database\\Migrations\\CreateUserTable', 'default', 'App', 1753779431, 1);
INSERT INTO `wg_migrations` VALUES (15, '2023-10-21-201427', 'App\\Database\\Migrations\\CreateUserGroupTable', 'default', 'App', 1753779431, 1);
INSERT INTO `wg_migrations` VALUES (16, '2023-10-21-201444', 'App\\Database\\Migrations\\CreateUserOauthTable', 'default', 'App', 1753779431, 1);
INSERT INTO `wg_migrations` VALUES (17, '2025-03-26-191609', 'App\\Database\\Migrations\\CreateBlockedIPTable', 'default', 'App', 1753779431, 1);

-- ----------------------------
-- Table structure for wg_newusers
-- ----------------------------
DROP TABLE IF EXISTS `wg_newusers`;
CREATE TABLE `wg_newusers`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `firstname` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `lastname` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `username` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `email` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `dial_code` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `country_code` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `mobile` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ref_by` int UNSIGNED NULL DEFAULT NULL,
  `balance` decimal(28, 8) NOT NULL DEFAULT 0.00000000,
  `demo_balance` decimal(28, 8) NOT NULL DEFAULT 0.00000000,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `country_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `city` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `state` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `zip` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '0: banned, 1: active',
  `ev` tinyint(1) NOT NULL DEFAULT 0 COMMENT '0: email unverified, 1: email verified',
  `sv` tinyint(1) NOT NULL DEFAULT 0 COMMENT '0: sms unverified, 1: sms verified',
  `ver_code` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT 'stores verification code',
  `ver_code_send_at` datetime NULL DEFAULT NULL COMMENT 'verification send time',
  `ts` tinyint(1) NOT NULL DEFAULT 0 COMMENT '0: 2fa off, 1: 2fa on',
  `tv` tinyint(1) NOT NULL DEFAULT 1 COMMENT '0: 2fa unverified, 1: 2fa verified',
  `tsc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `remember_token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `provider` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `provider_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `kyc_data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `kyc_rejection_reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `kv` tinyint(1) NOT NULL DEFAULT 0,
  `profile_complete` tinyint(1) NOT NULL DEFAULT 0,
  `ban_reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `login_by` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username` ASC, `email` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 35 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wg_newusers
-- ----------------------------
INSERT INTO `wg_newusers` VALUES (1, 'sample', 'user', 'sampleuser', 'usersample@gmail.com', '63', 'PH', '9892139', NULL, 0, 97.00000000, 1000.00000000, '$2y$12$DX2zXTqSRztVsUphg5KNpOPQxkJjKX860gKBcBFSQAdY5M3biv5yO', 'Philippines', 'sample', 'sample', '1233', 'sample', 1, 1, 1, NULL, NULL, 0, 1, NULL, 'asdasdasdasdasd', NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-06-24 11:08:16', '2025-07-21 16:24:35');
INSERT INTO `wg_newusers` VALUES (2, 'mantap', 'jiwa', 'mantapjiwa', 'mantapjiwa@gmail.com', '63', 'PH', '930129301', NULL, 0, 100109415.00000000, 100000.00000000, '$2y$12$zs3xavt.GhxLMVk5EgsTrOfkl3XSn9C/Tv3luBVnOks3pfbJyFSgu', 'Philippines', 'dsdadada', 'dsdadada', '123312', 'dsdadada', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-06-24 19:39:02', '2025-06-24 19:55:54');
INSERT INTO `wg_newusers` VALUES (3, 'asdasdasd asd', 'asdasda', 'sdasdasd', 'asdasd@asasd.asdasd', '62', 'ID', '8123123123', NULL, 0, 10000.00000000, 100000.00000000, '$2y$12$pQFWM76GqXGev2BRkyrS8e3IxdSBHWpoTmf.nZXfTIiIuCONUsB7u', 'Indonesia', NULL, NULL, NULL, NULL, 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-06-25 16:02:57', '2025-06-25 16:03:13');
INSERT INTO `wg_newusers` VALUES (4, 'Oujisama', 'Oujisama', 'oujisama', 'oujisama@gmail.com', '65', 'SG', '31316685', NULL, 0, 92700.00000000, 100000.00000000, '$2y$12$P2L.NBtupG07c5gCbWpCdu62sj3tsjZR7ZkRzv6WEj3Tk2X8KEB0O', 'Singapore', 'Sing', 'Sing', '7183', 'Sing', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-01 01:28:43', '2025-07-01 01:34:49');
INSERT INTO `wg_newusers` VALUES (5, 'agus', 'sambo', 'agussambo', 'agussambo@gmail.com', '62', 'ID', '8566232010', NULL, 0, 11.00000000, 100000.00000000, '$2y$12$UDl2wErqB7q8WDYK9KZmGuIWLytz5AUbTGlgv1NHcxnUHbEp/mj0i', 'Indonesia', 'jakarta', 'jakarta', '10251', 'jakarta barat', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-19 13:02:38', '2025-07-19 13:03:20');
INSERT INTO `wg_newusers` VALUES (6, 'junet', 'kuwoi', 'gacor8787', 'junetkuwoi@gmail.com', '62', 'ID', '81253447010', NULL, 0, 10000.00000000, 102550.00000000, '$2y$12$tcvQPuIh4/sa3puxqkPgweUtjXcwBY.GjPJB7H.n0sPZ/hg0p3N2G', 'Indonesia', 'Jakarta', 'indonesia', '10430', '5 Jalan Pramuka Barat, 28, RT.5/RW.6, Kenari,', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-19 13:03:27', '2025-07-19 13:05:46');
INSERT INTO `wg_newusers` VALUES (7, 'Jarwo', 'Kwat', 'jarwokwat', 'jarwokwat@gmail.com', '62', 'ID', '82212312311', NULL, 0, 279000.00000000, 100000.00000000, '$2y$12$BpVsxhyA0vllDVu65RvhvuOL2Fkb2iIZvmx5OGvsj.1OziGHsmLj.', 'Indonesia', 'jakarta utara', 'jakarta', '512312', 'dimana aja', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-19 13:03:28', '2025-07-19 13:04:02');
INSERT INTO `wg_newusers` VALUES (8, 'gass', 'gass', 'gassgass', 'gassgass@gmail.com', '62', 'ID', '8523456786', NULL, 0, 9855.50000000, 100000.00000000, '$2y$12$DXnINwoiWIuM4vLSBqbvAOvWPgascWpkICuntHXzPoBZBtKmfqSx6', 'Indonesia', 'jakarta', 'DKI Jakarta', '58134', 'Jl. Gatot Subroto No 56, Jakarta Pusat', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-19 13:03:30', '2025-07-19 13:09:43');
INSERT INTO `wg_newusers` VALUES (9, 'dfasdasdasd', 'asdasdasdasd', 'dfasdasdasd', 'dfasdasdasd@gmail.com', '855', 'KH', '5465463543', NULL, 0, 10000.00000000, 100000.00000000, '$2y$12$uZdBobjuGUT8npDkh/pdG.yxwaO8dLdmSENAm07sHkJ8g6/WOL/yC', 'Cambodia', 'dfasdasdasd', 'dfasdasdasd', '25234523', 'asdasdada', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-19 13:03:34', '2025-07-19 13:03:53');
INSERT INTO `wg_newusers` VALUES (10, 'brian', 'wong', 'brianwong', 'brianwong@gmail.com', '62', 'ID', '82354775847', NULL, 0, 10000.00000000, 100000.00000000, '$2y$12$XT1ioe4yHoAaBCnV0/0/met13lKHCfEZYCzfRJ9m3IgvNUlqQJOUq', 'Indonesia', 'sdasdasdasd', 'dasdasd', '3423423', 'asdasdas', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-19 13:04:40', '2025-07-19 13:05:19');
INSERT INTO `wg_newusers` VALUES (11, 'jajang', 'saputra', 'jajangsaput', 'jajangsaput34@gmail.com', '62', 'ID', '8122349855', NULL, 0, 10000.00000000, 100000.00000000, '$2y$12$3/8XGnFK6F8s0NTFhiJoaOZuyPkic3TzfV28cU3lF0g1wGxCqCkYq', 'Indonesia', 'jambi', 'barat', '32455', 'sumatra', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-19 13:06:10', '2025-07-19 13:07:20');
INSERT INTO `wg_newusers` VALUES (12, 'cucu', 'nagahitam', 'cucunagahitam', 'cucungahitam@gmail.com', '62', 'ID', '82254445777', NULL, 0, 10000.00000000, 100000.00000000, '$2y$12$GhSBz8xUGKS6PH7a1keW/.bvkKkyKszFHe3oVHJHgAaZKipTWtLzq', 'Indonesia', 'medan', 'medan', '20254', 'medan', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-19 13:07:19', '2025-07-19 13:07:54');
INSERT INTO `wg_newusers` VALUES (13, 'Putri', 'Widya', 'putriwidya', 'putriwidya@monarchintiteknologi.com', '65', 'SG', '812545454', NULL, 0, 703080.00000000, 100000.00000000, '$2y$12$1bFNAOEpzF0P8yh.HWREiOi9yUEUVueTmcHur5uBuhp3p/soBUI1.', 'Singapore', 'SIngapore', 'SIngapore', '12095', 'SIngapore', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-21 15:20:35', '2025-07-21 15:21:17');
INSERT INTO `wg_newusers` VALUES (14, 'pacenongan', 'pacenongan', 'pacenongan', 'pacenongan@gmail.com', '62', 'ID', '8213891323', NULL, 0, 10000.00000000, 100000.00000000, '$2y$12$bKm1HfyaMqgiO5gyAioYdO0S92CjOyfKfV8YzAJyDlN7bssT4zdYS', 'Indonesia', '123884', 'pacenongan', 'pacenongan', 'pacenongan', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-25 01:26:47', '2025-07-25 01:28:18');
INSERT INTO `wg_newusers` VALUES (15, 'first name', 'last name', 'firstname', 'firstname@lastname.com', '234', 'NG', '546564', NULL, 0, 10000.00000000, 100000.00000000, '$2y$12$cTagwZe9SubmYJJLBW1naejMqE/wjgAHJdgkdC9RgtbMyzsTLw3IS', 'Nigeria', 'Quia irure nihil ea', 'Aut magni unde quo t', '90249', 'Molestias beatae est', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-25 09:08:49', '2025-07-25 09:09:29');
INSERT INTO `wg_newusers` VALUES (16, 'Bambang', 'Sujatmiko', 'bambangcok123', 'bambangsujatmiko38@gmail.com', '62', 'ID', '82258821877', NULL, 0, 10000.00000000, 100000.00000000, '$2y$12$4Gfig7R4fxnKVdAm532MouboBpJNbYgvcRc61o3Al5RDiBsv2Yfpy', 'Indonesia', 'sadasd', 'asdasd', 'asdasd', 'sdasd', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-25 09:42:55', '2025-07-25 09:43:15');
INSERT INTO `wg_newusers` VALUES (17, 'penjuang', 'pejuang', 'pejuang', 'pejuang@gmail.com', '65', 'SG', '83939949', NULL, 0, 10000.00000000, 100000.00000000, '$2y$12$KjdkyLI/a/HO.zmMbNDhg.zQMX5paS5aZFhjzDYNwzoSKTv238.nK', 'Singapore', 'pejuang', 'pejuang', 'pejuang', 'pejuang', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-28 02:22:52', '2025-07-28 02:23:06');
INSERT INTO `wg_newusers` VALUES (18, 'joko', 'as', 'jokoas', 'jokoas@gmail.com', '62', 'ID', '82112312', NULL, 0, 10000.00000000, 100000.00000000, '$2y$12$1OSU0JJX796ez2GNcTpe3es/zYmMhBJ5mfsyUcWSgb1dYHlkTzCvG', 'Indonesia', 'asdasd', 'asdasd', '123123', 'asdasd', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-28 13:41:52', '2025-07-28 13:42:16');
INSERT INTO `wg_newusers` VALUES (19, 'darder', 'dor', 'darderdor', 'darderdor@satudua.tiga', '62', 'ID', '1823981293', NULL, 0, 10000.00000000, 100000.00000000, '$2y$12$JW3/wXtdOVyASOqhBIBs4upSR7AKhZFwwFsPTkq3XFgo5Us982mGu', 'Indonesia', NULL, NULL, NULL, '234', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-28 16:43:57', '2025-07-28 16:44:11');
INSERT INTO `wg_newusers` VALUES (20, 'Putri', 'Widya', 'widyaputri23', 'putriwidyaa23@gmail.com', '62', 'ID', '3223566454', NULL, 0, 10000.00000000, 100000.00000000, '$2y$12$SMS20It9MnYQODTkuCJrkOThebqFHJfXl9MkKBc74FxpIEerzVu6.', 'Indonesia', 'Jakarta Barat', 'Indonesia', '16212', 'Jalan Kembangan Utara', 1, 1, 1, NULL, NULL, 0, 1, NULL, 'testest', NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-28 18:34:23', '2025-07-28 18:36:45');
INSERT INTO `wg_newusers` VALUES (21, 'mantapmantap', 'mantap', 'mantap', 'mantap@gmail.com', '62', 'ID', '012390193', NULL, 0, 10000.00000000, 100000.00000000, '$2y$12$QiKoMjDj19hqKWZGZKtgju394ZKhr7CCP8A1fFidTSWHH8JhBfWHq', 'Indonesia', 'mantap', 'mantap', '1231', 'mantap', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-29 11:03:32', '2025-07-29 11:03:43');
INSERT INTO `wg_newusers` VALUES (22, 'asdasdqq1', 'asdasdqwe1', 'asdqwe121', 'asdasd11@gmail.com', '62', 'ID', '81231238123', NULL, 0, 10000.00000000, 100000.00000000, '$2y$12$OEzD/1Y4z2ySvTzjwJG/reTiJQcOIzNC6YM9bRcJuQ2rF4EzNxbFK', 'Indonesia', 'dasdasd', 'asdasdas', 'dasas', 'asdasd', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-29 11:03:52', '2025-07-29 11:04:12');
INSERT INTO `wg_newusers` VALUES (23, 'vesuvius', 'vesuvius', 'vesuvius', 'vesuvius@gmil.com', '65', 'SG', '42424234', NULL, 0, 10000.00000000, 100000.00000000, '$2y$12$bolczpakyKjpmgDRh8N0VOAg7Zph4ThjaIvfgxmtgiSOVfLEY/ZDe', 'Singapore', 'vesuvius', 'vesuvius', '3123', 'vesuvius', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-29 11:41:25', '2025-07-29 11:41:34');
INSERT INTO `wg_newusers` VALUES (24, 'soifong', 'soifong', 'soifong', 'soifong@gmail.com', '65', 'SG', '3904904', NULL, 0, 10000.00000000, 100000.00000000, '$2y$12$DGTC64dekBk3mqy209hNT.XEij8y6r9scqPZHE/xVOZeRscLLfaMq', 'Singapore', 'soifong', 'soifong', '2434', 'soifong', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-29 11:56:02', '2025-07-29 11:56:20');
INSERT INTO `wg_newusers` VALUES (25, 'asdqwd1314123', 'asdqw3e123', 'asdasdq1111', 'asdasd123123@gmail.com', '62', 'ID', '8132478123', NULL, 0, 10000.00000000, 100000.00000000, '$2y$12$wbhs4xEbcK.Ax38piSDIJeo2SiOEXBCdTJQ6J6qGsubihhOQ/8vJa', 'Indonesia', 'dasdasd', 'dasd', 'asdas', 'asdas', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-29 12:48:08', '2025-07-29 12:48:24');
INSERT INTO `wg_newusers` VALUES (26, 'Putri', 'Widya', 'putriwidyaa24', 'putriwidyaa24@gmail.com', '65', 'SG', '5566655', NULL, 0, 10000.00000000, 100000.00000000, '$2y$12$wTItCRzV5s.0Z/h9u3uNXeDf0qBqZLhKITFRRNhtiAYx5RD8onrNK', 'Singapore', 'P', 'P', '10202', 'P', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-29 12:49:13', '2025-07-29 12:49:43');
INSERT INTO `wg_newusers` VALUES (27, 'Jamila', 'Jamula', 'jamila', 'jamila@gmail.com', '65', 'SG', '35689868', NULL, 0, 10000.00000000, 100000.00000000, '$2y$12$//JeWojbbPQnQR2IHPwDdugEesuyQYApOaV08nqbMMtYe0TtF72/2', 'Singapore', 'Janila', 'Jamila', '7484', 'Jamila', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-29 12:55:59', '2025-07-29 12:56:39');
INSERT INTO `wg_newusers` VALUES (28, 'Putri', 'Widya', 'putriwidyaa500', 'putriwidyaa500@gmail.com', '65', 'SG', '1', NULL, 0, 10000.00000000, 100000.00000000, '$2y$12$mJQ54ZthdkdUcYfj8RSHC.3GZ6SZrUdRjY3akWM5vnsmJbP7OATQC', 'Singapore', 'P', 'P', '10232', 'P', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-29 12:56:45', '2025-07-29 12:57:20');
INSERT INTO `wg_newusers` VALUES (29, 'Putri', 'Widya', 'putriwidyaa400', 'putriwidyaa400@gmail.com', '62', 'ID', '2', NULL, 0, 10000.00000000, 100000.00000000, '$2y$12$DTMY99hPxHZysa183Mm4f.GZhNwHvvgelhdVXD39NFA9pNA9Q0FYi', 'Indonesia', 'p', 'p', '456123', 'p', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-29 13:03:23', '2025-07-29 13:03:42');
INSERT INTO `wg_newusers` VALUES (30, 'dar', 'der dor', 'darderdor2', 'dar@gmail.com', '62', 'ID', '123123', NULL, 0, 10000.00000000, 100000.00000000, '$2y$12$Pfa1vEZ.A2T9PNvb4rrquu0Khl3PJ2VpBPXb5wOY3f6NJ5L7WExLK', 'Indonesia', 'dor', 'der', '12321', 'dar', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-29 13:32:31', '2025-07-29 13:33:14');
INSERT INTO `wg_newusers` VALUES (31, 'Caldwell', 'Wooten', 'bemyzori', 'lyxivoh@mailinator.com', '261', 'MG', '61', NULL, 0, 10000.00000000, 100000.00000000, '$2y$12$IQRdtg97u7HEqIKef5cJcugDVk7NwQs7nD.Y1L0J.ruvVojL17QMa', 'Madagascar', 'Adipisci et in est q', 'Voluptatem non labor', '33980', 'In fuga Qui dicta o', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-29 15:01:49', '2025-07-29 15:01:58');
INSERT INTO `wg_newusers` VALUES (32, 'sampleuser', 'sampleuser', 'sampleuserz', 'sampleuser@gmail.com', '62', 'ID', '2323233', NULL, 0, 10000.00000000, 100000.00000000, '$2y$12$ukU6ywBazoOHfIdBifeClOOHxaXYC.uhKReNrti7bSyCZeASRJ.n6', 'Indonesia', 'sampleuser', 'dsadas', '21312', 'sampleuser', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-29 15:26:19', '2025-07-29 15:26:49');
INSERT INTO `wg_newusers` VALUES (33, 'super', 'super', 'supersuper', 'super@gmail.com', '62', 'ID', '84032840', NULL, 0, 10000.00000000, 100000.00000000, '$2y$12$FWRzcHaoB9bPVn6dHwBSnOKk18zADD.3/WVADxrIpCnmraTOdDklO', 'Indonesia', 'super', 'super', '281932', 'super', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-29 18:52:37', '2025-07-29 18:52:48');
INSERT INTO `wg_newusers` VALUES (34, 'sanji', 'sanji', 'sanjiblack', 'sanji@gmail.com', '62', 'ID', '334343', NULL, 0, 10000.00000000, 100000.00000000, '$2y$12$NSSNuonXBjqw6fyISuchOedKr.I3JsH0PeLAx4z1.ZD2zYgvkPRMW', 'Indonesia', 'jakarta', 'jakarta', '342', 'jakarta', 1, 1, 1, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, NULL, NULL, '2025-07-29 23:10:38', '2025-07-29 23:11:09');

-- ----------------------------
-- Table structure for wg_notification
-- ----------------------------
DROP TABLE IF EXISTS `wg_notification`;
CREATE TABLE `wg_notification`  (
  `id_notification` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_sender` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `user_recipient` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `body` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `is_send_email` tinyint(1) NOT NULL DEFAULT 0,
  `is_send_sms` tinyint(1) NOT NULL DEFAULT 0,
  `send_email_notification` tinyint(1) NOT NULL DEFAULT 0,
  `send_sms_notification` tinyint(1) NOT NULL DEFAULT 0,
  `token` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_notification`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wg_notification
-- ----------------------------

-- ----------------------------
-- Table structure for wg_password_recovery
-- ----------------------------
DROP TABLE IF EXISTS `wg_password_recovery`;
CREATE TABLE `wg_password_recovery`  (
  `id_pass_recovery` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `token` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `changed` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_pass_recovery`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wg_password_recovery
-- ----------------------------

-- ----------------------------
-- Table structure for wg_settings
-- ----------------------------
DROP TABLE IF EXISTS `wg_settings`;
CREATE TABLE `wg_settings`  (
  `id_settings` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `activate_frontend` tinyint(1) NOT NULL DEFAULT 0,
  `logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `default_language` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `default_role` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `default_date_format` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `default_hour_format` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `default_currency` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `default_currency_position` enum('left','right') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'left',
  `default_currency_separation` enum('dot','comma') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'dot',
  `default_country` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `default_theme` int NOT NULL DEFAULT 1,
  `default_theme_front` int NOT NULL DEFAULT 2,
  `default_timezone` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `seo_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `seo_keywords` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `email_gateway` enum('smtp') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'smtp',
  `email_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `email_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `email_smtp` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `email_port` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `email_pass` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `email_cert` enum('none','ssl','tls') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'none',
  `email_account_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `email_auth_token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `email_info_add` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `sms_gateway` enum('twilio') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'twilio',
  `sms_account_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `sms_auth_token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `sms_info_add` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `captcha_gateway` enum('recaptcha','hcaptcha') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'recaptcha',
  `captcha_site_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `captcha_secret_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `captcha_register` tinyint(1) NOT NULL DEFAULT 0,
  `captcha_login` tinyint(1) NOT NULL DEFAULT 0,
  `captcha_recovery` tinyint(1) NOT NULL DEFAULT 0,
  `registration` tinyint(1) NOT NULL DEFAULT 0,
  `terms_conditions` tinyint(1) NOT NULL DEFAULT 0,
  `terms_conditions_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `email_confirmation` tinyint(1) NOT NULL DEFAULT 0,
  `sms_confirmation` tinyint(1) NOT NULL DEFAULT 0,
  `send_user_register` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `send_email_register` tinyint(1) NOT NULL DEFAULT 0,
  `send_sms_register` tinyint(1) NOT NULL DEFAULT 0,
  `send_notification_register` tinyint(1) NOT NULL DEFAULT 0,
  `send_email_welcome` tinyint(1) NOT NULL DEFAULT 0,
  `send_sms_welcome` tinyint(1) NOT NULL DEFAULT 0,
  `remember_me` tinyint(1) NOT NULL DEFAULT 0,
  `forgot_password` tinyint(1) NOT NULL DEFAULT 0,
  `two_factor_auth` tinyint(1) NOT NULL DEFAULT 0,
  `throttle_auth` tinyint(1) NOT NULL DEFAULT 0,
  `throttle_auth_max_attempts` int NOT NULL DEFAULT 5,
  `throttle_auth_lockour_time` int NOT NULL DEFAULT 12,
  `jwt_token_lifetime` int NOT NULL DEFAULT 30,
  `jwt_private_key` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `group_api` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `block_external_api` tinyint(1) NOT NULL DEFAULT 0,
  `ip_allowed_api` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `enable_api` tinyint(1) NOT NULL DEFAULT 0,
  `remove_log` tinyint(1) NOT NULL DEFAULT 0,
  `remove_log_time` int NOT NULL DEFAULT 180,
  `remove_log_latest` datetime NOT NULL,
  `storage_gateway` enum('local','aws','minio') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'local',
  `aws_endpoint` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `aws_key` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `aws_secret` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `aws_region` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `aws_bucket` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `backup_storage` enum('local','aws','minio') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'local',
  `backup_table` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `backup_email` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `backup_notification_email` tinyint(1) NOT NULL DEFAULT 0,
  `backup_automatic` tinyint(1) NOT NULL DEFAULT 0,
  `backup_time` time NOT NULL,
  `backup_latest` datetime NULL DEFAULT NULL,
  `pusher_appId` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `pusher_key` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `pusher_secret` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `pusher_cluster` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `pusher_useTLS` tinyint(1) NOT NULL DEFAULT 0,
  `pusher_scheme` tinyint(1) NOT NULL DEFAULT 0,
  `pusher_enable` tinyint(1) NOT NULL DEFAULT 0,
  `module_enable` tinyint(1) NOT NULL DEFAULT 0,
  `layout_enable` tinyint(1) NOT NULL DEFAULT 0,
  `purchase_code` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_settings`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wg_settings
-- ----------------------------
INSERT INTO `wg_settings` VALUES (1, 'WebGuard', 1, NULL, NULL, 'en', 'fff26488a4249d76a8de5c0426acb8f7', 'Y-m-d', '24', 'BRL', 'left', 'comma', 'BR', 1, 2, 'America/Sao_Paulo', 'WebGuard - Advanced PHP Login and User Management', 'WebGuard, PHP, Management, Admin, CodeIgniter, User Manager, Dashboard', 'smtp', NULL, NULL, NULL, NULL, NULL, 'none', NULL, NULL, NULL, 'twilio', NULL, NULL, NULL, 'recaptcha', NULL, NULL, 0, 0, 0, 1, 0, '<p><br><br></p>', 0, 0, '7e89b4eb08688f1629c81175afe16848', 0, 0, 0, 0, 0, 1, 1, 1, 0, 3, 12, 30, 'WEBGUARD-8cd98f00B204e9800998ECf8427e', '{\"115b5ad39b853084209caf6824224f6b\":[[\"api\",\"user\",\"get\",\"115b5ad39b853084209caf6824224f6b\",true],[\"api\",\"user\",\"post\",\"115b5ad39b853084209caf6824224f6b\",true],[\"api\",\"user\",\"del\",\"115b5ad39b853084209caf6824224f6b\",true],[\"api\",\"user\",\"put\",\"115b5ad39b853084209caf6824224f6b\",true]],\"fff26488a4249d76a8de5c0426acb8f7\":[[\"api\",\"user\",\"get\",\"fff26488a4249d76a8de5c0426acb8f7\",false],[\"api\",\"user\",\"post\",\"fff26488a4249d76a8de5c0426acb8f7\",false],[\"api\",\"user\",\"del\",\"fff26488a4249d76a8de5c0426acb8f7\",false],[\"api\",\"user\",\"put\",\"fff26488a4249d76a8de5c0426acb8f7\",false]]}', 0, NULL, 1, 0, 180, '2021-12-07 15:20:29', 'local', NULL, NULL, NULL, NULL, NULL, 'local', 'all', NULL, 0, 0, '00:00:00', '2021-12-12 19:05:19', '1595969', '069bc06afefcdef00ff0', '28e8e23901fcab0f72fb', 'sa1', 1, 0, 1, 1, 0, '3975fac2-fdf9-44a7-93bc-a22c6859db8d', '2023-10-07 10:51:17');

-- ----------------------------
-- Table structure for wg_settings_oauth
-- ----------------------------
DROP TABLE IF EXISTS `wg_settings_oauth`;
CREATE TABLE `wg_settings_oauth`  (
  `id_oauth` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `provider` enum('facebook','google','twitter','linkedin','github','instagram','slack','spotify','reddit','discord','dribbble','dropbox','gitlab','strava','tumblr','twitch','vkontakte','wordpress','yahoo','bitbucket','wechat') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `key` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `secret` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `btn_class` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `btn_text` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `show_text` tinyint(1) NOT NULL DEFAULT 0,
  `icon_class` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id_oauth`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 22 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wg_settings_oauth
-- ----------------------------
INSERT INTO `wg_settings_oauth` VALUES (1, 'facebook', '', '', 'btn-facebook', 'Facebook', 0, 'fab fa-facebook-f', 0);
INSERT INTO `wg_settings_oauth` VALUES (2, 'google', '', '', 'btn-google-plus', 'Google', 0, 'fab fa-google', 0);
INSERT INTO `wg_settings_oauth` VALUES (3, 'twitter', '', '', 'btn-twitter', 'Twitter', 0, 'fab fa-twitter', 0);
INSERT INTO `wg_settings_oauth` VALUES (4, 'linkedin', '', '', 'btn-linkedin', 'LinkedIn', 0, 'fab fa-linkedin', 0);
INSERT INTO `wg_settings_oauth` VALUES (5, 'github', '', '', 'btn-github', 'GitHub', 0, 'fab fa-github', 0);
INSERT INTO `wg_settings_oauth` VALUES (6, 'instagram', '', '', 'btn-instagram', 'Instagram', 0, 'fab fa-instagram', 0);
INSERT INTO `wg_settings_oauth` VALUES (7, 'slack', '', '', 'btn-slack', 'Slack', 0, 'fab fa-slack', 0);
INSERT INTO `wg_settings_oauth` VALUES (8, 'spotify', '', '', 'btn-spotify', 'Spotify', 0, 'fab fa-spotify', 0);
INSERT INTO `wg_settings_oauth` VALUES (9, 'reddit', '', '', 'btn-reddit', 'Reddit', 0, 'fab fa-reddit', 0);
INSERT INTO `wg_settings_oauth` VALUES (10, 'discord', '', '', 'btn-discord', 'Discord', 0, 'fab fa-discord', 0);
INSERT INTO `wg_settings_oauth` VALUES (11, 'dribbble', '', '', 'btn-dribbble', 'Dribbble', 0, 'fab fa-dribbble', 0);
INSERT INTO `wg_settings_oauth` VALUES (12, 'dropbox', '', '', 'btn-dropbox', 'DropBox', 0, 'fab fa-dropbox', 0);
INSERT INTO `wg_settings_oauth` VALUES (13, 'gitlab', '', '', 'btn-gitlab', 'GitLab', 0, 'fab fa-gitlab', 0);
INSERT INTO `wg_settings_oauth` VALUES (14, 'tumblr', '', '', 'btn-tumblr', 'Tumblr', 0, 'fab fa-tumblr', 0);
INSERT INTO `wg_settings_oauth` VALUES (15, 'strava', '', '', 'btn-strava', 'Strava', 0, 'fab fa-strava', 0);
INSERT INTO `wg_settings_oauth` VALUES (16, 'twitch', '', '', 'btn-twitch', 'Twitch', 0, 'fab fa-twitch', 0);
INSERT INTO `wg_settings_oauth` VALUES (17, 'vkontakte', '', '', 'btn-vk', 'VK', 0, 'fab fa-vk', 0);
INSERT INTO `wg_settings_oauth` VALUES (18, 'wordpress', '', '', 'btn-wordpress', 'Wordpress', 0, 'fab fa-wordpress', 0);
INSERT INTO `wg_settings_oauth` VALUES (19, 'yahoo', '', '', 'btn-yahoo', 'Yahoo', 0, 'fab fa-yahoo', 0);
INSERT INTO `wg_settings_oauth` VALUES (20, 'bitbucket', '', '', 'btn-bitbucket', 'BitBucket', 0, 'fab fa-bitbucket', 0);
INSERT INTO `wg_settings_oauth` VALUES (21, 'wechat', '', '', 'btn-wechat', 'WeChat', 0, 'fab fa-weixin', 0);

-- ----------------------------
-- Table structure for wg_task
-- ----------------------------
DROP TABLE IF EXISTS `wg_task`;
CREATE TABLE `wg_task`  (
  `id_task` int NOT NULL AUTO_INCREMENT,
  `title` varchar(150) CHARACTER SET latin1 COLLATE latin1_general_ci NOT NULL,
  `description` text CHARACTER SET latin1 COLLATE latin1_general_ci NOT NULL,
  `created_at` timestamp NOT NULL,
  `updated_at` timestamp NOT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_task`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 2 CHARACTER SET = latin1 COLLATE = latin1_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wg_task
-- ----------------------------
INSERT INTO `wg_task` VALUES (1, 'Webguard Add', 'Adding Web Guard to menu', '2025-07-29 07:53:11', '2025-07-29 07:53:11');

-- ----------------------------
-- Table structure for wg_template
-- ----------------------------
DROP TABLE IF EXISTS `wg_template`;
CREATE TABLE `wg_template`  (
  `id_template` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `subject` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `body` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `type` enum('email','sms') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'email',
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_template`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wg_template
-- ----------------------------
INSERT INTO `wg_template` VALUES (1, 'template_label_forgot_pass', 'Recover Password', 'Hello <b>[user_first_name]</b>,&nbsp;<div>Click on the link below to retrieve your password:&nbsp;</div><div><a href=\"http://[recovery_password]\" target=\"_blank\"><b>[recovery_password]</b></a><br><p></p></div>', 'email', '2023-11-11 17:11:15');
INSERT INTO `wg_template` VALUES (2, 'template_label_forgot_pass', '', 'Hello, Click on the link below to retrieve your password: [recovery_password]', 'sms', '2023-11-11 17:11:15');
INSERT INTO `wg_template` VALUES (3, 'template_label_welcome', 'Welcome', 'Hi, welcome,\r\nWe are very happy for your registration.', 'email', '2023-11-11 17:11:15');
INSERT INTO `wg_template` VALUES (4, 'template_label_welcome', '', 'Hi, welcome, We are very happy for your registration.', 'sms', '2023-11-11 17:11:15');
INSERT INTO `wg_template` VALUES (5, 'template_label_tfa', 'Authentication Code', 'Hello,\r\nBelow is your two-factor authentication code:\r\n<b>[otp_code]</b>', 'email', '2023-11-11 17:11:15');
INSERT INTO `wg_template` VALUES (6, 'template_label_tfa', '', 'Hello, Below is your two-factor authentication code: [otp_code]', 'sms', '2023-11-11 17:11:15');
INSERT INTO `wg_template` VALUES (7, 'template_label_confirmation_email', 'E-mail Confirmation', 'Click on the link below to confirm your account:<br>\r\n[link_confirmation]', 'email', '2023-11-11 17:11:15');
INSERT INTO `wg_template` VALUES (8, 'template_label_confirmation_sms', '', 'Click on the link below to confirm your account:\r\n[link_confirmation]', 'sms', '2023-11-11 17:11:15');
INSERT INTO `wg_template` VALUES (9, 'template_label_notification', 'New User Notification', 'Hello admin,<br>new user has been registered.', 'email', '2023-11-11 17:11:15');
INSERT INTO `wg_template` VALUES (10, 'template_label_notification', '', 'Hello admin, new user has been registered.', 'sms', '2023-11-11 17:11:15');

-- ----------------------------
-- Table structure for wg_theme
-- ----------------------------
DROP TABLE IF EXISTS `wg_theme`;
CREATE TABLE `wg_theme`  (
  `id_theme` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `type` enum('backend','frontend') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'backend',
  `path` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id_theme`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wg_theme
-- ----------------------------
INSERT INTO `wg_theme` VALUES (1, 'Focus2', 'backend', 'themes/backend/focus2/');
INSERT INTO `wg_theme` VALUES (2, 'StartBootstrap', 'frontend', 'themes/frontend/startbootstrap/');

-- ----------------------------
-- Table structure for wg_timezone
-- ----------------------------
DROP TABLE IF EXISTS `wg_timezone`;
CREATE TABLE `wg_timezone`  (
  `id_timezone` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `timezone` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `description` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id_timezone`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 426 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wg_timezone
-- ----------------------------
INSERT INTO `wg_timezone` VALUES (1, 'Pacific/Midway', '(UTC -11:00) Pacific/Midway');
INSERT INTO `wg_timezone` VALUES (2, 'Pacific/Niue', '(UTC -11:00) Pacific/Niue');
INSERT INTO `wg_timezone` VALUES (3, 'Pacific/Pago_Pago', '(UTC -11:00) Pacific/Pago_Pago');
INSERT INTO `wg_timezone` VALUES (4, 'Pacific/Honolulu', '(UTC -10:00) Pacific/Honolulu');
INSERT INTO `wg_timezone` VALUES (5, 'Pacific/Rarotonga', '(UTC -10:00) Pacific/Rarotonga');
INSERT INTO `wg_timezone` VALUES (6, 'Pacific/Tahiti', '(UTC -10:00) Pacific/Tahiti');
INSERT INTO `wg_timezone` VALUES (7, 'Pacific/Marquesas', '(UTC -09:30) Pacific/Marquesas');
INSERT INTO `wg_timezone` VALUES (8, 'America/Adak', '(UTC -09:00) America/Adak');
INSERT INTO `wg_timezone` VALUES (9, 'Pacific/Gambier', '(UTC -09:00) Pacific/Gambier');
INSERT INTO `wg_timezone` VALUES (10, 'America/Anchorage', '(UTC -08:00) America/Anchorage');
INSERT INTO `wg_timezone` VALUES (11, 'America/Juneau', '(UTC -08:00) America/Juneau');
INSERT INTO `wg_timezone` VALUES (12, 'America/Metlakatla', '(UTC -08:00) America/Metlakatla');
INSERT INTO `wg_timezone` VALUES (13, 'America/Nome', '(UTC -08:00) America/Nome');
INSERT INTO `wg_timezone` VALUES (14, 'America/Sitka', '(UTC -08:00) America/Sitka');
INSERT INTO `wg_timezone` VALUES (15, 'America/Yakutat', '(UTC -08:00) America/Yakutat');
INSERT INTO `wg_timezone` VALUES (16, 'Pacific/Pitcairn', '(UTC -08:00) Pacific/Pitcairn');
INSERT INTO `wg_timezone` VALUES (17, 'America/Creston', '(UTC -07:00) America/Creston');
INSERT INTO `wg_timezone` VALUES (18, 'America/Dawson', '(UTC -07:00) America/Dawson');
INSERT INTO `wg_timezone` VALUES (19, 'America/Dawson_Creek', '(UTC -07:00) America/Dawson_Creek');
INSERT INTO `wg_timezone` VALUES (20, 'America/Fort_Nelson', '(UTC -07:00) America/Fort_Nelson');
INSERT INTO `wg_timezone` VALUES (21, 'America/Hermosillo', '(UTC -07:00) America/Hermosillo');
INSERT INTO `wg_timezone` VALUES (22, 'America/Los_Angeles', '(UTC -07:00) America/Los_Angeles');
INSERT INTO `wg_timezone` VALUES (23, 'America/Phoenix', '(UTC -07:00) America/Phoenix');
INSERT INTO `wg_timezone` VALUES (24, 'America/Tijuana', '(UTC -07:00) America/Tijuana');
INSERT INTO `wg_timezone` VALUES (25, 'America/Vancouver', '(UTC -07:00) America/Vancouver');
INSERT INTO `wg_timezone` VALUES (26, 'America/Whitehorse', '(UTC -07:00) America/Whitehorse');
INSERT INTO `wg_timezone` VALUES (27, 'America/Belize', '(UTC -06:00) America/Belize');
INSERT INTO `wg_timezone` VALUES (28, 'America/Boise', '(UTC -06:00) America/Boise');
INSERT INTO `wg_timezone` VALUES (29, 'America/Cambridge_Bay', '(UTC -06:00) America/Cambridge_Bay');
INSERT INTO `wg_timezone` VALUES (30, 'America/Chihuahua', '(UTC -06:00) America/Chihuahua');
INSERT INTO `wg_timezone` VALUES (31, 'America/Costa_Rica', '(UTC -06:00) America/Costa_Rica');
INSERT INTO `wg_timezone` VALUES (32, 'America/Denver', '(UTC -06:00) America/Denver');
INSERT INTO `wg_timezone` VALUES (33, 'America/Edmonton', '(UTC -06:00) America/Edmonton');
INSERT INTO `wg_timezone` VALUES (34, 'America/El_Salvador', '(UTC -06:00) America/El_Salvador');
INSERT INTO `wg_timezone` VALUES (35, 'America/Guatemala', '(UTC -06:00) America/Guatemala');
INSERT INTO `wg_timezone` VALUES (36, 'America/Inuvik', '(UTC -06:00) America/Inuvik');
INSERT INTO `wg_timezone` VALUES (37, 'America/Managua', '(UTC -06:00) America/Managua');
INSERT INTO `wg_timezone` VALUES (38, 'America/Mazatlan', '(UTC -06:00) America/Mazatlan');
INSERT INTO `wg_timezone` VALUES (39, 'America/Ojinaga', '(UTC -06:00) America/Ojinaga');
INSERT INTO `wg_timezone` VALUES (40, 'America/Regina', '(UTC -06:00) America/Regina');
INSERT INTO `wg_timezone` VALUES (41, 'America/Swift_Current', '(UTC -06:00) America/Swift_Current');
INSERT INTO `wg_timezone` VALUES (42, 'America/Tegucigalpa', '(UTC -06:00) America/Tegucigalpa');
INSERT INTO `wg_timezone` VALUES (43, 'America/Yellowknife', '(UTC -06:00) America/Yellowknife');
INSERT INTO `wg_timezone` VALUES (44, 'Pacific/Easter', '(UTC -06:00) Pacific/Easter');
INSERT INTO `wg_timezone` VALUES (45, 'Pacific/Galapagos', '(UTC -06:00) Pacific/Galapagos');
INSERT INTO `wg_timezone` VALUES (46, 'America/Atikokan', '(UTC -05:00) America/Atikokan');
INSERT INTO `wg_timezone` VALUES (47, 'America/Bahia_Banderas', '(UTC -05:00) America/Bahia_Banderas');
INSERT INTO `wg_timezone` VALUES (48, 'America/Bogota', '(UTC -05:00) America/Bogota');
INSERT INTO `wg_timezone` VALUES (49, 'America/Cancun', '(UTC -05:00) America/Cancun');
INSERT INTO `wg_timezone` VALUES (50, 'America/Cayman', '(UTC -05:00) America/Cayman');
INSERT INTO `wg_timezone` VALUES (51, 'America/Chicago', '(UTC -05:00) America/Chicago');
INSERT INTO `wg_timezone` VALUES (52, 'America/Eirunepe', '(UTC -05:00) America/Eirunepe');
INSERT INTO `wg_timezone` VALUES (53, 'America/Guayaquil', '(UTC -05:00) America/Guayaquil');
INSERT INTO `wg_timezone` VALUES (54, 'America/Indiana/Knox', '(UTC -05:00) America/Indiana/Knox');
INSERT INTO `wg_timezone` VALUES (55, 'America/Indiana/Tell_City', '(UTC -05:00) America/Indiana/Tell_City');
INSERT INTO `wg_timezone` VALUES (56, 'America/Jamaica', '(UTC -05:00) America/Jamaica');
INSERT INTO `wg_timezone` VALUES (57, 'America/Lima', '(UTC -05:00) America/Lima');
INSERT INTO `wg_timezone` VALUES (58, 'America/Matamoros', '(UTC -05:00) America/Matamoros');
INSERT INTO `wg_timezone` VALUES (59, 'America/Menominee', '(UTC -05:00) America/Menominee');
INSERT INTO `wg_timezone` VALUES (60, 'America/Merida', '(UTC -05:00) America/Merida');
INSERT INTO `wg_timezone` VALUES (61, 'America/Mexico_City', '(UTC -05:00) America/Mexico_City');
INSERT INTO `wg_timezone` VALUES (62, 'America/Monterrey', '(UTC -05:00) America/Monterrey');
INSERT INTO `wg_timezone` VALUES (63, 'America/North_Dakota/Beulah', '(UTC -05:00) America/North_Dakota/Beulah');
INSERT INTO `wg_timezone` VALUES (64, 'America/North_Dakota/Center', '(UTC -05:00) America/North_Dakota/Center');
INSERT INTO `wg_timezone` VALUES (65, 'America/North_Dakota/New_Salem', '(UTC -05:00) America/North_Dakota/New_Salem');
INSERT INTO `wg_timezone` VALUES (66, 'America/Panama', '(UTC -05:00) America/Panama');
INSERT INTO `wg_timezone` VALUES (67, 'America/Rainy_River', '(UTC -05:00) America/Rainy_River');
INSERT INTO `wg_timezone` VALUES (68, 'America/Rankin_Inlet', '(UTC -05:00) America/Rankin_Inlet');
INSERT INTO `wg_timezone` VALUES (69, 'America/Resolute', '(UTC -05:00) America/Resolute');
INSERT INTO `wg_timezone` VALUES (70, 'America/Rio_Branco', '(UTC -05:00) America/Rio_Branco');
INSERT INTO `wg_timezone` VALUES (71, 'America/Winnipeg', '(UTC -05:00) America/Winnipeg');
INSERT INTO `wg_timezone` VALUES (72, 'America/Anguilla', '(UTC -04:00) America/Anguilla');
INSERT INTO `wg_timezone` VALUES (73, 'America/Antigua', '(UTC -04:00) America/Antigua');
INSERT INTO `wg_timezone` VALUES (74, 'America/Aruba', '(UTC -04:00) America/Aruba');
INSERT INTO `wg_timezone` VALUES (75, 'America/Asuncion', '(UTC -04:00) America/Asuncion');
INSERT INTO `wg_timezone` VALUES (76, 'America/Barbados', '(UTC -04:00) America/Barbados');
INSERT INTO `wg_timezone` VALUES (77, 'America/Blanc-Sablon', '(UTC -04:00) America/Blanc-Sablon');
INSERT INTO `wg_timezone` VALUES (78, 'America/Boa_Vista', '(UTC -04:00) America/Boa_Vista');
INSERT INTO `wg_timezone` VALUES (79, 'America/Campo_Grande', '(UTC -04:00) America/Campo_Grande');
INSERT INTO `wg_timezone` VALUES (80, 'America/Caracas', '(UTC -04:00) America/Caracas');
INSERT INTO `wg_timezone` VALUES (81, 'America/Cuiaba', '(UTC -04:00) America/Cuiaba');
INSERT INTO `wg_timezone` VALUES (82, 'America/Curacao', '(UTC -04:00) America/Curacao');
INSERT INTO `wg_timezone` VALUES (83, 'America/Detroit', '(UTC -04:00) America/Detroit');
INSERT INTO `wg_timezone` VALUES (84, 'America/Dominica', '(UTC -04:00) America/Dominica');
INSERT INTO `wg_timezone` VALUES (85, 'America/Grand_Turk', '(UTC -04:00) America/Grand_Turk');
INSERT INTO `wg_timezone` VALUES (86, 'America/Grenada', '(UTC -04:00) America/Grenada');
INSERT INTO `wg_timezone` VALUES (87, 'America/Guadeloupe', '(UTC -04:00) America/Guadeloupe');
INSERT INTO `wg_timezone` VALUES (88, 'America/Guyana', '(UTC -04:00) America/Guyana');
INSERT INTO `wg_timezone` VALUES (89, 'America/Havana', '(UTC -04:00) America/Havana');
INSERT INTO `wg_timezone` VALUES (90, 'America/Indiana/Indianapolis', '(UTC -04:00) America/Indiana/Indianapolis');
INSERT INTO `wg_timezone` VALUES (91, 'America/Indiana/Marengo', '(UTC -04:00) America/Indiana/Marengo');
INSERT INTO `wg_timezone` VALUES (92, 'America/Indiana/Petersburg', '(UTC -04:00) America/Indiana/Petersburg');
INSERT INTO `wg_timezone` VALUES (93, 'America/Indiana/Vevay', '(UTC -04:00) America/Indiana/Vevay');
INSERT INTO `wg_timezone` VALUES (94, 'America/Indiana/Vincennes', '(UTC -04:00) America/Indiana/Vincennes');
INSERT INTO `wg_timezone` VALUES (95, 'America/Indiana/Winamac', '(UTC -04:00) America/Indiana/Winamac');
INSERT INTO `wg_timezone` VALUES (96, 'America/Iqaluit', '(UTC -04:00) America/Iqaluit');
INSERT INTO `wg_timezone` VALUES (97, 'America/Kentucky/Louisville', '(UTC -04:00) America/Kentucky/Louisville');
INSERT INTO `wg_timezone` VALUES (98, 'America/Kentucky/Monticello', '(UTC -04:00) America/Kentucky/Monticello');
INSERT INTO `wg_timezone` VALUES (99, 'America/Kralendijk', '(UTC -04:00) America/Kralendijk');
INSERT INTO `wg_timezone` VALUES (100, 'America/La_Paz', '(UTC -04:00) America/La_Paz');
INSERT INTO `wg_timezone` VALUES (101, 'America/Lower_Princes', '(UTC -04:00) America/Lower_Princes');
INSERT INTO `wg_timezone` VALUES (102, 'America/Manaus', '(UTC -04:00) America/Manaus');
INSERT INTO `wg_timezone` VALUES (103, 'America/Marigot', '(UTC -04:00) America/Marigot');
INSERT INTO `wg_timezone` VALUES (104, 'America/Martinique', '(UTC -04:00) America/Martinique');
INSERT INTO `wg_timezone` VALUES (105, 'America/Montserrat', '(UTC -04:00) America/Montserrat');
INSERT INTO `wg_timezone` VALUES (106, 'America/Nassau', '(UTC -04:00) America/Nassau');
INSERT INTO `wg_timezone` VALUES (107, 'America/New_York', '(UTC -04:00) America/New_York');
INSERT INTO `wg_timezone` VALUES (108, 'America/Nipigon', '(UTC -04:00) America/Nipigon');
INSERT INTO `wg_timezone` VALUES (109, 'America/Pangnirtung', '(UTC -04:00) America/Pangnirtung');
INSERT INTO `wg_timezone` VALUES (110, 'America/Port-au-Prince', '(UTC -04:00) America/Port-au-Prince');
INSERT INTO `wg_timezone` VALUES (111, 'America/Port_of_Spain', '(UTC -04:00) America/Port_of_Spain');
INSERT INTO `wg_timezone` VALUES (112, 'America/Porto_Velho', '(UTC -04:00) America/Porto_Velho');
INSERT INTO `wg_timezone` VALUES (113, 'America/Puerto_Rico', '(UTC -04:00) America/Puerto_Rico');
INSERT INTO `wg_timezone` VALUES (114, 'America/Santiago', '(UTC -04:00) America/Santiago');
INSERT INTO `wg_timezone` VALUES (115, 'America/Santo_Domingo', '(UTC -04:00) America/Santo_Domingo');
INSERT INTO `wg_timezone` VALUES (116, 'America/St_Barthelemy', '(UTC -04:00) America/St_Barthelemy');
INSERT INTO `wg_timezone` VALUES (117, 'America/St_Kitts', '(UTC -04:00) America/St_Kitts');
INSERT INTO `wg_timezone` VALUES (118, 'America/St_Lucia', '(UTC -04:00) America/St_Lucia');
INSERT INTO `wg_timezone` VALUES (119, 'America/St_Thomas', '(UTC -04:00) America/St_Thomas');
INSERT INTO `wg_timezone` VALUES (120, 'America/St_Vincent', '(UTC -04:00) America/St_Vincent');
INSERT INTO `wg_timezone` VALUES (121, 'America/Thunder_Bay', '(UTC -04:00) America/Thunder_Bay');
INSERT INTO `wg_timezone` VALUES (122, 'America/Toronto', '(UTC -04:00) America/Toronto');
INSERT INTO `wg_timezone` VALUES (123, 'America/Tortola', '(UTC -04:00) America/Tortola');
INSERT INTO `wg_timezone` VALUES (124, 'America/Araguaina', '(UTC -03:00) America/Araguaina');
INSERT INTO `wg_timezone` VALUES (125, 'America/Argentina/Buenos_Aires', '(UTC -03:00) America/Argentina/Buenos_Aires');
INSERT INTO `wg_timezone` VALUES (126, 'America/Argentina/Catamarca', '(UTC -03:00) America/Argentina/Catamarca');
INSERT INTO `wg_timezone` VALUES (127, 'America/Argentina/Cordoba', '(UTC -03:00) America/Argentina/Cordoba');
INSERT INTO `wg_timezone` VALUES (128, 'America/Argentina/Jujuy', '(UTC -03:00) America/Argentina/Jujuy');
INSERT INTO `wg_timezone` VALUES (129, 'America/Argentina/La_Rioja', '(UTC -03:00) America/Argentina/La_Rioja');
INSERT INTO `wg_timezone` VALUES (130, 'America/Argentina/Mendoza', '(UTC -03:00) America/Argentina/Mendoza');
INSERT INTO `wg_timezone` VALUES (131, 'America/Argentina/Rio_Gallegos', '(UTC -03:00) America/Argentina/Rio_Gallegos');
INSERT INTO `wg_timezone` VALUES (132, 'America/Argentina/Salta', '(UTC -03:00) America/Argentina/Salta');
INSERT INTO `wg_timezone` VALUES (133, 'America/Argentina/San_Juan', '(UTC -03:00) America/Argentina/San_Juan');
INSERT INTO `wg_timezone` VALUES (134, 'America/Argentina/San_Luis', '(UTC -03:00) America/Argentina/San_Luis');
INSERT INTO `wg_timezone` VALUES (135, 'America/Argentina/Tucuman', '(UTC -03:00) America/Argentina/Tucuman');
INSERT INTO `wg_timezone` VALUES (136, 'America/Argentina/Ushuaia', '(UTC -03:00) America/Argentina/Ushuaia');
INSERT INTO `wg_timezone` VALUES (137, 'America/Bahia', '(UTC -03:00) America/Bahia');
INSERT INTO `wg_timezone` VALUES (138, 'America/Belem', '(UTC -03:00) America/Belem');
INSERT INTO `wg_timezone` VALUES (139, 'America/Cayenne', '(UTC -03:00) America/Cayenne');
INSERT INTO `wg_timezone` VALUES (140, 'America/Fortaleza', '(UTC -03:00) America/Fortaleza');
INSERT INTO `wg_timezone` VALUES (141, 'America/Glace_Bay', '(UTC -03:00) America/Glace_Bay');
INSERT INTO `wg_timezone` VALUES (142, 'America/Goose_Bay', '(UTC -03:00) America/Goose_Bay');
INSERT INTO `wg_timezone` VALUES (143, 'America/Halifax', '(UTC -03:00) America/Halifax');
INSERT INTO `wg_timezone` VALUES (144, 'America/Maceio', '(UTC -03:00) America/Maceio');
INSERT INTO `wg_timezone` VALUES (145, 'America/Moncton', '(UTC -03:00) America/Moncton');
INSERT INTO `wg_timezone` VALUES (146, 'America/Montevideo', '(UTC -03:00) America/Montevideo');
INSERT INTO `wg_timezone` VALUES (147, 'America/Paramaribo', '(UTC -03:00) America/Paramaribo');
INSERT INTO `wg_timezone` VALUES (148, 'America/Punta_Arenas', '(UTC -03:00) America/Punta_Arenas');
INSERT INTO `wg_timezone` VALUES (149, 'America/Recife', '(UTC -03:00) America/Recife');
INSERT INTO `wg_timezone` VALUES (150, 'America/Santarem', '(UTC -03:00) America/Santarem');
INSERT INTO `wg_timezone` VALUES (151, 'America/Sao_Paulo', '(UTC -03:00) America/Sao_Paulo');
INSERT INTO `wg_timezone` VALUES (152, 'America/Thule', '(UTC -03:00) America/Thule');
INSERT INTO `wg_timezone` VALUES (153, 'Antarctica/Palmer', '(UTC -03:00) Antarctica/Palmer');
INSERT INTO `wg_timezone` VALUES (154, 'Antarctica/Rothera', '(UTC -03:00) Antarctica/Rothera');
INSERT INTO `wg_timezone` VALUES (155, 'Atlantic/Bermuda', '(UTC -03:00) Atlantic/Bermuda');
INSERT INTO `wg_timezone` VALUES (156, 'Atlantic/Stanley', '(UTC -03:00) Atlantic/Stanley');
INSERT INTO `wg_timezone` VALUES (157, 'America/St_Johns', '(UTC -02:30) America/St_Johns');
INSERT INTO `wg_timezone` VALUES (158, 'America/Miquelon', '(UTC -02:00) America/Miquelon');
INSERT INTO `wg_timezone` VALUES (159, 'America/Noronha', '(UTC -02:00) America/Noronha');
INSERT INTO `wg_timezone` VALUES (160, 'America/Nuuk', '(UTC -02:00) America/Nuuk');
INSERT INTO `wg_timezone` VALUES (161, 'Atlantic/South_Georgia', '(UTC -02:00) Atlantic/South_Georgia');
INSERT INTO `wg_timezone` VALUES (162, 'Atlantic/Cape_Verde', '(UTC -01:00) Atlantic/Cape_Verde');
INSERT INTO `wg_timezone` VALUES (163, 'Africa/Abidjan', '(UTC -00:00) Africa/Abidjan');
INSERT INTO `wg_timezone` VALUES (164, 'Africa/Accra', '(UTC -00:00) Africa/Accra');
INSERT INTO `wg_timezone` VALUES (165, 'Africa/Bamako', '(UTC -00:00) Africa/Bamako');
INSERT INTO `wg_timezone` VALUES (166, 'Africa/Banjul', '(UTC -00:00) Africa/Banjul');
INSERT INTO `wg_timezone` VALUES (167, 'Africa/Bissau', '(UTC -00:00) Africa/Bissau');
INSERT INTO `wg_timezone` VALUES (168, 'Africa/Casablanca', '(UTC -00:00) Africa/Casablanca');
INSERT INTO `wg_timezone` VALUES (169, 'Africa/Conakry', '(UTC -00:00) Africa/Conakry');
INSERT INTO `wg_timezone` VALUES (170, 'Africa/Dakar', '(UTC -00:00) Africa/Dakar');
INSERT INTO `wg_timezone` VALUES (171, 'Africa/El_Aaiun', '(UTC -00:00) Africa/El_Aaiun');
INSERT INTO `wg_timezone` VALUES (172, 'Africa/Freetown', '(UTC -00:00) Africa/Freetown');
INSERT INTO `wg_timezone` VALUES (173, 'Africa/Lome', '(UTC -00:00) Africa/Lome');
INSERT INTO `wg_timezone` VALUES (174, 'Africa/Monrovia', '(UTC -00:00) Africa/Monrovia');
INSERT INTO `wg_timezone` VALUES (175, 'Africa/Nouakchott', '(UTC -00:00) Africa/Nouakchott');
INSERT INTO `wg_timezone` VALUES (176, 'Africa/Ouagadougou', '(UTC -00:00) Africa/Ouagadougou');
INSERT INTO `wg_timezone` VALUES (177, 'Africa/Sao_Tome', '(UTC -00:00) Africa/Sao_Tome');
INSERT INTO `wg_timezone` VALUES (178, 'America/Danmarkshavn', '(UTC -00:00) America/Danmarkshavn');
INSERT INTO `wg_timezone` VALUES (179, 'America/Scoresbysund', '(UTC -00:00) America/Scoresbysund');
INSERT INTO `wg_timezone` VALUES (180, 'Atlantic/Azores', '(UTC -00:00) Atlantic/Azores');
INSERT INTO `wg_timezone` VALUES (181, 'Atlantic/Reykjavik', '(UTC -00:00) Atlantic/Reykjavik');
INSERT INTO `wg_timezone` VALUES (182, 'Atlantic/St_Helena', '(UTC -00:00) Atlantic/St_Helena');
INSERT INTO `wg_timezone` VALUES (183, 'UTC', '(UTC -00:00) UTC');
INSERT INTO `wg_timezone` VALUES (184, 'Africa/Algiers', '(UTC +01:00) Africa/Algiers');
INSERT INTO `wg_timezone` VALUES (185, 'Africa/Bangui', '(UTC +01:00) Africa/Bangui');
INSERT INTO `wg_timezone` VALUES (186, 'Africa/Brazzaville', '(UTC +01:00) Africa/Brazzaville');
INSERT INTO `wg_timezone` VALUES (187, 'Africa/Douala', '(UTC +01:00) Africa/Douala');
INSERT INTO `wg_timezone` VALUES (188, 'Africa/Kinshasa', '(UTC +01:00) Africa/Kinshasa');
INSERT INTO `wg_timezone` VALUES (189, 'Africa/Lagos', '(UTC +01:00) Africa/Lagos');
INSERT INTO `wg_timezone` VALUES (190, 'Africa/Libreville', '(UTC +01:00) Africa/Libreville');
INSERT INTO `wg_timezone` VALUES (191, 'Africa/Luanda', '(UTC +01:00) Africa/Luanda');
INSERT INTO `wg_timezone` VALUES (192, 'Africa/Malabo', '(UTC +01:00) Africa/Malabo');
INSERT INTO `wg_timezone` VALUES (193, 'Africa/Ndjamena', '(UTC +01:00) Africa/Ndjamena');
INSERT INTO `wg_timezone` VALUES (194, 'Africa/Niamey', '(UTC +01:00) Africa/Niamey');
INSERT INTO `wg_timezone` VALUES (195, 'Africa/Porto-Novo', '(UTC +01:00) Africa/Porto-Novo');
INSERT INTO `wg_timezone` VALUES (196, 'Africa/Tunis', '(UTC +01:00) Africa/Tunis');
INSERT INTO `wg_timezone` VALUES (197, 'Atlantic/Canary', '(UTC +01:00) Atlantic/Canary');
INSERT INTO `wg_timezone` VALUES (198, 'Atlantic/Faroe', '(UTC +01:00) Atlantic/Faroe');
INSERT INTO `wg_timezone` VALUES (199, 'Atlantic/Madeira', '(UTC +01:00) Atlantic/Madeira');
INSERT INTO `wg_timezone` VALUES (200, 'Europe/Dublin', '(UTC +01:00) Europe/Dublin');
INSERT INTO `wg_timezone` VALUES (201, 'Europe/Guernsey', '(UTC +01:00) Europe/Guernsey');
INSERT INTO `wg_timezone` VALUES (202, 'Europe/Isle_of_Man', '(UTC +01:00) Europe/Isle_of_Man');
INSERT INTO `wg_timezone` VALUES (203, 'Europe/Jersey', '(UTC +01:00) Europe/Jersey');
INSERT INTO `wg_timezone` VALUES (204, 'Europe/Lisbon', '(UTC +01:00) Europe/Lisbon');
INSERT INTO `wg_timezone` VALUES (205, 'Europe/London', '(UTC +01:00) Europe/London');
INSERT INTO `wg_timezone` VALUES (206, 'Africa/Blantyre', '(UTC +02:00) Africa/Blantyre');
INSERT INTO `wg_timezone` VALUES (207, 'Africa/Bujumbura', '(UTC +02:00) Africa/Bujumbura');
INSERT INTO `wg_timezone` VALUES (208, 'Africa/Cairo', '(UTC +02:00) Africa/Cairo');
INSERT INTO `wg_timezone` VALUES (209, 'Africa/Ceuta', '(UTC +02:00) Africa/Ceuta');
INSERT INTO `wg_timezone` VALUES (210, 'Africa/Gaborone', '(UTC +02:00) Africa/Gaborone');
INSERT INTO `wg_timezone` VALUES (211, 'Africa/Harare', '(UTC +02:00) Africa/Harare');
INSERT INTO `wg_timezone` VALUES (212, 'Africa/Johannesburg', '(UTC +02:00) Africa/Johannesburg');
INSERT INTO `wg_timezone` VALUES (213, 'Africa/Khartoum', '(UTC +02:00) Africa/Khartoum');
INSERT INTO `wg_timezone` VALUES (214, 'Africa/Kigali', '(UTC +02:00) Africa/Kigali');
INSERT INTO `wg_timezone` VALUES (215, 'Africa/Lubumbashi', '(UTC +02:00) Africa/Lubumbashi');
INSERT INTO `wg_timezone` VALUES (216, 'Africa/Lusaka', '(UTC +02:00) Africa/Lusaka');
INSERT INTO `wg_timezone` VALUES (217, 'Africa/Maputo', '(UTC +02:00) Africa/Maputo');
INSERT INTO `wg_timezone` VALUES (218, 'Africa/Maseru', '(UTC +02:00) Africa/Maseru');
INSERT INTO `wg_timezone` VALUES (219, 'Africa/Mbabane', '(UTC +02:00) Africa/Mbabane');
INSERT INTO `wg_timezone` VALUES (220, 'Africa/Tripoli', '(UTC +02:00) Africa/Tripoli');
INSERT INTO `wg_timezone` VALUES (221, 'Africa/Windhoek', '(UTC +02:00) Africa/Windhoek');
INSERT INTO `wg_timezone` VALUES (222, 'Antarctica/Troll', '(UTC +02:00) Antarctica/Troll');
INSERT INTO `wg_timezone` VALUES (223, 'Europe/Amsterdam', '(UTC +02:00) Europe/Amsterdam');
INSERT INTO `wg_timezone` VALUES (224, 'Europe/Andorra', '(UTC +02:00) Europe/Andorra');
INSERT INTO `wg_timezone` VALUES (225, 'Europe/Belgrade', '(UTC +02:00) Europe/Belgrade');
INSERT INTO `wg_timezone` VALUES (226, 'Europe/Berlin', '(UTC +02:00) Europe/Berlin');
INSERT INTO `wg_timezone` VALUES (227, 'Europe/Bratislava', '(UTC +02:00) Europe/Bratislava');
INSERT INTO `wg_timezone` VALUES (228, 'Europe/Brussels', '(UTC +02:00) Europe/Brussels');
INSERT INTO `wg_timezone` VALUES (229, 'Europe/Budapest', '(UTC +02:00) Europe/Budapest');
INSERT INTO `wg_timezone` VALUES (230, 'Europe/Busingen', '(UTC +02:00) Europe/Busingen');
INSERT INTO `wg_timezone` VALUES (231, 'Europe/Copenhagen', '(UTC +02:00) Europe/Copenhagen');
INSERT INTO `wg_timezone` VALUES (232, 'Europe/Gibraltar', '(UTC +02:00) Europe/Gibraltar');
INSERT INTO `wg_timezone` VALUES (233, 'Europe/Kaliningrad', '(UTC +02:00) Europe/Kaliningrad');
INSERT INTO `wg_timezone` VALUES (234, 'Europe/Ljubljana', '(UTC +02:00) Europe/Ljubljana');
INSERT INTO `wg_timezone` VALUES (235, 'Europe/Luxembourg', '(UTC +02:00) Europe/Luxembourg');
INSERT INTO `wg_timezone` VALUES (236, 'Europe/Madrid', '(UTC +02:00) Europe/Madrid');
INSERT INTO `wg_timezone` VALUES (237, 'Europe/Malta', '(UTC +02:00) Europe/Malta');
INSERT INTO `wg_timezone` VALUES (238, 'Europe/Monaco', '(UTC +02:00) Europe/Monaco');
INSERT INTO `wg_timezone` VALUES (239, 'Europe/Oslo', '(UTC +02:00) Europe/Oslo');
INSERT INTO `wg_timezone` VALUES (240, 'Europe/Paris', '(UTC +02:00) Europe/Paris');
INSERT INTO `wg_timezone` VALUES (241, 'Europe/Podgorica', '(UTC +02:00) Europe/Podgorica');
INSERT INTO `wg_timezone` VALUES (242, 'Europe/Prague', '(UTC +02:00) Europe/Prague');
INSERT INTO `wg_timezone` VALUES (243, 'Europe/Rome', '(UTC +02:00) Europe/Rome');
INSERT INTO `wg_timezone` VALUES (244, 'Europe/San_Marino', '(UTC +02:00) Europe/San_Marino');
INSERT INTO `wg_timezone` VALUES (245, 'Europe/Sarajevo', '(UTC +02:00) Europe/Sarajevo');
INSERT INTO `wg_timezone` VALUES (246, 'Europe/Skopje', '(UTC +02:00) Europe/Skopje');
INSERT INTO `wg_timezone` VALUES (247, 'Europe/Stockholm', '(UTC +02:00) Europe/Stockholm');
INSERT INTO `wg_timezone` VALUES (248, 'Europe/Tirane', '(UTC +02:00) Europe/Tirane');
INSERT INTO `wg_timezone` VALUES (249, 'Europe/Vaduz', '(UTC +02:00) Europe/Vaduz');
INSERT INTO `wg_timezone` VALUES (250, 'Europe/Vatican', '(UTC +02:00) Europe/Vatican');
INSERT INTO `wg_timezone` VALUES (251, 'Europe/Vienna', '(UTC +02:00) Europe/Vienna');
INSERT INTO `wg_timezone` VALUES (252, 'Europe/Warsaw', '(UTC +02:00) Europe/Warsaw');
INSERT INTO `wg_timezone` VALUES (253, 'Europe/Zagreb', '(UTC +02:00) Europe/Zagreb');
INSERT INTO `wg_timezone` VALUES (254, 'Europe/Zurich', '(UTC +02:00) Europe/Zurich');
INSERT INTO `wg_timezone` VALUES (255, 'Africa/Addis_Ababa', '(UTC +03:00) Africa/Addis_Ababa');
INSERT INTO `wg_timezone` VALUES (256, 'Africa/Asmara', '(UTC +03:00) Africa/Asmara');
INSERT INTO `wg_timezone` VALUES (257, 'Africa/Dar_es_Salaam', '(UTC +03:00) Africa/Dar_es_Salaam');
INSERT INTO `wg_timezone` VALUES (258, 'Africa/Djibouti', '(UTC +03:00) Africa/Djibouti');
INSERT INTO `wg_timezone` VALUES (259, 'Africa/Juba', '(UTC +03:00) Africa/Juba');
INSERT INTO `wg_timezone` VALUES (260, 'Africa/Kampala', '(UTC +03:00) Africa/Kampala');
INSERT INTO `wg_timezone` VALUES (261, 'Africa/Mogadishu', '(UTC +03:00) Africa/Mogadishu');
INSERT INTO `wg_timezone` VALUES (262, 'Africa/Nairobi', '(UTC +03:00) Africa/Nairobi');
INSERT INTO `wg_timezone` VALUES (263, 'Antarctica/Syowa', '(UTC +03:00) Antarctica/Syowa');
INSERT INTO `wg_timezone` VALUES (264, 'Asia/Aden', '(UTC +03:00) Asia/Aden');
INSERT INTO `wg_timezone` VALUES (265, 'Asia/Amman', '(UTC +03:00) Asia/Amman');
INSERT INTO `wg_timezone` VALUES (266, 'Asia/Baghdad', '(UTC +03:00) Asia/Baghdad');
INSERT INTO `wg_timezone` VALUES (267, 'Asia/Bahrain', '(UTC +03:00) Asia/Bahrain');
INSERT INTO `wg_timezone` VALUES (268, 'Asia/Beirut', '(UTC +03:00) Asia/Beirut');
INSERT INTO `wg_timezone` VALUES (269, 'Asia/Damascus', '(UTC +03:00) Asia/Damascus');
INSERT INTO `wg_timezone` VALUES (270, 'Asia/Famagusta', '(UTC +03:00) Asia/Famagusta');
INSERT INTO `wg_timezone` VALUES (271, 'Asia/Gaza', '(UTC +03:00) Asia/Gaza');
INSERT INTO `wg_timezone` VALUES (272, 'Asia/Hebron', '(UTC +03:00) Asia/Hebron');
INSERT INTO `wg_timezone` VALUES (273, 'Asia/Jerusalem', '(UTC +03:00) Asia/Jerusalem');
INSERT INTO `wg_timezone` VALUES (274, 'Asia/Kuwait', '(UTC +03:00) Asia/Kuwait');
INSERT INTO `wg_timezone` VALUES (275, 'Asia/Nicosia', '(UTC +03:00) Asia/Nicosia');
INSERT INTO `wg_timezone` VALUES (276, 'Asia/Qatar', '(UTC +03:00) Asia/Qatar');
INSERT INTO `wg_timezone` VALUES (277, 'Asia/Riyadh', '(UTC +03:00) Asia/Riyadh');
INSERT INTO `wg_timezone` VALUES (278, 'Europe/Athens', '(UTC +03:00) Europe/Athens');
INSERT INTO `wg_timezone` VALUES (279, 'Europe/Bucharest', '(UTC +03:00) Europe/Bucharest');
INSERT INTO `wg_timezone` VALUES (280, 'Europe/Chisinau', '(UTC +03:00) Europe/Chisinau');
INSERT INTO `wg_timezone` VALUES (281, 'Europe/Helsinki', '(UTC +03:00) Europe/Helsinki');
INSERT INTO `wg_timezone` VALUES (282, 'Europe/Istanbul', '(UTC +03:00) Europe/Istanbul');
INSERT INTO `wg_timezone` VALUES (283, 'Europe/Kiev', '(UTC +03:00) Europe/Kiev');
INSERT INTO `wg_timezone` VALUES (284, 'Europe/Kirov', '(UTC +03:00) Europe/Kirov');
INSERT INTO `wg_timezone` VALUES (285, 'Europe/Mariehamn', '(UTC +03:00) Europe/Mariehamn');
INSERT INTO `wg_timezone` VALUES (286, 'Europe/Minsk', '(UTC +03:00) Europe/Minsk');
INSERT INTO `wg_timezone` VALUES (287, 'Europe/Moscow', '(UTC +03:00) Europe/Moscow');
INSERT INTO `wg_timezone` VALUES (288, 'Europe/Riga', '(UTC +03:00) Europe/Riga');
INSERT INTO `wg_timezone` VALUES (289, 'Europe/Simferopol', '(UTC +03:00) Europe/Simferopol');
INSERT INTO `wg_timezone` VALUES (290, 'Europe/Sofia', '(UTC +03:00) Europe/Sofia');
INSERT INTO `wg_timezone` VALUES (291, 'Europe/Tallinn', '(UTC +03:00) Europe/Tallinn');
INSERT INTO `wg_timezone` VALUES (292, 'Europe/Uzhgorod', '(UTC +03:00) Europe/Uzhgorod');
INSERT INTO `wg_timezone` VALUES (293, 'Europe/Vilnius', '(UTC +03:00) Europe/Vilnius');
INSERT INTO `wg_timezone` VALUES (294, 'Europe/Zaporozhye', '(UTC +03:00) Europe/Zaporozhye');
INSERT INTO `wg_timezone` VALUES (295, 'Indian/Antananarivo', '(UTC +03:00) Indian/Antananarivo');
INSERT INTO `wg_timezone` VALUES (296, 'Indian/Comoro', '(UTC +03:00) Indian/Comoro');
INSERT INTO `wg_timezone` VALUES (297, 'Indian/Mayotte', '(UTC +03:00) Indian/Mayotte');
INSERT INTO `wg_timezone` VALUES (298, 'Asia/Baku', '(UTC +04:00) Asia/Baku');
INSERT INTO `wg_timezone` VALUES (299, 'Asia/Dubai', '(UTC +04:00) Asia/Dubai');
INSERT INTO `wg_timezone` VALUES (300, 'Asia/Muscat', '(UTC +04:00) Asia/Muscat');
INSERT INTO `wg_timezone` VALUES (301, 'Asia/Tbilisi', '(UTC +04:00) Asia/Tbilisi');
INSERT INTO `wg_timezone` VALUES (302, 'Asia/Yerevan', '(UTC +04:00) Asia/Yerevan');
INSERT INTO `wg_timezone` VALUES (303, 'Europe/Astrakhan', '(UTC +04:00) Europe/Astrakhan');
INSERT INTO `wg_timezone` VALUES (304, 'Europe/Samara', '(UTC +04:00) Europe/Samara');
INSERT INTO `wg_timezone` VALUES (305, 'Europe/Saratov', '(UTC +04:00) Europe/Saratov');
INSERT INTO `wg_timezone` VALUES (306, 'Europe/Ulyanovsk', '(UTC +04:00) Europe/Ulyanovsk');
INSERT INTO `wg_timezone` VALUES (307, 'Europe/Volgograd', '(UTC +04:00) Europe/Volgograd');
INSERT INTO `wg_timezone` VALUES (308, 'Indian/Mahe', '(UTC +04:00) Indian/Mahe');
INSERT INTO `wg_timezone` VALUES (309, 'Indian/Mauritius', '(UTC +04:00) Indian/Mauritius');
INSERT INTO `wg_timezone` VALUES (310, 'Indian/Reunion', '(UTC +04:00) Indian/Reunion');
INSERT INTO `wg_timezone` VALUES (311, 'Asia/Kabul', '(UTC +04:30) Asia/Kabul');
INSERT INTO `wg_timezone` VALUES (312, 'Asia/Tehran', '(UTC +04:30) Asia/Tehran');
INSERT INTO `wg_timezone` VALUES (313, 'Antarctica/Mawson', '(UTC +05:00) Antarctica/Mawson');
INSERT INTO `wg_timezone` VALUES (314, 'Asia/Aqtau', '(UTC +05:00) Asia/Aqtau');
INSERT INTO `wg_timezone` VALUES (315, 'Asia/Aqtobe', '(UTC +05:00) Asia/Aqtobe');
INSERT INTO `wg_timezone` VALUES (316, 'Asia/Ashgabat', '(UTC +05:00) Asia/Ashgabat');
INSERT INTO `wg_timezone` VALUES (317, 'Asia/Atyrau', '(UTC +05:00) Asia/Atyrau');
INSERT INTO `wg_timezone` VALUES (318, 'Asia/Dushanbe', '(UTC +05:00) Asia/Dushanbe');
INSERT INTO `wg_timezone` VALUES (319, 'Asia/Karachi', '(UTC +05:00) Asia/Karachi');
INSERT INTO `wg_timezone` VALUES (320, 'Asia/Oral', '(UTC +05:00) Asia/Oral');
INSERT INTO `wg_timezone` VALUES (321, 'Asia/Qyzylorda', '(UTC +05:00) Asia/Qyzylorda');
INSERT INTO `wg_timezone` VALUES (322, 'Asia/Samarkand', '(UTC +05:00) Asia/Samarkand');
INSERT INTO `wg_timezone` VALUES (323, 'Asia/Tashkent', '(UTC +05:00) Asia/Tashkent');
INSERT INTO `wg_timezone` VALUES (324, 'Asia/Yekaterinburg', '(UTC +05:00) Asia/Yekaterinburg');
INSERT INTO `wg_timezone` VALUES (325, 'Indian/Kerguelen', '(UTC +05:00) Indian/Kerguelen');
INSERT INTO `wg_timezone` VALUES (326, 'Indian/Maldives', '(UTC +05:00) Indian/Maldives');
INSERT INTO `wg_timezone` VALUES (327, 'Asia/Colombo', '(UTC +05:30) Asia/Colombo');
INSERT INTO `wg_timezone` VALUES (328, 'Asia/Kolkata', '(UTC +05:30) Asia/Kolkata');
INSERT INTO `wg_timezone` VALUES (329, 'Asia/Kathmandu', '(UTC +05:45) Asia/Kathmandu');
INSERT INTO `wg_timezone` VALUES (330, 'Antarctica/Vostok', '(UTC +06:00) Antarctica/Vostok');
INSERT INTO `wg_timezone` VALUES (331, 'Asia/Almaty', '(UTC +06:00) Asia/Almaty');
INSERT INTO `wg_timezone` VALUES (332, 'Asia/Bishkek', '(UTC +06:00) Asia/Bishkek');
INSERT INTO `wg_timezone` VALUES (333, 'Asia/Dhaka', '(UTC +06:00) Asia/Dhaka');
INSERT INTO `wg_timezone` VALUES (334, 'Asia/Omsk', '(UTC +06:00) Asia/Omsk');
INSERT INTO `wg_timezone` VALUES (335, 'Asia/Qostanay', '(UTC +06:00) Asia/Qostanay');
INSERT INTO `wg_timezone` VALUES (336, 'Asia/Thimphu', '(UTC +06:00) Asia/Thimphu');
INSERT INTO `wg_timezone` VALUES (337, 'Asia/Urumqi', '(UTC +06:00) Asia/Urumqi');
INSERT INTO `wg_timezone` VALUES (338, 'Indian/Chagos', '(UTC +06:00) Indian/Chagos');
INSERT INTO `wg_timezone` VALUES (339, 'Asia/Yangon', '(UTC +06:30) Asia/Yangon');
INSERT INTO `wg_timezone` VALUES (340, 'Indian/Cocos', '(UTC +06:30) Indian/Cocos');
INSERT INTO `wg_timezone` VALUES (341, 'Antarctica/Davis', '(UTC +07:00) Antarctica/Davis');
INSERT INTO `wg_timezone` VALUES (342, 'Asia/Bangkok', '(UTC +07:00) Asia/Bangkok');
INSERT INTO `wg_timezone` VALUES (343, 'Asia/Barnaul', '(UTC +07:00) Asia/Barnaul');
INSERT INTO `wg_timezone` VALUES (344, 'Asia/Ho_Chi_Minh', '(UTC +07:00) Asia/Ho_Chi_Minh');
INSERT INTO `wg_timezone` VALUES (345, 'Asia/Hovd', '(UTC +07:00) Asia/Hovd');
INSERT INTO `wg_timezone` VALUES (346, 'Asia/Jakarta', '(UTC +07:00) Asia/Jakarta');
INSERT INTO `wg_timezone` VALUES (347, 'Asia/Krasnoyarsk', '(UTC +07:00) Asia/Krasnoyarsk');
INSERT INTO `wg_timezone` VALUES (348, 'Asia/Novokuznetsk', '(UTC +07:00) Asia/Novokuznetsk');
INSERT INTO `wg_timezone` VALUES (349, 'Asia/Novosibirsk', '(UTC +07:00) Asia/Novosibirsk');
INSERT INTO `wg_timezone` VALUES (350, 'Asia/Phnom_Penh', '(UTC +07:00) Asia/Phnom_Penh');
INSERT INTO `wg_timezone` VALUES (351, 'Asia/Pontianak', '(UTC +07:00) Asia/Pontianak');
INSERT INTO `wg_timezone` VALUES (352, 'Asia/Tomsk', '(UTC +07:00) Asia/Tomsk');
INSERT INTO `wg_timezone` VALUES (353, 'Asia/Vientiane', '(UTC +07:00) Asia/Vientiane');
INSERT INTO `wg_timezone` VALUES (354, 'Indian/Christmas', '(UTC +07:00) Indian/Christmas');
INSERT INTO `wg_timezone` VALUES (355, 'Antarctica/Casey', '(UTC +08:00) Antarctica/Casey');
INSERT INTO `wg_timezone` VALUES (356, 'Asia/Brunei', '(UTC +08:00) Asia/Brunei');
INSERT INTO `wg_timezone` VALUES (357, 'Asia/Choibalsan', '(UTC +08:00) Asia/Choibalsan');
INSERT INTO `wg_timezone` VALUES (358, 'Asia/Hong_Kong', '(UTC +08:00) Asia/Hong_Kong');
INSERT INTO `wg_timezone` VALUES (359, 'Asia/Irkutsk', '(UTC +08:00) Asia/Irkutsk');
INSERT INTO `wg_timezone` VALUES (360, 'Asia/Kuala_Lumpur', '(UTC +08:00) Asia/Kuala_Lumpur');
INSERT INTO `wg_timezone` VALUES (361, 'Asia/Kuching', '(UTC +08:00) Asia/Kuching');
INSERT INTO `wg_timezone` VALUES (362, 'Asia/Macau', '(UTC +08:00) Asia/Macau');
INSERT INTO `wg_timezone` VALUES (363, 'Asia/Makassar', '(UTC +08:00) Asia/Makassar');
INSERT INTO `wg_timezone` VALUES (364, 'Asia/Manila', '(UTC +08:00) Asia/Manila');
INSERT INTO `wg_timezone` VALUES (365, 'Asia/Shanghai', '(UTC +08:00) Asia/Shanghai');
INSERT INTO `wg_timezone` VALUES (366, 'Asia/Singapore', '(UTC +08:00) Asia/Singapore');
INSERT INTO `wg_timezone` VALUES (367, 'Asia/Taipei', '(UTC +08:00) Asia/Taipei');
INSERT INTO `wg_timezone` VALUES (368, 'Asia/Ulaanbaatar', '(UTC +08:00) Asia/Ulaanbaatar');
INSERT INTO `wg_timezone` VALUES (369, 'Australia/Perth', '(UTC +08:00) Australia/Perth');
INSERT INTO `wg_timezone` VALUES (370, 'Australia/Eucla', '(UTC +08:45) Australia/Eucla');
INSERT INTO `wg_timezone` VALUES (371, 'Asia/Chita', '(UTC +09:00) Asia/Chita');
INSERT INTO `wg_timezone` VALUES (372, 'Asia/Dili', '(UTC +09:00) Asia/Dili');
INSERT INTO `wg_timezone` VALUES (373, 'Asia/Jayapura', '(UTC +09:00) Asia/Jayapura');
INSERT INTO `wg_timezone` VALUES (374, 'Asia/Khandyga', '(UTC +09:00) Asia/Khandyga');
INSERT INTO `wg_timezone` VALUES (375, 'Asia/Pyongyang', '(UTC +09:00) Asia/Pyongyang');
INSERT INTO `wg_timezone` VALUES (376, 'Asia/Seoul', '(UTC +09:00) Asia/Seoul');
INSERT INTO `wg_timezone` VALUES (377, 'Asia/Tokyo', '(UTC +09:00) Asia/Tokyo');
INSERT INTO `wg_timezone` VALUES (378, 'Asia/Yakutsk', '(UTC +09:00) Asia/Yakutsk');
INSERT INTO `wg_timezone` VALUES (379, 'Pacific/Palau', '(UTC +09:00) Pacific/Palau');
INSERT INTO `wg_timezone` VALUES (380, 'Australia/Adelaide', '(UTC +09:30) Australia/Adelaide');
INSERT INTO `wg_timezone` VALUES (381, 'Australia/Broken_Hill', '(UTC +09:30) Australia/Broken_Hill');
INSERT INTO `wg_timezone` VALUES (382, 'Australia/Darwin', '(UTC +09:30) Australia/Darwin');
INSERT INTO `wg_timezone` VALUES (383, 'Antarctica/DumontDUrville', '(UTC +10:00) Antarctica/DumontDUrville');
INSERT INTO `wg_timezone` VALUES (384, 'Asia/Ust-Nera', '(UTC +10:00) Asia/Ust-Nera');
INSERT INTO `wg_timezone` VALUES (385, 'Asia/Vladivostok', '(UTC +10:00) Asia/Vladivostok');
INSERT INTO `wg_timezone` VALUES (386, 'Australia/Brisbane', '(UTC +10:00) Australia/Brisbane');
INSERT INTO `wg_timezone` VALUES (387, 'Australia/Currie', '(UTC +10:00) Australia/Currie');
INSERT INTO `wg_timezone` VALUES (388, 'Australia/Hobart', '(UTC +10:00) Australia/Hobart');
INSERT INTO `wg_timezone` VALUES (389, 'Australia/Lindeman', '(UTC +10:00) Australia/Lindeman');
INSERT INTO `wg_timezone` VALUES (390, 'Australia/Melbourne', '(UTC +10:00) Australia/Melbourne');
INSERT INTO `wg_timezone` VALUES (391, 'Australia/Sydney', '(UTC +10:00) Australia/Sydney');
INSERT INTO `wg_timezone` VALUES (392, 'Pacific/Chuuk', '(UTC +10:00) Pacific/Chuuk');
INSERT INTO `wg_timezone` VALUES (393, 'Pacific/Guam', '(UTC +10:00) Pacific/Guam');
INSERT INTO `wg_timezone` VALUES (394, 'Pacific/Port_Moresby', '(UTC +10:00) Pacific/Port_Moresby');
INSERT INTO `wg_timezone` VALUES (395, 'Pacific/Saipan', '(UTC +10:00) Pacific/Saipan');
INSERT INTO `wg_timezone` VALUES (396, 'Australia/Lord_Howe', '(UTC +10:30) Australia/Lord_Howe');
INSERT INTO `wg_timezone` VALUES (397, 'Antarctica/Macquarie', '(UTC +11:00) Antarctica/Macquarie');
INSERT INTO `wg_timezone` VALUES (398, 'Asia/Magadan', '(UTC +11:00) Asia/Magadan');
INSERT INTO `wg_timezone` VALUES (399, 'Asia/Sakhalin', '(UTC +11:00) Asia/Sakhalin');
INSERT INTO `wg_timezone` VALUES (400, 'Asia/Srednekolymsk', '(UTC +11:00) Asia/Srednekolymsk');
INSERT INTO `wg_timezone` VALUES (401, 'Pacific/Bougainville', '(UTC +11:00) Pacific/Bougainville');
INSERT INTO `wg_timezone` VALUES (402, 'Pacific/Efate', '(UTC +11:00) Pacific/Efate');
INSERT INTO `wg_timezone` VALUES (403, 'Pacific/Guadalcanal', '(UTC +11:00) Pacific/Guadalcanal');
INSERT INTO `wg_timezone` VALUES (404, 'Pacific/Kosrae', '(UTC +11:00) Pacific/Kosrae');
INSERT INTO `wg_timezone` VALUES (405, 'Pacific/Norfolk', '(UTC +11:00) Pacific/Norfolk');
INSERT INTO `wg_timezone` VALUES (406, 'Pacific/Noumea', '(UTC +11:00) Pacific/Noumea');
INSERT INTO `wg_timezone` VALUES (407, 'Pacific/Pohnpei', '(UTC +11:00) Pacific/Pohnpei');
INSERT INTO `wg_timezone` VALUES (408, 'Antarctica/McMurdo', '(UTC +12:00) Antarctica/McMurdo');
INSERT INTO `wg_timezone` VALUES (409, 'Asia/Anadyr', '(UTC +12:00) Asia/Anadyr');
INSERT INTO `wg_timezone` VALUES (410, 'Asia/Kamchatka', '(UTC +12:00) Asia/Kamchatka');
INSERT INTO `wg_timezone` VALUES (411, 'Pacific/Auckland', '(UTC +12:00) Pacific/Auckland');
INSERT INTO `wg_timezone` VALUES (412, 'Pacific/Fiji', '(UTC +12:00) Pacific/Fiji');
INSERT INTO `wg_timezone` VALUES (413, 'Pacific/Funafuti', '(UTC +12:00) Pacific/Funafuti');
INSERT INTO `wg_timezone` VALUES (414, 'Pacific/Kwajalein', '(UTC +12:00) Pacific/Kwajalein');
INSERT INTO `wg_timezone` VALUES (415, 'Pacific/Majuro', '(UTC +12:00) Pacific/Majuro');
INSERT INTO `wg_timezone` VALUES (416, 'Pacific/Nauru', '(UTC +12:00) Pacific/Nauru');
INSERT INTO `wg_timezone` VALUES (417, 'Pacific/Tarawa', '(UTC +12:00) Pacific/Tarawa');
INSERT INTO `wg_timezone` VALUES (418, 'Pacific/Wake', '(UTC +12:00) Pacific/Wake');
INSERT INTO `wg_timezone` VALUES (419, 'Pacific/Wallis', '(UTC +12:00) Pacific/Wallis');
INSERT INTO `wg_timezone` VALUES (420, 'Pacific/Chatham', '(UTC +12:45) Pacific/Chatham');
INSERT INTO `wg_timezone` VALUES (421, 'Pacific/Apia', '(UTC +13:00) Pacific/Apia');
INSERT INTO `wg_timezone` VALUES (422, 'Pacific/Enderbury', '(UTC +13:00) Pacific/Enderbury');
INSERT INTO `wg_timezone` VALUES (423, 'Pacific/Fakaofo', '(UTC +13:00) Pacific/Fakaofo');
INSERT INTO `wg_timezone` VALUES (424, 'Pacific/Tongatapu', '(UTC +13:00) Pacific/Tongatapu');
INSERT INTO `wg_timezone` VALUES (425, 'Pacific/Kiritimati', '(UTC +14:00) Pacific/Kiritimati');

-- ----------------------------
-- Table structure for wg_user
-- ----------------------------
DROP TABLE IF EXISTS `wg_user`;
CREATE TABLE `wg_user`  (
  `id_user` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `group` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `first_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `last_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `date_birth` date NULL DEFAULT NULL,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `city` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `state` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `country` char(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `zip_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `mobile` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `last_ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `last_access` datetime NOT NULL,
  `picture` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `language` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `tfa` tinyint(1) NOT NULL DEFAULT 0,
  `tfa_secret` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `tfa_code` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `blocked` datetime NULL DEFAULT NULL,
  `email_confirmed` tinyint(1) NOT NULL DEFAULT 0,
  `sms_confirmed` tinyint(1) NOT NULL DEFAULT 0,
  `token` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_user`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wg_user
-- ----------------------------
INSERT INTO `wg_user` VALUES (1, '115b5ad39b853084209caf6824224f6b', 'Admin', 'Admin', NULL, '', '', '', '', '', '', 'admin@admin.com', '$P$BlJCI7pYtFnLwCRZgxCY9syzaOVKDc0', '127.0.0.1', '2025-08-22 07:31:39', 'http://localhost:8080/assets/img/default-user.png', 'en', 0, '', '', NULL, 1, 0, '7e89b4eb08688f1629c81175afe16848', 1, '2023-07-17 22:57:49', '2025-08-22 07:31:39');
INSERT INTO `wg_user` VALUES (2, 'fff26488a4249d76a8de5c0426acb8f7', 'User', 'Regular', '0000-00-00', '', '', '', '', NULL, '08128369546 08128369546 08128369546', 'user@user.com', '$P$BWmuf0sUiiZFQzp1z1vsrb7Zah89mE1', '127.0.0.1', '2025-08-21 05:25:48', '/assets/img/default-user.png', '', 0, '', '', NULL, 0, 0, '2701e9267c83821dc11367261cf2f114', 1, '2025-07-30 05:44:05', '2025-08-21 05:25:48');

-- ----------------------------
-- Table structure for wg_user_group
-- ----------------------------
DROP TABLE IF EXISTS `wg_user_group`;
CREATE TABLE `wg_user_group`  (
  `id_group` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `dashboard` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `rules` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `token` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_group`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wg_user_group
-- ----------------------------
INSERT INTO `wg_user_group` VALUES (1, 'Admin Integrator', 'admin', '{\"token\":[\"token\"],\"Activity\":[\"index\",\"all\"],\"Group\":[\"index\",\"add\",\"edit\",\"store\",\"delete\"],\"My\":[\"index\",\"notification\",\"notification_view\"],\"Newuser\":[\"index\",\"add\",\"edit\",\"store\",\"delete\",\"impersonate\"],\"Notification\":[\"index\",\"add\",\"store\",\"delete\"],\"Profile\":[\"index\",\"store\",\"delete\"],\"Settings\":[\"index\",\"store\",\"oauth\",\"oauth_store\",\"template\",\"template_store\",\"module\",\"module_permission\"],\"Task\":[\"index\",\"add\",\"edit\",\"store\",\"delete\"],\"Tools\":[\"index\",\"Maker\",\"Menu\",\"Ip\",\"ReadJson\",\"WriteJson\",\"Generate\"],\"User\":[\"index\",\"add\",\"edit\",\"store\",\"delete\",\"impersonate\"]}', '115b5ad39b853084209caf6824224f6b', '2021-10-14 20:53:20', '2025-08-21 04:24:30');
INSERT INTO `wg_user_group` VALUES (2, 'IT Manager', 'user', '{\"token\":[\"token\"],\"Newuser\":[\"index\",\"add\",\"edit\",\"store\",\"delete\",\"impersonate\"],\"Tools\":[\"Ip\"]}', 'fff26488a4249d76a8de5c0426acb8f7', '2021-10-14 20:53:20', '2025-08-21 04:39:18');
INSERT INTO `wg_user_group` VALUES (4, 'Finace', 'user', '{\"token\":[\"token\"],\"Newuser\":[\"index\",\"add\"]}', '53dd52ca50fc6c56d27341c43c26c207', '2025-08-21 04:55:41', '2025-08-21 04:56:13');

-- ----------------------------
-- Table structure for wg_user_oauth
-- ----------------------------
DROP TABLE IF EXISTS `wg_user_oauth`;
CREATE TABLE `wg_user_oauth`  (
  `id_user_oauth` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `provider` enum('facebook','google','twitter','linkedin','github','instagram','slack','spotify','reddit','discord','dribbble','dropbox','gitlab','strava','tumblr','twitch','vkontakte','wordpress','yahoo','bitbucket','wechat') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `identifier` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `picture` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_user_oauth`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wg_user_oauth
-- ----------------------------

SET FOREIGN_KEY_CHECKS = 1;
