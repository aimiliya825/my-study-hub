import { createRouter, createWebHistory } from 'vue-router'
import LoginView from '../views/LoginView.vue'
import LayoutView from '../views/LayoutView.vue'
import DashboardView from '../views/DashboardView.vue'
import KnowledgeView from '../views/KnowledgeView.vue'
import LabsView from '../views/LabsView.vue'
import FeishuRefView from '../views/FeishuRefView.vue'
import AiStudioView from '../views/AiStudioView.vue'
import QuizInterviewView from '../views/QuizInterviewView.vue'
import SubjectView from '../views/SubjectView.vue'
import NoteView from '../views/NoteView.vue'
import PlanView from '../views/PlanView.vue'
import ErrorBookView from '../views/ErrorBookView.vue'
import LogView from '../views/LogView.vue'

const routes = [
  { path: '/login', name: 'login', component: LoginView, meta: { title: '站长登录' } },
  {
    path: '/',
    component: LayoutView,
    redirect: '/dashboard',
    children: [
      { path: 'dashboard', name: 'dashboard', component: DashboardView, meta: { title: '学习数据大屏' } },
      { path: 'knowledge', name: 'knowledge', component: KnowledgeView, meta: { title: '课程知识库（16章全集）' } },
      { path: 'labs', name: 'labs', component: LabsView, meta: { title: '全栈互动演练场' } },
      { path: 'feishu-ref', name: 'feishu-ref', component: FeishuRefView, meta: { title: '飞书讲义与全栈速查' } },
      { path: 'ai-studio', name: 'ai-studio', component: AiStudioView, meta: { title: 'AI 编程提效工坊' } },
      { path: 'quiz-interview', name: 'quiz-interview', component: QuizInterviewView, meta: { title: '闯关测验与高频面试' } },
      { path: 'subjects', name: 'subjects', component: SubjectView, meta: { title: '学科专栏管理' } },
      { path: 'notes', name: 'notes', component: NoteView, meta: { title: '学习笔记与要点' } },
      { path: 'plans', name: 'plans', component: PlanView, meta: { title: '阶段学习计划' } },
      { path: 'errors', name: 'errors', component: ErrorBookView, meta: { title: '错题与 Bug 复盘本' } },
      { path: 'logs', name: 'logs', component: LogView, meta: { title: 'AOP 学习足迹审计' } }
    ]
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

router.beforeEach((to, from, next) => {
  if (to.path === '/login') {
    next()
    return
  }
  const raw = localStorage.getItem('loginUser')
  if (!raw) {
    next('/login')
    return
  }
  next()
})

export default router
