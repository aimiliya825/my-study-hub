<template>
  <el-container class="layout-root">
    <!-- 左侧分组导航栏 -->
    <el-aside width="242px" class="layout-aside">
      <div class="logo-box">
        <div class="logo-icon">MS</div>
        <div>
          <div class="logo-title">MyStudyHub</div>
          <div class="logo-sub">全栈个人学习完成品</div>
        </div>
      </div>

      <div class="menu-scroll">
        <div class="menu-group-label">学习与互动演练</div>
        <el-menu
          :default-active="route.path"
          router
          background-color="#0f172a"
          text-color="#cbd5e1"
          active-text-color="#38bdf8"
          class="side-menu"
        >
          <el-menu-item index="/dashboard">
            <el-icon><DataAnalysis /></el-icon>
            <span>学习数据大屏</span>
          </el-menu-item>
          <el-menu-item index="/knowledge">
            <el-icon><Reading /></el-icon>
            <span>课程知识库 (16章)</span>
          </el-menu-item>
          <el-menu-item index="/labs">
            <el-icon><Cpu /></el-icon>
            <span>互动演练场 (4实验)</span>
          </el-menu-item>
          <el-menu-item index="/feishu-ref">
            <el-icon><Document /></el-icon>
            <span>飞书讲义与速查</span>
          </el-menu-item>
          <el-menu-item index="/ai-studio">
            <el-icon><MagicStick /></el-icon>
            <span>AI 编程工坊</span>
          </el-menu-item>
          <el-menu-item index="/quiz-interview">
            <el-icon><Trophy /></el-icon>
            <span>闯关测验与面试</span>
          </el-menu-item>
        </el-menu>

        <div class="menu-group-label">个人数据库管理台</div>
        <el-menu
          :default-active="route.path"
          router
          background-color="#0f172a"
          text-color="#cbd5e1"
          active-text-color="#38bdf8"
          class="side-menu"
        >
          <el-menu-item index="/subjects">
            <el-icon><Collection /></el-icon>
            <span>学科专栏管理</span>
          </el-menu-item>
          <el-menu-item index="/notes">
            <el-icon><Notebook /></el-icon>
            <span>学习笔记与要点</span>
          </el-menu-item>
          <el-menu-item index="/plans">
            <el-icon><Calendar /></el-icon>
            <span>阶段学习计划</span>
          </el-menu-item>
          <el-menu-item index="/errors">
            <el-icon><WarningFilled /></el-icon>
            <span>错题与 Bug 复盘本</span>
          </el-menu-item>
          <el-menu-item index="/logs">
            <el-icon><List /></el-icon>
            <span>AOP 学习足迹审计</span>
          </el-menu-item>
        </el-menu>
      </div>
    </el-aside>

    <!-- 右侧主内容区 -->
    <el-container>
      <el-header class="layout-header">
        <div class="header-left">
          <span class="current-title">{{ route.meta.title || '学习工作台' }}</span>
          <el-button size="small" plain icon="Search" class="search-trigger" @click="openSearch">
            全局搜索知识点 / 速查 / 面试 (Ctrl+K)
          </el-button>
        </div>

        <div class="header-right">
          <span class="user-greet">你好，{{ loginUser.nickname || loginUser.username || '站长' }}</span>
          <el-button type="danger" plain size="small" @click="handleLogout">退出登录</el-button>
        </div>
      </el-header>

      <el-main class="layout-main">
        <router-view />
      </el-main>
    </el-container>

    <!-- 全局 Ctrl+K 快捷搜索弹窗 -->
    <el-dialog v-model="searchVisible" title="🔍 全局知识搜索（支持搜章节、飞书讲义、速查卡、面试题）" width="620px" top="10vh">
      <el-input
        ref="searchInputRef"
        v-model.trim="searchQuery"
        placeholder="输入关键词，如 406、PageHelper、ThreadLocal、Nginx、AOP..."
        clearable
        prefix-icon="Search"
        size="large"
      />
      <div class="search-results">
        <div
          v-for="(item, idx) in searchResults"
          :key="idx"
          class="search-item"
          @click="goSearchItem(item)"
        >
          <div class="search-item-head">
            <el-tag size="small" :type="item.tagType">{{ item.kind }}</el-tag>
            <strong>{{ item.title }}</strong>
          </div>
          <p>{{ item.desc }}</p>
        </div>
        <el-empty v-if="searchQuery && searchResults.length === 0" description="未找到匹配条目，试试换个关键词" :image-size="60" />
      </div>
    </el-dialog>
  </el-container>
</template>

<script setup>
import { ref, computed, onMounted, onBeforeUnmount, nextTick } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import { academyData } from '../data/academyData'

const route = useRoute()
const router = useRouter()
const loginUser = ref({})

const searchVisible = ref(false)
const searchQuery = ref('')
const searchInputRef = ref()

