package com.yoouki.shop.common;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.SignatureAlgorithm;
import io.jsonwebtoken.security.Keys;

import java.security.Key;
import java.util.Date;

public class JwtUtil {

    public static String generateToken(String secret, int expireHours, String username) {
        Key key = Keys.hmacShaKeyFor(padSecret(secret));
        Date now = new Date();
        Date expire = new Date(now.getTime() + expireHours * 3600L * 1000L);
        return Jwts.builder()
                .setSubject(username)
                .setIssuedAt(now)
                .setExpiration(expire)
                .signWith(key, SignatureAlgorithm.HS256)
                .compact();
    }

    public static String parseUsername(String secret, String token) {
        Key key = Keys.hmacShaKeyFor(padSecret(secret));
        Claims claims = Jwts.parserBuilder()
                .setSigningKey(key)
                .build()
                .parseClaimsJws(token)
                .getBody();
        return claims.getSubject();
    }

    // HS256 要求密钥长度 >= 32 字节，做一下安全兜底
    private static byte[] padSecret(String secret) {
        StringBuilder sb = new StringBuilder(secret == null ? "" : secret);
        while (sb.length() < 32) {
            sb.append(secret == null ? "0" : secret);
        }
        return sb.toString().getBytes();
    }
}
