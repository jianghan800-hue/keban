<script setup>
import { ref, onMounted } from 'vue'
import { User, Star, Plus, Check } from '@element-plus/icons-vue'

const course = ref({
  id: 1,
  name: '数据结构',
  teacher: '张教授',
  teacherTitle: '博士生导师',
  teacherAvatar: '',
  school: '清华大学',
  department: '计算机系',
  students: 256,
  rating: 4.8,
  courseType: 'required',
  description: '本课程介绍数据结构的基本概念和常用算法，包括线性表、树、图等数据结构，以及排序、查找等算法。通过学习本课程，学生将掌握数据结构与算法的基本理论和实践应用。',
  tags: ['计算机', '编程', '算法'],
  isJoined: false,
  teacherInfo: {
    name: '张教授',
    title: '博士生导师',
    school: '清华大学计算机系',
    research: '算法设计与分析、机器学习',
    office: 'FIT楼 4-302',
    email: 'zhangprof@tsinghua.edu.cn',
    intro: '张教授现任清华大学计算机系副主任，中国计算机学会杰出会员。长期从事算法设计与分析、机器学习等领域的研究工作，在国内外重要学术期刊和会议发表论文100余篇。',
    achievements: ['国家自然科学二等奖', 'CCF-IEEE CS Award', '全国优秀博士论文指导教师']
  },
  textbook: {
    name: '数据结构（C语言版）',
    author: '严蔚敏、吴伟民',
    publisher: '清华大学出版社',
    edition: '第2版',
    isbn: '978-7-302-14752-0',
    price: 39.00
  },
  notes: [
    { id: 1, title: '数据结构 - 栈与队列详解', author: '李华', time: '2024-03-15', downloads: 234, likes: 89 },
    { id: 2, title: '二叉树遍历算法总结', author: '王芳', time: '2024-03-14', downloads: 187, likes: 67 },
    { id: 3, title: '图论最短路径算法', author: '张伟', time: '2024-03-12', downloads: 156, likes: 54 },
    { id: 4, title: '排序算法时间复杂度对比', author: '刘洋', time: '2024-03-10', downloads: 312, likes: 123 },
    { id: 5, title: '哈希表原理与实现', author: '陈明', time: '2024-03-08', downloads: 98, likes: 34 }
  ]
})

const loadJoinedStatus = () => {
  const saved = localStorage.getItem('joinedCourses')
  if (saved) {
    const joinedIds = JSON.parse(saved)
    course.value.isJoined = joinedIds.includes(course.value.id)
  }
}

const handleJoin = () => {
  const saved = localStorage.getItem('joinedCourses')
  let joinedIds = saved ? JSON.parse(saved) : []
  
  if (course.value.isJoined) {
    joinedIds = joinedIds.filter(id => id !== course.value.id)
    course.value.isJoined = false
    alert(`已退出课程「${course.value.name}」`)
  } else {
    joinedIds.push(course.value.id)
    course.value.isJoined = true
    alert(`成功加入课程「${course.value.name}」！`)
  }
  
  localStorage.setItem('joinedCourses', JSON.stringify(joinedIds))
}

onMounted(() => {
  loadJoinedStatus()
})
</script>

