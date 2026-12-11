package com.mystudy.controller;

import com.mystudy.pojo.LoginInfo;
import com.mystudy.pojo.Result;
import com.mystudy.pojo.UserAccount;
import com.mystudy.service.AuthService;
import com.mystudy.utils.CurrentHolder;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Slf4j
@RestController
public class LoginController {

    @Autowired
    private AuthService authService;

    @PostMapping("/login")
    public Result login(@RequestBody UserAccount account) {
        log.info("个人站长尝试登录: {}", account.getUsername());
        LoginInfo info = authService.login(account);
        if (info != null) {
            return Result.success(info);
        }
        return Result.error("用户名或密码错误（默认演示账号 admin / 123456）");
    }

    @GetMapping("/me")
    public Result profile() {
        return Result.success(authService.getProfile(CurrentHolder.getCurrentId()));
    }
}
