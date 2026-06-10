<script setup>import { ref } from 'vue';
import { User } from '@element-plus/icons-vue';
// 当前激活的菜单
const activeMenu = ref('profile');
// 用户信息
const userInfo = ref({
 name: '张明',
 avatar: '',
 gender: '男',
 school: '清华大学',
 major: '计算机科学',
 grade: '大二',
 email: 'zhangming@tsinghua.edu.cn',
 phone: '138****8888'
});
// 统计数据
const stats = ref({
 courses: 4,
 notes: 12,
 downloads: 1083,
 points: 2680
});
// 已加入的课程
const myCourses = ref([
 { id: 1, name: '数据结构', teacher: '张教授', students: 256, notes: 86, color: '#3b82f6' },
 { id: 2, name: '高等数学', teacher: '李教授', students: 312, notes: 156, color: '#10b981' },
 { id: 3, name: '人工智能导论', teacher: '陈教授', students: 234, notes: 78, color: '#8b5cf6' },
 { id: 4, name: '计算机网络', teacher: '赵老师', students: 189, notes: 45, color: '#ec4899' },
 { id: 5, name: '操作系统', teacher: '刘老师', students: 145, notes: 32, color: '#f59e0b' }
]);
// 我的笔记
const myNotes = ref([
 { id: 1, title: '数据结构 - 栈与队列', course: '数据结构', time: '2024-03-15', downloads: 234 },
 { id: 2, title: '高等数学 - 微积分公式总结', course: '高等数学', time: '2024-03-14', downloads: 567 },
 { id: 3, title: '人工智能 - 神经网络基础', course: '人工智能导论', time: '2024-03-12', downloads: 189 },
 { id: 4, title: '计算机网络 - TCP/IP协议', course: '计算机网络', time: '2024-03-10', downloads: 342 },
 { id: 5, title: '操作系统 - 进程管理', course: '操作系统', time: '2024-03-08', downloads: 156 },
 { id: 6, title: '数据结构 - 二叉树详解', course: '数据结构', time: '2024-03-05', downloads: 421 }
]);
// 我发布的求助
const myQuestions = ref([
 { id: 1, title: '关于图论最短路径算法的理解', course: '数据结构', status: 'resolved', replies: 5, time: '2024-03-10' },
 { id: 2, title: '微积分中值定理怎么应用？', course: '高等数学', status: 'resolved', replies: 8, time: '2024-03-08' },
 { id: 3, title: '神经网络反向传播推导', course: '人工智能导论', status: 'pending', replies: 2, time: '2024-03-14' }
]);
// 我回答的求助
const myAnswers = ref([
 { id: 1, title: '快速排序时间复杂度分析', course: '数据结构', status: 'resolved', replies: 12, time: '2024-03-13' },
 { id: 2, title: '线性代数矩阵求逆方法', course: '高等数学', status: 'resolved', replies: 6, time: '2024-03-11' },
 { id: 3, title: '卷积神经网络原理', course: '人工智能导论', status: 'pending', replies: 4, time: '2024-03-15' }
]);
// 账号设置
const settings = ref({
 receiveHelpReply: true,
 receiveNoteDownload: true,
 receiveSystemNotice: true,
 pushChannel: 'wechat' // wechat, sms, both
});

// 修改密码弹窗
const showPasswordModal = ref(false);
const passwordForm = ref({
 oldPassword: '',
 newPassword: '',
 confirmPassword: ''
});

