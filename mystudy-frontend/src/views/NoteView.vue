<template>
  <div class="page-card">
    <div class="page-header">
      <div>
        <div class="page-title">学习笔记与知识要点</div>
        <div class="page-sub">对应 Tlias 员工管理全栈范式：PageHelper 分页 + LEFT JOIN 草稿兼容 + 带 Token 脑图上传 + 一对多要点先删后增</div>
      </div>
      <div>
        <el-button type="primary" icon="Plus" @click="openAdd">写新笔记</el-button>
        <el-button type="danger" plain icon="Delete" :disabled="selectedIds.length === 0" @click="handleBatchDelete">
          批量删除 ({{ selectedIds.length }})
        </el-button>
      </div>
    </div>

    <!-- 条件筛选栏（含 watch 侦听日期范围拆分为 begin/end） -->
    <el-form :inline="true" :model="searchForm" class="filter-bar">
      <el-form-item label="笔记标题">
        <el-input v-model.trim="searchForm.title" placeholder="输入关键词" clearable style="width: 170px" @keyup.enter="search" />
      </el-form-item>
      <el-form-item label="所属学科">
        <el-select v-model="searchForm.subjectId" placeholder="全部学科" clearable style="width: 150px">
          <el-option v-for="s in subjects" :key="s.id" :label="s.name" :value="s.id" />
        </el-select>
      </el-form-item>
      <el-form-item label="难度">
        <el-select v-model="searchForm.difficulty" placeholder="全部" clearable style="width: 115px">
          <el-option label="入门" :value="1" />
          <el-option label="进阶" :value="2" />
          <el-option label="核心" :value="3" />
          <el-option label="面试高频" :value="4" />
        </el-select>
      </el-form-item>
      <el-form-item label="掌握状态">
        <el-select v-model="searchForm.status" placeholder="全部" clearable style="width: 115px">
          <el-option label="未开始" :value="1" />
          <el-option label="学习中" :value="2" />
          <el-option label="已掌握" :value="3" />
          <el-option label="待复习" :value="4" />
        </el-select>
      </el-form-item>
      <el-form-item label="学习日期">
        <el-date-picker
          v-model="searchForm.dateRange"
          type="daterange"
          value-format="YYYY-MM-DD"
          range-separator="至"
          start-placeholder="开始日期"
          end-placeholder="结束日期"
          style="width: 240px"
        />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" @click="search">查询</el-button>
        <el-button @click="resetSearch">清空</el-button>
      </el-form-item>
    </el-form>

    <!-- 数据表格（作用域插槽 #default="scope"） -->
    <el-table :data="rows" border stripe v-loading="loading" @selection-change="onSelectionChange">
      <el-table-column type="selection" width="46" align="center" />
      <el-table-column prop="noteCode" label="编号" width="110" />
      <el-table-column prop="title" label="笔记标题" min-width="230" show-overflow-tooltip />
      <el-table-column label="所属学科" width="145">
        <template #default="scope">
          <el-tag v-if="scope.row.subjectName" effect="plain">{{ scope.row.subjectName }}</el-tag>
          <el-tag v-else type="warning" effect="light">未分类草稿</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="难度" width="95" align="center">
        <template #default="scope">
          <el-tag :type="diffTagType(scope.row.difficulty)" size="small">
            {{ diffLabel(scope.row.difficulty) }}
          </el-tag>
        </template>
      </el-table-column>
      <el-table-column label="掌握状态" width="95" align="center">
        <template #default="scope">
          <el-tag :type="statusTagType(scope.row.status)" size="small">
            {{ statusLabel(scope.row.status) }}
          </el-tag>
        </template>
      </el-table-column>
      <el-table-column label="脑图封面" width="90" align="center">
        <template #default="scope">
          <el-image
            v-if="scope.row.coverImage"
            :src="scope.row.coverImage"
            :preview-src-list="[scope.row.coverImage]"
            preview-teleported
            fit="cover"
            style="width: 48px; height: 34px; border-radius: 6px"
          />
          <span v-else style="color: #94a3b8; font-size: 12px">无</span>
        </template>
      </el-table-column>
      <el-table-column prop="studyMinutes" label="时长(分)" width="85" align="center" />
      <el-table-column prop="studyDate" label="学习日期" width="115" align="center" />
      <el-table-column label="操作" width="175" align="center" fixed="right">
        <template #default="scope">
          <el-button type="success" link @click="openReader(scope.row.id)">阅读</el-button>
          <el-button type="primary" link @click="openEdit(scope.row.id)">编辑</el-button>
          <el-button type="danger" link @click="handleDeleteSingle(scope.row.id)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <!-- 分页条 -->
    <div class="pagination-wrap">
      <el-pagination
        v-model:current-page="searchForm.page"
        v-model:page-size="searchForm.pageSize"
        :page-sizes="[5, 10, 20, 50]"
        layout="total, sizes, prev, pager, next, jumper"
        :total="total"
        @size-change="fetchPage"
        @current-change="fetchPage"
      />
    </div>

    <!-- 新增 / 编辑笔记共用弹窗（含带 Token 上传与动态知识要点清单） -->
    <el-dialog v-model="dialogVisible" :title="dialogTitle" width="760px" top="5vh">
      <el-form ref="formRef" :model="form" :rules="rules" label-width="95px">
        <el-row :gutter="14">
          <el-col :span="10">
            <el-form-item label="笔记编号" prop="noteCode">
              <el-input v-model.trim="form.noteCode" placeholder="如 NOTE-009" />
            </el-form-item>
          </el-col>
          <el-col :span="14">
            <el-form-item label="笔记标题" prop="title">
              <el-input v-model.trim="form.title" placeholder="请输入笔记标题" />
            </el-form-item>
          </el-col>
        </el-row>

        <el-row :gutter="14">
          <el-col :span="8">
            <el-form-item label="所属学科">
              <el-select v-model="form.subjectId" placeholder="可留空存为草稿" clearable style="width: 100%">
                <el-option v-for="s in subjects" :key="s.id" :label="s.name" :value="s.id" />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="难度等级">
              <el-select v-model="form.difficulty" style="width: 100%">
                <el-option label="入门" :value="1" />
                <el-option label="进阶" :value="2" />
                <el-option label="核心" :value="3" />
                <el-option label="面试高频" :value="4" />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="掌握状态">
              <el-select v-model="form.status" style="width: 100%">
                <el-option label="未开始" :value="1" />
                <el-option label="学习中" :value="2" />
                <el-option label="已掌握" :value="3" />
                <el-option label="待复习" :value="4" />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>

        <el-row :gutter="14">
          <el-col :span="12">
            <el-form-item label="学习日期">
              <el-date-picker v-model="form.studyDate" type="date" value-format="YYYY-MM-DD" style="width: 100%" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="时长(分钟)">
              <el-input-number v-model="form.studyMinutes" :min="0" :max="10000" style="width: 100%" />
            </el-form-item>
          </el-col>
        </el-row>

        <!-- 核心避坑点：el-upload 不走 Axios 拦截器，必须显式传入 :headers="{ token }" -->
        <el-form-item label="脑图/封面">
          <el-upload
            action="/api/upload"
            :headers="{ token: token }"
            :show-file-list="false"
            :on-success="handleUploadSuccess"
            :before-upload="beforeUpload"
          >
            <img v-if="form.coverImage" :src="form.coverImage" class="cover-preview" />
            <el-button v-else type="primary" plain icon="Upload">上传知识脑图/封面图</el-button>
          </el-upload>
        </el-form-item>

        <el-form-item label="白话心智">
          <el-input v-model="form.summary" placeholder="用一句大白话总结这篇笔记的核心思想" />
        </el-form-item>

        <el-form-item label="笔记正文">
          <el-input v-model="form.content" type="textarea" :rows="4" placeholder="记录详细笔记、代码片段或心得" />
        </el-form-item>

        <!-- 一对多动态知识要点清单（对应 Tlias 动态工作经历表单） -->
        <el-divider content-position="left">知识要点清单（一对多子表 · 事务保存与先删后增）</el-divider>
        <div style="margin-bottom: 10px">
          <el-button type="success" plain size="small" icon="Plus" @click="addCheckpoint">添加知识要点</el-button>
        </div>

        <div v-for="(cp, idx) in form.checkpoints" :key="idx" class="cp-row">
          <el-input v-model="cp.topic" placeholder="考点标题" style="width: 165px" />
          <el-input v-model="cp.takeaway" placeholder="白话要点/避坑总结" style="flex: 1" />
          <el-date-picker
            v-model="cp.datePair"
            type="daterange"
            value-format="YYYY-MM-DD"
            start-placeholder="首学"
            end-placeholder="复习"
            style="width: 215px"
          />
          <el-button type="danger" plain size="small" @click="removeCheckpoint(idx)">删除</el-button>
        </div>
      </el-form>

      <template #footer>
        <el-button @click="dialogVisible = false">取消</el-button>
        <el-button type="primary" @click="save">保存笔记</el-button>
      </template>
    </el-dialog>

    <!-- 笔记沉浸式阅读抽屉 -->
    <el-drawer v-model="readerVisible" :title="activeNote.title || '笔记阅读'" size="720px">
      <div v-if="activeNote.id" class="reader-body">
        <div class="reader-meta">
          <el-tag effect="plain">{{ activeNote.subjectName || '未分类草稿' }}</el-tag>
          <el-tag :type="diffTagType(activeNote.difficulty)">{{ diffLabel(activeNote.difficulty) }}</el-tag>
          <el-tag :type="statusTagType(activeNote.status)">{{ statusLabel(activeNote.status) }}</el-tag>
          <span class="reader-date">{{ activeNote.studyDate }} · {{ activeNote.studyMinutes }} 分钟</span>
        </div>

        <el-alert v-if="activeNote.summary" type="info" :closable="false" style="margin: 14px 0">
          <template #title>💡 一句话白话秒懂</template>
          {{ activeNote.summary }}
        </el-alert>

        <img v-if="activeNote.coverImage" :src="activeNote.coverImage" class="reader-cover" />

        <div class="reader-content md-prose" v-html="renderMarkdown(activeNote.content)"></div>

        <el-divider content-position="left">知识要点 Checklist ({{ (activeNote.checkpoints || []).length }})</el-divider>
        <el-empty v-if="!activeNote.checkpoints || activeNote.checkpoints.length === 0" description="暂未添加知识要点" :image-size="60" />
        <div v-else class="cp-list">
          <div v-for="cp in activeNote.checkpoints" :key="cp.id" class="cp-card">
            <div class="cp-card-head">
              <strong>{{ cp.topic }}</strong>
              <span>复习日：{{ cp.reviewDate || '待定' }}</span>
            </div>
            <p>{{ cp.takeaway }}</p>
          </div>
        </div>
      </div>
    </el-drawer>
  </div>
