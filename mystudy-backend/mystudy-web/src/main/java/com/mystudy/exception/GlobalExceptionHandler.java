package com.mystudy.exception;

import com.mystudy.pojo.Result;
import lombok.extern.slf4j.Slf4j;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

/**
 * 全局异常分诊台：统一捕获系统异常并转换为前端友好的 Result 响应
 */
@Slf4j
@RestControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(BusinessException.class)
    public Result handleBusinessException(BusinessException e) {
        log.warn("业务校验拦截: {}", e.getMessage());
        return Result.error(e.getMessage());
    }

    @ExceptionHandler(DuplicateKeyException.class)
    public Result handleDuplicateKeyException(DuplicateKeyException e) {
        log.warn("唯一约束冲突: {}", e.getMessage());
        String msg = e.getMessage();
        if (msg != null && msg.contains("Duplicate entry")) {
            int idx = msg.indexOf("Duplicate entry");
            String sub = msg.substring(idx);
            String[] arr = sub.split(" ");
            if (arr.length > 2) {
                return Result.error(arr[2] + " 已存在，请勿重复录入！");
            }
        }
        return Result.error("名称或编号已存在，请更换后重试！");
    }

    @ExceptionHandler(Exception.class)
    public Result handleException(Exception e) {
        log.error("系统未捕获异常", e);
        return Result.error("服务器开小差了，请稍后查看后端日志排查！");
    }
}
