package com.yoouki.shop.service;

import com.yoouki.shop.entity.Setting;
import com.yoouki.shop.mapper.SettingMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class SettingService {

    @Autowired
    private SettingMapper settingMapper;

    public String get(String key, String def) {
        Setting s = settingMapper.selectById(key);
        return s == null || s.getV() == null ? def : s.getV();
    }

    public boolean getBool(String key, boolean def) {
        return "1".equals(get(key, def ? "1" : "0"));
    }

    public void set(String key, String value) {
        Setting s = new Setting();
        s.setK(key);
        s.setV(value);
        if (settingMapper.selectById(key) == null) settingMapper.insert(s);
        else settingMapper.updateById(s);
    }
}
