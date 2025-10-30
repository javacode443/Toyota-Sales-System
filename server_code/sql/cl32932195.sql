-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: cl32932195
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `cl32932195`
--

/*!40000 DROP DATABASE IF EXISTS `cl32932195`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cl32932195` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `cl32932195`;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) DEFAULT NULL COMMENT '配置参数值',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'swiper1','file/swiperPicture1.jpg'),(2,'swiper2','file/1709889509106.png'),(3,'swiper3','file/swiperPicture3.jpg');
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussqichexinxi`
--

DROP TABLE IF EXISTS `discussqichexinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussqichexinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COMMENT '头像',
  `nickname` varchar(200) DEFAULT NULL COMMENT '用户名',
  `content` longtext NOT NULL COMMENT '评论内容',
  `reply` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='汽车信息评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussqichexinxi`
--

LOCK TABLES `discussqichexinxi` WRITE;
/*!40000 ALTER TABLE `discussqichexinxi` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussqichexinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kehu`
--

DROP TABLE IF EXISTS `kehu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `kehu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `kehuzhanghao` varchar(200) NOT NULL COMMENT '客户账号',
  `mima` varchar(200) NOT NULL COMMENT '密码',
  `kehuxingming` varchar(200) NOT NULL COMMENT '客户姓名',
  `touxiang` longtext COMMENT '头像',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  PRIMARY KEY (`id`),
  UNIQUE KEY `kehuzhanghao` (`kehuzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=1709889421035 DEFAULT CHARSET=utf8 COMMENT='客户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kehu`
--

LOCK TABLES `kehu` WRITE;
/*!40000 ALTER TABLE `kehu` DISABLE KEYS */;
INSERT INTO `kehu` VALUES (51,'2024-03-08 09:12:04','客户账号1','123456','客户姓名1','file/kehuTouxiang1.jpg','男','19819881111'),(52,'2024-03-08 09:12:04','客户账号2','123456','客户姓名2','file/kehuTouxiang2.jpg','男','19819881112'),(53,'2024-03-08 09:12:04','客户账号3','123456','客户姓名3','file/kehuTouxiang3.jpg','男','19819881113'),(54,'2024-03-08 09:12:04','客户账号4','123456','客户姓名4','file/kehuTouxiang4.jpg','男','19819881114'),(55,'2024-03-08 09:12:04','客户账号5','123456','客户姓名5','file/kehuTouxiang5.jpg','男','19819881115'),(56,'2024-03-08 09:12:04','客户账号6','123456','客户姓名6','file/kehuTouxiang6.jpg','男','19819881116'),(1709889421034,'2024-03-08 09:17:01','1','1','小啊','file/1709889411288.jpeg','女','13545645645');
/*!40000 ALTER TABLE `kehu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `menujson` longtext COMMENT '菜单',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='菜单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (1,'2024-03-08 09:12:04','[{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-similar\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"轮播图\",\"menuJump\":\"列表\",\"tableName\":\"config\"}],\"fontClass\":\"icon-common1\",\"menu\":\"轮播图管理\",\"unicode\":\"&#xeda3;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-taxi\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"客户\",\"menuJump\":\"列表\",\"tableName\":\"kehu\"}],\"fontClass\":\"icon-user2\",\"menu\":\"客户管理\",\"unicode\":\"&#xef98;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-copy\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"促销活动\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"fontClass\":\"icon-common22\",\"menu\":\"汽车资讯\",\"unicode\":\"&#xee04;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-similar\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"审核\"],\"menu\":\"销售人员\",\"menuJump\":\"列表\",\"tableName\":\"xiaoshourenyuan\"}],\"fontClass\":\"icon-user5\",\"menu\":\"销售人员管理\",\"unicode\":\"&#xef9b;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-similar\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"menu\":\"汽车信息\",\"menuJump\":\"列表\",\"tableName\":\"qichexinxi\"},{\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"汽车类型\",\"menuJump\":\"列表\",\"tableName\":\"qicheleixing\"},{\"appFrontIcon\":\"cuIcon-similar\",\"buttons\":[\"查看\",\"删除\",\"月销售统计\",\"销售量统计\",\"首页总数\",\"首页统计\"],\"menu\":\"销售订单\",\"menuJump\":\"列表\",\"tableName\":\"xiaoshoudingdan\"},{\"appFrontIcon\":\"cuIcon-similar\",\"buttons\":[\"查看\",\"删除\",\"审核\"],\"menu\":\"预约试驾\",\"menuJump\":\"列表\",\"tableName\":\"yuyueshijia\"}],\"fontClass\":\"icon-common20\",\"menu\":\"汽车信息管理\",\"unicode\":\"&#xee02;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-wenzi\",\"buttons\":[\"查看\"],\"fontClass\":\"icon-common22\",\"menu\":\"促销活动\",\"menuJump\":\"列表\",\"tableName\":\"news\",\"unicode\":\"&#xee04;\"}],\"fontClass\":\"icon-common22\",\"menu\":\"汽车资讯\",\"unicode\":\"&#xee04;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-time\",\"buttons\":[\"查看\",\"预约\",\"购车\"],\"fontClass\":\"icon-common49\",\"menu\":\"汽车信息\",\"menuJump\":\"列表\",\"tableName\":\"qichexinxi\",\"unicode\":\"&#xef79;\"}],\"fontClass\":\"icon-common49\",\"menu\":\"汽车信息管理\",\"unicode\":\"&#xef79;\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"管理员\",\"tableName\":\"users\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-taxi\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"客户\",\"menuJump\":\"列表\",\"tableName\":\"kehu\"}],\"fontClass\":\"icon-user2\",\"menu\":\"客户管理\",\"unicode\":\"&#xef98;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-similar\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"menu\":\"汽车信息\",\"menuJump\":\"列表\",\"tableName\":\"qichexinxi\"},{\"appFrontIcon\":\"cuIcon-similar\",\"buttons\":[\"查看\",\"删除\",\"月销售统计\",\"首页总数\",\"销售量统计\",\"首页统计\"],\"menu\":\"销售订单\",\"menuJump\":\"列表\",\"tableName\":\"xiaoshoudingdan\"},{\"appFrontIcon\":\"cuIcon-similar\",\"buttons\":[\"查看\",\"删除\",\"审核\"],\"menu\":\"预约试驾\",\"menuJump\":\"列表\",\"tableName\":\"yuyueshijia\"}],\"fontClass\":\"icon-common20\",\"menu\":\"汽车信息管理\",\"unicode\":\"&#xee02;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-wenzi\",\"buttons\":[\"查看\"],\"fontClass\":\"icon-common22\",\"menu\":\"促销活动\",\"menuJump\":\"列表\",\"tableName\":\"news\",\"unicode\":\"&#xee04;\"}],\"fontClass\":\"icon-common22\",\"menu\":\"汽车资讯\",\"unicode\":\"&#xee04;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-time\",\"buttons\":[\"查看\",\"预约\",\"购车\"],\"fontClass\":\"icon-common49\",\"menu\":\"汽车信息\",\"menuJump\":\"列表\",\"tableName\":\"qichexinxi\",\"unicode\":\"&#xef79;\"}],\"fontClass\":\"icon-common49\",\"menu\":\"汽车信息管理\",\"unicode\":\"&#xef79;\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"是\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"销售人员\",\"tableName\":\"xiaoshourenyuan\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-similar\",\"buttons\":[\"查看\",\"删除\",\"支付\"],\"menu\":\"销售订单\",\"menuJump\":\"列表\",\"tableName\":\"xiaoshoudingdan\"},{\"appFrontIcon\":\"cuIcon-similar\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"预约试驾\",\"menuJump\":\"列表\",\"tableName\":\"yuyueshijia\"}],\"fontClass\":\"icon-common20\",\"menu\":\"汽车信息管理\",\"unicode\":\"&#xee02;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-wenzi\",\"buttons\":[\"查看\"],\"fontClass\":\"icon-common22\",\"menu\":\"促销活动\",\"menuJump\":\"列表\",\"tableName\":\"news\",\"unicode\":\"&#xee04;\"}],\"fontClass\":\"icon-common22\",\"menu\":\"汽车资讯\",\"unicode\":\"&#xee04;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-time\",\"buttons\":[\"查看\",\"预约\",\"购车\"],\"fontClass\":\"icon-common49\",\"menu\":\"汽车信息\",\"menuJump\":\"列表\",\"tableName\":\"qichexinxi\",\"unicode\":\"&#xef79;\"}],\"fontClass\":\"icon-common49\",\"menu\":\"汽车信息管理\",\"unicode\":\"&#xef79;\"}],\"hasBackLogin\":\"否\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"是\",\"roleName\":\"客户\",\"tableName\":\"kehu\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `news`
--

DROP TABLE IF EXISTS `news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `news` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) NOT NULL COMMENT '标题',
  `introduction` longtext COMMENT '简介',
  `picture` longtext NOT NULL COMMENT '图片',
  `content` longtext NOT NULL COMMENT '内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1709889537827 DEFAULT CHARSET=utf8 COMMENT='促销活动';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news`
--

LOCK TABLES `news` WRITE;
/*!40000 ALTER TABLE `news` DISABLE KEYS */;
INSERT INTO `news` VALUES (31,'2024-03-08 09:12:04','青花瓷','素胚勾勒出青花笔锋浓转淡，瓶身描绘的牡丹一如你初妆，冉冉檀香透过窗心事我了然，宣上走笔至此搁一半，釉色渲染仕女图韵味被私藏，而你嫣然的一笑如含苞待放，你的美缕飘散，去到我去不了的地方，天青色等烟雨 而我在等你，炊烟袅袅升起','file/newsPicture1.jpg','素胚勾勒出青花笔锋浓转淡，瓶身描绘的牡丹一如你初妆，冉冉檀香透过窗心事我了然，宣上走笔至此搁一半，釉色渲染仕女图韵味被私藏，而你嫣然的一笑如含苞待放，你的美缕飘散，去到我去不了的地方，天青色等烟雨 而我在等你，炊烟袅袅升起， 隔江千万里，在瓶底书前朝的飘逸，就当我为遇见你伏笔，天青色等烟雨， 而我在等你，月色被打捞起， 晕开了局，如传世的青花瓷自顾自美丽，你眼带笑意，色白花青的锦鲤跃然于碗底，临摹宋体落款时却惦记着你，你隐藏在窑烧里千年的秘密，极细腻犹如绣花针落地，帘外芭蕉惹骤雨门环惹铜绿，而我路过那江南小镇惹了你，在泼墨山水画里，你从墨色深处被隐去，天青色等烟雨 ，而我在等你，炊烟袅袅升起 ，隔江千万里，在瓶底书汉隶仿前朝的飘逸，就当我为遇见你伏笔，天色等烟雨 ，而我在等你，月色被打捞起， 晕开了结局，如传世的青花瓷自顾自美丽，你眼带笑意，天青色等烟雨 ，而我在等你，炊烟袅袅升起 ，隔江千万里，在瓶底书汉隶仿前朝的飘逸，就当我为遇见你伏笔，天青色等烟雨， 而我在等你，月色被打捞起 ，晕开了结局，如传世的青花瓷自顾自美丽，你眼带笑意。'),(32,'2024-03-08 09:12:04','理想三旬','雨后有车驶来，驶过暮色苍白，旧铁皮往南开，恋人已不在，收听浓烟下的，诗歌电台，不动情的咳嗽，至少看起来，归途也还可爱，琴弦少了姿态，再不见那夜里，听歌的小孩，时光匆匆独白，将颠沛磨成卡带，已枯倦的情怀，踏碎成年代，就老去吧，孤独别醒来，你渴望的离开，只是无处停摆，就歌唱吧，眼睛眯起来，而热泪的崩坏，只是没抵达的存在','file/newsPicture2.jpg','雨后有车驶来，驶过暮色苍白，旧铁皮往南开，恋人已不在，收听浓烟下的，诗歌电台，不动情的咳嗽，至少看起来，归途也还可爱，琴弦少了姿态，再不见那夜里，听歌的小孩，时光匆匆独白，将颠沛磨成卡带，已枯倦的情怀，踏碎成年代，就老去吧，孤独别醒来，你渴望的离开，只是无处停摆，就歌唱吧，眼睛眯起来，而热泪的崩坏，只是没抵达的存在，青春又醉倒在，籍籍无名的怀，靠嬉笑来虚度，聚散得慷慨，辗转却去不到，对的站台，如果漂泊是成长，必经的路牌，你迷醒岁月中，那贫瘠的未来，像遗憾季节里，未结果的爱，弄脏了每一页诗，吻最疼痛的告白，而风声吹到这，已不需要释怀，就老去吧，孤独别醒来，渴望的离开只是无处停摆就歌唱吧，眼睛眯起来而热泪的崩坏，只是没抵达的存在，就甜蜜地忍耐，繁星润湿窗台，光影跳动着像在，困倦里说爱，再无谓的感慨，以为明白，梦倒塌的地方，今已爬满青苔。'),(33,'2024-03-08 09:12:04','七里香','窗外的麻雀在电线杆上多嘴，你说这一句很有夏天的感觉，手中的铅笔在纸上来来回回，我用几行字形容你是我的谁，秋刀鱼的滋味猫跟你都想了解，初恋的香味就这样被我们寻回，那温暖的阳光像刚摘的鲜艳草莓，你说你舍不得吃掉这一种感觉，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠','file/newsPicture3.jpg','窗外的麻雀在电线杆上多嘴，你说这一句很有夏天的感觉，手中的铅笔在纸上来来回回，我用几行字形容你是我的谁，秋刀鱼的滋味猫跟你都想了解，初恋的香味就这样被我们寻回，那温暖的阳光像刚摘的鲜艳草莓，你说你舍不得吃掉这一种感觉，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，雨下整夜我的爱溢出就像雨水，窗台蝴蝶像诗里纷飞的美丽章节，我接着写，把永远爱你写进诗的结尾，你是我唯一想要的了解，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，那饱满的稻穗幸福了这个季节，而你的脸颊像田里熟透的番茄，你突然对我说七里香的名字很美，我此刻却只想亲吻你倔强的嘴，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，整夜我的爱溢出就像雨水，窗台蝴蝶像诗里纷飞的美丽章节，我接着写，把永远爱你写进诗的结尾，是我唯一想要的了解。'),(34,'2024-03-08 09:12:04','江南','风到这里就是粘，粘住过客的思念，雨到了这里缠成线，缠着我们流连人世间，你在身边就是缘，缘分写在三生石上面，爱有万分之一甜，宁愿我就葬在这一点，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸','file/newsPicture4.jpg','风到这里就是粘，粘住过客的思念，雨到了这里缠成线，缠着我们流连人世间，你在身边就是缘，缘分写在三生石上面，爱有万分之一甜，宁愿我就葬在这一点，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸，不懂爱恨情愁煎熬的我们，都以为相爱就像风云的善变，相信爱一天抵过永远，在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛痛有多浓，当梦被埋在江南烟雨中，心碎了才懂，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸，不懂爱恨情愁煎熬的我们，都以为相爱就像风云的善变，相信爱一天 抵过永远，在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛 痛有多浓，当梦被埋在江南烟雨中，心碎了才懂，相信爱一天抵过永远。在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛 痛有多浓，当梦被埋在江南烟雨中，心碎了才懂。'),(35,'2024-03-08 09:12:04','那些你很冒险的梦','当两颗心开始震动，当你瞳孔学会闪躲，当爱慢慢被遮住只剩下黑，距离像影子被拉拖，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心多执着就加倍心痛，那些你很冒险的梦， 我陪你去疯，折纸飞机碰到雨天终究会坠落','file/newsPicture5.jpg','当两颗心开始震动，当你瞳孔学会闪躲，当爱慢慢被遮住只剩下黑，距离像影子被拉拖，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心多执着就加倍心痛，那些你很冒险的梦， 我陪你去疯，折纸飞机碰到雨天终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心有多执着就加倍心痛，那些你很冒险的梦 我陪你去疯，折纸飞机 碰到雨天 终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，我不想放手 你松开的左手，你爱的放纵 我白不回天空，我输了 累了，但你再也 不回头，那些你很冒险的梦 我陪你去疯，折纸飞机 碰到雨天 终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，你真的不懂 我的爱已降落。'),(36,'2024-03-08 09:12:04','孤勇者','都，是勇敢的，你额头的伤口 你的 不同 你犯的错，都 不必隐藏，你破旧的玩偶 你的 面具 你的自我，他们说 要带着光 驯服每一头怪兽，他们说 要缝好你的伤，没有人爱小丑 为何孤独 不可 光荣，人只有不完美 值得歌颂，谁说污泥满身的不算英雄，爱你孤身走暗巷，爱你不跪的模样，爱你对峙过绝望','file/newsPicture6.jpg','都，是勇敢的，你额头的伤口 你的 不同 你犯的错，都 不必隐藏，你破旧的玩偶 你的 面具 你的自我，他们说 要带着光 驯服每一头怪兽，他们说 要缝好你的伤，没有人爱小丑 为何孤独 不可 光荣，人只有不完美 值得歌颂，谁说污泥满身的不算英雄，爱你孤身走暗巷，爱你不跪的模样，爱你对峙过绝望，不肯哭一场，爱你破烂的衣裳，却敢堵命运的枪，爱你和我那么像，缺口都一样，去吗 配吗 这褴褛的披风，战吗 战啊 以最卑微的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄，他们说 要戒了你的狂，就像擦掉了污垢，他们说 要顺台阶而上，而代价是低头，那就让我 不可 乘风，你一样骄傲着 那种孤勇，谁说对弈平凡的不算英雄，爱你孤身走暗巷 爱你不跪的模样，爱你对峙过绝望 不肯哭一场，爱你破烂的衣裳 却敢堵命运的枪，爱你和我那么像 缺口都一样，去吗 配吗 这褴褛的披风，战吗 战啊 以最卑微的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄，你的斑驳 与众不同 与众不同，你的沉默 震耳欲聋 震耳欲聋，You Are The Hero，爱你孤身走暗巷 爱你不跪的模样，爱你对峙过绝望 不肯哭一场，爱你来自于蛮荒 一生不借谁的光，你将造你的城邦 在废墟之上，去吗 去啊 以最卑微的梦，战吗 战啊 以最孤高的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄。'),(1709889537826,'2024-03-08 09:18:57','促销','简述','file/1709889530424.png','<p>详情介绍</p>');
/*!40000 ALTER TABLE `news` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qicheleixing`
--

DROP TABLE IF EXISTS `qicheleixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `qicheleixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `qicheleixing` varchar(200) NOT NULL COMMENT '汽车类型',
  PRIMARY KEY (`id`),
  UNIQUE KEY `qicheleixing` (`qicheleixing`)
) ENGINE=InnoDB AUTO_INCREMENT=1709889552729 DEFAULT CHARSET=utf8 COMMENT='汽车类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qicheleixing`
--

LOCK TABLES `qicheleixing` WRITE;
/*!40000 ALTER TABLE `qicheleixing` DISABLE KEYS */;
INSERT INTO `qicheleixing` VALUES (61,'2024-03-08 09:12:04','汽车类型1'),(62,'2024-03-08 09:12:04','汽车类型2'),(63,'2024-03-08 09:12:04','汽车类型3'),(64,'2024-03-08 09:12:04','汽车类型4'),(65,'2024-03-08 09:12:04','汽车类型5'),(66,'2024-03-08 09:12:04','汽车类型6'),(1709889552728,'2024-03-08 09:19:12','电车');
/*!40000 ALTER TABLE `qicheleixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qichexinxi`
--

DROP TABLE IF EXISTS `qichexinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `qichexinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `qichebianhao` varchar(200) DEFAULT NULL COMMENT '汽车编号',
  `qichemingcheng` varchar(200) NOT NULL COMMENT '汽车名称',
  `qichetupian` longtext COMMENT '汽车图片',
  `qicheleixing` varchar(200) NOT NULL COMMENT '汽车类型',
  `cheshenyanse` varchar(200) NOT NULL COMMENT '车身颜色',
  `qichepinpai` varchar(200) NOT NULL COMMENT '汽车品牌',
  `huandangfangshi` varchar(200) DEFAULT NULL COMMENT '换档方式',
  `tianchuang` varchar(200) DEFAULT NULL COMMENT '天窗',
  `chezuo` varchar(200) DEFAULT NULL COMMENT '车座',
  `xiaoshoujiage` double NOT NULL COMMENT '销售价格',
  `shuliang` int(11) DEFAULT NULL COMMENT '数量',
  `qichexiangqing` longtext COMMENT '汽车详情',
  `storeupnum` int(11) DEFAULT NULL COMMENT '收藏数量',
  `xiaoshouzhanghao` varchar(200) DEFAULT NULL COMMENT '销售账号',
  `xiaoshouxingming` varchar(200) DEFAULT NULL COMMENT '销售姓名',
  PRIMARY KEY (`id`),
  UNIQUE KEY `qichebianhao` (`qichebianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=1709889595471 DEFAULT CHARSET=utf8 COMMENT='汽车信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qichexinxi`
--

LOCK TABLES `qichexinxi` WRITE;
/*!40000 ALTER TABLE `qichexinxi` DISABLE KEYS */;
INSERT INTO `qichexinxi` VALUES (71,'2024-03-08 09:12:04','1111111111','汽车名称1','file/qichexinxiQichetupian1.jpg,file/qichexinxiQichetupian2.jpg,file/qichexinxiQichetupian3.jpg','汽车类型1','车身颜色1','汽车品牌1','自动挡','有天窗','两座',1,1,'汽车详情1',1,'销售账号1','销售姓名1'),(72,'2024-03-08 09:12:04','2222222222','汽车名称2','file/qichexinxiQichetupian2.jpg,file/qichexinxiQichetupian3.jpg,file/qichexinxiQichetupian4.jpg','汽车类型2','车身颜色2','汽车品牌2','自动挡','有天窗','两座',2,2,'汽车详情2',2,'销售账号2','销售姓名2'),(73,'2024-03-08 09:12:04','3333333333','汽车名称3','file/qichexinxiQichetupian3.jpg,file/qichexinxiQichetupian4.jpg,file/qichexinxiQichetupian5.jpg','汽车类型3','车身颜色3','汽车品牌3','自动挡','有天窗','两座',3,3,'汽车详情3',3,'销售账号3','销售姓名3'),(74,'2024-03-08 09:12:04','4444444444','汽车名称4','file/qichexinxiQichetupian4.jpg,file/qichexinxiQichetupian5.jpg,file/qichexinxiQichetupian6.jpg','汽车类型4','车身颜色4','汽车品牌4','自动挡','有天窗','两座',4,4,'汽车详情4',4,'销售账号4','销售姓名4'),(75,'2024-03-08 09:12:04','5555555555','汽车名称5','file/qichexinxiQichetupian5.jpg,file/qichexinxiQichetupian6.jpg,file/qichexinxiQichetupian7.jpg','汽车类型5','车身颜色5','汽车品牌5','自动挡','有天窗','两座',5,5,'汽车详情5',5,'销售账号5','销售姓名5'),(76,'2024-03-08 09:12:04','6666666666','汽车名称6','file/qichexinxiQichetupian6.jpg,file/qichexinxiQichetupian7.jpg,file/qichexinxiQichetupian8.jpg','汽车类型6','车身颜色6','汽车品牌6','自动挡','有天窗','两座',6,6,'汽车详情6',6,'销售账号6','销售姓名6'),(1709889595470,'2024-03-08 09:19:54','1709889578177','宝马','file/1709889570389.png','电车','黑色','宝马','自动挡','有天窗','五座',2000,3,'<p>数量就是库存</p>',1,'2','小王');
/*!40000 ALTER TABLE `qichexinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `storeup`
--

DROP TABLE IF EXISTS `storeup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `storeup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) DEFAULT NULL COMMENT 'refid',
  `tablename` varchar(200) DEFAULT NULL COMMENT '表名',
  `name` varchar(200) NOT NULL COMMENT '名称',
  `picture` longtext NOT NULL COMMENT '图片',
  `type` varchar(200) DEFAULT NULL COMMENT '类型(1:收藏,21:赞,22:踩,31:竞拍参与,41:关注)',
  `inteltype` varchar(200) DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) DEFAULT NULL COMMENT '备注',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1709889652629 DEFAULT CHARSET=utf8 COMMENT='我的收藏';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
INSERT INTO `storeup` VALUES (1709889652628,'2024-03-08 09:20:51',1709889595470,'qichexinxi','宝马','file/1709889570389.png','1',NULL,NULL,1709889421034);
/*!40000 ALTER TABLE `storeup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token`
--

DROP TABLE IF EXISTS `token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(200) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
INSERT INTO `token` VALUES (1,51,'客户账号1','kehu','客户','q2a2z6bb1y47w5u3fo4526t28y0xrt59','2024-03-08 09:14:39','2024-03-08 10:14:40'),(2,41,'销售账号1','xiaoshourenyuan','管理员','jsgprukv1ir2ef32sv24diqcwvo70t0k','2024-03-08 09:15:17','2024-03-08 10:15:18'),(3,1709889421034,'1','kehu','客户','ta1dz8cw3lyqqa150r25rqhbzypidx5l','2024-03-08 09:17:08','2024-03-08 10:20:17'),(4,1,'admin','users','管理员','jpnpvy1blkgnwbf37kyz35vbkbrmmxow','2024-03-08 09:18:05','2024-03-08 10:22:49'),(5,1709889471590,'2','xiaoshourenyuan','管理员','ki4le39gi8v2cq1ol5dd5dltqeqbcsi8','2024-03-08 09:19:20','2024-03-08 10:22:05');
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) NOT NULL COMMENT '用户名',
  `password` varchar(200) NOT NULL COMMENT '密码',
  `role` varchar(200) DEFAULT NULL COMMENT '角色',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2024-03-08 09:12:04','admin','admin','管理员');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `xiaoshoudingdan`
--

DROP TABLE IF EXISTS `xiaoshoudingdan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `xiaoshoudingdan` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `xiaoshoubianhao` varchar(200) DEFAULT NULL COMMENT '销售编号',
  `qichemingcheng` varchar(200) NOT NULL COMMENT '汽车名称',
  `qicheleixing` varchar(200) NOT NULL COMMENT '汽车类型',
  `cheshenyanse` varchar(200) NOT NULL COMMENT '车身颜色',
  `qichepinpai` varchar(200) NOT NULL COMMENT '汽车品牌',
  `huandangfangshi` varchar(200) DEFAULT NULL COMMENT '换档方式',
  `tianchuang` varchar(200) DEFAULT NULL COMMENT '天窗',
  `chezuo` varchar(200) DEFAULT NULL COMMENT '车座',
  `xiaoshoujiage` double NOT NULL COMMENT '销售价格',
  `shuliang` int(11) DEFAULT NULL COMMENT '数量',
  `zongjia` double DEFAULT NULL COMMENT '总价',
  `xiaoshoushijian` datetime DEFAULT NULL COMMENT '销售时间',
  `kehuzhanghao` varchar(200) NOT NULL COMMENT '客户账号',
  `kehuxingming` varchar(200) DEFAULT NULL COMMENT '客户姓名',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  `ispay` varchar(200) DEFAULT NULL COMMENT '是否支付',
  `xiaoshouzhanghao` varchar(200) DEFAULT NULL COMMENT '销售账号',
  `xiaoshouxingming` varchar(200) DEFAULT NULL COMMENT '销售姓名',
  PRIMARY KEY (`id`),
  UNIQUE KEY `xiaoshoubianhao` (`xiaoshoubianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=1709889664193 DEFAULT CHARSET=utf8 COMMENT='销售订单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `xiaoshoudingdan`
--

LOCK TABLES `xiaoshoudingdan` WRITE;
/*!40000 ALTER TABLE `xiaoshoudingdan` DISABLE KEYS */;
INSERT INTO `xiaoshoudingdan` VALUES (91,'2024-03-08 09:12:04','1111111111','汽车名称1','汽车类型1','车身颜色1','汽车品牌1','换档方式1','天窗1','车座1',1,1,1,'2024-03-08 17:12:04','客户账号1','客户姓名1','手机号码1','未支付','销售账号1','销售姓名1'),(92,'2024-03-08 09:12:04','2222222222','汽车名称2','汽车类型2','车身颜色2','汽车品牌2','换档方式2','天窗2','车座2',2,2,2,'2024-03-08 17:12:04','客户账号2','客户姓名2','手机号码2','未支付','销售账号2','销售姓名2'),(93,'2024-03-08 09:12:04','3333333333','汽车名称3','汽车类型3','车身颜色3','汽车品牌3','换档方式3','天窗3','车座3',3,3,3,'2024-03-08 17:12:04','客户账号3','客户姓名3','手机号码3','未支付','销售账号3','销售姓名3'),(94,'2024-03-08 09:12:04','4444444444','汽车名称4','汽车类型4','车身颜色4','汽车品牌4','换档方式4','天窗4','车座4',4,4,4,'2024-03-08 17:12:04','客户账号4','客户姓名4','手机号码4','未支付','销售账号4','销售姓名4'),(95,'2024-03-08 09:12:04','5555555555','汽车名称5','汽车类型5','车身颜色5','汽车品牌5','换档方式5','天窗5','车座5',5,5,5,'2024-03-08 17:12:04','客户账号5','客户姓名5','手机号码5','未支付','销售账号5','销售姓名5'),(96,'2024-03-08 09:12:04','6666666666','汽车名称6','汽车类型6','车身颜色6','汽车品牌6','换档方式6','天窗6','车座6',6,6,6,'2024-03-08 17:12:04','客户账号6','客户姓名6','手机号码6','未支付','销售账号6','销售姓名6'),(1709889664192,'2024-03-08 09:21:03','1709889671971','宝马','电车','黑色','宝马','自动挡','有天窗','五座',2000,2,4000,'2024-03-08 17:21:12','1','小啊','13545645645','已支付','2','小王');
/*!40000 ALTER TABLE `xiaoshoudingdan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `xiaoshourenyuan`
--

DROP TABLE IF EXISTS `xiaoshourenyuan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `xiaoshourenyuan` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `xiaoshouzhanghao` varchar(200) NOT NULL COMMENT '销售账号',
  `mima` varchar(200) NOT NULL COMMENT '密码',
  `xiaoshouxingming` varchar(200) NOT NULL COMMENT '销售姓名',
  `touxiang` longtext COMMENT '头像',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `lianxidianhua` varchar(200) DEFAULT NULL COMMENT '联系电话',
  `shenfenzhenghao` varchar(200) DEFAULT NULL COMMENT '身份证号',
  `sfsh` varchar(200) DEFAULT NULL COMMENT '是否审核',
  `shhf` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`),
  UNIQUE KEY `xiaoshouzhanghao` (`xiaoshouzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=1709889471591 DEFAULT CHARSET=utf8 COMMENT='销售人员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `xiaoshourenyuan`
--

LOCK TABLES `xiaoshourenyuan` WRITE;
/*!40000 ALTER TABLE `xiaoshourenyuan` DISABLE KEYS */;
INSERT INTO `xiaoshourenyuan` VALUES (41,'2024-03-08 09:12:04','销售账号1','123456','销售姓名1','file/xiaoshourenyuanTouxiang1.jpg','男','19819881111','441622200101010001','是',''),(42,'2024-03-08 09:12:04','销售账号2','123456','销售姓名2','file/xiaoshourenyuanTouxiang2.jpg','男','19819881112','441622200202020002','是',''),(43,'2024-03-08 09:12:04','销售账号3','123456','销售姓名3','file/xiaoshourenyuanTouxiang3.jpg','男','19819881113','441622200303030003','是',''),(44,'2024-03-08 09:12:04','销售账号4','123456','销售姓名4','file/xiaoshourenyuanTouxiang4.jpg','男','19819881114','441622200404040004','是',''),(45,'2024-03-08 09:12:04','销售账号5','123456','销售姓名5','file/xiaoshourenyuanTouxiang5.jpg','男','19819881115','441622200505050005','是',''),(46,'2024-03-08 09:12:04','销售账号6','123456','销售姓名6','file/xiaoshourenyuanTouxiang6.jpg','男','19819881116','441622200606060006','是',''),(1709889471590,'2024-03-08 09:17:51','2','2','小王','file/1709889461732.jpg','男','13512312312','123123123123123123','是','可以登录');
/*!40000 ALTER TABLE `xiaoshourenyuan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yuyueshijia`
--

DROP TABLE IF EXISTS `yuyueshijia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yuyueshijia` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `qichemingcheng` varchar(200) DEFAULT NULL COMMENT '汽车名称',
  `qicheleixing` varchar(200) DEFAULT NULL COMMENT '汽车类型',
  `qichepinpai` varchar(200) DEFAULT NULL COMMENT '汽车品牌',
  `huandangfangshi` varchar(200) DEFAULT NULL COMMENT '换档方式',
  `cheshenyanse` varchar(200) DEFAULT NULL COMMENT '车身颜色',
  `tianchuang` varchar(200) DEFAULT NULL COMMENT '天窗',
  `chezuo` varchar(200) DEFAULT NULL COMMENT '车座',
  `yuyueshijian` datetime NOT NULL COMMENT '预约时间',
  `beizhu` varchar(200) DEFAULT NULL COMMENT '备注',
  `kehuzhanghao` varchar(200) DEFAULT NULL COMMENT '客户账号',
  `kehuxingming` varchar(200) DEFAULT NULL COMMENT '客户姓名',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  `xiaoshouzhanghao` varchar(200) DEFAULT NULL COMMENT '销售账号',
  `xiaoshouxingming` varchar(200) DEFAULT NULL COMMENT '销售姓名',
  `sfsh` varchar(200) DEFAULT NULL COMMENT '是否审核',
  `shhf` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1709889645623 DEFAULT CHARSET=utf8 COMMENT='预约试驾';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yuyueshijia`
--

LOCK TABLES `yuyueshijia` WRITE;
/*!40000 ALTER TABLE `yuyueshijia` DISABLE KEYS */;
INSERT INTO `yuyueshijia` VALUES (101,'2024-03-08 09:12:04','汽车名称1','汽车类型1','汽车品牌1','换档方式1','车身颜色1','天窗1','车座1','2024-03-08 17:12:04','备注1','客户账号1','客户姓名1','手机号码1','销售账号1','销售姓名1','是',''),(102,'2024-03-08 09:12:04','汽车名称2','汽车类型2','汽车品牌2','换档方式2','车身颜色2','天窗2','车座2','2024-03-08 17:12:04','备注2','客户账号2','客户姓名2','手机号码2','销售账号2','销售姓名2','是',''),(103,'2024-03-08 09:12:04','汽车名称3','汽车类型3','汽车品牌3','换档方式3','车身颜色3','天窗3','车座3','2024-03-08 17:12:04','备注3','客户账号3','客户姓名3','手机号码3','销售账号3','销售姓名3','是',''),(104,'2024-03-08 09:12:04','汽车名称4','汽车类型4','汽车品牌4','换档方式4','车身颜色4','天窗4','车座4','2024-03-08 17:12:04','备注4','客户账号4','客户姓名4','手机号码4','销售账号4','销售姓名4','是',''),(105,'2024-03-08 09:12:04','汽车名称5','汽车类型5','汽车品牌5','换档方式5','车身颜色5','天窗5','车座5','2024-03-08 17:12:04','备注5','客户账号5','客户姓名5','手机号码5','销售账号5','销售姓名5','是',''),(106,'2024-03-08 09:12:04','汽车名称6','汽车类型6','汽车品牌6','换档方式6','车身颜色6','天窗6','车座6','2024-03-08 17:12:04','备注6','客户账号6','客户姓名6','手机号码6','销售账号6','销售姓名6','是',''),(1709889645622,'2024-03-08 09:20:45','宝马','电车','宝马','自动挡','黑色','有天窗','五座','2024-03-08 00:00:00','','1','小啊','13545645645','2','小王','是','可以');
/*!40000 ALTER TABLE `yuyueshijia` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-03-21 11:04:01
