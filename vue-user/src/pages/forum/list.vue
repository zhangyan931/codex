<template>
  <div class="forum-community-container">
    <!-- 论坛头部 -->
    <div class="forum-header">
      <div class="header-content">
        <h1 class="forum-title">交流论坛</h1>
        <p class="forum-subtitle">分享购物心得 · 交流使用体验 · 获取购物攻略</p>
      </div>
      <div class="header-stats">
        <div class="stat-item">
          <div class="stat-icon">📝</div>
          <div class="stat-info">
            <div class="stat-number">{{total}}</div>
            <div class="stat-label">帖子总数</div>
          </div>
        </div>
      </div>
    </div>

    <!-- 搜索和发布区域 -->
    <div class="forum-actions">
      <div class="search-container">
        <div class="search-box">
          <svg class="search-icon" viewBox="0 0 24 24" fill="currentColor">
            <path d="M15.5 14h-.79l-.28-.27C15.41 12.59 16 11.11 16 9.5 16 5.91 13.09 3 9.5 3S3 5.91 3 9.5 5.91 16 9.5 16c1.61 0 3.09-.59 4.23-1.57l.27.28v.79l5 4.99L20.49 19l-4.99-5zm-6 0C7.01 14 5 11.99 5 9.5S7.01 5 9.5 5 14 7.01 14 9.5 11.99 14 9.5 14z"/>
          </svg>
          <el-input class="search-input" v-model="title" placeholder="搜索帖子标题..." @keyup.enter="getForumList(1)"></el-input>
        </div>
        <el-button class="search-btn" type="primary" @click="getForumList(1)">
          搜索
        </el-button>
      </div>

      <el-button class="publish-btn" type="primary" @click="toForumAdd">
        <svg class="publish-icon" viewBox="0 0 24 24" fill="currentColor">
          <path d="M19 13h-6v6h-2v-6H5v-2h6V5h2v6h6v2z"/>
        </svg>
        发布新帖
      </el-button>
    </div>

    <!-- 论坛帖子列表 -->
    <div class="forum-main">
      <div class="forum-filters">
        <div class="filter-tabs">
          <el-button class="filter-tab" :class="{active: filterType === 'all'}" @click="changeFilter('all')">
            全部帖子
          </el-button>
          <el-button class="filter-tab" :class="{active: filterType === 'hot'}" @click="changeFilter('hot')">
            热门帖子
          </el-button>
          <el-button class="filter-tab" :class="{active: filterType === 'new'}" @click="changeFilter('new')">
            最新帖子
          </el-button>
        </div>
      </div>

      <div v-if="forumList.length > 0" class="forum-posts">
        <div class="post-card" v-for="(item, index) in forumList" :key="item.id" @click="toForumDetail(item)">
          <div class="post-header">
            <div class="user-avatar">
              <div class="avatar-placeholder">👤</div>
            </div>
            <div class="post-meta">
              <div class="username">{{item.username || '匿名用户'}}</div>
              <div class="post-time">{{formatTime(item.addtime)}}</div>
            </div>
            <div class="post-status" v-if="item.istop === '是'">
              <span class="status-badge top">置顶</span>
            </div>
            <div class="post-status" v-if="index < 3">
              <span class="status-badge hot">热门</span>
            </div>
          </div>

          <div class="post-content">
            <h3 class="post-title">{{item.title}}</h3>
            <div class="post-excerpt">
              {{item.content ? item.content.substring(0, 120) + '...' : '暂无内容'}}
            </div>
          </div>

          <div class="post-footer">
            <div class="post-stats">
              <div class="stat">
                <svg class="stat-icon" viewBox="0 0 24 24" fill="currentColor">
                  <path d="M18 16.08c-.76 0-1.44.3-1.96.77L8.91 12.7c.05-.23.09-.46.09-.7s-.04-.47-.09-.7l7.05-4.11c.54.5 1.25.81 2.04.81 1.66 0 3-1.34 3-3s-1.34-3-3-3-3 1.34-3 3c0 .24.04.47.09.7L8.04 9.81C7.5 9.31 6.79 9 6 9c-1.66 0-3 1.34-3 3s1.34 3 3 3c.79 0 1.5-.31 2.04-.81l7.12 4.16c-.05.21-.08.43-.08.65 0 1.61 1.31 2.92 2.92 2.92 1.61 0 2.92-1.31 2.92-2.92s-1.31-2.92-2.92-2.92z"/>
                </svg>
                <span>{{item.parentid || 0}} 浏览</span>
              </div>
              <div class="stat">
                <svg class="stat-icon" viewBox="0 0 24 24" fill="currentColor">
                  <path d="M21.99 4c0-1.1-.89-2-1.99-2H4c-1.1 0-2 .9-2 2v12c0 1.1.9 2 2 2h14l4 4-.01-18zM18 14H6v-2h12v2zm0-3H6V9h12v2zm0-3H6V6h12v2z"/>
                </svg>
                <span>{{item.reply || 0}} 回复</span>
              </div>
              <div class="stat">
                <svg class="stat-icon" viewBox="0 0 24 24" fill="currentColor">
                  <path d="M12 21.35l-1.45-1.32C5.4 15.36 2 12.28 2 8.5 2 5.42 4.42 3 7.5 3c1.74 0 3.41.81 4.5 2.09C13.09 3.81 14.76 3 16.5 3 19.58 3 22 5.42 22 8.5c0 3.78-3.4 6.86-8.55 11.54L12 21.35z"/>
                </svg>
                <span>{{item.like || 0}} 点赞</span>
              </div>
            </div>
            <div class="post-tags">
              <el-tag class="post-tag" size="small">交流</el-tag>
              <el-tag class="post-tag" size="small" type="success">购物</el-tag>
            </div>
          </div>
        </div>
      </div>

      <!-- 空状态 -->
      <div v-else class="forum-empty">
        <div class="empty-icon">💬</div>
        <h3 class="empty-title">暂无帖子</h3>
        <p class="empty-desc">还没有人发表帖子，快来分享你的购物心得吧！</p>
        <el-button class="empty-btn" @click="toForumAdd">发布第一个帖子</el-button>
      </div>

      <!-- 分页 -->
      <el-pagination
          v-if="forumList.length > 0"
          background
          class="forum-pagination"
          :layout="['prev', 'pager', 'next'].join()"
          :page-size="pageSize"
          :page-sizes="pageSizes"
          :total="total"
          @current-change="curChange"
          @size-change="sizeChange"
      ></el-pagination>
    </div>

    <!-- 侧边栏 -->
    <div class="forum-sidebar">
      <div class="sidebar-card rules-card">
        <h3 class="sidebar-title">论坛规则</h3>
        <ul class="rules-list">
          <li class="rule-item">💬 文明交流，互相尊重</li>
          <li class="rule-item">🛒 分享真实的购物体验</li>
          <li class="rule-item">✅ 提供有用的购物建议</li>
          <li class="rule-item">🚫 禁止广告和垃圾信息</li>
          <li class="rule-item">⭐ 优质帖子会获得置顶</li>
        </ul>
      </div>

      <div class="sidebar-card hot-topics">
        <h3 class="sidebar-title">热门话题</h3>
        <div class="topics-list">
          <div class="topic-item">
            <div class="topic-icon">🔥</div>
            <div class="topic-info">
              <div class="topic-title">双11购物攻略分享</div>
              <div class="topic-stats">128 浏览 · 24 回复</div>
            </div>
          </div>
          <div class="topic-item">
            <div class="topic-icon">📱</div>
            <div class="topic-info">
              <div class="topic-title">新款手机使用体验</div>
              <div class="topic-stats">96 浏览 · 18 回复</div>
            </div>
          </div>
          <div class="topic-item">
            <div class="topic-icon">👕</div>
            <div class="topic-info">
              <div class="topic-title">秋冬服饰搭配建议</div>
              <div class="topic-stats">84 浏览 · 15 回复</div>
            </div>
          </div>
          <div class="topic-item">
            <div class="topic-icon">🍎</div>
            <div class="topic-info">
              <div class="topic-title">生鲜水果购买经验</div>
              <div class="topic-stats">72 浏览 · 12 回复</div>
            </div>
          </div>
        </div>
      </div>

      <div class="sidebar-card quick-publish">
        <h3 class="sidebar-title">快速发帖</h3>
        <el-button class="quick-publish-btn" type="primary" @click="toForumAdd">
          <svg viewBox="0 0 24 24" fill="currentColor">
            <path d="M19 13h-6v6h-2v-6H5v-2h6V5h2v6h6v2z"/>
          </svg>
          我要发帖
        </el-button>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  data() {
    return {
      formSearch: {},
      title: '',
      layouts: '',
      forumList: [],
      total: 1,
      pageSize: 10,
      pageSizes: [10, 20, 30, 50],
      totalPage: 1,
      filterType: 'all'
    }
  },
  created() {
    this.getForumList(1);
  },
  methods: {
    getForumList(page) {
      let params = {page, limit: this.pageSize, isdone: '开放', sort: 'istop,toptime', order: 'desc,desc'};
      let searchWhere = {};
      if(this.title != '') searchWhere.title = '%' + this.title + '%';
      this.$http.get('forum/flist', {params: Object.assign(params, searchWhere)}).then(res => {
        if (res.data.code == 0) {
          this.forumList = res.data.data.list;
          this.total = res.data.data.total;
          this.pageSize = res.data.data.pageSize;
          this.pageSizes = [this.pageSize, this.pageSize*2, this.pageSize*3, this.pageSize*5];
          this.totalPage = res.data.data.totalPage;
        }
      });
    },
    curChange(page) {
      this.getForumList(page);
    },
    prevClick(page) {
      this.getForumList(page);
    },
    nextClick(page) {
      this.getForumList(page);
    },
    sizeChange(size) {
      this.pageSize = size
      this.getForumList(1);
    },
    toForumAdd() {
      this.$router.push('/index/forumAdd');
    },
    toForumDetail(item) {
      this.$router.push({path: '/index/forumDetail', query: {id: item.id}});
    },
    formatTime(time) {
      if (!time) return '刚刚';
      const date = new Date(time);
      const now = new Date();
      const diff = now - date;

      const minute = 60 * 1000;
      const hour = 60 * minute;
      const day = 24 * hour;

      if (diff < minute) {
        return '刚刚';
      } else if (diff < hour) {
        return Math.floor(diff / minute) + '分钟前';
      } else if (diff < day) {
        return Math.floor(diff / hour) + '小时前';
      } else {
        return date.getMonth() + 1 + '月' + date.getDate() + '日';
      }
    },
    changeFilter(type) {
      this.filterType = type;
      let params = {page: 1, limit: this.pageSize, isdone: '开放'};

      if (type === 'hot') {
        params.sort = 'reply,like';
        params.order = 'desc,desc';
      } else if (type === 'new') {
        params.sort = 'addtime';
        params.order = 'desc';
      } else {
        params.sort = 'istop,toptime';
        params.order = 'desc,desc';
      }

      this.$http.get('forum/flist', {params}).then(res => {
        if (res.data.code == 0) {
          this.forumList = res.data.data.list;
          this.total = res.data.data.total;
        }
      });
    }
  }
}
</script>

