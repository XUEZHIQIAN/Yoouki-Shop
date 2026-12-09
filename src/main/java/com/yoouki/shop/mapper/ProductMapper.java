package com.yoouki.shop.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.yoouki.shop.entity.Product;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface ProductMapper extends BaseMapper<Product> {

    /**
     * 查询上架商品，并带上系列名称，按系列排序、商品排序输出
     */
    @Select("SELECT p.*, s.name AS series_name FROM product p " +
            "LEFT JOIN product_series s ON p.series_id = s.id " +
            "WHERE p.status = 1 " +
            "ORDER BY s.sort_order ASC, p.sort_order ASC, p.id ASC")
    List<Product> listOnSaleWithSeries();

    /** 前台列表瘦身版：不返回 detail / images 大字段，减小响应体积 */
    @Select("SELECT p.id, p.series_id, p.name, p.spec, p.price, p.status, p.sort_order, " +
            "p.image_url, p.remark, p.sales_count, p.stock, p.is_hot, p.is_recommend, " +
            "p.sale_price, p.sale_start, p.sale_end, s.name AS series_name " +
            "FROM product p LEFT JOIN product_series s ON p.series_id = s.id " +
            "WHERE p.status = 1 " +
            "ORDER BY s.sort_order ASC, p.sort_order ASC, p.id ASC")
    List<Product> listOnSaleSlim();

    /**
     * 管理端查询全部商品（含下架），带系列名称
     */
    @Select("SELECT p.*, s.name AS series_name FROM product p " +
            "LEFT JOIN product_series s ON p.series_id = s.id " +
            "ORDER BY s.sort_order ASC, p.sort_order ASC, p.id ASC")
    List<Product> listAllWithSeries();

    /** 管理端列表瘦身版：不返回 detail / images 大字段 */
    @Select("SELECT p.id, p.series_id, p.name, p.spec, p.price, p.status, p.sort_order, " +
            "p.image_url, p.remark, p.sales_count, p.stock, p.is_hot, p.is_recommend, " +
            "p.sale_price, p.sale_start, p.sale_end, s.name AS series_name " +
            "FROM product p LEFT JOIN product_series s ON p.series_id = s.id " +
            "ORDER BY s.sort_order ASC, p.sort_order ASC, p.id ASC")
    List<Product> listAllSlim();
}
