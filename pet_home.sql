-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户名',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '密码',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '邮箱',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '电话',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '头像',
  `role` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'user' COMMENT '角色(admin/user)',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '状态(0:禁用,1:启用)',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_username`(`username` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (1, 'admin', '$2a$10$TzGywDt4H5qfb.Z.y0dfLu.RJ2p9y2Mx2o2.rq.PuV.xo.k.N.q0C', 'admin@example.com', '13800138000', '/img/1747414610294.jpg', 'admin', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `user` VALUES (2, 'testuser', '$2a$10$TzGywDt4H5qfb.Z.y0dfLu.RJ2p9y2Mx2o2.rq.PuV.xo.k.N.q0C', 'user@example.com', '13800138001', '/img/1747414610294.jpg', 'user', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `user` VALUES (3, 'lisi', '$2a$10$TzGywDt4H5qfb.Z.y0dfLu.RJ2p9y2Mx2o2.rq.PuV.xo.k.N.q0C', 'lisi@example.com', '13800138002', '/img/1747414610294.jpg', 'user', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');

-- ----------------------------
-- Table structure for pet_category
-- ----------------------------
DROP TABLE IF EXISTS `pet_category`;
CREATE TABLE `pet_category`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '分类ID',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '分类名称',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '分类描述',
  `icon` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '分类图标',
  `sort_order` int NULL DEFAULT 0 COMMENT '排序',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '状态(0:停用,1:启用)',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '宠物分类表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of pet_category
-- ----------------------------
INSERT INTO `pet_category` VALUES (1, '狗', '犬类宠物', 'dog', 1, 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `pet_category` VALUES (2, '猫', '猫类宠物', 'cat', 2, 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `pet_category` VALUES (3, '兔子', '兔子类宠物', 'rabbit', 3, 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `pet_category` VALUES (4, '仓鼠', '仓鼠类宠物', 'hamster', 4, 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');

-- ----------------------------
-- Table structure for pet
-- ----------------------------
DROP TABLE IF EXISTS `pet`;
CREATE TABLE `pet`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '宠物ID',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '宠物名称',
  `breed` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '品种',
  `age` int NOT NULL COMMENT '年龄',
  `gender` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '性别',
  `health_status` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '健康状况',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '描述',
  `images` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '图片',
  `adoption_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '可领养' COMMENT '领养状态',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `category_id` bigint NOT NULL COMMENT '分类ID',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_category_id`(`category_id` ASC) USING BTREE,
  CONSTRAINT `fk_pet_category` FOREIGN KEY (`category_id`) REFERENCES `pet_category` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '宠物信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of pet
-- ----------------------------
INSERT INTO `pet` VALUES (1, '花花', '英国短毛猫', 2, '母', '健康', '花花是一只活泼可爱的英短，性格温顺，非常亲人。', '/img/1747414602722.jpg', '可领养', '2025-05-13 22:32:13', '2025-05-17 00:56:44', 1);
INSERT INTO `pet` VALUES (2, '奇奇', '金毛', 1, '公', '健康', '奇奇是一只阳光开朗的金毛，喜欢户外活动，对小孩子很友好。', '/img/1747414582496.jpg,/img/1747414584634.jpg', '可领养', '2025-05-13 22:32:13', '2025-05-17 00:56:25', 2);
INSERT INTO `pet` VALUES (3, '豆豆', '美国短毛猫', 3, '公', '健康', '豆豆性格独立，但也非常黏人，喜欢被抚摸。', '/img/1747414594072.jpg,/img/1747414596660.jpg', '可领养', '2025-05-13 22:32:13', '2025-05-17 00:56:37', 1);
INSERT INTO `pet` VALUES (4, '小白', '博美', 1, '母', '健康', '小白是一只聪明伶俐的博美犬，毛色洁白如雪，性格活泼好动。', '/img/1747414568925.jpg', '已领养', '2025-05-13 22:32:13', '2025-05-17 00:56:14', 2);
INSERT INTO `pet` VALUES (5, '小黑', '拉布拉多', 2, '公', '健康', '小黑性格温顺友善，是理想的家庭伴侣犬，喜欢游泳和捡球游戏。', '/img/1747414576282.jpg', '可领养', '2025-05-13 22:32:13', '2025-05-17 00:56:19', 2);
INSERT INTO `pet` VALUES (6, '咪咪', '暹罗猫', 2, '母', '健康', '咪咪是一只优雅的暹罗猫，叫声甜美，喜欢与人互动。', '/img/1747414553803.jpg', '可领养', '2025-05-13 22:32:13', '2025-05-17 00:56:09', 1);
INSERT INTO `pet` VALUES (7, '旺财', '哈士奇', 3, '公', '健康', '旺财精力充沛，外表帅气，虽然有时调皮但非常忠诚。', '/img/1747414540694.jpg', '可领养', '2025-05-13 22:32:13', '2025-05-17 00:56:03', 2);
INSERT INTO `pet` VALUES (8, '小橘', '橘猫', 4, '公', '健康', '小橘是一只圆滚滚的橘猫，贪吃可爱，最喜欢晒太阳和睡觉。', '/img/1747414528084.jpg', '可领养', '2025-05-13 22:32:13', '2025-05-17 00:55:58', 1);
INSERT INTO `pet` VALUES (9, '雪球', '萨摩耶', 2, '母', '健康', '雪球毛色雪白，笑容甜美，性格温和，是优秀的家庭犬。', '/img/1747414515858.jpg', '可领养', '2025-05-13 22:32:13', '2025-05-17 00:55:52', 2);
INSERT INTO `pet` VALUES (10, '灰灰', '英短', 1, '公', '健康', '灰灰是一只灰色的英国短毛猫，性格温顺，容易相处。', '/img/1747414502723.jpg', '可领养', '2025-05-13 22:32:13', '2025-05-17 00:55:46', 1);
INSERT INTO `pet` VALUES (11, '大黄', '中华田园犬', 3, '公', '健康', '大黄是中国本土犬种，忠诚勇敢，适应能力强，是优秀的看家犬。', '/img/1747414488544.jpg', '可领养', '2025-05-13 22:32:13', '2025-05-17 00:55:40', 2);
INSERT INTO `pet` VALUES (12, '奶茶', '布偶猫', 2, '母', '健康', '奶茶是一只美丽的布偶猫，性格温顺粘人，有着迷人的蓝眼睛。', '/img/1747414474835.jpg', '可领养', '2025-05-13 22:32:13', '2025-05-17 00:55:33', 1);
INSERT INTO `pet` VALUES (13, '小乖', '泰迪', 1, '母', '健康', '小乖是一只聪明可爱的泰迪犬，毛发卷曲，不掉毛，适合家庭饲养。', '/img/1747414459141.jpg', '可领养', '2025-05-13 22:32:13', '2025-05-17 00:55:26', 2);
INSERT INTO `pet` VALUES (14, '小花', '田园猫', 1, '公', '健康', '小花是一只活泼的田园猫，身体健康，捕鼠能力出众。', '/img/1747414444361.jpg', '可领养', '2025-05-13 22:32:13', '2025-05-17 00:55:19', 1);

-- ----------------------------
-- Table structure for service_category
-- ----------------------------
DROP TABLE IF EXISTS `service_category`;
CREATE TABLE `service_category`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '分类ID',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '分类名称',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '分类描述',
  `icon` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '分类图标',
  `sort_order` int NULL DEFAULT 0 COMMENT '排序',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '状态(0:停用,1:启用)',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '服务分类表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of service_category
-- ----------------------------
INSERT INTO `service_category` VALUES (1, '美容服务', '提供专业的宠物美容服务', 'beauty', 1, 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `service_category` VALUES (2, '洗浴服务', '提供专业的宠物洗浴服务', 'shower', 2, 1, '2025-05-13 22:32:13', '2025-05-15 02:54:11');
INSERT INTO `service_category` VALUES (3, '体检服务', '提供全面的宠物健康体检', 'stethoscope', 3, 0, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `service_category` VALUES (4, '寄养服务', '提供舒适的宠物寄养环境', 'home', 4, 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');

-- ----------------------------
-- Table structure for service
-- ----------------------------
DROP TABLE IF EXISTS `service`;
CREATE TABLE `service`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '服务ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '服务名称',
  `category_id` bigint NOT NULL COMMENT '分类ID',
  `price` decimal(10, 2) NOT NULL COMMENT '价格',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '描述',
  `duration` int NULL DEFAULT 60 COMMENT '时长(分钟)',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '状态(0:停用,1:启用)',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_category_id`(`category_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '服务表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of service
-- ----------------------------
INSERT INTO `service` VALUES (1, '基础美容', 1, 88.00, '提供洗澡、吹干、修剪指甲等基础美容服务。', 90, 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `service` VALUES (2, '精致美容', 1, 168.00, '提供洗澡、吹干、造型修剪、香薰护理等精致美容服务。', 180, 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `service` VALUES (3, '深度清洁', 2, 68.00, '提供深层清洁、去屑、除臭等专业洗浴服务。', 120, 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `service` VALUES (4, '全面体检', 3, 298.00, '提供全面的健康检查，包括血常规、生化检查等项目。', 60, 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `service` VALUES (5, '基础体检', 3, 98.00, '提供基础健康检查，包括体温、心率、呼吸等基本项目。', 30, 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `service` VALUES (6, '短期寄养(猫)', 4, 98.00, '提供猫咪短期寄养服务，包括喂食、清洁、日常照料。', 1440, 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `service` VALUES (7, '短期寄养(狗)', 4, 128.00, '提供狗狗短期寄养服务，包括喂食、遛狗、日常照料。', 1440, 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');

-- ----------------------------
-- Table structure for service_appointment
-- ----------------------------
DROP TABLE IF EXISTS `service_appointment`;
CREATE TABLE `service_appointment`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '预约ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `service_id` bigint NOT NULL COMMENT '服务ID',
  `appointment_time` datetime NOT NULL COMMENT '预约时间',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '状态(已预约/已确认/已完成/已取消)',
  `pet_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '宠物名称',
  `requirements` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '特殊要求',
  `contact_phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '联系电话',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_service_id`(`service_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '服务预约表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of service_appointment
-- ----------------------------
INSERT INTO `service_appointment` VALUES (1, 2, 1, '2025-05-20 10:00:00', '已完成', '奇奇', '希望美容师温柔一些', '13800138001', '2025-05-15 14:30:00', '2025-05-17 10:00:00');
INSERT INTO `service_appointment` VALUES (2, 2, 3, '2025-05-22 14:00:00', '已确认', '豆豆', '对沐浴露香味有要求', '13800138001', '2025-05-16 09:15:00', '2025-05-17 09:15:00');
INSERT INTO `service_appointment` VALUES (3, 2, 6, '2025-05-25 00:00:00', '已预约', '花花', '需要单独的休息空间', '13800138001', '2025-05-17 16:20:00', '2025-05-17 16:20:00');
INSERT INTO `service_appointment` VALUES (4, 3, 2, '2025-05-21 15:30:00', '已取消', '小白', '临时有事，需要改期', '13800138002', '2025-05-16 11:45:00', '2025-05-17 11:00:00');

-- ----------------------------
-- Table structure for product
-- ----------------------------
DROP TABLE IF EXISTS `product`;
CREATE TABLE `product`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '商品ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '商品名称',
  `category_id` bigint NOT NULL COMMENT '分类ID',
  `price` decimal(10, 2) NOT NULL COMMENT '价格',
  `stock` int NOT NULL COMMENT '库存',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '描述',
  `details` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '详细描述',
  `images` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '图片',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '状态(0:下架,1:上架)',
  `sales_count` int NULL DEFAULT 0 COMMENT '销量',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_category_id`(`category_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '商品表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of product
-- ----------------------------
INSERT INTO `product` VALUES (1, '皇家幼犬粮', 1, 128.00, 50, '优质皇家幼犬粮，营养均衡，促进健康成长。', '皇家幼犬粮采用科学配方，富含蛋白质和维生素，适合3-12个月的幼犬食用。', '/img/1747414618729.jpg', 1, 25, '2025-05-13 22:32:13', '2025-05-17 00:56:51');
INSERT INTO `product` VALUES (2, '进口猫粮', 2, 89.00, 30, '进口优质猫粮，满足猫咪营养需求。', '进口猫粮富含牛磺酸和Omega-3，有助于猫咪毛发亮泽和视力发育。', '/img/1747414618729.jpg', 1, 18, '2025-05-13 22:32:13', '2025-05-17 00:56:51');
INSERT INTO `product` VALUES (3, '宠物牵引绳', 3, 35.00, 100, '舒适耐用的宠物牵引绳，外出必备。', '采用高强度尼龙材料制作，配有舒适的握把，适合各种体型的宠物使用。', '/img/1747414618729.jpg', 1, 42, '2025-05-13 22:32:13', '2025-05-17 00:56:51');
INSERT INTO `product` VALUES (4, '宠物窝', 4, 158.00, 20, '柔软舒适的宠物窝，给爱宠温馨的家。', '采用柔软绒布材质，内部填充高弹海绵，可拆卸清洗，适合各类中小型宠物。', '/img/1747414618729.jpg', 1, 12, '2025-05-13 22:32:13', '2025-05-17 00:56:51');
INSERT INTO `product` VALUES (5, '宠物玩具套装', 5, 49.90, 40, '多种趣味玩具组合，让宠物快乐成长。', '包含球类、绳结、发声玩具等多种类型，满足宠物玩耍需求，增进人宠互动。', '/img/1747414618729.jpg', 1, 35, '2025-05-13 22:32:13', '2025-05-17 00:56:51');
INSERT INTO `product` VALUES (6, '猫砂', 6, 29.90, 80, '结团性好的猫砂，除臭效果佳。', '采用天然膨润土制成，快速结团，强力除臭，粉尘少，保护宠物呼吸道健康。', '/img/1747414618729.jpg', 1, 56, '2025-05-13 22:32:13', '2025-05-17 00:56:51');
INSERT INTO `product` VALUES (7, '宠物梳子', 7, 25.00, 60, '专业宠物梳子，轻松梳理毛发。', '双面设计，一面针梳一面排梳，适用于不同长度的毛发，减少掉毛和打结。', '/img/1747414618729.jpg', 1, 28, '2025-05-13 22:32:13', '2025-05-17 00:56:51');
INSERT INTO `product` VALUES (8, '宠物零食', 8, 19.90, 120, '美味健康的宠物零食，训练奖励好帮手。', '精选天然食材制作，不含添加剂，可作为训练奖励或日常零食，增进人宠感情。', '/img/1747414618729.jpg', 1, 73, '2025-05-13 22:32:13', '2025-05-17 00:56:51');
INSERT INTO `product` VALUES (9, '宠物餐具', 9, 18.00, 70, '防滑宠物餐具，饮食更健康。', '采用食品级不锈钢材质，底部防滑设计，易于清洗，保障宠物饮食卫生。', '/img/1747414618729.jpg', 1, 45, '2025-05-13 22:32:13', '2025-05-17 00:56:51');
INSERT INTO `product` VALUES (10, '宠物衣服', 10, 39.90, 25, '时尚宠物服装，保暖又可爱。', '采用柔软棉质材料，多种尺寸可选，适合春秋季节穿着，保暖又时尚。', '/img/1747414618729.jpg', 1, 15, '2025-05-13 22:32:13', '2025-05-17 00:56:51');
INSERT INTO `product` VALUES (11, '宠物背包', 11, 129.00, 15, '透气宠物背包，携宠出行更方便。', '多通风口设计，确保空气流通，内部空间宽敞，适合中小型宠物短途出行。', '/img/1747414618729.jpg', 1, 8, '2025-05-13 22:32:13', '2025-05-17 00:56:51');
INSERT INTO `product` VALUES (12, '宠物牙刷牙膏', 12, 22.00, 55, '宠物专用牙刷牙膏套装，口腔护理必备。', '温和配方，水果口味，配合专用牙刷，有效清除牙垢，预防口腔疾病。', '/img/1747414618729.jpg', 1, 31, '2025-05-13 22:32:13', '2025-05-17 00:56:51');

-- ----------------------------
-- Table structure for adoption
-- ----------------------------
DROP TABLE IF EXISTS `adoption`;
CREATE TABLE `adoption`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '申请ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `pet_id` bigint NOT NULL COMMENT '宠物ID',
  `apply_reason` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '申请理由',
  `contact_phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '联系电话',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '联系地址',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '已申请' COMMENT '状态(已申请/审核中/已通过/已拒绝)',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_pet_id`(`pet_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '领养申请表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of adoption
-- ----------------------------
INSERT INTO `adoption` VALUES (1, 2, 2, '我非常喜欢狗狗，家里有足够空间和时间照顾它。', '13800138001', '北京市朝阳区xxx街道xxx号', '已通过', '2025-05-14 09:30:00', '2025-05-15 10:00:00');
INSERT INTO `adoption` VALUES (2, 2, 8, '喜欢猫咪，有过养猫经验，能提供良好的生活环境。', '13800138001', '北京市朝阳区xxx街道xxx号', '已拒绝', '2025-05-15 14:20:00', '2025-05-16 09:00:00');
INSERT INTO `adoption` VALUES (3, 3, 6, '想要一只温顺的猫咪陪伴，有充足的爱心和耐心。', '13800138002', '上海市浦东新区xxx路xxx号', '审核中', '2025-05-16 16:45:00', '2025-05-17 08:30:00');
INSERT INTO `adoption` VALUES (4, 3, 10, '喜欢猫咪，家里已有养猫经验，希望能给它一个温暖的家。', '13800138002', '上海市浦东新区xxx路xxx号', '已申请', '2025-05-17 10:15:00', '2025-05-17 10:15:00');
INSERT INTO `adoption` VALUES (5, 2, 14, '喜欢猫咪，家里环境安静，适合猫咪生活。', '13800138001', '北京市朝阳区xxx街道xxx号', '审核中', '2025-05-17 15:30:00', '2025-05-17 15:30:00');

-- ----------------------------
-- Table structure for boarding
-- ----------------------------
DROP TABLE IF EXISTS `boarding`;
CREATE TABLE `boarding`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '寄养ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `pet_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '宠物名称',
  `pet_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '宠物类型',
  `check_in_date` date NOT NULL COMMENT '入住日期',
  `check_out_date` date NOT NULL COMMENT '出院日期',
  `special_requirements` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '特殊要求',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '待确认' COMMENT '状态(待确认/已确认/寄养中/已完成/已取消)',
  `contact_phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '联系电话',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '寄养表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of boarding
-- ----------------------------
INSERT INTO `boarding` VALUES (1, 2, '花花', '猫', '2025-05-25', '2025-05-30', '猫粮需要按照固定品牌和分量喂食', '已确认', '13800138001', '2025-05-17 16:20:00', '2025-05-17 17:00:00');
INSERT INTO `boarding` VALUES (2, 3, '小白', '狗', '2025-06-01', '2025-06-05', '每天需要遛两次，按时喂药', '待确认', '13800138002', '2025-05-18 09:30:00', '2025-05-18 09:30:00');
INSERT INTO `boarding` VALUES (3, 2, '奇奇', '狗', '2025-05-28', '2025-06-02', '比较挑食，需要特殊注意饮食', '寄养中', '13800138001', '2025-05-27 14:15:00', '2025-05-28 08:00:00');
INSERT INTO `boarding` VALUES (4, 3, '奶茶', '猫', '2025-06-10', '2025-06-15', '性格较为胆小，需要温柔对待', '已完成', '13800138002', '2025-06-09 11:20:00', '2025-06-15 18:00:00');

-- ----------------------------
-- Table structure for order
-- ----------------------------
DROP TABLE IF EXISTS `order`;
CREATE TABLE `order`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '订单ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `total_amount` decimal(10, 2) NOT NULL COMMENT '总金额',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '待支付' COMMENT '状态(待支付/已支付/已发货/已完成/已取消)',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '收货地址',
  `contact_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '联系人姓名',
  `contact_phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '联系电话',
  `payment_method` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '支付方式',
  `payment_time` datetime NULL DEFAULT NULL COMMENT '支付时间',
  `delivery_time` datetime NULL DEFAULT NULL COMMENT '发货时间',
  `receive_time` datetime NULL DEFAULT NULL COMMENT '收货时间',
  `remark` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '备注',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '订单表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of order
-- ----------------------------
INSERT INTO `order` VALUES (1, 2, 235.90, '已完成', '北京市朝阳区xxx街道xxx号', '张三', '13800138001', '支付宝', '2025-05-14 10:15:00', '2025-05-15 09:00:00', '2025-05-16 14:30:00', '请尽快发货，急用', '2025-05-14 10:00:00', '2025-05-16 14:30:00');
INSERT INTO `order` VALUES (2, 2, 158.00, '已发货', '北京市朝阳区xxx街道xxx号', '张三', '13800138001', '微信支付', '2025-05-16 15:20:00', '2025-05-17 08:30:00', NULL, '', '2025-05-16 15:00:00', '2025-05-17 08:30:00');
INSERT INTO `order` VALUES (3, 3, 117.80, '已支付', '上海市浦东新区xxx路xxx号', '李四', '13800138002', '支付宝', '2025-05-17 11:30:00', NULL, NULL, '需要开具发票', '2025-05-17 11:00:00', '2025-05-17 11:30:00');
INSERT INTO `order` VALUES (4, 2, 89.00, '待支付', '北京市朝阳区xxx街道xxx号', '张三', '13800138001', NULL, NULL, NULL, NULL, '', '2025-05-18 09:45:00', '2025-05-18 09:45:00');

-- ----------------------------
-- Table structure for order_item
-- ----------------------------
DROP TABLE IF EXISTS `order_item`;
CREATE TABLE `order_item`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '订单项ID',
  `order_id` bigint NOT NULL COMMENT '订单ID',
  `product_id` bigint NOT NULL COMMENT '商品ID',
  `quantity` int NOT NULL COMMENT '数量',
  `price` decimal(10, 2) NOT NULL COMMENT '单价',
  `subtotal` decimal(10, 2) NOT NULL COMMENT '小计',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_order_id`(`order_id` ASC) USING BTREE,
  INDEX `idx_product_id`(`product_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '订单项表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of order_item
-- ----------------------------
INSERT INTO `order_item` VALUES (1, 1, 1, 1, 128.00, 128.00, '2025-05-14 10:00:00');
INSERT INTO `order_item` VALUES (2, 1, 5, 2, 49.90, 99.80, '2025-05-14 10:00:00');
INSERT INTO `order_item` VALUES (3, 1, 9, 1, 18.00, 8.10, '2025-05-14 10:00:00');
INSERT INTO `order_item` VALUES (4, 2, 4, 1, 158.00, 158.00, '2025-05-16 15:00:00');
INSERT INTO `order_item` VALUES (5, 3, 2, 1, 89.00, 89.00, '2025-05-17 11:00:00');
INSERT INTO `order_item` VALUES (6, 3, 8, 2, 19.90, 39.80, '2025-05-17 11:00:00');
INSERT INTO `order_item` VALUES (7, 4, 2, 1, 89.00, 89.00, '2025-05-18 09:45:00');
INSERT INTO `order_item` VALUES (8, 5, 1, 2, 128.00, 256.00, '2025-05-18 10:30:00');
INSERT INTO `order_item` VALUES (9, 5, 3, 1, 35.00, 35.00, '2025-05-18 10:30:00');

-- ----------------------------
-- Table structure for order_review
-- ----------------------------
DROP TABLE IF EXISTS `order_review`;
CREATE TABLE `order_review`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '评价ID',
  `order_id` bigint NOT NULL COMMENT '订单ID',
  `product_id` bigint NOT NULL COMMENT '商品ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `rating` int NOT NULL COMMENT '评分(1-5)',
  `comment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '评价内容',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_order_id`(`order_id` ASC) USING BTREE,
  INDEX `idx_product_id`(`product_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '订单评价表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of order_review
-- ----------------------------
INSERT INTO `order_review` VALUES (1, 1, 1, 2, 5, '狗粮质量很好，我家狗狗很喜欢吃，包装也很严实。', '2025-05-17 10:00:00', '2025-05-17 10:00:00');
INSERT INTO `order_review` VALUES (2, 1, 5, 2, 4, '玩具质量不错，但有一个球有点小，容易被咬丢。', '2025-05-17 10:05:00', '2025-05-17 10:05:00');
INSERT INTO `order_review` VALUES (3, 2, 4, 2, 5, '宠物窝很舒适，材质柔软，我家狗狗很喜欢。', '2025-05-17 15:30:00', '2025-05-17 15:30:00');
INSERT INTO `order_review` VALUES (4, 3, 2, 3, 4, '猫粮还不错，猫咪爱吃，就是价格稍微有点贵。', '2025-05-18 14:20:00', '2025-05-18 14:20:00');

-- ----------------------------
-- Table structure for order_return
-- ----------------------------
DROP TABLE IF EXISTS `order_return`;
CREATE TABLE `order_return`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '退货ID',
  `order_id` bigint NOT NULL COMMENT '订单ID',
  `reason` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '退货原因',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '待处理' COMMENT '状态(待处理/已受理/已退款/已拒绝)',
  `refund_amount` decimal(10, 2) NULL DEFAULT NULL COMMENT '退款金额',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_order_id`(`order_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '订单退货表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of order_return
-- ----------------------------
INSERT INTO `order_return` VALUES (1, 1, '商品包装破损，里面的宠物餐具变形了', '已退款', 18.00, '2025-05-17 12:00:00', '2025-05-17 14:30:00');

-- ----------------------------
-- Table structure for shipping
-- ----------------------------
DROP TABLE IF EXISTS `shipping`;
CREATE TABLE `shipping`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '配送ID',
  `order_id` bigint NOT NULL COMMENT '订单ID',
  `tracking_number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '物流单号',
  `carrier` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '承运商',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '待发货' COMMENT '状态(待发货/运输中/已签收/配送异常)',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_order_id`(`order_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '配送表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of shipping
-- ----------------------------
INSERT INTO `shipping` VALUES (1, 1, 'SF1234567890', '顺丰速运', '已签收', '2025-05-15 09:00:00', '2025-05-16 14:30:00');
INSERT INTO `shipping` VALUES (2, 2, 'YT9876543210', '圆通快递', '运输中', '2025-05-17 08:30:00', '2025-05-17 16:00:00');
INSERT INTO `shipping` VALUES (3, 3, 'ST5678901234', '申通快递', '待发货', '2025-05-17 11:00:00', '2025-05-17 11:00:00');

-- ----------------------------
-- Table structure for sys_announcement
-- ----------------------------
DROP TABLE IF EXISTS `sys_announcement`;
CREATE TABLE `sys_announcement`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `priority` int NOT NULL DEFAULT 1 COMMENT '优先级(1-5)',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '状态(0:禁用,1:启用)',
  `created_by` bigint NULL DEFAULT NULL COMMENT '创建者ID',
  `created_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_created_time`(`created_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '系统公告表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_announcement
-- ----------------------------
INSERT INTO `sys_announcement` VALUES (1, '网站维护通知', '为了提升服务质量，网站将于5月20日凌晨2点至4点进行系统维护，届时将暂停服务。', 3, 1, 1, '2025-05-15 10:00:00', '2025-05-15 10:00:00');
INSERT INTO `sys_announcement` VALUES (2, '新功能上线', '宠物健康档案功能正式上线，用户可以为自己的宠物建立健康档案。', 2, 1, 1, '2025-05-16 14:30:00', '2025-05-16 14:30:00');
INSERT INTO `sys_announcement` VALUES (3, '优惠活动', '即日起至月底，所有美容服务享受8折优惠。', 4, 1, 1, '2025-05-17 09:00:00', '2025-05-17 09:00:00');
INSERT INTO `sys_announcement` VALUES (4, '寄养服务升级', '宠物寄养服务环境全面升级，提供更多贴心服务。', 2, 1, 1, '2025-05-17 15:20:00', '2025-05-17 15:20:00');
INSERT INTO `sys_announcement` VALUES (5, 'AI宠物交流服务上线', '全新AI宠物交流服务正式上线，帮助您更好地了解宠物的情绪和需求。', 5, 1, 1, '2025-05-18 10:00:00', '2025-05-18 10:00:00');

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '菜单名称',
  `path` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '路径',
  `component` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '组件',
  `parent_id` bigint NOT NULL DEFAULT 0 COMMENT '父菜单ID',
  `type` tinyint NOT NULL COMMENT '类型(0:目录,1:菜单,2:按钮)',
  `icon` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '图标',
  `sort_order` int NULL DEFAULT 0 COMMENT '排序',
  `permission` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '权限标识',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '状态(0:禁用,1:启用)',
  `created_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 37 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '系统菜单表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES (1, '首页', '/dashboard', 'backend/Dashboard', 0, 1, 'House', 1, 'dashboard:view', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_menu` VALUES (2, '宠物管理', '/pet', '', 0, 0, 'Avatar', 2, '', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_menu` VALUES (3, '宠物列表', '/pet/list', 'backend/pet/PetManage', 2, 1, 'Menu', 1, 'pet:list', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_menu` VALUES (4, '宠物分类', '/pet/category', 'backend/pet/PetCategoryManage', 2, 1, 'FolderOpened', 2, 'pet:category', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_menu` VALUES (5, '领养管理', '/pet/adoption', 'backend/pet/AdoptionManage', 2, 1, 'User', 3, 'pet:adoption', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_menu` VALUES (6, '寄养管理', '/pet/boarding', 'backend/pet/BoardingManage', 2, 1, 'House', 4, 'pet:boarding', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_menu` VALUES (7, '商品管理', '/product', '', 0, 0, 'Goods', 3, '', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_menu` VALUES (8, '商品列表', '/product/list', 'backend/product/ProductManage', 7, 1, 'Menu', 1, 'product:list', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_menu` VALUES (9, '服务管理', '/service', '', 0, 0, 'Service', 4, '', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_menu` VALUES (10, '服务列表', '/service/list', 'backend/service/ServiceManagement', 9, 1, 'Menu', 1, 'service:list', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_menu` VALUES (11, '服务分类', '/service/category', 'backend/service/ServiceCategoryManagement', 9, 1, 'FolderOpened', 2, 'service:category', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_menu` VALUES (12, '预约管理', '/service/appointment', 'backend/service/AppointmentManagement', 9, 1, 'User', 3, 'service:appointment', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_menu` VALUES (13, '训练管理', '/training', '', 0, 0, 'Star', 5, '', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_menu` VALUES (14, '课程列表', '/training/course', 'backend/training/TrainingCourseManagement', 13, 1, 'Menu', 1, 'training:course', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_menu` VALUES (15, '训练分类', '/training/category', 'backend/training/TrainingCategoryManagement', 13, 1, 'FolderOpened', 2, 'training:category', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_menu` VALUES (16, '预约管理', '/training/appointment', 'backend/training/TrainingAppointmentManagement', 13, 1, 'User', 3, 'training:appointment', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_menu` VALUES (17, '订单管理', '/order', '', 0, 0, 'Document', 6, '', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_menu` VALUES (18, '订单列表', '/order/list', 'backend/order/OrderManage', 17, 1, 'Menu', 1, 'order:list', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_menu` VALUES (19, '配送管理', '/order/shipping', 'backend/order/ShippingManage', 17, 1, 'Van', 2, 'order:shipping', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_menu` VALUES (20, '用户管理', '/user', '', 0, 0, 'User', 7, '', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_menu` VALUES (21, '用户列表', '/user/list', 'backend/user/UserList', 20, 1, 'Menu', 1, 'user:list', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_menu` VALUES (22, '角色管理', '/user/role', 'backend/user/RoleList', 20, 1, 'Avatar', 2, 'user:role', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_menu` VALUES (23, '系统管理', '/system', '', 0, 0, 'Setting', 8, '', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_menu` VALUES (24, '菜单管理', '/system/menu', 'backend/system/MenuList', 23, 1, 'Menu', 1, 'system:menu', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_menu` VALUES (25, '视图管理', '/system/view', 'backend/system/ViewList', 23, 1, 'Monitor', 2, 'system:view', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_menu` VALUES (26, '公告管理', '/announcement', 'backend/announcement/AnnouncementManagement', 0, 1, 'Bell', 9, 'announcement:list', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_menu` VALUES (27, '轮播图管理', '/banner', 'backend/banner/BannerManagement', 0, 1, 'Picture', 10, 'banner:list', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_menu` VALUES (28, '个人中心', '/profile', 'profile/index', 0, 1, 'User', 11, 'profile:view', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_menu` VALUES (29, '健康记录', '/pet/health', 'backend/pet/HealthRecord', 2, 1, 'FirstAidKit', 5, 'pet:health', 1, '2025-05-14 10:00:00', '2025-05-14 10:00:00');
INSERT INTO `sys_menu` VALUES (30, '疫苗记录', '/pet/vaccination', 'backend/pet/VaccinationManage', 2, 1, 'MedicineBottle', 6, 'pet:vaccination', 1, '2025-05-14 10:00:00', '2025-05-14 10:00:00');
INSERT INTO `sys_menu` VALUES (31, '宠物用品分类', '/product/category', 'backend/product/CategoryManage', 7, 1, 'ShoppingBag', 2, 'product:category', 1, '2025-05-15 14:00:00', '2025-05-15 14:00:00');
INSERT INTO `sys_menu` VALUES (32, '宠物服务统计', '/service/statistics', 'backend/service/Statistics', 9, 1, 'DataLine', 4, 'service:statistics', 1, '2025-05-16 09:00:00', '2025-05-16 09:00:00');
INSERT INTO `sys_menu` VALUES (33, '训练预约统计', '/training/statistics', 'backend/training/Statistics', 13, 1, 'Histogram', 4, 'training:statistics', 1, '2025-05-16 09:00:00', '2025-05-16 09:00:00');
INSERT INTO `sys_menu` VALUES (34, '商品销售统计', '/product/statistics', 'backend/product/Statistics', 7, 1, 'TrendCharts', 3, 'product:statistics', 1, '2025-05-16 09:00:00', '2025-05-16 09:00:00');
INSERT INTO `sys_menu` VALUES (35, '宠物领养统计', '/pet/statistics', 'backend/pet/Statistics', 2, 1, 'DataAnalysis', 7, 'pet:statistics', 1, '2025-05-16 09:00:00', '2025-05-16 09:00:00');
INSERT INTO `sys_menu` VALUES (36, 'AI交流记录', '/ai/interaction', 'backend/ai/AiInteractionRecord', 9, 1, 'ChatLineRound', 5, 'ai:interaction', 1, '2025-05-18 10:00:00', '2025-05-18 10:00:00');

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色名称',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '角色描述',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '状态(0:禁用,1:启用)',
  `created_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '系统角色表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '超级管理员', '拥有系统全部权限', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_role` VALUES (2, '普通管理员', '拥有大部分管理权限', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `sys_role` VALUES (3, '客服人员', '处理客户相关事务', 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu`  (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  `created_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`role_id`, `menu_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色菜单关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES (1, 1, '2025-05-13 22:32:13');
INSERT INTO `sys_role_menu` VALUES (1, 2, '2025-05-13 22:32:13');
INSERT INTO `sys_role_menu` VALUES (1, 3, '2025-05-13 22:32:13');
INSERT INTO `sys_role_menu` VALUES (1, 4, '2025-05-13 22:32:13');
INSERT INTO `sys_role_menu` VALUES (1, 5, '2025-05-13 22:32:13');
INSERT INTO `sys_role_menu` VALUES (1, 6, '2025-05-13 22:32:13');
INSERT INTO `sys_role_menu` VALUES (1, 7, '2025-05-13 22:32:13');
INSERT INTO `sys_role_menu` VALUES (1, 8, '2025-05-13 22:32:13');
INSERT INTO `sys_role_menu` VALUES (1, 9, '2025-05-13 22:32:13');
INSERT INTO `sys_role_menu` VALUES (1, 10, '2025-05-13 22:32:13');
INSERT INTO `sys_role_menu` VALUES (1, 11, '2025-05-13 22:32:13');
INSERT INTO `sys_role_menu` VALUES (1, 12, '2025-05-13 22:32:13');
INSERT INTO `sys_role_menu` VALUES (1, 13, '2025-05-13 22:32:13');
INSERT INTO `sys_role_menu` VALUES (1, 14, '2025-05-13 22:32:13');
INSERT INTO `sys_role_menu` VALUES (1, 15, '2025-05-13 22:32:13');
INSERT INTO `sys_role_menu` VALUES (1, 16, '2025-05-13 22:32:13');
INSERT INTO `sys_role_menu` VALUES (1, 17, '2025-05-13 22:32:13');
INSERT INTO `sys_role_menu` VALUES (1, 18, '2025-05-13 22:32:13');
INSERT INTO `sys_role_menu` VALUES (1, 19, '2025-05-13 22:32:13');
INSERT INTO `sys_role_menu` VALUES (1, 20, '2025-05-13 22:32:13');
INSERT INTO `sys_role_menu` VALUES (1, 21, '2025-05-13 22:32:13');
INSERT INTO `sys_role_menu` VALUES (1, 22, '2025-05-13 22:32:13');
INSERT INTO `sys_role_menu` VALUES (1, 23, '2025-05-13 22:32:13');
INSERT INTO `sys_role_menu` VALUES (1, 24, '2025-05-13 22:32:13');
INSERT INTO `sys_role_menu` VALUES (1, 25, '2025-05-13 22:32:13');
INSERT INTO `sys_role_menu` VALUES (1, 26, '2025-05-13 22:32:13');
INSERT INTO `sys_role_menu` VALUES (1, 27, '2025-05-13 22:32:13');
INSERT INTO `sys_role_menu` VALUES (1, 28, '2025-05-13 22:32:13');
INSERT INTO `sys_role_menu` VALUES (1, 29, '2025-05-14 10:00:00');
INSERT INTO `sys_role_menu` VALUES (1, 30, '2025-05-14 10:00:00');
INSERT INTO `sys_role_menu` VALUES (1, 31, '2025-05-15 14:00:00');
INSERT INTO `sys_role_menu` VALUES (1, 32, '2025-05-16 09:00:00');
INSERT INTO `sys_role_menu` VALUES (1, 33, '2025-05-16 09:00:00');
INSERT INTO `sys_role_menu` VALUES (1, 34, '2025-05-16 09:00:00');
INSERT INTO `sys_role_menu` VALUES (1, 35, '2025-05-16 09:00:00');
INSERT INTO `sys_role_menu` VALUES (1, 36, '2025-05-18 10:00:00');

-- ----------------------------
-- Table structure for pet_health_record
-- ----------------------------
DROP TABLE IF EXISTS `pet_health_record`;
CREATE TABLE `pet_health_record`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `pet_id` bigint NOT NULL COMMENT '宠物ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `record_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '记录类型(体检/就诊/手术)',
  `record_date` datetime NOT NULL COMMENT '记录日期',
  `hospital` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '医院',
  `doctor` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '医生',
  `weight` decimal(5, 2) NULL DEFAULT NULL COMMENT '体重(kg)',
  `temperature` decimal(3, 1) NULL DEFAULT NULL COMMENT '体温(℃)',
  `heart_rate` int NULL DEFAULT NULL COMMENT '心率(/分)',
  `blood_pressure` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '血压',
  `respiratory_rate` int NULL DEFAULT NULL COMMENT '呼吸频率(/分)',
  `skin_condition` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '皮肤状况',
  `fur_condition` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '毛发状况',
  `eye_condition` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '眼部状况',
  `ear_condition` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '耳部状况',
  `oral_condition` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '口腔状况',
  `limb_condition` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '肢体状况',
  `diagnosis_results` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '诊断结果',
  `health_suggestions` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '健康建议',
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '备注',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_pet_id`(`pet_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '宠物健康记录表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of pet_health_record
-- ----------------------------
INSERT INTO `pet_health_record` VALUES (1, 2, 2, '体检', '2025-05-10 09:00:00', '爱心宠物医院', '张医生', 32.50, 38.5, 120, '120/80', 20, '正常', '光泽良好', '明亮', '干净', '健康', '正常', '一切正常，建议继续保持', '定期复查，注意饮食', '首次体检', '2025-05-10 10:00:00', '2025-05-10 10:00:00');
INSERT INTO `pet_health_record` VALUES (2, 3, 2, '就诊', '2025-05-12 14:30:00', '和谐宠物诊所', '李医生', 4.20, 38.8, 130, '110/75', 22, '轻微皮屑', '略显干燥', '正常', '少量分泌物', '牙垢较多', '正常', '轻微皮肤病，已开药治疗', '注意清洁，按时用药', '遵医嘱用药', '2025-05-12 15:00:00', '2025-05-12 15:00:00');
INSERT INTO `pet_health_record` VALUES (3, 1, 2, '体检', '2025-05-14 10:15:00', '阳光宠物医院', '王医生', 3.80, 38.2, 125, '115/75', 18, '健康', '柔顺光亮', '清澈', '干净', '清洁', '正常', '健康状况良好', '继续保持现有护理方式', '', '2025-05-14 11:00:00', '2025-05-14 11:00:00');
INSERT INTO `pet_health_record` VALUES (4, 8, 3, '手术', '2025-05-16 16:00:00', '生命宠物医院', '陈医生', 3.50, 38.0, 110, '110/70', 16, '术后恢复中', '正常', '包扎完好', '清洁', '正常', '正常', '绝育手术顺利完成', '注意伤口护理，避免剧烈运动', '已缝合，需拆线', '2025-05-16 17:00:00', '2025-05-16 17:00:00');

-- ----------------------------
-- Table structure for pet_vaccination
-- ----------------------------
DROP TABLE IF EXISTS `pet_vaccination`;
CREATE TABLE `pet_vaccination`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `pet_id` bigint NOT NULL COMMENT '宠物ID',
  `vaccine_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '疫苗名称',
  `vaccination_date` datetime NOT NULL COMMENT '接种日期',
  `next_date` datetime NULL DEFAULT NULL COMMENT '下次接种日期',
  `hospital` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '接种医院',
  `batch_number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '疫苗批号',
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '备注',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_pet_id`(`pet_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '宠物疫苗接种记录表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of pet_vaccination
-- ----------------------------
INSERT INTO `pet_vaccination` VALUES (1, 2, '犬五联疫苗', '2025-04-15 10:00:00', '2025-05-15 10:00:00', '爱心宠物医院', 'DL2024001', '初次接种', '2025-04-15 10:30:00', '2025-04-15 10:30:00');
INSERT INTO `pet_vaccination` VALUES (2, 2, '狂犬病疫苗', '2025-04-22 10:00:00', '2026-04-22 10:00:00', '爱心宠物医院', 'RB2024001', '首次接种狂犬病疫苗', '2025-04-22 10:30:00', '2025-04-22 10:30:00');
INSERT INTO `pet_vaccination` VALUES (3, 3, '猫三联疫苗', '2025-04-18 14:00:00', '2025-05-18 14:00:00', '和谐宠物诊所', 'FL2024001', '第二次接种', '2025-04-18 14:30:00', '2025-04-18 14:30:00');
INSERT INTO `pet_vaccination` VALUES (4, 1, '猫三联疫苗', '2025-04-25 09:30:00', '2025-05-25 09:30:00', '阳光宠物医院', 'FL2024002', '第三次接种', '2025-04-25 10:00:00', '2025-04-25 10:00:00');
INSERT INTO `pet_vaccination` VALUES (5, 8, '猫三联疫苗', '2025-04-30 15:00:00', '2025-05-30 15:00:00', '生命宠物医院', 'FL2024003', '第二次接种', '2025-04-30 15:30:00', '2025-04-30 15:30:00');
INSERT INTO `pet_vaccination` VALUES (6, 5, '犬五联疫苗', '2025-05-05 11:00:00', '2025-06-05 11:00:00', '爱心宠物医院', 'DL2024002', '第三次接种', '2025-05-05 11:30:00', '2025-05-05 11:30:00');

-- ----------------------------
-- Table structure for training_category
-- ----------------------------
DROP TABLE IF EXISTS `training_category`;
CREATE TABLE `training_category`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '分类ID',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '分类名称',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '分类描述',
  `icon` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '分类图标',
  `sort_order` int NULL DEFAULT 0 COMMENT '排序',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '状态(0:停用,1:启用)',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '训练分类表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of training_category
-- ----------------------------
INSERT INTO `training_category` VALUES (1, '基础服从', '基本指令训练，如坐下、趴下、等待等', 'aim', 1, 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `training_category` VALUES (2, '社交训练', '与其他宠物和人类的社交技能训练', 'user', 2, 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `training_category` VALUES (3, '行为纠正', '纠正不良行为，如乱叫、咬东西等', 'circle-check', 3, 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `training_category` VALUES (4, '高级技能', '高级技巧训练，如握手、翻滚、装死等', 'star', 4, 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');

-- ----------------------------
-- Table structure for training_course
-- ----------------------------
DROP TABLE IF EXISTS `training_course`;
CREATE TABLE `training_course`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '课程ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '课程名称',
  `category_id` bigint NOT NULL COMMENT '分类ID',
  `price` decimal(10, 2) NOT NULL COMMENT '价格',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '描述',
  `duration` int NULL DEFAULT 60 COMMENT '单次时长(分钟)',
  `total_duration` int NULL DEFAULT 0 COMMENT '总时长(分钟)',
  `max_participants` int NULL DEFAULT 5 COMMENT '最大参与人数',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '状态(0:下架,1:上架)',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_category_id`(`category_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '训练课程表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of training_course
-- ----------------------------
INSERT INTO `training_course` VALUES (1, '基础服从训练', 1, 198.00, '学习基本指令，建立良好的沟通基础', 90, 180, 5, 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `training_course` VALUES (2, '社交技能训练', 2, 258.00, '提高宠物与其他动物和人类的社交能力', 120, 240, 4, 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `training_course` VALUES (3, '行为纠正训练', 3, 298.00, '纠正不良行为，培养良好习惯', 100, 200, 3, 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');
INSERT INTO `training_course` VALUES (4, '高级技能训练', 4, 358.00, '学习高级技能，增强互动乐趣', 120, 360, 4, 1, '2025-05-13 22:32:13', '2025-05-13 22:32:13');

-- ----------------------------
-- Table structure for training_appointment
-- ----------------------------
DROP TABLE IF EXISTS `training_appointment`;
CREATE TABLE `training_appointment`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '预约ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `course_id` bigint NOT NULL COMMENT '课程ID',
  `pet_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '宠物名称',
  `appointment_time` datetime NOT NULL COMMENT '预约时间',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '状态(已预约/已确认/已完成/已取消)',
  `requirements` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '特殊要求',
  `progress` int NULL DEFAULT 0 COMMENT '进度(0-100)',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `rating` int NULL DEFAULT NULL COMMENT '满意度评分',
  `feedback` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '反馈内容',
  `feedback_time` datetime NULL DEFAULT NULL COMMENT '反馈时间',
  `contact_phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '联系电话',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_course_id`(`course_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '训练预约表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of training_appointment
-- ----------------------------
INSERT INTO `training_appointment` VALUES (1, 2, 1, '奇奇', '2025-05-20 15:00:00', '已确认', '希望教练有耐心', 0, '2025-05-15 10:30:00', '2025-05-15 14:00:00', NULL, NULL, NULL, '13800138001');
INSERT INTO `training_appointment` VALUES (2, 2, 2, '花花', '2025-05-22 10:00:00', '已预约', '猫咪比较怕生，需要温和对待', 0, '2025-05-16 16:45:00', '2025-05-16 16:45:00', NULL, NULL, NULL, '13800138001');
INSERT INTO `training_appointment` VALUES (3, 3, 1, '小白', '2025-05-21 14:00:00', '已完成', '狗狗比较活泼，需要更多关注', 100, '2025-05-17 09:20:00', '2025-05-21 16:00:00', 5, '训练效果很好，狗狗学会了很多基本指令', '2025-05-21 16:30:00', '13800138002');

-- ----------------------------
-- Table structure for ai_interaction_record
-- ----------------------------
DROP TABLE IF EXISTS `ai_interaction_record`;
CREATE TABLE `ai_interaction_record`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `pet_id` bigint NULL DEFAULT NULL COMMENT '宠物ID',
  `user_input` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户输入',
  `ai_response` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'AI响应',
  `interaction_time` datetime NOT NULL COMMENT '交流时间',
  `satisfaction` int NULL DEFAULT NULL COMMENT '满意度评分',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_pet_id`(`pet_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'AI交流记录表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- 添加AI交流服务分类
-- ----------------------------
INSERT INTO `service_category` VALUES (5, 'AI交流服务', '通过AI技术与宠物进行智能交流互动', 'chat-round', 5, 1, '2025-05-18 10:00:00', '2025-05-18 10:00:00');

-- ----------------------------
-- 添加AI交流服务
-- ----------------------------
INSERT INTO `service` VALUES (8, 'AI智能交流互动', 5, 49.90, '通过AI技术与宠物进行智能互动，了解宠物情绪和需求', 60, 1, '2025-05-18 10:00:00', '2025-05-18 10:00:00');