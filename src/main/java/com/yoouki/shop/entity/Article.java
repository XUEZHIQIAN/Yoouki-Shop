package com.yoouki.shop.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.time.LocalDateTime;

@Data
@TableName("article")
public class Article {
    @TableId(type = IdType.AUTO)
    private Long id;
    private String title;
    private String summary;
    private String content; // 富文本 HTML
    private String coverUrl;
    private Integer enabled; // 1=发布 0=草稿
    private LocalDateTime createTime;
    private LocalDateTime updateTime;
}
