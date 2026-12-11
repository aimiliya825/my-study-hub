package com.mystudy.mapper;

import com.mystudy.pojo.ErrorBook;
import com.mystudy.pojo.ErrorQueryParam;
import org.apache.ibatis.annotations.*;

import java.time.LocalDateTime;
import java.util.List;

@Mapper
public interface ErrorBookMapper {

    List<ErrorBook> list(ErrorQueryParam param);

    @Select("SELECT id, error_code, title, category, symptom, root_cause, solution, plan_id, review_count, mastery_score, create_time, update_time " +
            "FROM error_book WHERE id = #{id}")
    ErrorBook getById(Integer id);

    @Insert("INSERT INTO error_book (error_code, title, category, symptom, root_cause, solution, plan_id, review_count, mastery_score, create_time, update_time) " +
            "VALUES (#{errorCode}, #{title}, #{category}, #{symptom}, #{rootCause}, #{solution}, #{planId}, #{reviewCount}, #{masteryScore}, #{createTime}, #{updateTime})")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    void insert(ErrorBook errorBook);

    void updateById(ErrorBook errorBook);

    void deleteByIds(@Param("ids") List<Integer> ids);

    /** 原子复习打卡：复习次数 +1、熟练度累加 score */
    @Update("UPDATE error_book SET review_count = review_count + 1, mastery_score = mastery_score + #{score}, update_time = #{updateTime} WHERE id = #{id}")
    void recordReview(@Param("id") Integer id, @Param("score") Integer score, @Param("updateTime") LocalDateTime updateTime);

    /** 逻辑外键保护：删除计划前统计其下是否有错题 */
    @Select("SELECT COUNT(*) FROM error_book WHERE plan_id = #{planId}")
    Integer countByPlanId(Integer planId);
}
