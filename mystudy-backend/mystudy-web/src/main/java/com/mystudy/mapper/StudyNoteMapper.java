package com.mystudy.mapper;

import com.mystudy.pojo.NoteQueryParam;
import com.mystudy.pojo.StudyNote;
import org.apache.ibatis.annotations.*;

import java.util.List;

@Mapper
public interface StudyNoteMapper {

    /** 动态条件多表 LEFT JOIN 查询（配合 PageHelper 分页） */
    List<StudyNote> list(NoteQueryParam param);

    /** 一对多 <collection> 折叠回显：一次查询返回笔记 + 全部知识要点 */
    StudyNote getByIdWithCheckpoints(Integer id);

    /** 主键回填：INSERT 后自动把数据库自增 ID 写回 note.id，供批量保存子表使用 */
    @Options(useGeneratedKeys = true, keyProperty = "id")
    @Insert("INSERT INTO study_note (note_code, title, difficulty, status, study_minutes, cover_image, study_date, subject_id, summary, content, create_time, update_time) " +
            "VALUES (#{noteCode}, #{title}, #{difficulty}, #{status}, #{studyMinutes}, #{coverImage}, #{studyDate}, #{subjectId}, #{summary}, #{content}, #{createTime}, #{updateTime})")
    void insert(StudyNote note);

    /** 动态 <set> 更新笔记主表 */
    void updateById(StudyNote note);

    /** 动态 <foreach> 批量删除 */
    void deleteByIds(@Param("ids") List<Integer> ids);

    /** 逻辑外键保护：删除学科前统计其下是否有学习笔记 */
    @Select("SELECT COUNT(*) FROM study_note WHERE subject_id = #{subjectId}")
    Integer countBySubjectId(Integer subjectId);
}
