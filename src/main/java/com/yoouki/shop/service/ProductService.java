package com.yoouki.shop.service;

import com.yoouki.shop.common.BizException;
import com.yoouki.shop.entity.Product;
import com.yoouki.shop.entity.ProductSeries;
import com.yoouki.shop.mapper.ProductMapper;
import com.yoouki.shop.mapper.ProductSeriesMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@Service
public class ProductService {

    @Autowired
    private ProductMapper productMapper;

    @Autowired
    private ProductSeriesMapper seriesMapper;

    @Autowired
    private CacheService cacheService;

    /** 前台：按系列分组的上架商品（缓存 60s） */
    public List<Map<String, Object>> listOnSaleGroupedBySeries() {
        return cacheService.get("products:grouped", this::loadGrouped);
    }

    private List<Map<String, Object>> loadGrouped() {
        List<Product> products = productMapper.listOnSaleSlim();
        Map<Long, Map<String, Object>> groupMap = new LinkedHashMap<>();
        for (Product p : products) {
            groupMap.computeIfAbsent(p.getSeriesId(), id -> {
                Map<String, Object> g = new LinkedHashMap<>();
                g.put("seriesId", id);
                g.put("seriesName", p.getSeriesName());
                g.put("products", new java.util.ArrayList<Product>());
                return g;
            });
            @SuppressWarnings("unchecked")
            List<Product> list = (List<Product>) groupMap.get(p.getSeriesId()).get("products");
            list.add(p);
        }
        return new java.util.ArrayList<>(groupMap.values());
    }

    /** 前台：根据ID查单个上架商品（带系列名，缓存 60s） */
    public Product getById(Long id) {
        return cacheService.get("product:" + id, () -> loadById(id));
    }

    private Product loadById(Long id) {
        Product product = productMapper.selectById(id);
        if (product == null || product.getStatus() == null || product.getStatus() != 1) {
            throw new BizException("商品不存在或已下架");
        }
        // 补系列名
        if (product.getSeriesId() != null) {
            ProductSeries series = seriesMapper.selectById(product.getSeriesId());
            if (series != null) {
                product.setSeriesName(series.getName());
            }
        }
        return product;
    }

    /** 管理端：所有商品（含下架，瘦身列表） */
    public List<Product> listAllForAdmin() {
        return productMapper.listAllSlim();
    }

    /** 管理端：单个商品全量（含 detail/images，编辑弹窗用） */
    public Product getForAdmin(Long id) {
        Product p = productMapper.selectById(id);
        if (p == null) throw new BizException("商品不存在");
        if (p.getSeriesId() != null) {
            ProductSeries s = seriesMapper.selectById(p.getSeriesId());
            if (s != null) p.setSeriesName(s.getName());
        }
        return p;
    }

    public List<ProductSeries> listSeries() {
        return seriesMapper.selectList(
                new com.baomidou.mybatisplus.core.conditions.query.QueryWrapper<ProductSeries>()
                        .orderByAsc("sort_order", "id"));
    }

    public ProductSeries createSeries(String name, Integer sortOrder) {
        if (name == null || name.trim().isEmpty()) {
            throw new BizException("系列名称不能为空");
        }
        ProductSeries s = new ProductSeries();
        s.setName(name.trim());
        s.setSortOrder(sortOrder == null ? 0 : sortOrder);
        s.setCreateTime(LocalDateTime.now());
        seriesMapper.insert(s);
        return s;
    }

    public ProductSeries updateSeries(Long id, String name, Integer sortOrder) {
        ProductSeries exist = seriesMapper.selectById(id);
        if (exist == null) {
            throw new BizException("系列不存在");
        }
        if (name != null && !name.trim().isEmpty()) {
            exist.setName(name.trim());
        }
        if (sortOrder != null) {
            exist.setSortOrder(sortOrder);
        }
        seriesMapper.updateById(exist);
        return exist;
    }

    /** 拖拽排序：按传入 id 顺序重写 sort_order */
    public void reorderSeries(List<Long> ids) {
        if (ids == null || ids.isEmpty()) throw new BizException("排序列表为空");
        for (int i = 0; i < ids.size(); i++) {
            ProductSeries s = seriesMapper.selectById(ids.get(i));
            if (s == null) continue;
            s.setSortOrder(i);
            seriesMapper.updateById(s);
        }
    }

