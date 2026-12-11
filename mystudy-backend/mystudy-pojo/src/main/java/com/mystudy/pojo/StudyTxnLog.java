package com.mystudy.pojo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.time.LocalDateTime;

/**
 * 笔记事务独立日志表（对应 Tlias emp_log，用于演示 Propagation.REQUIRES_NEW）
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class StudyTxnLog {
    private Integer id;
    private LocalDateTime operateTime;
    private String info;
}
