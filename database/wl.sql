SET FOREIGN_KEY_CHECKS=0;
CREATE TABLE `t_address`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '地址ID',
  `customerId` int(11) NULL DEFAULT NULL COMMENT '用户',
  `province` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '省',
  `city` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '市',
  `area` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '区',
  `phone` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '电话',
  `lxr` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '联系人',
  `xxdz` varchar(1000) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '详细地址',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '收货地址' ROW_FORMAT = DYNAMIC;
CREATE TABLE `t_admin`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `username` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `password` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '密码',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;
CREATE TABLE `t_bk`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `bkName` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '分类名称',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '分类' ROW_FORMAT = DYNAMIC;
CREATE TABLE `t_bq`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `bqName` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '标签',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '标签' ROW_FORMAT = DYNAMIC;
CREATE TABLE `t_contact`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `customerId` int(11) NULL DEFAULT NULL COMMENT '用户',
  `phone` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '联系方式',
  `content` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '内容',
  `insertDate` datetime NULL DEFAULT NULL COMMENT '日期',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '建议' ROW_FORMAT = DYNAMIC;
CREATE TABLE `t_customer`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `username` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '账号',
  `password` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '密码',
  `customerName` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '姓名',
  `sex` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '性别',
  `address` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '地址',
  `phone` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '手机',
  `account` int(11) NULL DEFAULT NULL COMMENT '账户',
  `jf` int(11) NULL DEFAULT NULL COMMENT '积分',
  `headPic` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '头像',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '客户' ROW_FORMAT = DYNAMIC;
CREATE TABLE `t_jfdh`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `jfName` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '积分产品名称',
  `jfCost` int(11) NULL DEFAULT NULL COMMENT '积分数量',
  `jfPic` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '产品图片',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '积分兑换产品' ROW_FORMAT = DYNAMIC;
CREATE TABLE `t_kc`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `productId` int(11) NULL DEFAULT NULL COMMENT '产品',
  `kcNum` int(11) NULL DEFAULT NULL COMMENT '库存数量',
  `insertDate` datetime NULL DEFAULT NULL COMMENT '日期',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '库存' ROW_FORMAT = DYNAMIC;
CREATE TABLE `t_lbt`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `pic` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '图片',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '轮播图' ROW_FORMAT = DYNAMIC;
CREATE TABLE `t_message`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `customerId` int(11) NULL DEFAULT NULL COMMENT '用户',
  `messageContent` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '内容',
  `types` int(11) NULL DEFAULT NULL,
  `insertDate` datetime NULL DEFAULT NULL COMMENT '时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '信息交流' ROW_FORMAT = DYNAMIC;
CREATE TABLE `t_order`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `customerId` int(11) NULL DEFAULT NULL COMMENT '用户',
  `productDetail` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '订单详细',
  `allPrice` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '订单总价格',
  `status` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '状态',
  `orderNum` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '订单编号',
  `pl` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '物流信息',
  `insertDate` datetime NULL DEFAULT NULL COMMENT '日期',
  `userId` int(11) NULL DEFAULT NULL COMMENT '用户ID',
  `orderDate` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '订单日期',
  `address` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '地址',
  `lxr` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '联系人',
  `lxfs` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '联系方式',
  `pj` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '评价',
  `back` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '回复',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '订单' ROW_FORMAT = DYNAMIC;
CREATE TABLE `t_orderlist`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `customerId` int(11) NULL DEFAULT NULL COMMENT '用户',
  `orderId` int(11) NULL DEFAULT NULL COMMENT '订单',
  `productId` int(11) NULL DEFAULT NULL COMMENT '菜品',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '订单详情' ROW_FORMAT = DYNAMIC;
CREATE TABLE `t_pinglun`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `wdxxId` int(11) NULL DEFAULT NULL COMMENT '评论信息',
  `customerId` int(11) NULL DEFAULT NULL COMMENT '评论人',
  `content` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '评论内容',
  `insertDate` datetime NULL DEFAULT NULL COMMENT '评论日期',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '评论' ROW_FORMAT = DYNAMIC;
CREATE TABLE `t_pinglun_product`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `productId` int(11) NULL DEFAULT NULL COMMENT '评论信息',
  `customerId` int(11) NULL DEFAULT NULL COMMENT '评论人',
  `content` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '评论内容',
  `insertDate` datetime NULL DEFAULT NULL COMMENT '评论日期',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;
CREATE TABLE `t_product`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `productName` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '产品名称',
  `productPic1` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '图片1',
  `productPic2` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '图片2',
  `productPic3` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '图片3',
  `productPic4` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '图片4',
  `price` int(11) NULL DEFAULT NULL COMMENT '价格',
  `oldPrice` int(11) NULL DEFAULT NULL COMMENT '原价',
  `content` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '内容',
  `nums` int(11) NULL DEFAULT NULL COMMENT '数量',
  `tjxj` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '推荐星级',
  `status` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '状态',
  `typesId` int(11) NULL DEFAULT NULL COMMENT '分类',
  `jf` int(11) NULL DEFAULT NULL COMMENT '积分',
  `userId` int(11) NULL DEFAULT NULL COMMENT '商家',
  `bqId` int(11) NULL DEFAULT NULL COMMENT '标签',
  `djl` int(11) NULL DEFAULT NULL COMMENT '点击量',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '产品' ROW_FORMAT = DYNAMIC;
