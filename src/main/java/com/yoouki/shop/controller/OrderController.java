package com.yoouki.shop.controller;

import com.yoouki.shop.common.Result;
import com.yoouki.shop.entity.Order;
import com.yoouki.shop.entity.PaymentConfig;
import com.yoouki.shop.service.OrderService;
import com.yoouki.shop.service.PaymentConfigService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api")
public class OrderController {

    @Autowired
    private OrderService orderService;

    @Autowired
    private PaymentConfigService paymentConfigService;

    public static class CreateOrderRequest {
        public Long productId;
        public String payMethod; // ALIPAY / WECHAT
        public String contact;   // 买家联系方式，方便对账（选填）
        public String buyerName;
        public String buyerPhone;
        public String buyerAddress;
        public Integer quantity;   // 购买份数，不传默认1
        public String couponCode;  // 优惠码，选填
    }

    /** 下单：生成订单号 + 返回收款二维码信息，买家扫码付款后通过 WhatsApp 联系确认 */
    @PostMapping("/orders")
    public Result<Map<String, Object>> createOrder(@RequestBody CreateOrderRequest req) {
        Order order = orderService.createOrder(req.productId, req.payMethod, req.contact,
                req.buyerName, req.buyerPhone, req.buyerAddress, req.quantity, req.couponCode);
        PaymentConfig config = paymentConfigService.get();

        // 备注建议：姓名 + 手机号后4位，方便商家在支付宝/微信账单里对上订单
        String phone = order.getBuyerPhone() == null ? "" : order.getBuyerPhone();
        String phoneTail = phone.length() >= 4 ? phone.substring(phone.length() - 4) : phone;
        String remarkTip = order.getBuyerName() + phoneTail;

        Map<String, Object> data = new HashMap<>();
        data.put("orderNo", order.getOrderNo());
        data.put("productName", order.getProductName());
        data.put("unitPrice", order.getUnitPrice());
        data.put("quantity", order.getQuantity());
        data.put("couponCode", order.getCouponCode());
        data.put("discountAmount", order.getDiscountAmount());
        data.put("price", order.getPrice());
        data.put("payMethod", order.getPayMethod());
        data.put("qrUrl", "ALIPAY".equals(order.getPayMethod()) ? config.getAlipayQrUrl() : config.getWechatQrUrl());
        data.put("whatsapp", config.getWhatsapp());
        data.put("telegram", config.getTelegram());
        data.put("remarkTip", remarkTip);
        return Result.ok(data);
    }

    public static class LookupRequest {
        public String orderNo;
        public String phone;
    }

    /** 买家查询订单状态：订单号 + 手机号（或手机号后4位） */
    @PostMapping("/orders/lookup")
    public Result<Order> lookupOrder(@RequestBody LookupRequest req) {
        return Result.ok(orderService.lookupOrder(req.orderNo, req.phone));
    }

    /** 前台展示用：获取 WhatsApp / Telegram 联系方式 */
    @GetMapping("/contact")
    public Result<Map<String, Object>> contact() {
        PaymentConfig config = paymentConfigService.get();
        Map<String, Object> data = new HashMap<>();
        data.put("whatsapp", config.getWhatsapp());
        data.put("telegram", config.getTelegram());
        return Result.ok(data);
    }

    /** 按订单号查状态（前端轮询用，只返回基础信息） */
    @GetMapping("/orders/status")
    public Result<Map<String, Object>> orderStatus(@RequestParam String orderNo) {
        return Result.ok(orderService.orderStatus(orderNo));
    }
}
