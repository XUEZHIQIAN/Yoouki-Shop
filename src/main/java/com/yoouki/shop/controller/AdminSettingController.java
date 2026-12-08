package com.yoouki.shop.controller;

import com.yoouki.shop.common.Result;
import com.yoouki.shop.service.SettingService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/admin")
public class AdminSettingController {

    @Autowired
    private SettingService settingService;

    @GetMapping("/settings")
    public Result<Map<String, String>> get() {
        Map<String, String> m = new HashMap<>();
        m.put("autoOff", settingService.get("auto_off", "0"));
        return Result.ok(m);
    }

    @PutMapping("/settings")
    public Result<Void> set(@RequestBody Map<String, String> body) {
        if (body.containsKey("autoOff")) settingService.set("auto_off", body.get("autoOff"));
        return Result.ok();
    }
}
