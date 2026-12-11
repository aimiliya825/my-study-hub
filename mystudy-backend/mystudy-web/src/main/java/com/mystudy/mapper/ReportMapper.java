package com.mystudy.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

import java.util.List;
import java.util.Map;

@Mapper
public interface ReportMapper {

    List<Map<String, Object>> countNoteByStatus();

    List<Map<String, Object>> countNoteByDifficulty();

    List<Map<String, Object>> countErrorByCategory();

    List<Map<String, Object>> countNoteBySubject();

    @Select("SELECT " +
            "(SELECT COUNT(*) FROM subject) AS subject_count, " +
            "(SELECT COUNT(*) FROM study_note) AS note_count, " +
            "(SELECT COUNT(*) FROM study_note WHERE status = 3) AS mastered_count, " +
            "(SELECT COALESCE(SUM(study_minutes), 0) FROM study_note) AS total_minutes, " +
            "(SELECT COUNT(*) FROM error_book) AS error_count, " +
            "(SELECT COALESCE(SUM(review_count), 0) FROM error_book) AS total_reviews")
    Map<String, Object> queryOverview();
}
