package com.yoouki.shop.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@TableName("orders")
public class Order {
    @TableId(type = IdType.AUTO)
    private Long id;
    @TableField("order_no")
    private String orderNo;
    private Long productId;
    private String productName;
    private BigDecimal price;
    private String payMethod;   // ALIPAY / WECHAT
    private String payStatus;   // PENDING / PAID / CANCELLED
    private String contact;
    private String buyerName;
    private String buyerPhone;
    private String buyerAddress;
    private BigDecimal unitPrice;
    private Integer quantity;
    private String couponCode;
    private BigDecimal discountAmount;
    private String trackingNo;
    private String adminNote;
    private LocalDateTime paidTime;
    private LocalDateTime shippedTime;
    private LocalDateTime cancelledTime;
    private LocalDateTime refundedTime;
    private LocalDateTime createTime;
}
