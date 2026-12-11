package com.mystudy.controller;

import com.mystudy.anno.LogOperation;
import com.mystudy.pojo.NoteQueryParam;
import com.mystudy.pojo.Result;
import com.mystudy.pojo.StudyNote;
import com.mystudy.service.StudyNoteService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Slf4j
@RequestMapping("/notes")
@RestController
public class StudyNoteController {

    @Autowired
    private StudyNoteService studyNoteService;

    @GetMapping
    public Result page(NoteQueryParam param) {
        return Result.success(studyNoteService.page(param));
    }

    @GetMapping("/{id}")
    public Result getById(@PathVariable Integer id) {
        return Result.success(studyNoteService.getById(id));
    }

    @LogOperation
    @PostMapping
    public Result save(@RequestBody StudyNote note) {
        log.info("新增学习笔记: {}", note.getTitle());
        studyNoteService.save(note);
        return Result.success();
    }

    @LogOperation
    @PutMapping
    public Result update(@RequestBody StudyNote note) {
        log.info("修改学习笔记: {}", note.getId());
        studyNoteService.update(note);
        return Result.success();
    }

    @LogOperation
    @DeleteMapping
    public Result delete(@RequestParam List<Integer> ids) {
        log.info("批量删除学习笔记: {}", ids);
        studyNoteService.deleteByIds(ids);
        return Result.success();
    }
}
