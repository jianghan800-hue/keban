<script setup>
import { ref, computed } from 'vue'
import { User, Download, Star } from '@element-plus/icons-vue'

const note = ref({
  id: 1,
  title: '数据结构 - 栈与队列详解',
  course: '数据结构',
  author: '李华',
  authorAvatar: '',
  time: '2024-03-15',
  downloads: 234,
  likes: 89,
  isLiked: false,
  isBookmarked: false,
  semester: '2024-2025学年秋季学期',
  noteType: '课堂笔记',
  scenario: '期末冲刺',
  content: `## 栈（Stack）

### 1. 栈的定义

栈是一种特殊的线性表，只允许在一端进行插入和删除操作。这一端被称为栈顶（top），另一端被称为栈底（bottom）。

### 2. 栈的特点

- **后进先出（LIFO）**: 最后插入的元素最先被删除
- **操作受限**: 只能在栈顶进行操作

### 3. 栈的基本操作

\`\`\`java
// 入栈
public void push(E item) {
    // 将元素压入栈顶
}

// 出栈
public E pop() {
    // 删除并返回栈顶元素
}

// 查看栈顶元素
public E peek() {
    // 返回栈顶元素但不删除
}

// 判断栈是否为空
public boolean isEmpty() {
    // 返回栈是否为空
}
\`\`\`

## 队列（Queue）

### 1. 队列的定义

队列是一种特殊的线性表，只允许在一端进行插入操作，在另一端进行删除操作。

### 2. 队列的特点

- **先进先出（FIFO）**: 最先插入的元素最先被删除
- **操作受限**: 插入在队尾，删除在队头

### 3. 队列的基本操作

\`\`\`java
// 入队
public boolean offer(E item) {
    // 将元素添加到队尾
}

// 出队
public E poll() {
    // 删除并返回队头元素
}

// 查看队头元素
public E peek() {
    // 返回队头元素但不删除
}
\`\`\`

## 总结

栈和队列都是操作受限的线性表，分别遵循LIFO和FIFO原则。在实际应用中，栈常用于表达式求值、递归调用等场景，而队列常用于任务调度、消息传递等场景。`,
  comments: [
    { id: 1, user: '王同学', avatar: '', content: '讲得很清楚，感谢分享！', time: '2024-03-16', likes: 5, isLiked: false },
    { id: 2, user: '张同学', avatar: '', content: '请问栈和队列在实际项目中有哪些应用场景？', time: '2024-03-16', likes: 2, isLiked: false },
    { id: 3, user: '李华', avatar: '', content: '栈常用于括号匹配、函数调用栈等；队列常用于消息队列、任务排队等场景。', time: '2024-03-16', likes: 8, isLiked: false, isAuthor: true }
  ],
  commentInput: ''
})

// PDF阅读器相关
const showPdfReader = ref(false)
const pdfPages = ref(12)
const currentPage = ref(1)
const pdfZoom = ref(100)

const handleDownload = () => {
  note.value.downloads += 1
  alert('笔记下载成功！')
}

const handleLike = () => {
  note.value.isLiked = !note.value.isLiked
  note.value.likes += note.value.isLiked ? 1 : -1
}

const handleBookmark = () => {
  note.value.isBookmarked = !note.value.isBookmarked
}

const togglePdfReader = () => {
  showPdfReader.value = !showPdfReader.value
}

const prevPage = () => {
  if (currentPage.value > 1) {
    currentPage.value -= 1
  }
}

const nextPage = () => {
  if (currentPage.value < pdfPages.value) {
    currentPage.value += 1
  }
}

const zoomIn = () => {
  if (pdfZoom.value < 200) {
    pdfZoom.value += 25
  }
}

const zoomOut = () => {
  if (pdfZoom.value > 50) {
    pdfZoom.value -= 25
  }
}

const likeComment = (commentId) => {
  const comment = note.value.comments.find(c => c.id === commentId)
  if (comment) {
    comment.isLiked = !comment.isLiked
    comment.likes += comment.isLiked ? 1 : -1
  }
}

const submitComment = () => {
  if (note.value.commentInput.trim()) {
    note.value.comments.push({
      id: Date.now(),
      user: '我',
      avatar: '',
      content: note.value.commentInput,
      time: '刚刚',
      likes: 0,
      isLiked: false
    })
    note.value.commentInput = ''
  }
}

// 下载统计
const downloadStats = computed(() => {
  return [
    { label: '总下载', value: note.value.downloads, icon: '📥' },
    { label: '总点赞', value: note.value.likes, icon: '👍' },
    { label: '总评论', value: note.value.comments.length, icon: '💬' }
  ]
})
</script>

