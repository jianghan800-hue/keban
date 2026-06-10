<script setup>
import { ref, computed, onMounted } from 'vue';
import { Search, Upload, Help, Download, User } from '@element-plus/icons-vue';
import { useIntersectionObserver } from '@vueuse/core';

const currentUser = ref({
  name: '张明',
  avatar: '',
});

const searchKeyword = ref('');

const ALL_COURSES = [
  { id: 1, name: '高等数学', teacher: '李教授', noteCount: 12, progress: 65, studentCount: 345, rating: 4.5 },
  { id: 2, name: '大学英语', teacher: '王老师', noteCount: 8, progress: 45, studentCount: 420, rating: 4.3 },
  { id: 3, name: '数据结构', teacher: '张教授', noteCount: 15, progress: 80, studentCount: 289, rating: 4.8 },
  { id: 4, name: '操作系统', teacher: '刘老师', noteCount: 6, progress: 30, studentCount: 210, rating: 4.4 },
  { id: 5, name: '人工智能导论', teacher: '陈教授', noteCount: 20, progress: 0, studentCount: 234, rating: 4.8 },
  { id: 6, name: '计算机网络', teacher: '赵老师', noteCount: 18, progress: 0, studentCount: 189, rating: 4.6 },
  { id: 7, name: '软件工程', teacher: '孙教授', noteCount: 14, progress: 0, studentCount: 156, rating: 4.7 },
  { id: 8, name: '线性代数', teacher: '周教授', noteCount: 11, progress: 0, studentCount: 312, rating: 4.6 },
  { id: 9, name: '概率论与数理统计', teacher: '吴老师', noteCount: 9, progress: 0, studentCount: 245, rating: 4.5 },
  { id: 10, name: '微观经济学', teacher: '郑教授', noteCount: 13, progress: 0, studentCount: 215, rating: 4.5 },
];

const RECOMMENDED_COUNT = 3;

const joinedCourseIds = ref([]);
const recommendedCourseIds = ref([]);

const loadJoinedCourses = () => {
  const saved = localStorage.getItem('joinedCourses');
  if (saved) {
    joinedCourseIds.value = JSON.parse(saved);
  } else {
    joinedCourseIds.value = [1, 2, 3, 4];
    saveJoinedCourses();
  }
};

const saveJoinedCourses = () => {
  localStorage.setItem('joinedCourses', JSON.stringify(joinedCourseIds.value));
};

const loadRecommendedCourses = () => {
  const saved = localStorage.getItem('recommendedCourses');
  if (saved) {
    recommendedCourseIds.value = JSON.parse(saved);
  } else {
    initRecommendedCourses();
  }
};

const saveRecommendedCourses = () => {
  localStorage.setItem('recommendedCourses', JSON.stringify(recommendedCourseIds.value));
};

const initRecommendedCourses = () => {
  const availableCourses = ALL_COURSES.filter(course => !joinedCourseIds.value.includes(course.id));
  const shuffled = [...availableCourses].sort(() => Math.random() - 0.5);
  recommendedCourseIds.value = shuffled.slice(0, RECOMMENDED_COUNT).map(course => course.id);
  saveRecommendedCourses();
};

const getRandomCourseId = () => {
  const availableCourses = ALL_COURSES.filter(
    course => !joinedCourseIds.value.includes(course.id) && !recommendedCourseIds.value.includes(course.id)
  );
  if (availableCourses.length === 0) return null;
  return availableCourses[Math.floor(Math.random() * availableCourses.length)].id;
};

const myCourses = computed(() => {
  return ALL_COURSES.filter(course => joinedCourseIds.value.includes(course.id));
});

const recommendedCourses = computed(() => {
  return recommendedCourseIds.value
    .map(id => ALL_COURSES.find(course => course.id === id))
    .filter(Boolean);
});



const hotNotes = ref([
  { id: 1, title: '高等数学极限知识点总结', course: '高等数学', author: '李华', downloads: 342, likes: 156 },
  { id: 2, title: '数据结构期末复习笔记', course: '数据结构', author: '王芳', downloads: 287, likes: 134 },
  { id: 3, title: '英语四六级高频词汇', course: '大学英语', author: '张伟', downloads: 256, likes: 98 },
  { id: 4, title: '操作系统进程管理详解', course: '操作系统', author: '刘洋', downloads: 198, likes: 76 },
]);

