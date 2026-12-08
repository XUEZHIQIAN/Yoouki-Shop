package com.yoouki.shop.service;

import com.yoouki.shop.common.BizException;
import com.yoouki.shop.common.JwtUtil;
import com.yoouki.shop.common.PasswordUtil;
import com.yoouki.shop.config.YooukiProperties;
import com.yoouki.shop.entity.Admin;
import com.yoouki.shop.mapper.AdminMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class AdminService {

    @Autowired
    private AdminMapper adminMapper;

    @Autowired
    private YooukiProperties properties;

    public String login(String username, String password) {
        if (username == null || password == null) {
            throw new BizException("请输入账号和密码");
        }
        Admin admin = adminMapper.findByUsername(username.trim());
        if (admin == null || !PasswordUtil.matches(password, admin.getSalt(), admin.getPasswordHash())) {
            throw new BizException("账号或密码错误");
        }
        return JwtUtil.generateToken(properties.getJwtSecret(), properties.getJwtExpireHours(), admin.getUsername());
    }

    public void changePassword(String username, String oldPassword, String newPassword) {
        Admin admin = adminMapper.findByUsername(username);
        if (admin == null || !PasswordUtil.matches(oldPassword, admin.getSalt(), admin.getPasswordHash())) {
            throw new BizException("原密码不正确");
        }
        if (newPassword == null || newPassword.length() < 6) {
            throw new BizException("新密码长度不能少于6位");
        }
        String newSalt = PasswordUtil.genSalt();
        Admin update = new Admin();
        update.setId(admin.getId());
        update.setSalt(newSalt);
        update.setPasswordHash(PasswordUtil.hash(newSalt, newPassword));
        adminMapper.updateById(update);
    }
}
