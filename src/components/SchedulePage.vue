<script setup>
import { ref, computed, defineEmits } from 'vue'
import { 
  Calendar, 
  User
} from '@element-plus/icons-vue'
import { useIntersectionObserver } from '@vueuse/core'

const emit = defineEmits(['navigate'])

// 当前激活的Tab
const activeTab = ref('today')

// 模拟数据
const currentUser = ref({
  name: '张明',
  avatar: ''
})

// 今日日程
const todayClasses = ref([
  { id: 1, name: '高等数学', teacher: '李教授', time: '08:00 - 09:40', classroom: '逸夫楼A301', color: '#3b82f6' },
  { id: 2, name: '数据结构', teacher: '张教授', time: '10:00 - 11:40', classroom: '计算机楼B205', color: '#10b981' },
  { id: 3, name: '大学英语', teacher: '刘老师', time: '14:00 - 15:40', classroom: '外语楼C102', color: '#f59e0b' },
])

// 本周课程
const weekClasses = ref([
  { id: 1, name: '高等数学', teacher: '李教授', time: '周一、周三 08:00-09:40', students: 312, day: '周一', color: '#3b82f6' },
  { id: 2, name: '数据结构', teacher: '张教授', time: '周一、周四 10:00-11:40', students: 256, day: '周一', color: '#10b981' },
  { id: 3, name: '大学英语', teacher: '刘老师', time: '周一、周五 14:00-15:40', students: 345, day: '周一', color: '#f59e0b' },
  { id: 4, name: '线性代数', teacher: '王教授', time: '周二、周四 08:00-09:40', students: 287, day: '周二', color: '#8b5cf6' },
  { id: 5, name: '计算机网络', teacher: '赵老师', time: '周二、周五 10:00-11:40', students: 189, day: '周二', color: '#ec4899' },
  { id: 6, name: '人工智能导论', teacher: '陈教授', time: '周三 14:00-16:30', students: 234, day: '周三', color: '#06b6d4' },
  { id: 7, name: '操作系统', teacher: '刘老师', time: '周四 14:00-15:40', students: 145, day: '周四', color: '#84cc16' },
  { id: 8, name: '软件工程', teacher: '周教授', time: '周五 08:00-09:40', students: 167, day: '周五', color: '#f97316' },
])

const weekDays = ['周一', '周二', '周三', '周四', '周五']

const getClassesByDay = (day) => {
  return weekClasses.value.filter(c => c.day === day)
}

// 待办事项
const todos = ref([
  { id: 1, title: '整理数据结构课堂笔记', type: 'note', completed: false, deadline: '2024-03-20 23:59', reminder: '2024-03-20 20:00' },
  { id: 2, title: '上传高等数学作业', type: 'upload', completed: false, deadline: '2024-03-21 12:00', reminder: '2024-03-21 09:00' },
  { id: 3, title: '回复同学的求助问题', type: 'help', completed: false, deadline: '2024-03-22 18:00', reminder: '2024-03-22 15:00' },
  { id: 4, title: '预习人工智能导论第三章', type: 'study', completed: false, deadline: '2024-03-23 08:00', reminder: '2024-03-22 21:00' },
  { id: 5, title: '参加软件工程小组讨论', type: 'meeting', completed: false, deadline: '2024-03-25 14:00', reminder: '2024-03-25 13:00' },
])

const showAddTodoModal = ref(false)
const newTodo = ref({
  title: '',
  type: 'note',
  deadline: '',
  reminder: ''
})

const toggleTodo = (id) => {
  const todo = todos.value.find(t => t.id === id)
  if (todo) {
    todo.completed = !todo.completed
  }
}

const addTodo = () => {
  if (!newTodo.value.title.trim()) {
    alert('请输入待办事项标题')
    return
  }
  
  todos.value.push({
    id: Date.now(),
    title: newTodo.value.title,
    type: newTodo.value.type,
    completed: false,
    deadline: newTodo.value.deadline,
    reminder: newTodo.value.reminder
  })
  
  newTodo.value = { title: '', type: 'note', deadline: '', reminder: '' }
  showAddTodoModal.value = false
}

const deleteTodo = (id) => {
  if (confirm('确定要删除这个待办事项吗？')) {
    todos.value = todos.value.filter(t => t.id !== id)
  }
}

const getTypeLabel = (type) => {
  const labels = { note: '笔记', upload: '上传', help: '求助', study: '学习', meeting: '会议' }
  return labels[type] || type
}

