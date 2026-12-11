<template>
  <div class="page-card">
    <div class="page-header">
      <div>
        <div class="page-title">⚡ 全栈互动演练场（4 大核心模拟器）</div>
        <div class="page-sub">不动数据库也能可视化演练：全栈请求透视、MyBatis 动态 SQL 防注入、JWT/ThreadLocal/AOP 链路与 7 表 ER 模型</div>
      </div>
    </div>

    <el-tabs v-model="activeTab" type="border-card">
      <!-- Lab 1: 全栈请求透视仪 -->
      <el-tab-pane label="1. 全栈请求透视仪" name="sandbox">
        <div class="lab-grid">
          <div class="lab-panel">
            <div class="mini-header">
              <strong>🎓 模拟前端操作台</strong>
              <el-switch
                v-model="sb.loggedIn"
                active-text="携带合法 JWT"
                inactive-text="未登录(无Token)"
                inline-prompt
                style="--el-switch-on-color: #16a34a; --el-switch-off-color: #dc2626"
              />
            </div>

            <el-radio-group v-model="sb.subTab" size="small" style="margin: 12px 0">
              <el-radio-button value="emp">成员/员工分页 + 一对多保存</el-radio-button>
              <el-radio-button value="dept">部门/学科管理 (唯一约束 + 删除保护)</el-radio-button>
            </el-radio-group>

            <template v-if="sb.subTab === 'emp'">
              <div class="mini-row">
                <el-input v-model="sb.searchName" placeholder="姓名模糊查" size="small" style="width: 130px" />
                <el-select v-model="sb.searchGender" placeholder="全部性别" size="small" clearable style="width: 110px">
                  <el-option label="男 (1)" value="1" />
                  <el-option label="女 (2)" value="2" />
                </el-select>
                <el-button type="primary" size="small" @click="runQueryEmp">GET 分页查询</el-button>
              </div>
              <el-table :data="filteredEmps" size="small" border style="margin: 10px 0">
                <el-table-column prop="id" label="ID" width="50" />
                <el-table-column prop="name" label="姓名" width="90" />
                <el-table-column label="所属部门 (LEFT JOIN)" min-width="140">
                  <template #default="scope">
                    <el-tag :type="scope.row.deptId ? '' : 'warning'" size="small">{{ scope.row.deptName }}</el-tag>
                  </template>
                </el-table-column>
                <el-table-column prop="exprCount" label="履历数" width="70" />
              </el-table>

              <el-divider content-position="left">➕ 模拟一对多事务新增</el-divider>
              <div class="mini-row">
                <el-input v-model="sb.newEmpName" placeholder="新姓名" size="small" style="width: 100px" />
                <el-select v-model="sb.newEmpDept" size="small" style="width: 110px">
                  <el-option v-for="d in sb.depts" :key="d.id" :label="d.name" :value="d.id" />
                </el-select>
                <el-input v-model="sb.newEmpCompany" placeholder="过往经历" size="small" style="width: 120px" />
                <el-button type="success" size="small" @click="runAddEmp">POST 事务保存</el-button>
              </div>
            </template>

            <template v-else>
              <div class="mini-row" style="margin-bottom: 10px">
                <el-input v-model="sb.newDeptName" placeholder="输入唯一部门名" size="small" style="width: 170px" />
                <el-button type="primary" size="small" @click="runAddDept">POST 新增</el-button>
              </div>
              <el-alert type="info" :closable="false" style="margin-bottom: 10px" title="试试删除「教研部」触发 BusinessException 逻辑外键保护！" />
              <el-table :data="sb.depts" size="small" border>
                <el-table-column prop="id" label="ID" width="50" />
                <el-table-column prop="name" label="名称" />
                <el-table-column label="操作" width="80">
                  <template #default="scope">
                    <el-button type="danger" link size="small" @click="runDeleteDept(scope.row)">删除</el-button>
                  </template>
                </el-table-column>
              </el-table>
            </template>
          </div>

          <div class="lab-panel">
            <div class="mini-header">
              <strong>🔍 后端三层架构与 SQL 实时透视</strong>
              <el-tag :type="sb.trace.ok ? 'success' : 'danger'">{{ sb.trace.ok ? 'HTTP 200' : '拦截 / 异常' }}</el-tag>
            </div>
            <div class="trace-card" :class="sb.trace.ok ? 'ok' : 'err'">
              <div><strong>1. HTTP 请求：</strong><code>{{ sb.trace.method }} {{ sb.trace.url }}</code></div>
              <div><strong>2. 拦截器 & ThreadLocal：</strong>{{ sb.trace.interceptor }}</div>
              <div><strong>3. Service & 事务：</strong>{{ sb.trace.service }}</div>
              <div><strong>4. 线程清理：</strong>{{ sb.trace.clean }}</div>
            </div>
            <div class="dark-code">
              <div class="dark-code-hd">MyBatis 执行 SQL</div>
              <pre>{{ sb.trace.sql }}</pre>
            </div>
            <div class="dark-code">
              <div class="dark-code-hd">Controller 返回 Result JSON</div>
              <pre>{{ sb.trace.response }}</pre>
            </div>
          </div>
        </div>
      </el-tab-pane>

      <!-- Lab 2: MyBatis 动态 SQL 与防注入攻防 -->
      <el-tab-pane label="2. MyBatis 动态 SQL 与防注入" name="sql">
        <div class="lab-grid">
          <div class="lab-panel">
            <h4 style="margin-bottom: 12px">🎛 动态条件与占位符控制台</h4>
            <el-form label-position="top">
              <el-form-item label="姓名参数 (name) — 可测试 SQL 注入攻击串">
                <div class="mini-row" style="width: 100%">
                  <el-input v-model="sqlLab.name" placeholder="留空观察 <where> 自动消除多余 AND" style="flex: 1" />
                  <el-button type="danger" plain size="small" @click="sqlLab.name = `' OR '1'='1`">⚡ 填入注入攻击串</el-button>
                </div>
              </el-form-item>
              <el-form-item label="性别参数 (gender)">
                <el-select v-model="sqlLab.gender" clearable placeholder="不传（跳过该 <if>）" style="width: 100%">
                  <el-option label="男 (1)" value="1" />
                  <el-option label="女 (2)" value="2" />
                </el-select>
              </el-form-item>
              <el-form-item label="日期区间与参数绑定方式">
                <el-checkbox v-model="sqlLab.hasDate">携带 begin & end 日期区间</el-checkbox>
                <div style="margin-top: 10px">
                  <el-radio-group v-model="sqlLab.mode">
                    <el-radio-button value="safe">✅ #{ } 预编译占位符（安全）</el-radio-button>
                    <el-radio-button value="unsafe">🚨 ${ } 直接字符串拼接（高危）</el-radio-button>
                  </el-radio-group>
                </div>
              </el-form-item>
              <el-form-item label="<foreach> 批量删除勾选 ID">
                <el-checkbox-group v-model="sqlLab.batchIds">
                  <el-checkbox :value="1">ID=1</el-checkbox>
                  <el-checkbox :value="2">ID=2</el-checkbox>
                  <el-checkbox :value="3">ID=3</el-checkbox>
                  <el-checkbox :value="5">ID=5</el-checkbox>
                </el-checkbox-group>
              </el-form-item>
            </el-form>
          </div>

          <div class="lab-panel">
            <el-alert
              v-if="sqlInjectionTriggered"
              type="error"
              show-icon
              :closable="false"
              title="🚨 警报：SQL 注入已生效！${} 直接拼接导致 WHERE 条件恒为真，整张表数据泄露！"
              style="margin-bottom: 12px"
            />
            <el-alert
              v-else
              type="success"
              show-icon
              :closable="false"
              :title="sqlLab.mode === 'safe' ? '✅ 安全：#{} 编译为 PreparedStatement ? 占位符，输入串仅作为普通文本值！' : '⚠️ 当前处于高危 ${} 模式，点击左侧「填入注入攻击串」观察灾难后果'"
              style="margin-bottom: 12px"
            />

            <div class="dark-code">
              <div class="dark-code-hd">实时生成的动态查询 SQL（&lt;where&gt; + &lt;if&gt;）</div>
              <pre>{{ generatedSelectSql }}</pre>
            </div>
            <div class="dark-code">
              <div class="dark-code-hd">实时生成的批量删除 SQL（&lt;foreach&gt;）</div>
              <pre>{{ generatedBatchSql }}</pre>
            </div>
          </div>
        </div>
      </el-tab-pane>

      <!-- Lab 3: JWT + 拦截器 + ThreadLocal + AOP 全链路 -->
      <el-tab-pane label="3. JWT + 拦截器 + ThreadLocal + AOP 流水线" name="pipeline">
        <div style="margin-bottom: 14px; display: flex; flex-wrap: wrap; gap: 8px">
          <el-button
            v-for="(sc, idx) in pipelineScenarios"
            :key="idx"
            :type="activeScenarioIdx === idx ? 'primary' : ''"
            @click="activeScenarioIdx = idx"
          >
            {{ sc.label }}
          </el-button>
        </div>

        <el-alert :title="currentScenario.desc" type="info" :closable="false" style="margin-bottom: 16px" />

        <el-timeline>
          <el-timeline-item
            v-for="(node, idx) in currentScenario.nodes"
            :key="idx"
            :type="node.state === 'pass' ? 'success' : node.state === 'block' ? 'danger' : 'info'"
            :hollow="node.state === 'skip'"
            size="large"
          >
            <div class="pipe-node" :class="node.state">
              <div class="pipe-head">
                <strong>{{ node.name }}</strong>
                <el-tag :type="node.state === 'pass' ? 'success' : node.state === 'block' ? 'danger' : 'info'" size="small">
                  {{ node.state === 'pass' ? '通过执行' : node.state === 'block' ? '拦截阻断' : '跳过' }}
                </el-tag>
              </div>
              <p>{{ node.detail }}</p>
            </div>
          </el-timeline-item>
        </el-timeline>
      </el-tab-pane>

      <!-- Lab 4: 7 表 ER 模型与 DDL 浏览器 -->
      <el-tab-pane label="4. 7 张核心表 ER 模型与 DDL" name="db">
        <div style="display: flex; flex-wrap: wrap; gap: 8px; margin-bottom: 14px">
          <el-button
            v-for="(tbl, idx) in academyData.dbTables"
            :key="tbl.name"
            :type="activeTableIdx === idx ? 'primary' : ''"
            @click="activeTableIdx = idx"
          >
            {{ tbl.name }}（{{ tbl.cnName }}）
          </el-button>
        </div>

        <el-alert :title="`表关系说明：${activeTable.rel}`" type="info" :closable="false" style="margin-bottom: 14px" />

        <el-table :data="activeTable.columns" border stripe size="small" style="margin-bottom: 16px">
          <el-table-column label="字段名" width="180"><template #default="s"><code>{{ s.row[0] }}</code></template></el-table-column>
          <el-table-column label="类型" width="150"><template #default="s">{{ s.row[1] }}</template></el-table-column>
          <el-table-column label="约束/规范" width="160"><template #default="s"><el-tag size="small" effect="plain">{{ s.row[2] }}</el-tag></template></el-table-column>
          <el-table-column label="业务含义"><template #default="s">{{ s.row[3] }}</template></el-table-column>
        </el-table>

        <div class="lab-grid">
          <div class="dark-code">
            <div class="dark-code-hd">
              <span>MySQL 8 建表 DDL</span>
              <el-button size="small" type="primary" link @click="copyText(activeTable.ddl)">复制 DDL</el-button>
            </div>
            <pre>{{ activeTable.ddl }}</pre>
          </div>
          <div class="dark-code">
            <div class="dark-code-hd">
              <span>高频核心查询 SQL</span>
              <el-button size="small" type="primary" link @click="copyText(activeTable.sampleSql)">复制 SQL</el-button>
            </div>
            <pre>{{ activeTable.sampleSql }}</pre>
          </div>
        </div>
      </el-tab-pane>
    </el-tabs>
  </div>