    public void deleteSeries(Long id) {
        // 检查该系列下是否有商品
        long count = productMapper.selectCount(
                new com.baomidou.mybatisplus.core.conditions.query.QueryWrapper<Product>()
                        .eq("series_id", id));
        if (count > 0) {
            throw new BizException("该系列下有 " + count + " 个商品，请先移除或转移后再删除");
        }
        seriesMapper.deleteById(id);
    }

    public Product create(Product product) {
        validate(product);
        product.setId(null);
        if (product.getStatus() == null) {
            product.setStatus(1);
        }
        productMapper.insert(product);
        return product;
    }

    public Product update(Long id, Product product) {
        Product exist = productMapper.selectById(id);
        if (exist == null) {
            throw new BizException("商品不存在");
        }
        validate(product);
        product.setId(id);
        productMapper.updateById(product);
        // updateById 默认忽略 null 字段；折扣三字段需显式覆盖，才能"清空折扣"
        productMapper.update(null, new com.baomidou.mybatisplus.core.conditions.update.UpdateWrapper<Product>()
                .eq("id", id)
                .set("sale_price", product.getSalePrice())
                .set("sale_start", product.getSaleStart())
                .set("sale_end", product.getSaleEnd()));
        return productMapper.selectById(id);
    }

    /** 上架/下架切换 */
    public void updateStatus(Long id, int status) {
        Product exist = productMapper.selectById(id);
        if (exist == null) {
            throw new BizException("商品不存在");
        }
        Product update = new Product();
        update.setId(id);
        update.setStatus(status);
        productMapper.updateById(update);
    }

    public void delete(Long id) {
        productMapper.deleteById(id);
    }

    /** 批量上架/下架 */
    public void batchStatus(List<Long> ids, int status) {
        if (ids == null || ids.isEmpty()) throw new BizException("请选择商品");
        for (Long id : ids) {
            updateStatus(id, status);
        }
    }

    /** 批量删除 */
    public void batchDelete(List<Long> ids) {
        if (ids == null || ids.isEmpty()) throw new BizException("请选择商品");
        for (Long id : ids) {
            productMapper.deleteById(id);
        }
    }

    /** 克隆商品：复制一份，名称加（副本），默认下架、销量清零 */
    public Product clone(Long id) {
        Product src = productMapper.selectById(id);
        if (src == null) throw new BizException("商品不存在");
        Product copy = new Product();
        copy.setSeriesId(src.getSeriesId());
        copy.setName(src.getName() + "（副本）");
        copy.setSpec(src.getSpec());
        copy.setPrice(src.getPrice());
        copy.setStatus(0);
        copy.setSortOrder(src.getSortOrder());
        copy.setImageUrl(src.getImageUrl());
        copy.setRemark(src.getRemark());
        copy.setDetail(src.getDetail());
        copy.setStock(src.getStock());
        copy.setSalesCount(0);
        copy.setIsHot(src.getIsHot());
        copy.setIsRecommend(src.getIsRecommend());
        copy.setImages(src.getImages());
        productMapper.insert(copy);
        return copy;
    }

    /** 批量改价：mode=percent 按百分比（value=90 表示打9折）；mode=add 加减金额 */
    public void batchPrice(List<Long> ids, String mode, java.math.BigDecimal value) {
        if (ids == null || ids.isEmpty()) throw new BizException("请选择商品");
        if (value == null) throw new BizException("请输入数值");
        for (Long id : ids) {
            Product p = productMapper.selectById(id);
            if (p == null) continue;
            java.math.BigDecimal np;
            if ("percent".equals(mode)) {
                if (value.signum() <= 0 || value.compareTo(new java.math.BigDecimal("100")) > 0)
                    throw new BizException("百分比需在 1~100");
                np = p.getPrice().multiply(value).divide(new java.math.BigDecimal("100"), 2, java.math.RoundingMode.HALF_UP);
            } else {
                np = p.getPrice().add(value);
            }
            if (np.signum() < 0) np = java.math.BigDecimal.ZERO;
            Product u = new Product();
            u.setId(id);
            u.setPrice(np);
            productMapper.updateById(u);
        }
    }

    /** 商品拖拽排序：按传入顺序重写 sort_order */
    public void reorderProducts(List<Long> ids) {
        if (ids == null || ids.isEmpty()) throw new BizException("排序列表为空");
        for (int i = 0; i < ids.size(); i++) {
            Product u = new Product();
            u.setId(ids.get(i));
            u.setSortOrder(i);
            productMapper.updateById(u);
        }
    }