const getTypeColor = (type) => {
  const colors = { note: '#3b82f6', upload: '#10b981', help: '#f59e0b', study: '#8b5cf6', meeting: '#ec4899' }
  return colors[type] || '#6b7280'
}

const formatDeadline = (deadline) => {
  if (!deadline) return ''
  const date = new Date(deadline)
  const now = new Date()
  const diff = date - now
  
  if (diff < 0) return '已过期'
  if (diff < 24 * 60 * 60 * 1000) return '今天截止'
  if (diff < 48 * 60 * 60 * 1000) return '明天截止'
  return `${date.getMonth() + 1}月${date.getDate()}日截止`
}

// 自动完成过期任务
const autoCompleteExpiredTodos = () => {
  todos.value.forEach(todo => {
    if (!todo.completed && todo.deadline) {
      const deadline = new Date(todo.deadline)
      if (deadline < new Date()) {
        // 过期任务自动标记为已完成
        todo.completed = true
      }
    }
  })
}

// 在组件挂载时自动检查
autoCompleteExpiredTodos()

// 学习打卡
const checkInDays = ref([true, true, true, false, true, true, false]) // 最近7天打卡情况
const streakCount = computed(() => {
  let count = 0
  for (let i = checkInDays.value.length - 1; i >= 0; i--) {
    if (checkInDays.value[i]) {
      count++
    } else {
      break
    }
  }
  return count
})

const todayChecked = computed(() => checkInDays.value[checkInDays.value.length - 1])

const checkIn = () => {
  if (!todayChecked.value) {
    checkInDays.value[checkInDays.value.length - 1] = true
  }
}

// 课程点击事件
const handleCourseClick = (course) => {
  console.log('跳转到课程详情:', course.name)
}

// 动画观察
const sectionRefs = ref([])

const observeSection = (el) => {
  if (el) {
    useIntersectionObserver(el, ([{ isIntersecting }]) => {
      if (isIntersecting) {
        el.classList.add('animate-in')
      }
    }, { threshold: 0.1 })
  }
}
</script>

