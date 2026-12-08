package com.yoouki.shop.controller;

import com.yoouki.shop.common.Result;
import com.yoouki.shop.entity.Product;
import com.yoouki.shop.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Map;

@RestController
public class ProductController {

    @Autowired
    private ProductService productService;

    /** 前台首页：按系列分组的上架商品列表 */
    @GetMapping("/api/products")
    public Result<List<Map<String, Object>>> list() {
        return Result.ok(productService.listOnSaleGroupedBySeries());
    }

    /** 前台商品详情：根据ID查单个商品 */
    @GetMapping("/api/products/{id}")
    public Result<Product> getById(@PathVariable Long id) {
        return Result.ok(productService.getById(id));
    }

    /** 商品二维码：扫码直达详情页 */
    @GetMapping("/api/products/{id}/qr")
    public void qr(@PathVariable Long id, javax.servlet.http.HttpServletRequest request,
                   javax.servlet.http.HttpServletResponse response) throws Exception {
        Product p = productService.getById(id);
        String base = request.getScheme() + "://" + request.getServerName()
                + (request.getServerPort() == 80 || request.getServerPort() == 443 ? "" : ":" + request.getServerPort());
        String url = base + "/product.html?id=" + p.getId();
        com.google.zxing.qrcode.decoder.ErrorCorrectionLevel level = com.google.zxing.qrcode.decoder.ErrorCorrectionLevel.M;
        java.util.Map<com.google.zxing.EncodeHintType, Object> hints = new java.util.HashMap<>();
        hints.put(com.google.zxing.EncodeHintType.CHARACTER_SET, "UTF-8");
        hints.put(com.google.zxing.EncodeHintType.ERROR_CORRECTION, level);
        hints.put(com.google.zxing.EncodeHintType.MARGIN, 1);
        com.google.zxing.common.BitMatrix matrix = new com.google.zxing.MultiFormatWriter()
                .encode(url, com.google.zxing.BarcodeFormat.QR_CODE, 300, 300, hints);
        response.setContentType("image/png");
        com.google.zxing.client.j2se.MatrixToImageWriter.writeToStream(matrix, "PNG", response.getOutputStream());
    }
}
