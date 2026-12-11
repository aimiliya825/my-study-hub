package com.mystudy.controller;

import com.mystudy.anno.LogOperation;
import com.mystudy.pojo.Result;
import com.mystudy.pojo.Subject;
import com.mystudy.service.SubjectService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Slf4j
@RequestMapping("/subjects")
@RestController
public class SubjectController {

    @Autowired
    private SubjectService subjectService;

    @GetMapping
    public Result list() {
        return Result.success(subjectService.findAll());
    }

    @GetMapping("/{id}")
    public Result getById(@PathVariable Integer id) {
        return Result.success(subjectService.findById(id));
    }

    @LogOperation
    @PostMapping
    public Result add(@RequestBody Subject subject) {
        log.info("新增学科专栏: {}", subject.getName());
        subjectService.add(subject);
        return Result.success();
    }

    @LogOperation
    @PutMapping
    public Result update(@RequestBody Subject subject) {
        log.info("修改学科专栏: {}", subject.getId());
        subjectService.update(subject);
        return Result.success();
    }

    @LogOperation
    @DeleteMapping
    public Result delete(@RequestParam Integer id) {
        log.info("删除学科专栏: {}", id);
        subjectService.deleteById(id);
        return Result.success();
    }
}