<template>
  <div class="schedule-page">
    <!-- 页面标题 -->
    <div class="page-header" ref="el => observeSection(el)">
      <h1 class="page-title">我的日程</h1>
      <p class="page-subtitle">合理安排时间，高效学习每一天</p>
    </div>

    <!-- 主要内容区域 -->
    <div class="schedule-content">
      <el-tabs v-model="activeTab" type="card" class="schedule-tabs">
        <!-- Tab1: 今日日程 -->
        <el-tab-pane label="今日日程" name="today">
          <div class="tab-content">
            <div v-if="todayClasses.length > 0" class="class-list">
              <div 
                v-for="cls in todayClasses" 
                :key="cls.id" 
                class="class-card"
                ref="el => observeSection(el)"
              >
                <div class="class-color" :style="{ background: cls.color }"></div>
                <div class="class-info">
                  <h3 class="class-name">{{ cls.name }}</h3>
                  <div class="class-meta">
                    <span class="meta-item">
                      <User class="meta-icon" />
                      {{ cls.teacher }}
                    </span>
                    <span class="meta-item">
                      <span class="meta-icon">🕐</span>
                      {{ cls.time }}
                    </span>
                    <span class="meta-item">
                      <span class="meta-icon">📍</span>
                      {{ cls.classroom }}
                    </span>
                  </div>
                </div>
                <div class="class-action">
                  <span class="action-icon">›</span>
                </div>
              </div>
            </div>
            <div v-else class="empty-state">
              <Calendar class="empty-icon" />
              <p>今天没有课程安排</p>
              <p class="empty-hint">好好休息，养精蓄锐</p>
            </div>
          </div>
        </el-tab-pane>

        <!-- Tab2: 本周课程 -->
        <el-tab-pane label="本周课程" name="week">
          <div class="tab-content">
            <div class="week-container">
              <div 
                v-for="day in weekDays" 
                :key="day" 
                class="day-section"
                ref="el => observeSection(el)"
              >
                <div class="day-header">
                  <span class="day-name">{{ day }}</span>
                  <span class="day-count">{{ getClassesByDay(day).length }} 节课</span>
                </div>
                <div class="day-classes">
                  <div 
                    v-for="cls in getClassesByDay(day)" 
                    :key="cls.id" 
                    class="week-class-card"
                    @click="handleCourseClick(cls)"
                  >
                    <div class="week-class-color" :style="{ background: cls.color }"></div>
                    <div class="week-class-info">
                      <h4 class="week-class-name">{{ cls.name }}</h4>
                      <span class="week-class-teacher">{{ cls.teacher }}</span>
                      <span class="week-class-time">{{ cls.time }}</span>
                    </div>
                    <div class="week-class-students">
                      <User class="student-icon" />
                      <span>{{ cls.students }}人</span>
                    </div>
                  </div>
                  <div v-if="getClassesByDay(day).length === 0" class="no-class">
                    <span>无课程安排</span>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </el-tab-pane>

        <!-- Tab3: 待办事项 -->
        <el-tab-pane label="待办事项" name="todo">
          <div class="tab-content">
            <div class="todo-header">
              <span class="todo-count">共 {{ todos.length }} 项待办</span>
              <button class="add-todo-btn" @click="showAddTodoModal = true">
                <span class="add-icon">+</span>
                添加待办
              </button>
            </div>
            <div class="todo-list">
              <div 
                v-for="todo in todos" 
                :key="todo.id" 
                class="todo-item"
                :class="{ completed: todo.completed }"
                ref="el => observeSection(el)"
              >
                <button 
                  class="todo-checkbox" 
                  @click="toggleTodo(todo.id)"
                  :class="{ checked: todo.completed }"
                >
                  <span class="checkbox-inner">✓</span>
                </button>
                <div class="todo-content">
                  <span class="todo-title" :class="{ 'completed-text': todo.completed }">{{ todo.title }}</span>
                  <div class="todo-meta-row">
                    <span class="todo-deadline" :class="{ expired: formatDeadline(todo.deadline) === '已过期' }">
                      📅 {{ formatDeadline(todo.deadline) }}
                    </span>
                    <span v-if="todo.reminder && !todo.completed" class="todo-reminder">
                      ⏰ {{ todo.reminder.split(' ')[1] }}提醒
                    </span>
                  </div>
                </div>
                <span class="todo-type" :style="{ background: getTypeColor(todo.type) + '15', color: getTypeColor(todo.type) }">
                  {{ getTypeLabel(todo.type) }}
                </span>
                <button class="delete-btn" @click="deleteTodo(todo.id)">
                  <span>×</span>
                </button>
              </div>
            </div>
            <div v-if="todos.length === 0" class="empty-state">
              <p>暂无待办事项</p>
              <p class="empty-hint">点击上方按钮添加新的待办</p>
            </div>
          </div>
        </el-tab-pane>

        <!-- Tab4: 学习打卡 -->
    <!-- 添加待办弹窗 -->
    <el-dialog 
      title="添加待办事项" 
      v-model="showAddTodoModal"
      width="480px"
    >
      <div class="edit-form">
        <div class="form-item">
          <label>待办标题</label>
          <el-input v-model="newTodo.title" placeholder="请输入待办事项..." />
        </div>
        <div class="form-item">
          <label>类型</label>
          <el-select v-model="newTodo.type" style="width: 100%">
            <el-option label="笔记" value="note" />
            <el-option label="上传" value="upload" />
            <el-option label="求助" value="help" />
            <el-option label="学习" value="study" />
            <el-option label="会议" value="meeting" />
          </el-select>
        </div>
        <div class="form-item">
          <label>截止时间</label>
          <el-date-picker
            v-model="newTodo.deadline"
            type="datetime"
            placeholder="选择截止时间"
            style="width: 100%"
            format="YYYY-MM-DD HH:mm"
          />
        </div>
        <div class="form-item">
          <label>提醒时间</label>
          <el-date-picker
            v-model="newTodo.reminder"
            type="datetime"
            placeholder="选择提醒时间"
            style="width: 100%"
            format="YYYY-MM-DD HH:mm"
          />
        </div>
      </div>
      <template #footer>
        <el-button @click="showAddTodoModal = false">取消</el-button>
        <el-button type="primary" @click="addTodo">添加</el-button>
      </template>
    </el-dialog>

        <el-tab-pane label="学习打卡" name="checkin">
          <div class="tab-content">
            <div class="checkin-summary" ref="el => observeSection(el)">
              <div class="streak-info">
                <span class="streak-icon">🔥</span>
                <div class="streak-text">
                  <span class="streak-count">{{ streakCount }}</span>
                  <span class="streak-label">天连续打卡</span>
                </div>
              </div>
              <button 
                class="checkin-btn" 
                :class="{ checked: todayChecked }"
                @click="checkIn"
                :disabled="todayChecked"
              >
                <span class="checkin-icon">✓</span>
                {{ todayChecked ? '今日已打卡' : '今日打卡' }}
              </button>
              <button class="view-detail-btn" @click="emit('navigate', 'checkin')">
                <span class="detail-icon">🔥</span>
                查看详情
              </button>
            </div>

            <div class="checkin-calendar" ref="el => observeSection(el)">
              <div class="calendar-header">
                <span>本周打卡情况</span>
              </div>
              <div class="calendar-days">
                <div 
                  v-for="(checked, index) in checkInDays" 
                  :key="index" 
                  class="calendar-day"
                  :class="{ checked, today: index === checkInDays.length - 1 }"
                >
                  <span class="day-label">{{ ['日', '一', '二', '三', '四', '五', '六'][index] }}</span>
                  <div class="day-dot" :class="{ checked }"></div>
                </div>
              </div>
            </div>

            <div class="checkin-progress" ref="el => observeSection(el)">
              <div class="progress-header">
                <span>本月学习进度</span>
                <span class="progress-percent">78%</span>
              </div>
              <el-progress 
                :percentage="78" 
                :show-text="false"
                stroke-width="8"
                class="progress-bar"
              />
              <div class="progress-stats">
                <div class="stat-item">
                  <span class="stat-value">28</span>
                  <span class="stat-label">学习天数</span>
                </div>
                <div class="stat-item">
                  <span class="stat-value">42</span>
                  <span class="stat-label">学习时长(h)</span>
                </div>
                <div class="stat-item">
                  <span class="stat-value">12</span>
                  <span class="stat-label">完成任务</span>
                </div>
              </div>
            </div>
          </div>
        </el-tab-pane>
      </el-tabs>
    </div>
  </div>
