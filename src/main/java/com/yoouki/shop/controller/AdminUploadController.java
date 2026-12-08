package com.yoouki.shop.controller;

import com.yoouki.shop.common.BizException;
import com.yoouki.shop.common.Result;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

/**
 * 图片上传：用于商品图/支付宝收款码/微信收款码
 * 文件保存到项目运行目录下的 uploads/ 文件夹，通过 /uploads/** 静态访问（见 WebMvcConfig）
 */
@RestController
@RequestMapping("/api/admin")
public class AdminUploadController {

    private static final String UPLOAD_DIR = "uploads";
    private static final long MAX_SIZE = 10L * 1024 * 1024;

    @PostMapping("/upload")
    public Result<Map<String, String>> upload(@RequestParam("file") MultipartFile file) {
        if (file == null || file.isEmpty()) {
            throw new BizException("请选择要上传的文件");
        }
        if (file.getSize() > MAX_SIZE) {
            throw new BizException("文件不能超过 10MB");
        }
        String original = file.getOriginalFilename();
        String ext = "";
        if (original != null && original.contains(".")) {
            ext = original.substring(original.lastIndexOf('.'));
        }
        // 仅允许常见图片格式，避免上传可执行文件
        String extLower = ext.toLowerCase();
        if (!extLower.matches("\\.(jpg|jpeg|png|gif|webp)")) {
            throw new BizException("仅支持 jpg/png/gif/webp 图片格式");
        }

        String filename = UUID.randomUUID().toString().replace("-", "") + extLower;
        try {
            File dir = new File(UPLOAD_DIR);
            if (!dir.exists()) {
                dir.mkdirs();
            }
            Files.copy(file.getInputStream(), Paths.get(UPLOAD_DIR, filename));
        } catch (IOException e) {
            throw new BizException("文件上传失败：" + e.getMessage());
        }

        Map<String, String> data = new HashMap<>();
        data.put("url", "/uploads/" + filename);
        return Result.ok(data);
    }
}
