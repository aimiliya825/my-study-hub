-- MyStudyHub 完整知识点数据库初始化脚本（100% 同步 tlias-academy 全部 8 阶段 / 16 章 / 飞书讲义 / 10 大报错急救）

INSERT IGNORE INTO user_account (id, username, password, nickname, avatar, motto) VALUES (1, 'admin', '123456', '全栈探索者', '', '把复杂技术讲成人话，边学边用亲手打造的个人全栈知识库');

INSERT IGNORE INTO subject (id, name, description) VALUES (1, '阶段一 · 前端入门', 'Web 前端基础与 AI 网页提效（Day01 - Day03）：掌握 HTML5 表单、CSS3 盒模型与 Flex 布局、JS 现代语法、Vue3 数据驱动视图与 Axios 异步请求，配合 AI 快速生成管理端页面。');
INSERT IGNORE INTO subject (id, name, description) VALUES (2, '阶段二 · 后端基石', 'Maven、测试、HTTP 与 SpringBoot3 解耦（Day03 - Day04）：掌握 Maven 依赖与生命周期、JUnit5 单元测试、HTTP 报文状态码、SpringBoot3 六种参数接收及三层架构 IoC/DI 控制反转。');
INSERT IGNORE INTO subject (id, name, description) VALUES (3, '阶段三 · 数据持久层', 'MySQL 多表设计与 MyBatis 核心进阶（Day05 - Day08）：完成 Tlias 7 张核心表关系建模（逻辑外键），吃透多表联查、MyBatis #{} 防注入预编译、主键回填与四大动态 SQL 标签。');
INSERT IGNORE INTO subject (id, name, description) VALUES (4, '阶段四 · 核心业务实战', 'Tlias 教学管理系统后端全模块开发（Day07, Day09 - Day14）：完整打通部门、员工（PageHelper分页/一对多经历/事务传播/阿里云OSS/先删后增修改）、班级、学员、全局异常与 ECharts 统计报表。');
INSERT IGNORE INTO subject (id, name, description) VALUES (5, '阶段五 · 安全与切面', '登录认证、安全拦截与 Spring AOP 日志（Day15 - Day16）：对比 Cookie/Session/JWT，用 Filter/Interceptor 实现登录拦截，结合 ThreadLocal 传递用户上下文，用 AOP @Around 无侵入记录审计日志。');
INSERT IGNORE INTO subject (id, name, description) VALUES (6, '阶段六 · 前端工程化', 'Vue3 + Element Plus 前端工程化全套联调（Day16 - Day19）：基于 Vite 搭建前端基建三件套（代理、Axios 双拦截器、嵌套路由守卫），攻克 watch 日期拆分、插槽、带 Token 上传与动态经历表单。');
INSERT IGNORE INTO subject (id, name, description) VALUES (7, '阶段七 · 架构与优化', 'SpringBoot3 原理、多模块重构与性能优化（进阶原理与优化篇）：剖析 @EnableAutoConfiguration 与条件装配底层机制，手写自定义 OSS Starter，完成 Maven 父子分模块重构及 SQL/Redis/异步优化。');
INSERT IGNORE INTO subject (id, name, description) VALUES (8, '阶段八 · 部署上线', 'Linux 运维、Nginx 反向代理与 Docker 部署（容器运维收官篇）：掌握 Linux 查日志查端口核心命令、Nginx 托管前端 dist 与 /api/ 转发细节，编写 Dockerfile 与自定义网络一键编排上线。');

