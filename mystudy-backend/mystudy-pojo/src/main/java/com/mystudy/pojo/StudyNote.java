package com.mystudy.pojo;

import lombok.Data;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

/**
 * 学习笔记主表实体（对应 Tlias emp 范式：支持 LEFT JOIN 学科名 & 一对多要点列表）
 */
@Data
public class StudyNote {
    private Integer id;
    private String noteCode;
    private String title;
    /** 难度：1入门 2进阶 3核心 4面试高频 */
    private Integer difficulty;
    /** 掌握状态：1未开始 2学习中 3已掌握 4待复习 */
    private Integer status;
    private Integer studyMinutes;
    private String coverImage;
    private LocalDate studyDate;
    /** 逻辑外键 -> subject.id（允许 NULL，代表未分类草稿） */
    private Integer subjectId;
    private String summary;
    private String content;
    private LocalDateTime createTime;
    private LocalDateTime updateTime;

    /** 联表展示字段（LEFT JOIN subject） */
    private String subjectName;

    /** 一对多子表：笔记知识要点清单（<collection> 回显与事务级联保存） */
    private List<NoteCheckpoint> checkpoints;
}
