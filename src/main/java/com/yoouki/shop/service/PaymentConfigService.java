package com.yoouki.shop.service;

import com.yoouki.shop.entity.PaymentConfig;
import com.yoouki.shop.mapper.PaymentConfigMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class PaymentConfigService {

    @Autowired
    private PaymentConfigMapper mapper;

    public PaymentConfig get() {
        PaymentConfig config = mapper.selectById(1L);
        if (config == null) {
            config = new PaymentConfig();
            config.setId(1L);
            config.setAlipayQrUrl("");
            config.setWechatQrUrl("");
            config.setWhatsapp("");
            config.setTelegram("");
        }
        return config;
    }

    public void update(PaymentConfig config) {
        config.setId(1L);
        PaymentConfig exist = mapper.selectById(1L);
        if (exist == null) {
            mapper.insert(config);
        } else {
            mapper.updateById(config);
        }
    }
}
