package com.mystudy.pojo;

import lombok.Data;
import java.time.LocalDateTime;

/**
 * 错题与 Bug 复盘本实体（对应 Tlias student 范式：支持复习次数与熟练度原子累加）
 */
@Data
public class ErrorBook {
    private Integer id;
    private String errorCode;
    private String title;
    /** 错误分类：1HTTP/406/401 2MyBatis/SQL 3Spring事务/IoC 4Vue3/跨域 5Nginx/Docker 6其他 */
    private Integer category;
    private String symptom;
    private String rootCause;
    private String solution;
    /** 逻辑外键 -> study_plan.id */
    private Integer planId;
    private Integer reviewCount;
    private Integer masteryScore;
    private LocalDateTime createTime;
    private LocalDateTime updateTime;

    /** 联表展示字段 */
    private String planName;
}