</template>

<script setup>
import { ref, computed } from 'vue'
import { ElMessage } from 'element-plus'
import { academyData } from '../data/academyData'

const activeTab = ref('sandbox')

// Lab 1 State
const sb = ref({
  loggedIn: true,
  subTab: 'emp',
  searchName: '',
  searchGender: '',
  depts: [
    { id: 1, name: '学工部' },
    { id: 2, name: '教研部' },
    { id: 3, name: '咨询部' }
  ],
  emps: [
    { id: 1, name: '令狐冲', gender: 1, deptId: 2, deptName: '教研部', exprCount: 2 },
    { id: 2, name: '任盈盈', gender: 2, deptId: 1, deptName: '学工部', exprCount: 1 },
    { id: 3, name: '风清扬', gender: 1, deptId: null, deptName: 'NULL (LEFT JOIN保留)', exprCount: 3 }
  ],
  newDeptName: '',
  newEmpName: '郭靖',
  newEmpDept: 2,
  newEmpCompany: '黑马研究院',
  trace: {
    ok: true,
    method: 'GET',
    url: '/api/emps?page=1&pageSize=10',
    interceptor: '✅ Token 验签通过 → CurrentHolder.setCurrentId(1)',
    service: 'PageHelper.startPage(1, 10) 开启线程分页拦截',
    sql: 'SELECT e.*, d.name deptName FROM emp e LEFT JOIN dept d ON e.dept_id = d.id ORDER BY e.update_time DESC LIMIT 0, 10',
    response: '{ "code": 1, "msg": "success", "data": { "total": 3, "rows": [...] } }',
    clean: 'afterCompletion() → CurrentHolder.remove() 已清理线程变量'
  }
})

