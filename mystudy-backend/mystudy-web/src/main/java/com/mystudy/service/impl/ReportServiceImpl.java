package com.mystudy.service.impl;

import com.mystudy.mapper.ReportMapper;
import com.mystudy.pojo.ChartOption;
import com.mystudy.service.ReportService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@Service
public class ReportServiceImpl implements ReportService {

    @Autowired
    private ReportMapper reportMapper;

    private Object getIgnoreCase(Map<String, Object> map, String key) {
        if (map == null) return null;
        if (map.containsKey(key)) return map.get(key);
        for (Map.Entry<String, Object> entry : map.entrySet()) {
            if (entry.getKey().equalsIgnoreCase(key)) {
                return entry.getValue();
            }
        }
        return null;
    }

    @Override
    public Map<String, Object> getOverview() {
        Map<String, Object> raw = reportMapper.queryOverview();
        Map<String, Object> result = new LinkedHashMap<>();
        result.put("subjectCount", getIgnoreCase(raw, "subject_count"));
        result.put("noteCount", getIgnoreCase(raw, "note_count"));
        result.put("masteredCount", getIgnoreCase(raw, "mastered_count"));
        result.put("totalMinutes", getIgnoreCase(raw, "total_minutes"));
        result.put("errorCount", getIgnoreCase(raw, "error_count"));
        result.put("totalReviews", getIgnoreCase(raw, "total_reviews"));
        return result;
    }

    @Override
    public ChartOption getNoteStatusData() {
        return toChartOption(reportMapper.countNoteByStatus());
    }

    @Override
    public ChartOption getNoteSubjectData() {
        return toChartOption(reportMapper.countNoteBySubject());
    }

    @Override
    public List<Map<String, Object>> getNoteDifficultyData() {
        return normalizePie(reportMapper.countNoteByDifficulty());
    }

    @Override
    public List<Map<String, Object>> getErrorCategoryData() {
        return normalizePie(reportMapper.countErrorByCategory());
    }

    private ChartOption toChartOption(List<Map<String, Object>> rows) {
        List<Object> categories = new ArrayList<>();
        List<Object> values = new ArrayList<>();
        for (Map<String, Object> row : rows) {
            categories.add(getIgnoreCase(row, "label"));
            values.add(getIgnoreCase(row, "total"));
        }
        return new ChartOption(categories, values);
    }

    private List<Map<String, Object>> normalizePie(List<Map<String, Object>> rows) {
        List<Map<String, Object>> list = new ArrayList<>();
        for (Map<String, Object> row : rows) {
            Map<String, Object> item = new LinkedHashMap<>();
            item.put("name", getIgnoreCase(row, "name"));
            item.put("value", getIgnoreCase(row, "total"));
            list.add(item);
        }
        return list;
    }
}