<template>
  <div class="note-detail-page">
    <div class="note-header">
      <div class="note-meta">
        <span class="course-tag">{{ note.course }}</span>
        <span class="publish-time">
          <span class="time-icon">📅</span>
          {{ note.time }}
        </span>
      </div>
      <h1 class="note-title">{{ note.title }}</h1>
      <div class="author-info">
        <div class="author-avatar">
          <User class="avatar-icon" />
        </div>
        <span class="author-name">{{ note.author }}</span>
      </div>
    </div>

    <!-- 笔记元数据 -->
    <div class="note-metadata">
      <div class="metadata-item">
        <span class="metadata-label">学期</span>
        <span class="metadata-value">{{ note.semester }}</span>
      </div>
      <div class="metadata-item">
        <span class="metadata-label">类型</span>
        <span class="metadata-value type-tag">{{ note.noteType }}</span>
      </div>
      <div class="metadata-item">
        <span class="metadata-label">场景</span>
        <span class="metadata-value scenario-tag">{{ note.scenario }}</span>
      </div>
    </div>

    <div class="note-actions">
      <button class="action-btn" @click="handleLike">
        <Star class="action-icon" :class="{ liked: note.isLiked }" />
        <span>{{ note.likes }}</span>
      </button>
      <button class="action-btn" @click="handleDownload">
        <Download class="action-icon" />
        <span>{{ note.downloads }}</span>
      </button>
      <button class="action-btn" @click="handleBookmark">
        <span class="action-icon" :class="{ bookmarked: note.isBookmarked }">📖</span>
        <span>{{ note.isBookmarked ? '已收藏' : '收藏' }}</span>
      </button>
      <button class="action-btn" @click="togglePdfReader">
        <span class="action-icon">📄</span>
        <span>{{ showPdfReader ? '隐藏预览' : 'PDF预览' }}</span>
      </button>
      <button class="action-btn">
        <span class="action-icon">🔗</span>
        <span>分享</span>
      </button>
    </div>

    <!-- PDF阅读器 -->
    <div v-if="showPdfReader" class="pdf-reader">
      <div class="pdf-toolbar">
        <div class="toolbar-left">
          <button class="toolbar-btn" @click="zoomOut" :disabled="pdfZoom <= 50">➖</button>
          <span class="zoom-level">{{ pdfZoom }}%</span>
          <button class="toolbar-btn" @click="zoomIn" :disabled="pdfZoom >= 200">➕</button>
        </div>
        <div class="toolbar-center">
          <button class="toolbar-btn" @click="prevPage" :disabled="currentPage <= 1">◀</button>
          <span class="page-info">第 {{ currentPage }} / {{ pdfPages }} 页</span>
          <button class="toolbar-btn" @click="nextPage" :disabled="currentPage >= pdfPages">▶</button>
        </div>
        <div class="toolbar-right">
          <button class="toolbar-btn download-btn" @click="handleDownload">
            <Download class="btn-icon" />
            下载完整PDF
          </button>
        </div>
      </div>
      <div class="pdf-content" :style="{ transform: `scale(${pdfZoom / 100})` }">
        <div class="pdf-page">
          <h3>第 {{ currentPage }} 页预览</h3>
          <p>这里是笔记内容的PDF预览区域</p>
          <div class="pdf-placeholder">
            <span class="placeholder-icon">📄</span>
            <p>PDF内容预览</p>
            <p class="placeholder-hint">共 {{ pdfPages }} 页，含重点公式和例题详解</p>
          </div>
        </div>
      </div>
    </div>

    <!-- 下载统计 -->
    <div class="download-stats">
      <div 
        v-for="stat in downloadStats" 
        :key="stat.label" 
        class="stat-card"
      >
        <span class="stat-icon">{{ stat.icon }}</span>
        <div class="stat-info">
          <span class="stat-value">{{ stat.value }}</span>
          <span class="stat-label">{{ stat.label }}</span>
        </div>
      </div>
    </div>

    <div class="note-content">
      <div class="content-body" v-html="note.content"></div>
    </div>

    <div class="comments-section">
      <h3 class="comments-title">
        <span class="comment-icon">💬</span>
        评论 ({{ note.comments.length }})
      </h3>
      <div class="comments-list">
        <div 
          v-for="comment in note.comments" 
          :key="comment.id" 
          class="comment-item"
          :class="{ 'author-comment': comment.isAuthor }"
        >
          <div class="comment-header">
            <div class="comment-user">
              <div class="user-avatar">
                <User class="avatar-icon" />
              </div>
              <span class="user-name">{{ comment.user }}</span>
              <span v-if="comment.isAuthor" class="author-badge">作者</span>
            </div>
            <span class="comment-time">{{ comment.time }}</span>
          </div>
          <p class="comment-content">{{ comment.content }}</p>
          <div class="comment-actions">
            <button 
              class="comment-like-btn" 
              :class="{ liked: comment.isLiked }"
              @click="likeComment(comment.id)"
            >
              <span class="like-icon">{{ comment.isLiked ? '❤️' : '🤍' }}</span>
              <span>{{ comment.likes }}</span>
            </button>
          </div>
        </div>
      </div>
      <div class="comment-input-wrapper">
        <input 
          v-model="note.commentInput" 
          type="text" 
          class="comment-input" 
          placeholder="写下你的评论..."
          @keyup.enter="submitComment"
        />
        <button class="submit-btn" @click="submitComment">发送</button>
      </div>
    </div>
  </div>
