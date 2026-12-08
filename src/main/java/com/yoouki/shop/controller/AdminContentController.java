package com.yoouki.shop.controller;

import com.yoouki.shop.common.Result;
import com.yoouki.shop.entity.Article;
import com.yoouki.shop.entity.Notice;
import com.yoouki.shop.service.ContentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 管理端内容接口：公告 + 博客，走 /api/admin/** 鉴权
 */
@RestController
@RequestMapping("/api/admin")
public class AdminContentController {

    @Autowired
    private ContentService contentService;

    // ---------- 公告 ----------
    @GetMapping("/notices")
    public Result<List<Notice>> notices() {
        return Result.ok(contentService.listAllNotices());
    }

    @PostMapping("/notices")
    public Result<Notice> createNotice(@RequestBody Notice notice) {
        return Result.ok(contentService.createNotice(notice));
    }

    @PutMapping("/notices/{id}")
    public Result<Notice> updateNotice(@PathVariable Long id, @RequestBody Notice notice) {
        return Result.ok(contentService.updateNotice(id, notice));
    }

    @DeleteMapping("/notices/{id}")
    public Result<Void> deleteNotice(@PathVariable Long id) {
        contentService.deleteNotice(id);
        return Result.ok();
    }

    // ---------- 博客 ----------
    @GetMapping("/articles")
    public Result<List<Article>> articles() {
        return Result.ok(contentService.listAllArticles());
    }

    @PostMapping("/articles")
    public Result<Article> createArticle(@RequestBody Article article) {
        return Result.ok(contentService.createArticle(article));
    }

    @PutMapping("/articles/{id}")
    public Result<Article> updateArticle(@PathVariable Long id, @RequestBody Article article) {
        return Result.ok(contentService.updateArticle(id, article));
    }

    @DeleteMapping("/articles/{id}")
    public Result<Void> deleteArticle(@PathVariable Long id) {
        contentService.deleteArticle(id);
        return Result.ok();
    }
}
