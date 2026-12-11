package com.mystudy.controller;

import com.mystudy.anno.LogOperation;
import com.mystudy.pojo.PlanQueryParam;
import com.mystudy.pojo.Result;
import com.mystudy.pojo.StudyPlan;
import com.mystudy.service.StudyPlanService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Slf4j
@RequestMapping("/plans")
@RestController
public class StudyPlanController {

    @Autowired
    private StudyPlanService studyPlanService;

    @GetMapping
    public Result page(PlanQueryParam param) {
        return Result.success(studyPlanService.page(param));
    }

    @GetMapping("/list")
    public Result listAll() {
        return Result.success(studyPlanService.findAll());
    }

    @GetMapping("/{id}")
    public Result getById(@PathVariable Integer id) {
        return Result.success(studyPlanService.getById(id));
    }

    @LogOperation
    @PostMapping
    public Result add(@RequestBody StudyPlan plan) {
        studyPlanService.add(plan);
        return Result.success();
    }

    @LogOperation
    @PutMapping
    public Result update(@RequestBody StudyPlan plan) {
        studyPlanService.update(plan);
        return Result.success();
    }

    @LogOperation
    @DeleteMapping("/{id}")
    public Result delete(@PathVariable Integer id) {
        studyPlanService.deleteById(id);
        return Result.success();
    }
}
