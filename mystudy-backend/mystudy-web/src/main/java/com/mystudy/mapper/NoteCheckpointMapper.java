package com.mystudy.mapper;

import com.mystudy.pojo.NoteCheckpoint;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface NoteCheckpointMapper {

    /** <foreach> 批量插入多条知识要点 */
    void insertBatch(@Param("list") List<NoteCheckpoint> list);

    /** 根据笔记 ID 批量删除关联子表记录（用于删除笔记及“先删后增”修改） */
    void deleteByNoteIds(@Param("noteIds") List<Integer> noteIds);
}
