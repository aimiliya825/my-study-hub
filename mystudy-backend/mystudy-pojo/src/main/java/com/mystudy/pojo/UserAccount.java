package com.mystudy.pojo;

import lombok.Data;
import java.time.LocalDateTime;

@Data
public class UserAccount {
    private Integer id;
    private String username;
    private String password;
    private String nickname;
    private String avatar;
    private String motto;
    private LocalDateTime createTime;
    private LocalDateTime updateTime;
}
