package com.yoouki.shop.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.yoouki.shop.entity.Admin;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

@Mapper
public interface AdminMapper extends BaseMapper<Admin> {
    @Select("SELECT * FROM admin WHERE username = #{username} LIMIT 1")
    Admin findByUsername(@Param("username") String username);
}
