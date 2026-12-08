-- ============================================
-- 数据库迁移：已有数据库请手动执行以下语句
-- ============================================
-- ALTER TABLE `payment_config` ADD COLUMN `telegram` VARCHAR(50) DEFAULT '' COMMENT 'Telegram联系方式' AFTER `whatsapp`;
-- ALTER TABLE `orders` ADD COLUMN `tracking_no` VARCHAR(50) DEFAULT '' COMMENT '快递单号' AFTER `discount_amount`;
-- ALTER TABLE `product` ADD COLUMN `detail` TEXT COMMENT '商品详情（富文本）' AFTER `remark`;
-- ============================================

CREATE TABLE IF NOT EXISTS `admin` (
  `id` BIGINT PRIMARY KEY AUTO_INCREMENT,
  `username` VARCHAR(50) NOT NULL UNIQUE,
  `password_hash` VARCHAR(128) NOT NULL COMMENT 'SHA-256(salt+password)',
  `salt` VARCHAR(32) NOT NULL,
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP
) COMMENT='管理员账号';

CREATE TABLE IF NOT EXISTS `product_series` (
  `id` BIGINT PRIMARY KEY AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL COMMENT '系列名称，如 香港流量卡系列',
  `sort_order` INT DEFAULT 0,
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP
) COMMENT='商品系列/分类';

CREATE TABLE IF NOT EXISTS `product` (
  `id` BIGINT PRIMARY KEY AUTO_INCREMENT,
  `series_id` BIGINT NOT NULL COMMENT '所属系列id',
  `name` VARCHAR(200) NOT NULL COMMENT '商品名称，如 鸭聊佳15g 90天',
  `spec` VARCHAR(200) DEFAULT '' COMMENT '规格说明，如 查询方式/激活方式',
  `price` DECIMAL(10,2) NOT NULL,
  `status` TINYINT NOT NULL DEFAULT 1 COMMENT '1=上架 0=下架',
  `sort_order` INT DEFAULT 0,
  `image_url` VARCHAR(500) DEFAULT '',
  `remark` VARCHAR(500) DEFAULT '',
  `detail` TEXT COMMENT '商品详情（富文本）',
  `sales_count` INT DEFAULT 0 COMMENT '已售数量',
  `stock` INT DEFAULT -1 COMMENT '库存，-1表示不限',
  `is_hot` TINYINT DEFAULT 0 COMMENT '热卖标记',
  `is_recommend` TINYINT DEFAULT 0 COMMENT '推荐标记',
  `images` TEXT COMMENT '多图JSON数组',
  `sale_price` DECIMAL(10,2) NULL COMMENT '限时折扣价',
  `sale_start` DATETIME NULL,
  `sale_end` DATETIME NULL,
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_series (`series_id`),
  INDEX idx_status (`status`)
) COMMENT='商品';

CREATE TABLE IF NOT EXISTS `orders` (
  `id` BIGINT PRIMARY KEY AUTO_INCREMENT,
  `order_no` VARCHAR(64) NOT NULL UNIQUE,
  `product_id` BIGINT NOT NULL,
  `product_name` VARCHAR(200) NOT NULL,
  `price` DECIMAL(10,2) NOT NULL,
  `pay_method` VARCHAR(20) DEFAULT '' COMMENT 'ALIPAY / WECHAT',
  `pay_status` VARCHAR(20) DEFAULT 'PENDING' COMMENT 'PENDING/PAID/CANCELLED',
  `contact` VARCHAR(200) DEFAULT '' COMMENT '买家联系方式，方便对账',
  `buyer_name` VARCHAR(100) DEFAULT '' COMMENT '收件人姓名',
  `buyer_phone` VARCHAR(50) DEFAULT '' COMMENT '收件人手机号',
  `buyer_address` VARCHAR(500) DEFAULT '' COMMENT '收件详细地址',
  `unit_price` DECIMAL(10,2) DEFAULT 0 COMMENT '商品单价',
  `quantity` INT DEFAULT 1 COMMENT '购买份数',
  `coupon_code` VARCHAR(50) DEFAULT '' COMMENT '使用的优惠码',
  `discount_amount` DECIMAL(10,2) DEFAULT 0 COMMENT '优惠减免金额',
  `tracking_no` VARCHAR(50) DEFAULT '' COMMENT '快递单号',
  `admin_note` VARCHAR(500) DEFAULT '' COMMENT '管理员备注',
  `paid_time` DATETIME NULL,
  `shipped_time` DATETIME NULL,
  `cancelled_time` DATETIME NULL,
  `refunded_time` DATETIME NULL,
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_order_no (`order_no`),
  INDEX idx_buyer_phone (`buyer_phone`)
) COMMENT='订单';