const filteredEmps = computed(() =>
  sb.value.emps.filter((e) => {
    const okName = !sb.value.searchName || e.name.includes(sb.value.searchName)
    const okGender = !sb.value.searchGender || String(e.gender) === String(sb.value.searchGender)
    return okName && okGender
  })
)

const blockIfNotLoggedIn = (method, url) => {
  if (sb.value.loggedIn) return false
  sb.value.trace = {
    ok: false,
    method,
    url,
    interceptor: '❌ TokenInterceptor 拦截：请求头缺失 token → 直接响应 HTTP 401！',
    service: '未进入 Controller / Service',
    sql: '-- 已被安全拦截器阻断，未执行任何数据库查询',
    response: 'HTTP 401 Unauthorized → 前端 request.js 自动跳转 /login',
    clean: '无需清理 ThreadLocal'
  }
  return true
}

const runQueryEmp = () => {
  const url = `/api/emps?name=${sb.value.searchName}&gender=${sb.value.searchGender}&page=1&pageSize=10`
  if (blockIfNotLoggedIn('GET', url)) return
  const conds = []
  if (sb.value.searchName) conds.push(`e.name LIKE CONCAT('%', '${sb.value.searchName}', '%')`)
  if (sb.value.searchGender) conds.push(`e.gender = ${sb.value.searchGender}`)
  const where = conds.length ? `\nWHERE ${conds.join(' AND ')}` : ''
  sb.value.trace = {
    ok: true,
    method: 'GET',
    url,
    interceptor: '✅ JWT 验签成功 → CurrentHolder.setCurrentId(1)',
    service: 'PageHelper.startPage(1, 10) → 执行动态条件 LEFT JOIN',
    sql: `SELECT e.*, d.name deptName FROM emp e LEFT JOIN dept d ON e.dept_id = d.id${where}\nORDER BY e.update_time DESC LIMIT 0, 10`,
    response: `{ "code": 1, "data": { "total": ${filteredEmps.value.length}, "rows": [...] } }`,
    clean: 'afterCompletion() → CurrentHolder.remove() 完成清理'
  }
}

