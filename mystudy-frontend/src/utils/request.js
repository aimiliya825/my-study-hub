import axios from 'axios'
import { ElMessage } from 'element-plus'
import router from '../router'

/**
 * 前端灵魂基建：Axios 双拦截器（自动挂载 JWT token + 响应解包 & 401 踢回登录页）
 */
const request = axios.create({
  baseURL: '/api',
  timeout: 30000
})

request.interceptors.request.use(
  (config) => {
    const raw = localStorage.getItem('loginUser')
    if (raw) {
      try {
        const loginUser = JSON.parse(raw)
        if (loginUser && loginUser.token) {
          config.headers.token = loginUser.token
        }
      } catch {
        localStorage.removeItem('loginUser')
      }
    }
    return config
  },
  (error) => Promise.reject(error)
)

request.interceptors.response.use(
  (response) => response.data,
  (error) => {
    if (error.response && error.response.status === 401) {
      ElMessage.warning('登录状态已失效，请重新登录')
      localStorage.removeItem('loginUser')
      router.push('/login')
    } else {
      ElMessage.error(error.message || '网络请求异常，请确认后端服务已启动')
    }
    return Promise.reject(error)
  }
)

export default request
