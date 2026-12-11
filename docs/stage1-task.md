# 🚩 阶段 1 任务卡：搭建个人学习网站「笔记列表」原型（HTML5 + CSS3 + Vue3 + Axios）

> **对应学习网站章节**：`tlias-academy` 第 **01 章**（HTML5 + CSS3 + Flex）& 第 **02 章**（JS + Vue3 + Axios）
> **对应飞书讲义**：讲义 01、讲义 02
> **推荐先看**：先读 `tlias-academy` 第 01、02 章顶部的「🏠 0. 零基础白话秒懂」，理解 `border-box`、Flex“橡皮筋沙发”、`ref`“智能快递盒”和 `async/await`“取餐蜂鸣器”，再动手写代码！

---

## 任务 1.1：静态「我的学习笔记」管理页（HTML5 表单 + CSS 盒模型 + Flex）

打开练习文件：`prototype/stage1-html-css.html`，按文件中的 `TODO 1` ~ `TODO 5` 独立补全：

1. **CSS 全局重置（TODO 1）**：给 `*` 加上 `box-sizing: border-box; margin: 0; padding: 0;`，确保内边距与边框不撑破布局。
2. **Flex 顶部导航栏（TODO 2）**：给 `.study-header` 开启 `display: flex`，实现左侧显示 `MyStudyHub · 我的个人学习空间`，右侧显示当前站长与「退出登录」按钮，且垂直居中。
3. **语义化搜索表单（TODO 3）**：在 `<form>` 中补充笔记标题（`name="title"`）、难度下拉框（`name="difficulty"`，选项：全部 `""` / 入门 `"1"` / 进阶 `"2"` / 核心 `"3"` / 面试高频 `"4"`）、学习日期起止（`name="begin"` / `name="end"`），并思考为什么搜索表单用 `method="get"` 而不是 `post`。
4. **Flex 搜索栏排版（TODO 4）**：给 `.search-bar` 开启 `display: flex; flex-wrap: wrap; gap: 12px; align-items: center;`，让筛选区横向整齐排布。
5. **静态学习笔记表格（TODO 5）**：补全至少 2 行你自己的学习笔记示例数据（序号、笔记标题、难度、掌握状态、所属学科、学习日期、操作按钮）。

**自检方法**：直接双击 `stage1-html-css.html` 用浏览器打开，填写筛选条件点“查询”，观察浏览器地址栏 URL 末尾是否准确拼出了 `?title=...&difficulty=...&begin=...&end=...`！

---

## 任务 1.2：升级为 Vue3 数据驱动 + Axios 异步加载笔记数据

打开练习文件：`prototype/stage1-vue3-axios.html`，数据已准备好在 `prototype/mock/notes.json`（数据结构与后面 SpringBoot 返回的 `Result` 完全一致！），按 `TODO 1` ~ `TODO 6` 补全：

1. **响应式状态声明（TODO 1）**：确认使用 `ref()` 定义了 `showFilter`、`searchForm`、`allNotes`、`noteList`。
2. **Axios 异步加载（TODO 2）**：在 `loadNotes()` 中用 `await axios.get('./mock/notes.json')` 拉取笔记数据，把 `res.data.data` 赋值给 `allNotes.value` 和 `noteList.value`。
3. **条件筛选与清空（TODO 3）**：在 `search()` 中按标题关键词（包含匹配）+ 难度等级（精确匹配）过滤 `allNotes.value`；在 `reset()` 中清空条件并恢复全部笔记。
4. **`v-show` 折叠搜索栏（TODO 4）**：给「收起 / 展开筛选」按钮绑定 `@click="showFilter = !showFilter"`，并用 `v-show="showFilter"` 控制搜索栏显隐（思考：为什么这里用 `v-show` 而不是 `v-if`？）。
5. **`v-model` 双向绑定（TODO 5）**：把输入框和下拉框用 `v-model` 绑定到 `searchForm.title` 和 `searchForm.difficulty`，给查询/清空按钮绑上 `@click`。
6. **`v-for` 渲染笔记列表 + `v-if` 空态提示（TODO 6）**：
   - 用 `v-for="(note, index) in noteList" :key="note.id"` 循环渲染每一行；
   - 把 `difficulty`（1~4）映射显示为中文标签（入门 / 进阶 / 核心 / 面试高频）；
   - 注意 Mock 中 6 号笔记的 `subjectName` 是 `null`（未分类灵感草稿，给第 3 阶段 `LEFT JOIN` 埋下伏笔！），当它为空时优雅显示「未分类草稿」；
   - 当 `noteList.length === 0` 时，用 `v-if` 显示一行「暂无匹配的学习笔记」。

> **预览方式（避开 `file://` 下 Axios 跨域拦截）**：
> 在终端运行零依赖预览脚本：
> `node d:\antigravity_project\my-study-hub\prototype\preview.mjs`
> 然后浏览器打开 `http://127.0.0.1:4177/stage1-vue3-axios.html` 即可看到动态渲染效果！

---

## ✅ 阶段 1 过关验收

写完后在对话框直接告诉我：**「阶段 1 写完了，帮我 Code Review」**，我会：
1. 逐行检查你的两个页面代码，指出潜在问题与可优化之处；
2. 抽查 3 道白话快问快答，确认概念真正入脑；
3. 验收通过后，立刻解锁 **阶段 2（Maven + JUnit5 + SpringBoot3 三层架构 + 406 排坑）**！