// 动画状态
const welcomeVisible = ref(false);
const quickActionsVisible = ref(false);
const myCoursesVisible = ref(false);
const recommendedVisible = ref(false);
const hotNotesVisible = ref(false);

// DOM 引用
const welcomeRef = ref(null);
const quickActionsRef = ref(null);
const myCoursesRef = ref(null);
const recommendedRef = ref(null);
const hotNotesRef = ref(null);

// 滚动触发动效
useIntersectionObserver(welcomeRef, ([{ isIntersecting }]) => {
  if (isIntersecting) {
    welcomeVisible.value = true;
  }
}, { threshold: 0.1 });

useIntersectionObserver(quickActionsRef, ([{ isIntersecting }]) => {
  if (isIntersecting) {
    setTimeout(() => {
      quickActionsVisible.value = true;
    }, 100);
  }
}, { threshold: 0.1 });

useIntersectionObserver(myCoursesRef, ([{ isIntersecting }]) => {
  if (isIntersecting) {
    myCoursesVisible.value = true;
  }
}, { threshold: 0.1 });

useIntersectionObserver(recommendedRef, ([{ isIntersecting }]) => {
  if (isIntersecting) {
    recommendedVisible.value = true;
  }
}, { threshold: 0.1 });

useIntersectionObserver(hotNotesRef, ([{ isIntersecting }]) => {
  if (isIntersecting) {
    hotNotesVisible.value = true;
  }
}, { threshold: 0.1 });

// 页面加载时触发动效
onMounted(() => {
  loadJoinedCourses();
  loadRecommendedCourses();
  
  setTimeout(() => {
    welcomeVisible.value = true;
  }, 100);
  
  setTimeout(() => {
    quickActionsVisible.value = true;
  }, 250);
});

const handleSearch = () => {
  console.log('搜索:', searchKeyword.value);
};

const handleJoinCourse = (course) => {
  if (!joinedCourseIds.value.includes(course.id)) {
    joinedCourseIds.value.push(course.id);
    saveJoinedCourses();
    
    const index = recommendedCourseIds.value.indexOf(course.id);
    if (index > -1) {
      recommendedCourseIds.value.splice(index, 1);
      
      const newCourseId = getRandomCourseId();
      if (newCourseId) {
        recommendedCourseIds.value.push(newCourseId);
      }
      
      saveRecommendedCourses();
    }
    
    alert(`成功加入课程「${course.name}」！`);
  }
};

const isCourseJoined = (courseId) => {
  return joinedCourseIds.value.includes(courseId);
};

const handleDownloadNote = (note) => {
  console.log('下载笔记:', note.title);
};

const emit = defineEmits(['navigate']);

const handlePublishHelp = () => {
  emit('navigate', 'publish-help');
};

const handleUploadNote = () => {
  emit('navigate', 'upload-note');
};

const handleCourseClick = () => {
  emit('navigate', 'course-detail');
};

const handleNoteClick = () => {
  emit('navigate', 'note-detail');
};
</script>

