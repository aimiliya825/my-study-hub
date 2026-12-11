import { defineConfig } from 'vite'
import vue from '@vitejs/plugin-vue'

export default defineConfig({
  plugins: [vue()],
  server: {
    port: 5173,
    proxy: {
      // 阶段 6 核心：Vite 开发服务器代理转发 /api，彻底破除浏览器 CORS 同源限制
      '/api': {
        target: 'http://127.0.0.1:8081',
        changeOrigin: true,
        rewrite: (path) => path.replace(/^\/api/, '')
      },
      // 代理本地上传的知识脑图与封面图片
      '/uploads': {
        target: 'http://127.0.0.1:8081',
        changeOrigin: true
      }
    }
  }
})
