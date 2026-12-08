package com.yoouki.shop.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.yoouki.shop.entity.Order;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;
import java.util.Map;

@Mapper
public interface OrderMapper extends BaseMapper<Order> {

    @Select("<script>" +
            "SELECT " +
            "  COUNT(*) AS totalCount, " +
            "  SUM(CASE WHEN pay_status = 'PENDING' THEN 1 ELSE 0 END) AS pendingCount, " +
            "  SUM(CASE WHEN pay_status = 'PAID' THEN 1 ELSE 0 END) AS paidCount, " +
            "  SUM(CASE WHEN pay_status = 'CANCELLED' THEN 1 ELSE 0 END) AS cancelledCount, " +
            "  SUM(CASE WHEN pay_status = 'REFUNDED' THEN 1 ELSE 0 END) AS refundedCount, " +
            "  COALESCE(SUM(price), 0) AS totalAmount, " +
            "  COALESCE(SUM(CASE WHEN pay_status = 'PAID' THEN price ELSE 0 END), 0) AS paidAmount, " +
            "  COALESCE(SUM(CASE WHEN pay_status = 'PENDING' THEN price ELSE 0 END), 0) AS pendingAmount, " +
            "  COALESCE(SUM(CASE WHEN pay_status = 'CANCELLED' THEN price ELSE 0 END), 0) AS cancelledAmount, " +
            "  COALESCE(SUM(CASE WHEN pay_status = 'REFUNDED' THEN price ELSE 0 END), 0) AS refundedAmount " +
            "FROM orders " +
            "WHERE 1=1 " +
            "<if test='startDate != null and startDate != \"\"'> AND DATE(create_time) &gt;= #{startDate} </if>" +
            "<if test='endDate != null and endDate != \"\"'> AND DATE(create_time) &lt;= #{endDate} </if>" +
            "</script>")
    Map<String, Object> selectOrderStatistics(@Param("startDate") String startDate, @Param("endDate") String endDate);

    @Select("SELECT " +
            "  COUNT(*) AS todayPaidCount, " +
            "  COALESCE(SUM(price), 0) AS todayPaidAmount " +
            "FROM orders " +
            "WHERE pay_status = 'PAID' AND DATE(create_time) = CURDATE()")
    Map<String, Object> selectTodayStatistics();

    @Select("SELECT DATE(create_time) AS d, " +
            "  COUNT(*) AS cnt, " +
            "  COALESCE(SUM(CASE WHEN pay_status = 'PAID' THEN price ELSE 0 END), 0) AS paidAmount " +
            "FROM orders " +
            "WHERE create_time >= DATE_SUB(CURDATE(), INTERVAL #{days} DAY) " +
            "GROUP BY DATE(create_time) ORDER BY d ASC")
    List<Map<String, Object>> selectTrend(@Param("days") int days);

    @Select("SELECT buyer_phone AS phone, " +
            "  MAX(buyer_name) AS name, " +
            "  COUNT(*) AS orderCount, " +
            "  SUM(CASE WHEN pay_status = 'PAID' THEN 1 ELSE 0 END) AS paidCount, " +
            "  COALESCE(SUM(CASE WHEN pay_status = 'PAID' THEN price ELSE 0 END), 0) AS totalPaid, " +
            "  MAX(create_time) AS lastOrder " +
            "FROM orders " +
            "WHERE buyer_phone IS NOT NULL AND buyer_phone != '' " +
            "GROUP BY buyer_phone ORDER BY totalPaid DESC")
    List<Map<String, Object>> selectCustomers();
}
