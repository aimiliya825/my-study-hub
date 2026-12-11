package com.mystudy.mapper;

import com.mystudy.pojo.Subject;
import org.apache.ibatis.annotations.*;

import java.util.List;

@Mapper
public interface SubjectMapper {

    @Select("SELECT id, name, description, create_time, update_time FROM subject ORDER BY update_time DESC, id DESC")
    List<Subject> findAll();

    @Select("SELECT id, name, description, create_time, update_time FROM subject WHERE id = #{id}")
    Subject findById(Integer id);

    @Insert("INSERT INTO subject (name, description, create_time, update_time) " +
            "VALUES (#{name}, #{description}, #{createTime}, #{updateTime})")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    void insert(Subject subject);

    @Update("UPDATE subject SET name = #{name}, description = #{description}, update_time = #{updateTime} WHERE id = #{id}")
    void update(Subject subject);

    @Delete("DELETE FROM subject WHERE id = #{id}")
    void deleteById(Integer id);
}