<style scoped>
.forum-community-container {
  min-height: 100vh;
  background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
  padding: 40px 12%;
  display: flex;
  flex-direction: column;
  position: relative;
}

/* 论坛头部 */
.forum-header {
  background: white;
  border-radius: 16px;
  padding: 40px;
  margin-bottom: 30px;
  box-shadow: 0 8px 40px rgba(0, 0, 0, 0.08);
  display: flex;
  align-items: center;
  justify-content: space-between;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
}

.header-content {
  flex: 1;
}

.forum-title {
  font-size: 36px;
  font-weight: 700;
  margin: 0 0 12px;
  letter-spacing: 1px;
}

.forum-subtitle {
  font-size: 16px;
  opacity: 0.9;
  margin: 0;
  font-weight: 300;
}

.header-stats {
  display: flex;
  gap: 30px;
}

.stat-item {
  display: flex;
  align-items: center;
  gap: 16px;
  padding: 20px;
  background: rgba(255, 255, 255, 0.1);
  border-radius: 12px;
  backdrop-filter: blur(10px);
  border: 1px solid rgba(255, 255, 255, 0.2);
  min-width: 180px;
}

.stat-icon {
  font-size: 32px;
}

.stat-info {
  display: flex;
  flex-direction: column;
}

.stat-number {
  font-size: 28px;
  font-weight: 700;
  line-height: 1;
}