const runAddEmp = () => {
  if (blockIfNotLoggedIn('POST', '/api/emps')) return
  const name = sb.value.newEmpName.trim() || '新极客'
  const dept = sb.value.depts.find((d) => d.id === sb.value.newEmpDept)
  const newId = sb.value.emps.length + 1
  sb.value.emps.push({ id: newId, name, gender: 1, deptId: dept?.id || null, deptName: dept?.name || 'NULL', exprCount: 1 })
  sb.value.trace = {
    ok: true,
    method: 'POST',
    url: '/api/emps',
    interceptor: '✅ JWT 验签成功 + @LogOperation 开启 AOP 计时',
    service: '@Transactional(rollbackFor=Exception.class) → 主表回填 ID=' + newId + ' → 批量插子表 → REQUIRES_NEW 写日志',
    sql: `INSERT INTO emp(name, dept_id) VALUES ('${name}', ${dept?.id || 'NULL'}); -- @Options 回填 id=${newId}\nINSERT INTO emp_expr(emp_id, company) VALUES (${newId}, '${sb.value.newEmpCompany}');\nINSERT INTO emp_log(info) VALUES ('独立新事务追踪日志');`,
    response: '{ "code": 1, "msg": "success" }',
    clean: 'AOP 写入 operate_log → afterCompletion() 清理 CurrentHolder'
  }
}

