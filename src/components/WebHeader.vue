<script setup>
import { ref } from 'vue'
import { Search, User } from '@element-plus/icons-vue'

defineProps({
  activeTab: {
    type: Number,
    default: 0
  }
})

const emit = defineEmits(['tab-change'])

const searchText = ref('')
const currentUser = ref({
  name: '张明',
  major: '计算机科学',
  grade: '大二',
  courseCount: 4,
  noteCount: 1083,
  avatar: ''
})

const navItems = [
  { id: 0, label: '首页' },
  { id: 1, label: '课程' },
  { id: 2, label: '日程' },
  { id: 3, label: '个人中心' }
]

const handleSearch = () => {
  console.log('搜索:', searchText.value)
}

const handleLogout = () => {
  console.log('退出登录')
}
</script>

<template>
  <header class="web-header">
    <div class="web-container header-content">
      <!-- Logo -->
      <div class="logo">
        <div class="logo-icon-wrapper">
          <span class="logo-icon">📚</span>
        </div>
        <span class="logo-text">课伴</span>
      </div>

      <!-- 导航菜单 -->
      <nav class="nav-menu">
        <button
          v-for="item in navItems"
          :key="item.id"
          class="nav-item"
          :class="{ active: activeTab === item.id }"
          @click="emit('tab-change', item.id)"
        >
          {{ item.label }}
        </button>
      </nav>

      <!-- 搜索框 -->
      <div class="search-wrapper">
        <div class="search-box">
          <input
            v-model="searchText"
            type="text"
            placeholder="搜索课程或笔记"
            class="search-input"
            @keyup.enter="handleSearch"
          />
        </div>
      </div>

      <!-- 用户信息 -->
      <div class="user-info">
        <div class="user-details">
          <span class="user-name">{{ currentUser.name }}</span>
          <span class="user-meta">{{ currentUser.major }} · {{ currentUser.grade }}</span>
        </div>
        <div class="user-avatar-wrapper">
          <User class="user-avatar-icon" />
        </div>
      </div>
    </div>
  </header>

  <!-- 统计卡片区域 -->
  <div class="stats-section">
    <div class="stats-container">
      <div class="stat-card">
        <span class="stat-card-icon">📖</span>
        <div class="stat-card-info">
          <span class="stat-card-value">{{ currentUser.courseCount }}</span>
          <span class="stat-card-label">在学课程</span>
        </div>
      </div>
      <div class="stat-card">
        <span class="stat-card-icon">📥</span>
        <div class="stat-card-info">
          <span class="stat-card-value">{{ currentUser.noteCount }}</span>
          <span class="stat-card-label">笔记下载</span>
        </div>
      </div>
    </div>
  </div>
</template>

<style scoped>
.web-header {
  background: rgba(255, 255, 255, 0.98);
  backdrop-filter: blur(16px);
  -webkit-backdrop-filter: blur(16px);
  box-shadow: 0 1px 2px rgba(17, 24, 39, 0.04);
  position: sticky;
  top: 0;
  z-index: 100;
}

.header-content {
  display: flex;
  align-items: center;
  justify-content: space-between;
  height: 72px;
}

/* Logo */
.logo {
  display: flex;
  align-items: center;
  gap: 10px;
  cursor: pointer;
}

.logo-icon-wrapper {
  width: 40px;
  height: 40px;
  border-radius: 12px;
  background: linear-gradient(135deg, #1e3a5f 0%, #2d4a6f 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  transition: transform 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.logo:hover .logo-icon-wrapper {
  transform: scale(1.05);
}

.logo-icon {
  font-size: 20px;
}

.logo-text {
  font-size: 20px;
  font-weight: 700;
  color: #111827;
  letter-spacing: -0.02em;
}

/* 导航菜单 */
.nav-menu {
  display: flex;
  gap: 2px;
}

.nav-item {
  padding: 8px 22px;
  font-size: 14px;
  font-weight: 500;
  color: #4b5563;
  background: transparent;
  border: none;
  border-radius: 10px;
  cursor: pointer;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.nav-item:hover {
  background: rgba(30, 58, 95, 0.05);
  color: #1e3a5f;
}

.nav-item.active {
  background: rgba(30, 58, 95, 0.08);
  color: #1e3a5f;
  font-weight: 600;
}

/* 搜索框 */
.search-wrapper {
  flex: 0 0 auto;
  width: 280px;
  margin: 0 32px;
}

.search-box {
  display: flex;
  align-items: center;
  background: #f9fafb;
  border: 1px solid rgba(156, 163, 175, 0.2);
  border-radius: 10px;
  padding: 8px 16px;
  height: 40px;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.search-box:focus-within {
  border-color: rgba(30, 58, 95, 0.3);
  box-shadow: 0 0 0 3px rgba(30, 58, 95, 0.04);
  background: white;
}

.search-input {
  flex: 1;
  background: transparent;
  border: none;
  outline: none;
  font-size: 14px;
  color: #111827;
}

.search-input::placeholder {
  color: #9ca3af;
}

/* 用户信息 */
.user-info {
  display: flex;
  align-items: center;
  gap: 12px;
}

.user-details {
  display: flex;
  flex-direction: column;
  align-items: flex-end;
  gap: 2px;
}

.user-name {
  font-size: 14px;
  font-weight: 600;
  color: #374151;
  line-height: 1.2;
}

.user-meta {
  font-size: 12px;
  color: #6b7280;
  font-weight: 400;
}

/* 统计卡片区域 */
.stats-section {
  background: #f8f9fa;
  border-bottom: 1px solid rgba(156, 163, 175, 0.1);
}

.stats-container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 12px 24px;
  display: flex;
  gap: 16px;
  justify-content: flex-end;
}

.stat-card {
  display: flex;
  align-items: center;
  gap: 10px;
  background: white;
  border-radius: 12px;
  padding: 10px 16px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.04);
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.stat-card:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(30, 58, 95, 0.08);
}

.stat-card-icon {
  font-size: 20px;
}

.stat-card-info {
  display: flex;
  flex-direction: column;
}

.stat-card-value {
  font-size: 16px;
  font-weight: 700;
  color: #1e3a5f;
  line-height: 1.2;
}

.stat-card-label {
  font-size: 11px;
  color: #6b7280;
}

.user-avatar-wrapper {
  width: 38px;
  height: 38px;
  border-radius: 10px;
  background: linear-gradient(135deg, #1e3a5f 0%, #2d4a6f 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.user-avatar-wrapper:hover {
  transform: scale(1.05);
  box-shadow: 0 4px 12px rgba(30, 58, 95, 0.15);
}

.user-avatar-icon {
  font-size: 17px;
  color: white;
}

/* 响应式设计 */
@media (max-width: 1100px) {
  .nav-menu {
    display: none;
  }
  
  .search-wrapper {
    margin: 0 20px;
  }
}

@media (max-width: 768px) {
  .user-name {
    display: none;
  }
  
  .search-wrapper {
    width: 200px;
  }
}
</style>
