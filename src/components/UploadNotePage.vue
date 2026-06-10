<script setup>
import { ref, computed } from 'vue'

const form = ref({
  title: '',
  course: '',
  customCourse: '',
  semester: '',
  noteType: '',
  scenario: '',
  allowComment: true,
  anonymous: false,
  description: ''
})

const uploadedFile = ref(null)
const filePreview = ref(null)
const showCustomCourse = ref(false)

const courses = ref([
  '数据结构',
  '高等数学',
  '人工智能导论',
  '计算机网络',
  '操作系统',
  '大学英语'
])

const semesters = [
  '2025-2026学年春季学期',
  '2024-2025学年秋季学期',
  '2024-2025学年春季学期',
  '2023-2024学年秋季学期'
]

const noteTypes = [
  { id: 'class', name: '课堂笔记' },
  { id: 'review', name: '复习提纲' },
  { id: 'exercise', name: '习题解答' },
  { id: 'lab', name: '实验报告' },
  { id: 'other', name: '其他' }
]

const scenarios = [
  { id: 'final', name: '期末冲刺' },
  { id: 'exam', name: '考研专项' },
  { id: 'bilingual', name: '双语对照' },
  { id: 'daily', name: '日常学习' }
]

const handleFileUpload = (event) => {
  const file = event.target.files[0]
  if (file) {
    uploadedFile.value = file
    
    if (file.type.startsWith('image/')) {
      const reader = new FileReader()
      reader.onload = (e) => {
        filePreview.value = e.target.result
      }
      reader.readAsDataURL(file)
    } else {
      filePreview.value = null
    }
  }
}

// 内容预览（模拟）
const contentPreview = computed(() => {
  if (!uploadedFile.value) return null
  const size = uploadedFile.value.size
  const pages = Math.floor(size / 50000) + 1 // 模拟页数
  const formulas = Math.floor(Math.random() * 50) + 10
  const examples = Math.floor(Math.random() * 10) + 2
  return `共${pages}页，含${formulas}个重点公式、${examples}道典型例题详解`
})

const handleSubmit = () => {
  if (!uploadedFile.value) {
    alert('请选择要上传的文件')
    return
  }
  if (!form.value.title) {
    alert('请填写笔记标题')
    return
  }
  if (!form.value.course && !form.value.customCourse) {
    alert('请选择或输入所属课程')
    return
  }
  
  const courseName = form.value.course || form.value.customCourse
  alert(`笔记「${form.value.title}」上传成功！`)
  
  form.value = { title: '', course: '', customCourse: '', semester: '', noteType: '', scenario: '', allowComment: true, anonymous: false, description: '' }
  uploadedFile.value = null
  filePreview.value = null
  showCustomCourse.value = false
}
</script>

<template>
  <div class="upload-note-page">
    <div class="page-header">
      <h1>上传笔记</h1>
      <p>分享你的学习笔记，帮助更多同学</p>
    </div>

    <form class="note-form" @submit.prevent="handleSubmit">
      <div class="form-group">
        <label class="form-label">上传文件</label>
        <div 
          class="upload-area"
          :class="{ hasFile: uploadedFile }"
        >
          <input 
            type="file" 
            id="file-upload"
            class="file-input"
            accept=".pdf,.doc,.docx,.txt,.jpg,.png"
            @change="handleFileUpload"
          />
          <label for="file-upload" class="upload-label">
            <div class="upload-icon">📁</div>
            <div class="upload-text">
              <span v-if="!uploadedFile">点击或拖拽上传文件</span>
              <span v-else>{{ uploadedFile.name }}</span>
            </div>
            <span class="upload-hint">支持 PDF、Word、图片等格式</span>
          </label>
          <div v-if="filePreview" class="file-preview">
            <img :src="filePreview" alt="预览" />
          </div>
        </div>
      </div>

      <div class="form-group">
        <label class="form-label">笔记标题</label>
        <input 
          v-model="form.title" 
          type="text" 
          class="form-input" 
          placeholder="简洁描述笔记内容"
        />
      </div>

      <div class="form-group">
        <label class="form-label">所属课程</label>
        <div class="course-select-wrapper">
          <select v-model="form.course" class="form-select" @change="showCustomCourse = form.course === 'other'">
            <option value="">请选择课程</option>
            <option v-for="course in courses" :key="course" :value="course">
              {{ course }}
            </option>
            <option value="other">其他（手动输入）</option>
          </select>
          <input 
            v-if="showCustomCourse || form.course === 'other'"
            v-model="form.customCourse"
            type="text"
            class="form-input custom-course-input"
            placeholder="请输入课程名称"
          />
        </div>
      </div>

      <div class="form-group">
        <label class="form-label">学期</label>
        <select v-model="form.semester" class="form-select">
          <option value="">请选择学期</option>
          <option v-for="sem in semesters" :key="sem" :value="sem">
            {{ sem }}
          </option>
        </select>
      </div>

      <div class="form-group">
        <label class="form-label">笔记类型</label>
        <div class="types-container">
          <span 
            v-for="type in noteTypes" 
            :key="type.id" 
            class="type-item"
            :class="{ selected: form.noteType === type.id }"
            @click="form.noteType = form.noteType === type.id ? '' : type.id"
          >
            {{ type.name }}
          </span>
        </div>
      </div>

      <div class="form-group">
        <label class="form-label">适用场景</label>
        <div class="types-container">
          <span 
            v-for="scene in scenarios" 
            :key="scene.id" 
            class="type-item"
            :class="{ selected: form.scenario === scene.id }"
            @click="form.scenario = form.scenario === scene.id ? '' : scene.id"
          >
            {{ scene.name }}
          </span>
        </div>
      </div>

      <div class="form-group">
        <label class="form-label">笔记描述</label>
        <textarea 
          v-model="form.description" 
          class="form-textarea" 
          placeholder="简单描述一下笔记的主要内容..."
          rows="4"
        ></textarea>
      </div>

      <!-- 内容预览 -->
      <div v-if="contentPreview" class="form-group">
        <label class="form-label">内容预览</label>
        <div class="content-preview">
          <span class="preview-icon">📄</span>
          <p class="preview-text">{{ contentPreview }}</p>
        </div>
      </div>

      <!-- 选项设置 -->
      <div class="form-group">
        <label class="form-label">选项设置</label>
        <div class="options-container">
          <label class="option-item">
            <input type="checkbox" v-model="form.allowComment" />
            <span>允许评论</span>
          </label>
          <label class="option-item">
            <input type="checkbox" v-model="form.anonymous" />
            <span>匿名上传</span>
          </label>
        </div>
      </div>

      <div class="form-group">
        <div class="tips-box">
          <span class="tips-icon"></span>
          <p class="tips-text">请确保上传的笔记内容合法合规，尊重知识产权。建议上传清晰、有价值的学习资料。</p>
        </div>
      </div>

      <div class="form-actions">
        <button type="button" class="btn btn-secondary">取消</button>
        <button type="submit" class="btn btn-primary">
          <span class="btn-icon">📤</span>
          上传笔记
        </button>
      </div>
    </form>
  </div>
