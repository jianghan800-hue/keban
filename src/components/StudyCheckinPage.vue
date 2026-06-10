<script setup>
import { ref, computed } from 'vue'
import { Calendar } from '@element-plus/icons-vue'

const today = new Date()
const currentMonth = ref(today.getMonth())
const currentYear = ref(today.getFullYear())

const checkins = ref([
  { date: '2024-03-01', checked: true, studyTime: 120 },
  { date: '2024-03-02', checked: true, studyTime: 90 },
  { date: '2024-03-03', checked: true, studyTime: 150 },
  { date: '2024-03-04', checked: true, studyTime: 60 },
  { date: '2024-03-05', checked: true, studyTime: 180 },
  { date: '2024-03-06', checked: true, studyTime: 100 },
  { date: '2024-03-07', checked: true, studyTime: 140 },
  { date: '2024-03-08', checked: false, studyTime: 0 },
  { date: '2024-03-09', checked: true, studyTime: 80 },
  { date: '2024-03-10', checked: true, studyTime: 160 },
  { date: '2024-03-11', checked: true, studyTime: 110 },
  { date: '2024-03-12', checked: true, studyTime: 130 },
  { date: '2024-03-13', checked: true, studyTime: 95 },
  { date: '2024-03-14', checked: true, studyTime: 170 },
  { date: '2024-03-15', checked: false, studyTime: 0 },
])

const badges = ref([
  { id: 1, name: '初露锋芒', description: '完成第一次打卡', icon: '🌱', progress: 100, unlocked: true },
  { id: 2, name: '坚持不懈', description: '连续打卡7天', icon: '🔥', progress: 100, unlocked: true },
  { id: 3, name: '学霸养成', description: '连续打卡14天', icon: '📚', progress: 100, unlocked: true },
  { id: 4, name: '持之以恒', description: '连续打卡30天', icon: '⭐', progress: 66, unlocked: false },
  { id: 5, name: '学习达人', description: '累计学习100小时', icon: '🏆', progress: 75, unlocked: false },
  { id: 6, name: '笔记大师', description: '上传10篇笔记', icon: '✏️', progress: 50, unlocked: false },
])

const streak = computed(() => {
  let count = 0
  const todayStr = `${today.getFullYear()}-${String(today.getMonth() + 1).padStart(2, '0')}-${String(today.getDate()).padStart(2, '0')}`
  
  for (let i = checkins.value.length - 1; i >= 0; i--) {
    if (checkins.value[i].checked) {
      count++
    } else {
      if (checkins.value[i].date === todayStr) {
        count = 0
      }
      break
    }
  }
  return count
})

const totalStudyTime = computed(() => {
  return checkins.value.reduce((sum, day) => sum + day.studyTime, 0)
})

const totalDays = computed(() => {
  return checkins.value.filter(day => day.checked).length
})

const checkinToday = () => {
  const todayStr = `${today.getFullYear()}-${String(today.getMonth() + 1).padStart(2, '0')}-${String(today.getDate()).padStart(2, '0')}`
  const todayCheckin = checkins.value.find(day => day.date === todayStr)
  
  if (todayCheckin && !todayCheckin.checked) {
    todayCheckin.checked = true
    todayCheckin.studyTime = 60
    alert('打卡成功！继续保持！')
  } else if (todayCheckin && todayCheckin.checked) {
    alert('今天已经打卡过了！')
  }
}

const getDaysInMonth = (year, month) => {
  return new Date(year, month + 1, 0).getDate()
}

const getFirstDayOfMonth = (year, month) => {
  return new Date(year, month, 1).getDay()
}
</script>

