package com.yoouki.shop.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@TableName("coupon")
public class Coupon {
    @TableId(type = IdType.AUTO)
    private Long id;
    private String code;
    private BigDecimal discountRate; // 0.90 = 9折
    private Integer enabled;
    private Integer maxUses;   // 0=不限
    private Integer usedCount;
    private LocalDateTime expireTime;
    private BigDecimal minAmount;
    private LocalDateTime createTime;
}
