<script setup>
import { ref, computed, defineEmits, onMounted } from 'vue';
import { Download } from '@element-plus/icons-vue';
import { useIntersectionObserver } from '@vueuse/core';

const emit = defineEmits(['navigate']);

const searchKeyword = ref('');
const selectedCategory = ref('all');
const selectedType = ref('all');
const joinedCourseIds = ref([]);

const categories = ref([
  { id: 'all', name: '全部', icon: '📚' },
  { id: 'computer', name: '计算机', icon: '💻' },
  { id: 'math', name: '数学', icon: '📐' },
  { id: 'english', name: '英语', icon: '🔤' },
  { id: 'economics', name: '经管', icon: '💼' },
  { id: 'physics', name: '物理', icon: '⚛️' },
  { id: 'other', name: '其他', icon: '📖' },
]);

const courseTypes = ref([
  { id: 'all', name: '全部性质' },
  { id: 'required', name: '必修' },
  { id: 'elective', name: '选修' },
  { id: 'general', name: '通识' },
]);

const allCourses = ref([
  { id: 1, name: '数据结构', teacher: '张教授', studentCount: 256, rating: 4.8, category: 'computer', icon: '🧮', courseType: 'required', description: '计算机专业核心课程，学习基本数据结构及其算法实现' },
  { id: 2, name: '人工智能导论', teacher: '陈教授', studentCount: 234, rating: 4.8, category: 'computer', icon: '🤖', courseType: 'elective', description: '介绍人工智能的基本概念、发展历史及主要应用领域' },
  { id: 3, name: '计算机网络', teacher: '赵老师', studentCount: 189, rating: 4.6, category: 'computer', icon: '🌐', courseType: 'required', description: '系统学习计算机网络体系结构、协议及应用' },
  { id: 4, name: '操作系统', teacher: '刘老师', studentCount: 145, rating: 4.5, category: 'computer', icon: '🖥️', courseType: 'required', description: '深入理解操作系统原理，包括进程管理、内存管理等' },
  { id: 5, name: '高等数学', teacher: '李教授', studentCount: 312, rating: 4.7, category: 'math', icon: '📐', courseType: 'required', description: '理工科必修基础课程，涵盖微积分、级数等内容' },
  { id: 6, name: '线性代数', teacher: '王教授', studentCount: 287, rating: 4.6, category: 'math', icon: '📊', courseType: 'required', description: '学习向量空间、矩阵运算及线性变换等内容' },
  { id: 7, name: '概率论与数理统计', teacher: '张老师', studentCount: 245, rating: 4.5, category: 'math', icon: '📈', courseType: 'required', description: '掌握概率论基础及统计推断方法' },
  { id: 8, name: '大学英语', teacher: '刘老师', studentCount: 345, rating: 4.4, category: 'english', icon: '🔤', courseType: 'general', description: '提升英语听说读写能力，培养跨文化交际能力' },
  { id: 9, name: '商务英语', teacher: '陈老师', studentCount: 178, rating: 4.6, category: 'english', icon: '💼', courseType: 'elective', description: '学习商务场景下的英语应用及商务沟通技巧' },
  { id: 10, name: '微观经济学', teacher: '王教授', studentCount: 215, rating: 4.5, category: 'economics', icon: '📉', courseType: 'elective', description: '研究个体经济单位的行为及市场机制运行' },
  { id: 11, name: '管理学原理', teacher: '李教授', studentCount: 198, rating: 4.4, category: 'economics', icon: '📋', courseType: 'general', description: '系统介绍管理的基本理论、职能和方法' },
  { id: 12, name: '大学物理', teacher: '赵教授', studentCount: 267, rating: 4.5, category: 'physics', icon: '⚛️', courseType: 'required', description: '理工科基础课程，涵盖力学、热学、电磁学等' },
  { id: 13, name: '量子力学基础', teacher: '孙老师', studentCount: 134, rating: 4.7, category: 'physics', icon: '🔬', courseType: 'elective', description: '介绍量子力学的基本概念和数学框架' },
  { id: 14, name: '软件工程', teacher: '周教授', studentCount: 167, rating: 4.7, category: 'computer', icon: '🛠️', courseType: 'required', description: '学习软件开发的生命周期、方法学和项目管理' },
  { id: 15, name: '艺术鉴赏', teacher: '吴老师', studentCount: 189, rating: 4.3, category: 'other', icon: '🎨', courseType: 'general', description: '培养艺术审美能力，了解中外艺术发展历程' },
  { id: 16, name: '心理学导论', teacher: '郑老师', studentCount: 223, rating: 4.5, category: 'other', icon: '🧠', courseType: 'general', description: '介绍心理学的基本概念、主要流派及研究方法' },
]);

