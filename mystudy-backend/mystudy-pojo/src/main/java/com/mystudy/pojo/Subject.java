package com.mystudy.pojo;

import lombok.Data;
import java.time.LocalDateTime;

/**
 * 学科专栏实体（对应 Tlias dept 范式）
 */
@Data
public class Subject {
    private Integer id;
    private String name;
    private String description;
    private LocalDateTime createTime;
    private LocalDateTime updateTime;
}
