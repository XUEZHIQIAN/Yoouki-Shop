package com.yoouki.shop.service;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.yoouki.shop.entity.OperationLog;
import com.yoouki.shop.mapper.OperationLogMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class AdminLogService {

    @Autowired
    private OperationLogMapper logMapper;

    public void log(String user, String action, String detail) {
        OperationLog l = new OperationLog();
        l.setAdminUser(user == null ? "" : user);
        l.setAction(action == null ? "" : action);
        l.setDetail(detail == null ? "" : detail);
        logMapper.insert(l);
    }

    public List<OperationLog> listRecent(int limit) {
        return logMapper.selectList(new QueryWrapper<OperationLog>()
                .orderByDesc("id")
                .last("LIMIT " + Math.max(1, Math.min(limit, 500))));
    }
}