</template>

<script setup>
import { ref, watch, onMounted, nextTick } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { listSubjectsApi } from '../api/subject'
import {
  pageNotesApi,
  getNoteApi,
  addNoteApi,
  updateNoteApi,
  deleteNotesApi
} from '../api/note'
import { renderMarkdown } from '../utils/markdown'

const subjects = ref([])
const rows = ref([])
const total = ref(0)
const loading = ref(false)
const selectedIds = ref([])
const token = ref('')

const searchForm = ref({
  page: 1,
  pageSize: 10,
  title: '',
  subjectId: null,
  difficulty: null,
  status: null,
  dateRange: [],
  begin: '',
  end: ''
})

// 核心技巧：watch 侦听日期数组自动拆解为 begin / end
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

const dialogVisible = ref(false)
const dialogTitle = ref('写新笔记')
const formRef = ref()
const emptyForm = () => ({
  id: null,
  noteCode: '',
  title: '',
  difficulty: 2,
  status: 2,
  studyMinutes: 45,
  coverImage: '',
  studyDate: new Date().toISOString().slice(0, 10),
  subjectId: null,
  summary: '',
  content: '',
  checkpoints: []
})
const form = ref(emptyForm())

// 深度侦听动态知识要点中的日期区间数组
watch(
  () => form.value.checkpoints,
  (list) => {
    if (!Array.isArray(list)) return
    list.forEach((cp) => {
      if (Array.isArray(cp.datePair) && cp.datePair.length === 2) {
        cp.startDate = cp.datePair[0]
        cp.reviewDate = cp.datePair[1]
      }
    })
  },
  { deep: true }
)

