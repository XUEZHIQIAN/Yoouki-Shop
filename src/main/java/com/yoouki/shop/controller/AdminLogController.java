package com.yoouki.shop.controller;

import com.yoouki.shop.common.Result;
import com.yoouki.shop.entity.OperationLog;
import com.yoouki.shop.service.AdminLogService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/admin")
public class AdminLogController {

    @Autowired
    private AdminLogService logService;

    @GetMapping("/logs")
    public Result<List<OperationLog>> logs(@RequestParam(defaultValue = "100") int limit) {
        return Result.ok(logService.listRecent(limit));
    }
}
