<script setup>
import { ref } from 'vue'
import { User } from '@element-plus/icons-vue'

const help = ref({
  id: 1,
  title: '关于图论最短路径算法的理解',
  course: '数据结构',
  author: '张明',
  time: '2024-03-10 14:30',
  status: 'resolved',
  content: '最近在学习图论中的最短路径算法，Dijkstra和Floyd算法有点混淆，想请教一下大家：\n\n1. Dijkstra算法的适用场景是什么？\n2. 为什么Dijkstra不能处理负权边？\n3. Floyd算法的时间复杂度是多少？\n4. 在实际应用中，这两种算法应该如何选择？\n\n希望有同学能帮忙解答一下，谢谢！',
  tags: ['概念理解', '图论'],
  views: 156,
  replies: [
    {
      id: 1,
      author: '李华',
      time: '2024-03-10 15:20',
      content: '我来解答一下你的问题：\n\n1. Dijkstra算法适用于单源最短路径问题，也就是从一个起点到其他所有节点的最短路径。\n\n2. Dijkstra不能处理负权边是因为它采用贪心策略，一旦一个节点被标记为已访问，就不会再更新它的距离。如果存在负权边，可能会有更短的路径通过这条边。',
      likes: 23,
      isLiked: false
    },
    {
      id: 2,
      author: '王芳',
      time: '2024-03-10 16:05',
      content: '补充一下：\n\n3. Floyd算法的时间复杂度是O(n³)，因为它有三层循环。\n\n4. 选择哪种算法要看具体情况：\n   - 如果是单源最短路径且没有负权边，用Dijkstra\n   - 如果需要多源最短路径或者有负权边，用Floyd',
      likes: 31,
      isLiked: false
    },
    {
      id: 3,
      author: '张明',
      time: '2024-03-10 17:30',
      content: '谢谢两位的解答，我明白了！原来Dijkstra是贪心，Floyd是动态规划。',
      likes: 8,
      isLiked: false
    }
  ],
  replyInput: ''
})

const handleLike = (reply) => {
  reply.isLiked = !reply.isLiked
  reply.likes += reply.isLiked ? 1 : -1
}

const submitReply = () => {
  if (help.value.replyInput.trim()) {
    help.value.replies.push({
      id: Date.now(),
      author: '我',
      time: '刚刚',
      content: help.value.replyInput,
      likes: 0,
      isLiked: false
    })
    help.value.replyInput = ''
  }
}
</script>

<template>
  <div class="help-detail-page">
    <div class="help-header">
      <div class="status-badge" :class="help.status">
        {{ help.status === 'resolved' ? '已解决' : '待解答' }}
      </div>
      <h1 class="help-title">{{ help.title }}</h1>
      <div class="help-meta">
        <span class="author-info">
          <div class="author-avatar">
            <User class="avatar-icon" />
          </div>
          {{ help.author }}
        </span>
        <span class="meta-divider">·</span>
        <span class="course-tag">{{ help.course }}</span>
        <span class="meta-divider">·</span>
        <span class="time-info">
          <span class="time-icon">⏰</span>
          {{ help.time }}
        </span>
      </div>
      <div class="help-tags">
        <span v-for="tag in help.tags" :key="tag" class="tag">
          <span class="tag-icon">🏷️</span>
          {{ tag }}
        </span>
      </div>
    </div>

    <div class="help-content">
      <p class="content-text">{{ help.content }}</p>
    </div>

    <div class="replies-section">
      <div class="replies-header">
        <h3 class="replies-title">
          <span class="reply-icon">💬</span>
          回答 ({{ help.replies.length }})
        </h3>
        <span class="view-count">浏览 {{ help.views }} 次</span>
      </div>

      <div class="replies-list">
        <div 
          v-for="reply in help.replies" 
          :key="reply.id" 
          class="reply-item"
        >
          <div class="reply-header">
            <div class="reply-author">
              <div class="user-avatar">
                <User class="avatar-icon" />
              </div>
              <span class="user-name">{{ reply.author }}</span>
            </div>
            <span class="reply-time">{{ reply.time }}</span>
          </div>
          <p class="reply-content">{{ reply.content }}</p>
          <div class="reply-actions">
            <button class="like-btn" @click="handleLike(reply)">
              <span class="like-icon" :class="{ liked: reply.isLiked }">👍</span>
              <span>{{ reply.likes }}</span>
            </button>
            <button class="reply-btn">
              <span class="reply-icon-btn">↩️</span>
              <span>回复</span>
            </button>
          </div>
        </div>
      </div>

      <div class="reply-input-wrapper">
        <textarea 
          v-model="help.replyInput" 
          class="reply-input" 
          placeholder="写下你的回答..."
          rows="4"
          @keyup.enter.ctrl="submitReply"
        ></textarea>
        <div class="reply-actions-bottom">
          <span class="tip-text">Ctrl + Enter 快速发送</span>
          <button class="submit-btn" @click="submitReply">
            <span class="submit-icon">➤</span>
            提交回答
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<style scoped>
.help-detail-page {
  max-width: 800px;
  margin: 0 auto;
  padding: 0 24px;
}