const runAddDept = () => {
  if (blockIfNotLoggedIn('POST', '/api/depts')) return
  const name = sb.value.newDeptName.trim()
  if (!name) return ElMessage.warning('请输入部门名称')
  if (sb.value.depts.some((d) => d.name === name)) {
    sb.value.trace = {
      ok: false,
      method: 'POST',
      url: '/api/depts',
      interceptor: '✅ JWT 验签通过',
      service: 'MySQL UNIQUE 约束触发 DuplicateKeyException → GlobalExceptionHandler 捕获！',
      sql: `INSERT INTO dept(name) VALUES ('${name}') -- ERROR 1062 Duplicate entry`,
      response: `{ "code": 0, "msg": "'${name}' 已存在，请勿重复录入！" }`,
      clean: 'afterCompletion() 清理 ThreadLocal'
    }
    return
  }
  const id = Math.max(...sb.value.depts.map((d) => d.id)) + 1
  sb.value.depts.push({ id, name })
  sb.value.newDeptName = ''
  sb.value.trace = {
    ok: true,
    method: 'POST',
    url: '/api/depts',
    interceptor: '✅ JWT 验签通过 + @LogOperation AOP 切面监控',
    service: '补全 createTime/updateTime 并入库',
    sql: `INSERT INTO dept(name, create_time, update_time) VALUES ('${name}', NOW(), NOW())`,
    response: '{ "code": 1, "msg": "success" }',
    clean: 'AOP 落库 + CurrentHolder.remove()'
  }
}

const runDeleteDept = (dept) => {
  if (blockIfNotLoggedIn('DELETE', `/api/depts?id=${dept.id}`)) return
  const hasEmp = sb.value.emps.some((e) => e.deptId === dept.id)
  if (hasEmp) {
    sb.value.trace = {
      ok: false,
      method: 'DELETE',
      url: `/api/depts?id=${dept.id}`,
      interceptor: '✅ JWT 验签通过',
      service: '逻辑外键保护：查出该部门下有在职员工，抛出 BusinessException！',
      sql: `SELECT COUNT(*) FROM emp WHERE dept_id = ${dept.id} -- 返回 > 0，终止删除！`,
      response: `{ "code": 0, "msg": "对不起，【${dept.name}】下还有员工，不能直接删除！" }`,
      clean: 'afterCompletion() 清理 ThreadLocal'
    }
    return
  }
  sb.value.depts = sb.value.depts.filter((d) => d.id !== dept.id)
  sb.value.trace = {
    ok: true,
    method: 'DELETE',
    url: `/api/depts?id=${dept.id}`,
    interceptor: '✅ JWT 验签通过 + @LogOperation',
    service: '下属员工数为 0，安全执行删除',
    sql: `DELETE FROM dept WHERE id = ${dept.id}`,
    response: '{ "code": 1, "msg": "success" }',
    clean: 'AOP 写入 operate_log + CurrentHolder.remove()'
  }
}

