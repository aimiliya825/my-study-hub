package com.mystudy.pojo;

import lombok.Data;
import java.time.LocalDateTime;

/**
 * 全系统 AOP 学习足迹与操作审计日志（对应 Tlias operate_log）
 */
@Data
public class OperateLog {
    private Integer id;
    private Integer operateUserId;
    private LocalDateTime operateTime;
    private String className;
    private String methodName;
    private String methodParams;
    private String returnValue;
    private Long costTime;

    /** LEFT JOIN user_account */
    private String operatorName;
}
