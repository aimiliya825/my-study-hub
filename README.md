# MyStudyHub · 我的个人全栈学习网站

> 与 `tlias-academy`（AI + JavaWeb 全栈课程）100% 知识点同构的可运行全栈个人学习网站。
> 技术栈：**SpringBoot 3.3 + MyBatis + PageHelper + JWT + ThreadLocal + Spring AOP + 自定义 Starter + Maven 多模块 + Vue 3 + Vite + Element Plus + ECharts + Nginx + Docker**。

## 快速启动（本地零成本模式，无需预先装 MySQL！）

### 方式一：本机一键启动（推荐）
```powershell
powershell -ExecutionPolicy Bypass -File d:\antigravity_project\my-study-hub\start-local.ps1
```
然后打开浏览器访问 **http://127.0.0.1:5173**，使用默认账号 **`admin`** / 密码 **`123456`** 登录！

### 方式二：分步启动前后端
1. 启动后端（端口 `8080`，默认激活持久化 `h2` 兼容模式）：
```powershell
cd d:\antigravity_project\my-study-hub\mystudy-backend
mvn -s .mvn\settings.xml -pl mystudy-web spring-boot:run
```
> 后端启动后会自动建表并写入演示数据，默认管理员账号：**`admin`** / 密码：**`123456`**。
> 如需连接本机 MySQL 8，先执行 `schema-mysql.sql` 和 `data.sql`，再用 `mvn -s .mvn\settings.xml -pl mystudy-web spring-boot:run "-Dspring-boot.run.profiles=mysql"` 启动。

2. 启动前端（端口 `5173`，自动代理 `/api` 到 `8080`）：
```powershell
cd d:\antigravity_project\my-study-hub\mystudy-frontend
npm run dev
```

### 3. Docker Compose 三容器一键部署（MySQL 8 + SpringBoot3 + Nginx）
```powershell
# 1) 打包后端可执行 Jar
cd d:\antigravity_project\my-study-hub\mystudy-backend
mvn clean package -DskipTests

# 2) 打包前端 dist/
cd d:\antigravity_project\my-study-hub\mystudy-frontend
npm run build

# 3) 一键编排启动
cd d:\antigravity_project\my-study-hub
docker compose -f deploy/docker-compose.yml up -d --build
```

## 目录与学习地图

- 完整代码 ↔ 16 章知识点对照手册：[docs/LEARNING-MAP.md](./docs/LEARNING-MAP.md)
- 阶段 1 静态/Vue3 CDN 教学原型：[prototype/stage1-html-css.html](./prototype/stage1-html-css.html) | [prototype/stage1-vue3-axios.html](./prototype/stage1-vue3-axios.html)
- 后端多模块工程：[mystudy-backend/pom.xml](./mystudy-backend/pom.xml)
- 前端工程：[mystudy-frontend/package.json](./mystudy-frontend/package.json)
- 容器部署套件：[deploy/docker-compose.yml](./deploy/docker-compose.yml)
