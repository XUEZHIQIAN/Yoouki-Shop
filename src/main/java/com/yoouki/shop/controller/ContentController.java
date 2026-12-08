package com.yoouki.shop.controller;

import com.yoouki.shop.common.Result;
import com.yoouki.shop.entity.Article;
import com.yoouki.shop.entity.Notice;
import com.yoouki.shop.service.ContentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

/**
 * 前台公开内容接口：公告 + 博客
 */
@RestController
@RequestMapping("/api")
public class ContentController {

    @Autowired
    private ContentService contentService;

    @Autowired
    private com.yoouki.shop.service.BannerService bannerService;

    @GetMapping("/notices")
    public Result<List<Notice>> notices() {
        return Result.ok(contentService.listEnabledNotices());
    }

    @GetMapping("/banners")
    public Result<List<com.yoouki.shop.entity.Banner>> banners() {
        return Result.ok(bannerService.listEnabled());
    }

    @GetMapping("/articles")
    public Result<List<Article>> articles() {
        return Result.ok(contentService.listEnabledArticles());
    }

    @GetMapping("/articles/{id}")
    public Result<Article> article(@PathVariable Long id) {
        return Result.ok(contentService.getArticle(id));
    }
}
