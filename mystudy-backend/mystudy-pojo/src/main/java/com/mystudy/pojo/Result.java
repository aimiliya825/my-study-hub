package com.mystudy.pojo;

import lombok.Data;

/**
 * 统一响应结果类（前后端分离接口契约）
 * 注意：必须提供 Getter（此处由 @Data 生成），否则会触发 HTTP 406 Not Acceptable！
 */
@Data
public class Result {
    private Integer code; // 1 成功, 0 失败
    private String msg;
    private Object data;

    public static Result success() {
        Result r = new Result();
        r.code = 1;
        r.msg = "success";
        return r;
    }

    public static Result success(Object data) {
        Result r = new Result();
        r.code = 1;
        r.msg = "success";
        r.data = data;
        return r;
    }

    public static Result error(String msg) {
        Result r = new Result();
        r.code = 0;
        r.msg = msg;
        return r;
    }
}
