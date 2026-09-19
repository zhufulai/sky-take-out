/*
 Navicat Premium Dump SQL

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 80043 (8.0.43)
 Source Host           : localhost:3306
 Source Schema         : sky_take_out

 Target Server Type    : MySQL
 Target Server Version : 80043 (8.0.43)
 File Encoding         : 65001

 Date: 26/05/2026 16:49:47
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for address_book
-- ----------------------------
DROP TABLE IF EXISTS `address_book`;
CREATE TABLE `address_book`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` bigint NOT NULL COMMENT '用户id',
  `consignee` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '收货人',
  `sex` varchar(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '性别',
  `phone` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '手机号',
  `province_code` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '省级区划编号',
  `province_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '省级名称',
  `city_code` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '市级区划编号',
  `city_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '市级名称',
  `district_code` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '区级区划编号',
  `district_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '区级名称',
  `detail` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '详细地址',
  `label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '标签',
  `is_default` tinyint(1) NOT NULL DEFAULT 0 COMMENT '默认 0 否 1是',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '地址簿' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of address_book
-- ----------------------------
INSERT INTO `address_book` VALUES (2, 4, '朱富来', '0', '18655512003', '34', '安徽省', '3405', '马鞍山市', '340504', '雨山区', '马鞍山软件园3号楼2809', '1', 0);
INSERT INTO `address_book` VALUES (3, 4, '朱富来', '0', '18655512003', '61', '陕西省', '6101', '西安市', '610116', '长安区', '西安明德理工学院', '3', 1);

-- ----------------------------
-- Table structure for category
-- ----------------------------
DROP TABLE IF EXISTS `category`;
CREATE TABLE `category`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `type` int NULL DEFAULT NULL COMMENT '类型   1 菜品分类 2 套餐分类',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '分类名称',
  `sort` int NOT NULL DEFAULT 0 COMMENT '顺序',
  `status` int NULL DEFAULT NULL COMMENT '分类状态 0:禁用，1:启用',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `create_user` bigint NULL DEFAULT NULL COMMENT '创建人',
  `update_user` bigint NULL DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_category_name`(`name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 23 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '菜品及套餐分类' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of category
-- ----------------------------
INSERT INTO `category` VALUES (11, 1, '酒水饮料', 7, 1, '2022-06-09 22:09:18', '2026-04-18 19:10:49', 1, 1);
INSERT INTO `category` VALUES (12, 1, '传统主食', 6, 1, '2022-06-09 22:09:32', '2026-04-18 19:10:45', 1, 1);
INSERT INTO `category` VALUES (13, 2, '人气套餐', 9, 1, '2022-06-09 22:11:38', '2026-04-18 19:11:03', 1, 1);
INSERT INTO `category` VALUES (15, 2, '商务套餐', 10, 1, '2022-06-09 22:14:10', '2026-04-18 19:11:08', 1, 1);
INSERT INTO `category` VALUES (16, 1, '蜀味烤鱼', 1, 1, '2022-06-09 22:15:37', '2026-04-18 19:10:28', 1, 1);
INSERT INTO `category` VALUES (17, 1, '蜀味牛蛙', 2, 1, '2022-06-09 22:16:14', '2026-04-18 19:10:32', 1, 1);
INSERT INTO `category` VALUES (18, 1, '特色蒸菜', 3, 1, '2022-06-09 22:17:42', '2026-04-18 19:10:35', 1, 1);
INSERT INTO `category` VALUES (19, 1, '新鲜时蔬', 4, 1, '2022-06-09 22:18:12', '2026-04-18 19:10:37', 1, 1);
INSERT INTO `category` VALUES (20, 1, '水煮鱼', 5, 1, '2022-06-09 22:22:29', '2026-04-18 19:10:40', 1, 1);
INSERT INTO `category` VALUES (21, 1, '汤类', 8, 1, '2022-06-10 10:51:47', '2026-04-18 19:10:58', 1, 1);

-- ----------------------------
-- Table structure for dish
-- ----------------------------
DROP TABLE IF EXISTS `dish`;
CREATE TABLE `dish`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '菜品名称',
  `category_id` bigint NOT NULL COMMENT '菜品分类id',
  `price` decimal(10, 2) NULL DEFAULT NULL COMMENT '菜品价格',
  `image` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '图片',
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '描述信息',
  `status` int NULL DEFAULT 1 COMMENT '0 停售 1 起售',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `create_user` bigint NULL DEFAULT NULL COMMENT '创建人',
  `update_user` bigint NULL DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_dish_name`(`name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 76 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '菜品' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of dish
-- ----------------------------
INSERT INTO `dish` VALUES (46, '王老吉', 11, 6.00, 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/d0abae4d-f39c-4630-8f27-ad796d034ea2.png', '', 1, '2022-06-09 22:40:47', '2026-04-15 20:04:56', 1, 1);
INSERT INTO `dish` VALUES (47, '北冰洋', 11, 4.00, 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/072f3447-f834-4599-8fa5-f041f9bca0cc.png', '还是小时候的味道', 1, '2022-06-10 09:18:49', '2026-04-15 20:04:29', 1, 1);
INSERT INTO `dish` VALUES (48, '雪花啤酒', 11, 4.00, 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/b44ae14b-bf26-4126-990c-9959c5def895.png', '', 1, '2022-06-10 09:22:54', '2026-04-15 20:04:00', 1, 1);
INSERT INTO `dish` VALUES (49, '米饭', 12, 2.00, 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/b75492b1-2725-4a4d-9fac-826048624826.png', '精选五常大米', 1, '2022-06-10 09:30:17', '2026-04-15 20:03:35', 1, 1);
INSERT INTO `dish` VALUES (50, '馒头', 12, 1.00, 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/56ee0c6e-372b-44de-9a09-91744d108838.png', '优质面粉', 1, '2022-06-10 09:34:28', '2026-04-15 22:31:34', 1, 1);
INSERT INTO `dish` VALUES (51, '老坛酸菜鱼', 20, 56.00, 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/b9f04c01-cd59-4c9b-96a7-84bceca5dfde.png', '原料：汤，草鱼，酸菜', 1, '2022-06-10 09:40:51', '2026-04-15 20:01:33', 1, 1);
INSERT INTO `dish` VALUES (52, '经典酸菜鮰鱼', 20, 66.00, 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/b61842f0-996e-458f-b0c1-2fd92388c126.png', '原料：酸菜，江团，鮰鱼', 1, '2022-06-10 09:46:02', '2026-04-15 20:07:16', 1, 1);
INSERT INTO `dish` VALUES (53, '蜀味水煮草鱼', 20, 38.00, 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/75f004b7-8b7a-43a4-a565-75e71ebe82d6.png', '原料：草鱼，汤', 1, '2022-06-10 09:48:37', '2026-04-15 20:06:17', 1, 1);
INSERT INTO `dish` VALUES (54, '清炒小油菜', 19, 18.00, 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/64e1e68e-29f7-4a67-a1cb-00008f25cda3.png', '原料：小油菜', 1, '2022-06-10 09:51:46', '2026-04-15 20:07:39', 1, 1);
INSERT INTO `dish` VALUES (55, '蒜蓉娃娃菜', 19, 18.00, 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/11bc704c-ead7-4235-ae0e-cc6329806169.png', '原料：蒜，娃娃菜', 1, '2022-06-10 09:53:37', '2026-04-15 20:08:38', 1, 1);
INSERT INTO `dish` VALUES (56, '清炒西兰花', 19, 18.00, 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/6d79131f-de4b-4c81-b440-0c1017ac5ce8.png', '原料：西兰花', 1, '2022-06-10 09:55:44', '2026-04-15 20:05:41', 1, 1);
INSERT INTO `dish` VALUES (57, '炝炒圆白菜', 19, 18.00, 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/5f7b7cd0-a669-4f1d-bf76-f1377c823838.png', '原料：圆白菜', 1, '2022-06-10 09:58:35', '2026-04-15 20:08:02', 1, 1);
INSERT INTO `dish` VALUES (58, '清蒸鲈鱼', 18, 98.00, 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/12dde39b-fb38-4a46-963c-0ec19e8acbb8.png', '原料：鲈鱼', 1, '2022-06-10 10:12:28', '2026-04-15 20:06:47', 1, 1);
INSERT INTO `dish` VALUES (59, '东坡肘子', 18, 138.00, 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/d39d736e-f4a3-4da5-85ff-7addd4bf2f1a.png', '原料：猪肘棒', 1, '2022-06-10 10:24:03', '2026-04-15 20:05:22', 1, 1);
INSERT INTO `dish` VALUES (60, '梅菜扣肉', 18, 58.00, 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/cb37812f-488e-4bff-a13d-69eca8008028.png', '原料：猪肉，梅菜', 1, '2022-06-10 10:26:03', '2026-04-15 20:01:59', 1, 1);
INSERT INTO `dish` VALUES (61, '剁椒鱼头', 18, 66.00, 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/60eed5d7-92c4-40d9-9b26-0c907cd15366.png', '原料：剁椒鱼头', 1, '2022-06-10 10:28:54', '2026-04-15 22:20:16', 1, 1);
INSERT INTO `dish` VALUES (62, '金汤酸菜牛蛙', 17, 88.00, 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/1e56b818-3b65-4586-b668-6280bc5430cd.png', '原料：鲜活牛蛙，酸菜', 1, '2022-06-10 10:33:05', '2026-04-15 19:59:59', 1, 1);
INSERT INTO `dish` VALUES (63, '香锅牛蛙', 17, 88.00, 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/7741606f-7dda-4e4c-b127-048e61a35861.png', '配料：鲜活牛蛙，莲藕，青笋', 1, '2022-06-10 10:35:40', '2026-04-15 19:59:00', 1, 1);
INSERT INTO `dish` VALUES (64, '馋嘴牛蛙', 17, 88.00, 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/a9b417ab-13ac-4700-9d6a-53ff48ded3f0.png', '配料：鲜活牛蛙，丝瓜，黄豆芽', 1, '2022-06-10 10:37:52', '2026-04-15 19:58:39', 1, 1);
INSERT INTO `dish` VALUES (65, '草鱼', 16, 68.00, 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/0707a07d-384b-4aee-8486-eba58aeefcf1.png', '原料：草鱼，黄豆芽，莲藕', 1, '2022-06-10 10:41:08', '2026-04-15 22:31:45', 1, 1);
INSERT INTO `dish` VALUES (66, '江团鱼', 16, 119.00, 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/e389d415-1106-4e32-aa5f-860575400262.png', '配料：江团鱼，黄豆芽，莲藕', 1, '2022-06-10 10:42:42', '2026-04-15 19:57:45', 1, 1);
INSERT INTO `dish` VALUES (67, '鮰鱼', 16, 72.00, 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/d8aba9cb-1185-4b9c-8191-1cb42000af41.png', '原料：鮰鱼，黄豆芽，莲藕', 1, '2022-06-10 10:43:56', '2026-04-15 19:57:12', 1, 1);
INSERT INTO `dish` VALUES (68, '鸡蛋汤', 21, 4.00, 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/fcc82ac9-4d7d-4f5e-936e-84103e94db81.png', '配料：鸡蛋，紫菜', 1, '2022-06-10 10:54:25', '2026-04-15 19:56:41', 1, 1);
INSERT INTO `dish` VALUES (69, '平菇豆腐汤', 21, 61.99, 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/009b9bf3-933e-441e-8c2a-8617c8105cdb.png', '原料：平菇，豆腐', 1, '2022-06-10 10:55:02', '2026-04-18 19:43:49', 1, 1);
INSERT INTO `dish` VALUES (72, '麻辣烤鱼', 16, 45.00, 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/81272d73-468f-4a8e-abad-8e8682a8a75c.png', '麻辣烤鱼，辣的一比', 1, '2026-04-15 21:19:02', '2026-04-15 21:24:03', 1, 1);
INSERT INTO `dish` VALUES (73, '爆辣牛蛙', 17, 29.00, 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/40dfb500-27b9-4de1-b038-0efd8a8d1955.png', '原料：爆辣牛蛙', 1, '2026-04-15 21:26:42', '2026-04-18 19:11:30', 1, 1);

-- ----------------------------
-- Table structure for dish_flavor
-- ----------------------------
DROP TABLE IF EXISTS `dish_flavor`;
CREATE TABLE `dish_flavor`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `dish_id` bigint NOT NULL COMMENT '菜品',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '口味名称',
  `value` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '口味数据list',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 146 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '菜品口味关系表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of dish_flavor
-- ----------------------------
INSERT INTO `dish_flavor` VALUES (40, 10, '甜味', '[\"无糖\",\"少糖\",\"半糖\",\"多糖\",\"全糖\"]');
INSERT INTO `dish_flavor` VALUES (41, 7, '忌口', '[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]');
INSERT INTO `dish_flavor` VALUES (42, 7, '温度', '[\"热饮\",\"常温\",\"去冰\",\"少冰\",\"多冰\"]');
INSERT INTO `dish_flavor` VALUES (45, 6, '忌口', '[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]');
INSERT INTO `dish_flavor` VALUES (46, 6, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]');
INSERT INTO `dish_flavor` VALUES (47, 5, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]');
INSERT INTO `dish_flavor` VALUES (48, 5, '甜味', '[\"无糖\",\"少糖\",\"半糖\",\"多糖\",\"全糖\"]');
INSERT INTO `dish_flavor` VALUES (49, 2, '甜味', '[\"无糖\",\"少糖\",\"半糖\",\"多糖\",\"全糖\"]');
INSERT INTO `dish_flavor` VALUES (50, 4, '甜味', '[\"无糖\",\"少糖\",\"半糖\",\"多糖\",\"全糖\"]');
INSERT INTO `dish_flavor` VALUES (51, 3, '甜味', '[\"无糖\",\"少糖\",\"半糖\",\"多糖\",\"全糖\"]');
INSERT INTO `dish_flavor` VALUES (52, 3, '忌口', '[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]');
INSERT INTO `dish_flavor` VALUES (118, 67, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]');
INSERT INTO `dish_flavor` VALUES (119, 66, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]');
INSERT INTO `dish_flavor` VALUES (121, 51, '忌口', '[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]');
INSERT INTO `dish_flavor` VALUES (122, 51, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]');
INSERT INTO `dish_flavor` VALUES (123, 60, '忌口', '[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]');
INSERT INTO `dish_flavor` VALUES (124, 56, '忌口', '[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]');
INSERT INTO `dish_flavor` VALUES (125, 53, '忌口', '[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]');
INSERT INTO `dish_flavor` VALUES (126, 53, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]');
INSERT INTO `dish_flavor` VALUES (127, 52, '忌口', '[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]');
INSERT INTO `dish_flavor` VALUES (128, 52, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]');
INSERT INTO `dish_flavor` VALUES (129, 54, '忌口', '[\"不要葱\",\"不要蒜\",\"不要香菜\"]');
INSERT INTO `dish_flavor` VALUES (130, 57, '忌口', '[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]');
INSERT INTO `dish_flavor` VALUES (133, 72, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]');
INSERT INTO `dish_flavor` VALUES (134, 72, '', '[]');
INSERT INTO `dish_flavor` VALUES (141, 65, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]');
INSERT INTO `dish_flavor` VALUES (144, 73, '甜味', '[\"无糖\",\"少糖\",\"半糖\",\"多糖\",\"全糖\"]');
INSERT INTO `dish_flavor` VALUES (145, 73, '', '[]');

-- ----------------------------
-- Table structure for employee
-- ----------------------------
DROP TABLE IF EXISTS `employee`;
CREATE TABLE `employee`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '姓名',
  `username` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '用户名',
  `password` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '密码',
  `phone` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '手机号',
  `sex` varchar(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '性别',
  `id_number` varchar(18) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '身份证号',
  `status` int NOT NULL DEFAULT 1 COMMENT '状态 0:禁用，1:启用',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `create_user` bigint NULL DEFAULT NULL COMMENT '创建人',
  `update_user` bigint NULL DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_username`(`username` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 60 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '员工信息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of employee
-- ----------------------------
INSERT INTO `employee` VALUES (1, '管理员', 'admin', 'e10adc3949ba59abbe56e057f20f883e', '13812312312', '1', '110101199001010047', 1, '2025-02-15 15:51:20', '2025-02-17 09:16:20', 10, 1);
INSERT INTO `employee` VALUES (2, '朱富来', 'zhufulai', 'e10adc3949ba59abbe56e057f20f883e', '18655512003', '1', '340502200308290636', 1, '2026-03-24 18:53:55', '2026-04-12 17:20:08', 1, 1);

-- ----------------------------
-- Table structure for order_detail
-- ----------------------------
DROP TABLE IF EXISTS `order_detail`;
CREATE TABLE `order_detail`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '名字',
  `image` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '图片',
  `order_id` bigint NOT NULL COMMENT '订单id',
  `dish_id` bigint NULL DEFAULT NULL COMMENT '菜品id',
  `setmeal_id` bigint NULL DEFAULT NULL COMMENT '套餐id',
  `dish_flavor` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '口味',
  `number` int NOT NULL DEFAULT 1 COMMENT '数量',
  `amount` decimal(10, 2) NOT NULL COMMENT '金额',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 198 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '订单明细表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of order_detail
-- ----------------------------
INSERT INTO `order_detail` VALUES (5, '江团鱼2斤', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/a101a1e9-8f8b-47b2-afa4-1abd47ea0a87.png', 4, 66, NULL, '不辣', 1, 119.00);
INSERT INTO `order_detail` VALUES (6, '鮰鱼2斤', '/api/api/images/15c90e83-b5b6-42d2-ad56-8f6b80593c32.jpg', 5, 67, NULL, '重辣', 1, 72.00);
INSERT INTO `order_detail` VALUES (7, '馋嘴牛蛙', '/api/api/images/48d19ffe-a092-4b34-9e89-b659d5f39243.jpg', 5, 64, NULL, NULL, 1, 88.00);
INSERT INTO `order_detail` VALUES (8, '香锅牛蛙', '/api/api/images/736aedea-067b-4cf7-963c-ffa1b00dd37e.jpg', 5, 63, NULL, NULL, 1, 88.00);
INSERT INTO `order_detail` VALUES (9, '梅菜扣肉', '/api/api/images/d098946c-ba44-4c86-9b7a-b61a62ac307d.jpg', 5, 60, NULL, '不要香菜', 1, 58.00);
INSERT INTO `order_detail` VALUES (10, '清炒西兰花', '/api/api/images/743e0206-8ae0-4ac4-9de5-b32f7498faea.jpg', 5, 56, NULL, '不要葱', 1, 18.00);
INSERT INTO `order_detail` VALUES (11, '经典酸菜鮰鱼', '/api/api/images/b331b188-a466-4a9e-b222-526fdd840385.jpg', 5, 52, NULL, '不要葱,不辣', 1, 66.00);
INSERT INTO `order_detail` VALUES (12, '米饭', '/api/api/images/3cae3245-2d47-461f-b4cf-d518b099d237.jpg', 5, 49, NULL, NULL, 1, 2.00);
INSERT INTO `order_detail` VALUES (13, '馒头', '/api/api/images/1d071d1e-7db9-44ce-8f5c-8a0305b79595.jpg', 5, 50, NULL, NULL, 4, 1.00);
INSERT INTO `order_detail` VALUES (14, '北冰洋', '/api/api/images/f79cd502-50f0-4d0b-997f-759c911fe7c2.jpg', 5, 47, NULL, NULL, 1, 4.00);
INSERT INTO `order_detail` VALUES (15, '王老吉', '/api/api/images/129d1a85-81b9-49ad-8e07-196518c246d5.jpg', 5, 46, NULL, NULL, 1, 6.00);
INSERT INTO `order_detail` VALUES (16, '鸡蛋汤', '/api/api/images/31cb7228-4a14-48d2-81fa-88b36060b1b1.jpg', 5, 68, NULL, NULL, 1, 4.00);
INSERT INTO `order_detail` VALUES (17, '超值单人餐', '/api/api/images/695a4490-8f4e-4833-b77d-123536406418.jpg', 5, NULL, 35, NULL, 1, 29.99);
INSERT INTO `order_detail` VALUES (18, '鮰鱼2斤', '/api/api/images/15c90e83-b5b6-42d2-ad56-8f6b80593c32.jpg', 6, 67, NULL, '不辣', 26, 72.00);
INSERT INTO `order_detail` VALUES (19, '江团鱼2斤', '/api/api/images/a15becee-3175-43d4-97ea-c3e62d3bd2b2.jpg', 6, 66, NULL, '不辣', 1, 119.00);
INSERT INTO `order_detail` VALUES (20, '草鱼2斤', '/api/api/images/feac6413-e6aa-4342-9d66-c69b5de5ddf3.jpg', 6, 65, NULL, '不辣', 1, 68.00);
INSERT INTO `order_detail` VALUES (21, '江团鱼2斤', '/api/api/images/a15becee-3175-43d4-97ea-c3e62d3bd2b2.jpg', 6, 66, NULL, '重辣', 2, 119.00);
INSERT INTO `order_detail` VALUES (22, '雪花啤酒', '/api/api/images/c6acaee9-9958-4ba7-a991-4297db403f1d.jpg', 6, 48, NULL, NULL, 8, 4.00);
INSERT INTO `order_detail` VALUES (23, '江团鱼2斤', '/api/api/images/a15becee-3175-43d4-97ea-c3e62d3bd2b2.jpg', 7, 66, NULL, '重辣', 8, 119.00);
INSERT INTO `order_detail` VALUES (24, '梅菜扣肉', '/api/api/images/d098946c-ba44-4c86-9b7a-b61a62ac307d.jpg', 7, 60, NULL, '不要葱', 1, 58.00);
INSERT INTO `order_detail` VALUES (25, '北冰洋', '/api/api/images/f79cd502-50f0-4d0b-997f-759c911fe7c2.jpg', 7, 47, NULL, NULL, 4, 4.00);
INSERT INTO `order_detail` VALUES (26, '鸡蛋汤', '/api/api/images/31cb7228-4a14-48d2-81fa-88b36060b1b1.jpg', 7, 68, NULL, NULL, 5, 4.00);
INSERT INTO `order_detail` VALUES (27, '超值单人餐', '/api/api/images/695a4490-8f4e-4833-b77d-123536406418.jpg', 7, NULL, 35, NULL, 3, 29.99);
INSERT INTO `order_detail` VALUES (28, '划算多人餐', '/api/api/images/af970216-0728-40be-8f90-6d86afe27cf1.jpg', 7, NULL, 36, NULL, 3, 69.99);
INSERT INTO `order_detail` VALUES (29, '梅菜扣肉', '/api/api/images/d098946c-ba44-4c86-9b7a-b61a62ac307d.jpg', 7, 60, NULL, '不要香菜', 1, 58.00);
INSERT INTO `order_detail` VALUES (30, '清蒸鲈鱼', '/api/api/images/dcc32588-cfa6-4abb-87bf-0f31169b467d.jpg', 7, 58, NULL, NULL, 2, 98.00);
INSERT INTO `order_detail` VALUES (31, '江团鱼2斤', '/api/api/images/a15becee-3175-43d4-97ea-c3e62d3bd2b2.jpg', 8, 66, NULL, '不辣', 1, 119.00);
INSERT INTO `order_detail` VALUES (32, '江团鱼2斤', '/api/api/images/a15becee-3175-43d4-97ea-c3e62d3bd2b2.jpg', 9, 66, NULL, '中辣', 6, 119.00);
INSERT INTO `order_detail` VALUES (33, '梅菜扣肉', '/api/api/images/d098946c-ba44-4c86-9b7a-b61a62ac307d.jpg', 10, 60, NULL, '不要葱', 1, 58.00);
INSERT INTO `order_detail` VALUES (34, '东坡肘子', '/api/api/images/635bae3b-1f82-48c8-bbf2-69e3e760f8f0.jpg', 10, 59, NULL, NULL, 9, 138.00);
INSERT INTO `order_detail` VALUES (35, '清蒸鲈鱼', '/api/api/images/dcc32588-cfa6-4abb-87bf-0f31169b467d.jpg', 10, 58, NULL, NULL, 3, 98.00);
INSERT INTO `order_detail` VALUES (36, '鸡蛋汤', '/api/api/images/31cb7228-4a14-48d2-81fa-88b36060b1b1.jpg', 10, 68, NULL, NULL, 1, 4.00);
INSERT INTO `order_detail` VALUES (37, '平菇豆腐汤', '/api/api/images/99c68e8e-1cd5-4432-8896-59a01678507a.jpg', 10, 69, NULL, NULL, 1, 60.99);
INSERT INTO `order_detail` VALUES (38, '超值单人餐', '/api/api/images/695a4490-8f4e-4833-b77d-123536406418.jpg', 10, NULL, 35, NULL, 7, 29.99);
INSERT INTO `order_detail` VALUES (39, '梅菜扣肉', '/api/api/images/d098946c-ba44-4c86-9b7a-b61a62ac307d.jpg', 10, 60, NULL, '不要香菜', 1, 58.00);
INSERT INTO `order_detail` VALUES (40, '梅菜扣肉', '/api/api/images/d098946c-ba44-4c86-9b7a-b61a62ac307d.jpg', 10, 60, NULL, '不要蒜', 1, 58.00);
INSERT INTO `order_detail` VALUES (41, '剁椒鱼头', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/60eed5d7-92c4-40d9-9b26-0c907cd15366.png', 11, 61, NULL, NULL, 1, 66.00);
INSERT INTO `order_detail` VALUES (42, '梅菜扣肉', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/cb37812f-488e-4bff-a13d-69eca8008028.png', 11, 60, NULL, '不要葱', 1, 58.00);
INSERT INTO `order_detail` VALUES (43, '老坛酸菜鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/b9f04c01-cd59-4c9b-96a7-84bceca5dfde.png', 12, 51, NULL, '不要葱,不辣', 1, 56.00);
INSERT INTO `order_detail` VALUES (44, '香锅牛蛙', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/7741606f-7dda-4e4c-b127-048e61a35861.png', 12, 63, NULL, NULL, 1, 88.00);
INSERT INTO `order_detail` VALUES (45, '金汤酸菜牛蛙', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/1e56b818-3b65-4586-b668-6280bc5430cd.png', 12, 62, NULL, NULL, 4, 88.00);
INSERT INTO `order_detail` VALUES (46, '馋嘴牛蛙', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/a9b417ab-13ac-4700-9d6a-53ff48ded3f0.png', 12, 64, NULL, NULL, 10, 88.00);
INSERT INTO `order_detail` VALUES (47, '梅菜扣肉', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/cb37812f-488e-4bff-a13d-69eca8008028.png', 12, 60, NULL, '不要香菜', 1, 58.00);
INSERT INTO `order_detail` VALUES (48, '东坡肘子', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/d39d736e-f4a3-4da5-85ff-7addd4bf2f1a.png', 12, 59, NULL, NULL, 12, 138.00);
INSERT INTO `order_detail` VALUES (49, '清蒸鲈鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/12dde39b-fb38-4a46-963c-0ec19e8acbb8.png', 12, 58, NULL, NULL, 5, 98.00);
INSERT INTO `order_detail` VALUES (50, '鮰鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/d8aba9cb-1185-4b9c-8191-1cb42000af41.png', 13, 67, NULL, '不辣', 1, 72.00);
INSERT INTO `order_detail` VALUES (51, '麻辣烤鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/81272d73-468f-4a8e-abad-8e8682a8a75c.png', 14, 72, NULL, '不辣', 6, 45.00);
INSERT INTO `order_detail` VALUES (52, '江团鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/e389d415-1106-4e32-aa5f-860575400262.png', 14, 66, NULL, '重辣', 1, 119.00);
INSERT INTO `order_detail` VALUES (53, '北冰洋', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/072f3447-f834-4599-8fa5-f041f9bca0cc.png', 14, 47, NULL, NULL, 6, 4.00);
INSERT INTO `order_detail` VALUES (54, '清炒西兰花', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/6d79131f-de4b-4c81-b440-0c1017ac5ce8.png', 14, 56, NULL, '不要葱', 1, 18.00);
INSERT INTO `order_detail` VALUES (55, '炝炒圆白菜', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/5f7b7cd0-a669-4f1d-bf76-f1377c823838.png', 14, 57, NULL, '不要葱', 1, 18.00);
INSERT INTO `order_detail` VALUES (56, '清炒小油菜', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/64e1e68e-29f7-4a67-a1cb-00008f25cda3.png', 14, 54, NULL, '不要葱', 1, 18.00);
INSERT INTO `order_detail` VALUES (57, '梅菜扣肉', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/cb37812f-488e-4bff-a13d-69eca8008028.png', 14, 60, NULL, '不要葱', 1, 58.00);
INSERT INTO `order_detail` VALUES (58, '麻辣烤鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/81272d73-468f-4a8e-abad-8e8682a8a75c.png', 14, 72, NULL, '重辣', 1, 45.00);
INSERT INTO `order_detail` VALUES (59, '王老吉', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/d0abae4d-f39c-4630-8f27-ad796d034ea2.png', 14, 46, NULL, NULL, 3, 6.00);
INSERT INTO `order_detail` VALUES (60, '鸡蛋汤', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/fcc82ac9-4d7d-4f5e-936e-84103e94db81.png', 14, 68, NULL, NULL, 4, 4.00);
INSERT INTO `order_detail` VALUES (61, '清炒小油菜', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/64e1e68e-29f7-4a67-a1cb-00008f25cda3.png', 14, 54, NULL, '不要香菜', 2, 18.00);
INSERT INTO `order_detail` VALUES (62, '麻辣烤鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/81272d73-468f-4a8e-abad-8e8682a8a75c.png', 15, 72, NULL, '重辣', 2, 45.00);
INSERT INTO `order_detail` VALUES (63, '鮰鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/d8aba9cb-1185-4b9c-8191-1cb42000af41.png', 15, 67, NULL, '不辣', 1, 72.00);
INSERT INTO `order_detail` VALUES (64, '草鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/0707a07d-384b-4aee-8486-eba58aeefcf1.png', 15, 65, NULL, '中辣', 1, 68.00);
INSERT INTO `order_detail` VALUES (65, '馋嘴牛蛙', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/a9b417ab-13ac-4700-9d6a-53ff48ded3f0.png', 15, 64, NULL, NULL, 5, 88.00);
INSERT INTO `order_detail` VALUES (66, '香锅牛蛙', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/7741606f-7dda-4e4c-b127-048e61a35861.png', 15, 63, NULL, NULL, 3, 88.00);
INSERT INTO `order_detail` VALUES (67, '金汤酸菜牛蛙', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/1e56b818-3b65-4586-b668-6280bc5430cd.png', 15, 62, NULL, NULL, 6, 88.00);
INSERT INTO `order_detail` VALUES (68, '梅菜扣肉', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/cb37812f-488e-4bff-a13d-69eca8008028.png', 15, 60, NULL, '不要葱', 1, 58.00);
INSERT INTO `order_detail` VALUES (69, '清蒸鲈鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/12dde39b-fb38-4a46-963c-0ec19e8acbb8.png', 15, 58, NULL, NULL, 1, 98.00);
INSERT INTO `order_detail` VALUES (70, '清炒西兰花', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/6d79131f-de4b-4c81-b440-0c1017ac5ce8.png', 15, 56, NULL, '不要香菜', 1, 18.00);
INSERT INTO `order_detail` VALUES (71, '经典酸菜鮰鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/b61842f0-996e-458f-b0c1-2fd92388c126.png', 15, 52, NULL, '中辣,不要蒜', 1, 66.00);
INSERT INTO `order_detail` VALUES (72, '老坛酸菜鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/b9f04c01-cd59-4c9b-96a7-84bceca5dfde.png', 15, 51, NULL, '不要葱,中辣', 1, 56.00);
INSERT INTO `order_detail` VALUES (73, '米饭', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/b75492b1-2725-4a4d-9fac-826048624826.png', 15, 49, NULL, NULL, 2, 2.00);
INSERT INTO `order_detail` VALUES (74, '馒头', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/56ee0c6e-372b-44de-9a09-91744d108838.png', 15, 50, NULL, NULL, 2, 1.00);
INSERT INTO `order_detail` VALUES (75, '王老吉', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/d0abae4d-f39c-4630-8f27-ad796d034ea2.png', 15, 46, NULL, NULL, 3, 6.00);
INSERT INTO `order_detail` VALUES (76, '我在学校I后面周末基本上都不出去', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/0707a07d-384b-4aee-8486-eba58aeefcf1.png', 16, 65, NULL, '不辣', 2, 68.00);
INSERT INTO `order_detail` VALUES (77, 'ZhuFuLai', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/56ee0c6e-372b-44de-9a09-91744d108838.png', 16, 50, NULL, NULL, 2, 1.00);
INSERT INTO `order_detail` VALUES (78, '麻辣烤鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/81272d73-468f-4a8e-abad-8e8682a8a75c.png', 17, 72, NULL, '不辣', 1, 45.00);
INSERT INTO `order_detail` VALUES (79, 'I屎I', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/e7ce5a2a-ab76-4384-bcf5-fd804c8c8b45.jpg', 18, 74, NULL, NULL, 30, 0.01);
INSERT INTO `order_detail` VALUES (80, 'I屎I', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/e7ce5a2a-ab76-4384-bcf5-fd804c8c8b45.jpg', 19, 74, NULL, NULL, 15, 0.01);
INSERT INTO `order_detail` VALUES (81, '炝炒圆白菜', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/5f7b7cd0-a669-4f1d-bf76-f1377c823838.png', 20, 57, NULL, '不要葱', 1, 18.00);
INSERT INTO `order_detail` VALUES (82, '清炒西兰花', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/6d79131f-de4b-4c81-b440-0c1017ac5ce8.png', 20, 56, NULL, '不要葱', 1, 18.00);
INSERT INTO `order_detail` VALUES (83, '蒜蓉娃娃菜', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/11bc704c-ead7-4235-ae0e-cc6329806169.png', 20, 55, NULL, NULL, 1, 18.00);
INSERT INTO `order_detail` VALUES (84, '测试数据', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/833ac375-14e5-4220-a673-be3bd0244b58.jpg', 20, 75, NULL, NULL, 1, 12.99);
INSERT INTO `order_detail` VALUES (85, '江团鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/e389d415-1106-4e32-aa5f-860575400262.png', 21, 66, NULL, '不辣', 1, 119.00);
INSERT INTO `order_detail` VALUES (86, '平菇豆腐汤', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/009b9bf3-933e-441e-8c2a-8617c8105cdb.png', 21, 69, NULL, NULL, 1, 61.99);
INSERT INTO `order_detail` VALUES (87, '鸡蛋汤', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/fcc82ac9-4d7d-4f5e-936e-84103e94db81.png', 21, 68, NULL, NULL, 1, 4.00);
INSERT INTO `order_detail` VALUES (88, '麻辣烤鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/81272d73-468f-4a8e-abad-8e8682a8a75c.png', 22, 72, NULL, '重辣', 1, 45.00);
INSERT INTO `order_detail` VALUES (89, '草鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/0707a07d-384b-4aee-8486-eba58aeefcf1.png', 22, 65, NULL, '不辣', 1, 68.00);
INSERT INTO `order_detail` VALUES (90, '北冰洋', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/072f3447-f834-4599-8fa5-f041f9bca0cc.png', 23, 47, NULL, NULL, 60, 4.00);
INSERT INTO `order_detail` VALUES (91, '江团鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/e389d415-1106-4e32-aa5f-860575400262.png', 23, 66, NULL, '中辣', 1, 119.00);
INSERT INTO `order_detail` VALUES (92, '馋嘴牛蛙', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/a9b417ab-13ac-4700-9d6a-53ff48ded3f0.png', 23, 64, NULL, NULL, 20, 88.00);
INSERT INTO `order_detail` VALUES (93, '蒜蓉娃娃菜', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/11bc704c-ead7-4235-ae0e-cc6329806169.png', 23, 55, NULL, NULL, 20, 18.00);
INSERT INTO `order_detail` VALUES (94, '经典酸菜鮰鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/b61842f0-996e-458f-b0c1-2fd92388c126.png', 23, 52, NULL, '不要葱,中辣', 1, 66.00);
INSERT INTO `order_detail` VALUES (95, '老坛酸菜鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/b9f04c01-cd59-4c9b-96a7-84bceca5dfde.png', 23, 51, NULL, '不要葱,中辣', 2, 56.00);
INSERT INTO `order_detail` VALUES (96, '米饭', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/b75492b1-2725-4a4d-9fac-826048624826.png', 23, 49, NULL, NULL, 31, 2.00);
INSERT INTO `order_detail` VALUES (97, '馒头', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/56ee0c6e-372b-44de-9a09-91744d108838.png', 23, 50, NULL, NULL, 31, 1.00);
INSERT INTO `order_detail` VALUES (98, '鸡蛋汤', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/fcc82ac9-4d7d-4f5e-936e-84103e94db81.png', 23, 68, NULL, NULL, 41, 4.00);
INSERT INTO `order_detail` VALUES (99, '平菇豆腐汤', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/009b9bf3-933e-441e-8c2a-8617c8105cdb.png', 23, 69, NULL, NULL, 41, 61.99);
INSERT INTO `order_detail` VALUES (100, '经典酸菜鮰鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/b61842f0-996e-458f-b0c1-2fd92388c126.png', 23, 52, NULL, '不要葱,重辣', 1, 66.00);
INSERT INTO `order_detail` VALUES (101, '清炒小油菜', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/64e1e68e-29f7-4a67-a1cb-00008f25cda3.png', 23, 54, NULL, '不要香菜', 1, 18.00);
INSERT INTO `order_detail` VALUES (102, '炝炒圆白菜', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/5f7b7cd0-a669-4f1d-bf76-f1377c823838.png', 23, 57, NULL, '不要蒜', 1, 18.00);
INSERT INTO `order_detail` VALUES (103, '清炒西兰花', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/6d79131f-de4b-4c81-b440-0c1017ac5ce8.png', 23, 56, NULL, '不要蒜', 1, 18.00);
INSERT INTO `order_detail` VALUES (104, '东坡肘子', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/d39d736e-f4a3-4da5-85ff-7addd4bf2f1a.png', 23, 59, NULL, NULL, 51, 138.00);
INSERT INTO `order_detail` VALUES (105, '清蒸鲈鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/12dde39b-fb38-4a46-963c-0ec19e8acbb8.png', 23, 58, NULL, NULL, 56, 98.00);
INSERT INTO `order_detail` VALUES (106, '剁椒鱼头', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/60eed5d7-92c4-40d9-9b26-0c907cd15366.png', 23, 61, NULL, NULL, 50, 66.00);
INSERT INTO `order_detail` VALUES (107, '香锅牛蛙', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/7741606f-7dda-4e4c-b127-048e61a35861.png', 23, 63, NULL, NULL, 14, 88.00);
INSERT INTO `order_detail` VALUES (108, '金汤酸菜牛蛙', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/1e56b818-3b65-4586-b668-6280bc5430cd.png', 23, 62, NULL, NULL, 6, 88.00);
INSERT INTO `order_detail` VALUES (109, '经典酸菜鮰鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/b61842f0-996e-458f-b0c1-2fd92388c126.png', 24, 52, NULL, '不要葱,不辣', 1, 66.00);
INSERT INTO `order_detail` VALUES (110, '麻辣烤鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/81272d73-468f-4a8e-abad-8e8682a8a75c.png', 25, 72, NULL, '不辣', 1, 45.00);
INSERT INTO `order_detail` VALUES (111, '麻辣烤鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/81272d73-468f-4a8e-abad-8e8682a8a75c.png', 26, 72, NULL, '重辣', 1, 45.00);
INSERT INTO `order_detail` VALUES (112, '草鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/0707a07d-384b-4aee-8486-eba58aeefcf1.png', 26, 65, NULL, '不辣', 1, 68.00);
INSERT INTO `order_detail` VALUES (113, '麻辣烤鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/81272d73-468f-4a8e-abad-8e8682a8a75c.png', 27, 72, NULL, '不辣', 1, 45.00);
INSERT INTO `order_detail` VALUES (114, '炝炒圆白菜', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/5f7b7cd0-a669-4f1d-bf76-f1377c823838.png', 27, 57, NULL, '不要葱', 1, 18.00);
INSERT INTO `order_detail` VALUES (115, '江团鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/e389d415-1106-4e32-aa5f-860575400262.png', 28, 66, NULL, '不辣', 1, 119.00);
INSERT INTO `order_detail` VALUES (116, '香锅牛蛙', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/7741606f-7dda-4e4c-b127-048e61a35861.png', 29, 63, NULL, NULL, 1, 88.00);
INSERT INTO `order_detail` VALUES (117, '鮰鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/d8aba9cb-1185-4b9c-8191-1cb42000af41.png', 30, 67, NULL, '不辣', 1, 72.00);
INSERT INTO `order_detail` VALUES (118, '鮰鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/d8aba9cb-1185-4b9c-8191-1cb42000af41.png', 31, 67, NULL, '不辣', 1, 72.00);
INSERT INTO `order_detail` VALUES (119, '麻辣烤鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/81272d73-468f-4a8e-abad-8e8682a8a75c.png', 32, 72, NULL, '不辣', 1, 45.00);
INSERT INTO `order_detail` VALUES (120, '麻辣烤鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/81272d73-468f-4a8e-abad-8e8682a8a75c.png', 33, 72, NULL, '不辣', 1, 45.00);
INSERT INTO `order_detail` VALUES (121, '麻辣烤鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/81272d73-468f-4a8e-abad-8e8682a8a75c.png', 34, 72, NULL, '不辣', 1, 45.00);
INSERT INTO `order_detail` VALUES (122, '麻辣烤鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/81272d73-468f-4a8e-abad-8e8682a8a75c.png', 35, 72, NULL, '不辣', 1, 45.00);
INSERT INTO `order_detail` VALUES (123, '经典酸菜鮰鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/b61842f0-996e-458f-b0c1-2fd92388c126.png', 36, 52, NULL, '不要葱,不辣', 1, 66.00);
INSERT INTO `order_detail` VALUES (124, '蜀味水煮草鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/75f004b7-8b7a-43a4-a565-75e71ebe82d6.png', 36, 53, NULL, '不要葱,重辣', 1, 38.00);
INSERT INTO `order_detail` VALUES (125, '梅菜扣肉', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/cb37812f-488e-4bff-a13d-69eca8008028.png', 36, 60, NULL, '不要葱', 1, 58.00);
INSERT INTO `order_detail` VALUES (126, '蒜蓉娃娃菜', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/11bc704c-ead7-4235-ae0e-cc6329806169.png', 36, 55, NULL, NULL, 1, 18.00);
INSERT INTO `order_detail` VALUES (127, '炝炒圆白菜', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/5f7b7cd0-a669-4f1d-bf76-f1377c823838.png', 36, 57, NULL, '不要葱', 1, 18.00);
INSERT INTO `order_detail` VALUES (128, '蜀味水煮草鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/75f004b7-8b7a-43a4-a565-75e71ebe82d6.png', 37, 53, NULL, '不要葱,不辣', 1, 38.00);
INSERT INTO `order_detail` VALUES (129, '梅菜扣肉', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/cb37812f-488e-4bff-a13d-69eca8008028.png', 38, 60, NULL, '不要香菜', 1, 58.00);
INSERT INTO `order_detail` VALUES (130, '东坡肘子', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/d39d736e-f4a3-4da5-85ff-7addd4bf2f1a.png', 38, 59, NULL, NULL, 1, 138.00);
INSERT INTO `order_detail` VALUES (131, '剁椒鱼头', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/60eed5d7-92c4-40d9-9b26-0c907cd15366.png', 38, 61, NULL, NULL, 1, 66.00);
INSERT INTO `order_detail` VALUES (132, '清蒸鲈鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/12dde39b-fb38-4a46-963c-0ec19e8acbb8.png', 38, 58, NULL, NULL, 1, 98.00);
INSERT INTO `order_detail` VALUES (133, '金汤酸菜牛蛙', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/1e56b818-3b65-4586-b668-6280bc5430cd.png', 38, 62, NULL, NULL, 5, 88.00);
INSERT INTO `order_detail` VALUES (134, '江团鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/e389d415-1106-4e32-aa5f-860575400262.png', 38, 66, NULL, '不辣', 1, 119.00);
INSERT INTO `order_detail` VALUES (135, '草鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/0707a07d-384b-4aee-8486-eba58aeefcf1.png', 38, 65, NULL, '中辣', 1, 68.00);
INSERT INTO `order_detail` VALUES (136, '米饭', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/b75492b1-2725-4a4d-9fac-826048624826.png', 38, 49, NULL, NULL, 4, 2.00);
INSERT INTO `order_detail` VALUES (137, '雪花啤酒', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/b44ae14b-bf26-4126-990c-9959c5def895.png', 38, 48, NULL, NULL, 3, 4.00);
INSERT INTO `order_detail` VALUES (138, '鮰鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/d8aba9cb-1185-4b9c-8191-1cb42000af41.png', 39, 67, NULL, '中辣', 1, 72.00);
INSERT INTO `order_detail` VALUES (139, '香锅牛蛙', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/7741606f-7dda-4e4c-b127-048e61a35861.png', 39, 63, NULL, NULL, 1, 88.00);
INSERT INTO `order_detail` VALUES (140, '东坡肘子', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/d39d736e-f4a3-4da5-85ff-7addd4bf2f1a.png', 39, 59, NULL, NULL, 3, 138.00);
INSERT INTO `order_detail` VALUES (141, '清蒸鲈鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/12dde39b-fb38-4a46-963c-0ec19e8acbb8.png', 39, 58, NULL, NULL, 3, 98.00);
INSERT INTO `order_detail` VALUES (142, '剁椒鱼头', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/60eed5d7-92c4-40d9-9b26-0c907cd15366.png', 39, 61, NULL, NULL, 2, 66.00);
INSERT INTO `order_detail` VALUES (143, '清炒西兰花', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/6d79131f-de4b-4c81-b440-0c1017ac5ce8.png', 39, 56, NULL, '不要葱', 1, 18.00);
INSERT INTO `order_detail` VALUES (144, '老坛酸菜鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/b9f04c01-cd59-4c9b-96a7-84bceca5dfde.png', 39, 51, NULL, '不要葱,不辣', 1, 56.00);
INSERT INTO `order_detail` VALUES (145, '米饭', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/b75492b1-2725-4a4d-9fac-826048624826.png', 39, 49, NULL, NULL, 4, 2.00);
INSERT INTO `order_detail` VALUES (146, '雪花啤酒', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/b44ae14b-bf26-4126-990c-9959c5def895.png', 39, 48, NULL, NULL, 2, 4.00);
INSERT INTO `order_detail` VALUES (147, '麻辣烤鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/81272d73-468f-4a8e-abad-8e8682a8a75c.png', 40, 72, NULL, '中辣', 1, 45.00);
INSERT INTO `order_detail` VALUES (148, '鮰鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/d8aba9cb-1185-4b9c-8191-1cb42000af41.png', 40, 67, NULL, '不辣', 1, 72.00);
INSERT INTO `order_detail` VALUES (149, '江团鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/e389d415-1106-4e32-aa5f-860575400262.png', 40, 66, NULL, '中辣', 1, 119.00);
INSERT INTO `order_detail` VALUES (150, '经典酸菜鮰鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/b61842f0-996e-458f-b0c1-2fd92388c126.png', 40, 52, NULL, '不要葱,不辣', 1, 66.00);
INSERT INTO `order_detail` VALUES (151, '梅菜扣肉', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/cb37812f-488e-4bff-a13d-69eca8008028.png', 40, 60, NULL, '不要葱', 1, 58.00);
INSERT INTO `order_detail` VALUES (152, '清蒸鲈鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/12dde39b-fb38-4a46-963c-0ec19e8acbb8.png', 40, 58, NULL, NULL, 1, 98.00);
INSERT INTO `order_detail` VALUES (153, '鸡蛋汤', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/fcc82ac9-4d7d-4f5e-936e-84103e94db81.png', 40, 68, NULL, NULL, 1, 4.00);
INSERT INTO `order_detail` VALUES (154, '平菇豆腐汤', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/009b9bf3-933e-441e-8c2a-8617c8105cdb.png', 40, 69, NULL, NULL, 1, 61.99);
INSERT INTO `order_detail` VALUES (155, '麻辣烤鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/81272d73-468f-4a8e-abad-8e8682a8a75c.png', 41, 72, NULL, '中辣', 1, 45.00);
INSERT INTO `order_detail` VALUES (156, '馋嘴牛蛙', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/a9b417ab-13ac-4700-9d6a-53ff48ded3f0.png', 41, 64, NULL, NULL, 2, 88.00);
INSERT INTO `order_detail` VALUES (157, '东坡肘子', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/d39d736e-f4a3-4da5-85ff-7addd4bf2f1a.png', 41, 59, NULL, NULL, 4, 138.00);
INSERT INTO `order_detail` VALUES (158, '清蒸鲈鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/12dde39b-fb38-4a46-963c-0ec19e8acbb8.png', 41, 58, NULL, NULL, 4, 98.00);
INSERT INTO `order_detail` VALUES (159, '蒜蓉娃娃菜', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/11bc704c-ead7-4235-ae0e-cc6329806169.png', 41, 55, NULL, NULL, 4, 18.00);
INSERT INTO `order_detail` VALUES (160, '老坛酸菜鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/b9f04c01-cd59-4c9b-96a7-84bceca5dfde.png', 41, 51, NULL, '不要葱,中辣', 1, 56.00);
INSERT INTO `order_detail` VALUES (161, '米饭', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/b75492b1-2725-4a4d-9fac-826048624826.png', 41, 49, NULL, NULL, 4, 2.00);
INSERT INTO `order_detail` VALUES (162, '北冰洋', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/072f3447-f834-4599-8fa5-f041f9bca0cc.png', 41, 47, NULL, NULL, 3, 4.00);
INSERT INTO `order_detail` VALUES (163, '鸡蛋汤', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/fcc82ac9-4d7d-4f5e-936e-84103e94db81.png', 41, 68, NULL, NULL, 5, 4.00);
INSERT INTO `order_detail` VALUES (164, '鮰鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/d8aba9cb-1185-4b9c-8191-1cb42000af41.png', 42, 67, NULL, '中辣', 1, 72.00);
INSERT INTO `order_detail` VALUES (165, '江团鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/e389d415-1106-4e32-aa5f-860575400262.png', 42, 66, NULL, '微辣', 1, 119.00);
INSERT INTO `order_detail` VALUES (166, '香锅牛蛙', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/7741606f-7dda-4e4c-b127-048e61a35861.png', 42, 63, NULL, NULL, 4, 88.00);
INSERT INTO `order_detail` VALUES (167, '东坡肘子', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/d39d736e-f4a3-4da5-85ff-7addd4bf2f1a.png', 42, 59, NULL, NULL, 7, 138.00);
INSERT INTO `order_detail` VALUES (168, '蒜蓉娃娃菜', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/11bc704c-ead7-4235-ae0e-cc6329806169.png', 42, 55, NULL, NULL, 5, 18.00);
INSERT INTO `order_detail` VALUES (169, '老坛酸菜鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/b9f04c01-cd59-4c9b-96a7-84bceca5dfde.png', 42, 51, NULL, '不要葱,中辣', 1, 56.00);
INSERT INTO `order_detail` VALUES (170, '米饭', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/b75492b1-2725-4a4d-9fac-826048624826.png', 42, 49, NULL, NULL, 7, 2.00);
INSERT INTO `order_detail` VALUES (171, '麻辣烤鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/81272d73-468f-4a8e-abad-8e8682a8a75c.png', 42, 72, NULL, '中辣', 1, 45.00);
INSERT INTO `order_detail` VALUES (172, '草鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/0707a07d-384b-4aee-8486-eba58aeefcf1.png', 42, 65, NULL, '中辣', 1, 68.00);
INSERT INTO `order_detail` VALUES (173, '剁椒鱼头', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/60eed5d7-92c4-40d9-9b26-0c907cd15366.png', 42, 61, NULL, NULL, 4, 66.00);
INSERT INTO `order_detail` VALUES (174, '清炒西兰花', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/6d79131f-de4b-4c81-b440-0c1017ac5ce8.png', 42, 56, NULL, '不要葱', 1, 18.00);
INSERT INTO `order_detail` VALUES (175, '雪花啤酒', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/b44ae14b-bf26-4126-990c-9959c5def895.png', 42, 48, NULL, NULL, 4, 4.00);
INSERT INTO `order_detail` VALUES (176, '鸡蛋汤', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/fcc82ac9-4d7d-4f5e-936e-84103e94db81.png', 42, 68, NULL, NULL, 4, 4.00);
INSERT INTO `order_detail` VALUES (177, '平菇豆腐汤', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/009b9bf3-933e-441e-8c2a-8617c8105cdb.png', 42, 69, NULL, NULL, 3, 61.99);
INSERT INTO `order_detail` VALUES (178, '江团鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/e389d415-1106-4e32-aa5f-860575400262.png', 43, 66, NULL, '中辣', 1, 119.00);
INSERT INTO `order_detail` VALUES (179, '梅菜扣肉', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/cb37812f-488e-4bff-a13d-69eca8008028.png', 43, 60, NULL, '不要葱', 1, 58.00);
INSERT INTO `order_detail` VALUES (180, '东坡肘子', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/d39d736e-f4a3-4da5-85ff-7addd4bf2f1a.png', 43, 59, NULL, NULL, 3, 138.00);
INSERT INTO `order_detail` VALUES (181, '清蒸鲈鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/12dde39b-fb38-4a46-963c-0ec19e8acbb8.png', 43, 58, NULL, NULL, 2, 98.00);
INSERT INTO `order_detail` VALUES (182, '蒜蓉娃娃菜', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/11bc704c-ead7-4235-ae0e-cc6329806169.png', 43, 55, NULL, NULL, 3, 18.00);
INSERT INTO `order_detail` VALUES (183, '经典酸菜鮰鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/b61842f0-996e-458f-b0c1-2fd92388c126.png', 43, 52, NULL, '不要葱,不辣', 1, 66.00);
INSERT INTO `order_detail` VALUES (184, '米饭', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/b75492b1-2725-4a4d-9fac-826048624826.png', 43, 49, NULL, NULL, 3, 2.00);
INSERT INTO `order_detail` VALUES (185, '雪花啤酒', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/b44ae14b-bf26-4126-990c-9959c5def895.png', 43, 48, NULL, NULL, 4, 4.00);
INSERT INTO `order_detail` VALUES (186, '蜀味水煮草鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/75f004b7-8b7a-43a4-a565-75e71ebe82d6.png', 44, 53, NULL, '不要葱,不辣', 1, 38.00);
INSERT INTO `order_detail` VALUES (187, '炝炒圆白菜', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/5f7b7cd0-a669-4f1d-bf76-f1377c823838.png', 44, 57, NULL, '不要葱', 1, 18.00);
INSERT INTO `order_detail` VALUES (188, '剁椒鱼头', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/60eed5d7-92c4-40d9-9b26-0c907cd15366.png', 44, 61, NULL, NULL, 1, 66.00);
INSERT INTO `order_detail` VALUES (189, '东坡肘子', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/d39d736e-f4a3-4da5-85ff-7addd4bf2f1a.png', 44, 59, NULL, NULL, 1, 138.00);
INSERT INTO `order_detail` VALUES (190, '馋嘴牛蛙', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/a9b417ab-13ac-4700-9d6a-53ff48ded3f0.png', 44, 64, NULL, NULL, 1, 88.00);
INSERT INTO `order_detail` VALUES (191, '平菇豆腐汤', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/009b9bf3-933e-441e-8c2a-8617c8105cdb.png', 44, 69, NULL, NULL, 1, 61.99);
INSERT INTO `order_detail` VALUES (192, '麻辣烤鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/81272d73-468f-4a8e-abad-8e8682a8a75c.png', 45, 72, NULL, '不辣', 1, 45.00);
INSERT INTO `order_detail` VALUES (193, '米饭', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/b75492b1-2725-4a4d-9fac-826048624826.png', 45, 49, NULL, NULL, 1, 2.00);
INSERT INTO `order_detail` VALUES (194, '东坡肘子', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/d39d736e-f4a3-4da5-85ff-7addd4bf2f1a.png', 45, 59, NULL, NULL, 1, 138.00);
INSERT INTO `order_detail` VALUES (195, '清蒸鲈鱼', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/12dde39b-fb38-4a46-963c-0ec19e8acbb8.png', 45, 58, NULL, NULL, 1, 98.00);
INSERT INTO `order_detail` VALUES (196, '馋嘴牛蛙', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/a9b417ab-13ac-4700-9d6a-53ff48ded3f0.png', 45, 64, NULL, NULL, 1, 88.00);
INSERT INTO `order_detail` VALUES (197, '鸡蛋汤', 'https://zfl-java-project.oss-cn-zhongwei.aliyuncs.com/fcc82ac9-4d7d-4f5e-936e-84103e94db81.png', 45, 68, NULL, NULL, 1, 4.00);

-- ----------------------------
-- Table structure for orders
-- ----------------------------
DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `number` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '订单号',
  `status` int NOT NULL DEFAULT 1 COMMENT '订单状态 1待付款 2待接单 3已接单 4派送中 5已完成 6已取消 7退款',
  `user_id` bigint NOT NULL COMMENT '下单用户',
  `address_book_id` bigint NOT NULL COMMENT '地址id',
  `order_time` datetime NOT NULL COMMENT '下单时间',
  `checkout_time` datetime NULL DEFAULT NULL COMMENT '结账时间',
  `pay_method` int NOT NULL DEFAULT 1 COMMENT '支付方式 1微信,2支付宝',
  `pay_status` tinyint NOT NULL DEFAULT 0 COMMENT '支付状态 0未支付 1已支付 2退款',
  `amount` decimal(10, 2) NOT NULL COMMENT '实收金额',
  `remark` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '备注',
  `phone` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '手机号',
  `address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '地址',
  `user_name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '用户名称',
  `consignee` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '收货人',
  `cancel_reason` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '订单取消原因',
  `rejection_reason` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '订单拒绝原因',
  `cancel_time` datetime NULL DEFAULT NULL COMMENT '订单取消时间',
  `estimated_delivery_time` datetime NULL DEFAULT NULL COMMENT '预计送达时间',
  `delivery_status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '配送状态  1立即送出  0选择具体时间',
  `delivery_time` datetime NULL DEFAULT NULL COMMENT '送达时间',
  `pack_amount` int NULL DEFAULT NULL COMMENT '打包费',
  `tableware_number` int NULL DEFAULT NULL COMMENT '餐具数量',
  `tableware_status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '餐具数量状态  1按餐量提供  0选择具体数量',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 46 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '订单表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of orders
-- ----------------------------
INSERT INTO `orders` VALUES (4, '1774344421781', 5, 4, 2, '2026-03-24 17:27:02', '2026-03-24 17:27:03', 1, 1, 119.00, '', '18655512003', '马鞍山软件园3号楼2809', NULL, '朱富来', NULL, NULL, NULL, '2026-03-24 17:27:02', 0, '2026-03-24 17:46:57', 1, 0, 0);
INSERT INTO `orders` VALUES (5, '1774345581642', 5, 4, 2, '2026-03-24 17:46:22', '2026-03-24 17:46:24', 1, 1, 439.99, '', '18655512003', '马鞍山软件园3号楼2809', NULL, '朱富来', NULL, NULL, NULL, '2026-03-24 17:46:22', 0, '2026-03-24 17:46:56', 15, 0, 0);
INSERT INTO `orders` VALUES (6, '1774347004769', 5, 4, 2, '2026-03-24 18:10:05', '2026-03-24 18:10:07', 1, 1, 2329.00, '', '18655512003', '马鞍山软件园3号楼2809', NULL, '朱富来', NULL, NULL, NULL, '2026-03-24 18:10:05', 0, '2026-03-24 18:10:26', 38, 0, 0);
INSERT INTO `orders` VALUES (7, '1774349957423', 5, 4, 3, '2026-03-24 18:59:17', '2026-03-24 18:59:19', 1, 1, 1599.94, '', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-03-24 18:59:17', 0, '2026-03-24 18:59:47', 27, 0, 0);
INSERT INTO `orders` VALUES (8, '1774358961829', 5, 4, 3, '2026-03-24 21:29:22', '2026-03-24 21:29:24', 1, 1, 119.00, '', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-03-24 21:29:22', 0, '2026-03-24 21:37:52', 1, 1, 0);
INSERT INTO `orders` VALUES (9, '1774359228948', 5, 4, 3, '2026-03-24 21:33:49', '2026-03-24 21:33:50', 1, 1, 714.00, '', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-03-24 21:33:49', 0, '2026-03-24 21:37:51', 6, 0, 0);
INSERT INTO `orders` VALUES (10, '1775904842133', 5, 4, 3, '2026-04-11 18:54:02', '2026-04-11 18:54:04', 1, 1, 1984.92, '', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-04-11 18:54:02', 0, '2026-04-11 18:56:32', 24, 0, 0);
INSERT INTO `orders` VALUES (11, '1776256397911', 5, 4, 3, '2026-04-15 20:33:18', '2026-04-15 20:33:19', 1, 1, 124.00, '', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-04-15 20:33:18', 0, '2026-04-15 20:56:11', 2, 0, 0);
INSERT INTO `orders` VALUES (12, '1776257736410', 5, 4, 3, '2026-04-15 20:55:36', '2026-04-15 20:55:39', 1, 1, 3580.00, '', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-04-15 20:55:36', 0, '2026-04-15 20:56:11', 34, 0, 0);
INSERT INTO `orders` VALUES (13, '1776258154226', 6, 4, 3, '2026-04-15 21:02:34', NULL, 1, 0, 72.00, '', '18655512003', '西安明德理工学院', NULL, '朱富来', '订单超时，自动取消', NULL, '2026-04-15 21:18:00', '2026-04-15 21:02:34', 0, NULL, 1, 0, 0);
INSERT INTO `orders` VALUES (14, '1776260471883', 5, 4, 3, '2026-04-15 21:41:12', '2026-04-15 21:41:14', 1, 1, 640.00, '', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-04-15 21:41:12', 0, '2026-04-15 21:41:33', 27, 0, 0);
INSERT INTO `orders` VALUES (15, '1776260737133', 5, 4, 3, '2026-04-15 21:45:37', '2026-04-15 21:45:39', 1, 1, 1782.00, '', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-04-15 21:45:37', 0, '2026-04-17 08:15:43', 30, 0, 0);
INSERT INTO `orders` VALUES (16, '1776509343919', 5, 4, 3, '2026-04-18 18:49:04', '2026-04-18 18:49:06', 1, 1, 138.00, '', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-04-18 18:49:04', 0, '2026-04-18 18:49:27', 4, 0, 0);
INSERT INTO `orders` VALUES (17, '1776509426459', 5, 4, 3, '2026-04-18 18:50:26', '2026-04-18 18:50:28', 1, 1, 45.00, '', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-04-18 18:50:26', 0, '2026-04-18 18:51:50', 1, 0, 0);
INSERT INTO `orders` VALUES (18, '1776511729706', 5, 4, 5, '2026-04-18 19:28:50', '2026-04-18 19:28:52', 1, 1, 0.30, '我特别爱吃，真的！！！', '18655511111', '西安明德理工学院', NULL, '王思博', NULL, NULL, NULL, '2026-04-18 19:28:50', 0, '2026-04-25 09:48:42', 30, 0, 0);
INSERT INTO `orders` VALUES (19, '1776512054732', 5, 4, 5, '2026-04-18 19:34:15', '2026-04-18 19:34:17', 1, 1, 0.15, '趁热送过来！！！', '18655511111', '西安明德理工学院', NULL, '王思博', NULL, NULL, NULL, '2026-04-18 19:34:15', 0, '2026-04-25 09:48:42', 15, 0, 0);
INSERT INTO `orders` VALUES (20, '1777081685800', 5, 4, 5, '2026-04-25 09:48:06', '2026-04-25 09:48:08', 1, 1, 66.99, '', '18655511111', '西安明德理工学院', NULL, '王思博', NULL, NULL, NULL, '2026-04-25 09:48:06', 0, '2026-04-25 09:48:41', 4, 0, 0);
INSERT INTO `orders` VALUES (21, '1777082590878', 6, 4, 5, '2026-04-25 10:03:11', NULL, 1, 0, 184.99, '', '18655511111', '西安明德理工学院', NULL, '王思博', '订单量较多，暂时无法接单', NULL, '2026-04-25 10:09:19', '2026-04-25 10:03:11', 0, NULL, 3, 0, 0);
INSERT INTO `orders` VALUES (22, '1777082659457', 5, 4, 3, '2026-04-25 10:04:19', '2026-04-25 10:04:21', 1, 1, 113.00, '', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-04-25 10:04:19', 0, '2026-04-25 10:07:32', 2, 0, 0);
INSERT INTO `orders` VALUES (23, '1777083229436', 5, 4, 3, '2026-04-25 10:13:49', '2026-04-25 10:13:51', 1, 1, 23161.59, '', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-04-25 10:13:49', 0, '2026-04-25 10:14:06', 429, 0, 0);
INSERT INTO `orders` VALUES (24, '1777086023309', 6, 4, 3, '2026-04-25 11:00:23', NULL, 1, 0, 66.00, '', '18655512003', '西安明德理工学院', NULL, '朱富来', '订单超时，自动取消', NULL, '2026-04-25 11:16:00', '2026-04-25 11:00:23', 0, NULL, 1, 0, 0);
INSERT INTO `orders` VALUES (25, '1777087229412', 6, 4, 3, '2026-04-25 11:20:29', NULL, 1, 0, 45.00, '', '18655512003', '西安明德理工学院', NULL, '朱富来', '客户电话取消', NULL, '2026-04-25 11:37:05', '2026-04-25 11:20:29', 0, NULL, 1, 0, 0);
INSERT INTO `orders` VALUES (26, '1777088295690', 5, 4, 3, '2026-04-25 11:38:16', '2026-04-25 11:38:18', 1, 1, 113.00, '', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-04-25 11:38:16', 0, '2026-04-25 11:40:43', 2, 1, 0);
INSERT INTO `orders` VALUES (27, '1777088392287', 5, 4, 3, '2026-04-25 11:39:52', '2026-04-25 11:39:54', 1, 1, 63.00, '', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-04-25 11:39:52', 0, '2026-04-25 11:40:43', 2, 0, 0);
INSERT INTO `orders` VALUES (28, '1777090901209', 5, 4, 3, '2026-04-25 12:21:41', '2026-04-25 12:21:43', 1, 1, 119.00, '', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-04-25 12:21:41', 0, '2026-04-25 12:23:43', 1, 0, 0);
INSERT INTO `orders` VALUES (29, '1777090980399', 5, 4, 3, '2026-04-25 12:23:00', '2026-04-25 12:23:02', 1, 1, 88.00, '', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-04-25 12:23:00', 0, '2026-04-25 12:27:13', 1, 0, 0);
INSERT INTO `orders` VALUES (30, '1777091204968', 5, 4, 3, '2026-04-25 12:26:45', '2026-04-25 12:26:47', 1, 1, 72.00, '', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-04-25 12:26:45', 0, '2026-04-25 12:27:13', 1, 0, 0);
INSERT INTO `orders` VALUES (31, '1777091275999', 5, 4, 3, '2026-04-25 12:27:56', '2026-04-25 12:27:58', 1, 1, 72.00, '', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-04-25 12:27:56', 0, '2026-04-25 12:51:49', 1, 0, 0);
INSERT INTO `orders` VALUES (32, '1777091491527', 5, 4, 3, '2026-04-25 12:31:32', '2026-04-25 12:31:33', 1, 1, 45.00, '', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-04-25 12:31:32', 0, '2026-04-25 12:51:49', 1, 0, 0);
INSERT INTO `orders` VALUES (33, '1777091628762', 5, 4, 3, '2026-04-25 12:33:49', '2026-04-25 12:33:50', 1, 1, 45.00, '', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-04-25 12:33:49', 0, '2026-04-25 12:51:48', 1, 0, 0);
INSERT INTO `orders` VALUES (34, '1777092469906', 5, 4, 3, '2026-04-25 12:47:50', '2026-04-25 12:47:52', 1, 1, 45.00, '', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-04-25 12:47:50', 0, '2026-04-25 12:51:48', 1, 0, 0);
INSERT INTO `orders` VALUES (35, '1777092570523', 5, 4, 3, '2026-04-25 12:49:31', '2026-04-25 12:49:32', 1, 1, 45.00, '', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-04-25 12:49:31', 0, '2026-04-25 12:51:47', 1, 0, 0);
INSERT INTO `orders` VALUES (36, '1777092625371', 5, 4, 3, '2026-04-25 12:50:25', '2026-04-25 12:50:27', 1, 1, 198.00, '', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-04-25 12:50:25', 0, '2026-04-25 12:51:47', 5, 0, 0);
INSERT INTO `orders` VALUES (37, '1777092763482', 5, 4, 3, '2026-04-25 12:52:43', '2026-04-25 12:52:45', 1, 1, 38.00, '', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-04-25 12:52:43', 0, '2026-04-25 12:53:29', 1, 0, 0);
INSERT INTO `orders` VALUES (38, '1777093083472', 6, 4, 3, '2026-04-25 12:58:03', NULL, 1, 0, 1007.00, '', '18655512003', '西安明德理工学院', NULL, '朱富来', '订单超时，自动取消', NULL, '2026-04-25 13:14:00', '2026-04-25 12:58:03', 0, NULL, 18, 0, 0);
INSERT INTO `orders` VALUES (39, '1777093134199', 5, 4, 3, '2026-04-25 12:58:54', '2026-04-25 12:58:56', 1, 1, 1090.00, '', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-04-25 12:58:54', 0, '2026-04-25 12:59:51', 18, 0, 0);
INSERT INTO `orders` VALUES (40, '1777093444537', 5, 4, 3, '2026-04-25 13:04:05', '2026-04-25 13:04:06', 1, 1, 523.99, '', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-04-25 13:04:05', 0, '2026-05-12 21:17:19', 8, 0, 0);
INSERT INTO `orders` VALUES (41, '1777093635619', 5, 4, 3, '2026-04-25 13:07:16', '2026-04-25 13:07:17', 1, 1, 1333.00, '', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-04-25 13:07:16', 0, '2026-05-12 21:17:18', 28, 0, 0);
INSERT INTO `orders` VALUES (42, '1777094265224', 5, 4, 3, '2026-04-25 13:17:45', '2026-04-25 13:17:47', 1, 1, 2281.97, '送到一楼给我打电话！', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-04-25 13:17:45', 0, '2026-05-12 21:17:17', 44, 0, 0);
INSERT INTO `orders` VALUES (43, '1777094392723', 5, 4, 3, '2026-04-25 13:19:53', '2026-04-25 13:19:55', 1, 1, 929.00, '送到一楼给我打电话', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-04-25 13:19:53', 0, '2026-05-12 21:17:17', 18, 2, 0);
INSERT INTO `orders` VALUES (44, '1778591687299', 5, 4, 3, '2026-05-12 21:14:47', '2026-05-12 21:14:49', 1, 1, 409.99, '', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-05-12 21:14:47', 0, '2026-05-12 21:17:16', 6, 0, 0);
INSERT INTO `orders` VALUES (45, '1778591787243', 5, 4, 3, '2026-05-12 21:16:27', '2026-05-12 21:16:30', 1, 1, 375.00, '', '18655512003', '西安明德理工学院', NULL, '朱富来', NULL, NULL, NULL, '2026-05-12 21:16:27', 0, '2026-05-12 21:17:15', 6, 0, 0);

-- ----------------------------
-- Table structure for setmeal
-- ----------------------------
DROP TABLE IF EXISTS `setmeal`;
CREATE TABLE `setmeal`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `category_id` bigint NOT NULL COMMENT '菜品分类id',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '套餐名称',
  `price` decimal(10, 2) NOT NULL COMMENT '套餐价格',
  `status` int NULL DEFAULT 1 COMMENT '售卖状态 0:停售 1:起售',
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '描述信息',
  `image` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '图片',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `create_user` bigint NULL DEFAULT NULL COMMENT '创建人',
  `update_user` bigint NULL DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_setmeal_name`(`name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 37 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '套餐' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of setmeal
-- ----------------------------
INSERT INTO `setmeal` VALUES (35, 13, '超值单人餐', 29.99, 1, '', '/api/api/images/695a4490-8f4e-4833-b77d-123536406418.jpg', '2026-03-24 17:37:52', '2026-04-25 11:28:01', 2, 1);
INSERT INTO `setmeal` VALUES (36, 13, '划算多人餐', 69.99, 1, '', '/api/api/images/af970216-0728-40be-8f90-6d86afe27cf1.jpg', '2026-03-24 17:39:18', '2026-04-25 11:27:58', 2, 1);

-- ----------------------------
-- Table structure for setmeal_dish
-- ----------------------------
DROP TABLE IF EXISTS `setmeal_dish`;
CREATE TABLE `setmeal_dish`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `setmeal_id` bigint NULL DEFAULT NULL COMMENT '套餐id',
  `dish_id` bigint NULL DEFAULT NULL COMMENT '菜品id',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '菜品名称 （冗余字段）',
  `price` decimal(10, 2) NULL DEFAULT NULL COMMENT '菜品单价（冗余字段）',
  `copies` int NULL DEFAULT NULL COMMENT '菜品份数',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 69 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '套餐菜品关系' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of setmeal_dish
-- ----------------------------
INSERT INTO `setmeal_dish` VALUES (56, 36, 47, '北冰洋', 4.00, 1);
INSERT INTO `setmeal_dish` VALUES (57, 36, 48, '雪花啤酒', 4.00, 1);
INSERT INTO `setmeal_dish` VALUES (58, 36, 49, '米饭', 2.00, 1);
INSERT INTO `setmeal_dish` VALUES (59, 36, 63, '香锅牛蛙', 88.00, 1);
INSERT INTO `setmeal_dish` VALUES (60, 36, 55, '蒜蓉娃娃菜', 18.00, 1);
INSERT INTO `setmeal_dish` VALUES (61, 36, 69, '平菇豆腐汤', 6.00, 1);
INSERT INTO `setmeal_dish` VALUES (62, 36, 52, '经典酸菜鮰鱼', 66.00, 1);
INSERT INTO `setmeal_dish` VALUES (63, 36, 66, '江团鱼2斤', 119.00, 1);
INSERT INTO `setmeal_dish` VALUES (64, 35, 63, '香锅牛蛙', 88.00, 1);
INSERT INTO `setmeal_dish` VALUES (65, 35, 59, '东坡肘子', 138.00, 1);
INSERT INTO `setmeal_dish` VALUES (66, 35, 51, '老坛酸菜鱼', 56.00, 1);
INSERT INTO `setmeal_dish` VALUES (67, 35, 49, '米饭', 2.00, 1);
INSERT INTO `setmeal_dish` VALUES (68, 35, 47, '北冰洋', 4.00, 1);

-- ----------------------------
-- Table structure for shopping_cart
-- ----------------------------
DROP TABLE IF EXISTS `shopping_cart`;
CREATE TABLE `shopping_cart`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '商品名称',
  `image` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '图片',
  `user_id` bigint NOT NULL COMMENT '主键',
  `dish_id` bigint NULL DEFAULT NULL COMMENT '菜品id',
  `setmeal_id` bigint NULL DEFAULT NULL COMMENT '套餐id',
  `dish_flavor` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '口味',
  `number` int NOT NULL DEFAULT 1 COMMENT '数量',
  `amount` decimal(10, 2) NOT NULL COMMENT '金额',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 225 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '购物车' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of shopping_cart
-- ----------------------------

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `openid` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '微信用户唯一标识',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '姓名',
  `phone` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '手机号',
  `sex` varchar(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '性别',
  `id_number` varchar(18) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '身份证号',
  `avatar` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '头像',
  `create_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '用户信息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (4, '999999', NULL, NULL, NULL, NULL, NULL, '2026-03-24 17:11:01');

SET FOREIGN_KEY_CHECKS = 1;