const changePassword = () => {
 if (!passwordForm.value.oldPassword) {
 alert('请输入旧密码');
 return;
 }
 if (passwordForm.value.newPassword.length < 8 || passwordForm.value.newPassword.length > 20) {
 alert('新密码长度应为8-20位');
 return;
 }
 if (!/[A-Z]/.test(passwordForm.value.newPassword) || !/[a-z]/.test(passwordForm.value.newPassword) || !/[0-9]/.test(passwordForm.value.newPassword) || !/[!@#$%^&*]/.test(passwordForm.value.newPassword)) {
 alert('密码需包含大小写字母、数字和特殊字符');
 return;
 }
 if (passwordForm.value.newPassword !== passwordForm.value.confirmPassword) {
 alert('两次输入的密码不一致');
 return;
 }
 alert('密码修改成功！');
 showPasswordModal.value = false;
 passwordForm.value = { oldPassword: '', newPassword: '', confirmPassword: '' };
};

// 退出登录
const logout = () => {
 if (confirm('确定要退出登录吗？')) {
 alert('已安全退出，下次登录需要重新验证身份');
 // 实际项目中这里会清除token并跳转登录页
 }
};

// 编辑资料弹窗
const showEditModal = ref(false);
const editForm = ref({ ...userInfo.value });
const openEditModal = () => {
 editForm.value = { ...userInfo.value };
 showEditModal.value = true;
};
const saveEdit = () => {
 userInfo.value = { ...editForm.value };
 showEditModal.value = false;
};
// 删除笔记
const deleteNote = (id) => {
 if (confirm('确定要删除这篇笔记吗？')) {
 myNotes.value = myNotes.value.filter(n => n.id !== id);
 }
};
// 退出课程
const leaveCourse = (id) => {
 if (confirm('确定要退出这门课程吗？')) {
 myCourses.value = myCourses.value.filter(c => c.id !== id);
 }
};
// 切换求助Tab
const helpActiveTab = ref('questions');
</script>

<template>
  <div class="profile-page">
    <div class="profile-container">
      <!-- 左侧菜单 -->
      <aside class="sidebar">
        <el-menu 
          :default-active="activeMenu" 
          class="profile-menu"
          mode="vertical"
          @select="(index) => activeMenu = index"
        >
          <el-menu-item index="profile">
            <span>个人信息</span>
          </el-menu-item>
          <el-menu-item index="courses">
            <span class="menu-icon-text">📚</span>
            <span>我的课程</span>
          </el-menu-item>
          <el-menu-item index="notes">
            <span class="menu-icon-text">📝</span>
            <span>我的笔记</span>
          </el-menu-item>
          <el-menu-item index="help">
            <span>我的求助</span>
          </el-menu-item>
          <el-menu-item index="settings">
            <span class="menu-icon-text">⚙️</span>
            <span>账号设置</span>
          </el-menu-item>
        </el-menu>
      </aside>

      <!-- 右侧内容区 -->
      <main class="content-area">
        <!-- 个人信息 -->
        <div v-if="activeMenu === 'profile'" class="content-section">
          <!-- 用户头像和基本信息 -->
          <div class="profile-header">
            <div class="avatar-wrapper">
              <div class="avatar">
                <User class="avatar-icon" />
              </div>
            </div>
            <div class="profile-info">
              <h2 class="profile-name">{{ userInfo.name }}</h2>
              <p class="profile-meta">{{ userInfo.major }} · {{ userInfo.grade }}</p>
            </div>
            <button class="edit-btn" @click="openEditModal">
              <span class="edit-icon-text">✏️</span>
              编辑资料
            </button>
          </div>

          <!-- 详细信息卡片 -->
          <div class="info-card">
            <h3 class="card-title">基本信息</h3>
            <div class="info-grid">
              <div class="info-item">
                <span class="info-label">姓名</span>
                <span class="info-value">{{ userInfo.name }}</span>
              </div>
              <div class="info-item">
                <span class="info-label">性别</span>
                <span class="info-value">{{ userInfo.gender }}</span>
              </div>
              <div class="info-item">
                <span class="info-label">学校</span>
                <span class="info-value">{{ userInfo.school }}</span>
              </div>
              <div class="info-item">
                <span class="info-label">专业</span>
                <span class="info-value">{{ userInfo.major }}</span>
              </div>
              <div class="info-item">
                <span class="info-label">年级</span>
                <span class="info-value">{{ userInfo.grade }}</span>
              </div>
              <div class="info-item">
                <span class="info-label">邮箱</span>
                <span class="info-value">{{ userInfo.email }}</span>
              </div>
              <div class="info-item">
                <span class="info-label">手机</span>
                <span class="info-value">{{ userInfo.phone }}</span>
              </div>
            </div>
          </div>

          <!-- 数据统计卡片 -->
          <div class="stats-grid">
            <div class="stat-card">
              <div class="stat-icon-wrapper">
                <span class="stat-icon-text">📚</span>
              </div>
              <div class="stat-content">
                <span class="stat-value">{{ stats.courses }}</span>
                <span class="stat-label">已加入课程</span>
              </div>
            </div>
            <div class="stat-card">
              <div class="stat-icon-wrapper blue">
                <span class="stat-icon-text">📝</span>
              </div>
              <div class="stat-content">
                <span class="stat-value">{{ stats.notes }}</span>
                <span class="stat-label">上传笔记</span>
              </div>
            </div>
            <div class="stat-card">
              <div class="stat-icon-wrapper green">
                <span class="stat-icon-text">📥</span>
              </div>
              <div class="stat-content">
                <span class="stat-value">{{ stats.downloads }}</span>
                <span class="stat-label">下载笔记</span>
              </div>
            </div>
            <div class="stat-card">
              <div class="stat-icon-wrapper orange">
                <span class="stat-icon-text">⭐</span>
              </div>
              <div class="stat-content">
                <span class="stat-value">{{ stats.points }}</span>
                <span class="stat-label">累计积分</span>
              </div>
            </div>
          </div>
        </div>

        <!-- 我的课程 -->
        <div v-if="activeMenu === 'courses'" class="content-section">
          <div class="section-header">
            <h2>我的课程</h2>
            <span class="section-count">共 {{ myCourses.length }} 门课程</span>
          </div>
          <div class="courses-list">
            <div 
              v-for="course in myCourses" 
              :key="course.id" 
              class="course-card"
            >
              <div class="course-color" :style="{ background: course.color }"></div>
              <div class="course-info">
                <h3 class="course-name">{{ course.name }}</h3>
                <div class="course-meta">
                  <span class="meta-item">
                    <User class="meta-icon" />
                    {{ course.teacher }}
                  </span>
                  <span class="meta-item">
                    <span class="meta-icon-text">🏫</span>
                    {{ course.students }}人已加入
                  </span>
                  <span class="meta-item">
                    <span class="meta-icon-text">📝</span>
                    {{ course.notes }}篇笔记
                  </span>
                </div>
              </div>
              <button class="leave-btn" @click="leaveCourse(course.id)">退出课程</button>
            </div>
          </div>
        </div>

        <!-- 我的笔记 -->
        <div v-if="activeMenu === 'notes'" class="content-section">
          <div class="section-header">
            <h2>我的笔记</h2>
            <span class="section-count">共 {{ myNotes.length }} 篇笔记</span>
          </div>
          <div class="notes-list">
            <div 
              v-for="note in myNotes" 
              :key="note.id" 
              class="note-item"
            >
              <div class="note-info">
                <h3 class="note-title">{{ note.title }}</h3>
                <div class="note-meta">
                  <span class="note-course">{{ note.course }}</span>
                  <span class="note-time">{{ note.time }}</span>
                  <span class="note-downloads">下载 {{ note.downloads }} 次</span>
                </div>
              </div>
              <div class="note-actions">
                <button class="action-btn edit">
                  <span class="action-icon-text">✏️</span>
                </button>
                <button class="action-btn delete" @click="deleteNote(note.id)">
                  <span class="action-icon-text">🗑️</span>
                </button>
              </div>
            </div>
          </div>
        </div>

        <!-- 我的求助 -->
        <div v-if="activeMenu === 'help'" class="content-section">
          <div class="section-header">
            <h2>我的求助</h2>
          </div>
          <el-tabs v-model="helpActiveTab" type="card" class="help-tabs">
            <el-tab-pane label="我发布的求助" name="questions">
              <div class="help-list">
                <div 
                  v-for="item in myQuestions" 
                  :key="item.id" 
                  class="help-item"
                >
                  <div class="help-status" :class="item.status">
                    {{ item.status === 'resolved' ? '已解决' : '未解决' }}
                  </div>
                  <div class="help-info">
                    <h3 class="help-title">{{ item.title }}</h3>
                    <div class="help-meta">
                      <span>{{ item.course }}</span>
                      <span>{{ item.time }}</span>
                      <span>{{ item.replies }} 条回复</span>
                    </div>
                  </div>
                  <span class="help-arrow">›</span>
                </div>
              </div>
            </el-tab-pane>
            <el-tab-pane label="我回答的求助" name="answers">
              <div class="help-list">
                <div 
                  v-for="item in myAnswers" 
                  :key="item.id" 
                  class="help-item"
                >
                  <div class="help-status" :class="item.status">
                    {{ item.status === 'resolved' ? '已解决' : '未解决' }}
                  </div>
                  <div class="help-info">
                    <h3 class="help-title">{{ item.title }}</h3>
                    <div class="help-meta">
                      <span>{{ item.course }}</span>
                      <span>{{ item.time }}</span>
                      <span>{{ item.replies }} 条回复</span>
                    </div>
                  </div>
                  <span class="help-arrow">›</span>
                </div>
              </div>
            </el-tab-pane>
          </el-tabs>
        </div>

        <!-- 账号设置 -->
        <div v-if="activeMenu === 'settings'" class="content-section">
          <div class="section-header">
            <h2>账号设置</h2>
          </div>

          <!-- 账号安全 -->
          <div class="settings-card">
            <h3 class="settings-title">
              <span class="settings-icon-text">🛡️</span>
              账号安全
            </h3>
            <div class="settings-item">
              <span class="settings-label">修改密码</span>
              <button class="settings-btn" @click="showPasswordModal = true">修改</button>
            </div>
            <div class="settings-item">
              <span class="settings-label">绑定手机号</span>
              <span class="settings-value">{{ userInfo.phone }}</span>
              <button class="settings-btn">更换</button>
            </div>
            <div class="settings-item">
              <span class="settings-label">绑定邮箱</span>
              <span class="settings-value">{{ userInfo.email }}</span>
              <button class="settings-btn">更换</button>
            </div>
          </div>

          <!-- 通知设置 -->
          <div class="settings-card">
            <h3 class="settings-title">
              <span class="settings-icon-text">🔔</span>
              通知设置
            </h3>
            <div class="settings-item">
              <span class="settings-label">接收求助回复通知</span>
              <el-switch v-model="settings.receiveHelpReply" />
            </div>
            <div class="settings-item">
              <span class="settings-label">接收笔记被下载通知</span>
              <el-switch v-model="settings.receiveNoteDownload" />
            </div>
            <div class="settings-item">
              <span class="settings-label">接收系统通知</span>
              <el-switch v-model="settings.receiveSystemNotice" />
            </div>
            <div class="settings-item">
              <span class="settings-label">推送渠道</span>
              <el-radio-group v-model="settings.pushChannel" size="small">
                <el-radio-button label="wechat">微信</el-radio-button>
                <el-radio-button label="sms">短信</el-radio-button>
                <el-radio-button label="both">微信+短信</el-radio-button>
              </el-radio-group>
            </div>
          </div>

          <!-- 其他设置 -->
          <div class="settings-card danger">
            <h3 class="settings-title">
              <span class="settings-icon-text">⚙️</span>
              其他设置
            </h3>
            <button class="danger-btn" @click="logout">
              <span class="danger-icon-text"></span>
              退出登录
            </button>
            <button class="danger-btn delete" @click="() => confirm('确定要注销账号吗？此操作不可恢复！') && alert('账号注销功能开发中')">
              <span class="danger-icon-text">🗑️</span>
              注销账号
            </button>
          </div>
        </div>
      </main>
    </div>

    <!-- 编辑资料弹窗 -->
    <el-dialog 
      title="编辑资料" 
      v-model="showEditModal"
      width="480px"
    >
      <div class="edit-form">
        <div class="form-item">
          <label>姓名</label>
          <el-input v-model="editForm.name" />
        </div>
        <div class="form-item">
          <label>性别</label>
          <el-select v-model="editForm.gender">
            <el-option label="男" value="男" />
            <el-option label="女" value="女" />
          </el-select>
        </div>
        <div class="form-item">
          <label>学校</label>
          <el-input v-model="editForm.school" />
        </div>
        <div class="form-item">
          <label>专业</label>
          <el-input v-model="editForm.major" />
        </div>
        <div class="form-item">
          <label>年级</label>
          <el-select v-model="editForm.grade">
            <el-option label="大一" value="大一" />
            <el-option label="大二" value="大二" />
            <el-option label="大三" value="大三" />
            <el-option label="大四" value="大四" />
          </el-select>
        </div>
        <div class="form-item">
          <label>邮箱</label>
          <el-input v-model="editForm.email" />
        </div>
        <div class="form-item">
          <label>手机</label>
          <el-input v-model="editForm.phone" />
        </div>
      </div>
      <template #footer>
        <el-button @click="showEditModal = false">取消</el-button>
        <el-button type="primary" @click="saveEdit">保存</el-button>
      </template>
    </el-dialog>

    <!-- 修改密码弹窗 -->
    <el-dialog 
      title="修改密码" 
      v-model="showPasswordModal"
      width="480px"
    >
      <div class="edit-form">
        <div class="form-item">
          <label>旧密码</label>
          <el-input v-model="passwordForm.oldPassword" type="password" show-password placeholder="请输入旧密码" />
        </div>
        <div class="form-item">
          <label>新密码</label>
          <el-input v-model="passwordForm.newPassword" type="password" show-password placeholder="8-20位，含大小写字母、数字和特殊字符" />
        </div>
        <div class="form-item">
          <label>确认新密码</label>
          <el-input v-model="passwordForm.confirmPassword" type="password" show-password placeholder="请再次输入新密码" />
        </div>
        <p class="password-hint">密码要求：8-20位，包含大小写字母、数字和特殊字符（如 !@#$%^&*）</p>
      </div>
      <template #footer>
        <el-button @click="showPasswordModal = false">取消</el-button>
        <el-button type="primary" @click="changePassword">确认修改</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<style scoped>
.profile-page {
  min-height: calc(100vh - 100px);
}

.profile-container {
  display: flex;
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 24px;
  gap: 24px;
}

/* 左侧菜单 */
.sidebar {
  width: 200px;
  flex-shrink: 0;
}

.profile-menu {
  background: white;
  border-radius: 16px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.04);
  padding: 8px 0;
}