.stat-label {
  font-size: 14px;
  opacity: 0.9;
  margin-top: 4px;
}

/* 搜索和发布区域 */
.forum-actions {
  background: white;
  border-radius: 16px;
  padding: 30px;
  margin-bottom: 30px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 20px;
}

.search-container {
  display: flex;
  align-items: center;
  gap: 12px;
  flex: 1;
}

.search-box {
  flex: 1;
  position: relative;
}

.search-icon {
  position: absolute;
  left: 16px;
  top: 50%;
  transform: translateY(-50%);
  width: 20px;
  height: 20px;
  color: #999;
  z-index: 2;
}

.search-input :deep(.el-input__inner) {
  padding-left: 48px;
  height: 50px;
  border-radius: 12px;
  border: 2px solid #e8eaed;
  font-size: 16px;
  transition: all 0.3s ease;
}

.search-input :deep(.el-input__inner:focus) {
  border-color: #667eea;
  box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
}

.search-btn {
  padding: 0 30px;
  height: 50px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border: none;
  border-radius: 12px;
  font-weight: 600;
  font-size: 16px;
  transition: all 0.3s ease;
  min-width: 120px;
}

.search-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3);
}

.publish-btn {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 0 30px;
  height: 50px;
  background: #1c6a6d;
  color: white;
  border: none;
  border-radius: 12px;
  font-weight: 600;
  font-size: 16px;
  transition: all 0.3s ease;
  min-width: 150px;
}

