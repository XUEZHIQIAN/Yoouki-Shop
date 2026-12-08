# Yoouki 流量卡商城

Spring Boot + MyBatis-Plus + MySQL 实现的电商网站，前台展示商品、下单收款，后台隐藏入口管理商品/订单/收款方式。

## 更新日志（这一版新增）

- 修复了弹窗无法关闭的 bug（`.modal-mask` 等元素的 CSS `display` 属性盖过了 `hidden` 属性，导致弹窗、后台登录框等元素无法正确隐藏，已在两套前端样式和后台样式里都修复）
- 主站（`static/index.html`）从深色改成了白天模式配色
- 商品支持上传图片（后台"商品管理"编辑弹窗里传，前台没传图就还是只显示商品名，不影响原有展示）
- 收款设置里的支付宝/微信收款码上传，属于原来就有的功能（后台"收款设置"页）
- 购买支持一次选多份，价格按数量累加
- 支持优惠码，下单时填写 `SIMSIM2026` 可打 9 折（在 `coupon` 表里配置，后台暂未做优惠码管理界面，需要改的话直接改数据库或者找我加）


## 目录结构

```
src/main/java/com/yoouki/shop/
  controller/   接口层（前台 + 管理端）
  service/      业务逻辑
  mapper/       MyBatis-Plus Mapper
  entity/       实体
  config/       JWT鉴权拦截器、静态资源映射、配置读取
  common/       统一返回体、异常处理、JWT/密码工具类
src/main/resources/
  application.yml   配置文件（数据库、JWT密钥、隐藏入口路径）
  schema.sql        建表脚本（首次启动自动执行）
  data.sql          初始数据（管理员账号 + 商品数据，首次启动自动执行）
  static/           前端页面（原生 HTML/CSS/JS，无需单独构建）
    index.html            前台首页
    admin-x7q9k2.html      后台管理隐藏入口（文件名请务必修改！见下方"安全建议"）
```

## 本地运行

1. 安装 JDK 8+、Maven、MySQL 5.7+
2. 创建数据库：`CREATE DATABASE yoouki_shop DEFAULT CHARACTER SET utf8mb4;`
3. 修改 `src/main/resources/application.yml` 里的数据库账号密码
4. 运行：`mvn spring-boot:run`
5. 首次启动会自动建表并插入初始数据（`spring.sql.init.mode: always`），**建表成功后请把这个值改回 `never`**，否则每次重启都会重复插入初始数据（虽然做了幂等判断，但正式环境不建议一直开着）
6. 访问 `http://localhost:8080` 看前台，`http://localhost:8080/admin-x7q9k2.html` 进后台

默认管理员账号：`admin` / `Yoouki@2026`
**登录后请立即在"账号设置"里修改密码。**

## 部署到阿里云 ECS（www.yoouki.com）

### 1. 服务器环境
```bash
# 以 Ubuntu/CentOS 为例，安装 JDK 和 MySQL
sudo apt update && sudo apt install -y openjdk-8-jdk mysql-server nginx
```

### 2. 打包
本地或者服务器上执行：
```bash
mvn clean package -DskipTests
# 生成 target/yoouki-shop.jar
```

### 3. 配置数据库
```sql
CREATE DATABASE yoouki_shop DEFAULT CHARACTER SET utf8mb4;
CREATE USER 'yoouki'@'localhost' IDENTIFIED BY '设置一个强密码';
GRANT ALL PRIVILEGES ON yoouki_shop.* TO 'yoouki'@'localhost';
FLUSH PRIVILEGES;
```
把 `application.yml` 里的 `spring.datasource` 三项改成上面的账号密码，`spring.sql.init.mode` 首次部署保持 `always`，跑起来确认表和数据都建好后改成 `never` 再重启一次。

### 4. 修改安全相关配置（重要，务必做）
- `application.yml` 里的 `yoouki.jwt-secret` 换成一串随机字符串（比如用 `openssl rand -hex 32` 生成）
- `yoouki.admin-entry` 改成你自己的随机值，同时把 `static/admin-x7q9k2.html` **改名**成对应的文件名（比如 `admin-8f2k91.html`），两边保持一致
- 登录后台改掉默认密码

### 5. 用 systemd 常驻运行
新建 `/etc/systemd/system/yoouki-shop.service`：
```ini
[Unit]
Description=Yoouki Shop
After=network.target mysql.service

[Service]
User=root
ExecStart=/usr/bin/java -jar /opt/yoouki-shop/yoouki-shop.jar
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
```
```bash
sudo mkdir -p /opt/yoouki-shop
sudo cp target/yoouki-shop.jar /opt/yoouki-shop/
sudo systemctl daemon-reload
sudo systemctl enable --now yoouki-shop
```