const loadJoinedCourses = () => {
  const saved = localStorage.getItem('joinedCourses');
  if (saved) {
    joinedCourseIds.value = JSON.parse(saved);
  } else {
    joinedCourseIds.value = [1, 2, 3, 4];
    localStorage.setItem('joinedCourses', JSON.stringify(joinedCourseIds.value));
  }
};

const isCourseJoined = (courseId) => {
  return joinedCourseIds.value.includes(courseId);
};

const filteredCourses = computed(() => {
  let courses = allCourses.value;
  
  if (selectedCategory.value !== 'all') {
    courses = courses.filter(course => course.category === selectedCategory.value);
  }
  
  if (selectedType.value !== 'all') {
    courses = courses.filter(course => course.courseType === selectedType.value);
  }
  
  if (searchKeyword.value.trim()) {
    const keyword = searchKeyword.value.toLowerCase();
    courses = courses.filter(course => 
      course.name.toLowerCase().includes(keyword) || 
      course.teacher.toLowerCase().includes(keyword)
    );
  }
  
  return courses;
});

const getCourseTypeLabel = (type) => {
  const labels = { required: '必修', elective: '选修', general: '通识' };
  return labels[type] || type;
};

const getCourseTypeClass = (type) => {
  const classes = { required: 'type-required', elective: 'type-elective', general: 'type-general' };
  return classes[type] || '';
};

const coursesVisible = ref(false);
const coursesRef = ref(null);

useIntersectionObserver(coursesRef, ([{ isIntersecting }]) => {
  if (isIntersecting) {
    coursesVisible.value = true;
  }
}, { threshold: 0.05 });

const handleSearch = () => {
  coursesVisible.value = false;
  setTimeout(() => {
    coursesVisible.value = true;
  }, 100);
};

const handleCategoryChange = (categoryId) => {
  selectedCategory.value = categoryId;
  coursesVisible.value = false;
  setTimeout(() => {
    coursesVisible.value = true;
  }, 100);
};

const handleJoinCourse = (course) => {
  if (!joinedCourseIds.value.includes(course.id)) {
    joinedCourseIds.value.push(course.id);
    localStorage.setItem('joinedCourses', JSON.stringify(joinedCourseIds.value));
    alert(`成功加入课程「${course.name}」！`);
  }
};

const handleCourseClick = (course) => {
  emit('navigate', 'course-detail', { id: course.id });
};

onMounted(() => {
  loadJoinedCourses();
});
</script>

