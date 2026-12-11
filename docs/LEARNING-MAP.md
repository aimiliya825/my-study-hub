# 🗺 MyStudyHub 全栈代码 ↔ 课程 16 章知识点对照地图

通过对照这份地图阅读、调试和二次修改 `MyStudyHub` 的代码，你可以逐章消化 `tlias-academy` 网站里的全部知识！

| 学习阶段 | 对应课程章节 | 在本项目中的落地文件与核心亮点 |
| :--- | :--- | :--- |
| **阶段 1：前端基础** | `ch01` HTML/CSS/Flex<br>`ch02` JS/Vue3/Axios | `prototype/stage1-html-css.html`（`border-box`、Flex、GET 表单 `name`）<br>`prototype/stage1-vue3-axios.html`（`ref`、`v-model`、`v-for`、`v-show`、`async/await`）<br>`prototype/mock/notes.json` + `prototype/preview.mjs` |
| **阶段 2：后端基石** | `ch03` Maven/JUnit5<br>`ch04` HTTP/SpringBoot3/IoC | `mystudy-backend/pom.xml`（Maven 父子聚合 + `<dependencyManagement>`）<br>`mystudy-pojo/.../Result.java`（统一响应 + `@Data` 防 406）<br>`mystudy-web/src/test/java/com/mystudy/*.java`（JUnit5 `Assertions` 单测） |
| **阶段 3：持久层** | `ch05` MySQL 建模<br>`ch06` MyBatis 进阶 | `mystudy-web/.../sql/schema-mysql.sql`（8 张核心表逻辑外键 + B+ 树索引）<br>`mystudy-web/.../com/mystudy/mapper/StudyNoteMapper.xml`（`LEFT JOIN`、`#{}`、`<where><if><set><foreach>`） |
| **阶段 4：核心业务** | `ch07` RESTful/分页<br>`ch08` 事务/OSS<br>`ch09` 回显/异常/报表 | `SubjectController` + `SubjectServiceImpl`（RESTful + 删除前统计防误删）<br>`StudyNoteServiceImpl`（`PageHelper`、`@Options` 主键回填、`@Transactional` + `REQUIRES_NEW` 先删后增）<br>`GlobalExceptionHandler`（`@RestControllerAdvice` 统一拦截）<br>`StudyPlanMapper.xml`（`CASE WHEN` 动态状态）+ `ErrorBookMapper`（原子复习累加）+ `ReportMapper.xml`（ECharts SQL） |
| **阶段 5：安全与切面** | `ch10` JWT/拦截器/ThreadLocal<br>`ch11` Spring AOP | `JwtUtils.java`、`CurrentHolder.java`、`TokenInterceptor.java`（`afterCompletion` 清理 `ThreadLocal`）<br>`LogOperation.java` + `OperationLogAspect.java`（`@Around` 无侵入采集操作耗时写入 `operate_log`） |
| **阶段 6：Vue3 工程化** | `ch12` 代理/拦截器/路由<br>`ch13` Element Plus 实战 | `mystudy-frontend/vite.config.js`（`/api` 代理破 CORS）<br>`src/utils/request.js`（自动带 `token` + 401 踢回登录页）<br>`src/router/index.js`（嵌套子路由 + 路由守卫）<br>`src/views/NoteView.vue`（`watch` 拆日期、插槽、`<el-upload :headers="{ token }">`、动态要点表单、阅读抽屉）<br>`src/views/DashboardView.vue`（4 个 ECharts 可视化图表） |
| **阶段 7：原理与重构** | `ch14` 自动配置/Starter<br>`ch15` 多模块/SQL 优化 | `mystudy-storage-spring-boot-starter/`（`AutoConfiguration.imports` + `@ConditionalOnMissingBean` + `@ConfigurationProperties`）<br>`mystudy-parent` 四模块清晰拆分 + 复合索引 `idx_note_title_date` |
| **阶段 8：部署上线** | `ch16` Linux/Nginx/Docker | `deploy/Dockerfile`、`deploy/nginx.conf`（`try_files` + `/api/` 末尾斜杠）<br>`deploy/docker-compose.yml` + `deploy/deploy-commands.sh`（自定义网络 `mystudy-net` 三容器编排） |
