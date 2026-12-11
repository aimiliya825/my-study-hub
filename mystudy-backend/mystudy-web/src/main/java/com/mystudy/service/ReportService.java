package com.mystudy.service;

import com.mystudy.pojo.ChartOption;
import java.util.List;
import java.util.Map;

public interface ReportService {
    Map<String, Object> getOverview();
    ChartOption getNoteStatusData();
    ChartOption getNoteSubjectData();
    List<Map<String, Object>> getNoteDifficultyData();
    List<Map<String, Object>> getErrorCategoryData();
}
