<template>
  <div class="page-card">
    <div class="page-header">
      <div>
        <div class="page-title">🤖 AI 编程提效工坊（5 大全栈研发场景）</div>
        <div class="page-sub">掌握「结构化 Prompt 提示词 + 人工 Code Review 排雷清单」双轮工作流，告别盲目复制 AI 报错代码</div>
      </div>
    </div>

    <div class="scenario-tabs">
      <el-button
        v-for="(sc, idx) in academyData.aiScenarios"
        :key="sc.id"
        :type="activeIdx === idx ? 'primary' : ''"
        @click="activeIdx = idx"
      >
        {{ idx + 1 }}. {{ sc.phase }}
      </el-button>
    </div>

    <div v-if="current" class="ai-workspace">
      <div class="ai-meta">
        <h3>{{ current.title }}</h3>
        <el-tag type="success" effect="plain">推荐工具：{{ current.tool }}</el-tag>
      </div>

      <div class="ai-split">
        <!-- 左侧：结构化 Prompt -->
        <div class="ai-box">
          <div class="ai-box-hd">
            <span>💬 高质量结构化 Prompt（可直接复制发给 AI）</span>
            <el-button type="primary" size="small" @click="copy(current.prompt)">复制 Prompt</el-button>
          </div>
          <pre class="prompt-pre">{{ current.prompt }}</pre>
        </div>

        <!-- 右侧：AI 产出代码 -->
        <div class="ai-box dark">
          <div class="ai-box-hd">
            <span>✨ AI 标准化产出示例（{{ current.lang.toUpperCase() }}）</span>
            <el-button type="primary" link size="small" @click="copy(current.output)">复制代码</el-button>
          </div>
          <pre class="code-pre">{{ current.output }}</pre>
        </div>
      </div>

      <!-- 底部：人工 Code Review 排雷清单 -->
      <div class="review-box">
        <div class="review-title">🛡 人工 Code Review 必查排雷清单（逐项勾选确认）</div>
        <div v-for="(item, idx) in current.checklist" :key="idx" class="review-item">
          <el-checkbox v-model="checkedMap[`${current.id}-${idx}`]">{{ item }}</el-checkbox>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed } from 'vue'
import { ElMessage } from 'element-plus'
import { academyData } from '../data/academyData'

const activeIdx = ref(0)
const checkedMap = ref({})
const current = computed(() => academyData.aiScenarios[activeIdx.value])

const copy = async (txt) => {
  await navigator.clipboard.writeText(txt)
  ElMessage.success('已复制到剪贴板')
}
</script>

<style scoped>
.scenario-tabs {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
  margin-bottom: 18px;
}

.ai-meta {
  display: flex;
  justify-content: space-between;
  align-items: center;
  flex-wrap: wrap;
  gap: 8px;
  margin-bottom: 14px;
}

.ai-split {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(360px, 1fr));
  gap: 16px;
}

.ai-box {
  border: 1px solid #cbd5e1;
  border-radius: 10px;
  overflow: hidden;
  background: #f8fafc;
}

.ai-box.dark {
  background: #0f172a;
  border-color: #1e293b;
  color: #e2e8f0;
}

.ai-box-hd {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 10px 14px;
  background: rgba(148, 163, 184, 0.14);
  font-size: 13px;
  font-weight: 700;
}

.prompt-pre,
.code-pre {
  margin: 0;
  padding: 14px;
  white-space: pre-wrap;
  word-break: break-word;
  font-size: 13px;
  line-height: 1.7;
  font-family: Consolas, Monaco, "Microsoft YaHei", monospace;
}

.review-box {
  margin-top: 16px;
  padding: 16px;
  border-radius: 10px;
  background: #fffbeb;
  border: 1px solid #fde68a;
}

.review-title {
  font-weight: 700;
  color: #92400e;
  margin-bottom: 10px;
}

.review-item {
  margin-bottom: 6px;
}
</style>