</template>

<style scoped>
.schedule-page {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 24px;
}

/* 页面标题 */
.page-header {
  margin-bottom: 16px;
  opacity: 0;
  transform: translateY(20px);
  transition: all 500ms cubic-bezier(0.16, 1, 0.3, 1);
}

.page-header.animate-in {
  opacity: 1;
  transform: translateY(0);
}

.page-title {
  font-size: 28px;
  font-weight: 700;
  color: #1f2937;
  margin: 0 0 8px 0;
}

.page-subtitle {
  font-size: 14px;
  color: #6b7280;
  margin: 0;
}

/* 内容区域 */
.schedule-content {
  background: white;
  border-radius: 16px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.04);
  overflow: hidden;
}

.schedule-tabs {
  --el-tabs-header-height: 60px;
}

.schedule-tabs :deep(.el-tabs__header) {
  background: #f9fafb;
  border-bottom: 1px solid #e5e7eb;
}

.schedule-tabs :deep(.el-tabs__nav) {
  margin: 0;
}

.schedule-tabs :deep(.el-tabs__item) {
  font-size: 14px;
  font-weight: 500;
  color: #6b7280;
  padding: 0 24px;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.schedule-tabs :deep(.el-tabs__item:hover) {
  color: #1e3a5f;
}

.schedule-tabs :deep(.el-tabs__item.is-active) {
  color: #1e3a5f;
  font-weight: 600;
}

.schedule-tabs :deep(.el-tabs__active-bar) {
  background: #1e3a5f;
  height: 3px;
  border-radius: 2px;
}

.tab-content {
  padding: 24px;
}

/* 今日日程 - 课程卡片 */
.class-list {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.class-card {
  display: flex;
  align-items: center;
  background: #f9fafb;
  border-radius: 12px;
  padding: 16px;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
  opacity: 1;
  transform: translateY(0);
}

.class-card:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(30, 58, 95, 0.08);
  background: white;
}

.class-color {
  width: 6px;
  height: 60px;
  border-radius: 3px;
  margin-right: 16px;
}

.class-info {
  flex: 1;
}

.class-name {
  font-size: 16px;
  font-weight: 600;
  color: #1f2937;
  margin: 0 0 8px 0;
}

.class-meta {
  display: flex;
  flex-wrap: wrap;
  gap: 16px;
}

.meta-item {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 13px;
  color: #6b7280;
}

.meta-icon {
  font-size: 13px;
}

.class-action {
  padding: 8px;
}

.action-icon {
  font-size: 18px;
  color: #9ca3af;
}

/* 空状态 */
.empty-state {
  display: flex;
  flex-direction: column;
  align-items: center;
  padding: 60px 20px;
  color: #9ca3af;
}

.empty-icon {
  font-size: 48px;
  margin-bottom: 16px;
  opacity: 0.5;
}

.empty-state p {
  margin: 4px 0;
  font-size: 14px;
}

.empty-hint {
  font-size: 12px !important;
  color: #d1d5db;
}

/* 本周课程 */
.week-container {
  display: flex;
  flex-direction: column;
  gap: 24px;
}

.day-section {
  opacity: 1;
  transform: translateY(0);
}

.day-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 12px;
}