CREATE TABLE IF NOT EXISTS `coupon` (
  `id` BIGINT PRIMARY KEY AUTO_INCREMENT,
  `code` VARCHAR(50) NOT NULL UNIQUE COMMENT '优惠码',
  `discount_rate` DECIMAL(3,2) NOT NULL COMMENT '折扣率，如 0.90 表示9折',
  `enabled` TINYINT DEFAULT 1 COMMENT '1=启用 0=停用',
  `max_uses` INT DEFAULT 0 COMMENT '限用次数，0=不限',
  `used_count` INT DEFAULT 0,
  `expire_time` DATETIME NULL,
  `min_amount` DECIMAL(10,2) DEFAULT 0 COMMENT '最低消费门槛',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP
) COMMENT='优惠码';

CREATE TABLE IF NOT EXISTS `payment_config` (
  `id` BIGINT PRIMARY KEY AUTO_INCREMENT,
  `alipay_qr_url` VARCHAR(500) DEFAULT '' COMMENT '支付宝收款码图片地址',
  `wechat_qr_url` VARCHAR(500) DEFAULT '' COMMENT '微信收款码图片地址',
  `whatsapp` VARCHAR(50) DEFAULT '',
  `telegram` VARCHAR(50) DEFAULT '',
  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) COMMENT='收款方式配置';

CREATE TABLE IF NOT EXISTS `notice` (
  `id` BIGINT PRIMARY KEY AUTO_INCREMENT,
  `title` VARCHAR(200) NOT NULL COMMENT '公告标题',
  `content` TEXT COMMENT '公告内容',
  `enabled` TINYINT DEFAULT 1 COMMENT '1=启用 0=停用',
  `sort_order` INT DEFAULT 0,
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) COMMENT='公告';

CREATE TABLE IF NOT EXISTS `article` (
  `id` BIGINT PRIMARY KEY AUTO_INCREMENT,
  `title` VARCHAR(200) NOT NULL COMMENT '文章标题',
  `summary` VARCHAR(500) DEFAULT '' COMMENT '摘要',
  `content` TEXT COMMENT '正文（富文本HTML）',
  `cover_url` VARCHAR(500) DEFAULT '' COMMENT '封面图',
  `enabled` TINYINT DEFAULT 1 COMMENT '1=发布 0=草稿',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) COMMENT='博客文章';

-- 操作日志（升级脚本）
CREATE TABLE IF NOT EXISTS `operation_log` (
  `id` BIGINT PRIMARY KEY AUTO_INCREMENT,
  `admin_user` VARCHAR(50) DEFAULT '',
  `action` VARCHAR(100) DEFAULT '',
  `detail` VARCHAR(500) DEFAULT '',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP
) COMMENT='管理员操作日志';

CREATE TABLE IF NOT EXISTS `banner` (
  `id` BIGINT PRIMARY KEY AUTO_INCREMENT,
  `image_url` VARCHAR(500) NOT NULL COMMENT '轮播图地址',
  `link_url` VARCHAR(500) DEFAULT '' COMMENT '点击跳转链接',
  `sort_order` INT DEFAULT 0,
  `enabled` TINYINT DEFAULT 1,
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP
) COMMENT='首页轮播图';

CREATE TABLE IF NOT EXISTS `setting` (
  `k` VARCHAR(50) PRIMARY KEY,
  `v` VARCHAR(500) DEFAULT ''
) COMMENT='系统设置';

-- 性能索引
ALTER TABLE `orders` ADD INDEX idx_status_time (pay_status, create_time);
ALTER TABLE `orders` ADD INDEX idx_create_time (create_time);
ALTER TABLE `product` ADD INDEX idx_status_sort (status, sort_order);
