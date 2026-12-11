package com.mystudy.mapper;

import com.mystudy.pojo.UserAccount;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

@Mapper
public interface UserAccountMapper {

    @Select("SELECT id, username, password, nickname, avatar, motto, create_time, update_time " +
            "FROM user_account WHERE username = #{username} AND password = #{password}")
    UserAccount findByUsernameAndPassword(@Param("username") String username, @Param("password") String password);

    @Select("SELECT id, username, nickname, avatar, motto, create_time, update_time " +
            "FROM user_account WHERE id = #{id}")
    UserAccount findById(Integer id);
}