CREATE TABLE `t_productclick`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `productId` int(11) NULL DEFAULT NULL COMMENT '产品',
  `customerId` int(11) NULL DEFAULT NULL COMMENT '用户',
  `insertDate` datetime NULL DEFAULT NULL COMMENT '日期',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '产品点击' ROW_FORMAT = DYNAMIC;
CREATE TABLE `t_sc`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `customerId` int(11) NULL DEFAULT NULL COMMENT '用户',
  `productId` int(11) NULL DEFAULT NULL COMMENT '产品',
  `insertDate` datetime NULL DEFAULT NULL COMMENT '日期',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '收藏' ROW_FORMAT = DYNAMIC;
CREATE TABLE `t_shopcar`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `productId` int(11) NULL DEFAULT NULL COMMENT '产品',
  `num` int(11) NULL DEFAULT NULL COMMENT '数量',
  `customerId` int(11) NULL DEFAULT NULL COMMENT '用户ID',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '购物车' ROW_FORMAT = DYNAMIC;
CREATE TABLE `t_types`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `typesName` varchar(1000) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '分类',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '分类' ROW_FORMAT = DYNAMIC;
CREATE TABLE `t_user`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '账号',
  `password` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '密码',
  `name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '姓名',
  `gh` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '工号',
  `mobile` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '手机',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '普通员工' ROW_FORMAT = DYNAMIC;
CREATE TABLE `t_wdxx`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `customerId` int(11) NULL DEFAULT NULL COMMENT '我',
  `title` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '标题',
  `pic` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '图片',
  `content` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '内容',
  `zan` int(11) NULL DEFAULT NULL COMMENT '赞',
  `insertDate` datetime NULL DEFAULT NULL COMMENT '发布日期',
  `nologin` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '游客是否可见',
  `bkId` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '我的消息' ROW_FORMAT = DYNAMIC;
CREATE TABLE `t_xiaoxi`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `customerId` int(11) NULL DEFAULT NULL COMMENT '用户',
  `title` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '标题',
  `content` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '内容',
  `insertDate` datetime NULL DEFAULT NULL COMMENT '日期',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '消息' ROW_FORMAT = DYNAMIC;
CREATE TABLE `t_zx`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '标题',
  `content` varchar(1024) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '内容',
  `pic` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '图片',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '资讯' ROW_FORMAT = DYNAMIC;
SET FOREIGN_KEY_CHECKS=1;
-- DEMO
INSERT INTO t_types(id,typesName) VALUES(1,'收藏摆件'),(2,'毛绒玩具');
INSERT INTO t_user(id,name) VALUES(1,'演示店铺');
INSERT INTO t_customer(id,username,customerName,account,jf) VALUES(1,'demo1','访客甲',0,0),(2,'demo2','访客乙',0,0),(3,'demo3','访客丙',0,0);
INSERT INTO t_product(id,productName,productPic1,price,oldPrice,content,nums,tjxj,status,typesId,jf,userId,djl) VALUES (1,'纪念手幅','resource/demo/item1.jpg',10,15,'虚构演示商品',50,'5','上架',1,10,1,0);
INSERT INTO t_product(id,productName,productPic1,price,oldPrice,content,nums,tjxj,status,typesId,jf,userId,djl) VALUES (2,'人形立牌','resource/demo/item2.jpg',20,25,'虚构演示商品',50,'5','上架',1,10,1,0);
INSERT INTO t_product(id,productName,productPic1,price,oldPrice,content,nums,tjxj,status,typesId,jf,userId,djl) VALUES (3,'红色礼盒','resource/demo/item3.jpeg',30,35,'虚构演示商品',50,'5','上架',1,10,1,0);
INSERT INTO t_product(id,productName,productPic1,price,oldPrice,content,nums,tjxj,status,typesId,jf,userId,djl) VALUES (4,'签绘照片','resource/demo/item4.jpeg',40,45,'虚构演示商品',50,'5','上架',1,10,1,0);
INSERT INTO t_product(id,productName,productPic1,price,oldPrice,content,nums,tjxj,status,typesId,jf,userId,djl) VALUES (5,'毛绒挂件','resource/demo/item5.jpeg',50,55,'虚构演示商品',50,'5','上架',2,10,1,0);
INSERT INTO t_product(id,productName,productPic1,price,oldPrice,content,nums,tjxj,status,typesId,jf,userId,djl) VALUES (6,'白色兔偶','resource/demo/item6.jpeg',60,65,'虚构演示商品',50,'5','上架',2,10,1,0);
INSERT INTO t_product(id,productName,productPic1,price,oldPrice,content,nums,tjxj,status,typesId,jf,userId,djl) VALUES (7,'熊猫玩偶','resource/demo/item7.jpeg',70,75,'虚构演示商品',50,'5','上架',2,10,1,0);
INSERT INTO t_product(id,productName,productPic1,price,oldPrice,content,nums,tjxj,status,typesId,jf,userId,djl) VALUES (8,'小羊公仔','resource/demo/item8.jpeg',80,85,'虚构演示商品',50,'5','上架',2,10,1,0);
INSERT INTO t_lbt(id,pic) VALUES(1,'resource/b1.jpg'),(2,'resource/b2.jpg');
INSERT INTO t_productclick(id,customerId,productId,insertDate) VALUES
(1,1,1,NOW()),(2,1,1,NOW()),(3,1,1,NOW()),(4,1,2,NOW()),(5,2,2,NOW()),(6,2,3,NOW()),(7,3,3,NOW()),(8,3,4,NOW());