// 静态聚合全局检索索引（20天讲义 + 19条速查 + 7道面试 + 10道测验 + 11个接口）
const searchIndex = [
  ...academyData.feishu20Days.map((d) => ({
    kind: d.day,
    tagType: 'primary',
    title: d.title,
    desc: d.keyPoints,
    to: { path: '/knowledge', query: { ch: `CH-${d.targetCh.replace(/^ch/i, '')}` } }
  })),
  ...academyData.references.map((r) => ({
    kind: `速查·${r.cat}`,
    tagType: 'success',
    title: r.name,
    desc: r.desc,
    to: { path: '/feishu-ref' }
  })),
  ...academyData.interviews.map((iv) => ({
    kind: `面试·${iv.cat}`,
    tagType: 'warning',
    title: iv.q,
    desc: iv.a,
    to: { path: '/quiz-interview' }
  })),
  ...academyData.quizzes.map((qz) => ({
    kind: '闯关测验',
    tagType: 'danger',
    title: qz.q,
    desc: qz.explain,
    to: { path: '/quiz-interview' }
  }))
]

const searchResults = computed(() => {
  const kw = searchQuery.value.toLowerCase()
  if (!kw) return searchIndex.slice(0, 8)
  return searchIndex
    .filter((i) => `${i.kind} ${i.title} ${i.desc}`.toLowerCase().includes(kw))
    .slice(0, 15)
})

const openSearch = () => {
  searchVisible.value = true
  nextTick(() => searchInputRef.value?.focus())
}

const goSearchItem = (item) => {
  searchVisible.value = false
  router.push(item.to)
}

const handleKeydown = (e) => {
  if ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === 'k') {
    e.preventDefault()
    openSearch()
  }
}

onMounted(() => {
  window.addEventListener('keydown', handleKeydown)
  const raw = localStorage.getItem('loginUser')
  if (raw) {
    try {
      loginUser.value = JSON.parse(raw)
    } catch {
      loginUser.value = {}
    }
  }
})

onBeforeUnmount(() => {
  window.removeEventListener('keydown', handleKeydown)
})

const handleLogout = async () => {
  await ElMessageBox.confirm('确定要退出当前个人学习空间吗？', '退出确认', {
    confirmButtonText: '退出登录',
    cancelButtonText: '继续学习',
    type: 'warning'
  }).catch(() => {
    throw new Error('cancel')
  })
  localStorage.removeItem('loginUser')
  ElMessage.success('已安全退出')
  router.push('/login')
}
</script>

<style scoped>
.layout-root {
  height: 100vh;
}

.layout-aside {
  background: #0f172a;
  color: #fff;
  display: flex;
  flex-direction: column;
  overflow: hidden;
}

.logo-box {
  height: 62px;
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 0 18px;
  border-bottom: 1px solid rgba(255, 255, 255, 0.08);
  flex-shrink: 0;
}

.logo-icon {
  width: 36px;
  height: 36px;
  border-radius: 10px;
  background: linear-gradient(135deg, #2563eb, #06b6d4);
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: 800;
  font-size: 15px;
}

.logo-title {
  font-size: 16px;
  font-weight: 700;
}

.logo-sub {
  font-size: 11px;
  color: #94a3b8;
}

.menu-scroll {
  flex: 1;
  overflow-y: auto;
  padding-bottom: 16px;
}

.menu-group-label {
  font-size: 11px;
  font-weight: 700;
  color: #64748b;
  letter-spacing: 0.06em;
  padding: 14px 18px 4px;
}

.side-menu {
  border-right: none;
}

.side-menu :deep(.el-menu-item) {
  height: 44px;
  line-height: 44px;
}

.layout-header {
  height: 60px;
  background: #ffffff;
  border-bottom: 1px solid #e2e8f0;
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 0 24px;
}

.header-left {
  display: flex;
  align-items: center;
  gap: 14px;
}

.current-title {
  font-size: 17px;
  font-weight: 700;
  color: #0f172a;
}

.search-trigger {
  color: #64748b;
}

.header-right {
  display: flex;
  align-items: center;
  gap: 14px;
}

.user-greet {
  font-size: 14px;
  color: #334155;
  font-weight: 500;
}

.layout-main {
  background: #f1f5f9;
  padding: 20px;
  overflow-y: auto;
}

.search-results {
  margin-top: 14px;
  max-height: 380px;
  overflow-y: auto;
}

.search-item {
  padding: 10px 12px;
  border: 1px solid #e2e8f0;
  border-radius: 8px;
  margin-bottom: 8px;
  cursor: pointer;
  transition: all 0.15s;
}

.search-item:hover {
  border-color: #2563eb;
  background: #eff6ff;
}

.search-item-head {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 4px;
}

.search-item p {
  font-size: 12.5px;
  color: #64748b;
  line-height: 1.5;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}
</style>
