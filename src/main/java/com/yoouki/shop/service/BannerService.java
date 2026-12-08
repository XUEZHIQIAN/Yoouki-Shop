package com.yoouki.shop.service;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.yoouki.shop.common.BizException;
import com.yoouki.shop.entity.Banner;
import com.yoouki.shop.mapper.BannerMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class BannerService {

    @Autowired
    private BannerMapper bannerMapper;

    @Autowired
    private CacheService cacheService;

    public List<Banner> listEnabled() {
        return cacheService.get("banners:enabled", () -> bannerMapper.selectList(new QueryWrapper<Banner>()
                .eq("enabled", 1).orderByAsc("sort_order", "id")));
    }

    public List<Banner> listAll() {
        return bannerMapper.selectList(new QueryWrapper<Banner>().orderByAsc("sort_order", "id"));
    }

    public Banner create(Banner b) {
        if (b.getImageUrl() == null || b.getImageUrl().trim().isEmpty()) {
            throw new BizException("请上传 banner 图片");
        }
        b.setId(null);
        if (b.getEnabled() == null) b.setEnabled(1);
        if (b.getSortOrder() == null) b.setSortOrder(0);
        bannerMapper.insert(b);
        return b;
    }

    public Banner update(Long id, Banner b) {
        if (bannerMapper.selectById(id) == null) throw new BizException("banner 不存在");
        b.setId(id);
        bannerMapper.updateById(b);
        return bannerMapper.selectById(id);
    }

    public void delete(Long id) {
        bannerMapper.deleteById(id);
    }
}
