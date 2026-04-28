<template>
  <div class="ai-chat-container" :class="{ 'dark-theme': isDarkTheme }">
    <!-- 顶部导航栏 -->
    <div class="chat-header">
      <div class="header-left">
        <h2>电商智能助手</h2>
        <p class="online-status">
          <span class="status-dot"></span>
          智能客服在线，秒速回复
        </p>
      </div>
      <div class="header-right">
        <!-- 主题切换 -->
        <button class="theme-btn" @click="toggleTheme">
          <span v-if="!isDarkTheme">🌙</span>
          <span v-if="isDarkTheme">☀️</span>
        </button>
        <!-- 清空会话 -->
        <button
            class="clear-session-btn"
            @click="clearHistory"
            :disabled="chatHistory.length === 0 || loading"
        >
          🗑️
        </button>
      </div>
    </div>

    <!-- 主体内容区 -->
    <div class="chat-main">
      <!-- 左侧常见问题快捷入口 -->
      <div class="sidebar" :class="{ 'sidebar-hidden': isMobile }">
        <div class="sidebar-title">常见问题</div>
        <div class="faq-list">
          <div
              class="faq-item"
              v-for="(faq, index) in faqList"
              :key="index"
              @click="sendFaq(faq)"
              :class="{ 'active': loading }"
          >
            {{ faq }}
          </div>
        </div>
        <div class="sidebar-footer">
          <p>会话时长：{{ formatDuration() }}</p>
        </div>
      </div>

      <!-- 右侧聊天内容区 -->
      <div class="chat-content" ref="chatContent">
        <!-- 欢迎语/空状态 -->
        <div class="empty-state" v-if="chatHistory.length === 0">
          <div class="empty-icon">🤖</div>
          <h3>您好！我是电商智能助手</h3>
          <p>有任何购物问题都可以问我，比如商品咨询、订单查询、售后政策等</p>
          <div class="hot-questions">
            <span class="hot-tag">热门问题</span>
            <div class="hot-list">
              <span
                  class="hot-item"
                  v-for="(item, index) in hotQuestions"
                  :key="index"
                  @click="sendFaq(item)"
              >
                {{ item }}
              </span>
            </div>
          </div>
        </div>

        <!-- 会话时间戳 -->
        <div class="time-divider" v-if="chatHistory.length > 0">
          {{ formatCurrentTime() }}
        </div>

        <!-- 聊天记录 -->
        <div class="chat-item" v-for="(item, index) in chatHistory" :key="index">
          <!-- 用户消息 -->
          <div class="user-message" v-if="item.role === 'user'">
            <div class="avatar user-avatar">
              <span>👤</span>
            </div>
            <div class="message-wrapper">
              <div class="message-content">
                {{ item.content }}
              </div>
              <div class="message-time">
                {{ item.time }}
                <button class="copy-btn" @click="copyMessage(item.content)">
                  📋
                </button>
              </div>
            </div>
          </div>

          <!-- AI消息 -->
          <div class="ai-message" v-else>
            <div class="avatar ai-avatar">
              <span>🤖</span>
            </div>
            <div class="message-wrapper">
              <div class="message-content">
                <!-- 加载中 -->
                <div class="loading" v-if="item.loading">
                  <span></span>
                  <span></span>
                  <span></span>
                </div>
                <!-- AI回答内容 -->
                <div v-else v-html="item.content"></div>
              </div>
              <div class="message-time">
                {{ item.time }}
                <button class="copy-btn" @click="copyMessage(item.content)">
                  📋
                </button>
              </div>
            </div>
          </div>
        </div>

        <!-- 底部提示 -->
        <div class="bottom-tip" v-if="chatHistory.length > 0">
          <span>💡 提示：点击消息右下角图标可复制内容</span>
        </div>
      </div>
    </div>

    <!-- 输入区域 -->
    <div class="chat-input-area">
      <!-- 快捷操作 -->
      <div class="input-shortcuts">
        <button
            class="shortcut-btn"
            @click="inputQuery += '订单查询'"
            :disabled="loading"
        >
          订单查询
        </button>
        <button
            class="shortcut-btn"
            @click="inputQuery += '退款政策'"
            :disabled="loading"
        >
          退款政策
        </button>
        <button
            class="shortcut-btn"
            @click="inputQuery += '商品库存'"
            :disabled="loading"
        >
          商品库存
        </button>
      </div>

      <textarea
          v-model="inputQuery"
          rows="3"
          placeholder="请输入你的问题，按Enter发送，Shift+Enter换行..."
          @keyup.enter="handleKeyEnter"
          @keyup.shift.enter="handleShiftEnter"
          :disabled="loading"
          class="chat-textarea"
      ></textarea>

      <div class="input-actions">
        <div class="input-left">
          <button
              class="clean-input-btn"
              @click="inputQuery = ''"
              :disabled="!inputQuery.trim() || loading"
          >
            清空输入
          </button>
          <span class="char-count">
            {{ inputQuery.length }}/500
          </span>
        </div>
        <button
            class="send-btn"
            @click="handleSend"
            :disabled="!inputQuery.trim() || loading || inputQuery.length > 500"
        >
          <span v-if="!loading">发送</span>
          <span class="send-loading" v-if="loading">发送中...</span>
        </button>
      </div>
    </div>

    <!-- 移动端侧边栏切换按钮 -->
    <button class="mobile-sidebar-toggle" @click="isMobile = !isMobile" v-if="isMobileView">
      ☰
    </button>
  </div>
