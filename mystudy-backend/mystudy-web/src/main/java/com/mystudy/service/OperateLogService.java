package com.mystudy.service;

import com.mystudy.pojo.OperateLog;
import com.mystudy.pojo.PageResult;

public interface OperateLogService {
    PageResult<OperateLog> page(Integer page, Integer pageSize);
}
