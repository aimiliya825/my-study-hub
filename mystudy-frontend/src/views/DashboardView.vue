<template>
  <div class="dashboard">
    <!-- 顶部 6 大核心学习 KPI 卡片 -->
    <el-row :gutter="16" class="kpi-row">
      <el-col :xs="12" :sm="8" :md="4" v-for="card in kpiCards" :key="card.label">
        <div class="kpi-card" :style="{ borderTopColor: card.color }">
          <div class="kpi-label">{{ card.label }}</div>
          <div class="kpi-val" :style="{ color: card.color }">{{ card.value }}</div>
          <div class="kpi-unit">{{ card.unit }}</div>
        </div>
      </el-col>
    </el-row>

    <!-- 4 个 ECharts 可视化图表（直接消费后端 CASE WHEN + GROUP BY 接口） -->
    <el-row :gutter="16" style="margin-top: 16px;">
      <el-col :xs="24" :md="12">
        <div class="page-card chart-box">
          <div class="chart-title">📊 学习笔记掌握状态统计（柱状图）</div>
          <div ref="statusChartRef" class="chart-canvas"></div>
        </div>
      </el-col>
      <el-col :xs="24" :md="12">
        <div class="page-card chart-box">
          <div class="chart-title">📚 各学科笔记分布（含 LEFT JOIN 未分类草稿）</div>
          <div ref="subjectChartRef" class="chart-canvas"></div>
        </div>
      </el-col>
    </el-row>

    <el-row :gutter="16" style="margin-top: 16px;">
      <el-col :xs="24" :md="12">
        <div class="page-card chart-box">
          <div class="chart-title">🎯 笔记难度分布（饼图）</div>
          <div ref="diffChartRef" class="chart-canvas"></div>
        </div>
      </el-col>
      <el-col :xs="24" :md="12">
        <div class="page-card chart-box">
          <div class="chart-title">🩺 错题与 Bug 高频分类占比（环形图）</div>
          <div ref="errorChartRef" class="chart-canvas"></div>
        </div>
      </el-col>
    </el-row>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, onBeforeUnmount } from 'vue'
import * as echarts from 'echarts'
import {
  getOverviewApi,
  getNoteStatusDataApi,
  getNoteSubjectDataApi,
  getNoteDifficultyDataApi,
  getErrorCategoryDataApi
} from '../api/report'

const overview = ref({
  subjectCount: 0,
  noteCount: 0,
  masteredCount: 0,
  totalMinutes: 0,
  errorCount: 0,
  totalReviews: 0
})

const kpiCards = computed(() => [
  { label: '学科专栏', value: overview.value.subjectCount ?? 0, unit: '个知识板块', color: '#2563eb' },
  { label: '学习笔记', value: overview.value.noteCount ?? 0, unit: '篇核心沉淀', color: '#0891b2' },
  { label: '已掌握笔记', value: overview.value.masteredCount ?? 0, unit: '篇彻底通关', color: '#16a34a' },
  { label: '累计学习时长', value: overview.value.totalMinutes ?? 0, unit: '分钟投入', color: '#7c3aed' },
  { label: '错题复盘本', value: overview.value.errorCount ?? 0, unit: '条踩坑记录', color: '#d97706' },
  { label: '复习打卡总数', value: overview.value.totalReviews ?? 0, unit: '次强化记忆', color: '#e11d48' }
])

const statusChartRef = ref()
const subjectChartRef = ref()
const diffChartRef = ref()
const errorChartRef = ref()
const chartInstances = []

const renderCharts = async () => {
  const [ovRes, statusRes, subjectRes, diffRes, errRes] = await Promise.all([
    getOverviewApi(),
    getNoteStatusDataApi(),
    getNoteSubjectDataApi(),
    getNoteDifficultyDataApi(),
    getErrorCategoryDataApi()
  ])

  if (ovRes.code === 1 && ovRes.data) {
    overview.value = ovRes.data
  }

  if (statusRes.code === 1 && statusChartRef.value) {
    const c = echarts.init(statusChartRef.value)
    chartInstances.push(c)
    c.setOption({
      tooltip: { trigger: 'axis' },
      grid: { left: 40, right: 20, top: 20, bottom: 32 },
      xAxis: { type: 'category', data: statusRes.data.categories || [] },
      yAxis: { type: 'value', minInterval: 1 },
      series: [{
        name: '笔记数',
        type: 'bar',
        barWidth: 36,
        itemStyle: { borderRadius: [6, 6, 0, 0], color: '#2563eb' },
        data: statusRes.data.values || []
      }]
    })
  }

  if (subjectRes.code === 1 && subjectChartRef.value) {
    const c = echarts.init(subjectChartRef.value)
    chartInstances.push(c)
    c.setOption({
      tooltip: { trigger: 'axis' },
      grid: { left: 16, right: 20, top: 20, bottom: 12, containLabel: true },
      xAxis: {
        type: 'category',
        data: subjectRes.data.categories || [],
        axisLabel: { interval: 0, rotate: 15 }
      },
      yAxis: { type: 'value', minInterval: 1 },
      series: [{
        name: '笔记数',
        type: 'bar',
        barWidth: 32,
        itemStyle: { borderRadius: [6, 6, 0, 0], color: '#0891b2' },
        data: subjectRes.data.values || []
      }]
    })
  }

  if (diffRes.code === 1 && diffChartRef.value) {
    const c = echarts.init(diffChartRef.value)
    chartInstances.push(c)
    c.setOption({
      tooltip: { trigger: 'item' },
      legend: { bottom: 0 },
      series: [{
        name: '笔记难度',
        type: 'pie',
        radius: '56%',
        center: ['50%', '44%'],
        data: diffRes.data || []
      }]
    })
  }

  if (errRes.code === 1 && errorChartRef.value) {
    const c = echarts.init(errorChartRef.value)
    chartInstances.push(c)
    c.setOption({
      tooltip: { trigger: 'item' },
      legend: { bottom: 0 },
      series: [{
        name: '错题分类',
        type: 'pie',
        radius: ['36%', '58%'],
        center: ['50%', '43%'],
        itemStyle: { borderRadius: 6, borderColor: '#fff', borderWidth: 2 },
        data: errRes.data || []
      }]
    })
  }
}

const handleResize = () => {
  chartInstances.forEach((c) => c.resize())
}

onMounted(() => {
  renderCharts()
  window.addEventListener('resize', handleResize)
})

onBeforeUnmount(() => {
  window.removeEventListener('resize', handleResize)
  chartInstances.forEach((c) => c.dispose())
})
</script>

<style scoped>
.kpi-card {
  background: #ffffff;
  border-radius: 12px;
  padding: 16px;
  border-top: 4px solid #2563eb;
  box-shadow: 0 1px 4px rgba(15, 23, 42, 0.06);
  margin-bottom: 8px;
}

.kpi-label {
  font-size: 13px;
  color: #64748b;
}

.kpi-val {
  font-size: 28px;
  font-weight: 800;
  margin: 6px 0 2px;
}

.kpi-unit {
  font-size: 12px;
  color: #94a3b8;
}

.chart-box {
  margin-bottom: 8px;
}

.chart-title {
  font-size: 15px;
  font-weight: 700;
  color: #1e293b;
  margin-bottom: 12px;
}

.chart-canvas {
  width: 100%;
  height: 280px;
}
</style>