<template>
  <div class="course-detail-page">
    <div class="course-header">
      <div class="course-info">
        <h1 class="course-name">{{ course.name }}</h1>
        <div class="course-meta">
          <span class="teacher-info">
            <User class="meta-icon" />
            {{ course.teacher }} · {{ course.teacherTitle }}
          </span>
          <span class="student-count">{{ course.students }}人已加入</span>
          <span class="rating">
            <Star class="star-icon" />
            {{ course.rating }}
          </span>
        </div>
        <div class="course-tags">
          <span v-for="tag in course.tags" :key="tag" class="tag">{{ tag }}</span>
        </div>
      </div>
      <button 
        class="join-btn" 
        :class="{ joined: course.isJoined }"
        @click="handleJoin"
      >
        <Check v-if="course.isJoined" class="btn-icon" />
        <Plus v-else class="btn-icon" />
        {{ course.isJoined ? '已加入' : '加入课程' }}
      </button>
    </div>

    <div class="course-content">
      <div class="content-section">
        <h2 class="section-title">课程介绍</h2>
        <p class="description">{{ course.description }}</p>
      </div>

      <!-- 教师介绍 -->
      <div class="content-section">
        <h2 class="section-title">授课教师</h2>
        <div class="teacher-card">
          <div class="teacher-header">
            <div class="teacher-avatar">
              <User class="avatar-icon" />
            </div>
            <div class="teacher-basic">
              <h3 class="teacher-name">{{ course.teacherInfo.name }}</h3>
              <p class="teacher-title">{{ course.teacherInfo.title }} · {{ course.teacherInfo.school }}</p>
            </div>
          </div>
          <div class="teacher-details">
            <div class="detail-row">
              <span class="detail-label">研究方向</span>
              <span class="detail-value">{{ course.teacherInfo.research }}</span>
            </div>
            <div class="detail-row">
              <span class="detail-label">办公地点</span>
              <span class="detail-value">{{ course.teacherInfo.office }}</span>
            </div>
            <div class="detail-row">
              <span class="detail-label">联系邮箱</span>
              <span class="detail-value">{{ course.teacherInfo.email }}</span>
            </div>
          </div>
          <p class="teacher-intro">{{ course.teacherInfo.intro }}</p>
          <div class="achievements">
            <span v-for="(item, index) in course.teacherInfo.achievements" :key="index" class="achievement-tag">
              🏆 {{ item }}
            </span>
          </div>
        </div>
      </div>

      <!-- 教材信息 -->
      <div class="content-section">
        <h2 class="section-title">参考教材</h2>
        <div class="textbook-card">
          <div class="textbook-icon">
            <span class="book-icon">📚</span>
          </div>
          <div class="textbook-info">
            <h3 class="textbook-name">{{ course.textbook.name }}</h3>
            <div class="textbook-details">
              <p><span class="detail-label">作者：</span>{{ course.textbook.author }}</p>
              <p><span class="detail-label">出版社：</span>{{ course.textbook.publisher }}</p>
              <p><span class="detail-label">版次：</span>{{ course.textbook.edition }}</p>
              <p><span class="detail-label">ISBN：</span>{{ course.textbook.isbn }}</p>
            </div>
          </div>
        </div>
      </div>

      <div class="content-section">
        <div class="section-header">
          <h2 class="section-title">课程笔记</h2>
          <span class="note-count">共 {{ course.notes.length }} 篇笔记</span>
        </div>
        <div class="notes-list">
          <div 
            v-for="note in course.notes" 
            :key="note.id" 
            class="note-card"
          >
            <div class="note-info">
              <h3 class="note-title">{{ note.title }}</h3>
              <div class="note-meta">
                <span>{{ note.author }}</span>
                <span>{{ note.time }}</span>
              </div>
            </div>
            <div class="note-stats">
              <span class="stat-item">
                <span class="stat-icon">📥</span>
                {{ note.downloads }}
              </span>
              <span class="stat-item">
                <Star class="stat-icon" />
                {{ note.likes }}
              </span>
            </div>
            <span class="arrow">→</span>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<style scoped>
.course-detail-page {
  max-width: 900px;
  margin: 0 auto;
  padding: 0 24px;
}

.course-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  background: linear-gradient(135deg, #1e3a5f 0%, #2d4a6f 100%);
  border-radius: 16px;
  padding: 24px;
  margin-bottom: 20px;
  color: white;
}

.course-name {
  font-size: 28px;
  font-weight: 700;
  margin: 0 0 12px 0;
}

.course-meta {
  display: flex;
  flex-wrap: wrap;
  gap: 16px;
  margin-bottom: 12px;
}

.meta-item {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 14px;
  opacity: 0.9;
}

.meta-icon {
  font-size: 14px;
}

.student-count {
  font-size: 14px;
  opacity: 0.9;
}

.rating {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 14px;
  opacity: 0.9;
}

.star-icon {
  font-size: 14px;
  color: #fbbf24;
}

.course-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.tag {
  font-size: 12px;
  padding: 4px 10px;
  background: rgba(255, 255, 255, 0.2);
  border-radius: 20px;
}

