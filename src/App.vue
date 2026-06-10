<script setup>
import { ref, computed } from 'vue'
import WebHeader from './components/WebHeader.vue'
import HomePage from './components/HomePage.vue'
import CoursePage from './components/CoursePage.vue'
import SchedulePage from './components/SchedulePage.vue'
import ProfilePage from './components/ProfilePage.vue'
import CourseDetailPage from './components/CourseDetailPage.vue'
import NoteDetailPage from './components/NoteDetailPage.vue'
import PublishHelpPage from './components/PublishHelpPage.vue'
import HelpDetailPage from './components/HelpDetailPage.vue'
import StudyCheckinPage from './components/StudyCheckinPage.vue'
import UploadNotePage from './components/UploadNotePage.vue'

const currentTab = ref(0)
const currentPage = ref('home')
const pageParams = ref({})

const handleNavigate = (tabId) => {
  currentTab.value = tabId
  currentPage.value = ['home', 'course', 'schedule', 'profile'][tabId] || 'home'
}

const navigateTo = (page, params = {}) => {
  currentPage.value = page
  pageParams.value = params
}

const goBack = () => {
  currentPage.value = 'home'
  currentTab.value = 0
}

const showHeader = computed(() => {
  return ['home', 'course', 'schedule', 'profile'].includes(currentPage.value)
})
</script>

<template>
  <div class="web-app">
    <!-- 顶部导航栏 -->
    <WebHeader 
      v-if="showHeader"
      :active-tab="currentTab"
      @tab-change="handleNavigate"
    />

    <!-- 非主页面的返回按钮 -->
    <div v-if="!showHeader" class="back-header">
      <div class="back-container">
        <button class="back-btn" @click="goBack">
          ← 返回首页
        </button>
      </div>
    </div>

    <!-- 主内容区域 -->
    <main class="app-content">
      <transition name="page" mode="out-in">
        <HomePage v-if="currentPage === 'home'" @navigate="navigateTo" />
        <CoursePage v-else-if="currentPage === 'course'" @navigate="navigateTo" />
        <SchedulePage v-else-if="currentPage === 'schedule'" />
        <ProfilePage v-else-if="currentPage === 'profile'" />
        <CourseDetailPage v-else-if="currentPage === 'course-detail'" />
        <NoteDetailPage v-else-if="currentPage === 'note-detail'" />
        <PublishHelpPage v-else-if="currentPage === 'publish-help'" />
        <HelpDetailPage v-else-if="currentPage === 'help-detail'" />
        <StudyCheckinPage v-else-if="currentPage === 'checkin'" />
        <UploadNotePage v-else-if="currentPage === 'upload-note'" />
      </transition>
    </main>
  </div>
</template>

<style>
/* 页面切换动画 */
.page-enter-active {
  animation: slideIn 0.3s cubic-bezier(0.16, 1, 0.3, 1);
}
.page-leave-active {
  animation: slideOut 0.2s cubic-bezier(0.16, 1, 0.3, 1);
}

@keyframes slideIn {
  from {
    opacity: 0;
    transform: translateY(10px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

@keyframes slideOut {
  from {
    opacity: 1;
    transform: translateY(0);
  }
  to {
    opacity: 0;
    transform: translateY(-8px);
  }
}

.back-header {
  background: white;
  border-bottom: 1px solid #e5e7eb;
  padding: 12px 0;
  position: sticky;
  top: 0;
  z-index: 100;
}

.back-container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 24px;
}

.back-btn {
  display: flex;
  align-items: center;
  gap: 6px;
  background: none;
  border: none;
  font-size: 14px;
  color: #1e3a5f;
  cursor: pointer;
  padding: 8px 12px;
  border-radius: 8px;
  transition: background 200ms ease;
}

.back-btn:hover {
  background: rgba(30, 58, 95, 0.06);
}

.page-placeholder {
  padding: 80px 20px;
  text-align: center;
  color: #6b7280;
}

.page-placeholder h2 {
  font-size: 24px;
  font-weight: 600;
  color: #111827;
  margin: 0 0 12px 0;
}

.page-placeholder p {
  font-size: 14px;
  margin: 0;
}
</style>