    /** 商品导出 CSV */
    public String exportCsv() {
        StringBuilder sb = new StringBuilder();
        sb.append('﻿');
        sb.append("id,系列,名称,规格,价格,库存,状态,热卖,推荐,备注\n");
        for (Product p : listAllForAdmin()) {
            sb.append(p.getId()).append(',')
              .append(csv(p.getSeriesName())).append(',')
              .append(csv(p.getName())).append(',')
              .append(csv(p.getSpec())).append(',')
              .append(p.getPrice()).append(',')
              .append(p.getStock() == null ? -1 : p.getStock()).append(',')
              .append(p.getStatus()).append(',')
              .append(p.getIsHot() == null ? 0 : p.getIsHot()).append(',')
              .append(p.getIsRecommend() == null ? 0 : p.getIsRecommend()).append(',')
              .append(csv(p.getRemark())).append('\n');
        }
        return sb.toString();
    }

    private String csv(String s) {
        if (s == null) return "";
        if (s.contains(",") || s.contains("\"") || s.contains("\n")) return "\"" + s.replace("\"", "\"\"") + "\"";
        return s;
    }

    /** 商品导入 CSV：列 名称,规格,价格,系列id,库存,备注；按名称+规格去重更新 */
    public int importCsv(String content) {
        String[] lines = content.replace("\r", "").split("\n");
        int n = 0;
        for (String line : lines) {
            if (line.trim().isEmpty()) continue;
            String[] c = parseCsvLine(line);
            if (c.length < 3) continue;
            if (c[0].trim().equals("名称") || c[0].trim().equalsIgnoreCase("name")) continue;
            String name = c[0].trim();
            String spec = c.length > 1 ? c[1].trim() : "";
            java.math.BigDecimal price;
            try { price = new java.math.BigDecimal(c[2].trim()); } catch (Exception e) { continue; }
            Long seriesId = c.length > 3 && !c[3].trim().isEmpty() ? Long.valueOf(c[3].trim()) : null;
            Integer stock = c.length > 4 && !c[4].trim().isEmpty() ? Integer.valueOf(c[4].trim()) : -1;
            String remark = c.length > 5 ? c[5].trim() : "";
            if (seriesId == null) {
                java.util.List<ProductSeries> ss = listSeries();
                seriesId = ss.isEmpty() ? null : ss.get(0).getId();
            }
            if (seriesId == null) continue;
            Product exist = productMapper.selectOne(new com.baomidou.mybatisplus.core.conditions.query.QueryWrapper<Product>()
                    .eq("name", name).eq("spec", spec).last("LIMIT 1"));
            if (exist != null) {
                Product u = new Product();
                u.setId(exist.getId());
                u.setPrice(price); u.setStock(stock); u.setRemark(remark);
                productMapper.updateById(u);
            } else {
                Product p = new Product();
                p.setSeriesId(seriesId); p.setName(name); p.setSpec(spec);
                p.setPrice(price); p.setStock(stock); p.setRemark(remark); p.setStatus(1);
                productMapper.insert(p);
            }
            n++;
        }
        return n;
    }

    private String[] parseCsvLine(String line) {
        java.util.List<String> out = new java.util.ArrayList<>();
        StringBuilder cur = new StringBuilder();
        boolean inQ = false;
        for (int i = 0; i < line.length(); i++) {
            char ch = line.charAt(i);
            if (inQ) {
                if (ch == '"') {
                    if (i + 1 < line.length() && line.charAt(i + 1) == '"') { cur.append('"'); i++; }
                    else inQ = false;
                } else cur.append(ch);
            } else {
                if (ch == '"') inQ = true;
                else if (ch == ',') { out.add(cur.toString()); cur.setLength(0); }
                else cur.append(ch);
            }
        }
        out.add(cur.toString());
        return out.toArray(new String[0]);
    }

    private void validate(Product product) {
        if (product.getSeriesId() == null) {
            throw new BizException("请选择商品系列");
        }
        if (product.getName() == null || product.getName().trim().isEmpty()) {
            throw new BizException("商品名称不能为空");
        }
        if (product.getPrice() == null || product.getPrice().signum() < 0) {
            throw new BizException("价格不合法");
        }
    }
}
