package com.yoouki.shop.config;

import com.yoouki.shop.service.AdminLogService;
import org.aspectj.lang.JoinPoint;
import org.aspectj.lang.annotation.AfterReturning;
import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.annotation.Pointcut;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;

import javax.servlet.http.HttpServletRequest;

/**
 * 记录管理端写操作（POST/PUT/DELETE）到操作日志
 */
@Aspect
@Component
public class AdminLogAspect {

    @Autowired
    private AdminLogService logService;

    @Autowired
    private com.yoouki.shop.service.CacheService cacheService;

    @Pointcut("within(com.yoouki.shop.controller.Admin*) && " +
            "(@annotation(org.springframework.web.bind.annotation.PostMapping) || " +
            " @annotation(org.springframework.web.bind.annotation.PutMapping) || " +
            " @annotation(org.springframework.web.bind.annotation.DeleteMapping))")
    public void adminWrite() {}

    @AfterReturning("adminWrite()")
    public void afterWrite(JoinPoint jp) {
        try {
            ServletRequestAttributes attrs = (ServletRequestAttributes) RequestContextHolder.getRequestAttributes();
            if (attrs == null) return;
            HttpServletRequest req = attrs.getRequest();
            String user = (String) req.getAttribute("adminUser");
            if (user == null) user = "admin";
            String action = req.getMethod() + " " + req.getRequestURI();
            StringBuilder detail = new StringBuilder();
            for (Object arg : jp.getArgs()) {
                if (arg == null) continue;
                String s = String.valueOf(arg);
                if (s.length() > 200) s = s.substring(0, 200) + "...";
                detail.append(s).append(' ');
            }
            logService.log(user, action, detail.toString().trim());
            cacheService.invalidateAll();
        } catch (Exception ignore) {
            // 日志失败不影响业务
        }
    }
}
