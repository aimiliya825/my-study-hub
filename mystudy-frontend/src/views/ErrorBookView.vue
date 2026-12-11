<template>
  <div class="page-card">
    <div class="page-header">
      <div>
        <div class="page-title">错题与 Bug 复盘本</div>
        <div class="page-sub">对应 Tlias 学员管理范式：原子复习打卡累加（PUT /errors/review/{id}/{score}）+ 踩坑急救沉淀</div>
      </div>
      <el-button type="primary" icon="Plus" @click="openAdd">录入新错题 / Bug</el-button>
    </div>

    <el-form :inline="true" :model="searchForm" class="filter-bar">
      <el-form-item label="错题标题">
        <el-input v-model.trim="searchForm.title" placeholder="如 406 / PageHelper" clearable @keyup.enter="search" />
      </el-form-item>
      <el-form-item label="错误分类">
        <el-select v-model="searchForm.category" placeholder="全部分类" clearable style="width: 155px">
          <el-option v-for="(label, key) in categoryMap" :key="key" :label="label" :value="Number(key)" />
        </el-select>
      </el-form-item>
      <el-form-item label="关联计划">
        <el-select v-model="searchForm.planId" placeholder="全部计划" clearable style="width: 190px">
          <el-option v-for="p in plans" :key="p.id" :label="p.name" :value="p.id" />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" @click="search">查询</el-button>
        <el-button @click="reset">清空</el-button>
      </el-form-item>
    </el-form>

    <el-table :data="rows" border stripe v-loading="loading">
      <el-table-column type="expand">
        <template #default="scope">
          <div class="expand-box">
            <p><strong>🔴 报错现象：</strong>{{ scope.row.symptom || '无' }}</p>
            <p><strong>🧠 白话根因：</strong>{{ scope.row.rootCause || '无' }}</p>
            <p><strong>✅ 标准解法：</strong>{{ scope.row.solution || '无' }}</p>
          </div>
        </template>
      </el-table-column>
      <el-table-column prop="errorCode" label="编号" width="105" />
      <el-table-column prop="title" label="错题 / 报错标题" min-width="240" show-overflow-tooltip />
      <el-table-column label="分类" width="135">
        <template #default="scope">
          <el-tag effect="plain">{{ categoryMap[scope.row.category] || '其他' }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column prop="planName" label="所属计划" min-width="160" show-overflow-tooltip />
      <el-table-column prop="reviewCount" label="复习次数" width="90" align="center" />
      <el-table-column prop="masteryScore" label="熟练积分" width="90" align="center">
        <template #default="scope">
          <el-tag type="success">{{ scope.row.masteryScore }} 分</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="操作" width="210" align="center" fixed="right">
        <template #default="scope">
          <el-button type="success" link @click="handleReview(scope.row)">+1 复习打卡</el-button>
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

    <el-dialog v-model="dialogVisible" :title="dialogTitle" width="580px">
      <el-form ref="formRef" :model="form" :rules="rules" label-width="90px">
        <el-row :gutter="12">
          <el-col :span="10">
            <el-form-item label="错题编号" prop="errorCode">
              <el-input v-model.trim="form.errorCode" placeholder="如 ERR-400" />
            </el-form-item>
          </el-col>
          <el-col :span="14">
            <el-form-item label="错误分类" prop="category">
              <el-select v-model="form.category" style="width: 100%">
                <el-option v-for="(label, key) in categoryMap" :key="key" :label="label" :value="Number(key)" />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>
        <el-form-item label="错题标题" prop="title">
          <el-input v-model.trim="form.title" placeholder="简明描述报错或易错知识点" />
        </el-form-item>
        <el-form-item label="关联计划" prop="planId">
          <el-select v-model="form.planId" placeholder="请选择所属学习计划" style="width: 100%">
            <el-option v-for="p in plans" :key="p.id" :label="p.name" :value="p.id" />
          </el-select>
        </el-form-item>
        <el-form-item label="报错现象">
          <el-input v-model="form.symptom" type="textarea" :rows="2" />
        </el-form-item>
        <el-form-item label="白话根因">
          <el-input v-model="form.rootCause" type="textarea" :rows="2" />
        </el-form-item>
        <el-form-item label="标准解法">
          <el-input v-model="form.solution" type="textarea" :rows="3" />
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
import { ref, onMounted, nextTick } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { listAllPlansApi } from '../api/plan'
import {
  pageErrorsApi,
  getErrorApi,
  addErrorApi,
  updateErrorApi,
  deleteErrorsApi,
  reviewErrorApi
} from '../api/error'

const categoryMap = {
  1: 'HTTP/406/401',
  2: 'MyBatis/SQL',
  3: 'Spring事务/IoC',
  4: 'Vue3/跨域',
  5: 'Nginx/Docker',
  6: '其他'
}

const plans = ref([])
const rows = ref([])
const total = ref(0)
const loading = ref(false)
const dialogVisible = ref(false)
const dialogTitle = ref('录入新错题 / Bug')
const formRef = ref()

const searchForm = ref({ page: 1, pageSize: 10, title: '', category: null, planId: null })
const form = ref({
  id: null,
  errorCode: '',
  title: '',
  category: 1,
  planId: null,
  symptom: '',
  rootCause: '',
  solution: ''
})

const rules = {
  errorCode: [{ required: true, message: '请输入唯一错题编号', trigger: 'blur' }],
  title: [{ required: true, message: '请输入标题', trigger: 'blur' }],
  planId: [{ required: true, message: '请选择关联学习计划', trigger: 'change' }]
}

const fetchPage = async () => {
  loading.value = true
  try {
    const res = await pageErrorsApi({
      page: searchForm.value.page,
      pageSize: searchForm.value.pageSize,
      title: searchForm.value.title || undefined,
      category: searchForm.value.category || undefined,
      planId: searchForm.value.planId || undefined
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
  searchForm.value = { page: 1, pageSize: 10, title: '', category: null, planId: null }
  fetchPage()
}

const openAdd = () => {
  dialogTitle.value = '录入新错题 / Bug'
  form.value = {
    id: null,
    errorCode: '',
    title: '',
    category: 1,
    planId: plans.value[0]?.id || null,
    symptom: '',
    rootCause: '',
    solution: ''
  }
  dialogVisible.value = true
  nextTick(() => formRef.value?.clearValidate())
}

const openEdit = async (id) => {
  dialogTitle.value = '编辑错题复盘'
  const res = await getErrorApi(id)
  if (res.code === 1) {
    form.value = { ...res.data }
    dialogVisible.value = true
    nextTick(() => formRef.value?.clearValidate())
  }
}

const save = async () => {
  const valid = await formRef.value?.validate().catch(() => false)
  if (!valid) return
  const res = form.value.id ? await updateErrorApi(form.value) : await addErrorApi(form.value)
  if (res.code === 1) {
    ElMessage.success('保存成功')
    dialogVisible.value = false
    fetchPage()
  } else {
    ElMessage.error(res.msg || '保存失败')
  }
}

const handleReview = async (row) => {
  const res = await reviewErrorApi(row.id, 10)
  if (res.code === 1) {
    ElMessage.success(`复习打卡成功！「${row.title}」熟练度 +10 分`)
    fetchPage()
  } else {
    ElMessage.error(res.msg || '打卡失败')
  }
}

const handleDelete = async (id) => {
  await ElMessageBox.confirm('确认删除这条错题记录吗？', '删除确认', { type: 'warning' }).catch(() => {
    throw new Error('cancel')
  })
  const res = await deleteErrorsApi(id)
  if (res.code === 1) {
    ElMessage.success('删除成功')
    fetchPage()
  }
}

onMounted(async () => {
  const pRes = await listAllPlansApi()
  if (pRes.code === 1) plans.value = pRes.data || []
  fetchPage()
})
</script>

<style scoped>
.expand-box {
  padding: 12px 24px;
  background: #f8fafc;
  line-height: 1.8;
  font-size: 13px;
  color: #334155;
}
</style>