<template>
  <div class="course-page">
    <!-- 页面内容 -->
    <main class="web-container course-container">
      <!-- 页面标题区域 -->
      <div class="page-header">
        <h1 class="page-title">全部课程</h1>
        <p class="page-subtitle">发现更多优质课程，提升你的学习之旅</p>
      </div>

      <!-- 搜索和筛选区域 -->
      <div class="search-section">
        <div class="search-bar-large">
          <input
            v-model="searchKeyword"
            type="text"
            placeholder="搜索课程名称或老师..."
            class="search-input-large"
            @keyup.enter="handleSearch"
          />
        </div>
        <div class="type-filter">
          <span class="filter-label">课程性质：</span>
          <button
            v-for="type in courseTypes"
            :key="type.id"
            class="type-filter-btn"
            :class="{ active: selectedType === type.id }"
            @click="selectedType = type.id"
          >
            {{ type.name }}
          </button>
        </div>
      </div>

      <!-- 主体内容 -->
      <div class="course-content">
        <!-- 分类侧边栏 -->
        <aside class="categories-sidebar">
          <h3 class="sidebar-title">课程分类</h3>
          <nav class="category-list">
            <button
              v-for="category in categories"
              :key="category.id"
              class="category-item"
              :class="{ active: selectedCategory === category.id }"
              @click="handleCategoryChange(category.id)"
            >
              <span class="category-icon">{{ category.icon }}</span>
              <span class="category-name">{{ category.name }}</span>
            </button>
          </nav>
        </aside>

        <!-- 课程列表区域 -->
        <section class="courses-area">
          <!-- 结果统计 -->
          <div class="results-header">
            <span class="results-count">共 {{ filteredCourses.length }} 门课程</span>
          </div>

          <!-- 课程卡片网格 -->
          <div ref="coursesRef" class="courses-grid">
            <article
              v-for="(course, index) in filteredCourses"
              :key="course.id"
              class="course-card"
              :style="{
                transitionDelay: coursesVisible ? `${index * 50}ms` : '0ms',
              }"
              :class="{ 'card-animate-in': coursesVisible }"
              @click="handleCourseClick(course)"
            >
              <div class="course-icon-wrapper">
                <span class="course-icon">{{ course.icon }}</span>
              </div>
              <div class="course-header-row">
                <h3 class="course-name">{{ course.name }}</h3>
                <span class="course-type-tag" :class="getCourseTypeClass(course.courseType)">
                  {{ getCourseTypeLabel(course.courseType) }}
                </span>
              </div>
              <p class="course-teacher">{{ course.teacher }}</p>
              <p class="course-desc">{{ course.description }}</p>
              <div class="course-meta">
                <span class="meta-item rating">
                  <span class="star">⭐</span>
                  {{ course.rating }}
                </span>
                <span class="meta-item">
                  <Download class="meta-icon" />
                  {{ course.studentCount }} 人已加入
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

          <!-- 空状态 -->
          <div v-if="filteredCourses.length === 0" class="empty-state">
            <span class="empty-icon">🔍</span>
            <h3 class="empty-title">未找到相关课程</h3>
            <p class="empty-desc">请尝试其他搜索关键词或选择其他分类</p>
          </div>
        </section>
      </div>
    </main>
  </div>
</template>

<style scoped>
.course-page {
  min-height: 100vh;
  background: #fafbfc;
}

/* 页面标题 */
.page-header {
  padding: 16px 0 20px;
}

.page-title {
  font-size: 32px;
  font-weight: 700;
  color: #111827;
  margin: 0 0 8px 0;
}

.page-subtitle {
  font-size: 15px;
  color: #6b7280;
  margin: 0;
}

/* 搜索区域 */
.search-section {
  margin-bottom: 28px;
}