</template>

<script>
export default {
  name: 'AiChatPage',
  data() {
    return {
      // 用户ID（实际项目中建议从登录态获取）
      userId: 1001,
      // 输入的问题
      inputQuery: '',
      // 加载状态
      loading: false,
      // 聊天历史
      chatHistory: [],
      // 暗黑模式
      isDarkTheme: false,
      // 会话开始时间
      sessionStartTime: new Date(),
      // 移动端侧边栏状态
      isMobile: true,
      // 是否为移动端视图
      isMobileView: false,
      // 常见问题列表
      faqList: [
        '如何查询订单物流？',
        '七天无理由退货规则？',
        '商品缺货怎么办？',
        '优惠券如何使用？',
        '售后客服联系方式？',
        '会员积分怎么获取？',
        '包邮的条件是什么？'
      ],
      // 热门问题
      hotQuestions: [
        '退款多久到账？',
        '如何修改收货地址？',
        '发票怎么申请？'
      ]
    }
  },
  mounted() {
    // 检测设备类型
    this.checkMobileView()
    // 监听窗口大小变化
    window.addEventListener('resize', this.handleResize)
    // 监听滚动到底部
    window.addEventListener('resize', this.scrollToBottom)
  },
  beforeDestroy() {
    window.removeEventListener('resize', this.handleResize)
    window.removeEventListener('resize', this.scrollToBottom)
  },
  methods: {
    /**
     * 检测是否为移动端视图
     */
    checkMobileView() {
      this.isMobileView = window.innerWidth < 768
      this.isMobile = this.isMobileView
    },
    /**
     * 处理窗口大小变化
     */
    handleResize() {
      this.checkMobileView()
      this.scrollToBottom()
    },
    /**
     * 切换主题
     */
    toggleTheme() {
      this.isDarkTheme = !this.isDarkTheme
    },
    /**
     * 发送常见问题
     */
    sendFaq(question) {
      this.inputQuery = question
      this.handleSend()
    },
    /**
     * 处理Enter键（发送）
     */
    handleKeyEnter(e) {
      // 阻止默认换行行为
      e.preventDefault()
      this.handleSend()
    },
    /**
     * 处理Shift+Enter（换行）
     */
    handleShiftEnter(e) {
      // 允许换行
      this.inputQuery += '\n'
    },
    /**
     * 发送问题到后端（使用原生fetch）
     */
    async handleSend() {
      const query = this.inputQuery.trim()
      if (!query || this.loading || query.length > 500) return

      // 获取当前时间
      const currentTime = this.formatTime(new Date())

      // 添加用户消息到历史记录
      this.chatHistory.push({
        role: 'user',
        content: query,
        time: currentTime
      })

      // 添加AI加载中的消息
      const loadingIndex = this.chatHistory.push({
        role: 'ai',
        content: '',
        loading: true,
        time: currentTime
      }) - 1

      // 清空输入框
      this.inputQuery = ''
      // 滚动到底部
      this.scrollToBottom()
      // 移动端自动隐藏侧边栏
      if (this.isMobileView) {
        this.isMobile = true
      }

      try {
        this.loading = true
        // 实现fetch超时处理
        const fetchWithTimeout = (url, options = {}, timeout = 30000) => {
          return Promise.race([
            fetch(url, options),
            new Promise((_, reject) =>
                setTimeout(() => reject(new Error('请求超时')), timeout)
            )
          ])
        }

        // 调用后端接口
        const response = await fetchWithTimeout(
            'http://localhost:8080/dianzichanpindaogou/deepseek/send',
            {
              method: 'POST',
              headers: {
                'Content-Type': 'application/json'
              },
              body: JSON.stringify({
                userid: this.userId,
                query: query
              })
            },
            30000
        )

        // 处理响应结果
        if (response.ok) {
          const result = await response.json()
          if (result && result.code === 0) {
            // 更新AI消息
            this.$set(this.chatHistory, loadingIndex, {
              role: 'ai',
              content: this.formatAnswer(result.data.answer),
              loading: false,
              time: this.formatTime(new Date())
            })
          } else {
            this.$set(this.chatHistory, loadingIndex, {
              role: 'ai',
              content: `😥 抱歉，${result?.msg || '请求失败，请稍后再试'}`,
              loading: false,
              time: this.formatTime(new Date())
            })
          }
        } else {
          throw new Error(`HTTP错误：${response.status}`)
        }
      } catch (error) {
        console.error('AI问答请求失败：', error)
        // 更新AI错误消息
        this.$set(this.chatHistory, loadingIndex, {
          role: 'ai',
          content: '😥 网络异常，请检查网络连接或稍后再试',
          loading: false,
          time: this.formatTime(new Date())
        })
      } finally {
        this.loading = false
        this.scrollToBottom()
      }
    },

    /**
     * 格式化回答内容（处理换行和空格）
     */
    formatAnswer(answer) {
      if (!answer) return '暂无回答'
      // 替换换行符为<br>，多个空格替换为&nbsp;
      return answer
          .replace(/\n/g, '<br>')
          .replace(/\s{2,}/g, (match) => '&nbsp;'.repeat(match.length))
    },

    /**
     * 格式化时间
     */
    formatTime(date) {
      const hours = date.getHours().toString().padStart(2, '0')
      const minutes = date.getMinutes().toString().padStart(2, '0')
      return `${hours}:${minutes}`
    },

    /**
     * 格式化当前日期时间
     */
    formatCurrentTime() {
      const date = new Date()
      const month = date.getMonth() + 1
      const day = date.getDate()
      const hours = date.getHours().toString().padStart(2, '0')
      const minutes = date.getMinutes().toString().padStart(2, '0')
      return `${month}月${day}日 ${hours}:${minutes}`
    },

    /**
     * 格式化会话时长
     */
    formatDuration() {
      const now = new Date()
      const duration = Math.floor((now - this.sessionStartTime) / 60000)
      if (duration === 0) return '刚刚'
      return `${duration}分钟`
    },

    /**
     * 滚动到聊天内容底部
     */
    scrollToBottom() {
      this.$nextTick(() => {
        const chatContent = this.$refs.chatContent
        if (chatContent) {
          chatContent.scrollTop = chatContent.scrollHeight
        }
      })
    },

    /**
     * 清空聊天历史
     */
    clearHistory() {
      this.chatHistory = []
      this.sessionStartTime = new Date()
    },

    /**
     * 复制消息内容
     */
    copyMessage(content) {
      // 移除HTML标签
      const text = content.replace(/<br>/g, '\n').replace(/&nbsp;/g, ' ')
      // 创建临时textarea
      const textarea = document.createElement('textarea')
      textarea.value = text
      document.body.appendChild(textarea)
      textarea.select()
      document.execCommand('copy')
      document.body.removeChild(textarea)
      // 简单提示（可替换为自定义提示）
      alert('复制成功！')
    }
  }
}
</script>