// Lab 2 State
const sqlLab = ref({ name: '张', gender: '1', hasDate: true, mode: 'safe', batchIds: [1, 3, 5] })
const sqlInjectionTriggered = computed(() => sqlLab.value.mode === 'unsafe' && sqlLab.value.name.includes("'"))
const generatedSelectSql = computed(() => {
  const clauses = []
  const params = []
  if (sqlLab.value.name.trim()) {
    if (sqlLab.value.mode === 'safe') {
      clauses.push(`e.name LIKE CONCAT('%', ?, '%')`)
      params.push(`"${sqlLab.value.name.trim()}"`)
    } else {
      clauses.push(`e.name LIKE '%${sqlLab.value.name.trim()}%'`)
    }
  }
  if (sqlLab.value.gender) {
    clauses.push(sqlLab.value.mode === 'safe' ? `e.gender = ?` : `e.gender = ${sqlLab.value.gender}`)
    if (sqlLab.value.mode === 'safe') params.push(sqlLab.value.gender)
  }
  if (sqlLab.value.hasDate) {
    clauses.push(sqlLab.value.mode === 'safe' ? `e.entry_date BETWEEN ? AND ?` : `e.entry_date BETWEEN '2023-01-01' AND '2026-12-31'`)
    if (sqlLab.value.mode === 'safe') params.push(`"2023-01-01"`, `"2026-12-31"`)
  }
  const where = clauses.length ? `\nWHERE ${clauses.join('\n  AND ')}` : '\n-- 所有 <if> 均不成立，<where> 标签自动不生成 WHERE！'
  const paramLine = params.length ? `\n-- PreparedStatement Parameters: ${params.join(', ')}` : ''
  return `SELECT e.*, d.name AS dept_name\nFROM emp e LEFT JOIN dept d ON e.dept_id = d.id${where}\nORDER BY e.update_time DESC${paramLine}`
})

const generatedBatchSql = computed(() => {
  if (!sqlLab.value.batchIds.length) return '-- 未勾选任何 ID，前端应禁用删除按钮防止空 IN () 语法报错！'
  return `DELETE FROM emp WHERE id IN (${sqlLab.value.batchIds.map(() => '?').join(', ')})\n-- Parameters: ${sqlLab.value.batchIds.join(', ')}`
})

