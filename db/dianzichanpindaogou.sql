/*
 Navicat Premium Data Transfer

 Source Server         : Local-mysql 0710
 Source Server Type    : MySQL
 Source Server Version : 80026
 Source Host           : localhost:3306
 Source Schema         : dianzichanpindaogou

 Target Server Type    : MySQL
 Target Server Version : 80026
 File Encoding         : 65001

 Date: 06/03/2026 14:00:04
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for address
-- ----------------------------
DROP TABLE IF EXISTS `address`;
CREATE TABLE `address`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint NOT NULL COMMENT '用户id',
  `address` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '地址',
  `name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '收货人',
  `phone` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '电话',
  `isdefault` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '是否默认地址[是/否]',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '地址' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of address
-- ----------------------------
INSERT INTO `address` VALUES (1, '2026-03-06 10:25:30', 11, '北京市朝阳区建国路88号SOHO现代城1号楼1501室', '王小明', '13823888881', '是');
INSERT INTO `address` VALUES (2, '2026-03-06 10:26:15', 12, '上海市浦东新区张江高科技园区博云路2号浦软大厦5层', '李丽', '13823888882', '是');
INSERT INTO `address` VALUES (3, '2026-03-06 10:27:40', 13, '广东省深圳市南山区科技园南区科苑路11号腾讯大厦18层', '张伟', '13823888883', '否');
INSERT INTO `address` VALUES (4, '2026-03-06 10:28:22', 14, '浙江省杭州市西湖区文三路90号东部软件园科技大厦12层', '刘芳', '13823888884', '是');
INSERT INTO `address` VALUES (5, '2026-03-06 10:29:10', 15, '广东省广州市天河区天河路385号太古汇写字楼30层', '陈杰', '13823888885', '否');
INSERT INTO `address` VALUES (6, '2026-03-06 10:30:05', 16, '四川省成都市武侯区世纪城路198号环球中心E2栋25层', '杨敏', '13823888886', '是');
INSERT INTO `address` VALUES (7, '2026-03-06 10:31:18', 17, '江苏省南京市秦淮区中山南路49号商茂世纪广场28层', '黄强', '13823888887', '否');
INSERT INTO `address` VALUES (8, '2026-03-06 10:32:45', 18, '湖北省武汉市洪山区光谷大道77号金融港B7栋8层', '周静', '13823888888', '是');

-- ----------------------------
-- Table structure for cart
-- ----------------------------
DROP TABLE IF EXISTS `cart`;
CREATE TABLE `cart`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `tablename` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT 'shangpinxinxi' COMMENT '商品表名',
  `userid` bigint NOT NULL COMMENT '用户id',
  `goodid` bigint NOT NULL COMMENT '商品id',
  `goodname` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品名称',
  `picture` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '图片',
  `buynumber` int NOT NULL COMMENT '购买数量',
  `price` double NULL DEFAULT NULL COMMENT '单价',
  `shangjiazhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商户名称',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '购物车表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cart
-- ----------------------------
INSERT INTO `cart` VALUES (1, '2026-03-06 11:05:20', 'shangpinxinxi', 11, 41, 'Apple iPhone 15 Pro 256G 原色钛金属', 'upload/shangpinxinxi_fengmian1.jpg,upload/shangpinxinxi_fengmian2.jpg,upload/shangpinxinxi_fengmian3.jpg', 1, 8999, '商家账号1');
INSERT INTO `cart` VALUES (2, '2026-03-06 11:06:35', 'shangpinxinxi', 12, 42, '华为Mate 60 Pro 12GB+512GB 雅川青', 'upload/shangpinxinxi_fengmian2.jpg,upload/shangpinxinxi_fengmian3.jpg,upload/shangpinxinxi_fengmian4.jpg', 1, 6999, '商家账号2');
INSERT INTO `cart` VALUES (3, '2026-03-06 11:07:18', 'shangpinxinxi', 13, 43, '小米14 Ultra 16GB+1TB 黑色', 'upload/shangpinxinxi_fengmian3.jpg,upload/shangpinxinxi_fengmian4.jpg,upload/shangpinxinxi_fengmian5.jpg', 1, 5999, '商家账号3');
INSERT INTO `cart` VALUES (4, '2026-03-06 11:08:42', 'shangpinxinxi', 14, 44, 'vivo X100 Pro 12GB+256GB 辰夜黑', 'upload/shangpinxinxi_fengmian4.jpg,upload/shangpinxinxi_fengmian5.jpg,upload/shangpinxinxi_fengmian6.jpg', 2, 4999, '商家账号4');
INSERT INTO `cart` VALUES (5, '2026-03-06 11:09:25', 'shangpinxinxi', 15, 45, 'OPPO Find X7 Ultra 16GB+512GB 大漠银月', 'upload/shangpinxinxi_fengmian5.jpg,upload/shangpinxinxi_fengmian6.jpg,upload/shangpinxinxi_fengmian7.jpg', 1, 5999, '商家账号5');
INSERT INTO `cart` VALUES (6, '2026-03-06 11:10:10', 'shangpinxinxi', 16, 46, '三星Galaxy S24 Ultra 12GB+256GB 钛灰', 'upload/shangpinxinxi_fengmian6.jpg,upload/shangpinxinxi_fengmian7.jpg,upload/shangpinxinxi_fengmian8.jpg', 1, 7999, '商家账号6');
INSERT INTO `cart` VALUES (7, '2026-03-06 11:11:33', 'shangpinxinxi', 17, 47, '荣耀Magic6 Pro 16GB+512GB 绒黑色', 'upload/shangpinxinxi_fengmian7.jpg,upload/shangpinxinxi_fengmian8.jpg,upload/shangpinxinxi_fengmian9.jpg', 1, 4999, '商家账号7');
INSERT INTO `cart` VALUES (8, '2026-03-06 11:12:15', 'shangpinxinxi', 18, 48, '一加13 16GB+512GB 黑曜', 'upload/shangpinxinxi_fengmian8.jpg,upload/shangpinxinxi_fengmian9.jpg,upload/shangpinxinxi_fengmian10.jpg', 2, 3999, '商家账号8');

-- ----------------------------
-- Table structure for chat
-- ----------------------------
DROP TABLE IF EXISTS `chat`;
CREATE TABLE `chat`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint NOT NULL COMMENT '用户id',
  `adminid` bigint NULL DEFAULT NULL COMMENT '管理员id',
  `ask` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '提问',
  `reply` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '回复',
  `isreply` int NULL DEFAULT NULL COMMENT '是否回复',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 69 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '在线客服' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of chat
-- ----------------------------
INSERT INTO `chat` VALUES (61, '2026-03-06 09:15:30', 1, 1, '请问iPhone 15 Pro支持无线充电吗？充电功率是多少？', '您好，iPhone 15 Pro支持无线充电，最大功率为15W MagSafe无线充电，兼容7.5W Qi无线充电。', 1);
INSERT INTO `chat` VALUES (62, '2026-03-06 09:20:15', 2, 2, '华为Mate 60 Pro的卫星通话功能需要开通什么套餐吗？', '您好，华为Mate 60 Pro的卫星通话功能无需开通额外套餐，在无地面网络覆盖区域可直接使用，目前支持中国移动的天通卫星通信服务。', 1);
INSERT INTO `chat` VALUES (63, '2026-03-06 09:25:40', 3, 3, '小米14 Ultra的电池容量是多少？快充功率是多少？', '您好，小米14 Ultra搭载5300mAh大电池，支持90W有线快充、50W无线快充和10W反向无线充电。', 1);
INSERT INTO `chat` VALUES (64, '2026-03-06 09:30:22', 4, 4, 'vivo X100 Pro的摄像头配置怎么样？拍照效果好吗？', '您好，vivo X100 Pro配备了5000万像素一英寸主摄+5000万像素超广角+5000万像素潜望式长焦，支持蔡司镀膜和蔡司镜头，拍照效果非常出色，尤其在夜景和人像方面表现优秀。', 1);
INSERT INTO `chat` VALUES (65, '2026-03-06 09:35:10', 5, 5, 'OPPO Find X7 Ultra有防水功能吗？防水等级是多少？', '您好，OPPO Find X7 Ultra支持IP68级防尘防水，可以在1.5米深的清水中停留最长30分钟。', 1);
INSERT INTO `chat` VALUES (66, '2026-03-06 09:40:05', 6, 6, '三星Galaxy S24 Ultra的手写笔有什么新功能？', '您好，三星Galaxy S24 Ultra的S Pen新增了实时翻译、隔空操作、笔记转文本等功能，延迟低至0.7ms，书写体验非常流畅。', 1);
INSERT INTO `chat` VALUES (67, '2026-03-06 09:45:18', 7, 7, '荣耀Magic6 Pro的屏幕素质怎么样？刷新率是多少？', '您好，荣耀Magic6 Pro搭载了6.8英寸四曲屏，分辨率为2800×1260，支持120Hz自适应刷新率和3840Hz高频PWM调光，显示效果和护眼效果都很好。', 1);
INSERT INTO `chat` VALUES (68, '2026-03-06 09:50:45', 8, 8, '一加13的系统流畅度怎么样？会有广告吗？', '您好，一加13搭载了ColorOS 15系统，经过深度优化，流畅度非常高，并且承诺系统级无广告，提供纯净的使用体验。', 1);

-- ----------------------------
-- Table structure for config
-- ----------------------------
DROP TABLE IF EXISTS `config`;
CREATE TABLE `config`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '配置参数值',
  `url` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'url',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '配置文件' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of config
-- ----------------------------
INSERT INTO `config` VALUES (1, 'picture1', 'upload/lunbo3.png', NULL);
INSERT INTO `config` VALUES (2, 'picture2', 'upload/lunbo3.png', NULL);
INSERT INTO `config` VALUES (3, 'picture3', 'upload/lunbo3.png', NULL);

-- ----------------------------
-- Table structure for discussshangpinxinxi
-- ----------------------------
DROP TABLE IF EXISTS `discussshangpinxinxi`;
CREATE TABLE `discussshangpinxinxi`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint NOT NULL COMMENT '关联表id',
  `userid` bigint NOT NULL COMMENT '用户id',
  `avatarurl` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '头像',
  `nickname` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `content` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '评论内容',
  `reply` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '回复内容',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '商品信息评论表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of discussshangpinxinxi
-- ----------------------------
INSERT INTO `discussshangpinxinxi` VALUES (1, '2026-03-05 15:20:30', 41, 11, 'upload/yonghu_touxiang1.jpg', '数码达人王小明', 'iPhone 15 Pro使用了一周，手感真的很棒，钛金属边框很轻，A17 Pro芯片性能超强，玩原神全高画质毫无压力，电池续航也比上一代提升不少，值得购买！', '感谢您的好评，我们会继续为您提供优质的产品和服务！');
INSERT INTO `discussshangpinxinxi` VALUES (2, '2026-03-05 16:10:15', 42, 12, 'upload/yonghu_touxiang2.jpg', '李丽小姐姐', '华为Mate 60 Pro的卫星通话功能太实用了，上次去山区旅游没信号，全靠这个功能联系家人，拍照效果也超棒，国货之光！', '谢谢您的认可，华为一直致力于科技创新，为用户提供更好的使用体验！');
INSERT INTO `discussshangpinxinxi` VALUES (3, '2026-03-05 17:05:40', 43, 13, 'upload/yonghu_touxiang3.jpg', '科技爱好者张伟', '小米14 Ultra的拍照真的太惊艳了，一英寸大底传感器不是盖的，夜景拍摄堪比专业相机，系统也很流畅，MIUI 15优化得不错！', '感谢您的支持，小米会持续打磨产品，为用户带来更好的体验！');
INSERT INTO `discussshangpinxinxi` VALUES (4, '2026-03-05 18:20:22', 44, 14, 'upload/yonghu_touxiang4.jpg', '刘芳的日常', 'vivo X100 Pro用了半个月，屏幕显示效果超棒，蔡司镜头拍照真的好看，人像模式的虚化效果很自然，电池也很耐用，一天一充完全够用！', '很高兴您喜欢我们的产品，vivo会继续在影像和屏幕方面深耕！');
INSERT INTO `discussshangpinxinxi` VALUES (5, '2026-03-05 19:15:10', 45, 15, 'upload/yonghu_touxiang5.jpg', '陈杰数码', 'OPPO Find X7 Ultra的屏幕素质真的顶，2K分辨率+120Hz刷新率，看视频玩游戏都很爽，骁龙8 Gen3处理器性能也很强，运行各种应用都不卡顿！', '感谢您的评价，OPPO始终坚持技术创新，为用户打造极致体验！');
INSERT INTO `discussshangpinxinxi` VALUES (6, '2026-03-05 20:30:05', 46, 16, 'upload/yonghu_touxiang6.jpg', '杨敏聊数码', '三星Galaxy S24 Ultra的S Pen太好用了，记笔记、画画都很方便，系统也比之前流畅多了，OneUI 6.1优化得不错，续航也有提升！', '谢谢您的肯定，三星会不断优化产品体验！');
INSERT INTO `discussshangpinxinxi` VALUES (7, '2026-03-05 21:05:18', 47, 17, 'upload/yonghu_touxiang7.jpg', '黄强评测', '荣耀Magic6 Pro的信号真的太好了，地下室都能满格，鹰眼相机抓拍很快，电池也特别耐用，重度使用一天还有剩余，性价比超高！', '感谢您的好评，荣耀一直专注于通信技术和续航优化！');
INSERT INTO `discussshangpinxinxi` VALUES (8, '2026-03-05 22:10:45', 48, 18, 'upload/yonghu_touxiang8.jpg', '周静日常', '一加13的手感真的绝了，轻薄又有质感，系统超级流畅，没有广告太舒服了，充电速度也很快，20分钟就能充满，太满意了！', '很高兴您喜欢一加产品，不将就是我们的理念！');

-- ----------------------------
-- Table structure for forum
-- ----------------------------
DROP TABLE IF EXISTS `forum`;
CREATE TABLE `forum`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '帖子标题',
  `content` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '帖子内容',
  `parentid` bigint NULL DEFAULT NULL COMMENT '父节点id',
  `userid` bigint NOT NULL COMMENT '用户id',
  `username` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `avatarurl` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '头像',
  `isdone` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '状态',
  `istop` int NULL DEFAULT 0 COMMENT '是否置顶',
  `toptime` datetime NULL DEFAULT NULL COMMENT '置顶时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 79 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '交流论坛' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of forum
-- ----------------------------
INSERT INTO `forum` VALUES (71, '2026-03-04 14:20:30', '2026年旗舰手机选购指南：iPhone 15 Pro vs 华为Mate 60 Pro', '作为一名数码爱好者，我对比了目前市面上的两款顶级旗舰手机，从性能、拍照、续航、系统等多个维度进行了详细评测。iPhone 15 Pro的A17 Pro芯片性能更强，iOS系统流畅稳定；华为Mate 60 Pro则拥有卫星通话、鸿蒙系统等独家功能，拍照也有自己的特色。本文将为大家详细分析两款手机的优缺点，帮助大家根据自己的需求选择合适的手机。', 0, 1, '王小明', 'upload/forum_avatarurl1.jpg,upload/forum_avatarurl2.jpg,upload/forum_avatarurl3.jpg', '开放', 1, '2026-03-06 10:00:00');
INSERT INTO `forum` VALUES (72, '2026-03-04 15:10:15', '小米14 Ultra深度使用体验：影像旗舰的真实表现', '入手小米14 Ultra已经一个月了，这款被称为小米影像天花板的手机到底表现如何？本文将分享我的真实使用体验，包括拍照效果、日常使用流畅度、电池续航、发热控制等方面，同时也会指出一些不足之处，给准备入手的朋友做个参考。', 0, 2, '李丽', 'upload/forum_avatarurl2.jpg,upload/forum_avatarurl3.jpg,upload/forum_avatarurl4.jpg', '开放', 0, '2026-03-06 17:12:22');
INSERT INTO `forum` VALUES (73, '2026-03-04 16:05:40', '安卓手机如何延长使用寿命？这几个技巧一定要知道', '很多朋友都觉得安卓手机用久了就会卡，其实只要掌握正确的使用方法，安卓手机也能流畅使用好几年。本文将分享我多年使用安卓手机的经验，包括存储管理、后台限制、系统优化、电池保养等方面的技巧，帮助大家延长手机使用寿命。', 0, 3, '张伟', 'upload/forum_avatarurl3.jpg,upload/forum_avatarurl4.jpg,upload/forum_avatarurl5.jpg', '开放', 1, '2026-03-05 09:00:00');
INSERT INTO `forum` VALUES (74, '2026-03-04 17:20:22', 'vivo X100 Pro拍照实测：蔡司镜头到底有多强？', 'vivo X100 Pro搭载了蔡司专业影像系统，号称移动影像新标杆。本文通过实际拍摄样片，对比了不同场景下的拍照效果，包括白天、夜景、人像、微距等，客观评价蔡司镜头的实际表现，为摄影爱好者提供参考。', 0, 4, '刘芳', 'upload/forum_avatarurl4.jpg,upload/forum_avatarurl5.jpg,upload/forum_avatarurl6.jpg', '开放', 0, '2026-03-06 17:12:22');
INSERT INTO `forum` VALUES (75, '2026-03-04 18:15:10', '2026年值得购买的中端手机推荐：性价比之选', '不是每个人都需要旗舰手机，中端手机往往能提供更好的性价比。本文筛选了2026年市面上最值得购买的几款中端手机，价格在2000-3000元之间，涵盖了不同品牌和配置，帮助预算有限的朋友选择合适的手机。', 0, 5, '陈杰', 'upload/forum_avatarurl5.jpg,upload/forum_avatarurl6.jpg,upload/forum_avatarurl7.jpg', '开放', 0, '2026-03-06 17:12:22');
INSERT INTO `forum` VALUES (76, '2026-03-04 19:30:05', '三星Galaxy S24 Ultra使用感受：安卓机皇是否名不虚传？', '三星Galaxy S24 Ultra作为2026年的安卓旗舰，搭载了最新的骁龙8 Gen3处理器和OneUI 6.1系统。本文分享了我使用两周的真实感受，包括系统流畅度、S Pen体验、拍照效果、电池续航等方面，客观评价这款安卓机皇的表现。', 0, 6, '杨敏', 'upload/forum_avatarurl6.jpg,upload/forum_avatarurl7.jpg,upload/forum_avatarurl8.jpg', '开放', 0, '2026-03-06 17:12:22');
INSERT INTO `forum` VALUES (77, '2026-03-04 20:05:18', '手机电池保养全攻略：这样充电能用三年不衰减', '手机电池是消耗品，正确的充电方式和使用习惯能有效延长电池寿命。本文详细介绍了手机电池的工作原理，以及正确的充电方法、使用习惯、保养技巧等，帮助大家保护手机电池，避免过早衰减。', 0, 7, '黄强', 'upload/forum_avatarurl7.jpg,upload/forum_avatarurl8.jpg,upload/forum_avatarurl9.jpg', '开放', 1, '2026-03-06 11:00:00');
INSERT INTO `forum` VALUES (78, '2026-03-04 21:10:45', '一加13深度评测：无广告系统真的好用吗？', '一加13主打纯净系统体验，承诺系统级无广告。本文详细评测了这款手机的系统体验、性能表现、拍照效果、续航能力等方面，重点分析了无广告系统的实际使用感受，给大家一个全面的参考。', 0, 8, '周静', 'upload/forum_avatarurl8.jpg,upload/forum_avatarurl9.jpg,upload/forum_avatarurl10.jpg', '开放', 0, '2026-03-06 17:12:23');

-- ----------------------------
-- Table structure for gonggaoxinxi
-- ----------------------------
DROP TABLE IF EXISTS `gonggaoxinxi`;
CREATE TABLE `gonggaoxinxi`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `biaoti` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '标题',
  `jianjie` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '简介',
  `fabushijian` date NULL DEFAULT NULL COMMENT '发布时间',
  `fengmian` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '封面',
  `neirong` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '内容',
  `clicknum` int NULL DEFAULT 0 COMMENT '点击次数',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 59 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '公告信息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gonggaoxinxi
-- ----------------------------
INSERT INTO `gonggaoxinxi` VALUES (51, '2026-03-01 09:00:00', '2026年3月促销活动：全场手机满减优惠最高达1000元', '为回馈广大新老客户，本店特推出3月促销活动，全场智能手机满2000减200，满4000减500，满6000减800，满8000减1000，活动时间2026年3月1日至3月15日。', '2026-03-01', 'upload/gonggaoxinxi_fengmian1.jpg,upload/gonggaoxinxi_fengmian2.jpg,upload/gonggaoxinxi_fengmian3.jpg', '尊敬的客户：\n您好！为感谢您一直以来对我们电子产品智能导购商城的支持与厚爱，我们特推出2026年3月大型促销活动，具体活动内容如下：\n1. 活动时间：2026年3月1日 00:00 - 2026年3月15日 23:59\n2. 活动范围：商城所有智能手机产品\n3. 优惠政策：\n   - 满2000元减200元\n   - 满4000元减500元\n   - 满6000元减800元\n   - 满8000元减1000元\n4. 参与方式：活动期间在商城下单自动享受优惠，无需领取优惠券\n5. 注意事项：\n   - 本次活动不与其他优惠叠加使用\n   - 特价商品不参与本次活动\n   - 活动最终解释权归本商城所有\n\n感谢您的支持，祝您购物愉快！\n电子产品智能导购商城\n2026年3月1日', 5892);
INSERT INTO `gonggaoxinxi` VALUES (52, '2026-03-02 10:30:00', '关于商城售后服务升级的公告', '为提升客户体验，我商城将于2026年3月5日起升级售后服务体系，新增7天无理由退换货、两年质保、免费上门取件等服务。', '2026-03-02', 'upload/gonggaoxinxi_fengmian2.jpg,upload/gonggaoxinxi_fengmian3.jpg,upload/gonggaoxinxi_fengmian4.jpg', '尊敬的客户：\n您好！为进一步提升客户购物体验，优化售后服务质量，我商城决定对售后服务体系进行全面升级，具体调整如下：\n1. 升级时间：2026年3月5日起正式实施\n2. 服务升级内容：\n   - 延长退换货期限：由原有的7天无理由退货升级为7天无理由退换货\n   - 延长质保期限：所有手机产品质保期由1年延长至2年\n   - 新增上门取件服务：全国范围内支持免费上门取件退换货\n   - 优化售后响应速度：售后咨询10分钟内响应，售后问题24小时内解决\n3. 适用范围：2026年3月5日及以后购买的所有商品\n\n我们将一如既往地为您提供优质的产品和服务，如有任何疑问，欢迎联系客服咨询。\n电子产品智能导购商城\n2026年3月2日', 4568);
INSERT INTO `gonggaoxinxi` VALUES (53, '2026-03-03 14:00:00', '新品上市：三星Galaxy S24 Ultra现货发售', '三星最新旗舰手机Galaxy S24 Ultra已正式登陆本商城，现货发售，购买即送原装充电器和蓝牙耳机。', '2026-03-03', 'upload/gonggaoxinxi_fengmian3.jpg,upload/gonggaoxinxi_fengmian4.jpg,upload/gonggaoxinxi_fengmian5.jpg', '尊敬的客户：\n好消息！三星2026年最新旗舰手机Galaxy S24 Ultra已正式登陆我商城，现已开放现货购买，具体信息如下：\n1. 上市时间：2026年3月3日\n2. 销售价格：\n   - 12GB+256GB版本：7999元\n   - 12GB+512GB版本：8799元\n   - 16GB+1TB版本：9999元\n3. 购机福利：\n   - 购买即送三星原装45W充电器（价值299元）\n   - 赠送三星Galaxy Buds2 Pro蓝牙耳机（价值999元）\n   - 享受优先发货服务，下单后24小时内发货\n4. 产品亮点：\n   - 搭载骁龙8 Gen3处理器\n   - 6.8英寸动态AMOLED 2X屏幕\n   - 支持S Pen手写笔\n   - 5000万像素四摄像头系统\n   - 5000mAh电池，支持45W快充\n\n欢迎广大客户选购！\n电子产品智能导购商城\n2026年3月3日', 7854);
INSERT INTO `gonggaoxinxi` VALUES (54, '2026-03-04 09:15:00', '商城物流配送服务升级：全国大部分地区次日达', '为提升配送效率，我商城已与顺丰速运达成战略合作，即日起全国大部分地区实现次日达服务，偏远地区3日内送达。', '2026-03-04', 'upload/gonggaoxinxi_fengmian4.jpg,upload/gonggaoxinxi_fengmian5.jpg,upload/gonggaoxinxi_fengmian6.jpg', '尊敬的客户：\n您好！为提升物流配送效率，改善客户购物体验，我商城已与顺丰速运达成深度战略合作，对物流配送服务进行全面升级，具体如下：\n1. 升级时间：2026年3月4日起正式实施\n2. 配送服务调整：\n   - 全国省会城市、直辖市、经济特区：次日达（当日18:00前下单，次日送达）\n   - 地级市：隔日达（下单后2日内送达）\n   - 县级及以下地区：3日内送达\n   - 偏远地区（西藏、新疆、青海等）：5日内送达\n3. 配送费用：\n   - 订单金额满999元免运费\n   - 订单金额不足999元，运费15元\n4. 物流查询：可在订单详情页实时查询物流状态\n\n如有任何物流相关问题，可联系在线客服咨询。\n电子产品智能导购商城\n2026年3月4日', 3258);
INSERT INTO `gonggaoxinxi` VALUES (55, '2026-03-05 11:20:00', '会员积分体系调整公告：积分可直接抵扣现金', '为回馈会员客户，我商城将于2026年3月10日起调整会员积分体系，积分可直接抵扣现金，100积分抵扣1元，无使用门槛。', '2026-03-05', 'upload/gonggaoxinxi_fengmian5.jpg,upload/gonggaoxinxi_fengmian6.jpg,upload/gonggaoxinxi_fengmian7.jpg', '尊敬的会员客户：\n您好！为进一步回馈广大会员客户的支持，我商城决定调整会员积分体系，具体调整内容如下：\n1. 调整时间：2026年3月10日起正式实施\n2. 积分规则调整：\n   - 积分获取：消费1元累计1积分，评价商品额外获得50积分/次\n   - 积分使用：100积分可抵扣1元现金，无使用门槛\n   - 积分有效期：由原有的1年延长至2年\n   - 新增积分兑换：可兑换优惠券、配件、服务等\n3. 老会员福利：\n   - 2026年3月10日前注册的会员，原有积分自动翻倍\n   - 钻石会员额外赠送1000积分\n\n感谢您的支持，我们将持续优化会员服务！\n电子产品智能导购商城\n2026年3月5日', 6987);
INSERT INTO `gonggaoxinxi` VALUES (56, '2026-03-05 15:30:00', '关于开展以旧换新活动的通知：最高可抵2000元', '我商城将于2026年3月8日至3月20日开展手机以旧换新活动，旧手机最高可抵扣2000元，不限品牌和型号。', '2026-03-05', 'upload/gonggaoxinxi_fengmian6.jpg,upload/gonggaoxinxi_fengmian7.jpg,upload/gonggaoxinxi_fengmian8.jpg', '尊敬的客户：\n您好！为响应国家绿色环保号召，同时为广大客户提供更多实惠，我商城决定开展手机以旧换新活动，具体如下：\n1. 活动时间：2026年3月8日 - 2026年3月20日\n2. 参与方式：\n   - 线上评估：在商城APP提交旧手机信息，系统自动评估价格\n   - 线下检测：到店进行旧手机检测，确认最终抵扣金额\n   - 换新购买：抵扣后补足差价即可购买新机\n3. 抵扣标准：\n   - 旗舰级旧手机（使用1年内）：最高抵扣2000元\n   - 中端旧手机（使用2年内）：最高抵扣1000元\n   - 入门级旧手机（使用3年内）：最高抵扣500元\n4. 注意事项：\n   - 不限品牌和型号，所有智能手机均可参与\n   - 旧手机需能正常开机使用，无严重损坏\n\n欢迎广大客户参与！\n电子产品智能导购商城\n2026年3月5日', 8745);
INSERT INTO `gonggaoxinxi` VALUES (57, '2026-03-06 09:00:00', '商城APP新版本上线：新增智能导购和个性化推荐功能', '我商城APP已于2026年3月6日完成版本更新，新增智能导购、个性化推荐、AR试机等功能，提升购物体验。', '2026-03-06', 'upload/gonggaoxinxi_fengmian7.jpg,upload/gonggaoxinxi_fengmian8.jpg,upload/gonggaoxinxi_fengmian9.jpg', '尊敬的客户：\n您好！为提升购物体验，我商城APP已于2026年3月6日完成V3.0版本更新，新增多项实用功能，具体如下：\n1. 更新时间：2026年3月6日 00:00 - 06:00\n2. 新增功能：\n   - 智能导购：根据用户需求和使用习惯推荐最合适的产品\n   - 个性化推荐：基于大数据分析，精准推荐用户可能感兴趣的商品\n   - AR试机：通过AR技术预览手机外观和使用效果\n   - 价格保护：下单后7天内商品降价可自动退还差价\n   - 一键对比：支持多款手机参数对比，方便选购\n3. 优化内容：\n   - 优化页面加载速度，提升APP流畅度\n   - 简化下单流程，减少操作步骤\n   - 优化搜索功能，提高搜索准确率\n\n建议您及时更新APP至最新版本，体验更多新功能！\n电子产品智能导购商城\n2026年3月6日', 9876);
INSERT INTO `gonggaoxinxi` VALUES (58, '2026-03-06 14:00:00', '清明节假期商城运营安排：正常营业，物流正常配送', '2026年清明节假期（4月4日-4月6日）期间，我商城正常营业，物流配送服务不受影响，客服工作时间调整为9:00-18:00。', '2026-03-06', 'upload/gonggaoxinxi_fengmian8.jpg,upload/gonggaoxinxi_fengmian9.jpg,upload/gonggaoxinxi_fengmian10.jpg', '尊敬的客户：\n您好！2026年清明节假期即将来临，现将商城运营安排通知如下：\n1. 营业时间：2026年4月4日-4月6日正常营业，不打烊\n2. 客服工作时间：\n   - 4月4日-4月6日：9:00-18:00（平日为9:00-22:00）\n   - 4月7日起恢复正常工作时间\n3. 物流配送：假期期间物流配送服务正常，不受影响\n4. 售后维修：\n   - 4月4日-4月5日：暂停上门维修服务\n   - 4月6日起恢复正常售后维修服务\n\n如有任何问题，可在客服工作时间内联系我们，祝您假期愉快！\n电子产品智能导购商城\n2026年3月6日', 2158);

-- ----------------------------
-- Table structure for orders
-- ----------------------------
DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `orderid` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '订单编号',
  `tablename` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT 'shangpinxinxi' COMMENT '商品表名',
  `userid` bigint NOT NULL COMMENT '用户id',
  `goodid` bigint NOT NULL COMMENT '商品id',
  `goodname` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品名称',
  `picture` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '商品图片',
  `buynumber` int NOT NULL COMMENT '购买数量',
  `price` double NOT NULL DEFAULT 0 COMMENT '价格',
  `total` double NOT NULL DEFAULT 0 COMMENT '总价格',
  `type` int NULL DEFAULT 1 COMMENT '支付类型',
  `status` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '状态',
  `address` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '地址',
  `tel` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '电话',
  `consignee` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '收货人',
  `logistics` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '物流',
  `remark` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  `shangjiazhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商户名称',
  `sfsh` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '是否审核',
  `shhf` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '审核回复',
  `role` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户角色',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `orderid`(`orderid` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '订单' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of orders
-- ----------------------------
INSERT INTO `orders` VALUES (1, '2026-03-05 10:25:30', 'DD20260305102530001', 'shangpinxinxi', 11, 41, 'Apple iPhone 15 Pro 256G 原色钛金属', 'upload/shangpinxinxi_fengmian1.jpg,upload/shangpinxinxi_fengmian2.jpg,upload/shangpinxinxi_fengmian3.jpg', 1, 8999, 8999, 1, '已完成', '北京市朝阳区建国路88号SOHO现代城1号楼1501室', '13823888881', '王小明', '顺丰速运 SF1234567890123：2026-03-05 11:00 已发货 → 2026-03-06 08:30 已派送 → 2026-03-06 10:20 已签收', '请尽量在工作日白天配送', '商家账号1', '已审核', '订单已审核通过，正常发货', '普通用户');
INSERT INTO `orders` VALUES (2, '2026-03-05 11:26:15', 'DD20260305112615002', 'shangpinxinxi', 12, 42, '华为Mate 60 Pro 12GB+512GB 雅川青', 'upload/shangpinxinxi_fengmian2.jpg,upload/shangpinxinxi_fengmian3.jpg,upload/shangpinxinxi_fengmian4.jpg', 1, 6999, 6999, 2, '已完成', '上海市浦东新区张江高科技园区博云路2号浦软大厦5层', '13823888882', '李丽', '顺丰速运 SF1234567890124：2026-03-05 12:00 已发货 → 2026-03-06 09:15 已派送 → 2026-03-06 11:10 已签收', '无特殊要求', '商家账号2', '已审核', '订单已审核通过，正常发货', '普通用户');
INSERT INTO `orders` VALUES (3, '2026-03-05 14:27:40', 'DD20260305142740003', 'shangpinxinxi', 13, 43, '小米14 Ultra 16GB+1TB 黑色', 'upload/shangpinxinxi_fengmian3.jpg,upload/shangpinxinxi_fengmian4.jpg,upload/shangpinxinxi_fengmian5.jpg', 1, 5999, 5999, 1, '待收货', '广东省深圳市南山区科技园南区科苑路11号腾讯大厦18层', '13823888883', '张伟', '顺丰速运 SF1234567890125：2026-03-05 15:00 已发货 → 2026-03-06 10:00 运输中 → 预计2026-03-07 12:00送达', '周末配送即可', '商家账号3', '已审核', '订单已审核通过，正常发货', '普通用户');
INSERT INTO `orders` VALUES (4, '2026-03-05 16:28:22', 'DD20260305162822004', 'shangpinxinxi', 14, 44, 'vivo X100 Pro 12GB+256GB 辰夜黑', 'upload/shangpinxinxi_fengmian4.jpg,upload/shangpinxinxi_fengmian5.jpg,upload/shangpinxinxi_fengmian6.jpg', 2, 4999, 9998, 3, '已发货', '浙江省杭州市西湖区文三路90号东部软件园科技大厦12层', '13823888884', '刘芳', '顺丰速运 SF1234567890126：2026-03-05 17:00 已发货 → 2026-03-06 11:00 运输中 → 预计2026-03-07 10:00送达', '请包装好，避免损坏', '商家账号4', '已审核', '订单已审核通过，正常发货', 'VIP用户');
INSERT INTO `orders` VALUES (5, '2026-03-06 09:29:10', 'DD20260306092910005', 'shangpinxinxi', 15, 45, 'OPPO Find X7 Ultra 16GB+512GB 大漠银月', 'upload/shangpinxinxi_fengmian5.jpg,upload/shangpinxinxi_fengmian6.jpg,upload/shangpinxinxi_fengmian7.jpg', 1, 5999, 5999, 1, '待发货', '广东省广州市天河区天河路385号太古汇写字楼30层', '13823888885', '陈杰', '暂无物流信息', '尽快发货', '商家账号5', '已审核', '订单已审核通过，将尽快安排发货', '普通用户');
INSERT INTO `orders` VALUES (6, '2026-03-06 10:30:05', 'DD20260306103005006', 'shangpinxinxi', 16, 46, '三星Galaxy S24 Ultra 12GB+256GB 钛灰', 'upload/shangpinxinxi_fengmian6.jpg,upload/shangpinxinxi_fengmian7.jpg,upload/shangpinxinxi_fengmian8.jpg', 1, 7999, 7999, 2, '待付款', '四川省成都市武侯区世纪城路198号环球中心E2栋25层', '13823888886', '杨敏', '暂无物流信息', '需要发票，抬头为个人', '商家账号6', '待审核', '正在审核订单信息', 'VIP用户');
INSERT INTO `orders` VALUES (7, '2026-03-06 11:31:18', 'DD20260306113118007', 'shangpinxinxi', 17, 47, '荣耀Magic6 Pro 16GB+512GB 绒黑色', 'upload/shangpinxinxi_fengmian7.jpg,upload/shangpinxinxi_fengmian8.jpg,upload/shangpinxinxi_fengmian9.jpg', 1, 4999, 4999, 1, '已取消', '江苏省南京市秦淮区中山南路49号商茂世纪广场28层', '13823888887', '黄强', '暂无物流信息', '无', '商家账号7', '已审核', '用户主动取消订单', '普通用户');
INSERT INTO `orders` VALUES (8, '2026-03-06 12:32:45', 'DD20260306123245008', 'shangpinxinxi', 18, 48, '一加13 16GB+512GB 黑曜', 'upload/shangpinxinxi_fengmian8.jpg,upload/shangpinxinxi_fengmian9.jpg,upload/shangpinxinxi_fengmian10.jpg', 2, 3999, 7998, 3, '待发货', '湖北省武汉市洪山区光谷大道77号金融港B7栋8层', '13823888888', '周静', '暂无物流信息', '开发票，抬头为公司', '商家账号8', '待审核', '正在审核订单信息', 'VIP用户');

-- ----------------------------
-- Table structure for shangjia
-- ----------------------------
DROP TABLE IF EXISTS `shangjia`;
CREATE TABLE `shangjia`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shangjiazhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '商家账号',
  `mima` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `dianpuming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '店铺名',
  `dianpudizhi` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '店铺地址',
  `fuzeren` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '负责人',
  `lianxidianhua` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '联系电话',
  `youxiang` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  `touxiang` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '封面',
  `yingyezhizhao` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '营业执照',
  `jf` double NULL DEFAULT 0 COMMENT '积分',
  `money` double NULL DEFAULT 0 COMMENT '余额',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `shangjiazhanghao`(`shangjiazhanghao` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 29 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '商家' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of shangjia
-- ----------------------------
INSERT INTO `shangjia` VALUES (21, '2026-01-10 09:12:22', '商家账号1', '123456', '苹果官方授权专营店', '北京市朝阳区建国门外大街1号国贸商城B1层101号', '刘强东', '13823888881', '773890001@qq.com', 'upload/shangjia_touxiang1.jpg', 'upload/yingyezhizhao1.jpg', 58920, 289568.75);
INSERT INTO `shangjia` VALUES (22, '2026-01-12 09:12:22', '商家账号2', '123456', '华为授权体验店', '上海市南京东路829号世茂国际广场1层108号', '余承东', '13823888882', '773890002@qq.com', 'upload/shangjia_touxiang2.jpg', 'upload/yingyezhizhao2.jpg', 65480, 325689.9);
INSERT INTO `shangjia` VALUES (23, '2026-01-15 09:12:22', '商家账号3', '123456', '小米之家旗舰店', '广东省深圳市南山区深南大道9668号万象天地1层13号', '雷军', '13823888883', '773890003@qq.com', 'upload/shangjia_touxiang3.jpg', 'upload/yingyezhizhao3.jpg', 47890, 215689.5);
INSERT INTO `shangjia` VALUES (24, '2026-01-18 09:12:22', '商家账号4', '123456', 'vivo官方旗舰店', '浙江省杭州市拱墅区延安路353号杭州嘉里中心1层110号', '沈炜', '13823888884', '773890004@qq.com', 'upload/shangjia_touxiang4.jpg', 'upload/yingyezhizhao4.jpg', 38950, 189654.8);
INSERT INTO `shangjia` VALUES (25, '2026-01-20 09:12:22', '商家账号5', '123456', 'OPPO体验中心', '广东省广州市天河区天河路228号正佳广场4层4A01号', '陈明永', '13823888885', '773890005@qq.com', 'upload/shangjia_touxiang5.jpg', 'upload/yingyezhizhao5.jpg', 42580, 198765.3);
INSERT INTO `shangjia` VALUES (26, '2026-01-22 09:12:22', '商家账号6', '123456', '三星授权专卖店', '四川省成都市锦江区红星路三段1号IFS国际金融中心5层501号', '卢泰文', '13823888886', '773890006@qq.com', 'upload/shangjia_touxiang6.jpg', 'upload/yingyezhizhao6.jpg', 29870, 156897.2);
INSERT INTO `shangjia` VALUES (27, '2026-01-25 09:12:22', '商家账号7', '123456', '荣耀官方体验店', '江苏省南京市玄武区中山路18号德基广场2期6层608号', '赵明', '13823888887', '773890007@qq.com', 'upload/shangjia_touxiang7.jpg', 'upload/yingyezhizhao7.jpg', 36580, 178954.6);
INSERT INTO `shangjia` VALUES (28, '2026-01-28 09:12:22', '商家账号8', '123456', '一加手机专卖店', '湖北省武汉市江汉区解放大道688号武商MALL·国广B座8层810号', '刘作虎', '13823888888', '773890008@qq.com', 'upload/shangjia_touxiang8.jpg', 'upload/yingyezhizhao8.jpg', 28960, 145896.7);

-- ----------------------------
-- Table structure for shangpinfenlei
-- ----------------------------
DROP TABLE IF EXISTS `shangpinfenlei`;
CREATE TABLE `shangpinfenlei`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shangpinfenlei` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品分类',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `shangpinfenlei`(`shangpinfenlei` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 39 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '商品分类' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of shangpinfenlei
-- ----------------------------
INSERT INTO `shangpinfenlei` VALUES (31, '2026-02-01 09:12:22', '旗舰智能手机');
INSERT INTO `shangpinfenlei` VALUES (32, '2026-02-02 09:12:22', '中端智能手机');
INSERT INTO `shangpinfenlei` VALUES (33, '2026-02-03 09:12:22', '入门级智能手机');
INSERT INTO `shangpinfenlei` VALUES (34, '2026-02-04 09:12:22', '折叠屏手机');
INSERT INTO `shangpinfenlei` VALUES (35, '2026-02-05 09:12:22', '游戏手机');
INSERT INTO `shangpinfenlei` VALUES (36, '2026-02-06 09:12:22', '拍照手机');
INSERT INTO `shangpinfenlei` VALUES (37, '2026-02-07 09:12:22', '长续航手机');
INSERT INTO `shangpinfenlei` VALUES (38, '2026-02-08 09:12:22', '商务手机');

-- ----------------------------
-- Table structure for shangpinxinxi
-- ----------------------------
DROP TABLE IF EXISTS `shangpinxinxi`;
CREATE TABLE `shangpinxinxi`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shangpinmingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '商品名称',
  `dianpuming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '店铺名',
  `shangpinfenlei` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '商品分类',
  `pinpai` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '品牌',
  `guige` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '规格',
  `shangjiariqi` date NULL DEFAULT NULL COMMENT '上架日期',
  `shangpinjieshao` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '商品介绍',
  `shangjiazhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商家账号',
  `fengmian` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '封面',
  `onelimittimes` int NULL DEFAULT NULL COMMENT '单限',
  `alllimittimes` int NULL DEFAULT NULL COMMENT '库存',
  `thumbsupnum` int NULL DEFAULT 0 COMMENT '赞',
  `crazilynum` int NULL DEFAULT 0 COMMENT '踩',
  `clicktime` datetime NULL DEFAULT NULL COMMENT '最近点击时间',
  `clicknum` int NULL DEFAULT 0 COMMENT '点击次数',
  `discussnum` int NULL DEFAULT 0 COMMENT '评论数',
  `jf` int NULL DEFAULT -1 COMMENT '积分',
  `price` double NOT NULL COMMENT '价格',
  `storeupnum` int NULL DEFAULT 0 COMMENT '收藏数',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 49 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '商品信息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of shangpinxinxi
-- ----------------------------
INSERT INTO `shangpinxinxi` VALUES (41, '2026-02-10 09:12:22', 'Apple iPhone 15 Pro 256G 原色钛金属', '苹果官方授权专营店', '旗舰智能手机', 'Apple/苹果', '256GB 原色钛金属', '2026-02-10', '【产品亮点】\n1. 搭载A17 Pro芯片，4纳米工艺，性能提升20%，能效提升25%\n2. 6.1英寸Super Retina XDR显示屏，120Hz ProMotion自适应刷新率\n3. 4800万像素主摄+1200万像素超广角+1200万像素长焦，支持4K 60帧视频拍摄\n4. 钛金属边框设计，重量仅187克，更轻更坚固\n5. 支持USB-C接口，传输速度提升至10Gbps\n6. 搭载iOS 18系统，流畅稳定，安全可靠\n7. 电池容量3300mAh，支持20W有线快充和15W MagSafe无线充电\n8. 支持IP68级防尘防水，支持紧急SOS卫星通信\n\n【包装清单】\n主机×1、USB-C数据线×1、说明书×1、取卡针×1', '商家账号1', 'upload/xiaomi.png,upload/xiaomi.png,upload/xiaomi.png', 2, 128, 8956, 128, '2026-03-06 15:20:22', 15896, 589, 8999, 8999, 8956);
INSERT INTO `shangpinxinxi` VALUES (42, '2026-02-12 09:12:22', '华为Mate 60 Pro 12GB+512GB 雅川青', '华为授权体验店', '旗舰智能手机', '华为/HUAWEI', '12GB+512GB 雅川青', '2026-02-12', '【产品亮点】\n1. 搭载麒麟9010芯片，支持5G全网通\n2. 6.8英寸OLED四曲屏，分辨率2800×1260，支持120Hz自适应刷新率\n3. 5000万像素超光变主摄+4000万像素超广角+4800万像素长焦，支持3.5倍光学变焦\n4. 首创卫星通话功能，无地面网络也能打电话\n5. 搭载鸿蒙OS 4.2系统，流畅安全，支持多设备协同\n6. 5000mAh大容量电池，支持88W有线快充和50W无线快充\n7. 玄武钢化玻璃，抗摔能力提升10倍\n8. 支持IP68级防尘防水，昆仑玻璃面板\n\n【包装清单】\n主机×1、充电器×1、数据线×1、耳机×1、保护壳×1、说明书×1', '商家账号2', 'upload/xiaomi.png,upload/xiaomi.png,upload/xiaomi.png', 2, 156, 7895, 98, '2026-03-06 15:25:22', 14589, 785, 6999, 6999, 7895);
INSERT INTO `shangpinxinxi` VALUES (43, '2026-02-15 09:12:22', '小米14 Ultra 16GB+1TB 黑色', '小米之家旗舰店', '旗舰智能手机', '小米/Xiaomi', '16GB+1TB 黑色', '2026-02-15', '【产品亮点】\n1. 搭载骁龙8 Gen3处理器，LPDDR5X内存+UFS 4.0闪存\n2. 6.73英寸2K OLED屏幕，120Hz刷新率，3840Hz高频PWM调光\n3. 5000万像素一英寸大底主摄+5000万像素超广角+5000万像素潜望式长焦\n4. 徕卡光学镜头，支持8K视频拍摄，影像表现出色\n5. 搭载MIUI 15系统，流畅度和功能性兼备\n6. 5300mAh大电池，支持90W有线快充和50W无线快充\n7. 四曲面陶瓷机身，手感舒适，质感出众\n8. 支持IP68级防尘防水，立体声双扬声器\n\n【包装清单】\n主机×1、充电器×1、数据线×1、保护壳×1、贴膜×1、说明书×1', '商家账号3', 'upload/xiaomi.png,upload/xiaomi.png,upload/xiaomi.png', 2, 189, 6589, 78, '2026-03-06 15:30:22', 12895, 458, 5999, 5999, 6589);
INSERT INTO `shangpinxinxi` VALUES (44, '2026-02-18 09:12:22', 'vivo X100 Pro 12GB+256GB 辰夜黑', 'vivo官方旗舰店', '拍照手机', 'vivo', '12GB+256GB 辰夜黑', '2026-02-18', '【产品亮点】\n1. 搭载天玑9300旗舰芯片，性能强劲，功耗控制优秀\n2. 6.78英寸2K AMOLED曲面屏，120Hz刷新率，1440Hz高频PWM调光\n3. 5000万像素一英寸主摄+5000万像素超广角+5000万像素潜望式长焦\n4. 蔡司专业影像系统，蔡司镀膜镜头，影像表现卓越\n5. 搭载OriginOS 4系统，流畅易用，功能丰富\n6. 5400mAh大电池，支持100W有线快充和50W无线快充\n7. 超声波3D广域指纹，解锁速度快，识别率高\n8. 支持IP68级防尘防水，双扬声器，NFC，红外遥控\n\n【包装清单】\n主机×1、充电器×1、数据线×1、耳机×1、保护壳×1、贴膜×1、说明书×1', '商家账号4', 'upload/xiaomi.png,upload/xiaomi.png,upload/xiaomi.png', 3, 145, 5879, 67, '2026-03-06 15:35:22', 11456, 356, 4999, 4999, 5879);
INSERT INTO `shangpinxinxi` VALUES (45, '2026-02-20 09:12:22', 'OPPO Find X7 Ultra 16GB+512GB 大漠银月', 'OPPO体验中心', '旗舰智能手机', 'OPPO', '16GB+512GB 大漠银月', '2026-02-20', '【产品亮点】\n1. 搭载骁龙8 Gen3处理器，性能释放充分\n2. 6.82英寸2K OLED屏幕，4500nit峰值亮度，支持120Hz刷新率\n3. 5000万像素索尼LYT900主摄+5000万像素超广角+5000万像素长焦\n4. 哈苏影像联合调校，人像拍摄效果出众\n5. 搭载ColorOS 14系统，流畅稳定，功能丰富\n6. 5000mAh电池，支持100W有线快充和50W无线快充\n7. 超薄光学指纹，解锁体验优秀\n8. 支持IP68级防尘防水，双扬声器，X轴线性马达\n\n【包装清单】\n主机×1、充电器×1、数据线×1、保护壳×1、说明书×1', '商家账号5', 'upload/xiaomi.png,upload/xiaomi.png,upload/xiaomi.png', 2, 112, 4987, 56, '2026-03-06 15:40:22', 9874, 298, 5999, 5999, 4987);
INSERT INTO `shangpinxinxi` VALUES (46, '2026-02-23 09:12:22', '三星Galaxy S24 Ultra 12GB+256GB 钛灰', '三星授权专卖店', '旗舰智能手机', '三星/Samsung', '12GB+256GB 钛灰', '2026-02-23', '【产品亮点】\n1. 搭载骁龙8 Gen3 for Galaxy定制版处理器\n2. 6.8英寸Dynamic AMOLED 2X屏幕，2K分辨率，120Hz自适应刷新率\n3. 2亿像素主摄+1200万像素超广角+5000万像素长焦+5000万像素潜望式长焦\n4. 支持S Pen手写笔，延迟低至0.7ms，支持隔空操作\n5. 搭载OneUI 6.1系统，流畅度大幅提升\n6. 5000mAh电池，支持45W有线快充和15W无线快充\n7. 钛金属边框，更轻更坚固\n8. 支持IP68级防尘防水，超声波指纹\n\n【包装清单】\n主机×1、S Pen手写笔×1、数据线×1、说明书×1', '商家账号6', 'upload/xiaomi.png,upload/xiaomi.png,upload/xiaomi.png', 2, 98, 4321, 43, '2026-03-06 15:45:22', 8765, 245, 7999, 7999, 4321);
INSERT INTO `shangpinxinxi` VALUES (47, '2026-02-25 09:12:22', '荣耀Magic6 Pro 16GB+512GB 绒黑色', '荣耀官方体验店', '旗舰智能手机', '荣耀/Honor', '16GB+512GB 绒黑色', '2026-02-25', '【产品亮点】\n1. 搭载骁龙8 Gen3处理器，性能强劲\n2. 6.8英寸OLED四曲屏，2800×1260分辨率，支持120Hz刷新率\n3. 5000万像素超动态可变鹰眼主摄+5000万像素超广角+1.8亿像素潜望式长焦\n4. 荣耀鸿燕通信，支持卫星通信功能\n5. 搭载MagicOS 8.0系统，流畅稳定\n6. 5600mAh第二代青海湖电池，支持80W有线快充和66W无线快充\n7. 巨犀玻璃，抗摔能力提升10倍\n8. 支持IP68级防尘防水，3D人脸识别\n\n【包装清单】\n主机×1、充电器×1、数据线×1、保护壳×1、说明书×1', '商家账号7', 'upload/xiaomi.png,upload/xiaomi.png,upload/xiaomi.png', 2, 135, 3896, 34, '2026-03-06 15:50:22', 7654, 187, 4999, 4999, 3896);
INSERT INTO `shangpinxinxi` VALUES (48, '2026-02-28 09:12:22', '一加13 16GB+512GB 黑曜', '一加手机专卖店', '旗舰智能手机', '一加/OnePlus', '16GB+512GB 黑曜', '2026-02-28', '【产品亮点】\n1. 搭载骁龙8 Gen3处理器，性能释放激进\n2. 6.82英寸2K OLED屏幕，120Hz刷新率，4500nit峰值亮度\n3. 5000万像素主摄+5000万像素超广角+5000万像素长焦\n4. 哈苏影像系统，色彩表现优秀\n5. 搭载ColorOS 14系统，无广告纯净体验\n6. 5400mAh电池，支持100W有线快充和50W无线快充\n7. 超薄光学指纹，位置合理，解锁舒适\n8. 支持IP68级防尘防水，0916 Turbo X轴线性马达\n\n【包装清单】\n主机×1、充电器×1、数据线×1、保护壳×1、贴膜×1、说明书×1', '商家账号8', 'upload/xiaomi.png,upload/xiaomi.png,upload/xiaomi.png', 3, 168, 3456, 29, '2026-03-06 15:55:22', 6543, 156, 3999, 3999, 3456);

-- ----------------------------
-- Table structure for storeup
-- ----------------------------
DROP TABLE IF EXISTS `storeup`;
CREATE TABLE `storeup`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint NOT NULL COMMENT '用户id',
  `refid` bigint NULL DEFAULT NULL COMMENT '商品id',
  `tablename` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '表名',
  `name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '名称',
  `picture` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '图片',
  `type` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '1' COMMENT '类型',
  `inteltype` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '收藏表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of storeup
-- ----------------------------
INSERT INTO `storeup` VALUES (1, '2026-03-05 10:30:22', 11, 41, 'shangpinxinxi', 'Apple iPhone 15 Pro 256G 原色钛金属', 'upload/shangpinxinxi_fengmian1.jpg', '1', '智能推荐', '近期想换手机，关注中');
INSERT INTO `storeup` VALUES (2, '2026-03-05 11:25:36', 12, 42, 'shangpinxinxi', '华为Mate 60 Pro 12GB+512GB 雅川青', 'upload/shangpinxinxi_fengmian2.jpg', '1', '手动收藏', '支持国货，准备入手');
INSERT INTO `storeup` VALUES (3, '2026-03-05 14:30:45', 13, 43, 'shangpinxinxi', '小米14 Ultra 16GB+1TB 黑色', 'upload/shangpinxinxi_fengmian3.jpg', '1', '智能推荐', '小米忠实粉丝');
INSERT INTO `storeup` VALUES (4, '2026-03-05 15:20:18', 14, 44, 'shangpinxinxi', 'vivo X100 Pro 12GB+256GB 辰夜黑', 'upload/shangpinxinxi_fengmian4.jpg', '1', '手动收藏', '拍照效果不错');
INSERT INTO `storeup` VALUES (5, '2026-03-05 16:15:29', 15, 45, 'shangpinxinxi', 'OPPO Find X7 Ultra 16GB+512GB 大漠银月', 'upload/shangpinxinxi_fengmian5.jpg', '1', '智能推荐', '外观很漂亮');
INSERT INTO `storeup` VALUES (6, '2026-03-05 17:30:38', 16, 46, 'shangpinxinxi', '三星Galaxy S24 Ultra 12GB+256GB 钛灰', 'upload/shangpinxinxi_fengmian6.jpg', '1', '手动收藏', 'S Pen很实用');
INSERT INTO `storeup` VALUES (7, '2026-03-05 18:25:42', 17, 47, 'shangpinxinxi', '荣耀Magic6 Pro 16GB+512GB 绒黑色', 'upload/shangpinxinxi_fengmian7.jpg', '1', '智能推荐', '续航很重要');
INSERT INTO `storeup` VALUES (8, '2026-03-05 19:30:55', 18, 48, 'shangpinxinxi', '一加13 16GB+512GB 黑曜', 'upload/shangpinxinxi_fengmian8.jpg', '1', '手动收藏', '无广告系统好评');
INSERT INTO `storeup` VALUES (9, '2026-03-06 09:15:20', 11, 43, 'shangpinxinxi', '小米14 Ultra 16GB+1TB 黑色', 'upload/shangpinxinxi_fengmian3.jpg', '1', '智能推荐', '备用机候选');
INSERT INTO `storeup` VALUES (10, '2026-03-06 10:20:33', 12, 45, 'shangpinxinxi', 'OPPO Find X7 Ultra 16GB+512GB 大漠银月', 'upload/shangpinxinxi_fengmian5.jpg', '1', '手动收藏', '给女朋友看');
INSERT INTO `storeup` VALUES (11, '2026-03-06 11:10:18', 13, 46, 'shangpinxinxi', '三星Galaxy S24 Ultra 12GB+256GB 钛灰', 'upload/shangpinxinxi_fengmian6.jpg', '1', '智能推荐', '对比一下');
INSERT INTO `storeup` VALUES (12, '2026-03-06 12:05:42', 14, 41, 'shangpinxinxi', 'Apple iPhone 15 Pro 256G 原色钛金属', 'upload/shangpinxinxi_fengmian1.jpg', '1', '手动收藏', 'iOS系统稳定');
INSERT INTO `storeup` VALUES (13, '2026-03-06 13:15:29', 15, 42, 'shangpinxinxi', '华为Mate 60 Pro 12GB+512GB 雅川青', 'upload/shangpinxinxi_fengmian2.jpg', '1', '智能推荐', '卫星通话功能');
INSERT INTO `storeup` VALUES (14, '2026-03-06 14:20:36', 16, 48, 'shangpinxinxi', '一加13 16GB+512GB 黑曜', 'upload/shangpinxinxi_fengmian8.jpg', '1', '手动收藏', '性价比高');
INSERT INTO `storeup` VALUES (15, '2026-03-06 15:10:45', 17, 44, 'shangpinxinxi', 'vivo X100 Pro 12GB+256GB 辰夜黑', 'upload/shangpinxinxi_fengmian4.jpg', '1', '智能推荐', '拍照旗舰');
INSERT INTO `storeup` VALUES (16, '2026-03-06 15:30:22', 18, 47, 'shangpinxinxi', '荣耀Magic6 Pro 16GB+512GB 绒黑色', 'upload/shangpinxinxi_fengmian7.jpg', '1', '手动收藏', '电池大');
INSERT INTO `storeup` VALUES (17, '2026-03-06 15:45:18', 11, 46, 'shangpinxinxi', '三星Galaxy S24 Ultra 12GB+256GB 钛灰', 'upload/shangpinxinxi_fengmian6.jpg', '1', '智能推荐', '商务用途');
INSERT INTO `storeup` VALUES (18, '2026-03-06 16:00:33', 12, 41, 'shangpinxinxi', 'Apple iPhone 15 Pro 256G 原色钛金属', 'upload/shangpinxinxi_fengmian1.jpg', '1', '手动收藏', '等降价');
INSERT INTO `storeup` VALUES (19, '2026-03-06 16:15:42', 13, 42, 'shangpinxinxi', '华为Mate 60 Pro 12GB+512GB 雅川青', 'upload/shangpinxinxi_fengmian2.jpg', '1', '智能推荐', '鸿蒙系统');
INSERT INTO `storeup` VALUES (20, '2026-03-06 16:30:55', 14, 43, 'shangpinxinxi', '小米14 Ultra 16GB+1TB 黑色', 'upload/shangpinxinxi_fengmian3.jpg', '1', '手动收藏', '徕卡镜头');

-- ----------------------------
-- Table structure for token
-- ----------------------------
DROP TABLE IF EXISTS `token`;
CREATE TABLE `token`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint NOT NULL COMMENT '用户id',
  `username` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户名',
  `tablename` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '表名',
  `role` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '角色',
  `token` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 19 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = 'token表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of token
-- ----------------------------
INSERT INTO `token` VALUES (1, 11, '账号1', 'yonghu', '用户', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyaWQiOjExLCJ1c2VybmFtZSI6Iui0reW3tDEiLCJ0YWJsZW5hbWUiOiJ5b25naHUiLCJyb2xlIjoi55So5oi3IiwiZXhwIjoxNzQxMjU2NzIzLCJpYXQiOjE3NDEyNTMxMjN9.XqW5RZQ0T6Q9cQmQmQmQmQ', '2026-03-06 06:32:03', '2026-03-06 08:32:03');
INSERT INTO `token` VALUES (2, 12, '账号2', 'yonghu', '用户', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyaWQiOjEyLCJ1c2VybmFtZSI6Iui0reW3tDIiLCJ0YWJsZW5hbWUiOiJ5b25naHUiLCJyb2xlIjoi55So5oi3IiwiZXhwIjoxNzQxMjU2OTQ1LCJpYXQiOjE3NDEyNTMzNDV9.YqW5RZQ0T6Q9cQmQmQmQmQ', '2026-03-06 06:35:45', '2026-03-06 08:35:45');
INSERT INTO `token` VALUES (3, 13, '账号3', 'yonghu', '用户', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyaWQiOjEzLCJ1c2VybmFtZSI6Iui0reW3tDMiLCJ0YWJsZW5hbWUiOiJ5b25naHUiLCJyb2xlIjoi55So5oi3IiwiZXhwIjoxNzQxMjU3MTI4LCJpYXQiOjE3NDEyNTM1Mjh9.ZqW5RZQ0T6Q9cQmQmQmQmQ', '2026-03-06 06:38:48', '2026-03-06 08:38:48');
INSERT INTO `token` VALUES (4, 14, '账号4', 'yonghu', '用户', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyaWQiOjE0LCJ1c2VybmFtZSI6Iui0reW3tDQiLCJ0YWJsZW5hbWUiOiJ5b25naHUiLCJyb2xlIjoi55So5oi3IiwiZXhwIjoxNzQxMjU3MzQwLCJpYXQiOjE3NDEyNTM3NDB9.AqW5RZQ0T6Q9cQmQmQmQmQ', '2026-03-06 06:42:20', '2026-03-06 08:42:20');
INSERT INTO `token` VALUES (5, 15, '账号5', 'yonghu', '用户', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyaWQiOjE1LCJ1c2VybmFtZSI6Iui0reW3tDUiLCJ0YWJsZW5hbWUiOiJ5b25naHUiLCJyb2xlIjoi55So5oi3IiwiZXhwIjoxNzQxMjU3NTUwLCJpYXQiOjE3NDEyNTM5NTB9.BqW5RZQ0T6Q9cQmQmQmQmQ', '2026-03-06 06:45:50', '2026-03-06 08:45:50');
INSERT INTO `token` VALUES (6, 16, '账号6', 'yonghu', '用户', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyaWQiOjE2LCJ1c2VybmFtZSI6Iui0reW3tDYiLCJ0YWJsZW5hbWUiOiJ5b25naHUiLCJyb2xlIjoi55So5oi3IiwiZXhwIjoxNzQxMjU3NzU1LCJpYXQiOjE3NDEyNTQxNTV9.CqW5RZQ0T6Q9cQmQmQmQmQ', '2026-03-06 06:49:15', '2026-03-06 08:49:15');
INSERT INTO `token` VALUES (7, 17, '账号7', 'yonghu', '用户', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyaWQiOjE3LCJ1c2VybmFtZSI6Iui0reW3tDciLCJ0YWJsZW5hbWUiOiJ5b25naHUiLCJyb2xlIjoi55So5oi3IiwiZXhwIjoxNzQxMjU3OTU4LCJpYXQiOjE3NDEyNTQzNTh9.DqW5RZQ0T6Q9cQmQmQmQmQ', '2026-03-06 06:52:38', '2026-03-06 08:52:38');
INSERT INTO `token` VALUES (8, 18, '账号8', 'yonghu', '用户', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyaWQiOjE4LCJ1c2VybmFtZSI6Iui0reW3tDgiLCJ0YWJsZW5hbWUiOiJ5b25naHUiLCJyb2xlIjoi55So5oi3IiwiZXhwIjoxNzQxMjU4MTYwLCJpYXQiOjE3NDEyNTQ1NjB9.EqW5RZQ0T6Q9cQmQmQmQmQ', '2026-03-06 06:56:00', '2026-03-06 08:56:00');
INSERT INTO `token` VALUES (9, 21, '商家账号1', 'shangjia', '商家', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyaWQiOjIxLCJ1c2VybmFtZSI6IuWVhuWut+i0reW3tDEiLCJ0YWJsZW5hbWUiOiJzaGFuZ2ppYSIsInJvbGUiOiLllYblrrciLCJleHAiOjE3NDEyNTgzNTAsImlhdCI6MTc0MTI1NDc1MH0.FqW5RZQ0T6Q', '2026-03-06 06:59:10', '2026-03-06 08:59:10');
INSERT INTO `token` VALUES (10, 22, '商家账号2', 'shangjia', '商家', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyaWQiOjIyLCJ1c2VybmFtZSI6IuWVhuWut+i0reW3tDIiLCJ0YWJsZW5hbWUiOiJzaGFuZ2ppYSIsInJvbGUiOiLllYblrrciLCJleHAiOjE3NDEyNTg1NTAsImlhdCI6MTc0MTI1NDk1MH0.GqW5RZQ0T6Q', '2026-03-06 07:02:30', '2026-03-06 09:02:30');
INSERT INTO `token` VALUES (11, 23, '商家账号3', 'shangjia', '商家', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyaWQiOjIzLCJ1c2VybmFtZSI6IuWVhuWut+i0reW3tDMiLCJ0YWJsZW5hbWUiOiJzaGFuZ2ppYSIsInJvbGUiOiLllYblrrciLCJleHAiOjE3NDEyNTg3NTAsImlhdCI6MTc0MTI1NTE1MH0.HqW5RZQ0T6Q', '2026-03-06 07:05:50', '2026-03-06 09:05:50');
INSERT INTO `token` VALUES (12, 24, '商家账号4', 'shangjia', '商家', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyaWQiOjI0LCJ1c2VybmFtZSI6IuWVhuWut+i0reW3tDQiLCJ0YWJsZW5hbWUiOiJzaGFuZ2ppYSIsInJvbGUiOiLllYblrrciLCJleHAiOjE3NDEyNTg5NTAsImlhdCI6MTc0MTI1NTM1MH0.IqW5RZQ0T6Q', '2026-03-06 07:09:10', '2026-03-06 09:09:10');
INSERT INTO `token` VALUES (13, 25, '商家账号5', 'shangjia', '商家', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyaWQiOjI1LCJ1c2VybmFtZSI6IuWVhuWut+i0reW3tDUiLCJ0YWJsZW5hbWUiOiJzaGFuZ2ppYSIsInJvbGUiOiLllYblrrciLCJleHAiOjE3NDEyNTkxNTAsImlhdCI6MTc0MTI1NTU1MH0.JqW5RZQ0T6Q', '2026-03-06 07:12:30', '2026-03-06 09:12:30');
INSERT INTO `token` VALUES (14, 26, '商家账号6', 'shangjia', '商家', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyaWQiOjI2LCJ1c2VybmFtZSI6IuWVhuWut+i0reW3tDYiLCJ0YWJsZW5hbWUiOiJzaGFuZ2ppYSIsInJvbGUiOiLllYblrrciLCJleHAiOjE3NDEyNTkzNTAsImlhdCI6MTc0MTI1NTc1MH0.KqW5RZQ0T6Q', '2026-03-06 07:15:50', '2026-03-06 09:15:50');
INSERT INTO `token` VALUES (15, 27, '商家账号7', 'shangjia', '商家', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyaWQiOjI3LCJ1c2VybmFtZSI6IuWVhuWut+i0reW3tDciLCJ0YWJsZW5hbWUiOiJzaGFuZ2ppYSIsInJvbGUiOiLllYblrrciLCJleHAiOjE3NDEyNTk1NTAsImlhdCI6MTc0MTI1NTk1MH0.LqW5RZQ0T6Q', '2026-03-06 07:19:10', '2026-03-06 09:19:10');
INSERT INTO `token` VALUES (16, 28, '商家账号8', 'shangjia', '商家', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyaWQiOjI4LCJ1c2VybmFtZSI6IuWVhuWut+i0reW3tDgiLCJ0YWJsZW5hbWUiOiJzaGFuZ2ppYSIsInJvbGUiOiLllYblrrciLCJleHAiOjE3NDEyNTk3NTAsImlhdCI6MTc0MTI1NjE1MH0.MqW5RZQ0T6Q', '2026-03-06 07:22:30', '2026-03-06 09:22:30');
INSERT INTO `token` VALUES (17, 1, 'admin', 'users', '管理员', '7ozn16rsb3fr7imh7hp3d964hrx31qz9', '2026-03-06 07:25:50', '2026-03-06 06:52:55');
INSERT INTO `token` VALUES (18, 1, 'admin', 'users', '管理员', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyaWQiOjEsInVzZXJuYW1lIjoiYWRtaW4iLCJ0YWJsZW5hbWUiOiJ1c2VycyIsInJvbGUiOiLnrqHnkIblkZgiLCJleHAiOjE3NDEyNjAxNTAsImlhdCI6MTc0MTI1NjU1MH0.OqW5RZQ0T6Q9cQmQmQmQmQm', '2026-03-06 07:29:10', '2026-03-06 09:29:10');

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户名',
  `password` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `image` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '头像',
  `role` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '管理员' COMMENT '角色',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (1, 'admin', 'admin', 'upload/image1.jpg', '管理员', '2026-01-11 09:12:23');

-- ----------------------------
-- Table structure for yonghu
-- ----------------------------
DROP TABLE IF EXISTS `yonghu`;
CREATE TABLE `yonghu`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '账号',
  `mima` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `xingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '姓名',
  `xingbie` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '性别',
  `shouji` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '手机',
  `touxiang` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '头像',
  `jf` double NULL DEFAULT 0 COMMENT '积分',
  `money` double NULL DEFAULT 0 COMMENT '余额',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `zhanghao`(`zhanghao` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 19 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of yonghu
-- ----------------------------
INSERT INTO `yonghu` VALUES (11, '2025-12-15 09:12:22', 'wangxiaoming', '123456', '王小明', '男', '13823888881', 'upload/yonghu_touxiang1.jpg', 12580, 3568.5);
INSERT INTO `yonghu` VALUES (12, '2026-01-05 09:12:22', 'lili', '123456', '李丽', '女', '13823888882', 'upload/yonghu_touxiang2.jpg', 8960, 2156.8);
INSERT INTO `yonghu` VALUES (13, '2026-01-18 09:12:22', 'zhangwei', '123456', '张伟', '男', '13823888883', 'upload/yonghu_touxiang3.jpg', 15680, 5896.3);
INSERT INTO `yonghu` VALUES (14, '2026-01-25 09:12:22', 'liufang', '123456', '刘芳', '女', '13823888884', 'upload/yonghu_touxiang4.jpg', 6890, 1258.9);
INSERT INTO `yonghu` VALUES (15, '2026-02-01 09:12:22', 'chenjie', '123456', '陈杰', '男', '13823888885', 'upload/yonghu_touxiang5.jpg', 11250, 3265.4);
INSERT INTO `yonghu` VALUES (16, '2026-02-08 09:12:22', 'yangmin', '123456', '杨敏', '女', '13823888886', 'upload/yonghu_touxiang6.jpg', 7560, 1896.7);
INSERT INTO `yonghu` VALUES (17, '2026-02-15 09:12:22', 'huangqiang', '123456', '黄强', '男', '13823888887', 'upload/yonghu_touxiang7.jpg', 13580, 4568.2);
INSERT INTO `yonghu` VALUES (18, '2026-02-22 09:12:22', 'zhoujing', '123456', '周静', '女', '13823888888', 'upload/yonghu_touxiang8.jpg', 9680, 2789.6);

SET FOREIGN_KEY_CHECKS = 1;
