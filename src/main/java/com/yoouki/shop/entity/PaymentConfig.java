package com.yoouki.shop.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.time.LocalDateTime;

@Data
@TableName("payment_config")
public class PaymentConfig {
    @TableId
    private Long id;
    private String alipayQrUrl;
    private String wechatQrUrl;
    private String whatsapp;
    private String telegram;
    private LocalDateTime updateTime;
}
