package com.mystudy.service;

import com.mystudy.pojo.LoginInfo;
import com.mystudy.pojo.UserAccount;

public interface AuthService {
    LoginInfo login(UserAccount account);
    UserAccount getProfile(Integer userId);
}
