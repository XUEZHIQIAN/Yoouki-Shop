package com.yoouki.shop.controller;

import com.yoouki.shop.common.Result;
import com.yoouki.shop.entity.Order;
import com.yoouki.shop.entity.PaymentConfig;
import com.yoouki.shop.service.OrderService;
import com.yoouki.shop.service.PaymentConfigService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/admin")
public class AdminOrderController {

    @Autowired
    private OrderService orderService;

    @Autowired
    private PaymentConfigService paymentConfigService;

    @GetMapping("/orders")
    public Result<Map<String, Object>> list(@RequestParam(required = false) String keyword,
                                    @RequestParam(required = false) String status,
                                    @RequestParam(required = false) String startDate,
                                    @RequestParam(required = false) String endDate,
                                    @RequestParam(defaultValue = "1") int page,
                                    @RequestParam(defaultValue = "10") int size) {
        return Result.ok(orderService.listForAdminPaged(keyword, status, startDate, endDate, page, size));
    }

    @GetMapping("/orders/export")
    public void export(@RequestParam(required = false) String keyword,
                       @RequestParam(required = false) String status,
                       @RequestParam(required = false) String startDate,
                       @RequestParam(required = false) String endDate,
                       javax.servlet.http.HttpServletResponse response) throws java.io.IOException {
        String csv = orderService.exportCsv(keyword, status, startDate, endDate);
        response.setContentType("text/csv;charset=UTF-8");
        response.setHeader("Content-Disposition", "attachment; filename=orders.csv");
        response.getWriter().write(csv);
    }

    @GetMapping("/orders/trend")
    public Result<List<Map<String, Object>>> trend(@RequestParam(defaultValue = "7") int days) {
        return Result.ok(orderService.trend(days));
    }

    @GetMapping("/customers")
    public Result<List<Map<String, Object>>> customers() {
        return Result.ok(orderService.customers());
    }

    @PutMapping("/orders/{id}/note")
    public Result<Void> updateNote(@PathVariable Long id, @RequestBody Map<String, String> body) {
        orderService.updateNote(id, body.get("note"));
        return Result.ok();
    }

    @PutMapping("/orders/{id}/refund")
    public Result<Void> refund(@PathVariable Long id) {
        orderService.refund(id);
        return Result.ok();
    }

    @DeleteMapping("/orders/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        orderService.deleteOrder(id);
        return Result.ok();
    }

    public static class BatchOrderRequest {
        public List<Long> ids;
    }

    @PostMapping("/orders/batch-paid")
    public Result<Void> batchPaid(@RequestBody BatchOrderRequest req) {
        orderService.batchPaid(req.ids);
        return Result.ok();
    }

    @PostMapping("/orders/batch-cancel")
    public Result<Void> batchCancel(@RequestBody BatchOrderRequest req) {
        orderService.batchCancel(req.ids);
        return Result.ok();
    }

    @GetMapping("/orders/pending-count")
    public Result<Long> pendingCount() {
        return Result.ok(orderService.pendingCount());
    }

    @GetMapping("/orders/statistics")
    public Result<Map<String, Object>> statistics(@RequestParam(required = false) String startDate,
                                                  @RequestParam(required = false) String endDate) {
        return Result.ok(orderService.getStatistics(startDate, endDate));
    }

    @PutMapping("/orders/{id}/paid")
    public Result<Void> markPaid(@PathVariable Long id) {
        orderService.markPaid(id);
        return Result.ok();
    }

    @PutMapping("/orders/{id}/cancel")
    public Result<Void> cancel(@PathVariable Long id) {
        orderService.cancel(id);
        return Result.ok();
    }

    @PutMapping("/orders/{id}/tracking")
    public Result<Void> updateTracking(@PathVariable Long id, @RequestBody Map<String, String> body) {
        orderService.updateTrackingNo(id, body.get("trackingNo"));
        return Result.ok();
    }

    @GetMapping("/payment-config")
    public Result<PaymentConfig> getPaymentConfig() {
        return Result.ok(paymentConfigService.get());
    }

    @PutMapping("/payment-config")
    public Result<Void> updatePaymentConfig(@RequestBody PaymentConfig config) {
        paymentConfigService.update(config);
        return Result.ok();
    }
}
