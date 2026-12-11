package com.mystudy.service.impl;

import com.mystudy.mapper.UserAccountMapper;
import com.mystudy.pojo.LoginInfo;
import com.mystudy.pojo.UserAccount;
import com.mystudy.service.AuthService;
import com.mystudy.utils.JwtUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.Map;

@Service
public class AuthServiceImpl implements AuthService {

    @Autowired
    private UserAccountMapper userAccountMapper;

    @Override
    public LoginInfo login(UserAccount account) {
        UserAccount user = userAccountMapper.findByUsernameAndPassword(account.getUsername(), account.getPassword());
        if (user == null) {
            return null;
        }
        Map<String, Object> claims = new HashMap<>();
        claims.put("id", user.getId());
        claims.put("username", user.getUsername());
        String token = JwtUtils.generateToken(claims);
        return new LoginInfo(user.getId(), user.getUsername(), user.getNickname(), user.getAvatar(), token);
    }

    @Override
    public UserAccount getProfile(Integer userId) {
        return userAccountMapper.findById(userId);
    }
}
