package com.mystudy.controller;

import com.mystudy.anno.LogOperation;
import com.mystudy.pojo.ErrorBook;
import com.mystudy.pojo.ErrorQueryParam;
import com.mystudy.pojo.Result;
import com.mystudy.service.ErrorBookService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Slf4j
@RequestMapping("/errors")
@RestController
public class ErrorBookController {

    @Autowired
    private ErrorBookService errorBookService;

    @GetMapping
    public Result page(ErrorQueryParam param) {
        return Result.success(errorBookService.page(param));
    }

    @GetMapping("/{id}")
    public Result getById(@PathVariable Integer id) {
        return Result.success(errorBookService.getById(id));
    }

    @LogOperation
    @PostMapping
    public Result add(@RequestBody ErrorBook errorBook) {
        errorBookService.add(errorBook);
        return Result.success();
    }

    @LogOperation
    @PutMapping
    public Result update(@RequestBody ErrorBook errorBook) {
        errorBookService.update(errorBook);
        return Result.success();
    }

    @LogOperation
    @DeleteMapping
    public Result delete(@RequestParam List<Integer> ids) {
        errorBookService.deleteByIds(ids);
        return Result.success();
    }

    /** 原子复习打卡：复习次数 +1、熟练度累加 score */
    @LogOperation
    @PutMapping("/review/{id}/{score}")
    public Result review(@PathVariable Integer id, @PathVariable Integer score) {
        log.info("错题复习打卡: id={}, +{}分", id, score);
        errorBookService.recordReview(id, score);
        return Result.success();
    }
}