.search-bar-large {
  display: flex;
  align-items: center;
  background: white;
  border: 1px solid rgba(156, 163, 175, 0.15);
  border-radius: 12px;
  padding: 12px 20px;
  height: 48px;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.search-bar-large:focus-within {
  border-color: rgba(30, 58, 95, 0.3);
  box-shadow: 0 0 0 3px rgba(30, 58, 95, 0.04);
}

.search-bar-large .search-icon {
  font-size: 18px;
  color: #9ca3af;
  margin-right: 12px;
}

.search-input-large {
  flex: 1;
  background: transparent;
  border: none;
  outline: none;
  font-size: 15px;
  color: #111827;
}

/* 主体内容布局 */
.course-content {
  display: flex;
  gap: 24px;
}

/* 分类侧边栏 */
.categories-sidebar {
  flex: 0 0 180px;
  background: white;
  border-radius: 16px;
  padding: 20px;
  border: 1px solid rgba(156, 163, 175, 0.08);
}

.sidebar-title {
  font-size: 14px;
  font-weight: 600;
  color: #111827;
  margin: 0 0 16px 0;
  padding-left: 8px;
}

.category-list {
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.category-item {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 10px 12px;
  border-radius: 10px;
  background: transparent;
  border: none;
  cursor: pointer;
  font-size: 14px;
  color: #6b7280;
  transition: all 180ms cubic-bezier(0.4, 0, 0.2, 1);
  text-align: left;
}

.category-item:hover {
  background: rgba(30, 58, 95, 0.04);
  color: #1e3a5f;
}

.category-item.active {
  background: rgba(30, 58, 95, 0.08);
  color: #1e3a5f;
  font-weight: 500;
}

.category-icon {
  font-size: 16px;
}

.category-name {
  flex: 1;
}

/* 课程区域 */
.courses-area {
  flex: 1;
}

.results-header {
  display: flex;
  align-items: center;
  margin-bottom: 20px;
}

.results-count {
  font-size: 14px;
  color: #6b7280;
}

/* 课程网格 */
.courses-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
  gap: 20px;
}

/* 课程卡片 */
.course-card {
  background: white;
  border-radius: 16px;
  padding: 24px;
  border: 1px solid rgba(156, 163, 175, 0.1);
  cursor: pointer;
  transition: all 480ms cubic-bezier(0.16, 1, 0.3, 1);
  opacity: 0;
  transform: translateY(35px);
}

.course-card.card-animate-in {
  opacity: 1;
  transform: translateY(0);
}

.course-card:hover {
  transform: translateY(-6px);
  box-shadow: 0 16px 40px rgba(17, 24, 39, 0.08);
  border-color: rgba(30, 58, 95, 0.15);
}

.course-icon-wrapper {
  width: 56px;
  height: 56px;
  border-radius: 12px;
  background: linear-gradient(135deg, rgba(30, 58, 95, 0.06) 0%, rgba(30, 58, 95, 0.03) 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  margin-bottom: 18px;
  transition: transform 250ms cubic-bezier(0.4, 0, 0.2, 1);
}

.course-card:hover .course-icon-wrapper {
  transform: scale(1.05);
}

.course-icon {
  font-size: 26px;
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
  margin-bottom: 16px;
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

/* 课程类型标签 */
.course-header-row {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 8px;
  margin-bottom: 6px;
}

.course-type-tag {
  font-size: 11px;
  font-weight: 500;
  padding: 2px 8px;
  border-radius: 4px;
  flex-shrink: 0;
}

.type-required {
  background: #fee2e2;
  color: #dc2626;
}

.type-elective {
  background: #dbeafe;
  color: #2563eb;
}

.type-general {
  background: #d1fae5;
  color: #059669;
}

.course-desc {
  font-size: 12px;
  color: #9ca3af;
  margin: 0 0 12px 0;
  line-height: 1.5;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

/* 课程性质筛选 */
.type-filter {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-top: 12px;
  flex-wrap: wrap;
}

.filter-label {
  font-size: 13px;
  color: #6b7280;
  font-weight: 500;
}

.type-filter-btn {
  padding: 6px 14px;
  border: 1px solid #e5e7eb;
  background: white;
  border-radius: 20px;
  font-size: 13px;
  color: #4b5563;
  cursor: pointer;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.type-filter-btn:hover {
  border-color: #3b82f6;
  color: #3b82f6;
}

.type-filter-btn.active {
  background: #1e3a5f;
  color: white;
  border-color: #1e3a5f;
}

.join-btn {
  width: 100%;
  background: linear-gradient(135deg, #1e3a5f 0%, #2d4a6f 100%);
  color: white;
  border: none;
  border-radius: 10px;
  padding: 12px;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.join-btn:hover {
  transform: translateY(-1px);
  box-shadow: 0 4px 14px rgba(30, 58, 95, 0.3);
}

.join-btn:active {
  transform: translateY(0);
}

.join-btn.joined {
  background: rgba(34, 197, 94, 0.08);
  color: #22c55e;
}

.join-btn.joined:hover {
  background: rgba(34, 197, 94, 0.12);
  box-shadow: 0 2px 8px rgba(34, 197, 94, 0.1);
}

/* 空状态 */
.empty-state {
  text-align: center;
  padding: 60px 20px;
}

.empty-icon {
  font-size: 48px;
  margin-bottom: 16px;
  display: block;
}

.empty-title {
  font-size: 18px;
  font-weight: 600;
  color: #111827;
  margin: 0 0 8px 0;
}

.empty-desc {
  font-size: 14px;
  color: #9ca3af;
  margin: 0;
}

/* 响应式 */
@media (max-width: 900px) {
  .course-content {
    flex-direction: column;
  }
  
  .categories-sidebar {
    flex: none;
  }
  
  .category-list {
    flex-direction: row;
    flex-wrap: wrap;
  }
  
  .category-item {
    flex: 0 0 auto;
  }
  
  .sidebar-title {
    display: none;
  }
}

@media (max-width: 640px) {
  .page-title {
    font-size: 26px;
  }
  
  .courses-grid {
    grid-template-columns: 1fr;
  }
}
</style>