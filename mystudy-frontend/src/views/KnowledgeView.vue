<template>
  <div class="kb-layout">
    <!-- 左侧：8 大阶段与 16 章知识点目录树 -->
    <aside class="kb-sidebar page-card">
      <div class="kb-side-top">
        <div class="kb-side-title">📚 课程知识点目录</div>
        <div class="kb-progress-wrap">
          <span class="kb-progress-text">已掌握 {{ masteredCount }} / {{ allNotes.length }} 篇</span>
          <el-progress :percentage="masteredPercent" :stroke-width="8" :show-text="false" />
        </div>
        <el-input
          v-model.trim="keyword"
          placeholder="搜索知识点标题/白话总结..."
          clearable
          prefix-icon="Search"
          size="small"
          style="margin-top: 10px"
        />
        <el-select
          v-model="selectedSubjectId"
          placeholder="按学习阶段筛选"
          clearable
          size="small"
          style="width: 100%; margin-top: 8px"
        >
          <el-option v-for="s in subjects" :key="s.id" :label="s.name" :value="s.id" />
        </el-select>
      </div>

      <div class="kb-list" v-loading="loadingList">
        <div
          v-for="item in filteredNotes"
          :key="item.id"
          class="kb-item"
          :class="{ active: activeNote && activeNote.id === item.id }"
          @click="selectNote(item.id)"
        >
          <div class="kb-item-top">
            <span class="kb-code">{{ item.noteCode }}</span>
            <el-tag :type="statusTagType(item.status)" size="small" effect="light">
              {{ statusLabel(item.status) }}
            </el-tag>
          </div>
          <div class="kb-item-title">{{ item.title }}</div>
          <div class="kb-item-sub">{{ item.subjectName || '未分类草稿' }} · {{ item.studyMinutes || 0 }} 分钟</div>
        </div>
        <el-empty v-if="!loadingList && filteredNotes.length === 0" description="没有匹配的知识点" :image-size="60" />
      </div>
    </aside>

    <!-- 右侧：沉浸式富文本知识点阅读区 -->
    <section class="kb-reader page-card" v-loading="loadingDetail">
      <template v-if="activeNote && activeNote.id">
        <div class="kb-reader-bar">
          <div class="kb-badges">
            <el-tag type="primary" effect="plain">{{ activeNote.noteCode }}</el-tag>
            <el-tag effect="plain">{{ activeNote.subjectName || '未分类草稿' }}</el-tag>
            <el-tag :type="diffTagType(activeNote.difficulty)">{{ diffLabel(activeNote.difficulty) }}</el-tag>
          </div>

          <div class="kb-actions">
            <span class="kb-status-label">学习进度：</span>
            <el-radio-group :model-value="activeNote.status" size="small" @change="changeStatus">
              <el-radio-button :value="1">未开始</el-radio-button>
              <el-radio-button :value="2">学习中</el-radio-button>
              <el-radio-button :value="3">已掌握</el-radio-button>
              <el-radio-button :value="4">待复习</el-radio-button>
            </el-radio-group>
            <el-button size="small" type="primary" plain @click="router.push('/notes')">去笔记管理编辑</el-button>
          </div>
        </div>

        <div class="kb-article md-prose" v-html="renderedHtml" @click="onArticleClick"></div>

        <!-- 底部：本章知识要点 Checklist -->
        <div class="kb-checkpoints" v-if="activeNote.checkpoints && activeNote.checkpoints.length">
          <el-divider content-position="left">✅ 本章核心学习目标与复习 Checklist ({{ activeNote.checkpoints.length }})</el-divider>
          <div class="cp-grid">
            <div v-for="cp in activeNote.checkpoints" :key="cp.id" class="cp-box">
              <div class="cp-box-head">
                <strong>{{ cp.topic }}</strong>
                <span>建议复习日：{{ cp.reviewDate || '随时' }}</span>
              </div>
              <p>{{ cp.takeaway }}</p>
            </div>
          </div>
        </div>
      </template>

      <el-empty v-else description="请从左侧选择一章知识点开始学习" />
    </section>
  </div>
</template>

