package com.mystudy.pojo;

import lombok.Data;
import org.springframework.format.annotation.DateTimeFormat;
import java.time.LocalDate;

/**
 * 学习笔记条件分页查询 DTO
 */
@Data
public class NoteQueryParam {
    private Integer page = 1;
    private Integer pageSize = 10;
    private String title;
    private Integer difficulty;
    private Integer status;
    private Integer subjectId;
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate begin;
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate end;
}