<style scoped>
/* 全局样式重置 */
.ai-chat-container * {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

.ai-chat-container {
  width: 100%;
  height: 100vh;
  max-width: 1200px;
  margin: 0 auto;
  display: flex;
  flex-direction: column;
  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
  background-color: #f5f7fa;
  transition: background-color 0.3s;
}

/* 暗黑模式 */
.ai-chat-container.dark-theme {
  background-color: #1e1e2f;
  color: #e5e5e5;
}

/* 头部样式 */
.chat-header {
  padding: 12px 20px;
  background-color: #409eff;
  color: white;
  display: flex;
  justify-content: space-between;
  align-items: center;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
  z-index: 10;
}

.dark-theme .chat-header {
  background-color: #252538;
  border-bottom: 1px solid #383850;
}

.header-left {
  display: flex;
  flex-direction: column;
}

.chat-header h2 {
  margin: 0;
  font-size: 18px;
  font-weight: 600;
}

.online-status {
  font-size: 12px;
  opacity: 0.9;
  display: flex;
  align-items: center;
  margin-top: 4px;
}

.status-dot {
  width: 8px;
  height: 8px;
  border-radius: 50%;
  background-color: #67c23a;
  margin-right: 4px;
}

.header-right {
  display: flex;
  gap: 12px;
}

.theme-btn, .clear-session-btn {
  width: 36px;
  height: 36px;
  border-radius: 50%;
  border: none;
  background-color: rgba(255, 255, 255, 0.2);
  color: white;
  cursor: pointer;
  font-size: 16px;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: background-color 0.2s;
}

.theme-btn:hover, .clear-session-btn:hover {
  background-color: rgba(255, 255, 255, 0.3);
}

.clear-session-btn:disabled {
  opacity: 0.5;
  cursor: not-allowed;
}

/* 主体内容区 */
.chat-main {
  flex: 1;
  display: flex;
  overflow: hidden;
}

/* 侧边栏 */
.sidebar {
  width: 260px;
  background-color: white;
  border-right: 1px solid #e5e7eb;
  padding: 20px;
  display: flex;
  flex-direction: column;
  transition: transform 0.3s;
}

.dark-theme .sidebar {
  background-color: #252538;
  border-right: 1px solid #383850;
}

.sidebar-hidden {
  transform: translateX(-100%);
}

.sidebar-title {
  font-size: 16px;
  font-weight: 600;
  margin-bottom: 16px;
  color: #303133;
}

.dark-theme .sidebar-title {
  color: #e5e5e5;
}

.faq-list {
  flex: 1;
  overflow-y: auto;
}

.faq-item {
  padding: 10px 12px;
  border-radius: 6px;
  margin-bottom: 8px;
  cursor: pointer;
  font-size: 14px;
  color: #606266;
  transition: background-color 0.2s;
}

.dark-theme .faq-item {
  color: #d0d0d0;
}

.faq-item:hover {
  background-color: #f5f7fa;
}

.dark-theme .faq-item:hover {
  background-color: #303048;
}

.faq-item.active {
  opacity: 0.7;
  cursor: not-allowed;
}

.sidebar-footer {
  padding-top: 16px;
  border-top: 1px solid #e5e7eb;
  font-size: 12px;
  color: #909399;
}

.dark-theme .sidebar-footer {
  border-top: 1px solid #383850;
  color: #808098;
}

/* 聊天内容区域 */
.chat-content {
  flex: 1;
  padding: 20px;
  overflow-y: auto;
  background-color: #f5f7fa;
  scroll-behavior: smooth;
}

.dark-theme .chat-content {
  background-color: #1e1e2f;
}

/* 空状态 */
.empty-state {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 100%;
  color: #909399;
  text-align: center;
  padding: 20px;
}

.dark-theme .empty-state {
  color: #808098;
}

.empty-icon {
  font-size: 80px;
  margin-bottom: 16px;
  opacity: 0.5;
}

.empty-state h3 {
  font-size: 20px;
  margin-bottom: 8px;
  color: #303133;
}

.dark-theme .empty-state h3 {
  color: #e5e5e5;
}

.empty-state p {
  font-size: 14px;
  margin-bottom: 24px;
  max-width: 400px;
}

.hot-questions {
  width: 100%;
  max-width: 400px;
}

.hot-tag {
  font-size: 12px;
  color: #409eff;
  margin-bottom: 12px;
  display: inline-block;
}

.hot-list {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.hot-item {
  padding: 6px 12px;
  background-color: white;
  border: 1px solid #e5e7eb;
  border-radius: 16px;
  font-size: 13px;
  cursor: pointer;
  transition: all 0.2s;
}

.dark-theme .hot-item {
  background-color: #252538;
  border: 1px solid #383850;
}

.hot-item:hover {
  background-color: #f5f7fa;
  color: #409eff;
}

.dark-theme .hot-item:hover {
  background-color: #303048;
  color: #409eff;
}

/* 时间分割线 */
.time-divider {
  text-align: center;
  font-size: 12px;
  color: #909399;
  margin: 16px 0;
  position: relative;
}

.dark-theme .time-divider {
  color: #808098;
}

.time-divider::before, .time-divider::after {
  content: '';
  position: absolute;
  top: 50%;
  width: 40%;
  height: 1px;
  background-color: #e5e7eb;
}

.dark-theme .time-divider::before, .dark-theme .time-divider::after {
  background-color: #383850;
}

.time-divider::before {
  left: 0;
}

.time-divider::after {
  right: 0;
}

/* 聊天项 */
.chat-item {
  margin-bottom: 24px;
  display: flex;
}

/* 用户消息 */
.user-message {
  flex-direction: row-reverse;
}

/* AI消息 */
.ai-message {
  flex-direction: row;
}

/* 头像样式 */
.avatar {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
  font-size: 18px;
}

.user-avatar {
  background-color: #409eff;
  color: white;
  margin-left: 12px;
}

.ai-avatar {
  background-color: #67c23a;
  color: white;
  margin-right: 12px;
}

.dark-theme .user-avatar {
  background-color: #53a8ff;
}

.dark-theme .ai-avatar {
  background-color: #7ccc4d;
}

/* 消息容器 */
.message-wrapper {
  display: flex;
  flex-direction: column;
  max-width: 70%;
}

/* 消息内容 */
.message-content {
  padding: 12px 16px;
  border-radius: 8px;
  line-height: 1.6;
  font-size: 14px;
  word-wrap: break-word;
}

.user-message .message-content {
  background-color: #409eff;
  color: white;
  border-bottom-right-radius: 4px;
}

.ai-message .message-content {
  background-color: white;
  color: #303133;
  border: 1px solid #e5e7eb;
  border-bottom-left-radius: 4px;
}

.dark-theme .ai-message .message-content {
  background-color: #252538;
  color: #e5e5e5;
  border: 1px solid #383850;
}

/* 消息时间和复制按钮 */
.message-time {
  font-size: 12px;
  color: #909399;
  margin-top: 4px;
  display: flex;
  align-items: center;
  gap: 8px;
}

.user-message .message-time {
  justify-content: flex-end;
}

.dark-theme .message-time {
  color: #808098;
}

.copy-btn {
  background: none;
  border: none;
  cursor: pointer;
  font-size: 12px;
  opacity: 0.7;
  transition: opacity 0.2s;
}

.copy-btn:hover {
  opacity: 1;
}

/* 加载动画 */
.loading {
  display: flex;
  align-items: center;
  padding: 8px 12px;
}

.loading span {
  display: inline-block;
  width: 8px;
  height: 8px;
  border-radius: 50%;
  background-color: #409eff;
  margin: 0 2px;
  animation: loading 1s infinite ease-in-out;
}

.dark-theme .loading span {
  background-color: #53a8ff;
}

.loading span:nth-child(2) {
  animation-delay: 0.2s;
}

.loading span:nth-child(3) {
  animation-delay: 0.4s;
}

@keyframes loading {
  0%, 100% {
    transform: translateY(0);
  }
  50% {
    transform: translateY(-6px);
  }
}

/* 底部提示 */
.bottom-tip {
  text-align: center;
  font-size: 12px;
  color: #909399;
  margin-top: 16px;
  margin-bottom: 8px;
}

.dark-theme .bottom-tip {
  color: #808098;
}

/* 输入区域 */
.chat-input-area {
  padding: 16px 20px;
  background-color: white;
  border-top: 1px solid #e5e7eb;
  transition: background-color 0.3s;
}

.dark-theme .chat-input-area {
  background-color: #252538;
  border-top: 1px solid #383850;
}

/* 快捷操作按钮 */
.input-shortcuts {
  display: flex;
  gap: 8px;
  margin-bottom: 12px;
  flex-wrap: wrap;
}

.shortcut-btn {
  padding: 6px 12px;
  background-color: #f5f7fa;
  border: 1px solid #e5e7eb;
  border-radius: 4px;
  font-size: 13px;
  cursor: pointer;
  transition: all 0.2s;
}

.dark-theme .shortcut-btn {
  background-color: #303048;
  border: 1px solid #383850;
  color: #e5e5e5;
}

.shortcut-btn:disabled {
  opacity: 0.5;
  cursor: not-allowed;
}

.shortcut-btn:hover:not(:disabled) {
  background-color: #e8eaed;
  color: #409eff;
}

.dark-theme .shortcut-btn:hover:not(:disabled) {
  background-color: #383850;
  color: #53a8ff;
}

/* 输入框 */
.chat-textarea {
  width: 100%;
  padding: 12px;
  border-radius: 8px;
  border: 1px solid #e5e7eb;
  resize: none;
  font-size: 14px;
  font-family: inherit;
  outline: none;
  margin-bottom: 12px;
  background-color: white;
  color: #303133;
}

.dark-theme .chat-textarea {
  background-color: #303048;
  border: 1px solid #383850;
  color: #e5e5e5;
}

.chat-textarea:disabled {
  background-color: #f5f7fa;
  cursor: not-allowed;
  opacity: 0.8;
}

.dark-theme .chat-textarea:disabled {
  background-color: #2a2a40;
}

/* 输入操作区 */
.input-actions {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.input-left {
  display: flex;
  align-items: center;
  gap: 12px;
}

.clean-input-btn {
  padding: 6px 12px;
  background-color: #f5f7fa;
  border: 1px solid #e5e7eb;
  border-radius: 4px;
  font-size: 13px;
  cursor: pointer;
  transition: all 0.2s;
}

.dark-theme .clean-input-btn {
  background-color: #303048;
  border: 1px solid #383850;
  color: #e5e5e5;
}

.clean-input-btn:disabled {
  opacity: 0.5;
  cursor: not-allowed;
}

.clean-input-btn:hover:not(:disabled) {
  background-color: #e8eaed;
}

.dark-theme .clean-input-btn:hover:not(:disabled) {
  background-color: #383850;
}

.char-count {
  font-size: 12px;
  color: #909399;
}

.dark-theme .char-count {
  color: #808098;
}

/* 发送按钮 */
.send-btn {
  padding: 8px 20px;
  border-radius: 6px;
  border: none;
  cursor: pointer;
  font-size: 14px;
  transition: all 0.2s;
  background-color: #409eff;
  color: white;
}

.send-btn:disabled {
  background-color: #a0cfff;
  cursor: not-allowed;
}

.dark-theme .send-btn {
  background-color: #53a8ff;
}

.dark-theme .send-btn:disabled {
  background-color: #3877c0;
}

.send-btn:hover:not(:disabled) {
  background-color: #3399ff;
}

.dark-theme .send-btn:hover:not(:disabled) {
  background-color: #4090e0;
}

.send-loading {
  display: inline-flex;
  align-items: center;
}

.send-loading::after {
  content: '';
  width: 12px;
  height: 12px;
  border: 2px solid transparent;
  border-top-color: white;
  border-radius: 50%;
  animation: spin 1s linear infinite;
  margin-left: 6px;
}

@keyframes spin {
  to {
    transform: rotate(360deg);
  }
}

/* 移动端侧边栏切换按钮 */
.mobile-sidebar-toggle {
  position: fixed;
  left: 16px;
  bottom: 80px;
  width: 40px;
  height: 40px;
  border-radius: 50%;
  background-color: #409eff;
  color: white;
  border: none;
  cursor: pointer;
  font-size: 16px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.2);
  z-index: 99;
  display: none;
}

/* 响应式适配 */
@media (max-width: 768px) {
  .mobile-sidebar-toggle {
    display: block;
  }

  .chat-content {
    padding: 12px;
  }

  .message-wrapper {
    max-width: 80%;
  }

  .chat-input-area {
    padding: 12px;
  }

  .input-shortcuts {
    margin-bottom: 8px;
  }

  .shortcut-btn {
    padding: 4px 8px;
    font-size: 12px;
  }

  .clean-input-btn, .send-btn {
    padding: 6px 12px;
    font-size: 13px;
  }

  .chat-header {
    padding: 10px 16px;
  }

  .chat-header h2 {
    font-size: 16px;
  }
}

@media (max-width: 480px) {
  .input-shortcuts {
    gap: 4px;
  }

  .message-content {
    padding: 10px 12px;
    font-size: 13px;
  }

  .avatar {
    width: 36px;
    height: 36px;
    font-size: 16px;
  }
}
</style>
