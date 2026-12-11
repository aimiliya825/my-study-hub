package com.mystudy.pojo;

import lombok.Data;
import java.time.LocalDate;
import java.time.LocalDateTime;

/**
 * 阶段学习计划实体（对应 Tlias clazz 范式：含 CASE WHEN 动态状态）
 */
@Data
public class StudyPlan {
    private Integer id;
    private String name;
    private String goal;
    private LocalDate beginDate;
    private LocalDate endDate;
    private Integer subjectId;
    private LocalDateTime createTime;
    private LocalDateTime updateTime;

    /** 联表字段 */
    private String subjectName;
    /** SQL CASE WHEN 动态计算：未开始 / 冲刺中 / 已结营 */
    private String status;
}