</template>

<style scoped>
.note-detail-page {
  max-width: 800px;
  margin: 0 auto;
  padding: 0 24px;
}

.note-header {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  border-radius: 16px;
  padding: 32px;
  margin-bottom: 24px;
  color: white;
}

.note-meta {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 16px;
}

.course-tag {
  background: rgba(255, 255, 255, 0.2);
  padding: 4px 12px;
  border-radius: 12px;
  font-size: 12px;
  font-weight: 500;
}

.publish-time {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 13px;
  opacity: 0.9;
}

.time-icon {
  font-size: 14px;
}

.note-title {
  font-size: 28px;
  font-weight: 700;
  margin: 0 0 20px 0;
  line-height: 1.3;
}

.author-info {
  display: flex;
  align-items: center;
  gap: 12px;
}

.author-avatar {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  background: rgba(255, 255, 255, 0.2);
  display: flex;
  align-items: center;
  justify-content: center;
}

.avatar-icon {
  font-size: 20px;
  color: white;
}

.author-name {
  font-size: 15px;
  font-weight: 500;
}

/* 笔记元数据 */
.note-metadata {
  display: flex;
  gap: 16px;
  margin-bottom: 20px;
  flex-wrap: wrap;
}

.metadata-item {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 8px 16px;
  background: #f9fafb;
  border-radius: 8px;
}

.metadata-label {
  font-size: 13px;
  color: #6b7280;
}

.metadata-value {
  font-size: 13px;
  color: #1f2937;
  font-weight: 500;
}

.type-tag {
  background: #dbeafe;
  color: #1e40af;
  padding: 2px 8px;
  border-radius: 4px;
}

.scenario-tag {
  background: #fef3c7;
  color: #92400e;
  padding: 2px 8px;
  border-radius: 4px;
}

.note-actions {
  display: flex;
  gap: 12px;
  margin-bottom: 24px;
  flex-wrap: wrap;
}

.action-btn {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 10px 20px;
  background: white;
  border: 1px solid #e5e7eb;
  border-radius: 10px;
  font-size: 14px;
  color: #374151;
  cursor: pointer;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.action-btn:hover {
  background: #f9fafb;
  border-color: #d1d5db;
}

.action-icon {
  font-size: 16px;
  color: #6b7280;
}

.action-icon.liked {
  color: #f59e0b;
}

.action-icon.bookmarked {
  color: #3b82f6;
}

/* PDF阅读器 */
.pdf-reader {
  background: white;
  border-radius: 12px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.04);
  margin-bottom: 24px;
  overflow: hidden;
}

.pdf-toolbar {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 12px 16px;
  background: #f9fafb;
  border-bottom: 1px solid #e5e7eb;
}

.toolbar-left,
.toolbar-center,
.toolbar-right {
  display: flex;
  align-items: center;
  gap: 12px;
}

.toolbar-btn {
  padding: 6px 12px;
  background: white;
  border: 1px solid #e5e7eb;
  border-radius: 6px;
  font-size: 13px;
  cursor: pointer;
  transition: all 200ms;
}

.toolbar-btn:hover:not(:disabled) {
  background: #f3f4f6;
}

.toolbar-btn:disabled {
  opacity: 0.5;
  cursor: not-allowed;
}

.zoom-level {
  font-size: 13px;
  color: #374151;
  min-width: 50px;
  text-align: center;
}

.page-info {
  font-size: 13px;
  color: #374151;
}

.download-btn {
  background: #3b82f6;
  color: white;
  border-color: #3b82f6;
  display: flex;
  align-items: center;
  gap: 6px;
}

.download-btn:hover {
  background: #2563eb;
}

.btn-icon {
  font-size: 14px;
}

.pdf-content {
  padding: 24px;
  display: flex;
  justify-content: center;
  transition: transform 0.2s;
}

.pdf-page {
  background: white;
  border: 1px solid #e5e7eb;
  border-radius: 8px;
  padding: 32px;
  min-width: 600px;
  min-height: 400px;
}

.pdf-placeholder {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 60px 20px;
  text-align: center;
}

.placeholder-icon {
  font-size: 48px;
  margin-bottom: 16px;
}

.placeholder-hint {
  font-size: 13px;
  color: #6b7280;
  margin-top: 8px;
}

