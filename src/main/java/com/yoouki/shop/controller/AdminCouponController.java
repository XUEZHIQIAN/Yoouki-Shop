package com.yoouki.shop.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.yoouki.shop.common.BizException;
import com.yoouki.shop.common.Result;
import com.yoouki.shop.entity.Coupon;
import com.yoouki.shop.mapper.CouponMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.math.BigDecimal;
import java.util.List;

/**
 * 管理端优惠码管理
 */
@RestController
@RequestMapping("/api/admin")
public class AdminCouponController {

    @Autowired
    private CouponMapper couponMapper;

    @GetMapping("/coupons")
    public Result<List<Coupon>> list() {
        return Result.ok(couponMapper.selectList(new QueryWrapper<Coupon>().orderByDesc("id")));
    }

    @PostMapping("/coupons")
    public Result<Coupon> create(@RequestBody Coupon coupon) {
        validate(coupon);
        coupon.setId(null);
        coupon.setCode(coupon.getCode().trim().toUpperCase());
        if (coupon.getEnabled() == null) coupon.setEnabled(1);
        couponMapper.insert(coupon);
        return Result.ok(coupon);
    }

    @PutMapping("/coupons/{id}")
    public Result<Coupon> update(@PathVariable Long id, @RequestBody Coupon coupon) {
        Coupon exist = couponMapper.selectById(id);
        if (exist == null) throw new BizException("优惠码不存在");
        validate(coupon);
        coupon.setId(id);
        coupon.setCode(coupon.getCode().trim().toUpperCase());
        couponMapper.updateById(coupon);
        // 显式覆盖可空的过期时间，支持清空
        couponMapper.update(null, new com.baomidou.mybatisplus.core.conditions.update.UpdateWrapper<Coupon>()
                .eq("id", id).set("expire_time", coupon.getExpireTime()));
        return Result.ok(couponMapper.selectById(id));
    }

    @DeleteMapping("/coupons/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        couponMapper.deleteById(id);
        return Result.ok();
    }

    private void validate(Coupon c) {
        if (c.getCode() == null || c.getCode().trim().isEmpty()) throw new BizException("优惠码不能为空");
        if (c.getDiscountRate() == null
                || c.getDiscountRate().compareTo(BigDecimal.ZERO) <= 0
                || c.getDiscountRate().compareTo(BigDecimal.ONE) > 0) {
            throw new BizException("折扣率需在 0~1 之间，如 0.90 表示 9 折");
        }
    }
}