const rules = {
  noteCode: [{ required: true, message: '请输入唯一笔记编号', trigger: 'blur' }],
  title: [{ required: true, message: '请输入笔记标题', trigger: 'blur' }]
}

const readerVisible = ref(false)
const activeNote = ref({})

const diffLabel = (d) => ({ 1: '入门', 2: '进阶', 3: '核心', 4: '面试高频' }[d] || '未知')
const diffTagType = (d) => ({ 1: 'info', 2: '', 3: 'warning', 4: 'danger' }[d] || 'info')
const statusLabel = (s) => ({ 1: '未开始', 2: '学习中', 3: '已掌握', 4: '待复习' }[s] || '未知')
const statusTagType = (s) => ({ 1: 'info', 2: 'warning', 3: 'success', 4: 'danger' }[s] || 'info')

const fetchSubjects = async () => {
  const res = await listSubjectsApi()
  if (res.code === 1) subjects.value = res.data || []
}

const fetchPage = async () => {
  loading.value = true
  try {
    const params = {
      page: searchForm.value.page,
      pageSize: searchForm.value.pageSize,
      title: searchForm.value.title || undefined,
      subjectId: searchForm.value.subjectId || undefined,
      difficulty: searchForm.value.difficulty || undefined,
      status: searchForm.value.status || undefined,
      begin: searchForm.value.begin || undefined,
      end: searchForm.value.end || undefined
    }
    const res = await pageNotesApi(params)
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

const resetSearch = () => {
  searchForm.value = {
    page: 1,
    pageSize: 10,
    title: '',
    subjectId: null,
    difficulty: null,
    status: null,
    dateRange: [],
    begin: '',
    end: ''
  }
  fetchPage()
}

const onSelectionChange = (list) => {
  selectedIds.value = list.map((item) => item.id)
}

const openAdd = () => {
  dialogTitle.value = '写新笔记'
  form.value = emptyForm()
  dialogVisible.value = true
  nextTick(() => formRef.value?.clearValidate())
}

const openEdit = async (id) => {
  dialogTitle.value = '编辑学习笔记'
  const res = await getNoteApi(id)
  if (res.code === 1 && res.data) {
    const data = res.data
    const cps = (data.checkpoints || []).map((cp) => ({
      ...cp,
      datePair: cp.startDate && cp.reviewDate ? [cp.startDate, cp.reviewDate] : []
    }))
    form.value = { ...data, checkpoints: cps }
    dialogVisible.value = true
    nextTick(() => formRef.value?.clearValidate())
  }
}

const openReader = async (id) => {
  const res = await getNoteApi(id)
  if (res.code === 1 && res.data) {
    activeNote.value = res.data
    readerVisible.value = true
  }
}

const addCheckpoint = () => {
  form.value.checkpoints.push({ topic: '', takeaway: '', startDate: '', reviewDate: '', datePair: [] })
}

const removeCheckpoint = (idx) => {
  form.value.checkpoints.splice(idx, 1)
}

const beforeUpload = (file) => {
  const isImg = ['image/jpeg', 'image/png', 'image/webp', 'image/gif'].includes(file.type)
  if (!isImg) {
    ElMessage.error('仅支持 JPG / PNG / WebP / GIF 格式图片')
    return false
  }
  if (file.size / 1024 / 1024 > 10) {
    ElMessage.error('图片大小不能超过 10MB')
    return false
  }
  return true
}

const handleUploadSuccess = (res) => {
  if (res.code === 1) {
    form.value.coverImage = res.data
    ElMessage.success('知识脑图上传成功')
  } else {
    ElMessage.error(res.msg || '上传失败')
  }
}

const save = async () => {
  const valid = await formRef.value?.validate().catch(() => false)
  if (!valid) return

  const payload = {
    ...form.value,
    checkpoints: (form.value.checkpoints || [])
      .filter((cp) => cp.topic || cp.takeaway)
      .map(({ topic, takeaway, startDate, reviewDate }) => ({
        topic,
        takeaway,
        startDate: startDate || null,
        reviewDate: reviewDate || null
      }))
  }

  const res = payload.id ? await updateNoteApi(payload) : await addNoteApi(payload)
  if (res.code === 1) {
    ElMessage.success(payload.id ? '笔记已更新（一对多要点已同步）' : '笔记已保存')
    dialogVisible.value = false
    fetchPage()
  } else {
    ElMessage.error(res.msg || '保存失败')
  }
}

const handleDeleteSingle = async (id) => {
  await ElMessageBox.confirm('确认删除这篇学习笔记及其下所有知识要点吗？', '删除确认', { type: 'warning' }).catch(() => {
    throw new Error('cancel')
  })
  const res = await deleteNotesApi(id)
  if (res.code === 1) {
    ElMessage.success('删除成功')
    fetchPage()
  } else {
    ElMessage.error(res.msg || '删除失败')
  }
}

const handleBatchDelete = async () => {
  await ElMessageBox.confirm(`确认批量删除选中的 ${selectedIds.value.length} 篇笔记吗？`, '批量删除', {
    type: 'warning'
  }).catch(() => {
    throw new Error('cancel')
  })
  const res = await deleteNotesApi(selectedIds.value.join(','))
  if (res.code === 1) {
    ElMessage.success('批量删除成功')
    fetchPage()
  } else {
    ElMessage.error(res.msg || '删除失败')
  }
}

onMounted(() => {
  const raw = localStorage.getItem('loginUser')
  if (raw) {
    try {
      token.value = JSON.parse(raw).token || ''
    } catch {
      token.value = ''
    }
  }
  fetchSubjects()
  fetchPage()
})
</script>

<style scoped>
.cover-preview {
  width: 140px;
  height: 90px;
  object-fit: cover;
  border-radius: 8px;
  border: 1px solid #cbd5e1;
}

.cp-row {
  display: flex;
  gap: 8px;
  align-items: center;
  margin-bottom: 10px;
}

.reader-meta {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
  align-items: center;
}

.reader-date {
  font-size: 12px;
  color: #64748b;
  margin-left: auto;
}

.reader-cover {
  width: 100%;
  max-height: 220px;
  object-fit: cover;
  border-radius: 10px;
  margin-bottom: 14px;
}

.reader-content {
  background: #f8fafc;
  padding: 18px 20px;
  border-radius: 10px;
  border: 1px solid #e2e8f0;
}

.cp-card {
  background: #ffffff;
  border: 1px solid #e2e8f0;
  border-left: 4px solid #2563eb;
  border-radius: 8px;
  padding: 10px 12px;
  margin-bottom: 10px;
}

.cp-card-head {
  display: flex;
  justify-content: space-between;
  font-size: 13px;
  margin-bottom: 4px;
}

.cp-card-head span {
  color: #64748b;
  font-size: 12px;
}

.cp-card p {
  font-size: 13px;
  color: #475569;
  line-height: 1.5;
}
</style>