<template>
  <div class="home-page">
    <!-- 欢迎区域 -->
    <div 
      ref="welcomeRef"
      class="welcome-section"
      :class="{ 'animate-in': welcomeVisible }"
    >
      <div class="web-container welcome-inner">
        <div class="welcome-content">
          <div class="welcome-greeting">
            <p class="welcome-subtitle">欢迎回来</p>
            <h1>你好，{{ currentUser.name }}同学</h1>
            <p class="welcome-message">今天也要好好学习哦！</p>
          </div>
        </div>
      </div>
    </div>

    <!-- 快速入口 -->
    <div 
      ref="quickActionsRef"
      class="quick-actions"
      :class="{ 'animate-in': quickActionsVisible }"
    >
      <button 
        class="action-btn help-btn"
        @click="handlePublishHelp"
      >
        <div class="action-icon-wrapper">
          <Help class="action-icon" />
        </div>
        <span class="action-text">发布求助</span>
        <span class="action-hint">遇到难题，寻求帮助</span>
      </button>
      <button 
        class="action-btn upload-btn"
        @click="handleUploadNote"
      >
        <div class="action-icon-wrapper">
          <Upload class="action-icon" />
        </div>
        <span class="action-text">上传笔记</span>
        <span class="action-hint">分享知识，帮助同学</span>
      </button>
    </div>

    <!-- 我的课程 -->
    <section 
      ref="myCoursesRef"
      class="section"
    >
      <div class="section-header">
        <div class="section-title-wrap">
          <div class="section-icon-wrapper">
            <span class="section-icon">📚</span>
          </div>
          <div>
            <h2>我的课程</h2>
            <p class="section-subtitle">已加入 {{ myCourses.length }} 门课程</p>
          </div>
        </div>
      </div>
      <div class="course-grid my-courses">
        <article 
          v-for="(course, index) in myCourses" 
          :key="course.id" 
          class="course-card"
          :style="{ 
            transitionDelay: myCoursesVisible ? `${index * 70}ms` : '0ms',
          }"
          :class="{ 'card-animate-in': myCoursesVisible }"
          @click="handleCourseClick"
        >
          <div class="course-header">
            <div class="course-icon-wrapper">
              <span class="course-icon">📖</span>
            </div>
            <div class="course-progress-ring">
              <svg class="progress-circle" viewBox="0 0 40 40">
                <circle
                  class="progress-bg"
                  cx="20"
                  cy="20"
                  r="18"
                  fill="none"
                  stroke-width="2"
                />
                <circle
                  class="progress-fill"
                  cx="20"
                  cy="20"
                  r="18"
                  fill="none"
                  stroke-width="2"
                  :stroke-dasharray="`${course.progress * 1.13} 113`"
                  stroke-linecap="round"
                />
              </svg>
              <span class="progress-text">{{ course.progress }}%</span>
            </div>
          </div>
          <h3 class="course-name">{{ course.name }}</h3>
          <p class="course-teacher">{{ course.teacher }}</p>
          <div class="course-meta">
            <span class="meta-item">
              <Download class="meta-icon" />
              {{ course.noteCount }} 笔记
            </span>
          </div>
        </article>
      </div>
    </section>

    <!-- 推荐课程 -->
    <section 
      ref="recommendedRef"
      class="section"
    >
      <div class="section-header">
        <div class="section-title-wrap">
          <div class="section-icon-wrapper accent">
            <span class="section-icon">📈</span>
          </div>
          <div>
            <h2>推荐课程</h2>
            <p class="section-subtitle">发现更多优质课程</p>
          </div>
        </div>
      </div>
      <div class="course-grid recommended">
        <article 
          v-for="(course, index) in recommendedCourses" 
          :key="course.id" 
          class="course-card recommended-card"
          :style="{ 
            transitionDelay: recommendedVisible ? `${index * 80}ms` : '0ms',
          }"
          :class="{ 'card-animate-in': recommendedVisible }"
        >
          <div class="course-icon-wrapper featured">
            <span class="course-icon">🎯</span>
          </div>
          <h3 class="course-name">{{ course.name }}</h3>
          <p class="course-teacher">{{ course.teacher }}</p>
          <div class="course-meta">
            <span class="meta-item rating">
              <span class="star">⭐</span>
              {{ course.rating }}
            </span>
            <span class="meta-item">
              <span class="meta-icon">👤</span>
              {{ course.studentCount }} 人
            </span>
          </div>
          <button 
            class="join-btn" 
            :class="{ joined: isCourseJoined(course.id) }"
            @click="handleJoinCourse(course)"
          >
            {{ isCourseJoined(course.id) ? '已加入' : '加入课程' }}
          </button>
        </article>
      </div>
    </section>

    <!-- 热门笔记 -->
    <section 
      ref="hotNotesRef"
      class="section"
    >
      <div class="section-header">
        <div class="section-title-wrap">
          <div class="section-icon-wrapper success">
            <Download class="section-icon" />
          </div>
          <div>
            <h2>热门笔记</h2>
            <p class="section-subtitle">大家都在看的优质笔记</p>
          </div>
        </div>
      </div>
      <div class="notes-list">
        <article 
          v-for="(note, index) in hotNotes" 
          :key="note.id" 
          class="note-card"
          :style="{ 
            transitionDelay: hotNotesVisible ? `${index * 70}ms` : '0ms',
          }"
          :class="{ 'card-animate-in': hotNotesVisible }"
          @click="handleNoteClick"
        >
          <div class="note-content">
            <h3 class="note-title">{{ note.title }}</h3>
            <div class="note-meta">
              <span class="note-course">{{ note.course }}</span>
              <span class="note-author">
                <User class="user-icon" />
                {{ note.author }}
              </span>
            </div>
          </div>
          <div class="note-stats">
            <div class="note-stat">
              <Download class="stat-icon" />
              <span>{{ note.downloads }}</span>
            </div>
            <div class="note-stat">
              <span class="like-icon">❤️</span>
              <span>{{ note.likes }}</span>
            </div>
            <button class="download-btn" @click="handleDownloadNote(note)">
              下载
            </button>
          </div>
        </article>
      </div>
    </section>
  </div>
