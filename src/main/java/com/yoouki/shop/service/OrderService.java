package com.yoouki.shop.service;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.yoouki.shop.common.BizException;
import com.yoouki.shop.entity.Coupon;
import com.yoouki.shop.entity.Order;
import com.yoouki.shop.entity.Product;
import com.yoouki.shop.mapper.CouponMapper;
import com.yoouki.shop.mapper.OrderMapper;
import com.yoouki.shop.mapper.ProductMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

@Service
public class OrderService {

    @Autowired
    private OrderMapper orderMapper;

    @Autowired
    private ProductMapper productMapper;

    @Autowired
    private CouponMapper couponMapper;

    @Autowired
    private SettingService settingService;

    @Autowired
    private CacheService cacheService;

    /** 买家下单（含收件信息、购买份数、优惠码）：生成订单号，等待线下扫码支付后联系确认 */
    public Order createOrder(Long productId, String payMethod, String contact,
                              String buyerName, String buyerPhone, String buyerAddress,
                              Integer quantity, String couponCode) {
        Product product = productMapper.selectById(productId);
        if (product == null || product.getStatus() == null || product.getStatus() != 1) {
            throw new BizException("商品不存在或已下架");
        }
        if (!"ALIPAY".equals(payMethod) && !"WECHAT".equals(payMethod)) {
            throw new BizException("请选择支付方式");
        }
        int qty = (quantity == null || quantity < 1) ? 1 : quantity;
        if (qty > 999) {
            throw new BizException("购买份数不合法");
        }
        // 库存校验（stock = -1 表示不限）
        if (product.getStock() != null && product.getStock() >= 0 && product.getStock() < qty) {
            throw new BizException("库存不足，当前仅剩 " + product.getStock() + " 件");
        }

        BigDecimal unitPrice = effectivePrice(product);
        BigDecimal subtotal = unitPrice.multiply(BigDecimal.valueOf(qty));

        BigDecimal discountAmount = BigDecimal.ZERO;
        String appliedCoupon = "";
        if (couponCode != null && !couponCode.trim().isEmpty()) {
            Coupon coupon = couponMapper.findValidByCode(couponCode.trim().toUpperCase());
            if (coupon == null) {
                throw new BizException("优惠码无效或已停用");
            }
            if (coupon.getExpireTime() != null && coupon.getExpireTime().isBefore(java.time.LocalDateTime.now())) {
                throw new BizException("优惠码已过期");
            }
            if (coupon.getMaxUses() != null && coupon.getMaxUses() > 0
                    && (coupon.getUsedCount() == null ? 0 : coupon.getUsedCount()) >= coupon.getMaxUses()) {
                throw new BizException("优惠码已达使用次数上限");
            }
            if (coupon.getMinAmount() != null && subtotal.compareTo(coupon.getMinAmount()) < 0) {
                throw new BizException("订单金额未达优惠码门槛 ¥" + coupon.getMinAmount());
            }
            BigDecimal finalTotal = subtotal.multiply(coupon.getDiscountRate()).setScale(2, RoundingMode.HALF_UP);
            discountAmount = subtotal.subtract(finalTotal);
            appliedCoupon = coupon.getCode();
            subtotal = finalTotal;
            Coupon cu = new Coupon();
            cu.setId(coupon.getId());
            cu.setUsedCount((coupon.getUsedCount() == null ? 0 : coupon.getUsedCount()) + 1);
            couponMapper.updateById(cu);
        }

        Order order = new Order();
        order.setOrderNo(genOrderNo());
        order.setProductId(product.getId());
        order.setProductName(product.getName() + (product.getSpec() != null ? " " + product.getSpec() : ""));
        order.setUnitPrice(unitPrice);
        order.setQuantity(qty);
        order.setCouponCode(appliedCoupon);
        order.setDiscountAmount(discountAmount);
        order.setPrice(subtotal);
        order.setPayMethod(payMethod);
        order.setPayStatus("PENDING");
        order.setContact(contact == null ? "" : contact.trim());
        order.setBuyerName(buyerName == null ? "" : buyerName.trim());
        order.setBuyerPhone(buyerPhone == null ? "" : buyerPhone.trim());
        order.setBuyerAddress(buyerAddress == null ? "" : buyerAddress.trim());
        orderMapper.insert(order);
        // 扣减库存（-1 不限库存不扣）；售罄自动下架开关开启时库存归零则下架
        if (product.getStock() != null && product.getStock() >= 0) {
            int left = product.getStock() - qty;
            Product stockUpdate = new Product();
            stockUpdate.setId(product.getId());
            stockUpdate.setStock(left);
            if (left <= 0 && settingService.getBool("auto_off", false)) {
                stockUpdate.setStatus(0);
            }
            productMapper.updateById(stockUpdate);
        }
        return order;
    }

    /** 限时折扣生效价：在折扣时间窗内且设置了折扣价时用折扣价，否则原价 */
    public static BigDecimal effectivePrice(Product p) {
        java.time.LocalDateTime now = java.time.LocalDateTime.now();
        if (p.getSalePrice() != null
                && (p.getSaleStart() == null || !now.isBefore(p.getSaleStart()))
                && (p.getSaleEnd() == null || !now.isAfter(p.getSaleEnd()))) {
            return p.getSalePrice();
        }
        return p.getPrice();
    }

