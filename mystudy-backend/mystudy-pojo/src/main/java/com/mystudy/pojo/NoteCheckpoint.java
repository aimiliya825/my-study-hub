package com.mystudy.pojo;

import lombok.Data;
import java.time.LocalDate;

/**
 * 笔记知识要点子表（对应 Tlias emp_expr 一对多子表范式）
 */
@Data
public class NoteCheckpoint {
    private Integer id;
    private Integer noteId;
    private LocalDate startDate;
    private LocalDate reviewDate;
    private String topic;
    private String takeaway;
}