</template>

<style scoped>
.home-page {
  padding: 20px 0 60px;
  max-width: 1200px;
  margin: 0 auto;
  padding-left: 24px;
  padding-right: 24px;
}

/* ============================================
   欢迎区域
   ============================================ */

.welcome-section {
  background: linear-gradient(135deg, #1e3a5f 0%, #2d4a6f 40%, #3d5a80 100%);
  border-radius: 20px;
  padding: 0;
  margin: 0 auto 28px;
  max-width: 600px;
  color: white;
  position: relative;
  overflow: hidden;
  
  /* 初始状态 */
  opacity: 0;
  transform: translateY(30px);
  transition: opacity 600ms cubic-bezier(0.16, 1, 0.3, 1), 
              transform 600ms cubic-bezier(0.16, 1, 0.3, 1);
}

.welcome-section.animate-in {
  opacity: 1;
  transform: translateY(0);
}

.welcome-inner {
  padding: 10px 24px;
  position: relative;
  z-index: 1;
}

.welcome-content {
  display: flex;
  justify-content: center;
  align-items: center;
}

.welcome-greeting {
  text-align: center;
}

.welcome-subtitle {
  font-size: 11px;
  font-weight: 500;
  color: rgba(255, 255, 255, 0.65);
  text-transform: uppercase;
  letter-spacing: 0.08em;
  margin: 0 0 4px 0;
}

.welcome-greeting h1 {
  font-size: 18px;
  font-weight: 600;
  letter-spacing: -0.02em;
  margin: 0 0 4px 0;
  color: #ffffff;
}

.welcome-message {
  font-size: 12px;
  opacity: 0.85;
  margin: 0;
  color: rgba(255, 255, 255, 0.85);
}

/* ============================================
   快速入口
   ============================================ */

.quick-actions {
  display: flex;
  gap: 12px;
  margin-bottom: 32px;
  max-width: 600px;
  margin-left: auto;
  margin-right: auto;
  
  /* 初始状态 */
  opacity: 0;
  transform: translateY(20px);
  transition: opacity 500ms cubic-bezier(0.16, 1, 0.3, 1), 
              transform 500ms cubic-bezier(0.16, 1, 0.3, 1);
}

.quick-actions.animate-in {
  opacity: 1;
  transform: translateY(0);
}

.action-btn {
  flex: 1;
  background: white;
  border: 1px solid rgba(156, 163, 175, 0.15);
  border-radius: 16px;
  padding: 14px 18px;
  cursor: pointer;
  display: flex;
  flex-direction: column;
  align-items: flex-start;
  gap: 6px;
  transition: all 280ms cubic-bezier(0.16, 1, 0.3, 1);
  text-align: left;
  box-shadow: 0 2px 8px rgba(30, 58, 95, 0.04), 
              0 1px 2px rgba(30, 58, 95, 0.03);
}

.action-btn:hover {
  transform: translateY(-4px);
  box-shadow: 0 8px 28px rgba(30, 58, 95, 0.1), 
              0 4px 12px rgba(30, 58, 95, 0.06);
  border-color: rgba(30, 58, 95, 0.25);
}

.action-icon-wrapper {
  width: 32px;
  height: 32px;
  border-radius: 8px;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: transform 250ms cubic-bezier(0.4, 0, 0.2, 1);
}

.action-btn:hover .action-icon-wrapper {
  transform: scale(1.05);
}

.help-btn .action-icon-wrapper {
  background: linear-gradient(135deg, rgba(30, 58, 95, 0.08) 0%, rgba(30, 58, 95, 0.04) 100%);
}

.upload-btn .action-icon-wrapper {
  background: linear-gradient(135deg, rgba(34, 197, 94, 0.08) 0%, rgba(34, 197, 94, 0.04) 100%);
}

.action-icon {
  font-size: 16px;
}

.help-btn .action-icon {
  color: #1e3a5f;
}

.upload-btn .action-icon {
  color: #22c55e;
}

.action-text {
  font-size: 14px;
  font-weight: 600;
  color: #111827;
}

.action-hint {
  font-size: 11px;
  color: #6b7280;
}

/* ============================================
   卡片滚动触发动画
   ============================================ */

.section {
  margin-bottom: 56px;
}

.section-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  margin-bottom: 28px;
}

