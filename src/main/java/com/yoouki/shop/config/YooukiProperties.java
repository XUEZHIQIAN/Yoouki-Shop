package com.yoouki.shop.config;

import lombok.Data;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

@Data
@Component
@ConfigurationProperties(prefix = "yoouki")
public class YooukiProperties {
    private String jwtSecret;
    private int jwtExpireHours = 12;
    private String adminEntry;
    private String whatsapp;
}
