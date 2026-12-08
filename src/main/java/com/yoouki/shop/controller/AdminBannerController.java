package com.yoouki.shop.controller;

import com.yoouki.shop.common.Result;
import com.yoouki.shop.entity.Banner;
import com.yoouki.shop.service.BannerService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/admin")
public class AdminBannerController {

    @Autowired
    private BannerService bannerService;

    @GetMapping("/banners")
    public Result<List<Banner>> list() {
        return Result.ok(bannerService.listAll());
    }

    @PostMapping("/banners")
    public Result<Banner> create(@RequestBody Banner b) {
        return Result.ok(bannerService.create(b));
    }

    @PutMapping("/banners/{id}")
    public Result<Banner> update(@PathVariable Long id, @RequestBody Banner b) {
        return Result.ok(bannerService.update(id, b));
    }

    @DeleteMapping("/banners/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        bannerService.delete(id);
        return Result.ok();
    }
}