.section-title-wrap {
  display: flex;
  align-items: center;
  gap: 14px;
}

.section-icon-wrapper {
  width: 40px;
  height: 40px;
  border-radius: 10px;
  background: rgba(30, 58, 95, 0.08);
  display: flex;
  align-items: center;
  justify-content: center;
}

.section-icon-wrapper.accent {
  background: rgba(99, 102, 241, 0.08);
}

.section-icon-wrapper.success {
  background: rgba(34, 197, 94, 0.08);
}

.section-icon {
  font-size: 18px;
  color: #1e3a5f;
}

.section-icon-wrapper.accent .section-icon {
  color: #6366f1;
}

.section-icon-wrapper.success .section-icon {
  color: #22c55e;
}

.section-title-wrap h2 {
  font-size: 24px;
  font-weight: 700;
  color: #111827;
  margin: 0 0 4px 0;
  letter-spacing: -0.02em;
}

.section-subtitle {
  font-size: 14px;
  color: #6b7280;
  margin: 0;
}

/* 课程网格 */
.course-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 20px;
}

.course-grid.recommended {
  grid-template-columns: repeat(3, 1fr);
}

/* 卡片入场动画 */
.course-card {
  background: white;
  border-radius: 16px;
  padding: 24px;
  border: 1px solid rgba(156, 163, 175, 0.1);
  cursor: pointer;
  transition: all 480ms cubic-bezier(0.16, 1, 0.3, 1);
  
  /* 初始状态 - 隐藏在下方 */
  opacity: 0;
  transform: translateY(35px);
}

.course-card.card-animate-in {
  opacity: 1;
  transform: translateY(0);
}

/* 卡片 Hover 效果 */
.course-card:hover {
  transform: translateY(-6px);
  box-shadow: 0 16px 40px rgba(17, 24, 39, 0.08);
  border-color: rgba(30, 58, 95, 0.15);
}

.course-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  margin-bottom: 18px;
}