<template>
  <div class="study-checkin-page">
    <div class="stats-section">
      <div class="stat-card primary">
        <div class="stat-icon-wrapper">
          <span class="stat-icon">🔥</span>
        </div>
        <div class="stat-info">
          <div class="stat-value">{{ streak }}</div>
          <div class="stat-label">连续打卡天数</div>
        </div>
      </div>
      <div class="stat-card">
        <div class="stat-icon-wrapper">
          <span class="stat-icon">🎯</span>
        </div>
        <div class="stat-info">
          <div class="stat-value">{{ totalDays }}</div>
          <div class="stat-label">本月打卡天数</div>
        </div>
      </div>
      <div class="stat-card">
        <div class="stat-icon-wrapper">
          <Calendar class="stat-icon" />
        </div>
        <div class="stat-info">
          <div class="stat-value">{{ totalStudyTime }}h</div>
          <div class="stat-label">累计学习时长</div>
        </div>
      </div>
    </div>

    <div class="checkin-section">
      <button class="checkin-btn" @click="checkinToday">
        <div class="checkin-icon">
          <span class="icon">🏆</span>
        </div>
        <div class="checkin-text">
          <span class="checkin-title">今日打卡</span>
          <span class="checkin-date">{{ today.getMonth() + 1 }}月{{ today.getDate() }}日</span>
        </div>
        <span class="arrow">→</span>
      </button>
    </div>

    <div class="calendar-section">
      <div class="section-header">
        <h2 class="section-title">打卡日历</h2>
        <div class="month-nav">
          <button class="nav-btn" @click="currentMonth--">←</button>
          <span class="month-text">{{ currentYear }}年{{ currentMonth + 1 }}月</span>
          <button class="nav-btn" @click="currentMonth++">→</button>
        </div>
      </div>
      <div class="calendar">
        <div class="calendar-header">
          <span v-for="day in ['日', '一', '二', '三', '四', '五', '六']" :key="day" class="day-name">
            {{ day }}
          </span>
        </div>
        <div class="calendar-body">
          <div 
            v-for="i in getFirstDayOfMonth(currentYear, currentMonth)" 
            :key="'empty-' + i" 
            class="empty-cell"
          ></div>
          <div 
            v-for="day in getDaysInMonth(currentYear, currentMonth)" 
            :key="day" 
            class="day-cell"
            :class="{ 
              checked: checkins.find(c => c.date === `${currentYear}-${String(currentMonth + 1).padStart(2, '0')}-${String(day).padStart(2, '0')}`)?.checked,
              today: day === today.getDate() && currentMonth === today.getMonth() && currentYear === today.getFullYear()
            }"
          >
            {{ day }}
          </div>
        </div>
      </div>
      <div class="calendar-legend">
        <span class="legend-item">
          <span class="legend-dot checked"></span>
          已打卡
        </span>
        <span class="legend-item">
          <span class="legend-dot"></span>
          未打卡
        </span>
      </div>
    </div>

    <div class="badges-section">
      <h2 class="section-title">成就勋章</h2>
      <div class="badges-grid">
        <div 
          v-for="badge in badges" 
          :key="badge.id" 
          class="badge-card"
          :class="{ unlocked: badge.unlocked }"
        >
          <div class="badge-icon">{{ badge.icon }}</div>
          <div class="badge-info">
            <h3 class="badge-name">{{ badge.name }}</h3>
            <p class="badge-desc">{{ badge.description }}</p>
          </div>
          <div v-if="!badge.unlocked" class="badge-progress">
            <div class="progress-bar">
              <div class="progress-fill" :style="{ width: badge.progress + '%' }"></div>
            </div>
            <span class="progress-text">{{ badge.progress }}%</span>
          </div>
          <div v-else class="badge-unlocked-badge">
            <span class="award-icon">⭐</span>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<style scoped>
.study-checkin-page {
  max-width: 800px;
  margin: 0 auto;
  padding: 0 24px;
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.stats-section {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 12px;
}

.stat-card {
  background: white;
  border-radius: 12px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.04);
  padding: 16px;
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8px;
}

.stat-card.primary {
  background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%);
  color: white;
}

.stat-icon-wrapper {
  width: 44px;
  height: 44px;
  border-radius: 12px;
  background: rgba(0, 0, 0, 0.1);
  display: flex;
  align-items: center;
  justify-content: center;
}

.stat-icon {
  font-size: 22px;
}

.stat-info {
  text-align: center;
}

.stat-value {
  font-size: 24px;
  font-weight: 700;
}

.stat-label {
  font-size: 12px;
  opacity: 0.8;
}

.checkin-section {
  margin-top: 8px;
}

