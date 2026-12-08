package com.yoouki.shop.service;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.yoouki.shop.common.BizException;
import com.yoouki.shop.entity.Article;
import com.yoouki.shop.entity.Notice;
import com.yoouki.shop.mapper.ArticleMapper;
import com.yoouki.shop.mapper.NoticeMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ContentService {

    @Autowired
    private NoticeMapper noticeMapper;

    @Autowired
    private ArticleMapper articleMapper;

    @Autowired
    private CacheService cacheService;

    // ---------- 公告 ----------
    public List<Notice> listEnabledNotices() {
        return cacheService.get("notices:enabled", () -> noticeMapper.selectList(new QueryWrapper<Notice>()
                .eq("enabled", 1)
                .orderByAsc("sort_order", "id")));
    }

    public List<Notice> listAllNotices() {
        return noticeMapper.selectList(new QueryWrapper<Notice>().orderByAsc("sort_order", "id"));
    }

    public Notice createNotice(Notice notice) {
        if (notice.getTitle() == null || notice.getTitle().trim().isEmpty()) {
            throw new BizException("公告标题不能为空");
        }
        notice.setId(null);
        if (notice.getEnabled() == null) notice.setEnabled(1);
        if (notice.getSortOrder() == null) notice.setSortOrder(0);
        noticeMapper.insert(notice);
        return notice;
    }

    public Notice updateNotice(Long id, Notice notice) {
        Notice exist = noticeMapper.selectById(id);
        if (exist == null) throw new BizException("公告不存在");
        notice.setId(id);
        noticeMapper.updateById(notice);
        return noticeMapper.selectById(id);
    }

    public void deleteNotice(Long id) {
        noticeMapper.deleteById(id);
    }

    // ---------- 博客 ----------
    public List<Article> listEnabledArticles() {
        return cacheService.get("articles:enabled", () -> articleMapper.selectList(new QueryWrapper<Article>()
                .eq("enabled", 1)
                .orderByDesc("create_time", "id")));
    }

    public List<Article> listAllArticles() {
        return articleMapper.selectList(new QueryWrapper<Article>().orderByDesc("create_time", "id"));
    }

    public Article getArticle(Long id) {
        return cacheService.get("article:" + id, () -> loadArticle(id));
    }

    private Article loadArticle(Long id) {
        Article a = articleMapper.selectById(id);
        if (a == null || a.getEnabled() == null || a.getEnabled() != 1) {
            throw new BizException("文章不存在或未发布");
        }
        return a;
    }

    public Article createArticle(Article article) {
        if (article.getTitle() == null || article.getTitle().trim().isEmpty()) {
            throw new BizException("文章标题不能为空");
        }
        article.setId(null);
        if (article.getEnabled() == null) article.setEnabled(1);
        articleMapper.insert(article);
        return article;
    }

    public Article updateArticle(Long id, Article article) {
        Article exist = articleMapper.selectById(id);
        if (exist == null) throw new BizException("文章不存在");
        article.setId(id);
        articleMapper.updateById(article);
        return articleMapper.selectById(id);
    }

    public void deleteArticle(Long id) {
        articleMapper.deleteById(id);
    }
}
