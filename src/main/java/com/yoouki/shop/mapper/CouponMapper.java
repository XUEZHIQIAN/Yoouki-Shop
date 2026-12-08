package com.yoouki.shop.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.yoouki.shop.entity.Coupon;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

@Mapper
public interface CouponMapper extends BaseMapper<Coupon> {
    @Select("SELECT * FROM coupon WHERE code = #{code} AND enabled = 1 LIMIT 1")
    Coupon findValidByCode(@Param("code") String code);
}
