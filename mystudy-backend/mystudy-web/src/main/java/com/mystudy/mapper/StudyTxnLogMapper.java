package com.mystudy.mapper;

import com.mystudy.pojo.StudyTxnLog;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface StudyTxnLogMapper {

    @Insert("INSERT INTO study_txn_log (operate_time, info) VALUES (#{operateTime}, #{info})")
    void insert(StudyTxnLog log);
}