/* 下载统计 */
.download-stats {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 16px;
  margin-bottom: 24px;
}

.stat-card {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 16px;
  background: white;
  border-radius: 10px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.04);
}

.stat-icon {
  font-size: 24px;
}

.stat-info {
  display: flex;
  flex-direction: column;
}

.stat-value {
  font-size: 20px;
  font-weight: 700;
  color: #1f2937;
}

.stat-label {
  font-size: 12px;
  color: #6b7280;
}

.note-content {
  background: white;
  border-radius: 12px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.04);
  padding: 32px;
  margin-bottom: 24px;
}

.content-body {
  font-size: 15px;
  line-height: 1.8;
  color: #374151;
}

.content-body :deep(h2) {
  font-size: 22px;
  font-weight: 600;
  color: #1f2937;
  margin: 32px 0 16px 0;
}

.content-body :deep(h3) {
  font-size: 18px;
  font-weight: 600;
  color: #1f2937;
  margin: 24px 0 12px 0;
}

.content-body :deep(code) {
  background: #f3f4f6;
  padding: 2px 6px;
  border-radius: 4px;
  font-size: 14px;
}

.content-body :deep(pre) {
  background: #1f2937;
  color: #f9fafb;
  padding: 16px;
  border-radius: 8px;
  overflow-x: auto;
  margin: 16px 0;
}

.content-body :deep(pre code) {
  background: transparent;
  padding: 0;
  color: inherit;
}

.comments-section {
  background: white;
  border-radius: 12px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.04);
  padding: 24px;
  margin-bottom: 40px;
}

.comments-title {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 18px;
  font-weight: 600;
  color: #1f2937;
  margin: 0 0 20px 0;
}

.comment-icon {
  font-size: 20px;
}

.comments-list {
  margin-bottom: 20px;
}

.comment-item {
  padding: 16px;
  border-bottom: 1px solid #f3f4f6;
  transition: all 200ms;
}

.comment-item:last-child {
  border-bottom: none;
}

.comment-item:hover {
  background: #f9fafb;
}

.comment-item.author-comment {
  background: #eff6ff;
  border-left: 3px solid #3b82f6;
}

.comment-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 10px;
}

.comment-user {
  display: flex;
  align-items: center;
  gap: 10px;
}

.user-avatar {
  width: 32px;
  height: 32px;
  border-radius: 50%;
  background: #f3f4f6;
  display: flex;
  align-items: center;
  justify-content: center;
}

.user-name {
  font-size: 14px;
  font-weight: 500;
  color: #1f2937;
}

.author-badge {
  background: #3b82f6;
  color: white;
  font-size: 11px;
  padding: 2px 8px;
  border-radius: 10px;
}

.comment-time {
  font-size: 12px;
  color: #9ca3af;
}

.comment-content {
  font-size: 14px;
  color: #374151;
  margin: 0 0 10px 0;
  line-height: 1.6;
}

.comment-actions {
  display: flex;
  gap: 12px;
}

.comment-like-btn {
  display: flex;
  align-items: center;
  gap: 4px;
  background: none;
  border: none;
  font-size: 12px;
  color: #6b7280;
  cursor: pointer;
  padding: 4px 8px;
  border-radius: 4px;
  transition: all 200ms;
}

.comment-like-btn:hover {
  background: #f3f4f6;
}

.comment-like-btn.liked {
  color: #dc2626;
}

.like-icon {
  font-size: 14px;
}

.comment-input-wrapper {
  display: flex;
  gap: 12px;
  margin-top: 20px;
}

.comment-input {
  flex: 1;
  padding: 12px 16px;
  border: 1px solid #e5e7eb;
  border-radius: 10px;
  font-size: 14px;
  transition: all 200ms;
}

.comment-input:focus {
  outline: none;
  border-color: #3b82f6;
  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);
}

.submit-btn {
  padding: 12px 24px;
  background: #3b82f6;
  color: white;
  border: none;
  border-radius: 10px;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: all 200ms;
}

.submit-btn:hover {
  background: #2563eb;
}

/* 响应式 */
@media (max-width: 768px) {
  .note-detail-page {
    padding: 0 16px;
  }

  .note-header {
    padding: 24px;
  }

  .note-title {
    font-size: 22px;
  }

  .note-actions {
    flex-wrap: wrap;
  }

  .action-btn {
    flex: 1;
    min-width: 120px;
  }

  .download-stats {
    grid-template-columns: 1fr;
  }

  .pdf-toolbar {
    flex-direction: column;
    gap: 12px;
  }

  .pdf-content {
    padding: 16px;
  }

  .pdf-page {
    min-width: auto;
    width: 100%;
  }

  .note-metadata {
    flex-direction: column;
    gap: 8px;
  }
}
</style>
