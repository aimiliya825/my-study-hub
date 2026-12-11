package com.mystudy.aop;

import com.mystudy.mapper.OperateLogMapper;
import com.mystudy.pojo.OperateLog;
import com.mystudy.utils.CurrentHolder;
import lombok.extern.slf4j.Slf4j;
import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.time.LocalDateTime;
import java.util.Arrays;

/**
 * Spring AOP 环绕通知：无侵入自动采集所有 @LogOperation 方法的耗时、参数与操作人
 */
@Slf4j
@Aspect
@Component
public class OperationLogAspect {

    @Autowired
    private OperateLogMapper operateLogMapper;

    @Around("@annotation(com.mystudy.anno.LogOperation)")
    public Object recordLog(ProceedingJoinPoint pjp) throws Throwable {
        long start = System.currentTimeMillis();
        Object result = pjp.proceed();
        long cost = System.currentTimeMillis() - start;

        OperateLog record = new OperateLog();
        record.setOperateUserId(CurrentHolder.getCurrentId());
        record.setOperateTime(LocalDateTime.now());
        record.setClassName(pjp.getTarget().getClass().getName());
        record.setMethodName(pjp.getSignature().getName());
        record.setMethodParams(truncate(Arrays.toString(pjp.getArgs()), 1900));
        record.setReturnValue(truncate(String.valueOf(result), 1900));
        record.setCostTime(cost);

        try {
            operateLogMapper.insert(record);
        } catch (Exception e) {
            log.warn("写入 AOP 操作日志失败（不影响主业务）: {}", e.getMessage());
        }
        return result;
    }

    private String truncate(String text, int maxLen) {
        if (text == null) return null;
        return text.length() <= maxLen ? text : text.substring(0, maxLen) + "...";
    }
}
