package com.mystudy.service.impl;

import com.mystudy.exception.BusinessException;
import com.mystudy.mapper.StudyNoteMapper;
import com.mystudy.mapper.SubjectMapper;
import com.mystudy.pojo.Subject;
import com.mystudy.service.SubjectService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;

@Service
public class SubjectServiceImpl implements SubjectService {

    @Autowired
    private SubjectMapper subjectMapper;

    @Autowired
    private StudyNoteMapper studyNoteMapper;

    @Override
    public List<Subject> findAll() {
        return subjectMapper.findAll();
    }

    @Override
    public Subject findById(Integer id) {
        return subjectMapper.findById(id);
    }

    @Override
    public void add(Subject subject) {
        LocalDateTime now = LocalDateTime.now();
        subject.setCreateTime(now);
        subject.setUpdateTime(now);
        subjectMapper.insert(subject);
    }

    @Override
    public void update(Subject subject) {
        subject.setUpdateTime(LocalDateTime.now());
        subjectMapper.update(subject);
    }

    @Transactional(rollbackFor = Exception.class)
    @Override
    public void deleteById(Integer id) {
        // 逻辑外键保护：学科专栏下还有笔记时禁止直接删除
        Integer count = studyNoteMapper.countBySubjectId(id);
        if (count != null && count > 0) {
            throw new BusinessException("该学科专栏下还有 " + count + " 篇学习笔记，请先迁移或删除后再删除专栏！");
        }
        subjectMapper.deleteById(id);
    }
}