.help-header {
  background: linear-gradient(135deg, #8b5cf6 0%, #6366f1 100%);
  border-radius: 16px;
  padding: 24px;
  margin-bottom: 20px;
  color: white;
}

.status-badge {
  display: inline-block;
  font-size: 12px;
  font-weight: 500;
  padding: 4px 12px;
  border-radius: 20px;
  margin-bottom: 12px;
}

.status-badge.resolved {
  background: rgba(34, 197, 94, 0.3);
  color: #4ade80;
}

.status-badge.pending {
  background: rgba(251, 191, 36, 0.3);
  color: #fbbf24;
}

.help-title {
  font-size: 24px;
  font-weight: 700;
  margin: 0 0 12px 0;
}

.help-meta {
  display: flex;
  align-items: center;
  flex-wrap: wrap;
  gap: 8px;
  margin-bottom: 12px;
}

.author-info {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 14px;
}

.author-avatar {
  width: 30px;
  height: 30px;
  border-radius: 50%;
  background: rgba(255, 255, 255, 0.2);
  display: flex;
  align-items: center;
  justify-content: center;
}

.avatar-icon {
  font-size: 14px;
}

.meta-divider {
  color: rgba(255, 255, 255, 0.5);
}

.course-tag {
  font-size: 13px;
  padding: 3px 10px;
  background: rgba(255, 255, 255, 0.2);
  border-radius: 12px;
}

.time-info {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 14px;
  opacity: 0.9;
}

.time-icon {
  font-size: 13px;
}

.help-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.tag {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 12px;
  padding: 4px 10px;
  background: rgba(255, 255, 255, 0.15);
  border-radius: 12px;
}

.tag-icon {
  font-size: 11px;
}

.help-content {
  background: white;
  border-radius: 12px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.04);
  padding: 24px;
  margin-bottom: 20px;
}

.content-text {
  font-size: 15px;
  line-height: 1.8;
  color: #374151;
  margin: 0;
  white-space: pre-wrap;
}

.replies-section {
  background: white;
  border-radius: 12px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.04);
  padding: 20px;
}

.replies-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 20px;
}

.replies-title {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 16px;
  font-weight: 600;
  color: #1f2937;
  margin: 0;
}

.reply-icon {
  font-size: 16px;
}

.view-count {
  font-size: 13px;
  color: #6b7280;
}

.replies-list {
  display: flex;
  flex-direction: column;
  gap: 20px;
  margin-bottom: 20px;
}

.reply-item {
  padding-bottom: 20px;
  border-bottom: 1px solid #f3f4f6;
}

.reply-item:last-child {
  border-bottom: none;
  padding-bottom: 0;
}

.reply-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 10px;
}

.reply-author {
  display: flex;
  align-items: center;
  gap: 8px;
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

.reply-time {
  font-size: 12px;
  color: #9ca3af;
}

.reply-content {
  font-size: 15px;
  line-height: 1.7;
  color: #374151;
  margin: 0 0 12px 0;
  white-space: pre-wrap;
}

.reply-actions {
  display: flex;
  gap: 20px;
}

.like-btn,
.reply-btn {
  display: flex;
  align-items: center;
  gap: 6px;
  background: none;
  border: none;
  font-size: 13px;
  color: #6b7280;
  cursor: pointer;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.like-btn:hover,
.reply-btn:hover {
  color: #1e3a5f;
}

.like-icon {
  font-size: 14px;
}

.like-icon.liked {
  color: #f59e0b;
}

.reply-icon-btn {
  font-size: 14px;
}

.reply-input-wrapper {
  background: #f9fafb;
  border-radius: 10px;
  padding: 16px;
}

.reply-input {
  width: 100%;
  padding: 12px;
  border: 1px solid #e5e7eb;
  border-radius: 8px;
  font-size: 14px;
  resize: vertical;
  min-height: 80px;
  box-sizing: border-box;
  margin-bottom: 12px;
}

.reply-input:focus {
  outline: none;
  border-color: #8b5cf6;
}

.reply-actions-bottom {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.tip-text {
  font-size: 12px;
  color: #9ca3af;
}

.submit-btn {
  display: flex;
  align-items: center;
  gap: 6px;
  background: #8b5cf6;
  color: white;
  border: none;
  border-radius: 8px;
  padding: 10px 20px;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.submit-btn:hover {
  background: #7c3aed;
}

.submit-icon {
  font-size: 14px;
}

@media (max-width: 768px) {
  .help-title {
    font-size: 20px;
  }
  
  .help-meta {
    gap: 6px;
  }
}
</style>