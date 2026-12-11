<template>
  <div class="page-card">
    <div class="page-header">
      <div>
        <div class="page-title">阶段学习计划</div>
        <div class="page-sub">对应 Tlias 班级管理范式：SQL CASE WHEN 动态计算计划状态 + 关联错题删除保护</div>
      </div>
      <el-button type="primary" icon="Plus" @click="openAdd">新建学习计划</el-button>
    </div>

    <el-form :inline="true" :model="searchForm" class="filter-bar">
      <el-form-item label="计划名称">
        <el-input v-model.trim="searchForm.name" placeholder="输入关键词" clearable @keyup.enter="search" />
      </el-form-item>
      <el-form-item label="结营日期">
        <el-date-picker
          v-model="searchForm.dateRange"
          type="daterange"
          value-format="YYYY-MM-DD"
          range-separator="至"
          start-placeholder="开始"
          end-placeholder="结束"
        />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" @click="search">查询</el-button>
        <el-button @click="reset">清空</el-button>
      </el-form-item>
    </el-form>

    <el-table :data="rows" border stripe v-loading="loading">
      <el-table-column type="index" label="序号" width="65" align="center" />
      <el-table-column prop="name" label="计划名称" min-width="200" />
      <el-table-column prop="subjectName" label="主攻学科" width="150" />
      <el-table-column prop="beginDate" label="开始日期" width="115" align="center" />
      <el-table-column prop="endDate" label="结束日期" width="115" align="center" />
      <el-table-column label="动态状态" width="100" align="center">
        <template #default="scope">
          <el-tag :type="statusType(scope.row.status)">{{ scope.row.status }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column prop="goal" label="通关目标" min-width="220" show-overflow-tooltip />
      <el-table-column label="操作" width="140" align="center">
        <template #default="scope">
          <el-button type="primary" link @click="openEdit(scope.row.id)">编辑</el-button>
          <el-button type="danger" link @click="handleDelete(scope.row.id)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <div class="pagination-wrap">
      <el-pagination
        v-model:current-page="searchForm.page"
        v-model:page-size="searchForm.pageSize"
        :page-sizes="[5, 10, 20]"
        layout="total, sizes, prev, pager, next"
        :total="total"
        @size-change="fetchPage"
        @current-change="fetchPage"
      />
    </div>

    <el-dialog v-model="dialogVisible" :title="dialogTitle" width="500px">
      <el-form ref="formRef" :model="form" :rules="rules" label-width="90px">
        <el-form-item label="计划名称" prop="name">
          <el-input v-model.trim="form.name" placeholder="如：SpringBoot3 通关冲刺周" />
        </el-form-item>
        <el-form-item label="主攻学科">
          <el-select v-model="form.subjectId" placeholder="请选择学科" clearable style="width: 100%">
            <el-option v-for="s in subjects" :key="s.id" :label="s.name" :value="s.id" />
          </el-select>
        </el-form-item>
        <el-form-item label="开始日期" prop="beginDate">
          <el-date-picker v-model="form.beginDate" type="date" value-format="YYYY-MM-DD" style="width: 100%" />
        </el-form-item>
        <el-form-item label="结束日期" prop="endDate">
          <el-date-picker v-model="form.endDate" type="date" value-format="YYYY-MM-DD" style="width: 100%" />
        </el-form-item>
        <el-form-item label="通关目标">
          <el-input v-model="form.goal" type="textarea" :rows="3" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="dialogVisible = false">取消</el-button>
        <el-button type="primary" @click="save">保存</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, watch, onMounted, nextTick } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { listSubjectsApi } from '../api/subject'
import { pagePlansApi, getPlanApi, addPlanApi, updatePlanApi, deletePlanApi } from '../api/plan'

const subjects = ref([])
const rows = ref([])
const total = ref(0)
const loading = ref(false)
const dialogVisible = ref(false)
const dialogTitle = ref('新建学习计划')
const formRef = ref()

const searchForm = ref({ page: 1, pageSize: 10, name: '', dateRange: [], begin: '', end: '' })
watch(
  () => searchForm.value.dateRange,
  (val) => {
    if (Array.isArray(val) && val.length === 2) {
      searchForm.value.begin = val[0]
      searchForm.value.end = val[1]
    } else {
      searchForm.value.begin = ''
      searchForm.value.end = ''
    }
  }
)

const form = ref({ id: null, name: '', goal: '', beginDate: '', endDate: '', subjectId: null })
const rules = {
  name: [{ required: true, message: '请输入计划名称', trigger: 'blur' }],
  beginDate: [{ required: true, message: '请选择开始日期', trigger: 'change' }],
  endDate: [{ required: true, message: '请选择结束日期', trigger: 'change' }]
}

const statusType = (s) => (s === '冲刺中' ? 'success' : s === '已结营' ? 'info' : 'warning')

const fetchPage = async () => {
  loading.value = true
  try {
    const res = await pagePlansApi({
      page: searchForm.value.page,
      pageSize: searchForm.value.pageSize,
      name: searchForm.value.name || undefined,
      begin: searchForm.value.begin || undefined,
      end: searchForm.value.end || undefined
    })
    if (res.code === 1 && res.data) {
      total.value = res.data.total || 0
      rows.value = res.data.rows || []
    }
  } finally {
    loading.value = false
  }
}

const search = () => {
  searchForm.value.page = 1
  fetchPage()
}

const reset = () => {
  searchForm.value = { page: 1, pageSize: 10, name: '', dateRange: [], begin: '', end: '' }
  fetchPage()
}

const openAdd = () => {
  dialogTitle.value = '新建学习计划'
  form.value = { id: null, name: '', goal: '', beginDate: '', endDate: '', subjectId: null }
  dialogVisible.value = true
  nextTick(() => formRef.value?.clearValidate())
}

const openEdit = async (id) => {
  dialogTitle.value = '编辑学习计划'
  const res = await getPlanApi(id)
  if (res.code === 1) {
    form.value = { ...res.data }
    dialogVisible.value = true
    nextTick(() => formRef.value?.clearValidate())
  }
}

const save = async () => {
  const valid = await formRef.value?.validate().catch(() => false)
  if (!valid) return
  const res = form.value.id ? await updatePlanApi(form.value) : await addPlanApi(form.value)
  if (res.code === 1) {
    ElMessage.success('保存成功')
    dialogVisible.value = false
    fetchPage()
  } else {
    ElMessage.error(res.msg || '保存失败')
  }
}

const handleDelete = async (id) => {
  await ElMessageBox.confirm('确认删除该学习计划吗？（若关联了错题记录将受保护拦截）', '删除确认', {
    type: 'warning'
  }).catch(() => {
    throw new Error('cancel')
  })
  const res = await deletePlanApi(id)
  if (res.code === 1) {
    ElMessage.success('删除成功')
    fetchPage()
  } else {
    ElMessage.error(res.msg || '删除失败')
  }
}

onMounted(async () => {
  const sRes = await listSubjectsApi()
  if (sRes.code === 1) subjects.value = sRes.data || []
  fetchPage()
})
</script>
