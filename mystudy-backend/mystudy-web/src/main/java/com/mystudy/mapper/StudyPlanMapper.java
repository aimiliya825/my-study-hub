package com.mystudy.mapper;

import com.mystudy.pojo.PlanQueryParam;
import com.mystudy.pojo.StudyPlan;
import org.apache.ibatis.annotations.*;

import java.util.List;

@Mapper
public interface StudyPlanMapper {

    List<StudyPlan> list(PlanQueryParam param);

    @Select("SELECT p.id, p.name, p.goal, p.begin_date, p.end_date, p.subject_id, p.create_time, p.update_time, s.name AS subject_name " +
            "FROM study_plan p LEFT JOIN subject s ON p.subject_id = s.id ORDER BY p.begin_date DESC")
    List<StudyPlan> findAll();

    @Select("SELECT id, name, goal, begin_date, end_date, subject_id, create_time, update_time FROM study_plan WHERE id = #{id}")
    StudyPlan getById(Integer id);

    @Insert("INSERT INTO study_plan (name, goal, begin_date, end_date, subject_id, create_time, update_time) " +
            "VALUES (#{name}, #{goal}, #{beginDate}, #{endDate}, #{subjectId}, #{createTime}, #{updateTime})")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    void insert(StudyPlan plan);

    void updateById(StudyPlan plan);

    @Delete("DELETE FROM study_plan WHERE id = #{id}")
    void deleteById(Integer id);
}
