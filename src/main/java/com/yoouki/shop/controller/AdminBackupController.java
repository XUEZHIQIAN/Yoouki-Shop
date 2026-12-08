package com.yoouki.shop.controller;

import com.yoouki.shop.common.Result;
import com.yoouki.shop.service.BackupService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/admin")
public class AdminBackupController {

    @Autowired
    private BackupService backupService;

    @GetMapping("/backups")
    public Result<List<Map<String, Object>>> list() {
        return Result.ok(backupService.list());
    }

    @PostMapping("/backups")
    public Result<String> backup() {
        try {
            return Result.ok(backupService.backup());
        } catch (Exception e) {
            return Result.fail("备份失败：" + e.getMessage());
        }
    }
}