INSERT IGNORE INTO study_note (id, note_code, title, difficulty, status, study_minutes, cover_image, study_date, subject_id, summary, content) VALUES (1, 'CH-01', '第 01 章：Web 前端基础：HTML5 表单、CSS 盒模型与 Flex 布局', 1, 3, 105, '', '2026-12-01', 1, 'P01 - P18 · Day01 | 从 B/S 架构原理出发，掌握网页结构与表现层核心语法，重点攻克表单提交协议规范与后台管理系统必用的 Flex 弹性布局，并学会用 AI 生成高质量页面初稿。', '# 第 01 章：Web 前端基础：HTML5 表单、CSS 盒模型与 Flex 布局

> 📺 **课程进度**：P01 - P18 · Day01  
> 📖 **配套资料**：飞书讲义：Web开发介绍 + 01-前端Web开发(HTML+CSS) + VsCode安装文档

## 本章导读
从 B/S 架构原理出发，掌握网页结构与表现层核心语法，重点攻克表单提交协议规范与后台管理系统必用的 Flex 弹性布局，并学会用 AI 生成高质量页面初稿。

## 🎯 核心学习目标
- 理解 B/S 架构优势与 HTML / CSS / JS 职责边界
- 牢记表单项必须声明 name 属性及 GET / POST 本质差异
- 吃透 box-sizing: border-box 与 Flex 主轴/交叉轴对齐
- 掌握向 AI 描述页面视觉结构的标准提示词写法

## 0. 零基础白话秒懂：🏠 盖房子与橡皮筋沙发：一分钟秒懂 HTML / CSS / Flex

> 📖 飞书讲义：Web开发介绍 + 01-前端Web开发(HTML+CSS) + VsCode安装文档

          > 🌟 融合 MDN Web Docs & 菜鸟教程通俗模型

        把做一个网页想象成**装修一套样板间**：

          - **HTML 是毛坯房钢筋水泥**：决定哪里是客厅（`<div>`）、哪里挂画（`<img>`）、哪里放登记表（`<form>`）。

          - **CSS 是精装修软装**：刷什么颜色的墙、字写多大。其中 `box-sizing: border-box` 就像**“定制衣柜按外框量尺寸”**，不管柜门木板（border/padding）多厚，绝不会把卧室撑破！

          - **Flex 弹性布局是“魔术橡皮筋沙发”**：以前排版元素容易乱飞；父盒子加上 `display: flex` 后，里面的子元素就像坐在一排有弹性的沙发上——`justify-content: space-between` 让Logo坐最左、退出按钮坐最右，`align-items: center` 让所有人自动垂直坐齐！

> 💡 **配套飞书讲义与权威名站核心锦囊**
> 【飞书《Web开发介绍》补充】前后端分离开发标准协作流：产品经理画原型/需求文档 → 后端定《接口文档》 → 前后端对照同一份接口文档并行开发 → Apifox 自测 → 前后端联调上线。

## 1. B/S 架构与前端三剑客分工

企业级管理后台（如本课程贯穿始终的 **Tlias 教学管理系统**）均采用 **B/S（Browser / Server，浏览器/服务器）架构**：用户无需安装客户端，打开浏览器即可访问，服务端升级即全员生效。

              - **HTML（结构层）**：定义页面有哪些元素（标题、表格、搜索表单、头像图片）。

              - **CSS（表现层）**：控制颜色、字号、间距与页面分栏排版（盒子模型、Flex 布局）。

              - **JavaScript（行为层）**：响应用户点击、表单校验、发送异步请求动态局部刷新数据。

## 2. HTML5 表格与表单核心考点（前后端交互基础）

在管理后台中，**表单（`<form>`）负责采集用户输入发给后端，表格（`<table>`）负责展示后端返回的列表数据**。

| 对比维度 | GET 请求（默认） | POST 请求 |
| --- | --- | --- |
| 参数位置 | 拼接在 URL 末尾（`?name=张&gender=1`） | 封装在 HTTP 请求体（Request Body） 中 |
| 数据大小与安全 | 受浏览器 URL 长度限制，密码明文暴露在地址栏 | 大小无限制，参数不暴露在 URL，适合敏感数据与文件上传 |
| 典型业务场景 | 条件查询、分页列表、按 ID 查详情 | 用户登录、新增员工、上传文件 |

> ⚠️ **初学者第一高频踩坑：表单提交拿不到数据？**
> 原生表单项（input / select / textarea）如果漏写 name 属性，提交时浏览器根本不会采集该字段！单选框 radio 同一组必须共享同一个 name，并通过 value 指定实际提交给后端的值（如男 value="1"，女 value="2"）。

### 💻 Tlias 搜索表单 HTML
```html
<form action="/emps" method="get" class="search-bar">
  <label>姓名：<input type="text" name="name" placeholder="请输入员工姓名" /></label>
  <label>性别：
    <select name="gender">
      <option value="">全部</option>
      <option value="1">男</option>
      <option value="2">女</option>
    </select>
  </label>
  <label>入职日期：<input type="date" name="begin" /> 至 <input type="date" name="end" /></label>
  <button type="submit">查询</button>
</form>
```

## 3. CSS 选择器优先级、盒子模型与 Flex 弹性布局

CSS 选择器作用范围越精准，优先级越高：`行内 style` > `#id 选择器` > `.class 类选择器` > `元素选择器`。

              - **盒子模型（Box Model）**：由 `content`（内容）+ `padding`（内边距）+ `border`（边框）+ `margin`（外边距）组成。全局加上 `box-sizing: border-box;` 可让宽高直接包含内边距与边框，避免布局被撑破。

              - **Flex 弹性布局**：给父容器加 `display: flex;` 后，子元素默认沿主轴（水平）排列。配合 `justify-content: space-between;`（两端对齐）与 `align-items: center;`（垂直居中），3 行代码即可搞定后台顶部导航栏！

> 🤖 **AI 提效范式：一句话生成静态后台页面**
> Prompt 示例：“请使用语义化 HTML5 和 Flex 布局编写 Tlias 智能学习辅助系统的员工列表静态页：顶部深蓝导航栏（左标题右退出按钮），中间为条件搜索栏（姓名、性别下拉框、入职日期范围、查询/清空按钮），下方为带斑马纹与操作按钮的员工数据表格。”

### 💻 后台顶栏与侧栏 Flex 布局
```yaml
/* 1. 全局盒模型重置 */
* { box-sizing: border-box; margin: 0; padding: 0; }

/* 2. 顶部导航栏：左侧系统标题，右侧当前登录人与退出按钮 */
.tlias-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  height: 60px;
  padding: 0 24px;
  background-color: #1e293b;
  color: #ffffff;
}
```');
INSERT IGNORE INTO study_note (id, note_code, title, difficulty, status, study_minutes, cover_image, study_date, subject_id, summary, content) VALUES (2, 'CH-02', '第 02 章：JavaScript 现代语法、Vue3 响应式指令与 Axios 异步交互', 1, 3, 105, '', '2026-12-02', 1, 'P19 - P36 · Day02 - Day03 | 告别繁琐的原生 DOM 拼接，从 JS 核心对象与事件机制平滑过渡到 Vue3 MVVM 数据驱动视图模型，并用 Axios + async/await 打通异步服务端数据渲染。', '# 第 02 章：JavaScript 现代语法、Vue3 响应式指令与 Axios 异步交互

> 📺 **课程进度**：P19 - P36 · Day02 - Day03  
> 📖 **配套资料**：飞书讲义：02-前端Web开发(JS+Vue+Ajax)

## 本章导读
告别繁琐的原生 DOM 拼接，从 JS 核心对象与事件机制平滑过渡到 Vue3 MVVM 数据驱动视图模型，并用 Axios + async/await 打通异步服务端数据渲染。

## 🎯 核心学习目标
- 掌握 let/const、模板字符串、对象解构、箭头函数与 JSON 互转
- 理解 Vue3 MVVM 响应式思想，熟练运用 6 大核心指令
- 区分 v-if 与 v-show 的渲染机制及性能适用场景
- 熟练使用 Axios 配合 async / await 与 onMounted 加载远程接口数据

## 0. 零基础白话秒懂：📦 带广播的“智能快递盒”：为什么 JS 里要写 .value 而模板里不用？

> 📖 飞书讲义：02-前端Web开发(JS+Vue+Ajax)

          > 🌟 融合 Vue.js 官方文档 & 菜鸟教程通俗模型

        初学 Vue3 最容易懵的两个概念，用生活场景一秒破局：

          - **`ref("张三")` 是“带感应器的快递盒”**：普通 JS 变量改了值浏览器根本不知道；用 `ref` 把数据装进智能盒子里后，在 `<script setup>` 后台仓库里取放东西必须**先拆盒写 `name.value`**；而在 `<template>` 前台展厅里，Vue 店员会自动帮你拆开盒子展示，所以直接写 `{{ name }}` 即可！

          - **`v-model` 是“输入框与变量的结婚证”**：领证后双向绑定——你在网页输入框打字，JS 变量自动变；JS 代码清空变量，输入框文字自动消失！

          - **`Axios + async/await` 是“取餐蜂鸣器”**：浏览器派骑手去后端拿员工列表时页面绝不卡死，等数据回来了（`await`）再自动摆上餐桌。

> 💡 **配套飞书讲义与权威名站核心锦囊**
> 【飞书阶段问答要点】v-if 与 v-show 怎么选？v-if 不满足时直接把 DOM 拆掉（适合权限按钮等很少变动的场景）；v-show 只是拉上窗帘设 display:none（适合搜索折叠面板等频繁开关的场景）。

## 1. JavaScript 实战高频语法精粹

现代前端工程与 Vue3 开发中，以下 4 项 ES6+ 语法每天都在高频使用：

              - **变量声明**：用块级作用域的 `let` 声明变量，用 `const` 声明常量/函数引用，彻底弃用存在变量提升缺陷的 `var`。

              - **JSON 序列化与反序列化**：`JSON.stringify(obj)` 把 JS 对象转为 JSON 字符串发给后端或存入本地缓存；`JSON.parse(str)` 把 JSON 字符串还原为 JS 对象。

              - **箭头函数与解构赋值**：`const { code, data } = res.data;` 可直接从返回结果中提取指定属性，代码极度清爽。

              - **JS 模块化**：通过 `export` / `export default` 导出工具函数，在另一文件通过 `import` 按需导入，避免全局变量污染。

## 2. Vue3 核心指令速查与 MVVM 数据驱动原理

传统原生 JS 需要手动查 DOM、改 `innerHTML`；而 Vue3 采用 **MVVM（Model-View-ViewModel）** 模式：**开发者只管修改响应式数据（`ref`），DOM 更新由 Vue 自动完成**。

| Vue 指令 | 简写 | 核心用途 | Tlias 实战写法示例 |
| --- | --- | --- | --- |
| `v-bind` | `:属性` | 单向动态绑定标签属性 | `<img :src="emp.image">` |
| `v-model` | - | 表单双向数据绑定 | `<input v-model="searchForm.name">` |
| `v-for` | - | 数组循环渲染（必加唯一 `:key`） | `<tr v-for="e in empList" :key="e.id">` |
| `v-if / v-else` | - | 条件增删 DOM 元素（切换开销大） | `<span v-if="e.job == 1">班主任</span>` |
| `v-show` | - | 切换 CSS `display:none`（适合频繁显隐） | `<div v-show="loading">加载中...</div>` |
| `v-on` | `@事件` | 绑定点击、回车等交互事件 | `<button @click="search">查询</button>` |

## 3. Axios + async/await 异步请求标准模式

Ajax 允许在不刷新整个网页的情况下异步向服务器请求数据。实际开发中统一使用基于 Promise 封装的 **Axios**，配合 `async / await` 将异步回调写成直观的同步顺序代码：

### 💻 Vue3 + Axios 异步查询实战
```html
<script type="module">
  import { createApp, ref, onMounted } from ''https://unpkg.com/vue@3/dist/vue.esm-browser.js''

  createApp({
    setup() {
      const searchForm = ref({ name: '''', gender: '''' })
      const empList = ref([])

      // 异步查询函数：await 等待服务端响应返回后再往下执行
      const search = async () => {
        const res = await axios.get(''https://web-server.itheima.net/emps/list'', {
          params: searchForm.value
        })
        empList.value = res.data.data
      }

      // 生命周期钩子：DOM 挂载完成后自动加载首屏数据
      onMounted(() => {
        search()
      })

      return { searchForm, empList, search }
    }
  }).mount(''#app'')
</script>
```');
INSERT IGNORE INTO study_note (id, note_code, title, difficulty, status, study_minutes, cover_image, study_date, subject_id, summary, content) VALUES (3, 'CH-03', '第 03 章：后端工程化基石：Maven 依赖管理与 JUnit5 自动化单元测试', 2, 2, 90, '', '2026-12-03', 2, 'P37 - P50 · Day03 | 彻底搞懂 Java 企业项目的标准工程结构、POM 依赖传递与排除、三大构建生命周期，掌握 JUnit5 断言与参数化测试，并用 AI 插件秒级生成高覆盖率单元测试。', '# 第 03 章：后端工程化基石：Maven 依赖管理与 JUnit5 自动化单元测试

> 📺 **课程进度**：P37 - P50 · Day03  
> 📖 **配套资料**：飞书讲义：03-Web后端基础(Maven基础)（含 IDEA 集成与单元测试）

## 本章导读
彻底搞懂 Java 企业项目的标准工程结构、POM 依赖传递与排除、三大构建生命周期，掌握 JUnit5 断言与参数化测试，并用 AI 插件秒级生成高覆盖率单元测试。

## 🎯 核心学习目标
- 熟悉 Maven 标准目录结构与 GAV 坐标体系、仓库查找顺序
- 掌握依赖范围 <scope> 与依赖冲突排解 <exclusions>
- 摒弃 main 方法测试，熟练使用 JUnit5 生命周期注解与 Assertions 断言
- 学会结合 IDEA Coverage 覆盖率面板与 AI 补齐异常边界测试

## 0. 零基础白话秒懂：🛒 装修采购总管家与自动验货卡尺：Maven 与 JUnit5

> 📖 飞书讲义：03-Web后端基础(Maven基础)（含 IDEA 集成与单元测试）

          > 🌟 融合 廖雪峰Java教程 & Maven官方指南

          - **Maven 是“全自动采购管家”**：以前做项目要满网找几十个 `.jar` 包拷进工程，版本一不对就打架。现在你只需在 `pom.xml` 采购单上写好品牌型号（GAV 三坐标），Maven 自动按**“自家储藏室（本地仓库）→ 公司内网仓库（私服）→ 阿里云大超市（镜像中央仓库）”**顺序把包搬回来！

          - **JUnit5 `Assertions` 是“质检员的游标卡尺”**：新手爱写 `main` 方法用肉眼看控制台对不对，代码改乱了也没发现。用 `Assertions.assertEquals(期望值, 实际值)` 就像定好卡尺标准，每次打包前 Maven 自动把所有方法测一遍，绿条全亮才准出厂！

> 💡 **配套飞书讲义与权威名站核心锦囊**
> 【飞书讲义03提醒】当你想跳过测试快速打包（例如线上数据库连不上导致测试报错）时，可在 IDEA Maven 面板点亮闪电图标 Toggle Skip Tests，或执行 mvn package -DskipTests。

## 1. Maven 核心机制：坐标、仓库与三大生命周期

**Maven** 是 Java 世界的项目构建与依赖管理标准工具。找 jar 包时严格遵循：**本地仓库 → 私服仓库（公司内部 Nexus）→ 中央仓库（阿里云镜像加速）**。

              - **标准目录**：`src/main/java`（业务代码）、`src/main/resources`（配置文件）、`src/test/java`（测试代码）。

              - **依赖范围 `<scope>`**：`compile`（默认全有效）、`test`（仅测试有效，如 JUnit）、`runtime`（仅运行期反射加载，如 MySQL 驱动）、`provided`（编译测试有效，打包忽略，如 Lombok）。

              - **Default 核心生命周期顺序**：`compile`（编译）→ `test`（执行全部单测，单测不过默认拒绝打包！）→ `package`（打 jar/war 包到 target）→ `install`（安装到本地仓库）。

## 2. JUnit5 单元测试规范与 Assertions 断言验证

不要在业务类里写 `psvm (main)` 测试！JUnit5 支持方法级独立运行、批量回归测试并自动生成绿条/红条测试报告。

> 🤖 **AI 辅助生成 100% 分支覆盖率单测（通义灵码 / MarsCode）**
> 在 IDEA 中右键选中业务方法 → 通义灵码 → “生成单元测试”，或追加提示词：“请基于 JUnit5 为当前方法生成单元测试，需覆盖 null、空串、长度不足、正常奇偶性别等全部分支，并使用 Assertions 断言验证。”

### 💻 UserServiceTest.java (JUnit5)
```java
@DisplayName("用户信息业务单元测试")
public class UserServiceTest {

    private UserService userService;

    @BeforeEach
    void setUp() {
        userService = new UserService(); // 每个 @Test 执行前初始化干净实例
    }

    @Test
    @DisplayName("测试合法身份证解析年龄与性别")
    public void testGetGenderNormal() {
        String gender = userService.getGender("11010120000512101X");
        Assertions.assertEquals("男", gender, "奇数顺序码应解析为男性");
    }

    @ParameterizedTest
    @DisplayName("参数化边界测试：非法身份证应抛出 IllegalArgumentException")
    @ValueSource(strings = {"", "12345", "110101200005121011999"})
    public void testGetGenderInvalid(String idCard) {
        Assertions.assertThrows(IllegalArgumentException.class, () -> {
            userService.getGender(idCard);
        });
    }
}
```');
INSERT IGNORE INTO study_note (id, note_code, title, difficulty, status, study_minutes, cover_image, study_date, subject_id, summary, content) VALUES (4, 'CH-04', '第 04 章：HTTP 协议全解、SpringBoot3 请求响应与三层架构 IoC/DI 解耦', 2, 2, 105, '', '2026-12-04', 2, 'P51 - P68 · Day04 | 透彻理解浏览器与 Tomcat 内嵌服务器的 HTTP 通信报文，掌握 SpringBoot3 接收 6 类前端参数的注解范式、统一响应 Result 封装，以及 Spring 核心灵魂 IoC 控制反转与 DI 依赖注入。', '# 第 04 章：HTTP 协议全解、SpringBoot3 请求响应与三层架构 IoC/DI 解耦

> 📺 **课程进度**：P51 - P68 · Day04  
> 📖 **配套资料**：飞书讲义：04-Web后端基础(基础知识) + 07子页《406问题解决方案》

## 本章导读
透彻理解浏览器与 Tomcat 内嵌服务器的 HTTP 通信报文，掌握 SpringBoot3 接收 6 类前端参数的注解范式、统一响应 Result 封装，以及 Spring 核心灵魂 IoC 控制反转与 DI 依赖注入。

## 🎯 核心学习目标
- 读懂 HTTP 请求行/头/体与 200/400/401/404/405/500 状态码排查方向
- 熟练区分 @RequestParam、@RequestBody、@PathVariable、@DateTimeFormat
- 掌握 Controller → Service → Dao 单一职责三层架构拆分
- 讲清 IoC 与 DI 解耦本质及同类型多 Bean 冲突的 3 种解决方案

## 0. 零基础白话秒懂：🍽 网红餐厅点餐模型：一次看懂 HTTP + 三层架构 + IoC 解耦

> 📖 飞书讲义：04-Web后端基础(基础知识) + 07子页《406问题解决方案》

          > 🌟 融合 小林coding《图解网络》 & JavaGuide Spring精讲

        把整个 SpringBoot 后端想象成一家分工明确的高级餐厅：

          - **HTTP 状态码是“服务员回话暗号”**：`200` 菜齐了；`400` 你点菜单填串行了（参数格式错）；`401` 没带会员卡请先去办卡（未登录）；`404` 本店没这道菜（路径写错）；`405` 外卖窗口不接堂食单（GET/POST 用反）；`500` 后厨锅炸了（快看 IDEA 报错堆栈！）。

          - **三层架构各司其职**：`Controller` 是**迎宾收银员**（只接单核对参数、把做好的菜装进统一餐盒 `Result`）；`Service` 是**行政总厨**（决定先切菜还是先煲汤）；`Mapper` 是**冷库管理员**（只管去数据库拿食材）。

          - **IoC 与 DI 是“总部包办分配”**：以前 Controller 里写 `new EmpServiceImpl()` 就像收银员自己雇死了一个厨师，厨师请假店就垮了（强耦合）。现在所有厨师登记进 **Spring 容器（IoC）**，收银员贴个 `@Autowired` 牌子，开业时总部自动把合适的厨师派过来（依赖注入 DI）！

> 💡 **配套飞书讲义与权威名站核心锦囊**
> 🚨【飞书讲义专属排坑：406 Not Acceptable 问题解决方案】如果后端业务明明执行成功，浏览器却收到 406 报错，99% 是因为统一响应类 Result（或实体类）漏写了 Getter 方法，或 IDEA 没开启 Lombok 注解处理器（Settings -> Build -> Compiler -> Annotation Processors 勾选 Enable annotation processing），导致 Jackson 无法把对象转成 JSON！

## 1. HTTP 协议与线上排错状态码黄金指南

HTTP 是基于 TCP 的无状态请求-响应协议。SpringBoot Web 起步依赖（`spring-boot-starter-web`）内部自带了内嵌 **Tomcat** 服务器（默认监听 `8080` 端口）和核心前端控制器 `DispatcherServlet`，将底层流解析自动封装成了 `HttpServletRequest` 与 `HttpServletResponse`。

| 状态码 | 含义 | 前后端联调看到它时第一排查动作 |
| --- | --- | --- |
| `200 OK` | 请求成功 | 继续看响应 JSON 里的业务码 `code` 是 1 还是 0 |
| `400 Bad Request` | 客户端参数异常 | 核对前端传参格式（如日期格式不匹配、JSON 字段类型错、必传参数缺失） |
| `401 Unauthorized` | 未认证 / 登录失效 | 检查请求头是否携带了 `token`，或 JWT 是否过期被拦截器拦下 |
| `404 Not Found` | 资源路径不存在 | 核对 URL 拼写、Vite 代理前缀重写、Controller 类是否漏加 `@RestController` |
| `405 Method Not Allowed` | 请求动词不匹配 | 比如后端写了 `@PostMapping`，前端却发了 `GET` 请求 |
| `500 Server Error` | 服务端代码未捕获异常 | 别猜前端了，立刻切回 IDEA 控制台看 Java 报错堆栈！ |

> 🚨 **SpringBoot 3 重大升级提醒：jakarta.* 替代 javax.***
> 本套 2024 新版课程基于 JDK 17 + SpringBoot 3.x！所有 Servlet 相关接口包名已由 javax.servlet.* 升级为 jakarta.servlet.*（如 jakarta.servlet.http.HttpServletRequest）。切勿抄老教材的 javax 包名！

## 2. SpringBoot3 接收前端参数全场景速查与统一 Result

记住核心口诀：**URL 查询串多参数直接用 DTO 对象接；`?ids=1,2,3` 集合接必须加 `@RequestParam`；请求体 JSON 必须加 `@RequestBody`；URL 路径变量 `/{id}` 必须加 `@PathVariable`**。

### 💻 6种参数接收姿势.java
```java
@RestController
@RequestMapping("/emps")
public class EmpDemoController {

    // 1. 实体对象自动封装 URL 查询串：/emps?name=张&gender=1&page=1&pageSize=10
    @GetMapping
    public Result page(EmpQueryParam param) { ... }

    // 2. 集合接收同名/逗号分隔参数：DELETE /emps?ids=1,2,3 （不加 @RequestParam 会报错！）
    @DeleteMapping
    public Result delete(@RequestParam List<Integer> ids) { ... }

    // 3. 路径参数（RESTful）：GET /emps/15
    @GetMapping("/{id}")
    public Result getById(@PathVariable Integer id) { ... }

    // 4. JSON 请求体参数：POST /emps
    @PostMapping
    public Result save(@RequestBody Emp emp) { ... }
}
```

### 💻 Result.java (统一响应)
```java
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Result {
    private Integer code; // 1 成功，0 失败
    private String msg;   // 提示消息
    private Object data;  // 业务载荷

    public static Result success() { return new Result(1, "success", null); }
    public static Result success(Object data) { return new Result(1, "success", data); }
    public static Result error(String msg) { return new Result(0, msg, null); }
}
```

## 3. 三层架构职责拆分与 IoC / DI 分层解耦

- **Controller（控制层，`@RestController`）**：接参数 → 调 Service → 包 `Result` 返回。

              - **Service（业务逻辑层，`@Service`）**：实现核心业务规则、数据组装与事务控制。

              - **Dao / Mapper（数据访问层，`@Repository` / `@Mapper`）**：专注与数据库打交道。

            **IoC（控制反转）**：删掉代码里的 `new XxxServiceImpl()`，把对象创建权移交给 Spring 容器管理（受管对象称为 **Bean**）。**DI（依赖注入）**：通过 `@Autowired` 由容器在运行时按类型自动装配所需的 Bean。

            **当容器中存在多个同类型 Bean 时解决冲突的 3 种方案**：① 在主实现类贴 `@Primary`；② `@Autowired` 搭配 `@Qualifier("beanName")`；③ 改用按名称注入的 `@Resource(name = "beanName")`。');
INSERT IGNORE INTO study_note (id, note_code, title, difficulty, status, study_minutes, cover_image, study_date, subject_id, summary, content) VALUES (5, 'CH-05', '第 05 章：Tlias 数据库需求建模（7 张核心表）与 SQL 多表联查精讲', 3, 2, 90, '', '2026-12-05', 3, 'P69 - P86 · Day05 & Day08 | 从原型图推导数据库表关系（一对多、一对一、多对多），吃透企业级“逻辑外键”设计铁律，掌握 DQL 底层执行顺序与 Tlias 必考的内连接 / 左外连接、子查询与 CASE WHEN 统计。', '# 第 05 章：Tlias 数据库需求建模（7 张核心表）与 SQL 多表联查精讲

> 📺 **课程进度**：P69 - P86 · Day05 & Day08  
> 📖 **配套资料**：飞书讲义：05-Web后端基础(数据库) + MySQL/DataGrip安装文档

## 本章导读
从原型图推导数据库表关系（一对多、一对一、多对多），吃透企业级“逻辑外键”设计铁律，掌握 DQL 底层执行顺序与 Tlias 必考的内连接 / 左外连接、子查询与 CASE WHEN 统计。

## 🎯 核心学习目标
- 掌握一对多（在“多”的一方加外键字段）与多对多（建立中间表）建模
- 理解为什么互联网企业严禁使用物理 FOREIGN KEY 而采用逻辑外键
- 背熟 DQL 执行顺序与 WHERE / HAVING 本质区别
- 彻底搞懂为什么员工列表查询必须用 LEFT JOIN 而不能用 INNER JOIN

## 0. 零基础白话秒懂：📋 全班点名册法则：为什么员工列表用错 INNER JOIN 会“丢人”？

> 📖 飞书讲义：05-Web后端基础(数据库) + MySQL/DataGrip安装文档

          > 🌟 融合 小林coding《图解MySQL》通俗模型

          - **`LEFT JOIN` 是“全班花名册点名”**：左表 `emp` 是全公司员工名单，右表 `dept` 是部门表。用 `emp LEFT JOIN dept` 的铁律是**“左边花名册上的人一个都不准少”**——就算新来的院长还没分配部门（`dept_id` 是 `NULL`），也必须把他印在表格里，部门那栏空着就行。如果误写成 `INNER JOIN`（只取两表都有的交集），院长就会在页面上人间蒸发！

          - **为什么不用物理外键？** 数据库物理外键就像把两辆车用铁链焊死，改一辆车另一辆车也要跟着锁住检查；去掉铁链改用**逻辑外键**，由总厨 `Service` 在代码里先查后改，跑得又快又灵活。

> 💡 **配套飞书讲义与权威名站核心锦囊**
> 【飞书讲义05设计规范】每张业务表都建议标配三个基础字段：无符号自增主键 id (int unsigned)、记录创建时间 create_time、最后修改时间 update_time。

## 1. Tlias 教学管理系统表关系设计与逻辑外键规范

整个 Tlias 系统围绕 **7 张核心表** 构建（可在顶部「⚡ 互动演练场 → 数据库图谱」中点击查看全部完整建表 DDL）：

              - **`dept`（部门表） ↔ `emp`（员工表）**：一对多，在多方 `emp` 表维护 `dept_id`。

              - **`emp`（员工表） ↔ `emp_expr`（员工工作经历表）**：一对多，1 名员工拥有多段过往工作经历，在 `emp_expr` 维护 `emp_id`。

              - **`clazz`（班级表） ↔ `student`（学员表）**：一对多，在 `student` 维护 `clazz_id`；同时班级班主任 `master_id` 关联 `emp.id`。

              - **`emp_log` 与 `operate_log`**：分别用于演示独立事务传播与 AOP 全系统增删改操作审计。

> 💡 **企业架构铁律：为什么不用物理外键（FOREIGN KEY）？**
> 物理外键在每次增删改时都会触发数据库层面的级联检查与行锁竞争，高并发下极易死锁，且未来做分库分表时无法跨物理库生效。因此现代项目一律不在建表语句写 FOREIGN KEY，而是通过“逻辑外键字段 + Service 层代码校验与事务”保证数据一致性！

## 2. DQL 执行顺序与多表联查生死坑点

SQL 实际底层执行顺序：`FROM` → `WHERE`（分组前过滤，不可出现聚合函数）→ `GROUP BY` → `HAVING`（分组后对聚合结果过滤）→ `SELECT` → `ORDER BY` → `LIMIT (页码-1)*每页条数, 每页条数`。

### 💻 为什么员工列表必须用 LEFT JOIN？
```sql
-- ❌ 错误写法（内连接 INNER JOIN）：只返回两表交集！
-- 如果新入职的校长或咨询师暂未分配部门（dept_id 为 NULL），整个人会在列表里凭空消失！
SELECT e.*, d.name AS dept_name FROM emp e INNER JOIN dept d ON e.dept_id = d.id;

-- ✅ 正确写法（左外连接 LEFT JOIN）：完整保留左表（emp）全部员工，无部门者 dept_name 显示为 NULL
SELECT e.*, d.name AS dept_name
FROM emp e
LEFT JOIN dept d ON e.dept_id = d.id
WHERE e.entry_date BETWEEN ''2020-01-01'' AND ''2026-12-31''
ORDER BY e.update_time DESC;
```');
INSERT IGNORE INTO study_note (id, note_code, title, difficulty, status, study_minutes, cover_image, study_date, subject_id, summary, content) VALUES (6, 'CH-06', '第 06 章：JDBC 连接池与 MyBatis 核心：防 SQL 注入、主键回填与动态 SQL', 3, 1, 105, '', '2026-12-06', 3, 'P87 - P102 · Day06 & Day09 | 理解 JDBC 底层规范与 HikariCP 连接池复用机制，彻底吃透 MyBatis 预编译 #{} 防注入原理、驼峰自动映射、@Options 自增主键返回，以及 XML 四大动态 SQL 标签。', '# 第 06 章：JDBC 连接池与 MyBatis 核心：防 SQL 注入、主键回填与动态 SQL

> 📺 **课程进度**：P87 - P102 · Day06 & Day09  
> 📖 **配套资料**：飞书讲义：06-Web后端基础(java操作数据库)

## 本章导读
理解 JDBC 底层规范与 HikariCP 连接池复用机制，彻底吃透 MyBatis 预编译 #{} 防注入原理、驼峰自动映射、@Options 自增主键返回，以及 XML 四大动态 SQL 标签。

## 🎯 核心学习目标
- 理解数据库连接池作用与 SpringBoot 默认池王 HikariCP 配置
- 能在面试中清晰对比 #{} 预编译占位符与 ${} 字符串拼接本质差异
- 掌握 map-underscore-to-camel-case 驼峰映射与 XML 同包同名三原则
- 熟练手写 <where>、<if>、<set>、<foreach> 四大动态 SQL 标签

## 0. 零基础白话秒懂：🔋 共享充电宝机柜与银行防伪填空单：连接池与 #{} 预编译

> 📖 飞书讲义：06-Web后端基础(java操作数据库)

          > 🌟 融合 JavaGuide & MyBatis 官方中文文档

          - **数据库连接池（HikariCP）是“共享充电宝机柜”**：每次查库都新建 TCP 连接就像每次手机没电都现造一块电池再扔掉，慢得要命。连接池开机先备好 10 个连接，线程借用 2 毫秒查完立刻归还，循环复用！

          - **`#{name}` 是“银行防伪填空单”**：SQL 结构提前焊死编译好（`WHERE username = ?`），黑客就算在格子里填 `'' OR ''1''=''1`，银行系统也只会去查有没有人名字叫这串怪字符，绝不会把它当成管理员指令执行！而 `${name}` 则是拿剪刀浆糊直接改合同原文，一捅就破。

> 💡 **配套飞书讲义与权威名站核心锦囊**
> 【飞书讲义06必背细节】在 IDEA 的 resources 下新建与 Mapper 同层级的目录时，必须用斜杠 "/" 写成 com/itheima/mapper！如果写成 com.itheima.mapper 会变成一个名字带点的单层文件夹，直接触发 Invalid bound statement (not found)！

## 1. HikariCP 连接池与 MyBatis 黄金三项配置

每次请求都重新建立和销毁 TCP 数据库连接极其昂贵。**连接池（SpringBoot 默认内置性能最强的 HikariCP）** 在启动时预先创建一批连接放入池中，用完归还复用，大幅提升吞吐量。

### 💻 application.yml 标准配置
```yaml
spring:
  datasource:
    driver-class-name: com.mysql.cj.jdbc.Driver
    url: jdbc:mysql://localhost:3306/tlias?serverTimezone=Asia/Shanghai
    username: root
    password: 1234

mybatis:
  configuration:
    map-underscore-to-camel-case: true # 自动将 dept_id 映射为 Java 驼峰属性 deptId！
    log-impl: org.apache.ibatis.logging.stdout.StdOutImpl # 控制台输出预编译 SQL 与参数
```

## 2. 必考核心：#{} 预编译防注入 vs ${} 字符串拼接

- **`#{username}`（99% 场景必选）**：MyBatis 会将其替换为 `?` 占位符，底层通过 JDBC `PreparedStatement` 进行**预编译**。哪怕黑客输入 `'' OR ''1''=''1`，也会被整体当作普通字符串字面量匹配，**彻底杜绝 SQL 注入**，且数据库可缓存执行计划！

              - **`${column}`（慎用）**：直接将参数值原样拼接到 SQL 语句中，存在严重 SQL 注入漏洞！仅在动态传入表名或受控排序列名时使用。

> 💡 **MyBatis XML 映射文件“三同铁律”**
> 1) XML 文件在 resources 下的目录层级必须与 Mapper 接口包名一致（使用斜杠 / 分隔，如 com/itheima/mapper/EmpMapper.xml）；2) <mapper namespace="..."> 必须是 Mapper 接口全限定类名；3) SQL 标签的 id 必须与接口方法名完全一致！

## 3. 动态 SQL 四大金刚标签模板（<where> / <if> / <set> / <foreach>）

当用户在搜索框只填了“性别”没填“姓名”时，静态 SQL 会拼出语法错误的 `WHERE AND gender = 1`。MyBatis 动态标签优雅解决了所有拼接痛点（可在「⚡ 互动演练场 → 动态 SQL 编译器」中亲手实时体验）：

### 💻 EmpMapper.xml 动态SQL全集
```xml
<!-- 1. <where> + <if>：自动剔除开头多余的 AND/OR；若所有条件都不成立则不生成 WHERE 关键字 -->
<select id="list" resultType="com.itheima.pojo.Emp">
  SELECT e.*, d.name deptName FROM emp e LEFT JOIN dept d ON e.dept_id = d.id
  <where>
    <if test="name != null and name != ''''">
      e.name LIKE CONCAT(''%'', #{name}, ''%'')
    </if>
    <if test="gender != null">
      AND e.gender = #{gender}
    </if>
    <if test="begin != null and end != null">
      AND e.entry_date BETWEEN #{begin} AND #{end}
    </if>
  </where>
  ORDER BY e.update_time DESC
</select>

<!-- 2. <set> + <if>：按需更新非空字段，并自动抹掉最后一个字段末尾多余的逗号 '','' -->
<update id="updateById">
  UPDATE emp
  <set>
    <if test="name != null and name != ''''">name = #{name},</if>
    <if test="phone != null and phone != ''''">phone = #{phone},</if>
    <if test="salary != null">salary = #{salary},</if>
    <if test="updateTime != null">update_time = #{updateTime}</if>
  </set>
  WHERE id = #{id}
</update>

<!-- 3. <foreach>：批量删除 WHERE id IN (1, 2, 3) -->
<delete id="deleteByIds">
  DELETE FROM emp WHERE id IN
  <foreach collection="ids" item="id" open="(" separator="," close=")">
    #{id}
  </foreach>
</delete>
```');
INSERT IGNORE INTO study_note (id, note_code, title, difficulty, status, study_minutes, cover_image, study_date, subject_id, summary, content) VALUES (7, 'CH-07', '第 07 章：Tlias 实战（一）：部门管理 RESTful 全流程与员工条件分页查询', 3, 1, 90, '', '2026-12-07', 4, 'P103 - P124 · Day07 & Day09 - Day10 | 正式进入 Tlias 教学管理系统业务开发！遵循 RESTful 契约独立打通部门 CRUD 与 Logback 日志体系，再用 DTO 封装 + PageHelper 拦截插件三行代码搞定多表动态分页查询。', '# 第 07 章：Tlias 实战（一）：部门管理 RESTful 全流程与员工条件分页查询

> 📺 **课程进度**：P103 - P124 · Day07 & Day09 - Day10  
> 📖 **配套资料**：飞书讲义：07-后端Web实战(部门管理) + 08-后端Web实战(员工管理-分页)

## 本章导读
正式进入 Tlias 教学管理系统业务开发！遵循 RESTful 契约独立打通部门 CRUD 与 Logback 日志体系，再用 DTO 封装 + PageHelper 拦截插件三行代码搞定多表动态分页查询。

## 🎯 核心学习目标
- 掌握 RESTful 接口设计风格与 @RequestMapping 路径抽取复用
- 学会使用 Lombok @Slf4j 记录分级日志替代 System.out.println
- 掌握自定义 PageResult<T> 分页响应结构与 EmpQueryParam 查询 DTO
- 理解 PageHelper 基于 ThreadLocal + MyBatis 拦截器的底层分页原理

## 0. 零基础白话秒懂：🏷 同一个办事窗口举不同牌子：RESTful 与 PageHelper 自动切页器

> 📖 飞书讲义：07-后端Web实战(部门管理) + 08-后端Web实战(员工管理-分页)

          > 🌟 融合 RESTful 架构指南 & PageHelper 原理解析

          - **RESTful 接口风格是“综合服务窗口”**：不用开 `/getDept`、`/delDept`、`/saveDept` 五个乱七八糟的窗口；统一只开一个 `/depts` 窗口，举 `GET` 牌子就是查、举 `POST` 就是增、举 `PUT` 就是改、举 `DELETE` 就是删，清爽标准！

          - **`PageHelper` 是“自动装盒切页机”**：你在查列表前喊一声 `PageHelper.startPage(1, 10)`，它就悄悄蹲在当前线程门口，等下一条 SQL 路过时自动帮你先数总人数（`COUNT`），再切出前 10 条（`LIMIT 0, 10`）！所以原 SQL 屁股后面千万别写分号 `;` 把它的刀卡断。

> 💡 **配套飞书讲义与权威名站核心锦囊**
> 【飞书讲义07对比总结】传统前后台混合开发（JSP/Thymeleaf）沟通成本高、职责纠缠、不便做手机 App；前后端分离后后端只吐 JSON，一套接口同时喂饱网页端、小程序与 App！

## 1. 部门管理模块：标准三层架构 + RESTful 模板

开发任何一个后端接口的标准四步法：**① 读接口文档（定请求方式、路径、入参、出参）→ ② 写 Controller 接参响应 → ③ 写 Service 补全业务字段（如 `createTime / updateTime`）→ ④ 写 Mapper SQL 并用 Apifox 测通**。

            同时，企业项目严禁使用阻塞控制台且无法分级的 `System.out.println`，一律在类上加 **`@Slf4j`**，使用 `log.info("新增部门: {}", dept);` 占位符打印日志。

### 💻 DeptController.java
```java
@Slf4j
@RequestMapping("/depts")
@RestController
public class DeptController {

    @Autowired
    private DeptService deptService;

    @GetMapping
    public Result list() {
        return Result.success(deptService.findAll());
    }

    @DeleteMapping
    public Result delete(Integer id) {
        log.info("根据ID删除部门: {}", id);
        deptService.deleteById(id);
        return Result.success();
    }

    @PostMapping
    public Result add(@RequestBody Dept dept) {
        log.info("新增部门: {}", dept);
        deptService.add(dept);
        return Result.success();
    }

    @GetMapping("/{id}")
    public Result getInfo(@PathVariable Integer id) {
        return Result.success(deptService.getById(id));
    }

    @PutMapping
    public Result update(@RequestBody Dept dept) {
        deptService.update(dept);
        return Result.success();
    }
}
```

## 2. 员工条件分页查询与 PageHelper 插件核心细节

前端员工表格需要返回两个核心数据：**总条数 `total`（供分页条计算总页数）** 和 **当前页数据列表 `rows`**，封装为 `PageResult<Emp>`。

              - **PageHelper 工作机制**：调用 `PageHelper.startPage(page, pageSize)` 时，插件将页码存入当前线程 `ThreadLocal`；当紧接着的**第一条 MyBatis 查询**执行时，拦截器自动先执行一条 `SELECT COUNT(0)`，再在原 SQL 末尾自动追加 `LIMIT ?, ?`！

> 🚨 **PageHelper 必看两大红线**
> 1) Mapper XML 里的查询 SQL 末尾绝对不能写分号 ";"！否则拼接 LIMIT 后变成 "... DESC; LIMIT 0, 10" 直接报 SQL 语法错误！2) startPage() 必须紧贴在需要分页的那行 mapper 查询正上方，中间不要穿插其他查询！

### 💻 EmpServiceImpl.page()
```java
@Override
public PageResult<Emp> page(EmpQueryParam param) {
    // 1. 开启分页（仅对紧随其后的第一条查询生效）
    PageHelper.startPage(param.getPage(), param.getPageSize());

    // 2. 执行多表左外连接动态条件查询（Emp 中额外声明 String deptName 接收部门名称）
    List<Emp> empList = empMapper.list(param);

    // 3. PageHelper 返回的实际是 Page<Emp>（ArrayList 的子类）
    Page<Emp> p = (Page<Emp>) empList;
    return new PageResult<>(p.getTotal(), p.getResult());
}
```

### 💻 EmpQueryParam.java (DTO)
```java
@Data
public class EmpQueryParam {
    private Integer page = 1;      // 默认第1页
    private Integer pageSize = 10; // 默认每页10条
    private String name;           // 姓名模糊匹配
    private Integer gender;        // 性别精确匹配
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate begin;       // 入职开始日期
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate end;         // 入职结束日期
}
```');
INSERT IGNORE INTO study_note (id, note_code, title, difficulty, status, study_minutes, cover_image, study_date, subject_id, summary, content) VALUES (8, 'CH-08', '第 08 章：Tlias 实战（二）：新增员工一对多事务控制与阿里云 OSS 文件上传', 3, 1, 105, '', '2026-12-08', 4, 'P125 - P142 · Day10 - Day11 | 攻克 Tlias 后端含金量最高的两大硬核技术：一对多关联保存中的自增主键回填、Spring 声明式事务 rollbackFor 与 REQUIRES_NEW 传播行为，以及阿里云 OSS 对象存储与配置属性解耦。', '# 第 08 章：Tlias 实战（二）：新增员工一对多事务控制与阿里云 OSS 文件上传

> 📺 **课程进度**：P125 - P142 · Day10 - Day11  
> 📖 **配套资料**：飞书讲义：08-员工新增与事务 + 09-文件上传(阿里云OSS)

## 本章导读
攻克 Tlias 后端含金量最高的两大硬核技术：一对多关联保存中的自增主键回填、Spring 声明式事务 rollbackFor 与 REQUIRES_NEW 传播行为，以及阿里云 OSS 对象存储与配置属性解耦。

## 🎯 核心学习目标
- 使用 @Options(useGeneratedKeys = true, keyProperty = "id") 获取刚插入的主键
- 讲透 @Transactional 为什么必须加 rollbackFor = Exception.class
- 掌握 Propagation.REQUIRES_NEW 实现“业务回滚但日志独立提交”
- 集成阿里云 OSS SDK 上传头像并用 @ConfigurationProperties 优雅解耦配置

## 0. 零基础白话秒懂：✈️ 飞机黑匣子与云端图床：REQUIRES_NEW 独立事务与阿里云 OSS

> 📖 飞书讲义：08-员工新增与事务 + 09-文件上传(阿里云OSS)

          > 🌟 融合 小林coding ACID 图解 & JavaGuide 事务失效宝典

          - **`@Transactional` 是“同生共死捆绑绳”**：新增员工既要往 `emp` 表写人，又要往 `emp_expr` 表写经历。捆在同一根绳子上后，经历写崩了，刚写进去的员工也会自动撤回（回滚）。**但切记加上 `rollbackFor = Exception.class`**，否则遇到受检异常绳子会脱钩！

          - **`Propagation.REQUIRES_NEW` 是“飞机黑匣子独立电源”**：需求要求无论新增员工成功还是报错回滚，都必须在 `emp_log` 留下记录。给写日志方法贴上 `REQUIRES_NEW`，就像给黑匣子接了独立电池——主飞机故障回滚了，黑匣子早已单独保存提交，绝不丢失！

          - **阿里云 OSS 是“专业云端相册”**：把头像传到阿里云拿到公网网址存进数据库，哪怕以后后端扩容成 10 台服务器或重装系统，所有头像依然秒开不丢。

> 💡 **配套飞书讲义与权威名站核心锦囊**
> 【JavaGuide 补充防坑】除了漏写 rollbackFor，还要警惕另外两大事务失效：1) 在 catch 块里把异常吞了没往外抛，Spring 代理以为没出错照常提交；2) 同一个类内部无事务方法用 this.save() 直接调事务方法，绕过了动态代理“经纪人”！

## 1. 新增员工（主表 + 工作经历子表）与主键回填

前端点击“保存员工”时提交的 JSON 同时包含员工基本信息和 `exprList` 工作经历数组。由于刚入库前 `emp.id` 为空，必须在 `empMapper.insert(emp)` 上加上 **`@Options(useGeneratedKeys = true, keyProperty = "id")`**，让 MyBatis 把数据库生成的自增 ID 回填进 `emp` 对象，再遍历赋给每段工作经历的 `empId` 批量入库！

## 2. Spring 事务管理：rollbackFor 大坑与 REQUIRES_NEW 传播行为

同时操作 `emp` 表和 `emp_expr` 表必须同成功、同失败（原子性），因此要在 `EmpServiceImpl.save()` 方法上开启 Spring 声明式事务 `@Transactional`。

| 事务传播属性值 | 含义 | Tlias 典型应用场景 |
| --- | --- | --- |
| `REQUIRED`（默认值） | 调用方有事务则加入同一事务；无则新建 | 绝大多数业务增删改方法（同生共死） |
| `REQUIRES_NEW`（重点） | 挂起外部事务，强制开启全新独立事务并独立提交 | `emp_log` 审计日志记录（主业务报错回滚，日志绝不回滚！） |

> 🚨 **面试十问九考：@Transactional 为什么有时不回滚？**
> Spring 的 @Transactional 默认只对 RuntimeException（运行时异常）和 Error 回滚！一旦方法抛出了受检异常（如 Exception、IOException、SQLException），默认竟然会正常提交！所以永远写成：@Transactional(rollbackFor = Exception.class)！

### 💻 EmpServiceImpl.save() 事务标准写法
```java
@Transactional(rollbackFor = Exception.class)
@Override
public void save(Emp emp) throws Exception {
    try {
        // 1. 保存员工主表（@Options 自动将自增主键回填至 emp.id）
        emp.setCreateTime(LocalDateTime.now());
        emp.setUpdateTime(LocalDateTime.now());
        empMapper.insert(emp);

        // 2. 批量保存工作经历子表
        List<EmpExpr> exprList = emp.getExprList();
        if (!CollectionUtils.isEmpty(exprList)) {
            exprList.forEach(expr -> expr.setEmpId(emp.getId()));
            empExprMapper.insertBatch(exprList);
        }
    } finally {
        // 3. 无论成败均写入 emp_log（insertLog 方法标注了 Propagation.REQUIRES_NEW）
        EmpLog empLog = new EmpLog(null, LocalDateTime.now(), "执行新增员工: " + emp.getUsername());
        empLogService.insertLog(empLog);
    }
}
```

## 3. 阿里云 OSS 文件上传与 @ConfigurationProperties 解耦

员工头像不能存在 Tomcat 本地临时目录（重启丢失、集群不共享）。标准流程：后端通过 `MultipartFile file` 接收文件 → 用 `UUID` + 年月目录重命名（如 `2026/12/a8f3...png`）→ 调阿里云 OSS 客户端上传 → 返回公网 URL 给前端存入 `emp.image`。

            当需要从 `application.yml` 读取一组同前缀配置时，使用 **`@ConfigurationProperties(prefix = "aliyun.oss")`** 替代满屏零散的 `@Value`，结构清晰且支持类型自动转换。

### 💻 AliyunOSSProperties.java
```java
@Data
@Component
@ConfigurationProperties(prefix = "aliyun.oss")
public class AliyunOSSProperties {
    private String endpoint;
    private String bucketName;
    private String region;
}
```

### 💻 UploadController.java
```java
@Slf4j
@RestController
public class UploadController {
    @Autowired
    private AliyunOSSOperator aliyunOSSOperator;

    @PostMapping("/upload")
    public Result upload(MultipartFile file) throws Exception {
        log.info("接收上传文件: {}", file.getOriginalFilename());
        String url = aliyunOSSOperator.upload(file.getBytes(), file.getOriginalFilename());
        return Result.success(url); // 返回 OSS 完整图片地址供前端立即回显
    }
}
```');
INSERT IGNORE INTO study_note (id, note_code, title, difficulty, status, study_minutes, cover_image, study_date, subject_id, summary, content) VALUES (9, 'CH-09', '第 09 章：Tlias 实战（三）：员工回显修改、班级学员模块、全局异常与统计报表', 3, 1, 105, '', '2026-12-09', 4, 'P143 - P162 · Day12 - Day14 | 打通 Tlias 全部剩余后端模块：掌握 <resultMap>+<collection> 一对多折叠回显、修改关联数据的“先删后增”黄金套路、删除保护业务异常、DuplicateKey 全局捕获及 ECharts 报表统计。', '# 第 09 章：Tlias 实战（三）：员工回显修改、班级学员模块、全局异常与统计报表

> 📺 **课程进度**：P143 - P162 · Day12 - Day14  
> 📖 **配套资料**：飞书讲义：10-员工修改/异常/报表 + 11-自主实战(班级与学员管理)

## 本章导读
打通 Tlias 全部剩余后端模块：掌握 <resultMap>+<collection> 一对多折叠回显、修改关联数据的“先删后增”黄金套路、删除保护业务异常、DuplicateKey 全局捕获及 ECharts 报表统计。

## 🎯 核心学习目标
- 掌握 MyBatis <resultMap> 与 <collection> 封装一对多嵌套集合回显
- 学会企业级处理一对多子表编辑的“先删旧、再插新”幂等套路
- 使用 @RestControllerAdvice 精准提取唯一键冲突信息友好提示前端
- 用 CASE WHEN 分组聚合 + Java Stream 组装 ECharts 图表 VO

## 0. 零基础白话秒懂：📚 整理书架最聪明的方法：为什么修改一对多子表要“先清空再重摆”？

> 📖 飞书讲义：10-员工修改/异常/报表 + 11-自主实战(班级与学员管理)

          > 🌟 融合 企业级 CRUD 设计模式精粹

          - **“先删后增”修改工作经历**：员工在前端弹窗里可能删了第 1 段经历、改了第 2 段公司名、又新加了第 3 段经历。如果写代码去跟数据库旧记录逐条比对，写 200 行还全是 Bug！聪明做法是在事务里：**先把这个人的旧经历全清掉，再把页面最终定稿的经历列表一次性摆上去**，10 行代码稳如泰山！

          - **`@RestControllerAdvice` 全局异常是“医院总分诊台”**：不用每个科室（Controller）自己处理突发状况；不管是手机号重名（`DuplicateKeyException`）还是班级下有学生不让删（`BusinessException`），统一抓过来翻译成体面的 `Result.error("原因")` 告诉前端。

> 💡 **配套飞书讲义与权威名站核心锦囊**
> 【飞书讲义11通关检验】课程专门把「班级管理」和「学员管理（含违纪扣分）」留作“自己参照接口文档独立完成”的试金石——只要你能不看视频写出这两个模块，后端 CRUD 就彻底出师了！

## 1. 员工回显（<collection>）与修改员工“先删后增”套路

点击“编辑员工”时，`GET /emps/{id}` 执行 `emp LEFT JOIN emp_expr` 会查出多行记录，此时普通 `resultType` 无法自动合并成 1 个 `Emp` 对象。必须使用 **`<resultMap>` + `<collection property="exprList" ofType="EmpExpr">`** 自动折叠子表集合！

            当用户改完点击保存（`PUT /emps`）时，工作经历可能既有修改、又有删除、还有新增。**最优雅稳健的做法是在同一个事务内：① 更新员工主表 → ② 根据 empId 删除该员工名下全部旧工作经历 → ③ 重新批量插入前端传来的最新工作经历列表！**

### 💻 一对多回显 ResultMap.xml
```xml
<resultMap id="empResultMap" type="com.itheima.pojo.Emp">
  <id column="id" property="id"/>
  <result column="username" property="username"/>
  <result column="name" property="name"/>
  <!-- 一对多集合折叠映射 -->
  <collection property="exprList" ofType="com.itheima.pojo.EmpExpr">
    <id column="ee_id" property="id"/>
    <result column="ee_empid" property="empId"/>
    <result column="ee_begin" property="begin"/>
    <result column="ee_end" property="end"/>
    <result column="ee_company" property="company"/>
    <result column="ee_job" property="job"/>
  </collection>
</resultMap>
```

### 💻 EmpServiceImpl.update() 先删后增
```java
@Transactional(rollbackFor = Exception.class)
@Override
public void update(Emp emp) {
    // 1. 根据 ID 修改员工主表信息
    emp.setUpdateTime(LocalDateTime.now());
    empMapper.updateById(emp);

    // 2. 先删除该员工原有的所有工作经历
    empExprMapper.deleteByEmpIds(Collections.singletonList(emp.getId()));

    // 3. 再批量插入页面最新提交的工作经历
    List<EmpExpr> exprList = emp.getExprList();
    if (!CollectionUtils.isEmpty(exprList)) {
        exprList.forEach(expr -> expr.setEmpId(emp.getId()));
        empExprMapper.insertBatch(exprList);
    }
}
```

## 2. 班级管理、学员违纪扣分与关联删除保护

- **删除保护校验**：由于采用逻辑外键，删除部门或班级前必须先执行 `COUNT(*)` 查询：若部门下仍有员工、或班级下仍有学员，主动抛出自定义异常 `BusinessException("该班级下存在学员，禁止直接删除！")`。

              - **班级状态动态计算**：根据当前日期 `LocalDate.now()` 与开课/结课时间对比，动态填充 `status`（未开班 / 在读中 / 已结课）。

              - **学员违纪扣分**：`PUT /students/violation/{id}/{score}` 直接在 SQL 层原子累加：`violation_count = violation_count + 1, violation_score = violation_score + #{score}`。

## 3. 全局异常处理器与 ECharts 统计报表（CASE WHEN）

使用 `@RestControllerAdvice`（等价于 `@ControllerAdvice + @ResponseBody`）集中捕获全项目异常，既能拦截自定义业务异常原样返回提示，又能解析 MySQL `DuplicateKeyException` 精准告知用户哪个手机号/用户名重复了。

### 💻 GlobalExceptionHandler.java
```java
@Slf4j
@RestControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler
    public Result handleBusinessException(BusinessException e) {
        return Result.error(e.getMessage());
    }

    @ExceptionHandler
    public Result handleDuplicateKey(DuplicateKeyException e) {
        String msg = e.getMessage();
        String duplicateVal = msg.substring(msg.indexOf("Duplicate entry")).split(" ")[2];
        return Result.error(duplicateVal + " 已存在，请勿重复添加！");
    }

    @ExceptionHandler
    public Result handleAll(Exception e) {
        log.error("系统未预期异常: ", e);
        return Result.error("服务器繁忙，请稍后再试");
    }
}
```

### 💻 职位人数报表 Service + SQL
```java
// Mapper SQL:
// SELECT (CASE job WHEN 1 THEN ''班主任'' WHEN 2 THEN ''讲师'' WHEN 3 THEN ''学工主管''
//         WHEN 4 THEN ''教研主管'' WHEN 5 THEN ''咨询师'' ELSE ''其他'' END) pos, COUNT(*) total
// FROM emp GROUP BY job ORDER BY total

@Override
public JobOption getEmpJobData() {
    List<Map<String, Object>> list = empMapper.countEmpJobData();
    List<Object> jobList = list.stream().map(m -> m.get("pos")).toList();
    List<Object> dataList = list.stream().map(m -> m.get("total")).toList();
    return new JobOption(jobList, dataList);
}
```');
INSERT IGNORE INTO study_note (id, note_code, title, difficulty, status, study_minutes, cover_image, study_date, subject_id, summary, content) VALUES (10, 'CH-10', '第 10 章：登录认证与安全防线：JWT 令牌、Filter/Interceptor 与 ThreadLocal', 4, 1, 90, '', '2026-12-10', 5, 'P163 - P173 · Day15 | 给裸奔的后端 API 加上严密的企业级身份门禁！对比三种会话跟踪技术，掌握 JWT 签名防篡改原理，手写登录校验过滤器与拦截器，并用 ThreadLocal 实现当前登录用户 ID 的跨层无感传递。', '# 第 10 章：登录认证与安全防线：JWT 令牌、Filter/Interceptor 与 ThreadLocal

> 📺 **课程进度**：P163 - P173 · Day15  
> 📖 **配套资料**：飞书讲义：12-后端Web实战(登录认证：Cookie/Session/JWT/Filter/Interceptor)

## 本章导读
给裸奔的后端 API 加上严密的企业级身份门禁！对比三种会话跟踪技术，掌握 JWT 签名防篡改原理，手写登录校验过滤器与拦截器，并用 ThreadLocal 实现当前登录用户 ID 的跨层无感传递。

## 🎯 核心学习目标
- 对比讲清 Cookie、Session 与 JWT 令牌的优缺点及集群适用性
- 理解 JWT 三段式结构（Header.Payload.Signature）与签名验真机制
- 区分 Servlet Filter 与 Spring HandlerInterceptor 的执行时机差异
- 掌握 ThreadLocal（CurrentHolder）存取登录用户 ID 及 afterCompletion 清理铁律

## 0. 零基础白话秒懂：🪪 游乐场防伪芯片手环与专属储物柜：JWT + 拦截器 + ThreadLocal

> 📖 飞书讲义：12-后端Web实战(登录认证：Cookie/Session/JWT/Filter/Interceptor)

          > 🌟 融合 阮一峰 JWT 教程 & 菜鸟教程门禁类比

          - **Cookie / Session / JWT 三代门禁对比**：`Cookie` 是游客兜里易涂改的小纸条；`Session` 是总台电脑里的档案本（开 10 个分馆就查不到）；**`JWT` 是盖了激光防伪钢印（Signature）的芯片手环**——写着你的员工 ID 和过期时间，任何分馆门口保安（`TokenInterceptor`）拿秘钥验一眼钢印真假立刻放行，后端零内存负担！

          - **`ThreadLocal (CurrentHolder)` 是“进门分配的随身托盘”**：保安验完手环把你的 `empId=1` 放进当前线程专属托盘里，后面的 Controller 和 AOP 伸手就能拿，不用层层传参。**但客人离店（`afterCompletion`）必须清空托盘（`remove()`）**，因为 Tomcat 服务员线程会接待下一位客人！

> 💡 **配套飞书讲义与权威名站核心锦囊**
> 【飞书讲义12易混点】Filter（过滤器）和 Interceptor（拦截器）同时存在时谁先执行？先过外围大门 Tomcat Filter -> 再进大厅前台 DispatcherServlet -> 再过内门 Spring Interceptor -> 最后进 Controller！

## 1. 会话跟踪演进与 JWT 无状态令牌机制

传统 `Session` 存储在单台 Tomcat 内存中，在移动端 App、前后端分离跨域及多台服务器负载均衡集群下束手无策。**JWT（JSON Web Token）** 将用户身份信息（如 `id`、`username`）与过期时间编码进载荷，并用服务端密钥进行 **HMAC-SHA256 数字签名**：

              - **无状态高扩展**：后端无需查库或占内存，收到请求头 `token` 后只需用密钥重算签名即可验明真伪与是否过期。

              - **安全红线**：JWT 的第一段 Header 和第二段 Payload 只是 **Base64 编码（任何人都能解码查看）**，绝不能把密码放进 Payload！防篡改靠的是第三段 Signature！

## 2. Filter 过滤器 vs Interceptor 拦截器与 ThreadLocal 串联

请求进入后端的执行顺序：**Tomcat → `Filter`（Servlet 规范，拦截一切资源）→ `DispatcherServlet` → `HandlerInterceptor`（Spring MVC 规范，拦截 Controller 请求）→ AOP 切面 → Controller**。

            在拦截器解析出 JWT 中的员工 `empId` 后，如何优雅地传给后面的 Service 或 AOP 切面使用？答案是 **`ThreadLocal`（线程局部变量）**：同一个 HTTP 请求全程在同一个工作线程中执行，存入 `CurrentHolder.setCurrentId(empId)` 即可在当前线程任意位置随时取出！

> 🚨 **生产级内存泄漏与数据串号警告：ThreadLocal 必须 remove()！**
> Tomcat 内部使用线程池复用线程！如果请求结束时不调用 CurrentHolder.remove()，不仅会导致内存泄漏，下一个复用该线程的请求还可能读到上一个人的员工 ID！务必在 Interceptor 的 afterCompletion 或 Filter 的 finally 块中清理！

### 💻 TokenInterceptor.java
```java
@Slf4j
@Component
public class TokenInterceptor implements HandlerInterceptor {
    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) {
        String token = request.getHeader("token");
        if (token == null || token.isEmpty()) {
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED); // 返回 401
            return false;
        }
        try {
            Claims claims = JwtUtils.parseToken(token);
            Integer empId = Integer.valueOf(claims.get("id").toString());
            CurrentHolder.setCurrentId(empId); // 绑定到当前线程
            return true;
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED); // 过期或被篡改，返回 401
            return false;
        }
    }

    @Override
    public void afterCompletion(HttpServletRequest req, HttpServletResponse res, Object handler, Exception ex) {
        CurrentHolder.remove(); // 铁律：请求完成后立即清空当前线程局部变量！
    }
}
```

### 💻 CurrentHolder.java
```java
public class CurrentHolder {
    private static final ThreadLocal<Integer> CURRENT_LOCAL = new ThreadLocal<>();

    public static void setCurrentId(Integer empId) { CURRENT_LOCAL.set(empId); }
    public static Integer getCurrentId() { return CURRENT_LOCAL.get(); }
    public static void remove() { CURRENT_LOCAL.remove(); }
}
```');
INSERT IGNORE INTO study_note (id, note_code, title, difficulty, status, study_minutes, cover_image, study_date, subject_id, summary, content) VALUES (11, 'CH-11', '第 11 章：Spring AOP 面向切面编程：动态代理原理与无侵入操作审计日志', 4, 1, 90, '', '2026-12-11', 5, 'P174 - P181 · Day16 | 掌握 Spring 第二大基石 AOP！理解动态代理思想、5 种通知执行顺序、多切面同心圆优先级、execution 与 @annotation 切入点表达式，并用自定义注解一键采集全系统增删改操作日志。', '# 第 11 章：Spring AOP 面向切面编程：动态代理原理与无侵入操作审计日志

> 📺 **课程进度**：P174 - P181 · Day16  
> 📖 **配套资料**：飞书讲义：13-后端Web进阶(Spring AOP 面向切面编程)

## 本章导读
掌握 Spring 第二大基石 AOP！理解动态代理思想、5 种通知执行顺序、多切面同心圆优先级、execution 与 @annotation 切入点表达式，并用自定义注解一键采集全系统增删改操作日志。

## 🎯 核心学习目标
- 理解 AOP 核心概念（连接点 JoinPoint、通知 Advice、切入点 Pointcut、切面 Aspect）
- 背熟 @Around、@Before、@AfterReturning、@AfterThrowing、@After 执行顺序
- 区分 execution 批量包路径匹配与 @annotation 自定义注解精准匹配
- 独立实现 @LogOperation + OperationLogAspect 将操作人、参数、耗时写入 operate_log

## 0. 零基础白话秒懂：🎤 明星与全能经纪人：不改一行代码如何给全系统加上耗时与审计监控？

> 📖 飞书讲义：13-后端Web进阶(Spring AOP 面向切面编程)

          > 🌟 融合 JavaGuide 动态代理（明星与经纪人模型）

          - **动态代理就是“给明星配经纪人”**：业务类（如 `DeptController`）是专心演出的明星；Spring AOP 在启动时悄悄为它包了一层**经纪人替身（代理对象）**。

          - **`@Around` 环绕通知是怎么工作的？** 外部请求打过来先到经纪人手里：经纪人先按下秒表 → 喊一声 `joinPoint.proceed()` 让明星上台执行增删改 → 明星演完下台，经纪人掐停秒表，从随身托盘（`CurrentHolder`）看一眼是谁操作的，把类名、参数、耗时悄悄记进 `operate_log` 账本，再把演出结果交还给观众！

> 💡 **配套飞书讲义与权威名站核心锦囊**
> 【飞书讲义13核心口诀】想精准控制哪些方法记日志？别写一长串容易漏的 execution 包表达式，直接自定义一个空注解 @LogOperation，指哪打哪，贴在哪个增删改方法头上就记哪个！

## 1. AOP 核心概念、底层动态代理与通知顺序

**AOP（Aspect Oriented Programming）** 在不改动业务方法一行源码的前提下，在运行期由 Spring 为目标 Bean 生成**动态代理对象**，将统计耗时、权限检查、审计日志等共性逻辑横向织入。

              - **5 种通知类型**：`@Around`（环绕，需显式调用 `pjp.proceed()`）、`@Before`（前置）、`@AfterReturning`（正常返回后）、`@AfterThrowing`（异常后）、`@After`（最终通知，无论成败都执行）。

              - **多切面 `@Order(n)` 规则**：同心圆洋葱模型——**目标方法前，数字越小越先执行；目标方法后，数字越小越晚结束！**

## 2. 实战：@LogOperation 自定义注解记录全系统操作日志

相比写一长串复杂的 `execution` 表达式，自定义一个运行时注解 `@LogOperation` 配合 `@Around("@annotation(...)")` 切入点是最灵活的企业方案：哪个增删改接口需要记审计日志，直接在方法上贴 `@LogOperation` 即可！

### 💻 @LogOperation.java
```java
@Target(ElementType.METHOD)
@Retention(RetentionPolicy.RUNTIME)
public @interface LogOperation {
}
```

### 💻 OperationLogAspect.java
```java
@Slf4j
@Aspect
@Component
public class OperationLogAspect {
    @Autowired
    private OperateLogMapper operateLogMapper;

    @Around("@annotation(com.itheima.anno.LogOperation)")
    public Object recordOperationLog(ProceedingJoinPoint joinPoint) throws Throwable {
        long start = System.currentTimeMillis();
        // 1. 执行目标 Controller 业务方法
        Object result = joinPoint.proceed();
        long costTime = System.currentTimeMillis() - start;

        // 2. 组装日志对象（从 CurrentHolder 无感拿到当前登录员工 ID！）
        OperateLog logEntity = new OperateLog();
        logEntity.setOperateEmpId(CurrentHolder.getCurrentId());
        logEntity.setOperateTime(LocalDateTime.now());
        logEntity.setClassName(joinPoint.getTarget().getClass().getName());
        logEntity.setMethodName(joinPoint.getSignature().getName());
        logEntity.setMethodParams(Arrays.toString(joinPoint.getArgs()));
        logEntity.setReturnValue(result != null ? result.toString() : "null");
        logEntity.setCostTime(costTime);

        operateLogMapper.insert(logEntity);
        return result; // 3. 务必将业务结果返回给调用方！
    }
}
```');
INSERT IGNORE INTO study_note (id, note_code, title, difficulty, status, study_minutes, cover_image, study_date, subject_id, summary, content) VALUES (12, 'CH-12', '第 12 章：Vue3 前端工程化基建：跨域代理、request.js 双拦截器与嵌套路由', 3, 1, 90, '', '2026-12-12', 6, 'P182 - P186 · Day16 - Day17 | 从零搭建企业级 vue-tlias-management 前端骨架！打通 Vite 开发代理解决浏览器 CORS 跨域，封装 Axios 请求/响应双拦截器自动注入 Token 与拦截 401，配置嵌套子路由与登录守卫。', '# 第 12 章：Vue3 前端工程化基建：跨域代理、request.js 双拦截器与嵌套路由

> 📺 **课程进度**：P182 - P186 · Day16 - Day17  
> 📖 **配套资料**：飞书讲义：15-Vue工程化 + 16-前端Web实战(Tlias案例-部门管理)

## 本章导读
从零搭建企业级 vue-tlias-management 前端骨架！打通 Vite 开发代理解决浏览器 CORS 跨域，封装 Axios 请求/响应双拦截器自动注入 Token 与拦截 401，配置嵌套子路由与登录守卫。

## 🎯 核心学习目标
- 理解 Vite 工程标准分层目录（api / utils / router / views）
- 配置 vite.config.js 的 /api 反向代理解决本地联调跨域
- 独立手写 request.js 请求自动塞 Token 与响应 401 自动跳登录页
- 掌握 Vue Router children 嵌套路由实现左侧菜单切换右侧局部视图

## 0. 零基础白话秒懂：🏢 小区代收驿站与公司收发室：Vite 跨域代理与 request.js 拦截器

> 📖 飞书讲义：15-Vue工程化 + 16-前端Web实战(Tlias案例-部门管理)

          > 🌟 融合 MDN CORS 同源策略 & Axios 架构实践

          - **跨域（CORS）与 Vite Proxy“代收驿站”**：浏览器是个极其严格的保安，看前端住 `5173` 号楼、后端住 `8080` 号楼（端口号不同即非同源），直接把响应扣下报错。但**服务器找服务器没有门禁限制**！我们在 `vite.config.js` 配好 `/api` 代理，前端只管找自家 `5173/api` 驿站，驿站在后台悄悄去 `8080` 取回数据转交给你，完美破局！

          - **`request.js` 是“公司统一收发室”**：寄出去的每个请求自动盖上 `token` 印章（请求拦截器）；收回来的信件一旦发现贴着 `401` 退回签（响应拦截器），自动弹窗提醒并把你领回登录页！

> 💡 **配套飞书讲义与权威名站核心锦囊**
> 【飞书讲义15-16工程习惯】前端严禁把 axios.get 散落在各个 .vue 页面里！标准做法是在 src/api/ 下按模块建 dept.js、emp.js 统一管理接口路径，页面只调语义化函数。

## 1. 跨域原因与 Vite 开发服务器反向代理配置

前端运行在 `http://localhost:5173`，后端 SpringBoot 运行在 `http://localhost:8080`。由于端口不同触发浏览器**同源策略（CORS）拦截**。但服务器与服务器之间发请求没有同源限制！因此在 `vite.config.js` 配置本地代理转发即可完美解决：

### 💻 vite.config.js
```js
export default defineConfig({
  plugins: [vue()],
  server: {
    port: 5173,
    proxy: {
      ''/api'': {
        target: ''http://localhost:8080'', // 转发给后端 SpringBoot
        changeOrigin: true,
        rewrite: (path) => path.replace(/^\/api/, '''') // 将 /api/depts 还原为 /depts
      }
    }
  }
})
```

## 2. 前端灵魂基建：request.js 双拦截器与 Vue Router 嵌套路由

所有业务 API 模块（如 `src/api/emp.js`）统一导入封装好的 `request.js`，彻底告别在每个页面重复手写 `headers: { token }` 和 `res.data.data`：

### 💻 src/utils/request.js
```js
import axios from ''axios''
import { ElMessage } from ''element-plus''
import router from ''../router''

const request = axios.create({ baseURL: ''/api'', timeout: 60000 })

// 1. 请求拦截器：自动读取 localStorage 中的 loginUser 并挂载 token 请求头
request.interceptors.request.use(config => {
  const loginUser = JSON.parse(localStorage.getItem(''loginUser''))
  if (loginUser && loginUser.token) {
    config.headers.token = loginUser.token
  }
  return config
})

// 2. 响应拦截器：解包 response.data，遇到 HTTP 401 自动退回登录页
request.interceptors.response.use(
  response => response.data,
  error => {
    if (error.response && error.response.status === 401) {
      ElMessage.error(''登录状态已过期，请重新登录'')
      router.push(''/login'')
    }
    return Promise.reject(error)
  }
)
export default request
```

### 💻 src/router/index.js
```js
const routes = [
  { path: ''/login'', name: ''login'', component: LoginView },
  {
    path: ''/'',
    component: LayoutView, // 整体框架（含顶栏与左侧菜单 + 右侧 <router-view />）
    redirect: ''/index'',
    children: [
      { path: ''index'', component: IndexView },
      { path: ''dept'', component: DeptView },
      { path: ''emp'', component: EmpView },
      { path: ''clazz'', component: ClazzView },
      { path: ''stu'', component: StuView }
    ]
  }
]
```');
INSERT IGNORE INTO study_note (id, note_code, title, difficulty, status, study_minutes, cover_image, study_date, subject_id, summary, content) VALUES (13, 'CH-13', '第 13 章：Element Plus 核心实战：员工条件分页、带 Token 上传与动态表单', 3, 1, 90, '', '2026-12-13', 6, 'P187 - P191 · Day17 - Day19 | 结合 Vue3 <script setup> 组合式 API 与 Element Plus 组件库，完整实现 Tlias 员工管理复杂前端交互：watch 侦听日期数组拆分、表格自定义插槽、头像上传 Header 鉴权与动态工作经历编辑。', '# 第 13 章：Element Plus 核心实战：员工条件分页、带 Token 上传与动态表单

> 📺 **课程进度**：P187 - P191 · Day17 - Day19  
> 📖 **配套资料**：飞书讲义：17 & 18-前端Web实战(Tlias案例-员工管理 & 登录联调)

## 本章导读
结合 Vue3 <script setup> 组合式 API 与 Element Plus 组件库，完整实现 Tlias 员工管理复杂前端交互：watch 侦听日期数组拆分、表格自定义插槽、头像上传 Header 鉴权与动态工作经历编辑。

## 🎯 核心学习目标
- 使用 watch 侦听器将 daterange 数组自动拆解为 begin / end 字段
- 熟练运用 el-table #default="scope" 作用域插槽渲染字典文本与图片
- 避开 <el-upload> 不走 Axios 拦截器导致 401 的经典大坑
- 实现新增/编辑复用 Dialog 弹窗、表单 rules 校验与动态增减工作经历

## 0. 零基础白话秒懂：🛵 不走公司收发室的“外包闪送员”：为什么 el-upload 上传头像会报 401？

> 📖 飞书讲义：17 & 18-前端Web实战(Tlias案例-员工管理 & 登录联调)

          > 🌟 融合 Element Plus 官方文档 & 前端实战避坑录

          - **`<el-upload>` 的独立通道陷阱**：这是全套前端联调第一大坑！普通增删改查都走你封装好的 `request.js` 收发室自动带了 Token；唯独 Element Plus 的上传组件内部自己叫了个**原生 XHR 外包闪送员**直奔后端 `/upload`，身上没带通行证立刻被后端拦截器打回 `401`！解法：必须在标签上亲手塞给它 `:headers="{ token: token }"`。

          - **共用弹窗记得“擦黑板”**：新增员工和编辑员工共用同一个 `el-dialog`。如果先点过编辑（填满了张三的数据）关掉再点新增，弹窗里还留着张三的名字！所以点新增按钮第一件事就是清空表单对象并调 `resetFields()` 擦掉红字警告。

> 💡 **配套飞书讲义与权威名站核心锦囊**
> 【飞书讲义17技巧】使用 watch 深度侦听动态工作经历列表时，记得加上第三个参数 { deep: true }，否则数组内部某段经历的起止日期变化无法被侦听到！

## 1. watch 侦听日期范围与 el-table 作用域插槽

Element Plus 的日期范围选择器绑定的是一个二元数组 `[''2024-01-01'', ''2024-12-31'']`，使用 Vue3 `watch` 侦听该属性即可自动同步给查询对象的 `begin` 与 `end`。

### 💻 EmpView.vue 核心逻辑
```js
const searchEmp = ref({ name: '''', gender: '''', date: [], begin: '''', end: '''' })

// 侦听日期范围数组变化，实时拆分出后端需要的 begin 和 end
watch(() => searchEmp.value.date, (val) => {
  if (val && val.length === 2) {
    searchEmp.value.begin = val[0]
    searchEmp.value.end = val[1]
  } else {
    searchEmp.value.begin = ''''
    searchEmp.value.end = ''''
  }
})

// 动态添加 / 删除员工工作经历行
const addExprItem = () => {
  employee.value.exprList.push({ company: '''', job: '''', begin: '''', end: '''', exprDate: [] })
}
const delExprItem = (index) => {
  employee.value.exprList.splice(index, 1)
}
```

## 2. <el-upload> 头像上传必带 Token 与弹窗脏数据清理

前端联调最常卡壳的两个细节：

              - **`<el-upload>` 底层使用原生 XHR 提交文件，不会经过我们封装的 Axios 拦截器**！必须显式绑定 `:headers="{ token: token }"`，否则必报 `401`。

              - 点击“新增员工”打开复用弹窗时，务必重置 `employee.value` 对象并调用 `empFormRef.value?.resetFields()` 清除上次残留的红字校验错误。

### 💻 el-upload 带 Token 模板
```html
<el-upload
  class="avatar-uploader"
  action="/api/upload"
  :headers="{ token: token }"
  :show-file-list="false"
  :on-success="handleAvatarSuccess"
  :before-upload="beforeAvatarUpload"
>
  <img v-if="employee.image" :src="employee.image" class="avatar" />
  <el-icon v-else><Plus /></el-icon>
</el-upload>
```');
INSERT IGNORE INTO study_note (id, note_code, title, difficulty, status, study_minutes, cover_image, study_date, subject_id, summary, content) VALUES (14, 'CH-14', '第 14 章：SpringBoot3 核心底层原理：配置优先级、条件装配与自定义 Starter', 4, 1, 90, '', '2026-12-14', 7, 'P192 - P195 · 原理进阶篇 | 知其然更要知其所以然！拆解 @SpringBootApplication 背后的自动装配全链路，理解 SpringBoot3 全新的 AutoConfiguration.imports 机制与 @Conditional 注解族，并手写阿里云 OSS 自定义 Starter。', '# 第 14 章：SpringBoot3 核心底层原理：配置优先级、条件装配与自定义 Starter

> 📺 **课程进度**：P192 - P195 · 原理进阶篇  
> 📖 **配套资料**：飞书讲义：14-后端Web进阶(SpringBoot原理：配置优先级/Bean管理/自定义Starter)

## 本章导读
知其然更要知其所以然！拆解 @SpringBootApplication 背后的自动装配全链路，理解 SpringBoot3 全新的 AutoConfiguration.imports 机制与 @Conditional 注解族，并手写阿里云 OSS 自定义 Starter。

## 🎯 核心学习目标
- 掌握命令行参数、JVM 系统属性与内部配置文件的覆盖优先级
- 完整复述 @SpringBootApplication 实现开箱即用自动配置的底层流程
- 熟练运用 @ConditionalOnClass、@ConditionalOnMissingBean、@ConditionalOnProperty
- 按官方规范封装 aliyun-oss-spring-boot-starter 实现跨项目一键复用

## 0. 零基础白话秒懂：🔌 精装房的“智能感应家电清单”：一分钟彻底悟透自动配置原理

> 📖 飞书讲义：14-后端Web进阶(SpringBoot原理：配置优先级/Bean管理/自定义Starter)

          > 🌟 融合 Spring Boot 3 官方文档 & JavaGuide 源码剖析

        很多同学背自动配置原理背得痛苦，其实它就像**交付一套精装智能公寓**：

          - **`AutoConfiguration.imports` 是“开发商预备的 150 件家电总目录”**：SpringBoot 启动时先把清单全读出来，但**绝不会一股脑全通电装上**。

          - **`@Conditional` 是“智能感应开关”**： ① `@ConditionalOnClass`：感应到你家买进了 Redis 胶囊（pom 引入了依赖字节码），才自动把 Redis 咖啡机装上； ② `@ConditionalOnMissingBean`：感应到你自己没带私家净水器（没自定义同类型 Bean），才装开发商默认的；你一旦自己配了，默认配置立刻礼貌退让！

> 💡 **配套飞书讲义与权威名站核心锦囊**
> 【飞书讲义14重点】如果要引入第三方 jar 包里不在 com.itheima 包下的 Bean，启动类默认的 @ComponentScan 扫不到怎么办？用 @Import({普通类 / 配置类 / ImportSelector实现类}) 显式导入即可！

## 1. SpringBoot3 自动配置源码级链路拆解（面试王牌题）

为什么引入起步依赖后无需手写 XML 就能直接 `@Autowired` 注入各种组件？全靠启动类上的 **`@SpringBootApplication`** 组合注解：

              - **`@SpringBootConfiguration`**：声明启动类自身也是一个配置类。

              - **`@ComponentScan`**：默认扫描启动类所在包及其子包下的业务组件。

              - **`@EnableAutoConfiguration`（核心引擎）**：内部通过 `@Import(AutoConfigurationImportSelector.class)` 读取所有 jar 包下 `META-INF/spring/org.springframework.boot.autoconfigure.AutoConfiguration.imports` 文件中列出的全部自动配置类全限定名！

              - **`@Conditional` 按需过滤**：并非所有候选配置类都会生效，只有满足如 `@ConditionalOnClass`（字节码存在）、`@ConditionalOnMissingBean`（用户未自定义同名/同类型 Bean）时才真正注册进 IoC 容器！

> ⚠️ **SpringBoot 2.x 与 3.x 自动配置文件路径差异**
> SpringBoot 2.7 以前读取 META-INF/spring.factories；SpringBoot 3.x 已彻底移除该旧写法，统一读取 META-INF/spring/org.springframework.boot.autoconfigure.AutoConfiguration.imports（每行一个配置类全类名）！

## 2. 命令行与多环境配置优先级

高优先级覆盖低优先级：`命令行参数 (--server.port=9000)` > `JVM 参数 (-Dserver.port=9000)` > `jar包同级目录 application.yml` > `classpath 内 application.properties` > `application.yml`。线上调整端口或数据库地址无需重新编译打包！');
INSERT IGNORE INTO study_note (id, note_code, title, difficulty, status, study_minutes, cover_image, study_date, subject_id, summary, content) VALUES (15, 'CH-15', '第 15 章：企业级架构与程序优化：Maven 多模块拆分、SQL 索引与缓存异步化', 4, 1, 90, '', '2026-12-15', 7, 'P196 - P197 · 程序与架构优化篇 | 将单体 Tlias 工程重构为标准企业级父子多模块架构（parent / pojo / utils / web），并从 SQL 索引、消除 N+1 查询、Redis 热点缓存与异步日志四个维度完成程序性能升级。', '# 第 15 章：企业级架构与程序优化：Maven 多模块拆分、SQL 索引与缓存异步化

> 📺 **课程进度**：P196 - P197 · 程序与架构优化篇  
> 📖 **配套资料**：飞书讲义：14-后端Web进阶(Maven高级：分模块设计与继承聚合) + 性能优化

## 本章导读
将单体 Tlias 工程重构为标准企业级父子多模块架构（parent / pojo / utils / web），并从 SQL 索引、消除 N+1 查询、Redis 热点缓存与异步日志四个维度完成程序性能升级。

## 🎯 核心学习目标
- 掌握 Maven 继承（parent）与聚合（modules）重构多模块工程
- 区分 <dependencies> 直接引入与 <dependencyManagement> 锁定版本
- 掌握高频查询列索引优化、避免左模糊失效与 N+1 循环查库问题
- 理解引入 Redis 缓存读多写少数据与 @Async 异步写入审计日志的优化思路

## 0. 零基础白话秒懂：📖 中央厨房净菜拆分与新华字典目录：Maven 多模块与 B+ 树索引

> 📖 飞书讲义：14-后端Web进阶(Maven高级：分模块设计与继承聚合) + 性能优化

          > 🌟 融合 小林coding《图解MySQL》B+树索引模型

          - **Maven 分模块是“连锁餐厅中央厨房”**：把大杂烩项目拆成 `tlias-parent`（总公司统一锁定原料标准 `<dependencyManagement>`）、`tlias-pojo`（净菜包）、`tlias-utils`（秘制酱料包）、`tlias-web`（堂食门店）。以后新开学员端小程序模块，直接引净菜包和酱料包即可复用！

          - **MySQL B+ 树索引是“新华字典拼音目录”**：不建索引查人等于把 100 万页书从第 1 页翻到最后一页（全表扫描）；建了索引只需查 3 层目录直达数据页。**切记：`LIKE ''%张''` 左模糊等于不知道首字母怎么拼去查拼音目录，目录当场失效退化为全书硬翻！**

> 💡 **配套飞书讲义与权威名站核心锦囊**
> 【飞书讲义14 Maven易错点】父工程 <dependencyManagement> 只是“限价菜单”（只声明版本号，子模块不写依赖就绝不会真引入）；而父工程直接写 <dependencies> 则是“强制摊派”（所有子模块无条件继承该 jar 包）！

## 1. Maven 分模块设计与版本统一锁定

大型企业项目绝不会把几百个类全塞进一个模块。我们将 Tlias 拆分为四个职责清晰的子工程：

              - **`tlias-parent`（父工程，`<packaging>pom</packaging>`）**：通过 `<modules>` 一键聚合构建所有子模块，并用 `<dependencyManagement>` 集中锁定第三方依赖版本。

              - **`tlias-pojo`**：统一存放实体类、DTO、VO，供各业务模块复用。

              - **`tlias-utils`**：存放 `JwtUtils`、`AliyunOSSOperator`、`CurrentHolder`。

              - **`tlias-web-management`**：核心 Web 业务层，依赖 `pojo` 与 `utils`。

## 2. Tlias 程序性能调优四大抓手

- **SQL 与索引优化**：为 `emp(entry_date)`、`emp(dept_id)`、`student(clazz_id)` 建立索引；列表查询只查页面展示所需字段，避免大宽表 `SELECT *`。

              - **杜绝 N+1 循环查库**：批量删除员工工作经历时用 `WHERE emp_id IN (1,2,3)` 一条 SQL 搞定，绝不在 Java `for` 循环里调单条删除！

              - **Redis 缓存加速**：部门列表、班级下拉列表属于典型的“读多写少”热点数据，查询优先读 Redis，增删改部门时淘汰对应缓存 Key。

              - **审计日志异步化**：在 AOP 记录 `operate_log` 时配合 Spring `@EnableAsync` + `@Async` 交由独立线程池异步落库，不阻塞主业务响应时间。');
INSERT IGNORE INTO study_note (id, note_code, title, difficulty, status, study_minutes, cover_image, study_date, subject_id, summary, content) VALUES (16, 'CH-16', '第 16 章：全栈生产部署上线：Linux 运维排障、Nginx 反向代理与 Docker 容器编排', 3, 1, 90, '', '2026-12-16', 8, 'P198 - P200 · 部署收官篇 | 打通从本地代码到云服务器公网访问的最后一公里！掌握 Linux 查日志查进程高频命令、Nginx 托管前端静态包与反向代理路径裁剪细节，手写 Dockerfile 在自定义容器网络中一键上线。', '# 第 16 章：全栈生产部署上线：Linux 运维排障、Nginx 反向代理与 Docker 容器编排

> 📺 **课程进度**：P198 - P200 · 部署收官篇  
> 📖 **配套资料**：飞书讲义：19-项目部署(Linux) + 20-项目部署(Docker)

## 本章导读
打通从本地代码到云服务器公网访问的最后一公里！掌握 Linux 查日志查进程高频命令、Nginx 托管前端静态包与反向代理路径裁剪细节，手写 Dockerfile 在自定义容器网络中一键上线。

## 🎯 核心学习目标
- 熟练使用 tail -f、grep、ps -ef、netstat 排查线上服务状态与日志
- 吃透 Nginx try_files 防刷新 404 与 proxy_pass 末尾斜杠裁剪规则
- 理解 Docker 镜像、容器、数据卷挂载 -v 与自定义网络容器名互联
- 独立编写后端 Dockerfile 并完成 MySQL + SpringBoot + Nginx 容器编排上线

## 0. 零基础白话秒懂：🐳 大鲸鱼背上的标准化集装箱：镜像、容器、数据卷与网络一次通透

> 📖 飞书讲义：19-项目部署(Linux) + 20-项目部署(Docker)

          > 🌟 融合 Docker 官方鲸鱼集装箱航运模型

        为什么企业上线全用 Docker 替代传统手动装环境？看一眼 Docker 的蓝鲸鱼 Logo 就全懂了：

          - **镜像（Image）是“宜家样板间设计蓝图”**：把你的 Jar 包和 JDK17 焊死成一份只读标准包，再也不会出现“我电脑上好好的，上服务器就报错”。

          - **容器（Container）是“按图纸秒级拎包入住的独立房间”**：不用像虚拟机那样连地基发电厂（完整操作系统）一起搬，秒级启动、互不干扰。

          - **数据卷（`-v`）是“接在房间外墙的银行保险柜”**：房间（MySQL 容器）就算拆掉重建，挂在宿主机硬盘保险柜里的业务表数据分毫不损！

          - **自定义网络（`tlias-net`）是“小区内部直呼其名对讲机”**：后端不用记容易变动的容器内网 IP，配置里直接喊名字 `jdbc:mysql://tlias-mysql:3306/tlias` 就能秒连！

> 💡 **配套飞书讲义与权威名站核心锦囊**
> 【飞书讲义19-20上线核查】云服务器部署完访问不通？按三步秒查：1) docker ps 看三个容器是否全部 Up；2) docker logs -f tlias-server 看后端有无连库报错；3) 云厂商安全组与 Linux 防火墙是否放行了 80 端口！

## 1. Nginx 托管 Vue3 打包产物与反向代理黄金配置

前端执行 `npm run build` 生成纯静态 `dist` 目录后放入 Nginx，同时由 Nginx 监听 `80` 端口将所有 `/api/` 开头的接口请求转发给后端容器：

> 🚨 **Nginx 反向代理最容易写错的一根斜杠 "/"**
> 当配置 location ^~ /api/ 时，proxy_pass http://tlias-server:8080/; 端口号末尾必须带斜杠 "/"！带斜杠时 Nginx 才会把 /api/depts 自动裁剪为 /depts 转发给后端；漏写斜杠则会原样转发 /api/depts 导致后端全线 404！

### 💻 nginx.conf 生产标准配置
```nginx
server {
    listen       80;
    server_name  localhost;

    # 1. 前端静态资源托管 + 解决 Vue Router History 模式刷新 404
    location / {
        root   /usr/share/nginx/html;
        index  index.html;
        try_files $uri $uri/ /index.html;
    }

    # 2. 后端 API 反向代理（注意 location 与 proxy_pass 末尾成对的斜杠 /）
    location ^~ /api/ {
        proxy_pass http://tlias-server:8080/;
    }
}
```

## 2. Dockerfile 自定义后端镜像与自定义网络全栈编排

创建一个 Docker 自定义网络 `docker network create tlias-net`，将 MySQL、后端服务、Nginx 全部加入该网络后，**容器之间可以直接把容器名（如 `tlias-mysql`、`tlias-server`）当作域名稳定通信**！

### 💻 后端 Dockerfile
```dockerfile
FROM eclipse-temurin:17-jre
ENV TZ=Asia/Shanghai
WORKDIR /app
COPY tlias-web-management-0.0.1-SNAPSHOT.jar /app/app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
```

### 💻 Docker 全栈上线命令流.sh
```bash
# 1. 创建专属桥接网络（实现容器名 DNS 自动解析）
docker network create tlias-net

# 2. 启动 MySQL 并挂载持久化数据卷
docker run -d --name tlias-mysql --network tlias-net -p 3306:3306 \
  -e TZ=Asia/Shanghai -e MYSQL_ROOT_PASSWORD=1234 \
  -v /opt/mysql/data:/var/lib/mysql mysql:8.0

# 3. 构建并启动 SpringBoot 后端镜像（yml 中数据库地址写 tlias-mysql:3306）
docker build -t tlias-server:1.0 .
docker run -d --name tlias-server --network tlias-net -p 8080:8080 tlias-server:1.0

# 4. 启动 Nginx 容器托管前端并代理后端
docker run -d --name tlias-nginx --network tlias-net -p 80:80 \
  -v /opt/nginx/html:/usr/share/nginx/html \
  -v /opt/nginx/nginx.conf:/etc/nginx/conf.d/default.conf nginx:1.24
```');
INSERT IGNORE INTO study_note (id, note_code, title, difficulty, status, study_minutes, cover_image, study_date, subject_id, summary, content) VALUES (17, 'DRAFT-01', '我的随手灵感笔记（未分类草稿示例）', 2, 4, 25, '', '2026-12-11', NULL, '本条笔记 subject_id 为 NULL，专门用于展示 LEFT JOIN 不会遗漏未归类草稿，你可以随时编辑或归类它！', '# 我的随手学习草稿

## 为什么保留一条未分类草稿？
- 实战验证后端 `StudyNoteMapper.xml` 中的 `LEFT JOIN subject`：即使 `subject_id` 为 `NULL`，列表里依然能完整显示，并标注为 **未分类草稿**。
- 你可以点击编辑，给它指定学科专栏、上传你的知识脑图，并添加自己的知识要点清单！');

INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (1, 1, '2026-12-01', '2026-12-04', '目标 1', '理解 B/S 架构优势与 HTML / CSS / JS 职责边界');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (2, 1, '2026-12-01', '2026-12-05', '目标 2', '牢记表单项必须声明 name 属性及 GET / POST 本质差异');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (3, 1, '2026-12-01', '2026-12-06', '目标 3', '吃透 box-sizing: border-box 与 Flex 主轴/交叉轴对齐');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (4, 1, '2026-12-01', '2026-12-07', '目标 4', '掌握向 AI 描述页面视觉结构的标准提示词写法');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (5, 2, '2026-12-02', '2026-12-05', '目标 1', '掌握 let/const、模板字符串、对象解构、箭头函数与 JSON 互转');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (6, 2, '2026-12-02', '2026-12-06', '目标 2', '理解 Vue3 MVVM 响应式思想，熟练运用 6 大核心指令');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (7, 2, '2026-12-02', '2026-12-07', '目标 3', '区分 v-if 与 v-show 的渲染机制及性能适用场景');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (8, 2, '2026-12-02', '2026-12-08', '目标 4', '熟练使用 Axios 配合 async / await 与 onMounted 加载远程接口数据');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (9, 3, '2026-12-03', '2026-12-06', '目标 1', '熟悉 Maven 标准目录结构与 GAV 坐标体系、仓库查找顺序');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (10, 3, '2026-12-03', '2026-12-07', '目标 2', '掌握依赖范围 <scope> 与依赖冲突排解 <exclusions>');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (11, 3, '2026-12-03', '2026-12-08', '目标 3', '摒弃 main 方法测试，熟练使用 JUnit5 生命周期注解与 Assertions 断言');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (12, 3, '2026-12-03', '2026-12-09', '目标 4', '学会结合 IDEA Coverage 覆盖率面板与 AI 补齐异常边界测试');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (13, 4, '2026-12-04', '2026-12-07', '目标 1', '读懂 HTTP 请求行/头/体与 200/400/401/404/405/500 状态码排查方向');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (14, 4, '2026-12-04', '2026-12-08', '目标 2', '熟练区分 @RequestParam、@RequestBody、@PathVariable、@DateTimeFormat');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (15, 4, '2026-12-04', '2026-12-09', '目标 3', '掌握 Controller → Service → Dao 单一职责三层架构拆分');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (16, 4, '2026-12-04', '2026-12-10', '目标 4', '讲清 IoC 与 DI 解耦本质及同类型多 Bean 冲突的 3 种解决方案');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (17, 5, '2026-12-05', '2026-12-08', '目标 1', '掌握一对多（在“多”的一方加外键字段）与多对多（建立中间表）建模');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (18, 5, '2026-12-05', '2026-12-09', '目标 2', '理解为什么互联网企业严禁使用物理 FOREIGN KEY 而采用逻辑外键');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (19, 5, '2026-12-05', '2026-12-10', '目标 3', '背熟 DQL 执行顺序与 WHERE / HAVING 本质区别');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (20, 5, '2026-12-05', '2026-12-11', '目标 4', '彻底搞懂为什么员工列表查询必须用 LEFT JOIN 而不能用 INNER JOIN');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (21, 6, '2026-12-06', '2026-12-09', '目标 1', '理解数据库连接池作用与 SpringBoot 默认池王 HikariCP 配置');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (22, 6, '2026-12-06', '2026-12-10', '目标 2', '能在面试中清晰对比 #{} 预编译占位符与 ${} 字符串拼接本质差异');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (23, 6, '2026-12-06', '2026-12-11', '目标 3', '掌握 map-underscore-to-camel-case 驼峰映射与 XML 同包同名三原则');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (24, 6, '2026-12-06', '2026-12-12', '目标 4', '熟练手写 <where>、<if>、<set>、<foreach> 四大动态 SQL 标签');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (25, 7, '2026-12-07', '2026-12-10', '目标 1', '掌握 RESTful 接口设计风格与 @RequestMapping 路径抽取复用');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (26, 7, '2026-12-07', '2026-12-11', '目标 2', '学会使用 Lombok @Slf4j 记录分级日志替代 System.out.println');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (27, 7, '2026-12-07', '2026-12-12', '目标 3', '掌握自定义 PageResult<T> 分页响应结构与 EmpQueryParam 查询 DTO');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (28, 7, '2026-12-07', '2026-12-13', '目标 4', '理解 PageHelper 基于 ThreadLocal + MyBatis 拦截器的底层分页原理');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (29, 8, '2026-12-08', '2026-12-11', '目标 1', '使用 @Options(useGeneratedKeys = true, keyProperty = "id") 获取刚插入的主键');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (30, 8, '2026-12-08', '2026-12-12', '目标 2', '讲透 @Transactional 为什么必须加 rollbackFor = Exception.class');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (31, 8, '2026-12-08', '2026-12-13', '目标 3', '掌握 Propagation.REQUIRES_NEW 实现“业务回滚但日志独立提交”');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (32, 8, '2026-12-08', '2026-12-14', '目标 4', '集成阿里云 OSS SDK 上传头像并用 @ConfigurationProperties 优雅解耦配置');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (33, 9, '2026-12-09', '2026-12-12', '目标 1', '掌握 MyBatis <resultMap> 与 <collection> 封装一对多嵌套集合回显');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (34, 9, '2026-12-09', '2026-12-13', '目标 2', '学会企业级处理一对多子表编辑的“先删旧、再插新”幂等套路');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (35, 9, '2026-12-09', '2026-12-14', '目标 3', '使用 @RestControllerAdvice 精准提取唯一键冲突信息友好提示前端');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (36, 9, '2026-12-09', '2026-12-15', '目标 4', '用 CASE WHEN 分组聚合 + Java Stream 组装 ECharts 图表 VO');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (37, 10, '2026-12-10', '2026-12-13', '目标 1', '对比讲清 Cookie、Session 与 JWT 令牌的优缺点及集群适用性');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (38, 10, '2026-12-10', '2026-12-14', '目标 2', '理解 JWT 三段式结构（Header.Payload.Signature）与签名验真机制');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (39, 10, '2026-12-10', '2026-12-15', '目标 3', '区分 Servlet Filter 与 Spring HandlerInterceptor 的执行时机差异');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (40, 10, '2026-12-10', '2026-12-16', '目标 4', '掌握 ThreadLocal（CurrentHolder）存取登录用户 ID 及 afterCompletion 清理铁律');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (41, 11, '2026-12-11', '2026-12-14', '目标 1', '理解 AOP 核心概念（连接点 JoinPoint、通知 Advice、切入点 Pointcut、切面 Aspect）');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (42, 11, '2026-12-11', '2026-12-15', '目标 2', '背熟 @Around、@Before、@AfterReturning、@AfterThrowing、@After 执行顺序');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (43, 11, '2026-12-11', '2026-12-16', '目标 3', '区分 execution 批量包路径匹配与 @annotation 自定义注解精准匹配');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (44, 11, '2026-12-11', '2026-12-17', '目标 4', '独立实现 @LogOperation + OperationLogAspect 将操作人、参数、耗时写入 operate_log');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (45, 12, '2026-12-12', '2026-12-15', '目标 1', '理解 Vite 工程标准分层目录（api / utils / router / views）');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (46, 12, '2026-12-12', '2026-12-16', '目标 2', '配置 vite.config.js 的 /api 反向代理解决本地联调跨域');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (47, 12, '2026-12-12', '2026-12-17', '目标 3', '独立手写 request.js 请求自动塞 Token 与响应 401 自动跳登录页');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (48, 12, '2026-12-12', '2026-12-18', '目标 4', '掌握 Vue Router children 嵌套路由实现左侧菜单切换右侧局部视图');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (49, 13, '2026-12-13', '2026-12-16', '目标 1', '使用 watch 侦听器将 daterange 数组自动拆解为 begin / end 字段');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (50, 13, '2026-12-13', '2026-12-17', '目标 2', '熟练运用 el-table #default="scope" 作用域插槽渲染字典文本与图片');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (51, 13, '2026-12-13', '2026-12-18', '目标 3', '避开 <el-upload> 不走 Axios 拦截器导致 401 的经典大坑');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (52, 13, '2026-12-13', '2026-12-19', '目标 4', '实现新增/编辑复用 Dialog 弹窗、表单 rules 校验与动态增减工作经历');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (53, 14, '2026-12-14', '2026-12-17', '目标 1', '掌握命令行参数、JVM 系统属性与内部配置文件的覆盖优先级');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (54, 14, '2026-12-14', '2026-12-18', '目标 2', '完整复述 @SpringBootApplication 实现开箱即用自动配置的底层流程');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (55, 14, '2026-12-14', '2026-12-19', '目标 3', '熟练运用 @ConditionalOnClass、@ConditionalOnMissingBean、@ConditionalOnProperty');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (56, 14, '2026-12-14', '2026-12-20', '目标 4', '按官方规范封装 aliyun-oss-spring-boot-starter 实现跨项目一键复用');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (57, 15, '2026-12-15', '2026-12-18', '目标 1', '掌握 Maven 继承（parent）与聚合（modules）重构多模块工程');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (58, 15, '2026-12-15', '2026-12-19', '目标 2', '区分 <dependencies> 直接引入与 <dependencyManagement> 锁定版本');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (59, 15, '2026-12-15', '2026-12-20', '目标 3', '掌握高频查询列索引优化、避免左模糊失效与 N+1 循环查库问题');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (60, 15, '2026-12-15', '2026-12-21', '目标 4', '理解引入 Redis 缓存读多写少数据与 @Async 异步写入审计日志的优化思路');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (61, 16, '2026-12-16', '2026-12-19', '目标 1', '熟练使用 tail -f、grep、ps -ef、netstat 排查线上服务状态与日志');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (62, 16, '2026-12-16', '2026-12-20', '目标 2', '吃透 Nginx try_files 防刷新 404 与 proxy_pass 末尾斜杠裁剪规则');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (63, 16, '2026-12-16', '2026-12-21', '目标 3', '理解 Docker 镜像、容器、数据卷挂载 -v 与自定义网络容器名互联');
INSERT IGNORE INTO note_checkpoint (id, note_id, start_date, review_date, topic, takeaway) VALUES (64, 16, '2026-12-16', '2026-12-22', '目标 4', '独立编写后端 Dockerfile 并完成 MySQL + SpringBoot + Nginx 容器编排上线');

INSERT IGNORE INTO study_plan (id, name, goal, begin_date, end_date, subject_id) VALUES (1, '第一关 · 最小闭环通关：脱离视频手写部门管理 CRUD', '独立建好 dept 表，盲写 Controller → Service → Mapper + Result 统一响应，用 Apifox 测通 5 个 RESTful 接口。', '2026-11-20', '2026-12-05', 2);
INSERT IGNORE INTO study_plan (id, name, goal, begin_date, end_date, subject_id) VALUES (2, '第二关 · 多表事务通关：攻克员工一对多保存与动态分页', '独立写出 LEFT JOIN + PageHelper 分页、<where><if> 动态查询、@Options 主键回填 + @Transactional 一对多新增与“先删后增”修改。', '2026-12-01', '2026-12-20', 4);
INSERT IGNORE INTO study_plan (id, name, goal, begin_date, end_date, subject_id) VALUES (3, '第三关 · 安全审计通关：串联 JWT + Interceptor + ThreadLocal + AOP', '登录签发 JWT，拦截器解析 empId 存入 CurrentHolder 并在 afterCompletion 清理，@LogOperation 环绕通知自动写 operate_log。', '2026-12-10', '2026-12-30', 5);
INSERT IGNORE INTO study_plan (id, name, goal, begin_date, end_date, subject_id) VALUES (4, '第四关 · 全栈上线通关：Vue3 联调打通并 Docker 容器化部署', '封装 request.js 双拦截器跑通前端员工页与头像上传，编写 Dockerfile 与 nginx.conf，在 Docker 自定义网络中一键启动全栈服务。', '2026-12-28', '2027-01-15', 8);

INSERT IGNORE INTO error_book (id, error_code, title, category, symptom, root_cause, solution, plan_id, review_count, mastery_score) VALUES (1, 'ERR-01', '[飞书专门收录] HTTP 406 Not Acceptable（后端没报错，前端/Apifox 却收不到 JSON）', 6, 'HTTP 406 Not Acceptable（后端没报错，前端/Apifox 却收不到 JSON）', 'Spring MVC 想把你返回的 Result 对象转成 JSON 字符串，结果发现 Result 类里没有 getCode()/getData() 方法，急得摔盘子拒发数据！', '检查 Result 类或实体类是否加了 Lombok @Data；如果加了还报 406，打开 IDEA Settings -> Build -> Compiler -> Annotation Processors，勾选 Enable annotation processing 后点击 Build -> Rebuild Project！', 1, 1, 10);
INSERT IGNORE INTO error_book (id, error_code, title, category, symptom, root_cause, solution, plan_id, review_count, mastery_score) VALUES (2, 'ERR-02', '[参数报错 400] HTTP 400 Bad Request / Failed to convert property value of type String to LocalDate', 1, 'HTTP 400 Bad Request / Failed to convert property value of type String to LocalDate', '前端传来的日期字符串格式（比如 "2024/10/01" 或空串）跟后端要求的 "yyyy-MM-dd" 对不上，或者批量删除 List<Integer> ids 忘了加 @RequestParam。', '1) 后端日期字段贴上 @DateTimeFormat(pattern = "yyyy-MM-dd")；2) 前端 el-date-picker 加上 value-format="YYYY-MM-DD"；3) 集合接参必须写 @RequestParam List<Integer> ids。', 1, 1, 10);
INSERT IGNORE INTO error_book (id, error_code, title, category, symptom, root_cause, solution, plan_id, review_count, mastery_score) VALUES (3, 'ERR-03', '[认证报错 401] 其他接口全正常，唯独 <el-upload> 上传员工头像报 401 Unauthorized', 1, '其他接口全正常，唯独 <el-upload> 上传员工头像报 401 Unauthorized', 'el-upload 是“外包闪送员”，自己发原生请求，根本不经过你写的 Axios request.js 请求拦截器，所以没带 token 被后端保安拦在门外了！', '在 <el-upload> 标签上显式加上请求头属性：:headers="{ token: token }"（token 从 localStorage 的 loginUser 中读取）。', 1, 1, 10);
INSERT IGNORE INTO error_book (id, error_code, title, category, symptom, root_cause, solution, plan_id, review_count, mastery_score) VALUES (4, 'ERR-04', '[MyBatis 高频坑] BindingException: Invalid bound statement (not found): com.itheima.mapper.EmpMapper.list', 2, 'BindingException: Invalid bound statement (not found): com.itheima.mapper.EmpMapper.list', 'Mapper 接口找不到对应的 XML SQL！90% 的新手在 resources 下新建 Directory 时敲了 "com.itheima.mapper"（建成了名字带点的一层文件夹）！', '1) 在 resources 下建 Directory 必须用斜杠分隔：com/itheima/mapper；2) 检查 XML 的 namespace 和 select id 是否与接口全名、方法名一字不差；3) 执行 mvn clean compile 刷新 target。', 2, 1, 10);
INSERT IGNORE INTO error_book (id, error_code, title, category, symptom, root_cause, solution, plan_id, review_count, mastery_score) VALUES (5, 'ERR-05', '[后端空指针 500] NullPointerException: Cannot invoke "...Service.list()" because "this.xxxService" is null', 3, 'NullPointerException: Cannot invoke "...Service.list()" because "this.xxxService" is null', '你在 Controller 里声明了 private EmpService empService; 却忘了贴 @Autowired（或者实现类忘了贴 @Service），容器根本没给你派厨师！', '检查调用方属性是否加了 @Autowired，被注入的 Service 实现类是否加了 @Service，Mapper 接口是否加了 @Mapper。', 1, 1, 10);
INSERT IGNORE INTO error_book (id, error_code, title, category, symptom, root_cause, solution, plan_id, review_count, mastery_score) VALUES (6, 'ERR-06', '[分页语法报错] SQLSyntaxErrorException: You have an error in your SQL syntax ... near "LIMIT 0, 10"', 2, 'SQLSyntaxErrorException: You have an error in your SQL syntax ... near "LIMIT 0, 10"', '你在 Mapper XML 的 SELECT 语句最后顺手写了个分号 ";"，PageHelper 在后面硬拼 LIMIT 变成了 "... DESC; LIMIT 0, 10"，SQL 当场断成两截报错！', '把所有配合 PageHelper 使用的 Mapper 查询语句末尾的分号 ";" 删掉！', 2, 1, 10);
INSERT IGNORE INTO error_book (id, error_code, title, category, symptom, root_cause, solution, plan_id, review_count, mastery_score) VALUES (7, 'ERR-07', '[Vue3 响应式坑] 在 <script setup> 里明明给 ref 变量赋了新值，页面表格却一点反应都没有', 4, '在 <script setup> 里明明给 ref 变量赋了新值，页面表格却一点反应都没有', '忘了拆快递盒！比如直接写了 empList = res.data，把智能响应盒整个扔掉换成了普通死数组。', '在 <script setup> 的 JS 代码里读写 ref 变量，永远记得加上 .value（即 empList.value = res.data）！', 4, 1, 10);
INSERT IGNORE INTO error_book (id, error_code, title, category, symptom, root_cause, solution, plan_id, review_count, mastery_score) VALUES (8, 'ERR-08', '[跨域报错 CORS] Access to XMLHttpRequest at "http://localhost:8080/depts" from origin "http://localhost:5173" has been blocked by CORS policy', 4, 'Access to XMLHttpRequest at "http://localhost:8080/depts" from origin "http://localhost:5173" has been blocked by CORS policy', '前端请求直接写了硬编码的 http://localhost:8080，没走 Vite 的 /api 代收驿站，被浏览器同源保安当场扣下！', '确认 request.js 的 baseURL 写的是 "/api"，且 vite.config.js 中已配置 server.proxy["/api"] 转发至 http://localhost:8080 并 rewrite 去掉 /api。', 4, 1, 10);
INSERT IGNORE INTO error_book (id, error_code, title, category, symptom, root_cause, solution, plan_id, review_count, mastery_score) VALUES (9, 'ERR-09', '[Nginx 线上 404] 本地联调全通，部署到 Nginx 后所有后端接口全报 404 或刷新页面报 404', 5, '本地联调全通，部署到 Nginx 后所有后端接口全报 404 或刷新页面报 404', '两个经典漏写：1) proxy_pass http://tlias-server:8080 末尾漏了斜杠 "/"，导致把 /api/depts 原样发给后端；2) Vue History 路由刷新时 Nginx 去找真实物理目录没找到。', '1) location ^~ /api/ 内必须写 proxy_pass http://tlias-server:8080/;（带末尾斜杠！）；2) location / 内加上 try_files $uri $uri/ /index.html;。', 4, 1, 10);
INSERT IGNORE INTO error_book (id, error_code, title, category, symptom, root_cause, solution, plan_id, review_count, mastery_score) VALUES (10, 'ERR-10', '[启动端口冲突] Web server failed to start. Port 8080 was already in use.', 1, 'Web server failed to start. Port 8080 was already in use.', '上一个 SpringBoot 进程没关干净，还霸占着 8080 端口。', '检查 IDEA Run 面板有没有已经亮绿点的旧启动项关掉它；或在终端执行 netstat -ano | findstr 8080 找到 PID 后 taskkill /F /PID <进程号>。', 1, 1, 10);

INSERT IGNORE INTO study_txn_log (id, operate_time, info) VALUES (1, CURRENT_TIMESTAMP, '系统已自动导入全部 8 阶段 / 16 章完整课程知识点与 10 大报错急救箱');
INSERT IGNORE INTO operate_log (id, operate_user_id, operate_time, class_name, method_name, method_params, return_value, cost_time) VALUES (1, 1, CURRENT_TIMESTAMP, 'com.mystudy.controller.StudyNoteController', 'initKnowledgeBase', '[16 Chapters Loaded]', 'Result(code=1, msg=success)', 24);
