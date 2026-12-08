package com.yoouki.shop.config;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.ViewControllerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

@Configuration
public class WebMvcConfig implements WebMvcConfigurer {

    @Autowired
    private AdminAuthInterceptor adminAuthInterceptor;

    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        // 只拦截需要登录才能操作的管理端接口，登录接口本身不拦截
        registry.addInterceptor(adminAuthInterceptor)
                .addPathPatterns("/api/admin/**")
                .excludePathPatterns("/api/admin/login");
    }

    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        // 上传的图片（商品图/收款码）存放在运行目录 uploads/ 下，映射为 /uploads/** 访问
        registry.addResourceHandler("/uploads/**")
                .addResourceLocations("file:uploads/");
    }

    @Override
    public void addViewControllers(ViewControllerRegistry registry) {
        // 让 /simple 和 /simple/ 自动跳转到 /simple/index.html，避免 404
        registry.addViewController("/simple").setViewName("redirect:/simple/index.html");
        registry.addViewController("/simple/").setViewName("redirect:/simple/index.html");
    }

    /** 为 API 响应加 ETag，重复请求命中 304，减少传输 */
    @org.springframework.context.annotation.Bean
    public org.springframework.boot.web.servlet.FilterRegistrationBean<org.springframework.web.filter.ShallowEtagHeaderFilter> etagFilter() {
        org.springframework.boot.web.servlet.FilterRegistrationBean<org.springframework.web.filter.ShallowEtagHeaderFilter> bean =
                new org.springframework.boot.web.servlet.FilterRegistrationBean<>();
        bean.setFilter(new org.springframework.web.filter.ShallowEtagHeaderFilter());
        bean.addUrlPatterns("/api/*");
        bean.setOrder(1);
        return bean;
    }
}
