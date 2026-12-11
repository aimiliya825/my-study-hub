<template>
  <div class="page-card">
    <div class="page-header">
      <div>
        <div class="page-title">🏆 闯关测验与企业级高频面试题库</div>
        <div class="page-sub">10 道核心知识点在线评分自测（错题支持一键存入数据库错题复盘本！）+ 7 道大厂高频面试标准答题模板</div>
      </div>
    </div>

    <el-tabs v-model="activeTab" type="border-card">
      <!-- Tab 1: 10 道闯关测验 -->
      <el-tab-pane label="1. 全栈核心闯关测验 (10题)" name="quiz">
        <div class="quiz-score-bar">
          <div>
            已作答：<strong>{{ answeredCount }} / {{ academyData.quizzes.length }}</strong> 题 ·
            答对：<strong style="color: #16a34a">{{ correctCount }}</strong> 题 ·
            当前得分：<strong style="color: #2563eb; font-size: 18px">{{ correctCount * 10 }}</strong> / 100 分
          </div>
          <el-button size="small" @click="resetQuiz">重置全部答题</el-button>
        </div>

        <div v-for="(item, qIdx) in academyData.quizzes" :key="qIdx" class="quiz-card">
          <div class="quiz-q">{{ item.q }}</div>
          <div class="quiz-options">
            <div
              v-for="(opt, oIdx) in item.options"
              :key="oIdx"
              class="quiz-opt"
              :class="optionClass(qIdx, oIdx, item.answer)"
              @click="selectOption(qIdx, oIdx)"
            >
              {{ opt }}
            </div>
          </div>

          <div v-if="userAnswers[qIdx] !== undefined" class="quiz-feedback" :class="userAnswers[qIdx] === item.answer ? 'right' : 'wrong'">
            <div class="fb-top">
              <strong>{{ userAnswers[qIdx] === item.answer ? '✅ 回答正确！' : '❌ 回答有误，建议复盘！' }}</strong>
              <el-button
                v-if="userAnswers[qIdx] !== item.answer"
                type="danger"
                size="small"
                plain
                :loading="savingIdx === qIdx"
                @click="saveToErrorBook(item, qIdx)"
              >
                + 一键加入我的错题复盘本（真实入库）
              </el-button>
            </div>
            <p>💡 解析：{{ item.explain }}</p>
          </div>
        </div>
      </el-tab-pane>

      <!-- Tab 2: 7 道高频面试题 -->
      <el-tab-pane label="2. 企业高频面试题精讲 (7题)" name="interview">
        <div style="margin-bottom: 14px">
          <el-radio-group v-model="ivCat" size="small">
            <el-radio-button value="全部">全部 ({{ academyData.interviews.length }})</el-radio-button>
            <el-radio-button v-for="c in interviewCats" :key="c" :value="c">{{ c }}</el-radio-button>
          </el-radio-group>
        </div>

        <el-collapse v-model="openedInterviews">
          <el-collapse-item v-for="(iv, idx) in filteredInterviews" :key="iv.q" :name="idx">
            <template #title>
              <el-tag size="small" effect="plain" style="margin-right: 10px">{{ iv.cat }}</el-tag>
              <span style="font-weight: 600">{{ iv.q }}</span>
            </template>
            <div class="iv-answer">{{ iv.a }}</div>
          </el-collapse-item>
        </el-collapse>
      </el-tab-pane>
    </el-tabs>
  </div>
</template>

<script setup>
import { ref, computed } from 'vue'
import { ElMessage } from 'element-plus'
import { academyData } from '../data/academyData'
import { addErrorApi } from '../api/error'

const activeTab = ref('quiz')
const userAnswers = ref({})
const savingIdx = ref(-1)

const answeredCount = computed(() => Object.keys(userAnswers.value).length)
const correctCount = computed(() =>
  academyData.quizzes.reduce((acc, q, idx) => acc + (userAnswers.value[idx] === q.answer ? 1 : 0), 0)
)

const selectOption = (qIdx, oIdx) => {
  if (userAnswers.value[qIdx] !== undefined) return
  userAnswers.value = { ...userAnswers.value, [qIdx]: oIdx }
}

const optionClass = (qIdx, oIdx, answer) => {
  const chosen = userAnswers.value[qIdx]
  if (chosen === undefined) return ''
  if (oIdx === answer) return 'is-correct'
  if (oIdx === chosen && chosen !== answer) return 'is-wrong'
  return 'is-muted'
}

const resetQuiz = () => {
  userAnswers.value = {}
}

const saveToErrorBook = async (item, qIdx) => {
  savingIdx.value = qIdx
  try {
    const code = `QUIZ-${String(qIdx + 1).padStart(2, '0')}`
    const res = await addErrorApi({
      errorCode: code,
      title: `[闯关错题] ${item.q.slice(0, 80)}`,
      category: 6,
      symptom: `自测误选：${item.options[userAnswers.value[qIdx]]}`,
      rootCause: `正确答案：${item.options[item.answer]}`,
      solution: item.explain,
      planId: 2
    })
    if (res.code === 1) {
      ElMessage.success('已写入后端数据库「错题与 Bug 复盘本」，并已记录 AOP 足迹！')
    } else {
      ElMessage.warning(res.msg || '该错题可能已在错题本中')
    }
  } finally {
    savingIdx.value = -1
  }
}

// Interviews
const ivCat = ref('全部')
const openedInterviews = ref([0, 1])
const interviewCats = computed(() => [...new Set(academyData.interviews.map((i) => i.cat))])
const filteredInterviews = computed(() =>
  academyData.interviews.filter((i) => ivCat.value === '全部' || i.cat === ivCat.value)
)
</script>

<style scoped>
.quiz-score-bar {
  display: flex;
  justify-content: space-between;
  align-items: center;
  flex-wrap: wrap;
  gap: 10px;
  padding: 12px 16px;
  background: #eff6ff;
  border-radius: 10px;
  margin-bottom: 16px;
  font-size: 14px;
}

.quiz-card {
  border: 1px solid #e2e8f0;
  border-radius: 10px;
  padding: 16px;
  margin-bottom: 14px;
  background: #ffffff;
}

.quiz-q {
  font-weight: 700;
  font-size: 14.5px;
  margin-bottom: 12px;
  color: #0f172a;
}

.quiz-options {
  display: grid;
  gap: 8px;
}

.quiz-opt {
  padding: 10px 14px;
  border: 1px solid #cbd5e1;
  border-radius: 8px;
  cursor: pointer;
  font-size: 13.5px;
  transition: all 0.15s;
}

.quiz-opt:hover {
  border-color: #2563eb;
  background: #f8fafc;
}

.quiz-opt.is-correct {
  border-color: #16a34a;
  background: #dcfce7;
  color: #14532d;
  font-weight: 600;
}

.quiz-opt.is-wrong {
  border-color: #dc2626;
  background: #fee2e2;
  color: #7f1d1d;
}

.quiz-opt.is-muted {
  opacity: 0.65;
}

.quiz-feedback {
  margin-top: 12px;
  padding: 10px 14px;
  border-radius: 8px;
  font-size: 13px;
  line-height: 1.6;
}

.quiz-feedback.right {
  background: #f0fdf4;
  border-left: 4px solid #16a34a;
}

.quiz-feedback.wrong {
  background: #fef2f2;
  border-left: 4px solid #dc2626;
}

.fb-top {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 4px;
}

.iv-answer {
  padding: 10px 14px;
  background: #f8fafc;
  border-radius: 8px;
  font-size: 13.5px;
  line-height: 1.8;
  color: #334155;
}
</style>
