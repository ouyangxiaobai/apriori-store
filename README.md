# 明星周边商城 · Apriori 推荐实验

[99源码网 · 项目介绍](https://ym.maptoface.com/archives/59152) ｜ Java 8 · Spring MVC · JdbcTemplate · JSP · MySQL

一个用户把同一张手幅点开三次，另两个人各看过一次立牌。哪件商品能进入频繁项集？仓库用八条虚构点击记录、两个 JUnit 测试和七张原版截图，把算法结果与首页展示分开验证。

![商城首页](docs/0.jpg)

## 先看两排商品

“最新周边”按商品编号倒序取四条。“大家都在看”先统计浏览过同一商品的顾客人数，再查询商品并随机补位。两个区域都可能出现同一件商品，排在第一张也不代表支持度最高。

| 最新周边与推荐入口 | 商品分类与筛选 |
| --- | --- |
| ![最新周边](docs/1.jpg) | ![分类](docs/2.jpg) |

## 不启动网站也能测试

使用 JDK 8 和 Maven 3.9，在项目根目录执行以下命令。第一次运行需要下载 Maven 依赖。

~~~shell
mvn -Dtest=ApriotiTest test
~~~

原项目将算法类命名为 Aprioti。测试文件位于 src/test/java/com/sxl/controller/suanfa/ApriotiTest.java。每次实验前后都清空共享结果，保证两组输入互不影响。

| 顾客 | 按时间记录的商品编号 | 传入算法的集合 |
| --- | --- | --- |
| 甲 | 1、1、1、2 | 1、2 |
| 乙 | 2、3 | 2、3 |
| 丙 | 3、4 | 3、4 |

FrontController.tuijiansuanfa 将每位顾客的商品编号放入 TreeSet。同一顾客连续点击三次编号 1，集合中仍只有一个 1。Aprioti.min_support_count 为 2，统计的是包含该项的顾客集合数。

- 原始数据中，1 号手幅有三次点击，只有甲看过。2 号立牌和 3 号礼盒各有两名顾客看过。测试得到的去重编号是 2、3。
- 把甲的一次手幅点击改到乙名下，总点击量仍是八次。手幅达到两名顾客的门槛，测试结果变为 1、2、3。此时甲乙都看过 1 和 2，二项集也会贡献编号。

测试断言的是去重后的编号集合。returnout 会遍历各级频繁项集，一个商品可能出现多次。最终页面还会执行 SQL 查询，不能把结果数组的长度直接当成卡片数量。

![原版展示页面](docs/3.jpg)

## 在本地部署

### 1. 导入虚构数据

使用 MySQL 5.7。在项目根目录打开有建表权限的 MySQL 客户端，创建空库后导入。文件包含 23 张表、八件商品、三名虚构顾客和八次点击，无真实订单或管理员凭据。

~~~sql
CREATE DATABASE wl CHARACTER SET utf8 COLLATE utf8_general_ci;
USE wl;
SOURCE database/wl.sql
SELECT productId, COUNT(*) AS clicks, COUNT(DISTINCT customerId) AS viewers
FROM t_productclick GROUP BY productId ORDER BY productId;
~~~

预期商品 1 至 4 的点击次数分别为 3、2、2、1，浏览人数分别为 1、2、2、1。要在数据库中复现第二组输入，可在一次性演示库执行下面的语句。实验结束后将第 3 条记录的 customerId 改回 1。

~~~sql
UPDATE t_productclick SET customerId = 2 WHERE id = 3 AND productId = 1;
~~~

### 2. 构建和运行

准备一个只对 wl 库有读写权限的本地账号。运行以下命令，得到 target/apriori-store.war。

~~~shell
mvn package
~~~

使用单独的 Tomcat 9 实例，将 HTTP Connector 的 address 设为 127.0.0.1。先将 WAR 解压到该实例的 webapps/apriori-store 目录，在解压后的 WEB-INF/classes/system.properties 中填写 DATASOURCE_user 和 DATASOURCE_password。默认连接 127.0.0.1 的 3306 端口。不要把填过密码的文件提交到仓库。

启动 Tomcat，默认端口下访问 [首页](http://127.0.0.1:8080/apriori-store/front/index.html)、[商品列表](http://127.0.0.1:8080/apriori-store/front/all.html) 和 [立牌详情](http://127.0.0.1:8080/apriori-store/front/detail.html?id=2)。直接打开应用根地址会进入原有占位页。

### 3. 区分算法和页面结果

第一次查询从符合条件的编号中随机取最多八件。数量不足时，第二次查询从全库随机抽取差额，未排除首批商品。因此支持度不足的商品也可能出现在页面里，两个批次之间还可能重复。原算法的 AllItemSet 是静态集合，连续访问可能带入旧结果。改变样本后建议重启独立实例，或直接使用前面的单元测试。

## 其他页面

| 前台内容页 | 用户登录 |
| --- | --- |
| ![前台内容](docs/4.jpg) | ![用户登录](docs/6.jpg) |

![后台登录](docs/20.jpg)

以上图片取自原版运行环境，展示内容与精简演示库不同。当前副本按本地源码整理为 Maven WAR，数据访问使用 Spring JdbcTemplate。已在 JDK 8、Tomcat 9.0.62、MySQL 5.7 上完成打包和导入，首页、列表、详情、登录页及八张演示商品图均可访问。未测试支付、真实账户登录、后台操作和文件上传。旧版依赖和原有会话处理仅适合隔离环境中的学习实验。

## 许可

99源码网自有代码按 MIT 许可提供。保留原项目 com.sxl 包名、作者署名和第三方组件声明。图片、模板和第三方组件按各自授权使用。演示版移除了原数据库内容、历史上传目录、预编译依赖、未使用的外部服务样例和凭据，补充了构建配置与测试。