.course-icon-wrapper {
  width: 56px;
  height: 56px;
  border-radius: 12px;
  background: linear-gradient(135deg, rgba(30, 58, 95, 0.06) 0%, rgba(30, 58, 95, 0.03) 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  transition: transform 250ms cubic-bezier(0.4, 0, 0.2, 1);
}

.course-card:hover .course-icon-wrapper {
  transform: scale(1.05);
}

.course-icon-wrapper.featured {
  background: linear-gradient(135deg, rgba(99, 102, 241, 0.08) 0%, rgba(99, 102, 241, 0.04) 100%);
}

.course-icon {
  font-size: 26px;
}

.course-progress-ring {
  position: relative;
  width: 40px;
  height: 40px;
}

.progress-circle {
  width: 100%;
  height: 100%;
  transform: rotate(-90deg);
}

.progress-bg {
  stroke: rgba(156, 163, 175, 0.15);
}

.progress-fill {
  stroke: #22c55e;
  transition: stroke-dasharray 500ms cubic-bezier(0.16, 1, 0.3, 1);
}

.progress-text {
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  font-size: 11px;
  font-weight: 600;
  color: #22c55e;
}

.course-name {
  font-size: 16px;
  font-weight: 600;
  color: #111827;
  margin: 0 0 6px 0;
  transition: color 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.course-card:hover .course-name {
  color: #1e3a5f;
}

.course-teacher {
  font-size: 13px;
  color: #6b7280;
  margin: 0 0 14px 0;
}

.course-meta {
  display: flex;
  align-items: center;
  gap: 16px;
  flex-wrap: nowrap;
}

.meta-item {
  font-size: 12px;
  color: #9ca3af;
  display: flex;
  align-items: center;
  gap: 4px;
  white-space: nowrap;
}

.meta-item.rating {
  color: #f59e0b;
  font-weight: 600;
}

.meta-icon {
  font-size: 12px;
}

.join-btn {
  width: 100%;
  padding: 10px 20px;
  margin-top: 14px;
  font-size: 13px;
  font-weight: 600;
  color: #1e3a5f;
  background: rgba(30, 58, 95, 0.06);
  border: none;
  border-radius: 10px;
  cursor: pointer;
  transition: all 220ms cubic-bezier(0.4, 0, 0.2, 1);
}

.join-btn:hover {
  background: rgba(30, 58, 95, 0.1);
  box-shadow: 0 2px 8px rgba(30, 58, 95, 0.08);
}

.join-btn.joined {
  color: #22c55e;
  background: rgba(34, 197, 94, 0.08);
}

.join-btn.joined:hover {
  background: rgba(34, 197, 94, 0.12);
  box-shadow: 0 2px 8px rgba(34, 197, 94, 0.1);
}

/* ============================================
   热门笔记
   ============================================ */

.notes-list {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.note-card {
  background: white;
  border-radius: 14px;
  padding: 22px 24px;
  display: flex;
  justify-content: space-between;
  align-items: center;
  border: 1px solid rgba(156, 163, 175, 0.08);
  cursor: pointer;
  transition: all 450ms cubic-bezier(0.16, 1, 0.3, 1);
  
  /* 初始状态 */
  opacity: 0;
  transform: translateY(30px);
}

.note-card.card-animate-in {
  opacity: 1;
  transform: translateY(0);
}

.note-card:hover {
  transform: translateY(-3px);
  box-shadow: 0 10px 28px rgba(17, 24, 39, 0.06);
  border-color: rgba(30, 58, 95, 0.12);
}

.note-content {
  flex: 1;
  min-width: 0;
}

.note-title {
  font-size: 15px;
  font-weight: 600;
  color: #111827;
  margin: 0 0 10px 0;
  transition: color 200ms cubic-bezier(0.4, 0, 0.2, 1);
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.note-card:hover .note-title {
  color: #1e3a5f;
}

.note-meta {
  display: flex;
  align-items: center;
  gap: 16px;
  flex-wrap: nowrap;
}

.note-course {
  font-size: 13px;
  color: #22c55e;
  background: rgba(34, 197, 94, 0.08);
  padding: 3px 10px;
  border-radius: 12px;
  transition: background 200ms cubic-bezier(0.4, 0, 0.2, 1);
  white-space: nowrap;
}

.note-card:hover .note-course {
  background: rgba(34, 197, 94, 0.12);
}

.note-author {
  font-size: 13px;
  color: #9ca3af;
  display: flex;
  align-items: center;
  gap: 4px;
  white-space: nowrap;
}

.user-icon {
  font-size: 13px;
}

.note-stats {
  display: flex;
  align-items: center;
  gap: 20px;
}

.note-stat {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 13px;
  color: #9ca3af;
}

.note-stat .stat-icon {
  font-size: 14px;
}

.like-icon {
  font-size: 14px;
}

.download-btn {
  padding: 9px 20px;
  font-size: 13px;
  font-weight: 600;
  color: #1e3a5f;
  background: rgba(30, 58, 95, 0.06);
  border: none;
  border-radius: 9px;
  cursor: pointer;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.download-btn:hover {
  background: rgba(34, 197, 94, 0.08);
  color: #22c55e;
  box-shadow: 0 2px 8px rgba(34, 197, 94, 0.12);
}

/* ============================================
   响应式设计
   ============================================ */

@media (max-width: 1024px) {
  .course-grid {
    grid-template-columns: repeat(2, 1fr);
  }
  
  .course-grid.recommended {
    grid-template-columns: repeat(2, 1fr);
  }
  
  .welcome-content {
    flex-direction: column;
    align-items: flex-start;
    gap: 32px;
  }
  
  .welcome-stats {
    width: 100%;
    justify-content: space-between;
  }
}

@media (max-width: 768px) {
  .welcome-inner {
    padding: 40px 24px;
  }
  
  .welcome-greeting h1 {
    font-size: 26px;
  }
  
  .course-grid {
    grid-template-columns: 1fr;
  }
  
  .course-grid.recommended {
    grid-template-columns: 1fr;
  }
  
  .quick-actions {
    flex-direction: column;
  }
  
  .action-btn {
    flex-direction: row;
    align-items: center;
  }
  
  .action-text-wrapper {
    flex: 1;
  }
  
  .note-card {
    flex-direction: column;
    align-items: flex-start;
    gap: 16px;
  }
  
  .note-stats {
    width: 100%;
    justify-content: space-between;
  }
}
</style>
