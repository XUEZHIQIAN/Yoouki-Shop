package com.yoouki.shop.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@TableName("product")
public class Product {
    @TableId(type = IdType.AUTO)
    private Long id;
    private Long seriesId;
    private String name;
    private String spec;
    private BigDecimal price;
    private Integer status; // 1=上架 0=下架
    private Integer sortOrder;
    private String imageUrl;
    private String remark;
    private String detail;
    private Integer salesCount;
    private Integer stock; // -1 表示不限库存
    private Integer isHot;
    private Integer isRecommend;
    private String images; // JSON 数组：额外图片
    private BigDecimal salePrice;
    private LocalDateTime saleStart;
    private LocalDateTime saleEnd;
    private LocalDateTime createTime;
    private LocalDateTime updateTime;

    // 非数据库字段，返回给前端展示系列名
    @com.baomidou.mybatisplus.annotation.TableField(exist = false)
    private String seriesName;
}
