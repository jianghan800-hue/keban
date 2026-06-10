<script setup>
import { ref } from 'vue'
import { Upload, Paperclip } from '@element-plus/icons-vue'

const form = ref({
  title: '',
  course: '',
  content: '',
  tags: [],
  attachments: []
})

const courses = ref([
  '数据结构',
  '高等数学',
  '人工智能导论',
  '计算机网络',
  '操作系统',
  '大学英语'
])

const availableTags = [
  '作业求助',
  '概念理解',
  '代码调试',
  '考试复习',
  '课程答疑',
  '其他'
]

const selectedTags = ref([])

const toggleTag = (tag) => {
  const index = selectedTags.value.indexOf(tag)
  if (index > -1) {
    selectedTags.value.splice(index, 1)
  } else {
    selectedTags.value.push(tag)
  }
}

// 附件上传
const handleFileUpload = (event) => {
  const files = event.target.files
  if (files.length > 0) {
    const maxSize = 50 * 1024 * 1024 // 50MB
    for (let i = 0; i < files.length; i++) {
      if (files[i].size > maxSize) {
        alert(`文件 ${files[i].name} 超过50MB限制`)
        return
      }
      form.value.attachments.push({
        name: files[i].name,
        size: files[i].size,
        type: files[i].type
      })
    }
  }
}

const removeAttachment = (index) => {
  form.value.attachments.splice(index, 1)
}

const formatFileSize = (bytes) => {
  if (bytes < 1024) return bytes + ' B'
  if (bytes < 1024 * 1024) return (bytes / 1024).toFixed(1) + ' KB'
  return (bytes / (1024 * 1024)).toFixed(1) + ' MB'
}

const handleSubmit = () => {
  if (!form.value.title || !form.value.course || !form.value.content) {
    alert('请填写完整信息')
    return
  }
  alert('求助发布成功！')
  form.value = { title: '', course: '', content: '', tags: [], attachments: [] }
  selectedTags.value = []
}
</script>

<template>
  <div class="publish-help-page">
    <div class="page-header">
      <h1>发布求助</h1>
      <p>有问题？向同学们求助吧</p>
    </div>

    <form class="help-form" @submit.prevent="handleSubmit">
      <div class="form-group">
        <label class="form-label">
          <span class="label-icon">📝</span>
          求助标题
        </label>
        <input 
          v-model="form.title" 
          type="text" 
          class="form-input" 
          placeholder="简洁描述你的问题"
        />
      </div>

      <div class="form-group">
        <label class="form-label">所属课程</label>
        <select v-model="form.course" class="form-select">
          <option value="">请选择课程</option>
          <option v-for="course in courses" :key="course" :value="course">
            {{ course }}
          </option>
        </select>
      </div>

      <div class="form-group">
        <label class="form-label">问题描述</label>
        <textarea 
          v-model="form.content" 
          class="form-textarea" 
          placeholder="详细描述你的问题，包括遇到的困难、尝试过的方法等..."
          rows="6"
        ></textarea>
      </div>

      <div class="form-group">
        <label class="form-label">添加标签</label>
        <div class="tags-container">
          <span 
            v-for="tag in availableTags" 
            :key="tag" 
            class="tag-item"
            :class="{ selected: selectedTags.includes(tag) }"
            @click="toggleTag(tag)"
          >
            {{ tag }}
          </span>
        </div>
        <p v-if="selectedTags.length > 0" class="selected-tags-text">
          已选择标签：{{ selectedTags.join(', ') }}
        </p>
      </div>

      <!-- 附件上传 -->
      <div class="form-group">
        <label class="form-label">
          <Paperclip class="label-icon" />
          添加附件（可选）
        </label>
        <div class="upload-area" @click="$refs.fileInput.click()">
          <Upload class="upload-icon" />
          <p class="upload-text">点击或拖拽文件到此处上传</p>
          <p class="upload-hint">支持 PDF、DOCX、PNG、JPG 格式，单个文件不超过 50MB</p>
          <input 
            ref="fileInput"
            type="file" 
            multiple 
            accept=".pdf,.docx,.doc,.png,.jpg,.jpeg"
            @change="handleFileUpload"
            style="display: none"
          />
        </div>
        <!-- 已上传文件列表 -->
        <div v-if="form.attachments.length > 0" class="attachment-list">
          <div 
            v-for="(file, index) in form.attachments" 
            :key="index" 
            class="attachment-item"
          >
            <span class="file-icon">📎</span>
            <span class="file-name">{{ file.name }}</span>
            <span class="file-size">{{ formatFileSize(file.size) }}</span>
            <button class="remove-btn" @click="removeAttachment(index)">×</button>
          </div>
        </div>
      </div>

      <div class="form-group">
        <div class="tips-box">
          <span class="tips-icon">💡</span>
          <p class="tips-text">请文明提问，尊重他人的时间和帮助。提问时请提供足够的上下文信息。</p>
        </div>
      </div>

      <div class="form-actions">
        <button type="button" class="btn btn-secondary">取消</button>
        <button type="submit" class="btn btn-primary">
          <span class="btn-icon">📤</span>
          发布求助
        </button>
      </div>
    </form>
  </div>
</template>

<style scoped>
.publish-help-page {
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

.help-form {
  background: white;
  border-radius: 16px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.04);
  padding: 24px;
}

.form-group {
  margin-bottom: 20px;
}

.form-label {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 14px;
  font-weight: 500;
  color: #374151;
  margin-bottom: 8px;
}

.label-icon {
  font-size: 14px;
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
  min-height: 120px;
}

.tags-container {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
}

.tag-item {
  padding: 8px 14px;
  background: #f3f4f6;
  border-radius: 20px;
  font-size: 13px;
  color: #4b5563;
  cursor: pointer;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.tag-item:hover {
  background: #e5e7eb;
}

.tag-item.selected {
  background: #1e3a5f;
  color: white;
}

.selected-tags-text {
  font-size: 13px;
  color: #6b7280;
  margin: 10px 0 0 0;
}

/* 附件上传 */
.upload-area {
  border: 2px dashed #e5e7eb;
  border-radius: 12px;
  padding: 32px;
  text-align: center;
  cursor: pointer;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.upload-area:hover {
  border-color: #3b82f6;
  background: #f8fafc;
}

.upload-icon {
  font-size: 32px;
  color: #9ca3af;
  margin-bottom: 8px;
}

.upload-text {
  font-size: 14px;
  color: #4b5563;
  margin: 8px 0 4px;
}

.upload-hint {
  font-size: 12px;
  color: #9ca3af;
  margin: 0;
}

.attachment-list {
  display: flex;
  flex-direction: column;
  gap: 8px;
  margin-top: 12px;
}

.attachment-item {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 10px 14px;
  background: #f9fafb;
  border-radius: 8px;
}

.file-icon {
  font-size: 16px;
}

.file-name {
  flex: 1;
  font-size: 13px;
  color: #1f2937;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.file-size {
  font-size: 12px;
  color: #6b7280;
}

.remove-btn {
  width: 24px;
  height: 24px;
  border-radius: 50%;
  border: none;
  background: #fee2e2;
  color: #dc2626;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 16px;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.remove-btn:hover {
  background: #dc2626;
  color: white;
}

.tips-box {
  display: flex;
  gap: 12px;
  padding: 14px;
  background: #fffbeb;
  border-radius: 10px;
}

.tips-icon {
  font-size: 18px;
  color: #d97706;
  flex-shrink: 0;
}

.tips-text {
  font-size: 13px;
  color: #92400e;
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
  background: #1e3a5f;
  color: white;
}

.btn-primary:hover {
  background: #2d4a6f;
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