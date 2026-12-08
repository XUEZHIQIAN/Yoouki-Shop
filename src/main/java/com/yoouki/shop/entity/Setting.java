package com.yoouki.shop.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

@Data
@TableName("setting")
public class Setting {
    @TableId
    private String k;
    private String v;
}