.profile-menu :deep(.el-menu-item) {
  height: 48px;
  line-height: 48px;
  font-size: 14px;
  color: #4b5563;
  margin: 0 8px;
  border-radius: 8px;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.profile-menu :deep(.el-menu-item:hover) {
  background: #f3f4f6;
  color: #1e3a5f;
}

.profile-menu :deep(.el-menu-item.is-active) {
  background: #1e3a5f;
  color: white;
}

.menu-icon {
  font-size: 16px;
  margin-right: 8px;
}

.menu-icon-text {
  font-size: 16px;
  margin-right: 8px;
}

/* 右侧内容区 */
.content-area {
  flex: 1;
  min-width: 0;
}

.content-section {
  animation: fadeIn 300ms cubic-bezier(0.16, 1, 0.3, 1);
}

@keyframes fadeIn {
  from {
    opacity: 0;
    transform: translateY(10px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

/* 个人信息 - 头部 */
.profile-header {
  display: flex;
  align-items: center;
  background: linear-gradient(135deg, #1e3a5f 0%, #2d4a6f 100%);
  border-radius: 16px;
  padding: 24px;
  margin-bottom: 20px;
  color: white;
}

.avatar-wrapper {
  margin-right: 20px;
}

.avatar {
  width: 80px;
  height: 80px;
  border-radius: 50%;
  background: rgba(255, 255, 255, 0.15);
  display: flex;
  align-items: center;
  justify-content: center;
  border: 3px solid rgba(255, 255, 255, 0.2);
}

.avatar-icon {
  font-size: 36px;
  color: white;
}

.profile-info {
  flex: 1;
}

.profile-name {
  font-size: 24px;
  font-weight: 700;
  margin: 0 0 4px 0;
}

.profile-meta {
  font-size: 14px;
  opacity: 0.85;
  margin: 0;
}

.edit-btn {
  display: flex;
  align-items: center;
  gap: 6px;
  background: white;
  color: #1e3a5f;
  border: none;
  border-radius: 8px;
  padding: 10px 16px;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.edit-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
}

.edit-icon-text {
  font-size: 14px;
}

/* 信息卡片 */
.info-card {
  background: white;
  border-radius: 16px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.04);
  padding: 20px;
  margin-bottom: 20px;
}

.card-title {
  font-size: 16px;
  font-weight: 600;
  color: #1f2937;
  margin: 0 0 16px 0;
}

.info-grid {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 12px;
}

.info-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 10px 12px;
  background: #f9fafb;
  border-radius: 8px;
}

.info-label {
  font-size: 13px;
  color: #6b7280;
}

.info-value {
  font-size: 14px;
  font-weight: 500;
  color: #1f2937;
}

/* 统计卡片 */
.stats-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 16px;
}

.stat-card {
  background: white;
  border-radius: 12px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.04);
  padding: 16px;
  display: flex;
  align-items: center;
  gap: 12px;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.stat-card:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(30, 58, 95, 0.08);
}

.stat-icon-wrapper {
  width: 44px;
  height: 44px;
  border-radius: 10px;
  background: #1e3a5f;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 20px;
}

.stat-icon-wrapper.blue {
  background: #3b82f6;
}

.stat-icon-wrapper.green {
  background: #10b981;
}

.stat-icon-wrapper.orange {
  background: #f59e0b;
}

.stat-icon-text {
  font-size: 20px;
}

.stat-content {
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

/* 通用区域标题 */
.section-header {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 16px;
}

.section-header h2 {
  font-size: 20px;
  font-weight: 600;
  color: #1f2937;
  margin: 0;
}

.section-count {
  font-size: 13px;
  color: #6b7280;
  background: #f3f4f6;
  padding: 3px 10px;
  border-radius: 10px;
}

/* 课程列表 */
.courses-list {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.course-card {
  display: flex;
  align-items: center;
  background: white;
  border-radius: 12px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.04);
  padding: 16px;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.course-card:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(30, 58, 95, 0.08);
}

.course-color {
  width: 6px;
  height: 56px;
  border-radius: 3px;
  margin-right: 16px;
}

.course-info {
  flex: 1;
}

.course-name {
  font-size: 16px;
  font-weight: 600;
  color: #1f2937;
  margin: 0 0 8px 0;
}

.course-meta {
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

.meta-icon-text {
  font-size: 13px;
}

.leave-btn {
  background: #fee2e2;
  color: #dc2626;
  border: none;
  border-radius: 8px;
  padding: 8px 16px;
  font-size: 13px;
  font-weight: 500;
  cursor: pointer;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.leave-btn:hover {
  background: #fecaca;
}

/* 笔记列表 */
.notes-list {
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.note-item {
  display: flex;
  align-items: center;
  justify-content: space-between;
  background: white;
  border-radius: 10px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.04);
  padding: 14px 16px;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.note-item:hover {
  background: #f9fafb;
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
  flex-wrap: wrap;
  gap: 12px;
}

.note-course {
  font-size: 12px;
  color: #3b82f6;
  background: #eff6ff;
  padding: 2px 8px;
  border-radius: 4px;
}

.note-time {
  font-size: 12px;
  color: #9ca3af;
}

.note-downloads {
  font-size: 12px;
  color: #6b7280;
}

.note-actions {
  display: flex;
  gap: 8px;
}

.action-btn {
  width: 32px;
  height: 32px;
  border-radius: 8px;
  border: none;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
  font-size: 14px;
}

.action-btn.edit {
  background: #eff6ff;
  color: #3b82f6;
}

.action-btn.edit:hover {
  background: #dbeafe;
}

.action-btn.delete {
  background: #fee2e2;
  color: #dc2626;
}

.action-btn.delete:hover {
  background: #fecaca;
}

.action-icon-text {
  font-size: 14px;
}

/* 求助列表 */
.help-tabs {
  background: white;
  border-radius: 12px;
  overflow: hidden;
}

.help-tabs :deep(.el-tabs__header) {
  background: #f9fafb;
  border-bottom: 1px solid #e5e7eb;
}

.help-list {
  padding: 16px;
}

.help-item {
  display: flex;
  align-items: center;
  padding: 14px;
  background: #f9fafb;
  border-radius: 10px;
  margin-bottom: 10px;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.help-item:hover {
  background: white;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
}

.help-item:last-child {
  margin-bottom: 0;
}

.help-status {
  font-size: 11px;
  font-weight: 500;
  padding: 4px 10px;
  border-radius: 12px;
  margin-right: 14px;
}

.help-status.resolved {
  background: #d1fae5;
  color: #059669;
}

.help-status.pending {
  background: #fef3c7;
  color: #d97706;
}

.help-info {
  flex: 1;
}

.help-title {
  font-size: 14px;
  font-weight: 500;
  color: #1f2937;
  margin: 0 0 6px 0;
}

.help-meta {
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
  font-size: 12px;
  color: #6b7280;
}

.help-arrow {
  font-size: 20px;
  color: #9ca3af;
}

/* 设置卡片 */
.settings-card {
  background: white;
  border-radius: 12px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.04);
  padding: 20px;
  margin-bottom: 16px;
}

.settings-card.danger {
  border: 1px solid #fee2e2;
}

.settings-title {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 15px;
  font-weight: 600;
  color: #1f2937;
  margin: 0 0 16px 0;
}

.settings-icon-text {
  font-size: 16px;
}

.settings-item {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 12px 0;
  border-bottom: 1px solid #f3f4f6;
}

.settings-item:last-child {
  border-bottom: none;
}

.settings-label {
  font-size: 14px;
  color: #374151;
}

.settings-value {
  font-size: 14px;
  color: #6b7280;
}

.settings-btn {
  background: #f3f4f6;
  color: #374151;
  border: none;
  border-radius: 6px;
  padding: 6px 14px;
  font-size: 13px;
  cursor: pointer;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
}

.settings-btn:hover {
  background: #e5e7eb;
}

.danger-btn {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  width: 100%;
  background: transparent;
  color: #6b7280;
  border: 1px solid #e5e7eb;
  border-radius: 8px;
  padding: 12px;
  font-size: 14px;
  cursor: pointer;
  transition: all 200ms cubic-bezier(0.4, 0, 0.2, 1);
  margin-bottom: 10px;
}

.danger-btn:last-child {
  margin-bottom: 0;
}

.danger-btn:hover {
  background: #f9fafb;
}

.danger-btn.delete {
  color: #dc2626;
  border-color: #fee2e2;
}

.danger-btn.delete:hover {
  background: #fef2f2;
}

.danger-icon-text {
  font-size: 14px;
}

/* 编辑表单 */
.edit-form {
  padding: 10px 0;
}

.form-item {
  margin-bottom: 16px;
}

.form-item label {
  display: block;
  font-size: 13px;
  font-weight: 500;
  color: #374151;
  margin-bottom: 6px;
}

.password-hint {
  font-size: 12px;
  color: #6b7280;
  margin: 8px 0 0 0;
  line-height: 1.5;
}

/* 响应式 */
@media (max-width: 768px) {
  .profile-container {
    flex-direction: column;
    padding: 0 16px;
  }

  .sidebar {
    width: 100%;
  }

  .profile-menu {
    border-radius: 12px;
  }

  .profile-header {
    flex-direction: column;
    text-align: center;
    gap: 16px;
  }

  .stats-grid {
    grid-template-columns: repeat(2, 1fr);
  }

  .info-grid {
    grid-template-columns: 1fr;
  }

  .course-meta {
    gap: 10px;
  }

  .leave-btn {
    padding: 6px 12px;
    font-size: 12px;
  }
}
</style>