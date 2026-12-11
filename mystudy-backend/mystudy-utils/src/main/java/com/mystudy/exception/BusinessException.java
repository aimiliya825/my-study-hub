package com.mystudy.exception;

/**
 * 自定义业务异常（由 GlobalExceptionHandler 统一拦截返回友好错误提示）
 */
public class BusinessException extends RuntimeException {
    public BusinessException(String message) {
        super(message);
    }
}
