package com.yoouki.shop.controller;

import com.yoouki.shop.common.Result;
import com.yoouki.shop.entity.Product;
import com.yoouki.shop.entity.ProductSeries;
import com.yoouki.shop.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

/**
 * 管理端商品接口，全部走 /api/admin/** ，由 AdminAuthInterceptor 校验登录态
 */
@RestController
@RequestMapping("/api/admin")
public class AdminProductController {

    @Autowired
    private ProductService productService;

    @GetMapping("/products")
    public Result<List<Product>> list() {
        return Result.ok(productService.listAllForAdmin());
    }

    @GetMapping("/products/{id}")
    public Result<Product> get(@PathVariable Long id) {
        return Result.ok(productService.getForAdmin(id));
    }

    @GetMapping("/series")
    public Result<List<ProductSeries>> series() {
        return Result.ok(productService.listSeries());
    }

    public static class SeriesRequest {
        public String name;
        public Integer sortOrder;
    }

    @PostMapping("/series")
    public Result<ProductSeries> createSeries(@RequestBody SeriesRequest req) {
        return Result.ok(productService.createSeries(req.name, req.sortOrder));
    }

    @PutMapping("/series/{id}")
    public Result<ProductSeries> updateSeries(@PathVariable Long id, @RequestBody SeriesRequest req) {
        return Result.ok(productService.updateSeries(id, req.name, req.sortOrder));
    }

    @DeleteMapping("/series/{id}")
    public Result<Void> deleteSeries(@PathVariable Long id) {
        productService.deleteSeries(id);
        return Result.ok();
    }

    public static class ReorderRequest {
        public List<Long> ids;
    }

    @PostMapping("/series/reorder")
    public Result<Void> reorderSeries(@RequestBody ReorderRequest req) {
        productService.reorderSeries(req.ids);
        return Result.ok();
    }

    @PostMapping("/products")
    public Result<Product> create(@RequestBody Product product) {
        return Result.ok(productService.create(product));
    }

    @PutMapping("/products/{id}")
    public Result<Product> update(@PathVariable Long id, @RequestBody Product product) {
        return Result.ok(productService.update(id, product));
    }

    public static class StatusRequest {
        public Integer status; // 1=上架 0=下架
    }

    @PutMapping("/products/{id}/status")
    public Result<Void> updateStatus(@PathVariable Long id, @RequestBody StatusRequest req) {
        productService.updateStatus(id, req.status);
        return Result.ok();
    }

    @DeleteMapping("/products/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        productService.delete(id);
        return Result.ok();
    }

    public static class BatchRequest {
        public List<Long> ids;
        public Integer status;
    }

    @PostMapping("/products/batch-status")
    public Result<Void> batchStatus(@RequestBody BatchRequest req) {
        productService.batchStatus(req.ids, req.status == null ? 1 : req.status);
        return Result.ok();
    }

    @PostMapping("/products/batch-delete")
    public Result<Void> batchDelete(@RequestBody BatchRequest req) {
        productService.batchDelete(req.ids);
        return Result.ok();
    }

    @PostMapping("/products/{id}/clone")
    public Result<Product> clone(@PathVariable Long id) {
        return Result.ok(productService.clone(id));
    }

    public static class BatchPriceRequest {
        public List<Long> ids;
        public String mode; // percent / add
        public java.math.BigDecimal value;
    }

    @PostMapping("/products/batch-price")
    public Result<Void> batchPrice(@RequestBody BatchPriceRequest req) {
        productService.batchPrice(req.ids, req.mode, req.value);
        return Result.ok();
    }

    @PostMapping("/products/reorder")
    public Result<Void> reorder(@RequestBody ReorderRequest req) {
        productService.reorderProducts(req.ids);
        return Result.ok();
    }

    @GetMapping("/products/export")
    public void export(javax.servlet.http.HttpServletResponse response) throws java.io.IOException {
        response.setContentType("text/csv;charset=UTF-8");
        response.setHeader("Content-Disposition", "attachment; filename=products.csv");
        response.getWriter().write(productService.exportCsv());
    }

    @PostMapping("/products/import")
    public Result<Integer> importCsv(@RequestBody Map<String, String> body) {
        return Result.ok(productService.importCsv(body.get("content")));
    }
}