.publish-btn:hover {
  background: #15595c;
  transform: translateY(-2px);
  box-shadow: 0 8px 25px rgba(28, 106, 109, 0.3);
}

.publish-icon {
  width: 20px;
  height: 20px;
}

/* 主内容区布局 */
.forum-main {
  flex: 1;
  background: white;
  border-radius: 16px;
  padding: 30px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
}

/* 筛选标签 */
.forum-filters {
  margin-bottom: 30px;
}

.filter-tabs {
  display: flex;
  gap: 10px;
  border-bottom: 2px solid #f0f2f5;
  padding-bottom: 20px;
}

.filter-tab {
  padding: 8px 24px;
  border: none;
  background: #f8f9fa;
  color: #666;
  border-radius: 20px;
  font-weight: 500;
  transition: all 0.3s ease;
}

.filter-tab:hover {
  background: #e9ecef;
  color: #333;
  transform: translateY(-2px);
}

.filter-tab.active {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
}

/* 帖子列表 */
.forum-posts {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.post-card {
  background: white;
  border-radius: 12px;
  padding: 30px;
  border: 1px solid #e8eaed;
  transition: all 0.3s ease;
  cursor: pointer;
  position: relative;
  overflow: hidden;
}

.post-card:hover {
  transform: translateY(-4px);
  border-color: #667eea;
  box-shadow: 0 8px 30px rgba(102, 126, 234, 0.1);
}

.post-card:hover::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  height: 3px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

.post-header {
  display: flex;
  align-items: center;
  gap: 16px;
  margin-bottom: 20px;
}

.user-avatar {
  width: 50px;
  height: 50px;
  border-radius: 50%;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
}

.avatar-placeholder {
  font-size: 24px;
  color: white;
}

.post-meta {
  flex: 1;
}

.username {
  font-weight: 600;
  color: #333;
  margin-bottom: 4px;
  font-size: 16px;
}

.post-time {
  font-size: 13px;
  color: #888;
}

.post-status {
  display: flex;
  gap: 8px;
}

.status-badge {
  padding: 4px 12px;
  border-radius: 20px;
  font-size: 12px;
  font-weight: 500;
}

.status-badge.top {
  background: linear-gradient(135deg, #ff6b6b 0%, #ff4757 100%);
  color: white;
}

.status-badge.hot {
  background: linear-gradient(135deg, #ffa726 0%, #ff9800 100%);
  color: white;
}

.post-content {
  margin-bottom: 20px;
}

.post-title {
  font-size: 20px;
  font-weight: 600;
  color: #333;
  margin: 0 0 12px;
  line-height: 1.4;
}

.post-excerpt {
  font-size: 15px;
  color: #666;
  line-height: 1.6;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.post-footer {
  display: flex;
  align-items: center;
  justify-content: space-between;
  flex-wrap: wrap;
  gap: 16px;
  padding-top: 20px;
  border-top: 1px solid #f0f2f5;
}

.post-stats {
  display: flex;
  gap: 24px;
}

.stat {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 14px;
  color: #666;
}

.stat-icon {
  width: 16px;
  height: 16px;
  color: #999;
}

.post-tags {
  display: flex;
  gap: 8px;
}

.post-tag {
  border-radius: 6px;
  font-size: 12px;
  height: 26px;
  line-height: 24px;
}

/* 空状态 */
.forum-empty {
  text-align: center;
  padding: 60px 40px;
}

.empty-icon {
  font-size: 80px;
  margin-bottom: 24px;
  opacity: 0.3;
}

.empty-title {
  font-size: 20px;
  font-weight: 600;
  color: #333;
  margin-bottom: 12px;
}

.empty-desc {
  color: #666;
  font-size: 15px;
  margin-bottom: 32px;
  max-width: 400px;
  margin-left: auto;
  margin-right: auto;
  line-height: 1.6;
}

.empty-btn {
  padding: 12px 32px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border: none;
  border-radius: 8px;
  font-weight: 500;
  font-size: 16px;
  transition: all 0.3s ease;
}

.empty-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3);
}

/* 分页 */
.forum-pagination {
  margin-top: 40px;
  text-align: center;
}

.forum-pagination :deep(.el-pagination.is-background .btn-next),
.forum-pagination :deep(.el-pagination.is-background .btn-prev),
.forum-pagination :deep(.el-pagination.is-background .el-pager li) {
  background: white;
  border: 1px solid #e8eaed;
  border-radius: 8px;
  min-width: 40px;
  height: 40px;
  line-height: 40px;
  font-size: 14px;
}

.forum-pagination :deep(.el-pagination.is-background .btn-next:hover),
.forum-pagination :deep(.el-pagination.is-background .btn-prev:hover),
.forum-pagination :deep(.el-pagination.is-background .el-pager li:hover) {
  color: #667eea;
  border-color: #667eea;
}

.forum-pagination :deep(.el-pagination.is-background .el-pager li.active) {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border-color: transparent;
}

/* 侧边栏 */
.forum-sidebar {
  position: absolute;
  right: 12%;
  top: 270px;
  width: 320px;
}

.sidebar-card {
  background: white;
  border-radius: 16px;
  padding: 24px;
  margin-bottom: 20px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
}

.sidebar-title {
  font-size: 18px;
  font-weight: 600;
  color: #333;
  margin: 0 0 20px;
  padding-bottom: 16px;
  border-bottom: 2px solid #f0f2f5;
}

.rules-list {
  list-style: none;
  padding: 0;
  margin: 0;
}

.rule-item {
  padding: 12px 0;
  color: #555;
  font-size: 14px;
  display: flex;
  align-items: center;
  gap: 10px;
  border-bottom: 1px dashed #f0f2f5;
}

.rule-item:last-child {
  border-bottom: none;
}

/* 热门话题 */
.topics-list {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.topic-item {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 12px;
  border-radius: 8px;
  transition: all 0.3s ease;
  cursor: pointer;
}

.topic-item:hover {
  background: #f8f9ff;
  transform: translateX(4px);
}

.topic-icon {
  font-size: 24px;
  width: 40px;
  height: 40px;
  background: #f0f2f5;
  border-radius: 8px;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
}

.topic-info {
  flex: 1;
  min-width: 0;
}

.topic-title {
  font-weight: 500;
  color: #333;
  margin-bottom: 4px;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.topic-stats {
  font-size: 12px;
  color: #888;
}

/* 快速发帖 */
.quick-publish-btn {
  width: 100%;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  padding: 16px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border: none;
  border-radius: 12px;
  font-weight: 600;
  font-size: 16px;
  transition: all 0.3s ease;
}

.quick-publish-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3);
}

.quick-publish-btn svg {
  width: 20px;
  height: 20px;
}

/* 响应式设计 */
@media (max-width: 1400px) {
  .forum-community-container {
    padding: 30px 5%;
  }

  .forum-sidebar {
    right: 5%;
  }
}

@media (max-width: 1200px) {
  .forum-community-container {
    padding: 20px 5%;
  }

  .forum-sidebar {
    position: static;
    width: 100%;
    margin-top: 30px;
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
    gap: 20px;
  }

  .forum-header {
    flex-direction: column;
    text-align: center;
    gap: 30px;
  }

  .header-stats {
    justify-content: center;
  }
}

@media (max-width: 768px) {
  .forum-header {
    padding: 30px 20px;
  }

  .forum-title {
    font-size: 28px;
  }

  .stat-item {
    min-width: 140px;
    padding: 15px;
  }

  .forum-actions {
    flex-direction: column;
    padding: 20px;
  }

  .search-container {
    width: 100%;
  }

  .publish-btn {
    width: 100%;
  }

  .forum-main {
    padding: 20px;
  }

  .filter-tabs {
    overflow-x: auto;
    padding-bottom: 15px;
  }

  .post-card {
    padding: 20px;
  }

  .post-header {
    flex-wrap: wrap;
  }

  .post-footer {
    flex-direction: column;
    align-items: flex-start;
  }

  .post-stats {
    width: 100%;
    justify-content: space-between;
  }
}
</style>
