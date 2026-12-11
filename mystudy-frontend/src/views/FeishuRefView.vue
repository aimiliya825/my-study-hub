<template>
  <div class="page-card">
    <div class="page-header">
      <div>
        <div class="page-title">📖 飞书 20 天讲义与全栈速查手册</div>
        <div class="page-sub">一站式聚合官方飞书 20 天配套讲义目录、RESTful 接口契约规范与 19 条全栈高频注解/命令速查卡</div>
      </div>
      <el-button type="primary" plain tag="a" :href="academyData.feishuWikiMeta.rootUrl" target="_blank">
        打开原始飞书云文档 ↗
      </el-button>
    </div>

    <el-tabs v-model="activeTab" type="border-card">
      <!-- Tab 1: 飞书 20 天讲义映射总表 -->
      <el-tab-pane label="1. 飞书 20 天讲义目录 (直达章节)" name="feishu">
        <div class="wiki-links">
          <el-tag effect="plain" type="info">官方直达子文档：</el-tag>
          <el-link type="primary" :href="academyData.feishuWikiMeta.introUrl" target="_blank">Web开发介绍</el-link>
          <el-link type="primary" :href="academyData.feishuWikiMeta.mavenUrl" target="_blank">03-Maven基础</el-link>
          <el-link type="primary" :href="academyData.feishuWikiMeta.deptUrl" target="_blank">07-部门管理(含406方案)</el-link>
          <el-link type="primary" :href="academyData.feishuWikiMeta.apiDocUrl" target="_blank">官方接口文档</el-link>
          <el-link type="primary" :href="academyData.feishuWikiMeta.qaDocUrl" target="_blank">阶段技术问答题目</el-link>
        </div>

        <el-table :data="academyData.feishu20Days" border stripe size="small">
          <el-table-column prop="day" label="讲义序号" width="95" align="center" />
          <el-table-column prop="phase" label="所属阶段" width="165" />
          <el-table-column prop="title" label="飞书讲义标题" min-width="260" />
          <el-table-column prop="keyPoints" label="核心知识点" min-width="300" />
          <el-table-column label="本站精讲" width="120" align="center">
            <template #default="scope">
              <el-button type="primary" link size="small" @click="jumpToChapter(scope.row.targetCh)">
                阅读 {{ scope.row.targetCh.toUpperCase() }} →
              </el-button>
            </template>
          </el-table-column>
        </el-table>
      </el-tab-pane>

      <!-- Tab 2: RESTful 接口契约速查 -->
      <el-tab-pane label="2. RESTful 接口契约速查" name="api">
        <el-table :data="academyData.apiContracts" border stripe size="small">
          <el-table-column prop="mod" label="模块" width="105" />
          <el-table-column label="方法" width="105" align="center">
            <template #default="s">
              <el-tag :type="methodType(s.row.method)" size="small">{{ s.row.method }}</el-tag>
            </template>
          </el-table-column>
          <el-table-column label="路径" width="210">
            <template #default="s"><code>{{ s.row.path }}</code></template>
          </el-table-column>
          <el-table-column prop="req" label="请求入参" min-width="200" />
          <el-table-column prop="resp" label="响应结构" min-width="220" />
          <el-table-column prop="note" label="业务规则说明" min-width="190" />
        </el-table>
      </el-tab-pane>

      <!-- Tab 3: 19 条全栈速查卡 -->
      <el-tab-pane label="3. 全栈 19 条核心注解与命令速查卡" name="ref">
        <div class="ref-toolbar">
          <el-radio-group v-model="selectedCat" size="small">
            <el-radio-button value="全部">全部 ({{ academyData.references.length }})</el-radio-button>
            <el-radio-button v-for="c in refCategories" :key="c" :value="c">{{ c }}</el-radio-button>
          </el-radio-group>
          <el-input v-model.trim="refKeyword" placeholder="筛选注解/命令..." clearable size="small" style="width: 210px" />
        </div>

        <div class="ref-grid">
          <div v-for="item in filteredRefs" :key="item.name" class="ref-card">
            <div class="ref-card-head">
              <strong>{{ item.name }}</strong>
              <el-tag size="small" effect="plain">{{ item.cat }}</el-tag>
            </div>
            <p class="ref-desc">{{ item.desc }}</p>
            <div class="ref-code">
              <pre>{{ item.ex }}</pre>
              <el-button size="small" type="primary" link @click="copy(item.ex)">复制</el-button>
            </div>
          </div>
        </div>
      </el-tab-pane>
    </el-tabs>
  </div>
</template>

<script setup>
import { ref, computed } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { academyData } from '../data/academyData'

const router = useRouter()
const activeTab = ref('feishu')
const selectedCat = ref('全部')
const refKeyword = ref('')

const refCategories = computed(() => [...new Set(academyData.references.map((r) => r.cat))])

const filteredRefs = computed(() => {
  const kw = refKeyword.value.toLowerCase()
  return academyData.references.filter((r) => {
    const okCat = selectedCat.value === '全部' || r.cat === selectedCat.value
    const okKw = !kw || r.name.toLowerCase().includes(kw) || r.desc.toLowerCase().includes(kw) || r.ex.toLowerCase().includes(kw)
    return okCat && okKw
  })
})

const methodType = (m) => {
  if (m.includes('DELETE')) return 'danger'
  if (m.includes('POST')) return 'success'
  if (m.includes('PUT')) return 'warning'
  return ''
}

const jumpToChapter = (chId) => {
  const num = chId.replace(/^ch/i, '')
  router.push({ path: '/knowledge', query: { ch: `CH-${num}` } })
}

const copy = async (txt) => {
  await navigator.clipboard.writeText(txt)
  ElMessage.success('示例代码已复制')
}
</script>

<style scoped>
.wiki-links {
  display: flex;
  flex-wrap: wrap;
  gap: 14px;
  align-items: center;
  margin-bottom: 14px;
  padding: 10px 14px;
  background: #f8fafc;
  border-radius: 8px;
}

.ref-toolbar {
  display: flex;
  flex-wrap: wrap;
  justify-content: space-between;
  align-items: center;
  gap: 10px;
  margin-bottom: 16px;
}

.ref-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
  gap: 14px;
}

.ref-card {
  border: 1px solid #e2e8f0;
  border-radius: 10px;
  padding: 14px;
  background: #ffffff;
  display: flex;
  flex-direction: column;
  justify-content: space-between;
}

.ref-card-head {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 8px;
}

.ref-card-head strong {
  color: #1d4ed8;
  font-size: 14px;
}

.ref-desc {
  font-size: 13px;
  color: #475569;
  line-height: 1.6;
  margin-bottom: 10px;
}

.ref-code {
  background: #0f172a;
  color: #e2e8f0;
  border-radius: 8px;
  padding: 8px 10px;
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  gap: 8px;
}

.ref-code pre {
  margin: 0;
  font-family: Consolas, Monaco, monospace;
  font-size: 12px;
  white-space: pre-wrap;
  word-break: break-all;
}
</style>