    /** 买家查询订单：订单号 + 手机号后四位核对 */
    public Order lookupOrder(String orderNo, String phone) {
        if (isBlank(orderNo) || isBlank(phone)) {
            throw new BizException("请输入订单号和手机号");
        }
        Order order = orderMapper.selectOne(
                new QueryWrapper<Order>().eq("order_no", orderNo.trim()));
        if (order == null || order.getBuyerPhone() == null
                || !order.getBuyerPhone().trim().endsWith(phone.trim())) {
            throw new BizException("未找到匹配的订单，请检查订单号和手机号是否正确");
        }
        return order;
    }

    private boolean isBlank(String s) {
        return s == null || s.trim().isEmpty();
    }

    public List<Order> listAllForAdmin() {
        return listForAdmin(null, null, null, null);
    }

    /** 管理端订单列表：支持关键词（订单号/手机号/姓名/商品）、状态、日期范围筛选 */
    public List<Order> listForAdmin(String keyword, String status, String startDate, String endDate) {
        return orderMapper.selectList(buildOrderQuery(keyword, status, startDate, endDate));
    }

    private QueryWrapper<Order> buildOrderQuery(String keyword, String status, String startDate, String endDate) {
        QueryWrapper<Order> qw = new QueryWrapper<Order>().orderByDesc("create_time");
        if (!isBlank(keyword)) {
            String k = keyword.trim();
            qw.and(w -> w.like("order_no", k)
                    .or().like("buyer_phone", k)
                    .or().like("buyer_name", k)
                    .or().like("product_name", k));
        }
        if (!isBlank(status)) {
            qw.eq("pay_status", status.trim());
        }
        if (!isBlank(startDate)) {
            qw.ge("DATE(create_time)", startDate.trim());
        }
        if (!isBlank(endDate)) {
            qw.le("DATE(create_time)", endDate.trim());
        }
        return qw;
    }

    /** 管理端订单分页列表 */
    public Map<String, Object> listForAdminPaged(String keyword, String status, String startDate, String endDate,
                                                 int page, int size) {
        com.baomidou.mybatisplus.extension.plugins.pagination.Page<Order> p =
                new com.baomidou.mybatisplus.extension.plugins.pagination.Page<>(Math.max(1, page), Math.max(1, Math.min(size, 100)));
        com.baomidou.mybatisplus.extension.plugins.pagination.Page<Order> result =
                orderMapper.selectPage(p, buildOrderQuery(keyword, status, startDate, endDate));
        Map<String, Object> m = new HashMap<>();
        m.put("total", result.getTotal());
        m.put("page", result.getCurrent());
        m.put("size", result.getSize());
        m.put("records", result.getRecords());
        return m;
    }

    /** 导出 CSV（带 BOM，Excel 打开中文不乱码） */
    public String exportCsv(String keyword, String status, String startDate, String endDate) {
        List<Order> orders = listForAdmin(keyword, status, startDate, endDate);
        StringBuilder sb = new StringBuilder();
        sb.append('﻿');
        sb.append("订单号,商品,数量,单价,优惠码,减免,金额,支付方式,状态,收货人,手机号,地址,快递单号,备注,下单时间\n");
        for (Order o : orders) {
            sb.append(csv(o.getOrderNo())).append(',')
              .append(csv(o.getProductName())).append(',')
              .append(o.getQuantity() == null ? 1 : o.getQuantity()).append(',')
              .append(o.getUnitPrice()).append(',')
              .append(csv(o.getCouponCode())).append(',')
              .append(o.getDiscountAmount()).append(',')
              .append(o.getPrice()).append(',')
              .append(csv(o.getPayMethod())).append(',')
              .append(csv(o.getPayStatus())).append(',')
              .append(csv(o.getBuyerName())).append(',')
              .append(csv(o.getBuyerPhone())).append(',')
              .append(csv(o.getBuyerAddress())).append(',')
              .append(csv(o.getTrackingNo())).append(',')
              .append(csv(o.getAdminNote())).append(',')
              .append(csv(o.getCreateTime() == null ? "" : o.getCreateTime().toString().replace('T', ' ')))
              .append('\n');
        }
        return sb.toString();
    }

    private String csv(String s) {
        if (s == null) return "";
        if (s.contains(",") || s.contains("\"") || s.contains("\n")) {
            return "\"" + s.replace("\"", "\"\"") + "\"";
        }
        return s;
    }

    public void updateNote(Long orderId, String note) {
        Order update = new Order();
        update.setId(orderId);
        update.setAdminNote(note == null ? "" : note.trim());
        orderMapper.updateById(update);
    }

    /** 删除订单（管理端清理无用订单） */
    public void deleteOrder(Long orderId) {
        Order exist = orderMapper.selectById(orderId);
        if (exist == null) throw new BizException("订单不存在");
        orderMapper.deleteById(orderId);
    }

