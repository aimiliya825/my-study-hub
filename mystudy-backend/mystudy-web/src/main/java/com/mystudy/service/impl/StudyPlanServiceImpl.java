package com.mystudy.service.impl;

import com.github.pagehelper.Page;
import com.github.pagehelper.PageHelper;
import com.mystudy.exception.BusinessException;
import com.mystudy.mapper.ErrorBookMapper;
import com.mystudy.mapper.StudyPlanMapper;
import com.mystudy.pojo.PageResult;
import com.mystudy.pojo.PlanQueryParam;
import com.mystudy.pojo.StudyPlan;
import com.mystudy.service.StudyPlanService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;

@Service
public class StudyPlanServiceImpl implements StudyPlanService {

    @Autowired
    private StudyPlanMapper studyPlanMapper;

    @Autowired
    private ErrorBookMapper errorBookMapper;

    @Override
    public PageResult<StudyPlan> page(PlanQueryParam param) {
        PageHelper.startPage(param.getPage(), param.getPageSize());
        List<StudyPlan> list = studyPlanMapper.list(param);
        Page<StudyPlan> p = (Page<StudyPlan>) list;
        return new PageResult<>(p.getTotal(), p.getResult());
    }

    @Override
    public List<StudyPlan> findAll() {
        return studyPlanMapper.findAll();
    }

    @Override
    public StudyPlan getById(Integer id) {
        return studyPlanMapper.getById(id);
    }

    @Override
    public void add(StudyPlan plan) {
        LocalDateTime now = LocalDateTime.now();
        plan.setCreateTime(now);
        plan.setUpdateTime(now);
        studyPlanMapper.insert(plan);
    }

    @Override
    public void update(StudyPlan plan) {
        plan.setUpdateTime(LocalDateTime.now());
        studyPlanMapper.updateById(plan);
    }

    @Transactional(rollbackFor = Exception.class)
    @Override
    public void deleteById(Integer id) {
        Integer count = errorBookMapper.countByPlanId(id);
        if (count != null && count > 0) {
            throw new BusinessException("该学习计划下关联了 " + count + " 条错题复盘记录，无法直接删除！");
        }
        studyPlanMapper.deleteById(id);
    }
}
