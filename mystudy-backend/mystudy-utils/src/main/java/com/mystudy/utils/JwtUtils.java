package com.mystudy.utils;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.security.Keys;

import javax.crypto.SecretKey;
import java.nio.charset.StandardCharsets;
import java.util.Date;
import java.util.Map;

/**
 * JWT 令牌签发与验签工具类（JJWT 0.12.x 现代 API）
 * 生产环境优先读取环境变量 JWT_SECRET（长度需 >= 32 字节），避免密钥硬编码泄露
 */
public class JwtUtils {
    private static final String DEFAULT_SECRET = "MyStudyHub_FullStack_Jwt_Secret_Key_2026_Secure!";
    private static final long EXPIRE_MS = 12 * 60 * 60 * 1000L; // 12 小时有效

    private static SecretKey getSignKey() {
        String envSecret = System.getenv("JWT_SECRET");
        String activeSecret = (envSecret != null && envSecret.length() >= 32) ? envSecret : DEFAULT_SECRET;
        return Keys.hmacShaKeyFor(activeSecret.getBytes(StandardCharsets.UTF_8));
    }

    public static String generateToken(Map<String, Object> claims) {
        return Jwts.builder()
                .claims(claims)
                .expiration(new Date(System.currentTimeMillis() + EXPIRE_MS))
                .signWith(getSignKey())
                .compact();
    }

    public static Claims parseToken(String token) {
        return Jwts.parser()
                .verifyWith(getSignKey())
                .build()
                .parseSignedClaims(token)
                .getPayload();
    }
}