    /** 按订单号查状态（前端轮询用，只返回基础信息） */
    public Map<String, Object> orderStatus(String orderNo) {
        if (isBlank(orderNo)) {
            throw new BizException("订单号不能为空");
        }
        Order order = orderMapper.selectOne(
                new QueryWrapper<Order>().eq("order_no", orderNo.trim()));
        if (order == null) {
            throw new BizException("订单不存在");
        }
        Map<String, Object> result = new HashMap<>();
        result.put("orderNo", order.getOrderNo());
        result.put("payStatus", order.getPayStatus());
        result.put("trackingNo", order.getTrackingNo());
        return result;
    }

    public void markPaid(Long orderId) {
        Order exist = orderMapper.selectById(orderId);
        if (exist == null) throw new BizException("订单不存在");
        boolean wasPaid = "PAID".equals(exist.getPayStatus());
        Order update = new Order();
        update.setId(orderId);
        update.setPayStatus("PAID");
        update.setPaidTime(java.time.LocalDateTime.now());
        orderMapper.updateById(update);
        // 首次标记已付款时累加商品销量
        if (!wasPaid && exist.getProductId() != null) {
            Product p = productMapper.selectById(exist.getProductId());
            if (p != null) {
                Product su = new Product();
                su.setId(p.getId());
                su.setSalesCount((p.getSalesCount() == null ? 0 : p.getSalesCount())
                        + (exist.getQuantity() == null ? 1 : exist.getQuantity()));
                productMapper.updateById(su);
            }
        }
    }

    /** 定时任务：超过 24 小时仍待付款的订单自动取消 */
    @org.springframework.scheduling.annotation.Scheduled(fixedDelay = 600000, initialDelay = 60000)
    public void autoCancelPending() {
        java.time.LocalDateTime cutoff = java.time.LocalDateTime.now().minusHours(24);
        List<Order> pending = orderMapper.selectList(new QueryWrapper<Order>()
                .eq("pay_status", "PENDING")
                .lt("create_time", cutoff));
        for (Order o : pending) {
            Order update = new Order();
            update.setId(o.getId());
            update.setPayStatus("CANCELLED");
            update.setCancelledTime(java.time.LocalDateTime.now());
            orderMapper.updateById(update);
        }
    }

    public long pendingCount() {
        return orderMapper.selectCount(new QueryWrapper<Order>().eq("pay_status", "PENDING"));
    }

    public void batchPaid(List<Long> ids) {
        if (ids == null) return;
        for (Long id : ids) markPaid(id);
    }

    public void batchCancel(List<Long> ids) {
        if (ids == null) return;
        for (Long id : ids) cancel(id);
    }

    /** 退款：仅已付款订单可退 */
    public void refund(Long orderId) {
        Order exist = orderMapper.selectById(orderId);
        if (exist == null) throw new BizException("订单不存在");
        if (!"PAID".equals(exist.getPayStatus())) throw new BizException("仅已付款订单可退款");
        Order update = new Order();
        update.setId(orderId);
        update.setPayStatus("REFUNDED");
        update.setRefundedTime(java.time.LocalDateTime.now());
        orderMapper.updateById(update);
    }

    /** 近 N 天订单/收款趋势 */
    public List<Map<String, Object>> trend(int days) {
        return cacheService.get("trend:" + days, () -> orderMapper.selectTrend(Math.max(1, Math.min(days, 90))));
    }

    /** 客户管理：按手机号聚合消费 */
    public List<Map<String, Object>> customers() {
        return cacheService.get("customers", () -> orderMapper.selectCustomers());
    }

    public void cancel(Long orderId) {
        Order update = new Order();
        update.setId(orderId);
        update.setPayStatus("CANCELLED");
        update.setCancelledTime(java.time.LocalDateTime.now());
        orderMapper.updateById(update);
    }

    public void updateTrackingNo(Long orderId, String trackingNo) {
        Order update = new Order();
        update.setId(orderId);
        String tn = trackingNo == null ? "" : trackingNo.trim();
        update.setTrackingNo(tn);
        if (!tn.isEmpty()) update.setShippedTime(java.time.LocalDateTime.now());
        orderMapper.updateById(update);
    }

    /** 订单统计：总览 + 今日已付款 */
    public Map<String, Object> getStatistics(String startDate, String endDate) {
        return cacheService.get("stats:" + startDate + ":" + endDate, () -> loadStatistics(startDate, endDate));
    }

    private Map<String, Object> loadStatistics(String startDate, String endDate) {
        Map<String, Object> overall = orderMapper.selectOrderStatistics(startDate, endDate);
        Map<String, Object> today = orderMapper.selectTodayStatistics();
        Map<String, Object> result = new HashMap<>(overall);
        result.putAll(today);
        return result;
    }

    public Map<String, Object> getStatistics() {
        return getStatistics(null, null);
    }

    private String genOrderNo() {
        return "YK" + System.currentTimeMillis() + UUID.randomUUID().toString().substring(0, 6).toUpperCase();
    }
}
