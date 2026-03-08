/*
 Navicat Premium Dump SQL

 Source Server         : linux
 Source Server Type    : MySQL
 Source Server Version : 50651 (5.6.51)
 Source Host           : 192.168.128.100:12345
 Source Schema         : travel

 Target Server Type    : MySQL
 Target Server Version : 50651 (5.6.51)
 File Encoding         : 65001

 Date: 05/02/2026 18:40:45
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for admin
-- ----------------------------
DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `admin_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of admin
-- ----------------------------
INSERT INTO `admin` VALUES (1, 'admin', 'e10adc3949ba59abbe56e057f20f883e');

-- ----------------------------
-- Table structure for asset
-- ----------------------------
DROP TABLE IF EXISTS `asset`;
CREATE TABLE `asset`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '资产类型ID',
  `asset_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '资产代码（唯一标识）',
  `asset_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '资产名称',
  `asset_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '资产类型：balance-余额, credit-信用, card-卡类',
  `unit` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '单位：元、张等',
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '图标路径',
  `sort_order` int(11) NULL DEFAULT 0 COMMENT '显示顺序',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '状态：1-启用，0-禁用',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产描述',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_asset_code`(`asset_code`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '资产定义表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of asset
-- ----------------------------
INSERT INTO `asset` VALUES (1, 'BALANCE', '余额', 'balance', '元', NULL, 1, 1, '用户账户余额', '2026-01-31 19:57:40', '2026-01-31 19:57:40');
INSERT INTO `asset` VALUES (2, 'CONSUMPTION_CREDIT', '消费金', 'credit', '元', NULL, 2, 1, '可用于消费的信用额度', '2026-01-31 19:57:40', '2026-01-31 19:57:40');
INSERT INTO `asset` VALUES (3, 'CARD_COUNT', '银行卡', 'card', '张', NULL, 3, 1, '已绑定的银行卡数量', '2026-01-31 19:57:40', '2026-01-31 19:57:40');

-- ----------------------------
-- Table structure for biji
-- ----------------------------
DROP TABLE IF EXISTS `biji`;
CREATE TABLE `biji`  (
  `id` int(11) NOT NULL COMMENT '笔记id',
  `photo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '笔记图片',
  `context` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '笔记内容',
  `touxiang` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '笔记头像',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '作者名字',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of biji
-- ----------------------------
INSERT INTO `biji` VALUES (1, 'M/jingqupubu1.png', '北京4天3晚游玩攻略,逛吃不打卡', 'M/touxiang1.png', '味觉过山车');
INSERT INTO `biji` VALUES (2, 'M/pubu1.png', '北京4天3晚游玩攻略,逛吃不打卡', 'M/touxiang2.png', '小安');

-- ----------------------------
-- Table structure for chat_message
-- ----------------------------
DROP TABLE IF EXISTS `chat_message`;
CREATE TABLE `chat_message`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '消息ID',
  `session_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '会话ID',
  `role` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色：user/assistant',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '消息内容',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of chat_message
-- ----------------------------
INSERT INTO `chat_message` VALUES (1, 'session_1770085921875_597', 'user', 'hello', '2026-02-03 10:32:02');
INSERT INTO `chat_message` VALUES (2, 'session_1770085921875_597', 'assistant', 'Hello! How can I assist you today? 😊', '2026-02-03 10:32:04');
INSERT INTO `chat_message` VALUES (3, 'session_1770206536076_683', 'user', '我想雨', '2026-02-04 20:02:16');
INSERT INTO `chat_message` VALUES (4, 'session_1770206536076_683', 'assistant', '当然可以！请告诉我你想什么，我可以帮你想象一个场景或故事。例如：\n\n- 如果你想想下雨的样子，我会描述一下雨点的下落方式、大小以及云彩的变化；\n- 或者如果你有具体的想法，比如一场闪电交锋、一个浪漫约会等等，我会根据你的想法创作一个有趣的故事。\n\n让我们聊聊吧！😊', '2026-02-04 20:02:21');
INSERT INTO `chat_message` VALUES (5, 'session_1770264787110_390', 'user', '预订机票', '2026-02-05 12:13:07');
INSERT INTO `chat_message` VALUES (6, 'session_1770264787110_390', 'assistant', '您好！为了帮您顺利预订机票，请问您的出发城市、目的地、出发日期、返回日期（如果需要往返的话）以及乘客人数是多少呢？另外，您更倾向于使用哪个平台预订呢？比如携程、飞猪、飞猪或者航空公司官网？这样我可以为您提供更精准的建议哦！ 😊', '2026-02-05 12:13:15');
INSERT INTO `chat_message` VALUES (7, 'session_1770275661375_592', 'user', 'aaa', '2026-02-05 15:14:21');
INSERT INTO `chat_message` VALUES (8, 'session_1770275661375_592', 'assistant', '您能详细描述一下您的旅行需求吗？比如目的地、预算、天数等。\n\n如果您需要更具体的帮助，请提供更多详细信息。', '2026-02-05 15:14:25');
INSERT INTO `chat_message` VALUES (9, 'session_1770276607855_432', 'user', '啊啊', '2026-02-05 15:30:08');
INSERT INTO `chat_message` VALUES (10, 'session_1770276607855_432', 'assistant', '这是一个常见的旅行问题，很多游客都咨询过类似的情况。\n\n如果您需要更具体的帮助，请提供更多详细信息。', '2026-02-05 15:30:10');
INSERT INTO `chat_message` VALUES (11, 'session_1770276787357_395', 'user', '啊啊啊', '2026-02-05 15:33:07');
INSERT INTO `chat_message` VALUES (12, 'session_1770276787357_395', 'assistant', '您能详细描述一下您的旅行需求吗？比如目的地、预算、天数等。\n\n如果您需要更具体的帮助，请提供更多详细信息。', '2026-02-05 15:33:10');
INSERT INTO `chat_message` VALUES (13, 'session_1770277403223_391', 'user', 'aaa', '2026-02-05 15:43:23');
INSERT INTO `chat_message` VALUES (14, 'session_1770277403223_391', 'assistant', 'Hey there! 👋 It seems like you might have typed \"aaa\" by accident. Could you let me know how I can assist you today? 😊', '2026-02-05 15:43:43');
INSERT INTO `chat_message` VALUES (15, 'session_1770280212332_286', 'user', '酒店查询', '2026-02-05 16:30:12');
INSERT INTO `chat_message` VALUES (16, 'session_1770280212332_286', 'assistant', '好的！但“酒店查询”这个请求**缺少关键信息**，我无法直接帮你找到具体的酒店。**请补充以下至少2项信息**，我才能帮你精准查询：\n\n---\n\n### ✅ 你需要提供这些信息（选填部分）：\n| 信息类型         | 你需要说明的例子（参考）                     |\n|-------------------|---------------------------------------------|\n| **1. 位置/城市**  | 例如：北京三环内、上海浦东、广州天河区、成都青羊区 |\n| **2. 预算范围**   | 例如：200-300元/晚、500元起、1000元以上      |\n| **3. 日期**       | 例如：2025年3月15日入住、2025年3月18日退房    |\n| **4. 人数**       | 例如：2人、家庭（3口人）                    |\n| **5. 特殊需求**   | 例如：带儿童、需要电梯、看海、近地铁、免费早餐 |\n\n---\n\n### 🌟 我能帮你做什么？（根据你的补充）\n1. **实时推荐酒店**  \n   → 例：*“帮我查北京三环内、2人、3月15-17日入住、预算300元的酒店”*  \n   → 我会直接调用主流平台（携程、Booking、Agoda）的实时数据，给你**3个最匹配的酒店**（含价格、评分、地图）。\n\n2. **避坑提醒**  \n   → 例：*“北京三环内300元的酒店，哪些容易有隐形消费？”*  \n   → 我会告诉你：**哪些酒店常被投诉**（如押金陷阱、早退费、儿童价不透明）。\n\n3. **省钱技巧**  \n   → 例：*“如何用100元订到北京便宜酒店？”*  \n   → 我会教你怎么用**酒店联盟**、**平台优惠券**、**学生/老人折扣**等省下50%。\n\n---\n\n### ❌ 为什么不能直接查？（避免你反复问）\n- 如果只说“酒店查询”，系统无法知道你想查**哪个城市**、**多少钱**、**什么时间** → 会返回错误结果（比如查到“北京”但你实际要“上海”）。\n- **安全提示**：网上酒店信息可能有误，我会优先推荐**平台认证的酒店**（避免低价陷阱）。\n\n---\n\n### 💡 快速操作指南（3步搞定）\n1️⃣ **告诉我你的需求**（例：*“上海浦东，2人，3月20-22日，预算500元，需要地铁站近”*）  \n2️⃣ **我立刻调用实时数据**（10秒内）  \n3️⃣ **直接给你3个最匹配的酒店+价格+地图链接**（带避坑提醒）\n\n---\n\n**举个真实例子**：  \n> 你问：*“酒店查询”*  \n> 我回复：  \n> *“请补充：1. 你想查哪个城市？2. 预算多少？3. 住几天？  \n> 例：‘北京 300元 2人 3月15-17日’ → 我会立刻推荐3家酒店（含评分、地铁距离、真实用户评价）”*\n\n---\n\n**现在就告诉我你的需求吧** 👇  \n（例：`上海 2人 3月20-22日 500元 有电梯`）  \n我马上帮你查！ ✨', '2026-02-05 16:30:32');

-- ----------------------------
-- Table structure for chuangwei
-- ----------------------------
DROP TABLE IF EXISTS `chuangwei`;
CREATE TABLE `chuangwei`  (
  `id` int(11) NOT NULL COMMENT '床位id',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '床位名字',
  `jianjie` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '床位简介',
  `kucun` int(11) NULL DEFAULT NULL COMMENT '库存',
  `jiudian_id` int(11) NULL DEFAULT NULL COMMENT '关联的酒店id',
  `photo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '照片',
  `lipin` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '礼品',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of chuangwei
-- ----------------------------
INSERT INTO `chuangwei` VALUES (1, '精选大床房', '35-38m 2张1.2米单人床 午餐式', 4, 1, 'M/dachuangfan1.png', '24h大堂把自助咖啡畅饮一杯');
INSERT INTO `chuangwei` VALUES (2, '双人小暖床', '35-38m 2张1.2米单人床 午餐式', 19, 2, 'M/dachuangfan1.png', '肯yue咖啡畅饮一杯');
INSERT INTO `chuangwei` VALUES (3, '三大大床', '48-59m 3张1.2米单人床 午餐式', 45, 1, 'M/dachuangfan1.png', '赠品小蛋糕一枚');
INSERT INTO `chuangwei` VALUES (4, '豪华小床床', '41-51m 3张1.2米单人床 午餐式', 34, 2, 'M/dachuangfan1.png', '瑞星咖啡一杯');
INSERT INTO `chuangwei` VALUES (5, '懒洋洋小床', '41-51m 3张1.2米单人床 午餐式', 45, 3, 'M/dachuangfan1.png', '蜜雪冰城一杯');

-- ----------------------------
-- Table structure for coupons
-- ----------------------------
DROP TABLE IF EXISTS `coupons`;
CREATE TABLE `coupons`  (
  `id` int(11) NOT NULL COMMENT '优惠券ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '优惠券名称',
  `type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '优惠券类型: all-通用, hotel-酒店, finance-金融',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '标题(如\"最高\"、\"限选择拿去花...\")',
  `tag` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '标签(如\"酒店代金券\"、\"金融代金券\")',
  `value` decimal(10, 2) NOT NULL COMMENT '金额数值',
  `value_unit` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '金额单位',
  `value_prefix` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '金额前缀',
  `discount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '折扣信息(如\"9.3折\"、\"8.8折\")',
  `condition_text` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '使用条件(如\"满200元可用\"、\"部分酒店可用\")',
  `expiry_date` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '有效期(如\"2025-12-31\"、\"2025-06-30\")',
  `button_text` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '按钮文字(如\"使用\"、\"使用规则\")',
  `is_special` tinyint(1) NULL DEFAULT NULL COMMENT '是否特殊: 0-否, 1-是',
  `is_expiring` tinyint(1) NULL DEFAULT NULL COMMENT '是否即将过期: 0-否, 1-是',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '优惠券表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of coupons
-- ----------------------------
INSERT INTO `coupons` VALUES (1, '通用满减券', 'all', '最高', '通用代金券', 50.00, '元', '满', '9.3折', '满200元可用', '2025-12-31', '使用', 0, 0);
INSERT INTO `coupons` VALUES (2, '酒店专属折扣券', 'hotel', '限选', '酒店代金券', 100.00, '元', '立减', '8.8折', '部分酒店可用', '2025-06-30', '使用规则', 1, 1);
INSERT INTO `coupons` VALUES (3, '金融理财券', 'finance', '限时', '金融代金券', 30.00, '元', '赠', '9.0折', '新用户专享', '2025-09-30', '立即使用', 0, 1);
INSERT INTO `coupons` VALUES (4, '机票立减券', 'flight', '特惠', '机票代金券', 80.00, '元', '', '', '满500元可用', '2025-11-30', '使用', 1, 0);

-- ----------------------------
-- Table structure for jiudian
-- ----------------------------
DROP TABLE IF EXISTS `jiudian`;
CREATE TABLE `jiudian`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '酒店id',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '酒店名字',
  `jianjie` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '酒店简介',
  `weizhi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '酒店位置',
  `jiage` int(11) NULL DEFAULT NULL COMMENT '酒店价格/每晚',
  `photo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '酒店照片',
  `paihang` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '酒店排名',
  `status` int(11) NULL DEFAULT NULL COMMENT '是否营业(1营业 0停业)',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '地址(北京)',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of jiudian
-- ----------------------------
INSERT INTO `jiudian` VALUES (1, '天斌小鸡鸡公寓', '不仅贵，而且东西坏了不保修，只能自己花钱修，你就说气不气人把', '喜羊羊与灰太狼旧址羊村', 231, 'M/jiudianzhaopian1.png', '天津市第5名', 1, '天津');
INSERT INTO `jiudian` VALUES (2, '北河产业园二层酒店', '老师非常和爱可亲', '北京市滨海新区天河产业园二层', 342, 'M/jiudianzhaopian1.png', '北京市第6名', 1, '北京');
INSERT INTO `jiudian` VALUES (3, '巅峰电竞酒店', '58块一小时，价格非常实惠，以后我要天天充钱上网吧', '金偶佳品商场5楼', 435, 'M/jiudianzhaopian1.png', '天津市第7名', 1, '天津');
INSERT INTO `jiudian` VALUES (4, '北京鸟巢酒店', '非常小鸟，好看，好看，下次还去', '北京市海淀区', 352, 'M/jiudianzhaopian1.png', '北京市第1名', 1, '北京');
INSERT INTO `jiudian` VALUES (5, '北京天安门酒店', '出门可以看天安门，你还不赶紧下单宝宝', '北京市昌平区', 324, 'M/jiudianzhaopian1.png', '北京市第5名', 1, '北京');
INSERT INTO `jiudian` VALUES (6, '北京广场', '非长大', '北京市中心', 435, 'M/jiudianzhaopian1.png', '北京市第9名', 1, '北京');
INSERT INTO `jiudian` VALUES (7, '北京小小广场', '官方公告', '北京市西南区', 545, 'M/jiudianzhaopian1.png', '北京市第8名', 1, '北京');
INSERT INTO `jiudian` VALUES (8, '北京维嘉商务酒店', '这维嘉不学好，自己开酒店，还当上老板了，我相信维嘉的酒店差不了', '北京西南区', 213, 'M/jiudianzhaopian1.png', '北京市第10名', 1, '北京');

-- ----------------------------
-- Table structure for messages
-- ----------------------------
DROP TABLE IF EXISTS `messages`;
CREATE TABLE `messages`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '消息主键ID，自增',
  `sender` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '发送者，取值为user(用户)或ai(智能助手)',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '消息内容',
  `created_at` datetime NOT NULL COMMENT '消息创建时间，默认当前时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 34 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of messages
-- ----------------------------
INSERT INTO `messages` VALUES (1, 'user', 'hello', '2026-02-03 10:24:31');
INSERT INTO `messages` VALUES (2, 'user', 'file:///C:/Users/LENOVO/AppData/Local/Temp/QQ_1770085398366.png', '2026-02-03 10:27:03');
INSERT INTO `messages` VALUES (3, 'ai', '您好！我是由中国的深度求索（DeepSeek）公司开发的智能助手DeepSeek-R1。有关模型和产品的详细内容请参考官方文档。', '2026-02-03 10:27:04');
INSERT INTO `messages` VALUES (4, 'user', '你是谁', '2026-02-03 10:27:34');
INSERT INTO `messages` VALUES (5, 'ai', '您好，我是由中国的深度求索（DeepSeek）公司开发的智能助手DeepSeek-R1。如您有任何任何问题，我会尽我所能为您提供帮助。', '2026-02-03 10:27:34');
INSERT INTO `messages` VALUES (6, 'user', 'hello', '2026-02-03 10:28:33');
INSERT INTO `messages` VALUES (7, 'ai', '你好！有什么我可以帮助你的吗？', '2026-02-03 10:28:35');
INSERT INTO `messages` VALUES (8, 'user', '你是谁', '2026-02-03 10:34:04');
INSERT INTO `messages` VALUES (9, 'ai', '您好！我是由中国的深度求索（DeepSeek）公司开发的智能助手DeepSeek-R1。如您有任何任何问题，我会尽我所能为您提供帮助。', '2026-02-03 10:34:05');
INSERT INTO `messages` VALUES (10, 'user', '小天', '2026-02-03 10:41:52');
INSERT INTO `messages` VALUES (11, 'ai', '当然！请告诉我您需要帮助的具体内容或问题是哪个方面。我会尽力为您提供详细的解决方案和帮助。', '2026-02-03 10:42:00');
INSERT INTO `messages` VALUES (12, 'user', '你是谁', '2026-02-03 10:42:16');
INSERT INTO `messages` VALUES (13, 'ai', '您好！我是由中国的深度求索（DeepSeek）公司开发的智能助手DeepSeek-R1。如您有任何任何问题，我会尽我所能为您提供帮助。', '2026-02-03 10:42:16');
INSERT INTO `messages` VALUES (14, 'user', 'Hello', '2026-02-03 10:51:58');
INSERT INTO `messages` VALUES (15, 'ai', '你好！我是由中国的深度求索（DeepSeek）公司开发的智能助手DeepSeek-R1。请问有什么我可以帮助你的吗？如果你有任何疑问或需要任何信息，请随时告诉我！😊', '2026-02-03 10:52:04');
INSERT INTO `messages` VALUES (16, 'user', 'hello', '2026-02-03 10:55:51');
INSERT INTO `messages` VALUES (17, 'ai', '小天，作为超智能客服，我可以帮助你解决各种问题！如果你有具体的问题或需求，请告诉我，我会尽力为你提供支持和解答。', '2026-02-03 10:55:55');
INSERT INTO `messages` VALUES (18, 'user', '我想去云南', '2026-02-03 10:56:49');
INSERT INTO `messages` VALUES (19, 'ai', '好的！你可以去云南，探索它的美丽风光和丰富的文化内涵。以下是一个详细的路线建议：\n\n---\n\n### **第一天：到达昆明**\n1. **交通**：\n   - 从你的所在城市（比如成都）乘高铁或动车到昆明站。\n2. **住宿**：\n   - 选择一家舒适的酒店，位于市区或周边的森林小城。\n3. **参观游览**：\n   - 尝试前往云南著名的“天龙三塔”——世界文化遗产《千佛经》中的三座神峰，感受大自然的壮丽。\n   - 如果时间允许，可以尝试看云海、飞鸟或者了解云南的自然景观。\n\n---\n\n### **第二天：昆明一日游**\n1. **交通**：\n   - 从昆明站乘高铁或动车前往大理、丽江等地（选择一个较近的城市）。\n2. **住宿**：\n   - 在大理或丽江找到一家合适的酒店，享受一晚的放松。\n3. **游览景点**：\n   - **大理古城**：经典旅游地之一，感受古朴的街巷和丰富的文化遗产。\n   - **丽江古城**：以青石板建筑闻名的古城，可以探索古色古香的街道和历史文化遗迹。\n4. **夜生活**：\n   - 尝试在云南的森林小城或古镇晚上观看演出（如红河过山车）。\n\n---\n\n### **第三天：第二天出发**\n1. **交通**：\n   - 从大理或丽江乘高铁返回昆明，再转机前往西双版纳。\n2. **住宿**：\n   - 基本上和第一天的住宿是相同的酒店。\n3. **游览游览**：\n   - 如果时间允许，可以去西双版纳附近的特色景点，比如民族风情浓厚的小镇、苗家村（如腾水镇）或国家博物馆。\n\n---\n\n### **注意事项**\n- **天气变化**：云南的气候多变，建议带好运动鞋，特别是在雨季和高温时。\n- **安全问题**：云南大部分地区是安全的，但记得保管好火种，并且提前规划好路线，避免因意外而发生危险。\n\n希望你 enjoy这次旅行！如果你有具体的计划或需要进一步的帮助，请告诉我。', '2026-02-03 10:56:54');
INSERT INTO `messages` VALUES (20, 'user', '我饿了', '2026-02-03 11:09:22');
INSERT INTO `messages` VALUES (21, 'ai', '你好呀，小天啊！听说今天吃东西有点难呢。不过没关系嘛，我们可以一起努力哦！\n\n首先，我要给你准备一些新鲜的食物和饮品吧？嗯，今天的早餐应该会比较清淡一些，不要太贵吧？我想着，像青菜、白粥什么的，还有点牛奶和豆浆，简单又健康。\n\n午餐的话，可以带些清淡的主食，比如面条或者米饭，配上一些新鲜的蔬菜，这样既营养又美味。然后，下午去玩一下，我们可以去个公园看日落吧？或者去个动物园，看看小动物们。嗯，这样一天下来，应该会挺有趣的嘛！\n\n不过，如果真的饿的话，别担心啦！我们可以通过点外卖来满足你的需求哦！当然，记得带些水和饮料，防止自己吃着太烫呢。\n\n希望今天的风景美美哒！加油哦！', '2026-02-03 11:09:30');
INSERT INTO `messages` VALUES (22, 'user', '我想去天旅游，制定一份计划', '2026-02-03 14:28:08');
INSERT INTO `messages` VALUES (23, 'ai', '好的！以下是一个详细的天旅游计划，适合你去新疆或西藏：\n\n---\n\n### **目的地：新疆与西藏**\n**推荐旅行地：**\n- **新疆**\n  - 喀什尔、巴音河口\n  - 莫力特、戈壁沙漠\n- **西藏**\n  - 第二名都、林芝、日喀则\n  - 多哈\n\n---\n\n### **计划安排**\n\n#### **Day 1：进入新疆与西藏**\n- **上午**\n  - 到达天旅行起点（如乌鲁木齐或拉萨）\n  - 捐赠当地文化遗产（如沙伊克斯坦遗产馆）\n- **下午**\n  - 去喀什市\n  - 体验喀什的大天和扎什伦布 valley的自然风光\n- **晚上**\n  - 驱车前往日喀则，欣赏日湖夜景或沙漠夜游\n\n#### **Day 2：新疆与西藏第一天**\n- **上午**\n  - 访喀什大天或扎什伦布 valley\n  - 喜欢的藏族小屋（如哈萨克斯坦游记小屋）\n- **下午**\n  - 去林芝，参观藏传音乐节和博物馆\n- **晚上**\n  - 驱车前往沙IDs斯坦（沙伊克斯坦）或多哈，体验异域风情\n\n#### **Day 3：新疆与西藏第二天**\n- **上午**\n  - 到达清迈，享受雪景和游船旅行\n  - 访清迈的必胜点（如圣彼得堡桥、雪城公园）\n- **下午**\n  - 去沙伊克斯坦或多哈，品尝巴其特色美食（如萨拉加尔包)\n- **晚上**\n  - 返回新疆或西藏，结束第一天\n\n#### **Day 4：新疆与西藏第三天**\n- **上午**\n  - 到达天旅行终点（比如乌鲁木齐）\n  - 捐赠当地文化物品\n- **下午**\n  - 去多哈，享受当地美食和文化体验\n- **晚上**\n  - 返回目的地，结束三天\n\n---\n\n### **推荐景点与活动**\n#### **新疆：喀什、扎什伦布 valley**\n- **喀什大天**\n  - 摄像留念品\n  - 喜欢的藏族小屋（如哈萨克斯坦游记小屋）\n- **扎什伦布 valley**\n  - 观看火焰山和雪山飞越\n  - 哆啦球比赛地\n\n#### **西藏：林芝、日喀则**\n- **林芝**\n  - 学习藏传音乐和宗教仪式（如大昭寺）\n  - 摄像游车和藏族文化体验\n- **日喀则**\n  - 观看日湖、夜景和沙漠\n  - 美食推荐：巴其香肠\n\n#### **西藏：沙伊克斯坦、多哈**\n- **沙伊克斯坦**\n  - 摄像游船和异域风情\n  - 喜欢的藏族小屋\n- **多哈**\n  - 饭后茶和当地美食\n  - 观看异国河流\n\n---\n\n### **预算建议**\n- **交通**：机票、车票、住宿（如酒店或酒店/酒店）费用\n- **门票**：各景点的收费标准\n- **餐饮**：每餐约30元，总餐费约90元\n- **住宿**：每天50元，总共150元\n\n---\n\n希望这份计划能让你享受新疆和西藏之旅！祝你旅途愉快！', '2026-02-03 14:28:27');
INSERT INTO `messages` VALUES (24, 'user', '我想查询笔记作者名字为小安的笔记', '2026-02-03 20:54:01');
INSERT INTO `messages` VALUES (25, 'user', '我想查询笔记作者名字为小安的笔记', '2026-02-03 20:57:12');
INSERT INTO `messages` VALUES (26, 'user', '我想查询笔记作者名字为小安的笔记', '2026-02-03 21:06:31');
INSERT INTO `messages` VALUES (27, 'user', 'hello', '2026-02-03 21:22:38');
INSERT INTO `messages` VALUES (28, 'user', 'hello', '2026-02-03 21:26:59');
INSERT INTO `messages` VALUES (29, 'ai', '你好！我是小天，可爱的助手哪都去超智能客服。如果你有其他问题或者需要帮助，请随时告诉我！', '2026-02-03 21:27:09');
INSERT INTO `messages` VALUES (30, 'user', '我想查询笔记作者名字为小安的笔记', '2026-02-03 21:27:31');
INSERT INTO `messages` VALUES (31, 'ai', '好的！你可以在**知乎**上搜索“小安”来查找笔记作者的信息。具体操作步骤如下：\n\n1. **打开知乎**：\n   - 打开知乎App或网页版。\n\n2. **进入问题或讨论区**：\n   - 在知乎的“问题”页面中，输入你感兴趣的内容（如某个知识点、问题等）。\n   - 然后在“回答”页面中搜索“小安”，看看有没有相关的问题或者答案。\n\n3. **查看笔记来源**：\n   - 如果找到包含“小安”的内容，可以通过查看笔记的背景信息来确定作者是谁。有些地方会提供相应的链接或说明。\n\n如果你在某个具体的平台或工具上找不到，也可以尝试在这些平台上搜索“小安”这个词，看看是否有相关的资源或者帮助你解决问题的信息。希望这能帮到你！', '2026-02-03 21:27:35');
INSERT INTO `messages` VALUES (32, 'user', '根据笔记查条件,笔记作者为小安的笔记', '2026-02-03 22:30:19');
INSERT INTO `messages` VALUES (33, 'ai', '好的，根据你的描述，我可以帮助你查询笔记，特别是确定其作者为小安的情况。如果你需要查找某个特定的笔记内容或查看所有与某个主题相关的笔记，请上传或使用超智能客服的功能来查找并确认信息准确性和来源。\n\n希望这能帮到你！', '2026-02-03 22:30:30');

-- ----------------------------
-- Table structure for orders
-- ----------------------------
DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '订单ID',
  `order_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '订单编号（唯一）',
  `user_id` bigint(20) UNSIGNED NOT NULL COMMENT '用户ID',
  `product_type` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '产品类型：1-酒店，2-机票，3-景点门票，4-度假产品',
  `product_id` bigint(20) UNSIGNED NOT NULL COMMENT '产品ID（关联酒店/航班/景点等ID）',
  `product_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '产品名称',
  `order_amount` decimal(10, 2) NOT NULL COMMENT '订单金额（元）',
  `order_status` int(11) NOT NULL DEFAULT 0 COMMENT '订单状态：0-待支付，1-已支付，2-已完成，3-已取消，4-退款中，5-已退款',
  `cancel_reason` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '取消理由',
  `refund_time` datetime NULL DEFAULT NULL COMMENT '退款时间',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `pay_time` datetime NULL DEFAULT NULL COMMENT '支付时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `order_no`(`order_no`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of orders
-- ----------------------------
INSERT INTO `orders` VALUES (1, '277747451421659136', 1, '酒店', 2, '双人小暖床', 342.00, 5, '不想要了', '2026-02-05 10:30:19', '2026-02-05 18:29:12', '2026-02-05 10:29:12');
INSERT INTO `orders` VALUES (2, '277747587749122048', 1, '酒店', 1, '精选大床房', 231.00, 1, NULL, NULL, '2026-02-05 18:29:45', '2026-02-05 10:29:45');

-- ----------------------------
-- Table structure for scenic
-- ----------------------------
DROP TABLE IF EXISTS `scenic`;
CREATE TABLE `scenic`  (
  `id` int(11) NOT NULL COMMENT 'ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '景区名称',
  `photo` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '图片URL',
  `location` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '位置',
  `price` decimal(10, 2) NULL DEFAULT NULL COMMENT '价格',
  `score` decimal(3, 1) NULL DEFAULT NULL COMMENT '评分',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '描述',
  `created_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '景区表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of scenic
-- ----------------------------
INSERT INTO `scenic` VALUES (1, '黄山风景区', 'wo/tianjinhuanlegu.png', '安徽省黄山市', 190.00, 4.7, '黄山以奇松、怪石、云海、温泉“四绝”著称于世，拥有“天下第一奇山”之称。', '2025-01-15 09:30:00');
INSERT INTO `scenic` VALUES (2, '杭州西湖', 'wo/tianjinhuanlegu.png', '浙江省杭州市', 180.00, 4.8, '杭州西湖是中国著名的风景名胜区，以秀丽的湖光山色和众多的名胜古迹闻名中外。', '2025-01-16 10:15:00');
INSERT INTO `scenic` VALUES (3, '张家界国家森林公园', 'wo/tianjinhuanlegu.png', '湖南省张家界市', 225.00, 4.6, '张家界以峰林、峡谷、溪流、瀑布等景观为特色，是中国第一个国家森林公园。', '2025-01-17 14:45:00');
INSERT INTO `scenic` VALUES (4, '丽江古城', 'wo/tianjinhuanlegu.png', '云南省丽江市', 50.00, 4.5, '丽江古城是世界文化遗产，以保存完好的明清建筑和独特的纳西族文化而闻名。', '2025-01-18 08:20:00');

-- ----------------------------
-- Table structure for shoucang
-- ----------------------------
DROP TABLE IF EXISTS `shoucang`;
CREATE TABLE `shoucang`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '收藏表id',
  `photo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收藏图片',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收藏景区名字',
  `pingfen` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收藏景区评分',
  `jianjie` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收藏景区简介',
  `jiage` int(11) NULL DEFAULT NULL COMMENT '收藏景区价格',
  `status` int(11) NULL DEFAULT NULL COMMENT '是否为收藏（1,是，0，不是）',
  `bijiid` int(11) NULL DEFAULT NULL COMMENT '笔记id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of shoucang
-- ----------------------------
INSERT INTO `shoucang` VALUES (1, 'M/zhuozhengyuan.png', '拙政园', '4.6分', '精巧设计的苏州地标园林', 70, 1, 1);
INSERT INTO `shoucang` VALUES (2, 'M/huangjiadayuan.png', '黄家大院', '4.5分', '黄氏家族近百年的经营', 200, 0, 1);
INSERT INTO `shoucang` VALUES (3, 'M/shouxihu.png', '瘦西湖', '4.7分', '花开四季的湖上园林', 95, 0, 2);

-- ----------------------------
-- Table structure for t_flight
-- ----------------------------
DROP TABLE IF EXISTS `t_flight`;
CREATE TABLE `t_flight`  (
  `id` bigint(20) NOT NULL COMMENT '航班ID',
  `flight_no` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `departure_city` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `arrival_city` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `departure_time` datetime NOT NULL,
  `arrival_time` datetime NOT NULL,
  `price` decimal(10, 2) NOT NULL,
  `super_price` decimal(10, 2) NOT NULL,
  `eco_tickets` int(11) NOT NULL,
  `superEco_tickets` int(11) NOT NULL,
  `status` tinyint(4) NOT NULL,
  `create_time` datetime NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_flight
-- ----------------------------
INSERT INTO `t_flight` VALUES (1, 'asdasdasdas', '北京大兴国际', '上海浦东国际', '2026-01-23 17:19:07', '2026-01-23 22:19:18', 463.00, 1200.00, 40, 13, 1, '2026-01-29 17:19:55');

-- ----------------------------
-- Table structure for tour_groups
-- ----------------------------
DROP TABLE IF EXISTS `tour_groups`;
CREATE TABLE `tour_groups`  (
  `id` bigint(20) NOT NULL COMMENT '旅游团ID',
  `group_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '旅游团名称',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '旅游团描述',
  `price` decimal(10, 2) NOT NULL COMMENT '价格',
  `duration` int(11) NOT NULL COMMENT '行程天数',
  `destination` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '目的地',
  `departure_city` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '出发城市',
  `departure_date` date NOT NULL COMMENT '出发日期',
  `max_persons` int(11) NOT NULL COMMENT '最大人数',
  `current_persons` int(11) NOT NULL COMMENT '当前人数',
  `image_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '图片URL',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '旅游团表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of tour_groups
-- ----------------------------
INSERT INTO `tour_groups` VALUES (1, '云南昆明大理丽江6日游', '含洱海骑行、玉龙雪山蓝月谷，全程五星酒店，纯玩无购物。', 2899.00, 6, '云南昆明/大理/丽江', '上海', '2025-03-15', 40, 12, 'http://192.168.140.91:8080/images/img.png');
INSERT INTO `tour_groups` VALUES (2, '泰国曼谷芭提雅5日游', '含大皇宫、水上市场、沙美岛出海，含签证和机票。', 3599.00, 5, '泰国曼谷/芭提雅', '广州', '2025-04-02', 30, 25, 'http://192.168.140.91:8080/images/img.png');
INSERT INTO `tour_groups` VALUES (3, '北京故宫长城4日游', '含升旗仪式、故宫深度讲解、慕田峪长城，赠送天安门合影。', 1699.00, 4, '北京', '杭州', '2025-03-22', 50, 38, 'http://192.168.140.91:8080/images/img.png');
INSERT INTO `tour_groups` VALUES (4, '新疆伊犁喀纳斯8日游', '含赛里木湖、那拉提草原、喀纳斯湖，全程SUV越野小团。', 5299.00, 8, '新疆伊犁/喀纳斯', '乌鲁木齐', '2025-06-10', 15, 8, 'http://192.168.140.91:8080/images/img.png');

-- ----------------------------
-- Table structure for travel_destinations
-- ----------------------------
DROP TABLE IF EXISTS `travel_destinations`;
CREATE TABLE `travel_destinations`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '目的地唯一主键（自增ID）',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '目的地名称（如：天安门、西湖）',
  `city` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '所属城市（如：北京、杭州）',
  `score` decimal(2, 1) NOT NULL DEFAULT 4.0 COMMENT '目的地评分（0.0-5.0，保留1位小数）',
  `desc` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '目的地简介/描述',
  `image_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '' COMMENT '目的地封面图片地址（前端可存占位图/真实图片URL）',
  `is_hot` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否为热门目的地（0：否，1：是）',
  `sort` int(10) UNSIGNED NOT NULL DEFAULT 100 COMMENT '排序权重（数字越小，展示越靠前）',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '记录创建时间（自动填充当前时间）',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '记录更新时间（修改时自动更新）',
  PRIMARY KEY (`id`) USING BTREE COMMENT '主键索引',
  INDEX `idx_city`(`city`) USING BTREE COMMENT '城市索引（加快按城市筛选查询）',
  INDEX `idx_is_hot`(`is_hot`) USING BTREE COMMENT '热门索引（加快热门目的地查询）'
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '旅行目的地表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of travel_destinations
-- ----------------------------
INSERT INTO `travel_destinations` VALUES (1, '颐和园', '北京', 4.8, '中国现存最大的皇家园林，集江南园林之大成', 'https://picsum.photos/seed/beijing4/400/200', 1, 10, '2026-02-04 17:41:30', '2026-02-04 17:41:30');
INSERT INTO `travel_destinations` VALUES (2, '天坛', '北京', 4.7, '明清两代帝王祭天、祈谷的场所，建筑布局严谨，气势恢宏', 'https://picsum.photos/seed/beijing5/400/200', 0, 25, '2026-02-04 17:41:30', '2026-02-04 17:41:30');
INSERT INTO `travel_destinations` VALUES (3, '兵马俑博物馆', '西安', 5.0, '世界八大奇迹之一，再现秦王朝的军阵风貌，震撼人心', 'https://picsum.photos/seed/xian3/400/200', 1, 2, '2026-02-04 17:41:30', '2026-02-04 17:41:30');
INSERT INTO `travel_destinations` VALUES (4, '华清池', '西安', 4.6, '唐代皇家园林，以温泉闻名，见证了诸多历史故事', 'https://picsum.photos/seed/xian4/400/200', 0, 30, '2026-02-04 17:41:30', '2026-02-04 17:41:30');
INSERT INTO `travel_destinations` VALUES (5, '西湖断桥残雪', '杭州', 4.9, '西湖十景之一，冬日雪景绝美，充满浪漫色彩', 'https://picsum.photos/seed/hangzhou2/400/200', 1, 11, '2026-02-04 17:41:30', '2026-02-04 17:41:30');
INSERT INTO `travel_destinations` VALUES (6, '灵隐寺', '杭州', 4.7, '中国佛教禅宗十大古刹之一，环境清幽，香火鼎盛', 'https://picsum.photos/seed/hangzhou3/400/200', 0, 35, '2026-02-04 17:41:30', '2026-02-04 17:41:30');
INSERT INTO `travel_destinations` VALUES (7, '苏州园林（拙政园）', '苏州', 4.9, '中国古典园林的代表，布局精巧，一步一景', 'https://picsum.photos/seed/suzhou1/400/200', 1, 13, '2026-02-04 17:41:30', '2026-02-04 17:41:30');
INSERT INTO `travel_destinations` VALUES (8, '周庄', '苏州', 4.6, '江南水乡古镇，有着“中国第一水乡”的美誉', 'https://picsum.photos/seed/suzhou2/400/200', 0, 40, '2026-02-04 17:41:30', '2026-02-04 17:41:30');
INSERT INTO `travel_destinations` VALUES (9, '黄山迎客松', '黄山', 4.9, '黄山的标志性景观，松姿优美，热情迎接八方游客', 'https://picsum.photos/seed/huangshan3/400/200', 1, 14, '2026-02-04 17:41:30', '2026-02-04 17:41:30');
INSERT INTO `travel_destinations` VALUES (10, '宏村', '黄山', 4.8, '徽派古村落的代表，依山傍水，宛如一幅水墨丹青', 'https://picsum.photos/seed/huangshan4/400/200', 0, 45, '2026-02-04 17:41:30', '2026-02-04 17:41:30');
INSERT INTO `travel_destinations` VALUES (11, '张家界天门山', '张家界', 4.9, '拥有世界最长高山客运索道，玻璃栈道惊险刺激', 'https://picsum.photos/seed/zhangjiajie2/400/200', 1, 16, '2026-02-04 17:41:30', '2026-02-04 17:41:30');
INSERT INTO `travel_destinations` VALUES (12, '凤凰古城', '湘西', 4.7, '沱江穿城而过，吊脚楼错落有致，充满湘西民族风情', 'https://picsum.photos/seed/xiangxi1/400/200', 0, 50, '2026-02-04 17:41:30', '2026-02-04 17:41:30');
INSERT INTO `travel_destinations` VALUES (13, '丽江玉龙雪山', '丽江', 5.0, '北半球最南的雪山，常年积雪，风景壮丽', 'https://picsum.photos/seed/lijiang2/400/200', 1, 17, '2026-02-04 17:41:30', '2026-02-04 17:41:30');
INSERT INTO `travel_destinations` VALUES (14, '大理古城', '大理', 4.8, '南诏国和大理国的都城，充满风花雪月的浪漫气息', 'https://picsum.photos/seed/dali1/400/200', 0, 55, '2026-02-04 17:41:30', '2026-02-04 17:41:30');
INSERT INTO `travel_destinations` VALUES (15, '三亚天涯海角', '三亚', 4.7, '以美丽的海滨风光和独特的石刻景观闻名，是爱情的象征', 'https://picsum.photos/seed/sanya2/400/200', 0, 60, '2026-02-04 17:41:30', '2026-02-04 17:41:30');
INSERT INTO `travel_destinations` VALUES (16, '厦门环岛路', '厦门', 4.6, '美丽的海滨公路，适合骑行、散步，欣赏无敌海景', 'https://picsum.photos/seed/xiamen3/400/200', 0, 65, '2026-02-04 17:41:30', '2026-02-04 17:41:30');
INSERT INTO `travel_destinations` VALUES (17, '青岛八大关', '青岛', 4.8, '拥有众多欧式建筑，四季风景各异，被誉为“万国建筑博览会”', 'https://picsum.photos/seed/qingdao1/400/200', 1, 18, '2026-02-04 17:41:30', '2026-02-04 17:41:30');
INSERT INTO `travel_destinations` VALUES (18, '泰山', '泰安', 5.0, '五岳之首，历代帝王封禅之地，登山可欣赏壮丽日出', 'https://picsum.photos/seed/taian1/400/200', 1, 19, '2026-02-04 17:41:30', '2026-02-04 17:41:30');
INSERT INTO `travel_destinations` VALUES (19, '少林寺', '登封', 4.7, '中国佛教禅宗祖庭，以少林功夫闻名于世', 'https://picsum.photos/seed/dengfeng1/400/200', 0, 70, '2026-02-04 17:41:30', '2026-02-04 17:41:30');
INSERT INTO `travel_destinations` VALUES (20, '九寨沟', '阿坝', 5.0, '世界自然遗产，以五彩斑斓的海子、瀑布和雪峰闻名', 'https://picsum.photos/seed/aba1/400/200', 1, 20, '2026-02-04 17:41:30', '2026-02-04 17:41:30');

-- ----------------------------
-- Table structure for travel_monthly_categories
-- ----------------------------
DROP TABLE IF EXISTS `travel_monthly_categories`;
CREATE TABLE `travel_monthly_categories`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '自增主键',
  `month` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '月份（如\"1月\"）',
  `img_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '图片URL/存储路径',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '分类标题',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '分类描述',
  `recommend` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '推荐人数信息',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '月度旅游分类推荐表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of travel_monthly_categories
-- ----------------------------
INSERT INTO `travel_monthly_categories` VALUES (1, '1月', '$rawfile(\"M/chengdou.png\")', '1月去哪儿玩', '', '39129人推荐');
INSERT INTO `travel_monthly_categories` VALUES (2, '1月', '$rawfile(\"M/chengdou.png\")', '泡温泉', '冬日野奢享受', '');
INSERT INTO `travel_monthly_categories` VALUES (3, '1月', '$rawfile(\"M/chengdou.png\")', '国内高人气雪场', '', '34568人推荐');
INSERT INTO `travel_monthly_categories` VALUES (4, '1月', '$rawfile(\"M/chengdou.png\")', '长白山', '泡汤滑雪好去处', '');
INSERT INTO `travel_monthly_categories` VALUES (5, '1月', '$rawfile(\"M/chengdou.png\")', '三亚', '冲浪、浮潜胜地', '');

-- ----------------------------
-- Table structure for travel_recommendations
-- ----------------------------
DROP TABLE IF EXISTS `travel_recommendations`;
CREATE TABLE `travel_recommendations`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '自增主键',
  `theme` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '主题字段：一月去哪儿玩',
  `photo_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '图片URL/存储路径',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '景点名称',
  `score` decimal(2, 1) NOT NULL COMMENT '评分（如4.5）',
  `comment_count` int(11) NOT NULL COMMENT '评论数',
  `tag1` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '标签1（如冰雪游）',
  `tag2` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '标签2（如民俗）',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '景点描述',
  PRIMARY KEY (`id`) USING BTREE COMMENT '主键约束'
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '一月旅游推荐表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of travel_recommendations
-- ----------------------------
INSERT INTO `travel_recommendations` VALUES (1, '一月去哪儿玩', 'https://p9-flow-imagex-sign.byteimg.com/tos-cn-i-a9rns2rl98/4eabfa4eea954ee8a725a12ea8f2391f.png', '中国雪乡', 4.5, 3704, '冰雪游', '民俗', '感受冬季冰雪世界的不二之选');
INSERT INTO `travel_recommendations` VALUES (2, '一月去哪儿玩', 'https://p9-flow-imagex-sign.byteimg.com/tos-cn-i-a9rns2rl98/4eabfa4eea954ee8a725a12ea8f2391f.png', '三亚亚特兰蒂斯水世界', 4.9, 1997, '游乐园', '潜水', '参与自由潜水、喂食鳐鱼等项目的乐趣，感受海洋世界的奥秘');
INSERT INTO `travel_recommendations` VALUES (3, '一月去哪儿玩', 'https://p9-flow-imagex-sign.byteimg.com/tos-cn-i-a9rns2rl98/4eabfa4eea954ee8a725a12ea8f2391f.png', '高岭秘境旅游区', 4.5, 1155, '网红打卡', '丹霞地貌', '观赏绝美秘境、拍摄氛围感大片');
INSERT INTO `travel_recommendations` VALUES (4, '一月去哪儿玩', 'https://p9-flow-imagex-sign.byteimg.com/tos-cn-i-a9rns2rl98/4eabfa4eea954ee8a725a12ea8f2391f.png', '云上牧场', 4.6, 76, '网红打卡', '小动物', '来牧场喂小鹿、逛糖果巷、坐雪圈滑雪、打卡矮人小屋');
INSERT INTO `travel_recommendations` VALUES (5, '一月去哪儿玩', 'https://p9-flow-imagex-sign.byteimg.com/tos-cn-i-a9rns2rl98/4eabfa4eea954ee8a725a12ea8f2391f.png', '西岭雪山景区', 4.4, 3722, '冰雪游', '滑雪', '既能观赏阴阳界美景，又能感受湿滑雪的刺激');
INSERT INTO `travel_recommendations` VALUES (6, '一月去哪儿玩', 'https://p9-flow-imagex-sign.byteimg.com/tos-cn-i-a9rns2rl98/4eabfa4eea954ee8a725a12ea8f2391f.png', '后海村', 4.6, 2796, '冲浪', '沙滩', '白天，后海村是冲浪小白的胜地；晚上，马上变身party现场');
INSERT INTO `travel_recommendations` VALUES (7, '一月去哪儿玩', 'https://p9-flow-imagex-sign.byteimg.com/tos-cn-i-a9rns2rl98/4eabfa4eea954ee8a725a12ea8f2391f.png', '上海迪士尼度假区', 4.7, 43000, '游乐园', '亲子', '置身迪士尼乐园，好像进入了一个梦幻般的童话世界');

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '用户id',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户手机号',
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户密码',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '真实姓名',
  `id_card` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '身份证号',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '头像',
  `create_time` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (1, ' 123', 'zhangsan', '123456', 'zhangsan', '130681200000000000', NULL, '2026-01-06 16:01:14');
INSERT INTO `user` VALUES (2, '12345678901', 'zzz', '111111', 'zzz', '130681200000000001', NULL, '2026-01-30 16:02:25');
INSERT INTO `user` VALUES (3, '15032992203', 'user', '123456', 'user', '130681200000000002', NULL, '2026-01-30 16:02:31');
INSERT INTO `user` VALUES (5, '15032992204', 'ma', '123456', '马天政', '130625200501064319', '', '2026-01-30 16:35:26');
INSERT INTO `user` VALUES (6, '15032992206', 'zhangtao', 'zhangtaoba', NULL, NULL, NULL, '2026-02-04 19:28:55');
INSERT INTO `user` VALUES (7, '12345678902', 'user1', '123456', NULL, NULL, NULL, '2026-02-05 12:15:27');
INSERT INTO `user` VALUES (8, '12345678900', 'user2', '123456', NULL, NULL, NULL, '2026-02-05 14:33:54');
INSERT INTO `user` VALUES (9, '12345678907', 'user9', '123456', NULL, NULL, NULL, '2026-02-05 17:15:33');
INSERT INTO `user` VALUES (10, '12345678909', 'mama', '123456', NULL, NULL, NULL, '2026-02-05 18:27:25');

-- ----------------------------
-- Table structure for user_asset
-- ----------------------------
DROP TABLE IF EXISTS `user_asset`;
CREATE TABLE `user_asset`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` int(11) NOT NULL COMMENT '用户ID，关联user表的id',
  `asset_id` int(11) NOT NULL COMMENT '资产类型ID，关联asset表的id',
  `asset_value` decimal(15, 2) NOT NULL DEFAULT 0.00 COMMENT '资产数值',
  `display_value` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '显示值（格式化后的字符串）',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '状态：1-正常，0-冻结',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_asset`(`user_id`, `asset_id`) USING BTREE,
  INDEX `fk_user_asset_asset`(`asset_id`) USING BTREE,
  CONSTRAINT `user_asset_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户资产关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_asset
-- ----------------------------
INSERT INTO `user_asset` VALUES (1, 3, 1, 87968.43, '87,968.43', 1, '2026-01-31 20:55:34', '2026-02-02 16:18:29');
INSERT INTO `user_asset` VALUES (2, 2, 1, 5678.90, '5,678.90', 1, '2026-01-31 20:55:34', '2026-01-31 20:55:34');
INSERT INTO `user_asset` VALUES (3, 1, 1, 87923.99, '87,923.99', 1, '2026-01-31 20:55:34', '2026-02-05 10:31:13');
INSERT INTO `user_asset` VALUES (4, 3, 3, 5.00, '5', 1, '2026-01-31 20:55:34', '2026-01-31 20:55:34');
INSERT INTO `user_asset` VALUES (5, 2, 3, 1.00, '1', 1, '2026-01-31 20:55:34', '2026-01-31 20:55:34');
INSERT INTO `user_asset` VALUES (6, 1, 3, 3.00, '3', 1, '2026-01-31 20:55:34', '2026-01-31 20:55:34');
INSERT INTO `user_asset` VALUES (7, 3, 2, 15000.00, '15,000.00', 1, '2026-01-31 20:55:34', '2026-01-31 20:55:34');
INSERT INTO `user_asset` VALUES (8, 2, 2, 2000.00, '2,000.00', 1, '2026-01-31 20:55:34', '2026-01-31 20:55:34');
INSERT INTO `user_asset` VALUES (9, 1, 2, 5000.00, '5,000.00', 1, '2026-01-31 20:55:34', '2026-01-31 20:55:34');

SET FOREIGN_KEY_CHECKS = 1;
