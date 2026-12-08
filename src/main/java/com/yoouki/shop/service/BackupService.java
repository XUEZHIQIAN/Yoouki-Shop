package com.yoouki.shop.service;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Service;

import java.io.File;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.List;
import java.util.Map;

/**
 * 数据库自动备份：定时 mysqldump 到 backups/，保留最近 7 份
 */
@Service
public class BackupService {

    private static final String BACKUP_DIR = "backups";
    private static final int KEEP = 7;

    @Value("${spring.datasource.url}")
    private String jdbcUrl;

    @Value("${spring.datasource.username}")
    private String dbUser;

    @Value("${spring.datasource.password}")
    private String dbPassword;

    @Value("${yoouki.mysqldump-path:/usr/local/mysql/bin/mysqldump}")
    private String mysqldumpPath;

    private String dbName() {
        String s = jdbcUrl;
        int q = s.indexOf('?');
        if (q >= 0) s = s.substring(0, q);
        int slash = s.lastIndexOf('/');
        return slash >= 0 ? s.substring(slash + 1) : s;
    }

    /** 每天凌晨 3 点自动备份 */
    @Scheduled(cron = "0 0 3 * * ?")
    public void scheduledBackup() {
        try {
            backup();
        } catch (Exception e) {
            // 备份失败不影响业务
        }
    }

    public String backup() throws Exception {
        File dir = new File(BACKUP_DIR);
        if (!dir.exists()) dir.mkdirs();
        String stamp = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMdd-HHmmss"));
        String filename = dbName() + "-" + stamp + ".sql";
        File out = new File(dir, filename);

        ProcessBuilder pb = new ProcessBuilder(
                mysqldumpPath,
                "-u" + dbUser,
                "-p" + dbPassword,
                "--default-character-set=utf8mb4",
                "--single-transaction",
                dbName());
        pb.redirectOutput(out);
        pb.redirectErrorStream(false);
        Process p = pb.start();
        int code = p.waitFor();
        if (code != 0 || !out.exists() || out.length() == 0) {
            out.delete();
            throw new IllegalStateException("mysqldump 退出码 " + code);
        }
        prune();
        return filename;
    }

    private void prune() {
        File[] files = new File(BACKUP_DIR).listFiles((d, n) -> n.endsWith(".sql"));
        if (files == null || files.length <= KEEP) return;
        Arrays.sort(files, Comparator.comparingLong(File::lastModified).reversed());
        for (int i = KEEP; i < files.length; i++) {
            files[i].delete();
        }
    }

    public List<Map<String, Object>> list() {
        List<Map<String, Object>> result = new ArrayList<>();
        File[] files = new File(BACKUP_DIR).listFiles((d, n) -> n.endsWith(".sql"));
        if (files == null) return result;
        Arrays.sort(files, Comparator.comparingLong(File::lastModified).reversed());
        for (File f : files) {
            Map<String, Object> m = new java.util.HashMap<>();
            m.put("name", f.getName());
            m.put("size", f.length());
            m.put("time", LocalDateTime.ofInstant(
                    java.time.Instant.ofEpochMilli(f.lastModified()),
                    java.time.ZoneId.systemDefault()).format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss")));
            result.add(m);
        }
        return result;
    }
}