<script setup>
import { ref, computed, watch, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { listSubjectsApi } from '../api/subject'
import { pageNotesApi, getNoteApi, updateNoteApi } from '../api/note'
import { renderMarkdown } from '../utils/markdown'

const route = useRoute()
const router = useRouter()
const subjects = ref([])
const allNotes = ref([])
const activeNote = ref(null)
const keyword = ref('')
const selectedSubjectId = ref(null)
const loadingList = ref(false)
const loadingDetail = ref(false)

const diffLabel = (d) => ({ 1: '入门', 2: '进阶', 3: '核心', 4: '面试高频' }[d] || '未知')
const diffTagType = (d) => ({ 1: 'info', 2: '', 3: 'warning', 4: 'danger' }[d] || 'info')
const statusLabel = (s) => ({ 1: '未开始', 2: '学习中', 3: '已掌握', 4: '待复习' }[s] || '未知')
const statusTagType = (s) => ({ 1: 'info', 2: 'warning', 3: 'success', 4: 'danger' }[s] || 'info')

const masteredCount = computed(() => allNotes.value.filter((n) => n.status === 3).length)
const masteredPercent = computed(() =>
  allNotes.value.length ? Math.round((masteredCount.value / allNotes.value.length) * 100) : 0
)

const filteredNotes = computed(() => {
  const kw = keyword.value.toLowerCase()
  return allNotes.value.filter((n) => {
    const matchSub = !selectedSubjectId.value || n.subjectId === selectedSubjectId.value
    const matchKw =
      !kw ||
      (n.title || '').toLowerCase().includes(kw) ||
      (n.summary || '').toLowerCase().includes(kw) ||
      (n.noteCode || '').toLowerCase().includes(kw)
    return matchSub && matchKw
  })
})

const renderedHtml = computed(() => renderMarkdown(activeNote.value?.content || ''))

const selectNote = async (id) => {
  loadingDetail.value = true
  try {
    const res = await getNoteApi(id)
    if (res.code === 1 && res.data) {
      activeNote.value = res.data
    }
  } finally {
    loadingDetail.value = false
  }
}

const changeStatus = async (newStatus) => {
  if (!activeNote.value) return
  const payload = { ...activeNote.value, status: newStatus }
  const res = await updateNoteApi(payload)
  if (res.code === 1) {
    activeNote.value.status = newStatus
    const target = allNotes.value.find((n) => n.id === activeNote.value.id)
    if (target) target.status = newStatus
    ElMessage.success(`已更新为「${statusLabel(newStatus)}」（已同步写入数据库与 AOP 足迹）`)
  } else {
    ElMessage.error(res.msg || '更新状态失败')
  }
}

const onArticleClick = async (e) => {
  const btn = e.target.closest('.md-copy-btn')
  if (!btn) return
  const raw = decodeURIComponent(btn.dataset.code || '')
  try {
    await navigator.clipboard.writeText(raw)
    ElMessage.success('代码已复制到剪贴板')
  } catch {
    ElMessage.warning('复制失败，请手动选中代码复制')
  }
}

onMounted(async () => {
  loadingList.value = true
  try {
    const [subRes, noteRes] = await Promise.all([
      listSubjectsApi(),
      pageNotesApi({ page: 1, pageSize: 100 })
    ])
    if (subRes.code === 1) subjects.value = subRes.data || []
    if (noteRes.code === 1 && noteRes.data) {
      // 按 ID 升序展示：第 01 章 -> 第 16 章 -> 个人笔记
      allNotes.value = (noteRes.data.rows || []).slice().sort((a, b) => a.id - b.id)
      const qCh = String(route.query.ch || '').toUpperCase()
      const matched = qCh ? allNotes.value.find((n) => (n.noteCode || '').toUpperCase() === qCh) : null
      if (matched) {
        await selectNote(matched.id)
      } else if (allNotes.value.length > 0) {
        await selectNote(allNotes.value[0].id)
      }
    }
  } finally {
    loadingList.value = false
  }
})

watch(
  () => route.query.ch,
  (ch) => {
    if (!ch || !allNotes.value.length) return
    const target = allNotes.value.find((n) => (n.noteCode || '').toUpperCase() === String(ch).toUpperCase())
    if (target) selectNote(target.id)
  }
)
</script>

<style scoped>
.kb-layout {
  display: flex;
  gap: 16px;
  height: calc(100vh - 104px);
}

.kb-sidebar {
  width: 320px;
  flex-shrink: 0;
  display: flex;
  flex-direction: column;
  padding: 16px;
  overflow: hidden;
}

.kb-side-title {
  font-size: 16px;
  font-weight: 700;
  color: #0f172a;
}

.kb-progress-wrap {
  margin-top: 8px;
}

.kb-progress-text {
  display: block;
  font-size: 12px;
  color: #64748b;
  margin-bottom: 4px;
}

.kb-list {
  flex: 1;
  overflow-y: auto;
  margin-top: 12px;
  padding-right: 4px;
}

.kb-item {
  padding: 10px 12px;
  border-radius: 10px;
  border: 1px solid #e2e8f0;
  margin-bottom: 8px;
  cursor: pointer;
  transition: all 0.15s ease;
  background: #ffffff;
}

.kb-item:hover {
  border-color: #93c5fd;
  background: #f8fafc;
}

.kb-item.active {
  border-color: #2563eb;
  background: #eff6ff;
  box-shadow: 0 2px 8px rgba(37, 99, 235, 0.12);
}

.kb-item-top {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 4px;
}

.kb-code {
  font-size: 11px;
  font-weight: 700;
  color: #2563eb;
}

.kb-item-title {
  font-size: 13px;
  font-weight: 600;
  color: #0f172a;
  line-height: 1.45;
}

.kb-item-sub {
  font-size: 11px;
  color: #64748b;
  margin-top: 4px;
}

.kb-reader {
  flex: 1;
  overflow-y: auto;
  padding: 24px 28px;
}

.kb-reader-bar {
  display: flex;
  flex-wrap: wrap;
  justify-content: space-between;
  align-items: center;
  gap: 12px;
  padding-bottom: 14px;
  margin-bottom: 18px;
  border-bottom: 1px solid #e2e8f0;
}

.kb-badges,
.kb-actions {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  gap: 8px;
}

.kb-status-label {
  font-size: 12px;
  color: #64748b;
}

.kb-checkpoints {
  margin-top: 28px;
}

.cp-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
  gap: 12px;
}

.cp-box {
  background: #f8fafc;
  border: 1px solid #e2e8f0;
  border-left: 4px solid #2563eb;
  border-radius: 8px;
  padding: 12px 14px;
}

.cp-box-head {
  display: flex;
  justify-content: space-between;
  font-size: 13px;
  margin-bottom: 6px;
}

.cp-box-head span {
  font-size: 11px;
  color: #64748b;
}

.cp-box p {
  font-size: 13px;
  color: #334155;
  line-height: 1.55;
}
</style>
