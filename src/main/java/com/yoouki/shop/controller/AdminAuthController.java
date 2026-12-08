package com.yoouki.shop.controller;

import com.yoouki.shop.common.Result;
import com.yoouki.shop.service.AdminService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/admin")
public class AdminAuthController {

    @Autowired
    private AdminService adminService;

    public static class LoginRequest {
        public String username;
        public String password;
    }

    public static class ChangePasswordRequest {
        public String username;
        public String oldPassword;
        public String newPassword;
    }

    /** 登录，不走 JWT 拦截器（见 WebMvcConfig 排除配置） */
    @PostMapping("/login")
    public Result<Map<String, Object>> login(@RequestBody LoginRequest req) {
        String token = adminService.login(req.username, req.password);
        Map<String, Object> data = new HashMap<>();
        data.put("token", token);
        return Result.ok(data);
    }

    /** 修改密码，需要已登录（走拦截器） */
    @PostMapping("/change-password")
    public Result<Void> changePassword(@RequestBody ChangePasswordRequest req) {
        adminService.changePassword(req.username, req.oldPassword, req.newPassword);
        return Result.ok();
    }
}
