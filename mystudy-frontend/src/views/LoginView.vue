<template>
  <div class="login-page">
    <div class="login-card">
      <div class="brand">
        <div class="brand-badge">MS</div>
        <div>
          <h1>MyStudyHub</h1>
          <p>个人全栈学习与知识管理空间</p>
        </div>
      </div>

      <el-form ref="formRef" :model="form" :rules="rules" label-position="top" @keyup.enter="handleLogin">
        <el-form-item label="站长账号" prop="username">
          <el-input v-model.trim="form.username" placeholder="请输入用户名（默认 admin）" size="large" prefix-icon="User" />
        </el-form-item>
        <el-form-item label="登录密码" prop="password">
          <el-input v-model="form.password" type="password" show-password placeholder="请输入密码（默认 123456）" size="large" prefix-icon="Lock" />
        </el-form-item>
        <el-button type="primary" size="large" :loading="loading" class="login-btn" @click="handleLogin">
          进入我的学习空间
        </el-button>
      </el-form>

      <div class="login-hint">
        <span>演示账号：<code>admin</code> / 密码：<code>123456</code></span>
        <span>登录后自动签发 JWT 令牌并开启 AOP 学习足迹记录</span>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { loginApi } from '../api/auth'

const router = useRouter()
const formRef = ref()
const loading = ref(false)
const form = ref({ username: 'admin', password: '' })

const rules = {
  username: [{ required: true, message: '请输入用户名', trigger: 'blur' }],
  password: [{ required: true, message: '请输入密码', trigger: 'blur' }]
}

const handleLogin = async () => {
  if (!formRef.value) return
  const valid = await formRef.value.validate().catch(() => false)
  if (!valid) return

  loading.value = true
  try {
    const res = await loginApi(form.value)
    if (res.code === 1) {
      localStorage.setItem('loginUser', JSON.stringify(res.data))
      ElMessage.success(`欢迎回来，${res.data.nickname || res.data.username}！`)
      router.push('/dashboard')
    } else {
      ElMessage.error(res.msg || '登录失败')
    }
  } finally {
    loading.value = false
  }
}
</script>

<style scoped>
.login-page {
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  background: linear-gradient(135deg, #0f172a 0%, #1e293b 50%, #1d4ed8 100%);
  padding: 20px;
}

.login-card {
  width: 100%;
  max-width: 420px;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 18px;
  padding: 36px 32px;
  box-shadow: 0 24px 60px rgba(15, 23, 42, 0.35);
}

.brand {
  display: flex;
  align-items: center;
  gap: 14px;
  margin-bottom: 28px;
}

.brand-badge {
  width: 48px;
  height: 48px;
  border-radius: 14px;
  background: linear-gradient(135deg, #2563eb, #06b6d4);
  color: #fff;
  font-size: 20px;
  font-weight: 800;
  display: flex;
  align-items: center;
  justify-content: center;
}

.brand h1 {
  font-size: 22px;
  color: #0f172a;
}

.brand p {
  font-size: 13px;
  color: #64748b;
  margin-top: 2px;
}

.login-btn {
  width: 100%;
  margin-top: 8px;
  font-weight: 600;
}

.login-hint {
  margin-top: 20px;
  padding-top: 16px;
  border-top: 1px dashed #cbd5e1;
  display: flex;
  flex-direction: column;
  gap: 6px;
  font-size: 12px;
  color: #64748b;
  text-align: center;
}

.login-hint code {
  background: #eff6ff;
  color: #1d4ed8;
  padding: 1px 6px;
  border-radius: 4px;
}
</style>
