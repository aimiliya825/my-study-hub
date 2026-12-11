<template>
  <div class="page-card">
    <div class="page-header">
      <div>
        <div class="page-title">学科专栏管理</div>
        <div class="page-sub">对应 Tlias 部门管理范式：RESTful 全流程 + 删除前逻辑外键校验（名下有笔记禁止误删）</div>
      </div>
      <el-button type="primary" icon="Plus" @click="openAdd">新增学科专栏</el-button>
    </div>

    <el-table :data="list" border stripe v-loading="loading">
      <el-table-column type="index" label="序号" width="70" align="center" />
      <el-table-column prop="name" label="学科专栏名称" min-width="180" />
      <el-table-column prop="description" label="专栏简介" min-width="280" show-overflow-tooltip />
      <el-table-column prop="updateTime" label="最后更新时间" width="180" />
      <el-table-column label="操作" width="180" align="center">
        <template #default="scope">
          <el-button type="primary" link @click="openEdit(scope.row.id)">编辑</el-button>
          <el-button type="danger" link @click="handleDelete(scope.row.id)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <!-- 共用新增/编辑弹窗 -->
    <el-dialog v-model="dialogVisible" :title="dialogTitle" width="460px">
      <el-form ref="formRef" :model="form" :rules="rules" label-width="95px">
        <el-form-item label="专栏名称" prop="name">
          <el-input v-model.trim="form.name" placeholder="如：SpringBoot3 后端核心" />
        </el-form-item>
        <el-form-item label="专栏简介" prop="description">
          <el-input v-model="form.description" type="textarea" :rows="3" placeholder="简述该专栏涵盖的知识内容" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="dialogVisible = false">取消</el-button>
        <el-button type="primary" @click="save">保存</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, onMounted, nextTick } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  listSubjectsApi,
  getSubjectApi,
  addSubjectApi,
  updateSubjectApi,
  deleteSubjectApi
} from '../api/subject'

const list = ref([])
const loading = ref(false)
const dialogVisible = ref(false)
const dialogTitle = ref('新增学科专栏')
const formRef = ref()
const form = ref({ id: null, name: '', description: '' })

const rules = {
  name: [
    { required: true, message: '学科名称不能为空', trigger: 'blur' },
    { min: 2, max: 30, message: '长度需在 2 到 30 个字符之间', trigger: 'blur' }
  ]
}

const fetchList = async () => {
  loading.value = true
  try {
    const res = await listSubjectsApi()
    if (res.code === 1) list.value = res.data || []
  } finally {
    loading.value = false
  }
}

const openAdd = () => {
  dialogTitle.value = '新增学科专栏'
  form.value = { id: null, name: '', description: '' }
  dialogVisible.value = true
  nextTick(() => formRef.value?.clearValidate())
}

const openEdit = async (id) => {
  dialogTitle.value = '编辑学科专栏'
  const res = await getSubjectApi(id)
  if (res.code === 1) {
    form.value = { ...res.data }
    dialogVisible.value = true
    nextTick(() => formRef.value?.clearValidate())
  }
}

const save = async () => {
  const valid = await formRef.value?.validate().catch(() => false)
  if (!valid) return

  const res = form.value.id ? await updateSubjectApi(form.value) : await addSubjectApi(form.value)
  if (res.code === 1) {
    ElMessage.success(form.value.id ? '修改成功' : '新增成功')
    dialogVisible.value = false
    fetchList()
  } else {
    ElMessage.error(res.msg || '保存失败')
  }
}

const handleDelete = async (id) => {
  await ElMessageBox.confirm('确认删除该学科专栏吗？（若名下存在笔记，后端将拦截保护）', '删除确认', {
    confirmButtonText: '确认删除',
    cancelButtonText: '取消',
    type: 'warning'
  }).catch(() => {
    throw new Error('cancel')
  })

  const res = await deleteSubjectApi(id)
  if (res.code === 1) {
    ElMessage.success('删除成功')
    fetchList()
  } else {
    ElMessage.error(res.msg || '删除失败')
  }
}

onMounted(fetchList)
</script>
