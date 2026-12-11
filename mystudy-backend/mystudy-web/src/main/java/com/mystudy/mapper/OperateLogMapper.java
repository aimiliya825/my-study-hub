package com.mystudy.mapper;

import com.mystudy.pojo.OperateLog;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface OperateLogMapper {

    @Insert("INSERT INTO operate_log (operate_user_id, operate_time, class_name, method_name, method_params, return_value, cost_time) " +
            "VALUES (#{operateUserId}, #{operateTime}, #{className}, #{methodName}, #{methodParams}, #{returnValue}, #{costTime})")
    void insert(OperateLog log);

    List<OperateLog> list();
}