.day-name {
  font-size: 14px;
  font-weight: 600;
  color: #1f2937;
}

.day-count {
  font-size: 12px;
  color: #6b7280;
  background: #f3f4f6;
  padding: 2px 8px;
  border-radius: 10px;
}

.day-classes {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.week-class-card {
  display: flex;
  align-items: center;
  background: #f9fafb;
  border-radius: 8px;
  padding: 12px 14px;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.week-class-card:hover {
  transform: translateX(4px);
  background: white;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
}

.week-class-color {
  width: 4px;
  height: 40px;
  border-radius: 2px;
  margin-right: 12px;
}

.week-class-info {
  flex: 1;
}

.week-class-name {
  font-size: 14px;
  font-weight: 600;
  color: #1f2937;
  margin: 0 0 4px 0;
}

.week-class-teacher {
  font-size: 12px;
  color: #6b7280;
  margin-right: 12px;
}

.week-class-time {
  font-size: 12px;
  color: #9ca3af;
}

.week-class-students {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 12px;
  color: #6b7280;
}

.student-icon {
  font-size: 12px;
}

.no-class {
  padding: 12px;
  text-align: center;
  color: #9ca3af;
  font-size: 13px;
}

/* 待办事项 */
.todo-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 16px;
}

.todo-count {
  font-size: 14px;
  color: #6b7280;
  font-weight: 500;
}

.add-todo-btn {
  display: flex;
  align-items: center;
  gap: 6px;
  background: #1e3a5f;
  color: white;
  border: none;
  border-radius: 8px;
  padding: 8px 16px;
  font-size: 13px;
  font-weight: 500;
  cursor: pointer;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.add-todo-btn:hover {
  background: #2d4a6f;
  transform: translateY(-1px);
}

.add-icon {
  font-size: 16px;
}

.todo-list {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.todo-item {
  display: flex;
  align-items: center;
  background: #f9fafb;
  border-radius: 10px;
  padding: 14px 16px;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
  opacity: 1;
  transform: translateY(0);
}

.todo-item:hover {
  background: white;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
}

.todo-item.completed {
  opacity: 0.6;
}

.todo-item.completed .todo-title,
.todo-title.completed-text {
  text-decoration: line-through;
  color: #9ca3af;
}

.todo-checkbox {
  width: 20px;
  height: 20px;
  border: 2px solid #d1d5db;
  border-radius: 50%;
  background: white;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  margin-right: 12px;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
  flex-shrink: 0;
}

.todo-checkbox:hover {
  border-color: #10b981;
}

.todo-checkbox.checked {
  background: #10b981;
  border-color: #10b981;
}

.checkbox-inner {
  font-size: 12px;
  color: white;
  opacity: 0;
  transition: opacity 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.todo-checkbox.checked .checkbox-inner {
  opacity: 1;
}

.todo-content {
  flex: 1;
  min-width: 0;
}

.todo-title {
  font-size: 14px;
  color: #1f2937;
  margin-right: 12px;
  display: block;
  margin-bottom: 4px;
}

.todo-meta-row {
  display: flex;
  gap: 12px;
  flex-wrap: wrap;
}

.todo-deadline {
  font-size: 12px;
  color: #6b7280;
}

.todo-deadline.expired {
  color: #dc2626;
  font-weight: 500;
}

.todo-reminder {
  font-size: 12px;
  color: #f59e0b;
}

.todo-type {
  font-size: 11px;
  font-weight: 500;
  padding: 3px 8px;
  border-radius: 6px;
  margin-right: 8px;
  flex-shrink: 0;
}

.delete-btn {
  width: 24px;
  height: 24px;
  border-radius: 50%;
  border: none;
  background: transparent;
  color: #9ca3af;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 18px;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
  flex-shrink: 0;
}

.delete-btn:hover {
  background: #fee2e2;
  color: #dc2626;
}

/* 添加待办弹窗 */
.edit-form {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.form-item {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.form-item label {
  font-size: 13px;
  font-weight: 500;
  color: #374151;
}

/* 学习打卡 */
.checkin-summary {
  display: flex;
  justify-content: space-between;
  align-items: center;
  background: linear-gradient(135deg, #1e3a5f 0%, #2d4a6f 100%);
  border-radius: 12px;
  padding: 24px;
  margin-bottom: 24px;
  opacity: 1;
  transform: translateY(0);
}

.streak-info {
  display: flex;
  align-items: center;
  gap: 12px;
}

.streak-icon {
  font-size: 32px;
  color: #fbbf24;
}

.streak-text {
  display: flex;
  flex-direction: column;
}

.streak-count {
  font-size: 28px;
  font-weight: 700;
  color: white;
}

.streak-label {
  font-size: 12px;
  color: rgba(255, 255, 255, 0.7);
}

.checkin-btn {
  display: flex;
  align-items: center;
  gap: 8px;
  background: white;
  color: #1e3a5f;
  border: none;
  border-radius: 20px;
  padding: 10px 20px;
  font-size: 14px;
  font-weight: 600;
  cursor: pointer;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.checkin-btn:hover:not(:disabled) {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
}

.checkin-btn:disabled {
  background: rgba(255, 255, 255, 0.8);
  cursor: not-allowed;
}

.checkin-btn.checked {
  background: #10b981;
  color: white;
}

.checkin-icon {
  font-size: 16px;
}

.view-detail-btn {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 10px 18px;
  background: rgba(255, 255, 255, 0.15);
  color: white;
  border: 1px solid rgba(255, 255, 255, 0.2);
  border-radius: 20px;
  font-size: 13px;
  font-weight: 500;
  cursor: pointer;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.view-detail-btn:hover {
  background: rgba(255, 255, 255, 0.25);
  border-color: rgba(255, 255, 255, 0.3);
}

.detail-icon {
  font-size: 13px;
}

.checkin-calendar {
  background: #f9fafb;
  border-radius: 12px;
  padding: 20px;
  margin-bottom: 24px;
  opacity: 1;
  transform: translateY(0);
}

.calendar-header {
  margin-bottom: 16px;
  font-size: 14px;
  font-weight: 600;
  color: #1f2937;
}

.calendar-days {
  display: flex;
  justify-content: space-between;
}

.calendar-day {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8px;
}

.day-label {
  font-size: 12px;
  color: #6b7280;
}

.day-dot {
  width: 24px;
  height: 24px;
  border-radius: 50%;
  background: #e5e7eb;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.day-dot.checked {
  background: #10b981;
}

.calendar-day.today .day-label {
  color: #1e3a5f;
  font-weight: 600;
}

.calendar-day.today .day-dot {
  border: 2px solid #1e3a5f;
}

.checkin-progress {
  background: #f9fafb;
  border-radius: 12px;
  padding: 20px;
  opacity: 1;
  transform: translateY(0);
}

.progress-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 16px;
}

.progress-header span:first-child {
  font-size: 14px;
  font-weight: 600;
  color: #1f2937;
}

.progress-percent {
  font-size: 16px;
  font-weight: 700;
  color: #1e3a5f;
}

.progress-bar :deep(.el-progress-bar__inner) {
  background: linear-gradient(90deg, #1e3a5f, #3d5a80);
  border-radius: 4px;
}

.progress-stats {
  display: flex;
  justify-content: space-around;
  margin-top: 20px;
  padding-top: 20px;
  border-top: 1px solid #e5e7eb;
}

.stat-item {
  display: flex;
  flex-direction: column;
  align-items: center;
}

.stat-value {
  font-size: 20px;
  font-weight: 700;
  color: #1e3a5f;
}

.stat-label {
  font-size: 12px;
  color: #6b7280;
  margin-top: 4px;
}

/* 响应式 */
@media (max-width: 768px) {
  .schedule-page {
    padding: 0 16px;
  }

  .page-title {
    font-size: 24px;
  }

  .class-card {
    padding: 12px;
  }

  .class-color {
    height: 48px;
  }

  .class-meta {
    gap: 10px;
  }

  .meta-item {
    font-size: 12px;
  }

  .week-class-card {
    padding: 10px 12px;
  }

  .checkin-summary {
    flex-direction: column;
    gap: 16px;
    text-align: center;
  }

  .checkin-calendar,
  .checkin-progress {
    padding: 16px;
  }

  .day-dot {
    width: 20px;
    height: 20px;
  }
}
</style>