</template>

<style scoped>
.upload-note-page {
  max-width: 700px;
  margin: 0 auto;
  padding: 0 24px;
}

.page-header {
  text-align: center;
  margin-bottom: 32px;
}

.page-header h1 {
  font-size: 28px;
  font-weight: 700;
  color: #1f2937;
  margin: 0 0 8px 0;
}

.page-header p {
  font-size: 15px;
  color: #6b7280;
  margin: 0;
}

.note-form {
  background: white;
  border-radius: 16px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.04);
  padding: 24px;
}

.form-group {
  margin-bottom: 20px;
}

.form-label {
  font-size: 14px;
  font-weight: 500;
  color: #374151;
  margin-bottom: 8px;
  display: block;
}

.upload-area {
  border: 2px dashed #d1d5db;
  border-radius: 12px;
  padding: 32px;
  text-align: center;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
  background: #f9fafb;
}

.upload-area:hover {
  border-color: #3b82f6;
  background: #eff6ff;
}

.upload-area.hasFile {
  border-color: #22c55e;
  background: rgba(34, 197, 94, 0.05);
}

.file-input {
  display: none;
}

.upload-label {
  cursor: pointer;
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.upload-icon {
  font-size: 40px;
}

.upload-text {
  font-size: 15px;
  font-weight: 500;
  color: #374151;
}

.upload-hint {
  font-size: 13px;
  color: #9ca3af;
}

.file-preview {
  margin-top: 16px;
}

.file-preview img {
  max-width: 100%;
  max-height: 200px;
  object-fit: contain;
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

.form-input,
.form-select,
.form-textarea {
  width: 100%;
  padding: 12px 16px;
  border: 1px solid #e5e7eb;
  border-radius: 10px;
  font-size: 14px;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
  box-sizing: border-box;
}

.form-input:focus,
.form-select:focus,
.form-textarea:focus {
  outline: none;
  border-color: #3b82f6;
  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);
}

.form-textarea {
  resize: vertical;
  min-height: 100px;
}

.types-container {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
}

.type-item {
  padding: 8px 16px;
  background: #f3f4f6;
  border-radius: 20px;
  font-size: 13px;
  color: #4b5563;
  cursor: pointer;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.type-item:hover {
  background: #e5e7eb;
}

.type-item.selected {
  background: #1e3a5f;
  color: white;
}

/* 课程选择 */
.course-select-wrapper {
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.custom-course-input {
  margin-top: 4px;
}

/* 内容预览 */
.content-preview {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 14px;
  background: #f0fdf4;
  border-radius: 10px;
}

.preview-icon {
  font-size: 24px;
  flex-shrink: 0;
}

.preview-text {
  font-size: 13px;
  color: #166534;
  margin: 0;
  line-height: 1.6;
}

/* 选项设置 */
.options-container {
  display: flex;
  gap: 24px;
}

.option-item {
  display: flex;
  align-items: center;
  gap: 8px;
  cursor: pointer;
  font-size: 14px;
  color: #374151;
}

.option-item input[type="checkbox"] {
  width: 18px;
  height: 18px;
  accent-color: #1e3a5f;
  cursor: pointer;
}

.tips-box {
  display: flex;
  gap: 12px;
  padding: 14px;
  background: #eff6ff;
  border-radius: 10px;
}

.tips-icon {
  font-size: 18px;
  color: #3b82f6;
  flex-shrink: 0;
}

.tips-text {
  font-size: 13px;
  color: #1d4ed8;
  margin: 0;
  line-height: 1.6;
}

.form-actions {
  display: flex;
  justify-content: flex-end;
  gap: 12px;
  margin-top: 24px;
}

.btn {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 12px 24px;
  border-radius: 10px;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
  border: none;
}

.btn-secondary {
  background: #f3f4f6;
  color: #4b5563;
}

.btn-secondary:hover {
  background: #e5e7eb;
}

.btn-primary {
  background: #22c55e;
  color: white;
}

.btn-primary:hover {
  background: #16a34a;
}

.btn-icon {
  font-size: 14px;
}

@media (max-width: 768px) {
  .page-header h1 {
    font-size: 24px;
  }
  
  .form-actions {
    flex-direction: column;
  }
  
  .btn {
    width: 100%;
    justify-content: center;
  }
}
</style>