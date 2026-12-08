package com.yoouki.shop.service;

import com.github.benmanes.caffeine.cache.Cache;
import com.github.benmanes.caffeine.cache.Caffeine;
import org.springframework.stereotype.Service;

import java.time.Duration;
import java.util.function.Supplier;

/**
 * 热点读接口本地缓存（60s TTL）。管理端任何写操作后整体失效，保证一致性。
 */
@Service
public class CacheService {

    private final Cache<String, Object> cache = Caffeine.newBuilder()
            .maximumSize(500)
            .expireAfterWrite(Duration.ofSeconds(60))
            .build();

    @SuppressWarnings("unchecked")
    public <T> T get(String key, Supplier<T> loader) {
        return (T) cache.get(key, k -> loader.get());
    }

    public void invalidateAll() {
        cache.invalidateAll();
    }
}