.checkin-btn {
  width: 100%;
  background: linear-gradient(135deg, #1e3a5f 0%, #2d4a6f 100%);
  border: none;
  border-radius: 12px;
  padding: 20px;
  display: flex;
  align-items: center;
  gap: 16px;
  cursor: pointer;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.checkin-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 16px rgba(30, 58, 95, 0.3);
}

.checkin-icon {
  width: 56px;
  height: 56px;
  border-radius: 14px;
  background: rgba(255, 255, 255, 0.2);
  display: flex;
  align-items: center;
  justify-content: center;
}

.checkin-icon .icon {
  font-size: 28px;
  color: #fbbf24;
}

.checkin-text {
  flex: 1;
  text-align: left;
}

.checkin-title {
  display: block;
  font-size: 18px;
  font-weight: 600;
  color: white;
}

.checkin-date {
  display: block;
  font-size: 13px;
  color: rgba(255, 255, 255, 0.8);
  margin-top: 4px;
}

.arrow {
  font-size: 20px;
  color: rgba(255, 255, 255, 0.8);
}

.calendar-section,
.badges-section {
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
  font-size: 16px;
  font-weight: 600;
  color: #1f2937;
  margin: 0 0 16px 0;
}

.calendar-section .section-title {
  margin-bottom: 0;
}

.month-nav {
  display: flex;
  align-items: center;
  gap: 12px;
}

.nav-btn {
  width: 32px;
  height: 32px;
  border: none;
  border-radius: 8px;
  background: #f3f4f6;
  font-size: 14px;
  cursor: pointer;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.nav-btn:hover {
  background: #e5e7eb;
}

.month-text {
  font-size: 14px;
  font-weight: 500;
  color: #374151;
}

.calendar {
  margin-top: 16px;
}

.calendar-header {
  display: grid;
  grid-template-columns: repeat(7, 1fr);
  gap: 4px;
  margin-bottom: 8px;
}

.day-name {
  text-align: center;
  font-size: 13px;
  color: #9ca3af;
  padding: 8px 0;
}

.calendar-body {
  display: grid;
  grid-template-columns: repeat(7, 1fr);
  gap: 4px;
}

.day-cell,
.empty-cell {
  aspect-ratio: 1;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 14px;
  border-radius: 8px;
  cursor: pointer;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.day-cell:hover {
  background: #f3f4f6;
}

.day-cell.checked {
  background: #1e3a5f;
  color: white;
}

.day-cell.today {
  border: 2px solid #1e3a5f;
}

.day-cell.today.checked {
  border-color: #fbbf24;
}

.calendar-legend {
  display: flex;
  justify-content: center;
  gap: 24px;
  margin-top: 16px;
}

.legend-item {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 13px;
  color: #6b7280;
}

.legend-dot {
  width: 12px;
  height: 12px;
  border-radius: 50%;
  background: #e5e7eb;
}

.legend-dot.checked {
  background: #1e3a5f;
}

.badges-grid {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 12px;
}

.badge-card {
  background: #f9fafb;
  border-radius: 12px;
  padding: 16px;
  display: flex;
  align-items: center;
  gap: 12px;
  opacity: 0.6;
}

.badge-card.unlocked {
  opacity: 1;
  background: white;
  border: 1px solid #e5e7eb;
}

.badge-icon {
  font-size: 32px;
}

.badge-info {
  flex: 1;
}

.badge-name {
  font-size: 14px;
  font-weight: 600;
  color: #1f2937;
  margin: 0 0 4px 0;
}

.badge-desc {
  font-size: 12px;
  color: #6b7280;
  margin: 0;
}

.badge-progress {
  width: 60px;
}

.progress-bar {
  height: 6px;
  background: #e5e7eb;
  border-radius: 3px;
  overflow: hidden;
  margin-bottom: 4px;
}

.progress-fill {
  height: 100%;
  background: #f59e0b;
  border-radius: 3px;
  transition: width 300ms ease;
}

.progress-text {
  font-size: 11px;
  color: #f59e0b;
}

.badge-unlocked-badge {
  width: 24px;
  height: 24px;
  border-radius: 50%;
  background: #fbbf24;
  display: flex;
  align-items: center;
  justify-content: center;
}

.award-icon {
  font-size: 12px;
  color: white;
}

@media (max-width: 768px) {
  .stats-section {
    grid-template-columns: 1fr;
  }
  
  .badges-grid {
    grid-template-columns: 1fr;
  }
}
</style>