// Lab 3 State
const activeScenarioIdx = ref(3)
const pipelineScenarios = [
  {
    label: '① POST /login 登录签发令牌',
    desc: '白名单放行路径：不校验旧 Token，核对账密后签发包含 userId 的 JWT 令牌',
    nodes: [
      { name: '1. Vue3 Axios 发起登录', detail: 'POST /api/login {"username":"admin","password":"***"}', state: 'pass' },
      { name: '2. Vite / Nginx 反向代理', detail: '剥离 /api 前缀 → 转发至后端 /login', state: 'pass' },
      { name: '3. TokenInterceptor.preHandle()', detail: '命中 excludePathPatterns("/login") 白名单直接放行！', state: 'pass' },
      { name: '4. LoginController -> AuthService', detail: '核对账密成功，调用 JwtUtils.generateToken({id:1})', state: 'pass' },
      { name: '5. AOP @LogOperation 切面', detail: '登录接口未标注 @LogOperation，跳过切面增强', state: 'skip' },
      { name: '6. 前端缓存令牌', detail: '将 {id, username, token} 存入 localStorage.loginUser', state: 'pass' }
    ]
  },
  {
    label: '② 未登录无 Token 访问受保护接口',
    desc: '安全阻断：未携带请求头 token，在拦截器层直接打回 HTTP 401',
    nodes: [
      { name: '1. 发起业务请求（无 token 头）', detail: 'GET /api/notes (Header 中缺少 token)', state: 'pass' },
      { name: '2. TokenInterceptor.preHandle()', detail: '检测到 token 为空 → response.setStatus(401) 并 return false！', state: 'block' },
      { name: '3. Controller / Service / Mapper', detail: '已被阻断，后端业务代码与 SQL 完全不会执行', state: 'skip' },
      { name: '4. 前端 request.js 响应拦截器', detail: '捕获 401 状态码，弹窗提示并 router.push("/login")', state: 'block' }
    ]
  },
  {
    label: '③ JWT 令牌被篡改或过期',
    desc: '数字签名防伪：Payload 被改动 1 个字符，HMAC-SHA256 验签立即抛异常',
    nodes: [
      { name: '1. 携带伪造/过期 Token 请求', detail: 'Header[token]: eyJhbGci...篡改载荷...xyz', state: 'pass' },
      { name: '2. JwtUtils.parseToken(token)', detail: '抛出 SignatureException / ExpiredJwtException → 响应 401！', state: 'block' },
      { name: '3. 后端业务与数据库', detail: '拒绝执行任何读写操作，保障数据安全', state: 'skip' }
    ]
  },
  {
    label: '④ 合法 Token 增删改 + AOP 审计日志闭环',
    desc: '完整企业级闭环：JWT 验签 → ThreadLocal 绑定 ID → AOP 环绕计时落库 → 线程变量清理',
    nodes: [
      { name: '1. Axios 请求拦截器自动挂载 token', detail: 'POST /api/subjects {"name":"分布式架构"} + Header[token]', state: 'pass' },
      { name: '2. TokenInterceptor.preHandle()', detail: 'JWT 解析出 userId=1 → CurrentHolder.setCurrentId(1)', state: 'pass' },
      { name: '3. OperationLogAspect (@Around 前置)', detail: '命中 @LogOperation，记录起始毫秒时间戳 start', state: 'pass' },
      { name: '4. Controller 目标业务执行', detail: 'pjp.proceed() 执行入库并返回 Result.success()', state: 'pass' },
      { name: '5. OperationLogAspect (@Around 后置)', detail: '从 CurrentHolder 拿到操作人 ID=1，连同耗时写入 operate_log 表！', state: 'pass' },
      { name: '6. TokenInterceptor.afterCompletion()', detail: '执行 CurrentHolder.remove() 清空 ThreadLocal，彻底防内存泄漏与串号！', state: 'pass' }
    ]
  }
]
const currentScenario = computed(() => pipelineScenarios[activeScenarioIdx.value])

// Lab 4 State
const activeTableIdx = ref(1)
const activeTable = computed(() => academyData.dbTables[activeTableIdx.value] || academyData.dbTables[0])

const copyText = async (txt) => {
  await navigator.clipboard.writeText(txt)
  ElMessage.success('已复制到剪贴板')
}
</script>

<style scoped>
.lab-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(360px, 1fr));
  gap: 16px;
}

.lab-panel {
  border: 1px solid #e2e8f0;
  border-radius: 10px;
  padding: 16px;
  background: #f8fafc;
}

.mini-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 10px;
}

.mini-row {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
  align-items: center;
}

.trace-card {
  padding: 12px 14px;
  border-radius: 8px;
  font-size: 13px;
  line-height: 1.8;
  margin-bottom: 12px;
  background: #ffffff;
  border-left: 4px solid #16a34a;
}

.trace-card.err {
  border-left-color: #dc2626;
  background: #fef2f2;
}

.dark-code {
  background: #0f172a;
  color: #e2e8f0;
  border-radius: 8px;
  overflow: hidden;
  margin-bottom: 12px;
}

.dark-code-hd {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 6px 12px;
  background: #1e293b;
  color: #94a3b8;
  font-size: 12px;
  font-weight: 600;
}

.dark-code pre {
  margin: 0;
  padding: 12px;
  font-family: Consolas, Monaco, monospace;
  font-size: 12.5px;
  white-space: pre-wrap;
  word-break: break-all;
}

.pipe-node {
  background: #f8fafc;
  border: 1px solid #e2e8f0;
  border-radius: 8px;
  padding: 10px 14px;
}

.pipe-node.block {
  background: #fef2f2;
  border-color: #fecaca;
}

.pipe-head {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 4px;
}

.pipe-node p {
  font-size: 13px;
  color: #475569;
}
</style>
