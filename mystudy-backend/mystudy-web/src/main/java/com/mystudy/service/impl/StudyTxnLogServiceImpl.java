package com.mystudy.service.impl;

import com.mystudy.mapper.StudyTxnLogMapper;
import com.mystudy.pojo.StudyTxnLog;
import com.mystudy.service.StudyTxnLogService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;

/**
 * 独立新事务日志服务（REQUIRES_NEW）：
 * 无论外层保存笔记事务是否发生异常回滚，本日志均独立提交落库（飞机黑匣子模型）
 */
@Service
public class StudyTxnLogServiceImpl implements StudyTxnLogService {

    @Autowired
    private StudyTxnLogMapper studyTxnLogMapper;

    @Transactional(propagation = Propagation.REQUIRES_NEW)
    @Override
    public void record(String info) {
        studyTxnLogMapper.insert(new StudyTxnLog(null, LocalDateTime.now(), info));
    }
}