### 6. Nginx 反向代理 + 域名 + HTTPS
```nginx
server {
    listen 80;
    server_name www.yoouki.com;

    location / {
        proxy_pass http://127.0.0.1:8080;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
```
配置好之后：
1. 在阿里云 DNS 解析里把 `www.yoouki.com` 的 A 记录指向 ECS 公网 IP
2. 用 `certbot --nginx -d www.yoouki.com` 申请免费 HTTPS 证书（国内域名注意先完成 ICP 备案，否则阿里云会封禁 80/443 端口访问）

## 收款方式说明

个人/小规模经营很难拿到支付宝、微信支付的官方商户 API 资质（需要企业营业执照 + 对公账户），所以这版做的是**收款码模式**：
1. 后台"收款设置"里上传你自己的支付宝、微信收款二维码图片
2. 买家下单后系统生成订单号，展示对应的收款码
3. 买家扫码付款后点击"通过 WhatsApp 发送付款凭证"，自动打开 WhatsApp 并带上订单号和金额，你核实后去后台把订单标记"已付款"，再发货/开通

如果后续你注册了支付宝/微信支付的商户号，可以在 `OrderController` / `service` 层接入官方 SDK 做自动回调确认，不需要再手动核对，需要的话我可以再帮你加。

## 两套前端

项目里做了两套前台风格，共用同一个后端接口，你可以选一套当正式站点，或者都保留（比如一个当主站，一个当备用/测试）：

- `static/index.html`（深色科技风）—— 首页有大标题、按系列分组横向展示、下单信息选填
- `static/simple/index.html`（浅色简约风，参考 hksim.xyz 布局）—— 顶部只有"首页/查询订单"两个菜单，商品用 tab 分类切换成平铺网格，**下单前强制要求填写姓名、手机号、详细地址**，多了"查询订单"页面（订单号+手机号查询进度）

### 让 simple 版本作为网站首页
如果决定用简约版当正式站点，把 `static/index.html` 改名或删掉，再把 `static/simple/` 下的文件整体挪到 `static/` 根目录（保留 `css/`、`js/` 路径关系）即可，不需要改任何后端代码。

## 关于"付款后姓名/手机号/地址显示在支付宝微信"的说明

个人收款码（没有企业商户资质）无法让支付宝/微信自动在通知里显示买家姓名手机号地址，这是支付平台机制决定的，不是代码能解决的。这版做了两层保障：
1. **必填收货信息**：simple 版下单前强制填姓名、手机号、详细地址才能进入支付
2. **备注提示**：生成订单后页面会提示买家在支付宝/微信转账备注栏手动填写"姓名+手机号后4位"，方便你在自己的支付账单里对上单
3. **后台完整记录**：不管走不走备注，买家填的姓名/手机号/地址都完整存在后台"订单管理"里，一目了然

如果后续注册了支付宝/微信支付的官方商户号（需要企业营业执照+对公账户），可以对接官方 API，让订单信息作为 `body`/`attach` 参数传过去，那样你自己商户后台的账单详情里就会带上这些信息（但依然不会出现在买家收到的付款通知里，这是双方协议决定的，任何平台都一样）。

## 数据库变更说明

`orders` 表新增了 `buyer_name`、`buyer_phone`、`buyer_address`、`unit_price`、`quantity`、`coupon_code`、`discount_amount` 字段，并新增了 `coupon` 表（都已写进 `schema.sql` / `data.sql`）。如果你是在已经跑起来的旧库基础上升级，需要手动执行：
```sql
ALTER TABLE orders
  ADD COLUMN buyer_name VARCHAR(100) DEFAULT '' COMMENT '收件人姓名',
  ADD COLUMN buyer_phone VARCHAR(50) DEFAULT '' COMMENT '收件人手机号',
  ADD COLUMN buyer_address VARCHAR(500) DEFAULT '' COMMENT '收件详细地址',
  ADD COLUMN unit_price DECIMAL(10,2) DEFAULT 0 COMMENT '商品单价',
  ADD COLUMN quantity INT DEFAULT 1 COMMENT '购买份数',
  ADD COLUMN coupon_code VARCHAR(50) DEFAULT '' COMMENT '使用的优惠码',
  ADD COLUMN discount_amount DECIMAL(10,2) DEFAULT 0 COMMENT '优惠减免金额';

CREATE TABLE IF NOT EXISTS `coupon` (
  `id` BIGINT PRIMARY KEY AUTO_INCREMENT,
  `code` VARCHAR(50) NOT NULL UNIQUE COMMENT '优惠码',
  `discount_rate` DECIMAL(3,2) NOT NULL COMMENT '折扣率，如 0.90 表示9折',
  `enabled` TINYINT DEFAULT 1 COMMENT '1=启用 0=停用',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP
) COMMENT='优惠码';

INSERT INTO `coupon` (`code`, `discount_rate`, `enabled`) VALUES ('SIMSIM2026', 0.90, 1);
```



`data.sql` 里已经按你给的清单整理了商品（排除了接码授权、批量注册卡这类），系列可以在后台"分类管理"里继续新增，商品在"商品管理"里维护。价格填 0 会自动显示"售罄"。
