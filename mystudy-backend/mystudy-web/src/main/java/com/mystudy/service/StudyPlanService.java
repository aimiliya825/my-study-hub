package com.mystudy.service;

import com.mystudy.pojo.PageResult;
import com.mystudy.pojo.PlanQueryParam;
import com.mystudy.pojo.StudyPlan;
import java.util.List;

public interface StudyPlanService {
    PageResult<StudyPlan> page(PlanQueryParam param);
    List<StudyPlan> findAll();
    StudyPlan getById(Integer id);
    void add(StudyPlan plan);
    void update(StudyPlan plan);
    void deleteById(Integer id);
}
