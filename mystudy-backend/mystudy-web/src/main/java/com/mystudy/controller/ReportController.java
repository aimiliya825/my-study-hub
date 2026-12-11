package com.mystudy.controller;

import com.mystudy.pojo.Result;
import com.mystudy.service.ReportService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RequestMapping("/report")
@RestController
public class ReportController {

    @Autowired
    private ReportService reportService;

    @GetMapping("/overview")
    public Result overview() {
        return Result.success(reportService.getOverview());
    }

    @GetMapping("/noteStatusData")
    public Result noteStatusData() {
        return Result.success(reportService.getNoteStatusData());
    }

    @GetMapping("/noteSubjectData")
    public Result noteSubjectData() {
        return Result.success(reportService.getNoteSubjectData());
    }

    @GetMapping("/noteDifficultyData")
    public Result noteDifficultyData() {
        return Result.success(reportService.getNoteDifficultyData());
    }

    @GetMapping("/errorCategoryData")
    public Result errorCategoryData() {
        return Result.success(reportService.getErrorCategoryData());
    }
}
