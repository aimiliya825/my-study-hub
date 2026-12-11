<template>
  <div class="page-card">
    <div class="page-header">
      <div>
        <div class="page-title">AOP 学习足迹审计</div>
        <div class="page-sub">由自定义 @LogOperation + Spring AOP @Around + CurrentHolder(ThreadLocal) 自动无侵入采集每次增删改耗时</div>
      </div>
      <el-button icon="Refresh" @click="fetchPage">刷新足迹</el-button>
    </div>

    <el-table :data="rows" border stripe v-loading="loading">
      <el-table-column prop="id" label="ID" width="70" align="center" />
      <el-table-column prop="operatorName" label="操作人" width="120" />
      <el-table-column prop="operateTime" label="操作时间" width="180" />
      <el-table-column prop="className" label="目标 Controller 类" min-width="220" show-overflow-tooltip />
      <el-table-column prop="methodName" label="方法名" width="110" />
      <el-table-column prop="methodParams" label="请求入参" min-width="200" show-overflow-tooltip />
      <el-table-column label="执行耗时" width="100" align="center">
        <template #default="scope">
          <el-tag :type="scope.row.costTime > 200 ? 'warning' : 'success'" size="small">
            {{ scope.row.costTime }} ms
          </el-tag>
        </template>
      </el-table-column>
    </el-table>

    <div class="pagination-wrap">
      <el-pagination
        v-model:current-page="page"
        v-model:page-size="pageSize"
        :page-sizes="[10, 20, 50]"
        layout="total, sizes, prev, pager, next"
        :total="total"
        @size-change="fetchPage"
        @current-change="fetchPage"
      />
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { pageLogsApi } from '../api/report'

const rows = ref([])
const total = ref(0)
const page = ref(1)
const pageSize = ref(10)
const loading = ref(false)

const fetchPage = async () => {
  loading.value = true
  try {
    const res = await pageLogsApi({ page: page.value, pageSize: pageSize.value })
    if (res.code === 1 && res.data) {
      total.value = res.data.total || 0
      rows.value = res.data.rows || []
    }
  } finally {
    loading.value = false
  }
}

onMounted(fetchPage)
</script>
