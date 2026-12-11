package com.mystudy;

import com.mystudy.utils.CurrentHolder;
import com.mystudy.utils.JwtUtils;
import io.jsonwebtoken.Claims;
import org.junit.jupiter.api.Assertions;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.util.Map;

class JwtUtilsTest {

    @Test
    @DisplayName("JWT 签发与验签应正确还原载荷")
    void shouldGenerateAndParseJwtToken() {
        String token = JwtUtils.generateToken(Map.of("id", 1, "username", "admin"));
        Assertions.assertNotNull(token);
        Assertions.assertFalse(token.isBlank());

        Claims claims = JwtUtils.parseToken(token);
        Assertions.assertEquals(1, Integer.valueOf(claims.get("id").toString()));
        Assertions.assertEquals("admin", claims.get("username"));
    }

    @Test
    @DisplayName("被篡改的 JWT 必须验签失败抛出异常")
    void shouldRejectTamperedToken() {
        String token = JwtUtils.generateToken(Map.of("id", 1, "username", "admin"));
        String tampered = token + "hacked";
        Assertions.assertThrows(Exception.class, () -> JwtUtils.parseToken(tampered));
    }

    @Test
    @DisplayName("CurrentHolder ThreadLocal 存入后必须能正确清理")
    void shouldSetAndCleanThreadLocal() {
        CurrentHolder.setCurrentId(42);
        Assertions.assertEquals(42, CurrentHolder.getCurrentId());
        CurrentHolder.remove();
        Assertions.assertNull(CurrentHolder.getCurrentId());
    }
}