.join-btn {
  display: flex;
  align-items: center;
  gap: 8px;
  background: white;
  color: #1e3a5f;
  border: none;
  border-radius: 24px;
  padding: 12px 24px;
  font-size: 14px;
  font-weight: 600;
  cursor: pointer;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.join-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
}

.join-btn.joined {
  background: rgba(255, 255, 255, 0.2);
  color: white;
  cursor: default;
}

.join-btn.joined:hover {
  transform: none;
  box-shadow: none;
}

.btn-icon {
  font-size: 16px;
}

.course-content {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.content-section {
  background: white;
  border-radius: 12px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.04);
  padding: 20px;
}

.section-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 16px;
}

.section-title {
  font-size: 18px;
  font-weight: 600;
  color: #1f2937;
  margin: 0 0 16px 0;
}

.section-header .section-title {
  margin-bottom: 0;
}

.note-count {
  font-size: 13px;
  color: #6b7280;
  background: #f3f4f6;
  padding: 4px 12px;
  border-radius: 12px;
}

.description {
  font-size: 15px;
  line-height: 1.7;
  color: #4b5563;
  margin: 0;
}

.notes-list {
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.note-card {
  display: flex;
  align-items: center;
  padding: 14px;
  background: #f9fafb;
  border-radius: 10px;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.note-card:hover {
  background: white;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
}

.note-info {
  flex: 1;
}

.note-title {
  font-size: 15px;
  font-weight: 500;
  color: #1f2937;
  margin: 0 0 6px 0;
}

.note-meta {
  display: flex;
  gap: 12px;
  font-size: 13px;
  color: #6b7280;
}

.note-stats {
  display: flex;
  gap: 16px;
  margin-right: 12px;
}

.stat-item {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 13px;
  color: #6b7280;
}

.stat-icon {
  font-size: 13px;
}

.arrow {
  font-size: 18px;
  color: #9ca3af;
}

/* 教师介绍 */
.teacher-card {
  padding: 16px;
}

.teacher-header {
  display: flex;
  align-items: center;
  gap: 16px;
  margin-bottom: 16px;
}

.teacher-avatar {
  width: 60px;
  height: 60px;
  border-radius: 50%;
  background: linear-gradient(135deg, #1e3a5f 0%, #2d4a6f 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
}

.avatar-icon {
  font-size: 28px;
  color: white;
}

.teacher-name {
  font-size: 18px;
  font-weight: 600;
  color: #1f2937;
  margin: 0 0 4px 0;
}

.teacher-title {
  font-size: 14px;
  color: #6b7280;
  margin: 0;
}

.teacher-details {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
  gap: 12px;
  margin-bottom: 16px;
  padding: 12px;
  background: #f9fafb;
  border-radius: 8px;
}

.detail-row {
  display: flex;
  gap: 8px;
}

.detail-label {
  font-size: 13px;
  color: #6b7280;
  flex-shrink: 0;
  font-weight: 500;
}

.detail-value {
  font-size: 13px;
  color: #1f2937;
}

.teacher-intro {
  font-size: 14px;
  line-height: 1.7;
  color: #4b5563;
  margin: 0 0 16px 0;
}

.achievements {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.achievement-tag {
  font-size: 12px;
  padding: 6px 12px;
  background: #fef3c7;
  color: #92400e;
  border-radius: 20px;
}

/* 教材信息 */
.textbook-card {
  display: flex;
  gap: 16px;
  padding: 16px;
  background: #f9fafb;
  border-radius: 12px;
}

.textbook-icon {
  width: 48px;
  height: 48px;
  border-radius: 10px;
  background: linear-gradient(135deg, #1e3a5f 0%, #2d4a6f 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
}

.book-icon {
  font-size: 20px;
  color: white;
}

.textbook-name {
  font-size: 16px;
  font-weight: 600;
  color: #1f2937;
  margin: 0 0 8px 0;
}

.textbook-details p {
  font-size: 13px;
  color: #4b5563;
  margin: 4px 0;
}

@media (max-width: 768px) {
  .course-header {
    flex-direction: column;
    gap: 16px;
  }
  
  .course-name {
    font-size: 22px;
  }
  
  .course-meta {
    gap: 12px;
  }
}
</style>