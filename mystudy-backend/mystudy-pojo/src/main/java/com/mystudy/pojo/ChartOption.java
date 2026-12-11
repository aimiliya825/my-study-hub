package com.mystudy.pojo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.util.List;

/**
 * ECharts 柱状图标准数据结构
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class ChartOption {
    private List<Object> categories;
    private List<Object> values;
}
