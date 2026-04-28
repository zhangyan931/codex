<template>
  <div class="ecommerce-main-container">
    <!-- 顶部导航栏 -->
    <header class="main-header">
      <div class="header-top-bar">
        <div class="logo-container" @click="goMenu('/index/home')">
          <div class="logo-icon">🛍️</div>
          <div class="logo-text">
            <h1 class="brand-name">个性化电子产品智能导购商城</h1>
            <p class="brand-tagline">品质生活 · 购物无忧</p>
          </div>
        </div>

        <div class="user-actions">
          <el-button v-if="Token" class="action-btn cart-btn" @click.native="goMenu('/index/cart')">
            <svg class="action-icon" viewBox="0 0 24 24" fill="currentColor">
              <path d="M7 18c-1.1 0-1.99.9-1.99 2S5.9 22 7 22s2-.9 2-2-.9-2-2-2zM1 2v2h2l3.6 7.59-1.35 2.45c-.16.28-.25.61-.25.96 0 1.1.9 2 2 2h12v-2H7.42c-.14 0-.25-.11-.25-.25l.03-.12.9-1.63h7.45c.75 0 1.41-.41 1.75-1.03l3.58-6.49c.08-.14.12-.31.12-.48 0-.55-.45-1-1-1H5.21l-.94-2H1zm16 16c-1.1 0-1.99.9-1.99 2s.89 2 1.99 2 2-.9 2-2-.9-2-2-2z"/>
            </svg>
            <span>购物车</span>
            <div class="cart-indicator" v-if="false">3</div>
          </el-button>

          <el-button v-if="Token" class="action-btn service-btn" @click.native="goChat">
            <svg class="action-icon" viewBox="0 0 24 24" fill="currentColor">
              <path d="M20 2H4c-1.1 0-1.99.9-1.99 2L2 22l4-4h14c1.1 0 2-.9 2-2V4c0-1.1-.9-2-2-2zM6 9h12v2H6V9zm8 5H6v-2h8v2zm4-6H6V6h12v2z"/>
            </svg>
            <span>在线客服</span>
          </el-button>

          <div class="user-profile" v-if="Token">
            <div class="avatar-wrapper" @click="goMenu('/index/center')">
              <img class="user-avatar" :src="headportrait?baseUrl + headportrait:require('@/assets/avator.png')" alt="用户头像">
              <div class="avatar-status"></div>
            </div>
            <div class="user-info">
              <div class="username" @click="goMenu('/index/center')">{{username}}</div>
              <div class="user-role">{{getUserRole()}}</div>
            </div>
            <el-button class="logout-btn" @click="logout">
              <svg viewBox="0 0 24 24" fill="currentColor">
                <path d="M17 7l-1.41 1.41L18.17 11H8v2h10.17l-2.58 2.58L17 17l5-5zM4 5h8V3H4c-1.1 0-2 .9-2 2v14c0 1.1.9 2 2 2h8v-2H4V5z"/>
              </svg>
            </el-button>
          </div>

          <el-button v-if="!Token" class="login-btn" @click="toLogin()">
            <svg viewBox="0 0 24 24" fill="currentColor">
              <path d="M11 7L9.6 8.4l2.6 2.6H2v2h10.2l-2.6 2.6L11 17l5-5-5-5zm9 12h-8v2h8c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2h-8v2h8v14z"/>
            </svg>
            <span>登录/注册</span>
          </el-button>
        </div>
      </div>

      <!-- 主导航 -->
      <nav class="main-navigation">
        <div class="nav-container">
          <ul class="nav-menu">
            <li class="nav-item" :class="{active: $route.path === '/index/home'}" @click="goMenu('/index/home')">
              <div class="nav-icon">🏠</div>
              <span class="nav-text">系统主页</span>
              <div class="nav-indicator"></div>
            </li>

            <li class="nav-item" v-for="(menu, index) in menuList" :key="index"
                :class="{active: $route.path === menu.url}"
                @click="goMenu(menu.url)">
              <div class="nav-icon">{{getMenuIcon(index)}}</div>
              <span class="nav-text">{{menu.name}}</span>
              <div class="nav-indicator"></div>
            </li>
          </ul>

          <div class="nav-search">
            <div class="search-container">
              <svg class="search-icon" viewBox="0 0 24 24" fill="currentColor">
                <path d="M15.5 14h-.79l-.28-.27C15.41 12.59 16 11.11 16 9.5 16 5.91 13.09 3 9.5 3S3 5.91 3 9.5 5.91 16 9.5 16c1.61 0 3.09-.59 4.23-1.57l.27.28v.79l5 4.99L20.49 19l-4.99-5zm-6 0C7.01 14 5 11.99 5 9.5S7.01 5 9.5 5 14 7.01 14 9.5 11.99 14 9.5 14z"/>
              </svg>
              <input type="text" class="search-input" placeholder="搜索商品、店铺...">
              <el-button class="search-btn">搜索</el-button>
            </div>
          </div>
        </div>
      </nav>
    </header>

    <!-- 轮播图区域 -->
    <div class="hero-banner">
      <div class="swiper-container" id="mainSwiper">
        <div class="swiper-wrapper">
          <div class="swiper-slide banner-item" v-for="item in carouselList" :key="item.id"
               @click="carouselClick(item.url)">
            <div class="banner-overlay"></div>
            <img class="banner-image" :src="baseUrl + item.value" :alt="item.name">
            <div class="banner-content">
              <h2 class="banner-title">{{item.name || '热门推荐'}}</h2>
              <p class="banner-desc">发现品质好物，享受购物乐趣</p>
              <el-button class="banner-btn">立即查看</el-button>
            </div>
          </div>
        </div>

        <div class="swiper-pagination"></div>
        <div class="swiper-button-next">
          <svg viewBox="0 0 24 24" fill="currentColor">
            <path d="M10 6L8.59 7.41 13.17 12l-4.58 4.59L10 18l6-6z"/>
          </svg>
        </div>
        <div class="swiper-button-prev">
          <svg viewBox="0 0 24 24" fill="currentColor">
            <path d="M15.41 7.41L14 6l-6 6 6 6 1.41-1.41L10.83 12z"/>
          </svg>
        </div>
      </div>

      <div class="banner-features">
        <div class="feature-item">
          <div class="feature-icon">🚚</div>
          <div class="feature-content">
            <h3>快速配送</h3>
            <p>当日达 · 准时送达</p>
          </div>
        </div>
        <div class="feature-item">
          <div class="feature-icon">🛡️</div>
          <div class="feature-content">
            <h3>正品保障</h3>
            <p>官方授权 · 假一赔十</p>
          </div>
        </div>
        <div class="feature-item">
          <div class="feature-icon">💳</div>
          <div class="feature-content">
            <h3>便捷支付</h3>
            <p>多种支付 · 安全可靠</p>
          </div>
        </div>
        <div class="feature-item">
          <div class="feature-icon">📦</div>
          <div class="feature-content">
            <h3>无忧退换</h3>
            <p>7天无理由 · 售后无忧</p>
          </div>
        </div>
      </div>
    </div>

    <!-- 主内容区 -->
    <main class="main-content">
      <div class="content-wrapper">
        <router-view id="scrollView"></router-view>
      </div>
    </main>

    <!-- 底部信息 -->
    <footer class="main-footer">
      <div class="footer-content">
        <div class="footer-section">
          <div class="footer-logo">
            <div class="footer-logo-icon">🛍️</div>
            <div class="footer-logo-text">
              <h3>个性化电子产品智能导购商城</h3>
              <p>让购物更简单，让生活更美好</p>
            </div>
          </div>
          <div class="social-links">
            <div class="social-icon">📱</div>
            <div class="social-icon">💬</div>
            <div class="social-icon">📧</div>
            <div class="social-icon">📹</div>
          </div>
        </div>

        <div class="footer-grid">
          <div class="footer-column">
            <h4 class="column-title">购物指南</h4>
            <ul class="column-links">
              <li>购物流程</li>
              <li>会员介绍</li>
              <li>常见问题</li>
              <li>联系客服</li>
            </ul>
          </div>
          <div class="footer-column">
            <h4 class="column-title">支付方式</h4>
            <ul class="column-links">
              <li>微信支付</li>
              <li>支付宝</li>
              <li>银联支付</li>
              <li>货到付款</li>
            </ul>
          </div>
          <div class="footer-column">
            <h4 class="column-title">配送服务</h4>
            <ul class="column-links">
              <li>配送说明</li>
              <li>配送进度</li>
              <li>运费说明</li>
              <li>自提服务</li>
            </ul>
          </div>
          <div class="footer-column">
            <h4 class="column-title">售后服务</h4>
            <ul class="column-links">
              <li>退换货政策</li>
              <li>保修条款</li>
              <li>投诉建议</li>
              <li>维修中心</li>
            </ul>
          </div>
        </div>

        <div class="footer-bottom">
          <div class="copyright">
            © 2026 个性化电子产品智能导购商城 版权所有 | 增值电信业务经营许可证
          </div>
          <div class="footer-links">
            <span>隐私政策</span>
            <span>用户协议</span>
            <span>法律声明</span>
            <span>网站地图</span>
          </div>
        </div>
      </div>
    </footer>

    <!-- 在线客服对话框 -->
    <el-dialog title="在线客服" :visible.sync="chatFormVisible" width="600px" :before-close="chatClose" class="chat-dialog">
      <div class="chat-header">
        <div class="chat-avatar">
          <img :src="require('@/assets/avator.png')" alt="客服头像">
        </div>
        <div class="chat-info">
          <h4>客服小E</h4>
          <p>在线时间：9:00-22:00</p>
        </div>
        <div class="chat-status online"></div>
      </div>

      <div class="chat-messages" id="chat-content">
        <div class="message-date">今天</div>

        <div v-bind:key="item.id" v-for="item in chatList">
          <div v-if="item.ask" class="message-wrapper user-message">
            <div class="message-content">
              <div class="message-text">{{item.ask}}</div>
              <div class="message-time">{{formatTime(item.addtime)}}</div>
            </div>
          </div>
          <div v-else class="message-wrapper service-message">
            <div class="message-avatar">
              <img :src="require('@/assets/avator.png')" alt="客服头像">
            </div>
            <div class="message-content">
              <div class="message-text">{{item.reply}}</div>
              <div class="message-time">{{formatTime(item.addtime)}}</div>
            </div>
          </div>
        </div>
      </div>

      <div class="chat-input">
        <el-input v-model="form.ask" placeholder="请输入您的问题..." @keyup.enter.native="addChat">
          <template #append>
            <el-button type="primary" @click="addChat">
              <svg viewBox="0 0 24 24" fill="currentColor">
                <path d="M2.01 21L23 12 2.01 3 2 10l15 2-15 2z"/>
              </svg>
            </el-button>
          </template>
        </el-input>
      </div>
    </el-dialog>

    <!-- 浮动按钮 -->
    <div class="floating-buttons">
      <el-button class="floating-btn top-btn" @click="scrollToTop">
        <svg viewBox="0 0 24 24" fill="currentColor">
          <path d="M7.41 15.41L12 10.83l4.59 4.58L18 14l-6-6-6 6z"/>
        </svg>
      </el-button>
      <el-button class="floating-btn cart-btn" v-if="Token" @click="goMenu('/index/cart')">
        <svg viewBox="0 0 24 24" fill="currentColor">
          <path d="M7 18c-1.1 0-1.99.9-1.99 2S5.9 22 7 22s2-.9 2-2-.9-2-2-2zM1 2v2h2l3.6 7.59-1.35 2.45c-.16.28-.25.61-.25.96 0 1.1.9 2 2 2h12v-2H7.42c-.14 0-.25-.11-.25-.25l.03-.12.9-1.63h7.45c.75 0 1.41-.41 1.75-1.03l3.58-6.49c.08-.14.12-.31.12-.48 0-.55-.45-1-1-1H5.21l-.94-2H1zm16 16c-1.1 0-1.99.9-1.99 2s.89 2 1.99 2 2-.9 2-2-.9-2-2-2z"/>
        </svg>
      </el-button>
      <el-button class="floating-btn service-btn" @click="goChat">
        <svg viewBox="0 0 24 24" fill="currentColor">
          <path d="M20 2H4c-1.1 0-1.99.9-1.99 2L2 22l4-4h14c1.1 0 2-.9 2-2V4c0-1.1-.9-2-2-2zM6 9h12v2H6V9zm8 5H6v-2h8v2zm4-6H6V6h12v2z"/>
        </svg>
      </el-button>
    </div>
  </div>
</template>

<script>
import Vue from 'vue'
import Swiper from "swiper";

export default {
  data() {
    return {
      activeIndex: '0',
      roleMenus: [{
        "backMenu": [{
          "child": [{
            "allButtons": ["新增", "查看", "修改", "删除"],
            "appFrontIcon": "cuIcon-cardboard",
            "buttons": ["新增", "查看", "修改", "删除"],
            "menu": "用户",
            "menuJump": "列表",
            "tableName": "yonghu"
          }], "menu": "用户管理"
        }, {
          "child": [{
            "allButtons": ["新增", "查看", "修改", "删除"],
            "appFrontIcon": "cuIcon-pic",
            "buttons": ["新增", "查看", "修改", "删除"],
            "menu": "商家",
            "menuJump": "列表",
            "tableName": "shangjia"
          }], "menu": "商家管理"
        }, {
          "child": [{
            "allButtons": ["新增", "查看", "修改", "删除"],
            "appFrontIcon": "cuIcon-explore",
            "buttons": ["新增", "查看", "修改", "删除"],
            "menu": "商品分类",
            "menuJump": "列表",
            "tableName": "shangpinfenlei"
          }], "menu": "商品分类管理"
        }, {
          "child": [{
            "allButtons": ["新增", "查看", "修改", "删除", "查看评论"],
            "appFrontIcon": "cuIcon-pay",
            "buttons": ["查看", "删除", "查看评论"],
            "menu": "商品信息",
            "menuJump": "列表",
            "tableName": "shangpinxinxi"
          }], "menu": "商品信息管理"
        }, {
          "child": [{
            "allButtons": ["新增", "查看", "修改", "删除"],
            "appFrontIcon": "cuIcon-explore",
            "buttons": ["新增", "查看", "修改", "删除"],
            "menu": "公告信息",
            "menuJump": "列表",
            "tableName": "gonggaoxinxi"
          }], "menu": "公告信息管理"
        }, {
          "child": [{
            "allButtons": ["新增", "查看", "修改", "删除"],
            "appFrontIcon": "cuIcon-group",
            "buttons": ["查看", "修改", "删除"],
            "menu": "交流论坛",
            "tableName": "forum"
          }], "menu": "交流论坛"
        }, {
          "child": [{
            "allButtons": ["新增", "查看", "修改", "删除"],
            "appFrontIcon": "cuIcon-rank",
            "buttons": ["新增", "查看", "修改", "删除"],
            "menu": "轮播图管理",
            "tableName": "config"
          }, {
            "allButtons": ["新增", "查看", "修改", "删除"],
            "appFrontIcon": "cuIcon-service",
            "buttons": ["新增", "查看", "修改", "删除"],
            "menu": "在线客服",
            "tableName": "chat"
          }], "menu": "系统管理"
        }, {
          "child": [{
            "allButtons": ["新增", "查看", "修改", "删除", "导出", "日销量", "月销量", "年销量", "品销量", "类销量", "日销额", "月销额", "年销额", "品销额", "类销额", "发货", "物流", "核销"],
            "appFrontIcon": "cuIcon-vip",
            "buttons": ["查看", "删除"],
            "menu": "已支付订单",
            "tableName": "orders/已支付"
          }, {
            "allButtons": ["新增", "查看", "修改", "删除", "导出", "日销量", "月销量", "年销量", "品销量", "类销量", "日销额", "月销额", "年销额", "品销额", "类销额", "物流", "退货审核"],
            "appFrontIcon": "cuIcon-brand",
            "buttons": ["查看", "删除", "日销量", "月销量", "年销量", "品销量", "日销额", "月销额", "年销额", "品销额"],
            "menu": "已完成订单",
            "tableName": "orders/已完成"
          }, {
            "allButtons": ["新增", "查看", "修改", "删除", "导出", "日销量", "月销量", "年销量", "品销量", "类销量", "日销额", "月销额", "年销额", "品销额", "类销额"],
            "appFrontIcon": "cuIcon-taxi",
            "buttons": ["查看", "删除"],
            "menu": "已取消订单",
            "tableName": "orders/已取消"
          }, {
            "allButtons": ["新增", "查看", "修改", "删除", "导出", "日销量", "月销量", "年销量", "品销量", "类销量", "日销额", "月销额", "年销额", "品销额", "类销额", "物流"],
            "appFrontIcon": "cuIcon-taxi",
            "buttons": ["查看", "删除"],
            "menu": "已退款订单",
            "tableName": "orders/已退款"
          }, {
            "allButtons": ["新增", "查看", "修改", "删除", "导出", "日销量", "月销量", "年销量", "品销量", "类销量", "日销额", "月销额", "年销额", "品销额", "类销量", "确认收货", "物流"],
            "appFrontIcon": "cuIcon-cardboard",
            "buttons": ["查看", "删除"],
            "menu": "已发货订单",
            "tableName": "orders/已发货"
          }, {
            "allButtons": ["新增", "查看", "修改", "删除", "导出", "日销量", "月销量", "年销量", "品销量", "类销量", "日销额", "月销额", "年销额", "品销额", "类销额"],
            "appFrontIcon": "cuIcon-paint",
            "buttons": ["查看", "删除"],
            "menu": "未支付订单",
            "tableName": "orders/未支付"
          }], "menu": "订单管理"
        }],
        "frontMenu": [{
          "child": [{
            "allButtons": ["新增", "查看", "修改", "删除"],
            "appFrontIcon": "cuIcon-cardboard",
            "buttons": ["查看"],
            "menu": "商家列表",
            "menuJump": "列表",
            "tableName": "shangjia"
          }], "menu": "商家模块"
        }, {
          "child": [{
            "allButtons": ["新增", "查看", "修改", "删除", "查看评论"],
            "appFrontIcon": "cuIcon-skin",
            "buttons": ["查看"],
            "menu": "商品信息列表",
            "menuJump": "列表",
            "tableName": "shangpinxinxi"
          }], "menu": "商品信息模块"
        }, {
          "child": [{
            "allButtons": ["新增", "查看", "修改", "删除"],
            "appFrontIcon": "cuIcon-time",
            "buttons": ["查看"],
            "menu": "公告信息列表",
            "menuJump": "列表",
            "tableName": "gonggaoxinxi"
          }], "menu": "公告信息模块"
        }],
        "hasBackLogin": "是",
        "hasBackRegister": "否",
        "hasFrontLogin": "否",
        "hasFrontRegister": "否",
        "roleName": "管理员",
        "tableName": "users"
      }, {
        "backMenu": [],
        "frontMenu": [{
          "child": [{
            "allButtons": ["新增", "查看", "修改", "删除"],
            "appFrontIcon": "cuIcon-cardboard",
            "buttons": ["查看"],
            "menu": "商家列表",
            "menuJump": "列表",
            "tableName": "shangjia"
          }], "menu": "商家模块"
        }, {
          "child": [{
            "allButtons": ["新增", "查看", "修改", "删除", "查看评论"],
            "appFrontIcon": "cuIcon-skin",
            "buttons": ["查看"],
            "menu": "商品信息列表",
            "menuJump": "列表",
            "tableName": "shangpinxinxi"
          }], "menu": "商品信息模块"
        }, {
          "child": [{
            "allButtons": ["新增", "查看", "修改", "删除"],
            "appFrontIcon": "cuIcon-time",
            "buttons": ["查看"],
            "menu": "公告信息列表",
            "menuJump": "列表",
            "tableName": "gonggaoxinxi"
          }], "menu": "公告信息模块"
        }],
        "hasBackLogin": "否",
        "hasBackRegister": "否",
        "hasFrontLogin": "是",
        "hasFrontRegister": "是",
        "roleName": "用户",
        "tableName": "yonghu"
      }, {
        "backMenu": [{
          "child": [{
            "allButtons": ["新增", "查看", "修改", "删除", "查看评论"],
            "appFrontIcon": "cuIcon-pay",
            "buttons": ["新增", "查看", "修改", "删除", "查看评论"],
            "menu": "商品信息",
            "menuJump": "列表",
            "tableName": "shangpinxinxi"
          }], "menu": "商品信息管理"
        }, {
          "child": [{
            "allButtons": ["新增", "查看", "修改", "删除", "导出", "日销量", "月销量", "年销量", "品销量", "类销量", "日销额", "月销额", "年销额", "品销额", "类销额"],
            "appFrontIcon": "cuIcon-taxi",
            "buttons": ["查看", "删除"],
            "menu": "已取消订单",
            "tableName": "orders/已取消"
          }, {
            "allButtons": ["新增", "查看", "修改", "删除", "导出", "日销量", "月销量", "年销量", "品销量", "类销量", "日销额", "月销额", "年销额", "品销额", "类销量", "物流"],
            "appFrontIcon": "cuIcon-taxi",
            "buttons": ["查看", "删除"],
            "menu": "已退款订单",
            "tableName": "orders/已退款"
          }, {
            "allButtons": ["新增", "查看", "修改", "删除", "导出", "日销量", "月销量", "年销量", "品销量", "类销量", "日销额", "月销额", "年销额", "品销额", "类销量", "确认收货", "物流"],
            "appFrontIcon": "cuIcon-cardboard",
            "buttons": ["查看", "删除", "物流"],
            "menu": "已发货订单",
            "tableName": "orders/已发货"
          }, {
            "allButtons": ["新增", "查看", "修改", "删除", "导出", "日销量", "月销量", "年销量", "品销量", "类销量", "日销额", "月销额", "年销额", "品销额", "类销额"],
            "appFrontIcon": "cuIcon-paint",
            "buttons": ["查看", "删除"],
            "menu": "未支付订单",
            "tableName": "orders/未支付"
          }, {
            "allButtons": ["新增", "查看", "修改", "删除", "导出", "日销量", "月销量", "年销量", "品销量", "类销量", "日销额", "月销额", "年销额", "品销额", "类销量", "发货", "物流", "核销"],
            "appFrontIcon": "cuIcon-vip",
            "buttons": ["查看", "删除", "发货"],
            "menu": "已支付订单",
            "tableName": "orders/已支付"
          }, {
            "allButtons": ["新增", "查看", "修改", "删除", "导出", "日销量", "月销量", "年销量", "品销量", "类销量", "日销额", "月销额", "年销额", "品销额", "类销量", "物流", "退货审核"],
            "appFrontIcon": "cuIcon-brand",
            "buttons": ["查看", "删除", "日销量", "月销量", "年销量", "品销量", "日销额", "月销额", "年销额", "品销额", "退货审核"],
            "menu": "已完成订单",
            "tableName": "orders/已完成"
          }], "menu": "订单管理"
        }],
        "frontMenu": [{
          "child": [{
            "allButtons": ["新增", "查看", "修改", "删除"],
            "appFrontIcon": "cuIcon-cardboard",
            "buttons": ["查看"],
            "menu": "商家列表",
            "menuJump": "列表",
            "tableName": "shangjia"
          }], "menu": "商家模块"
        }, {
          "child": [{
            "allButtons": ["新增", "查看", "修改", "删除", "查看评论"],
            "appFrontIcon": "cuIcon-skin",
            "buttons": ["查看"],
            "menu": "商品信息列表",
            "menuJump": "列表",
            "tableName": "shangpinxinxi"
          }], "menu": "商品信息模块"
        }, {
          "child": [{
            "allButtons": ["新增", "查看", "修改", "删除"],
            "appFrontIcon": "cuIcon-time",
            "buttons": ["查看"],
            "menu": "公告信息列表",
            "menuJump": "列表",
            "tableName": "gonggaoxinxi"
          }], "menu": "公告信息模块"
        }],
        "hasBackLogin": "是",
        "hasBackRegister": "是",
        "hasFrontLogin": "否",
        "hasFrontRegister": "否",
        "roleName": "商家",
        "tableName": "shangjia"
      }],
      baseUrl: '',
      carouselList: [],
      menuList: [],
      chatFormVisible: false,
      chatList: [],
      form: {
        ask: '',
        userid: localStorage.getItem('frontUserid')
      },
      headportrait: localStorage.getItem('frontHeadportrait') ? localStorage.getItem('frontHeadportrait') : '',
      Token: localStorage.getItem('frontToken'),
      username: localStorage.getItem('username'),
      notAdmin: localStorage.getItem('frontSessionTable') != '"users"',
      timer: '',
      iconArr: [
        'el-icon-star-off',
        'el-icon-goods',
        'el-icon-warning',
        'el-icon-question',
        'el-icon-info',
        'el-icon-help',
        'el-icon-picture-outline-round',
        'el-icon-camera-solid',
        'el-icon-video-camera-solid',
        'el-icon-video-camera',
        'el-icon-bell',
        'el-icon-s-cooperation',
        'el-icon-s-order',
        'el-icon-s-platform',
        'el-icon-s-operation',
        'el-icon-s-promotion',
        'el-icon-s-release',
        'el-icon-s-ticket',
        'el-icon-s-management',
        'el-icon-s-open',
        'el-icon-s-shop',
        'el-icon-s-marketing',
        'el-icon-s-flag',
        'el-icon-s-comment',
        'el-icon-s-finance',
        'el-icon-s-claim',
        'el-icon-s-opportunity',
        'el-icon-s-data',
        'el-icon-s-check'
      ],
      bottomContent: '',
    }
  },
  created() {
    this.baseUrl = this.$config.baseUrl;
    this.menuList = this.$config.indexNav;
    this.getCarousel();
    if (localStorage.getItem('frontToken') && localStorage.getItem('frontToken') != null) {
      this.getSession()
    }
  },
  mounted() {
    this.activeIndex = localStorage.getItem('keyPath') || '0';

    // 初始化轮播图
    setTimeout(() => {
      new Swiper("#mainSwiper", {
        navigation: {
          nextEl: ".swiper-button-next",
          prevEl: ".swiper-button-prev"
        },
        pagination: {
          el: ".swiper-pagination",
          clickable: true
        },
        autoplay: {
          delay: 3000,
          disableOnInteraction: false
        },
        loop: true,
        effect: "fade",
        speed: 800
      })
    }, 500)
  },
  computed: {
    activeMenu() {
      const route = this.$route
      const {
        meta,
        path
      } = route
      if (meta.activeMenu) {
        return meta.activeMenu
      }
      return path
    },
  },
  watch: {
    $route(newValue) {
      let that = this
      let url = window.location.href
      let arr = url.split('#')
      for (let x in this.menuList) {
        if (newValue.path == this.menuList[x].url) {
          this.activeIndex = x
        }
      }
      this.Token = localStorage.getItem('frontToken')
      if (arr[1] != '/index/home') {
        var element = document.getElementById('scrollView');
        var distance = element.offsetTop;
        window.scrollTo(0, distance)
      } else {
        window.scrollTo(0, 0)
      }
    },
    headportrait() {
      this.$forceUpdate()
    },
  },
  methods: {
    async getSession() {
      await this.$http.get(`${localStorage.getItem('UserTableName')}/session`, {emulateJSON: true}).then(async res => {
        if (res.data.code == 0) {
          localStorage.setItem('sessionForm', JSON.stringify(res.data.data))
          localStorage.setItem('frontUserid', res.data.data.id);
          if (res.data.data.vip) {
            localStorage.setItem('vip', res.data.data.vip);
          }
          if (res.data.data.touxiang) {
            this.headportrait = res.data.data.touxiang
            localStorage.setItem('frontHeadportrait', res.data.data.touxiang);
          } else if (res.data.data.headportrait) {
            this.headportrait = res.data.data.headportrait
            localStorage.setItem('frontHeadportrait', res.data.data.headportrait);
          }
        }
      });
    },
    handleSelect(keyPath) {
      if (keyPath) {
        localStorage.setItem('keyPath', keyPath)
      }
    },
    toLogin() {
      this.$router.push('/login');
    },
    logout() {
      localStorage.clear();
      Vue.http.headers.common['Token'] = "";
      this.$router.push('/index/home');
      this.activeIndex = '0'
      localStorage.setItem('keyPath', this.activeIndex)
      this.Token = ''
      this.$forceUpdate()
      this.$message({
        message: '登出成功',
        type: 'success',
        duration: 1000,
      });
    },
    getCarousel() {
      this.$http.get('config/list', {params: {page: 1, limit: 3}}).then(res => {
        if (res.data.code == 0) {
          this.carouselList = res.data.data.list;
        }
      });
    },
    // 轮播图跳转
    carouselClick(url) {
      if (url) {
        if (url.indexOf('https') != -1) {
          window.open(url)
        } else {
          this.$router.push(url)
        }
      }
    },
    getChatList() {
      this.$http.get('chat/list', {
        params: {
          userid: localStorage.getItem('frontUserid'),
          sort: 'addtime',
          order: 'asc',
          limit: 1000
        }
      }).then(res => {
        if (res.data.code == 0) {
          this.chatList = res.data.data.list;
          let div = document.getElementsByClassName('chat-messages')[0]
          setTimeout(() => {
            if (div)
              div.scrollTop = div.scrollHeight
          }, 0)
        }
      });
    },
    addChat() {
      this.$http.post('chat/add', this.form).then(res => {
        if (res.data.code == 0) {
          this.form.ask = '';
          this.getChatList();
        }
      });
    },
    chatClose() {
      clearInterval(this.timer);
      this.chatFormVisible = false;
    },
    goChat() {
      if (!localStorage.getItem('frontToken')) {
        this.toLogin();
        return;
      }
      this.chatFormVisible = true;
      this.timer = setInterval(this.getChatList, 2000);
    },
    goMenu(path) {
      this.$router.push(path);
    },
    getUserRole() {
      const role = localStorage.getItem('frontRole');
      return role ? role : '游客';
    },
    getMenuIcon(index) {
      const icons = ['🏪', '📱', '📰', '💬', '👥', '⚙️'];
      return icons[index] || '📦';
    },
    formatTime(time) {
      if (!time) return '';
      const date = new Date(time);
      return date.getHours().toString().padStart(2, '0') + ':' +
          date.getMinutes().toString().padStart(2, '0');
    },
    scrollToTop() {
      window.scrollTo({top: 0, behavior: 'smooth'});
    }
  }
}
</script>

<style scoped>
.ecommerce-main-container {
  min-height: 100vh;
  background: #f8f9fa;
}

/* 顶部导航栏样式 */
.main-header {
  background: white;
  box-shadow: 0 2px 20px rgba(0, 0, 0, 0.05);
  position: sticky;
  top: 0;
  z-index: 1000;
}

.header-top-bar {
  padding: 16px 12%;
  display: flex;
  align-items: center;
  justify-content: space-between;
  border-bottom: 1px solid #f0f2f5;
}

.logo-container {
  display: flex;
  align-items: center;
  gap: 16px;
  cursor: pointer;
  transition: transform 0.3s ease;
}

.logo-container:hover {
  transform: translateY(-2px);
}

.logo-icon {
  font-size: 40px;
}

.logo-text {
  display: flex;
  flex-direction: column;
}

.brand-name {
  font-size: 24px;
  font-weight: 700;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  margin: 0;
}

.brand-tagline {
  font-size: 12px;
  color: #666;
  margin: 4px 0 0;
}

.user-actions {
  display: flex;
  align-items: center;
  gap: 20px;
}

.action-btn {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 10px 16px;
  border: 1px solid #e8eaed;
  border-radius: 8px;
  background: white;
  color: #333;
  font-weight: 500;
  transition: all 0.3s ease;
  position: relative;
}

.action-btn:hover {
  border-color: #667eea;
  background: #f8f9ff;
  transform: translateY(-1px);
}

.action-icon {
  width: 18px;
  height: 18px;
}

.cart-indicator {
  position: absolute;
  top: -6px;
  right: -6px;
  width: 20px;
  height: 20px;
  background: linear-gradient(135deg, #ff6b6b 0%, #ff4757 100%);
  color: white;
  border-radius: 50%;
  font-size: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  animation: pulse 2s infinite;
}

@keyframes pulse {
  0%, 100% {
    transform: scale(1);
  }
  50% {
    transform: scale(1.1);
  }
}

.user-profile {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 8px 16px;
  background: #f8f9ff;
  border-radius: 12px;
  border: 1px solid rgba(102, 126, 234, 0.1);
}

.avatar-wrapper {
  position: relative;
  cursor: pointer;
}

.user-avatar {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  object-fit: cover;
  border: 2px solid white;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.avatar-status {
  position: absolute;
  bottom: 2px;
  right: 2px;
  width: 10px;
  height: 10px;
  background: #4cd964;
  border: 2px solid white;
  border-radius: 50%;
}

.user-info {
  display: flex;
  flex-direction: column;
  gap: 2px;
}

.username {
  font-weight: 600;
  color: #333;
  cursor: pointer;
  transition: color 0.3s ease;
}

.username:hover {
  color: #667eea;
}

.user-role {
  font-size: 12px;
  color: #666;
  background: #f0f2f5;
  padding: 2px 8px;
  border-radius: 12px;
  display: inline-block;
}

.logout-btn {
  padding: 6px;
  border: 1px solid #e8eaed;
  border-radius: 6px;
  background: white;
  color: #666;
  transition: all 0.3s ease;
}

.logout-btn:hover {
  border-color: #ff4757;
  background: #fff5f5;
  color: #ff4757;
}

.logout-btn svg {
  width: 18px;
  height: 18px;
}

.login-btn {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 10px 20px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border: none;
  border-radius: 8px;
  font-weight: 600;
  transition: all 0.3s ease;
}

.login-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3);
}

.login-btn svg {
  width: 18px;
  height: 18px;
}

/* 主导航样式 */
.main-navigation {
  padding: 0 12%;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

.nav-container {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.nav-menu {
  display: flex;
  list-style: none;
  padding: 0;
  margin: 0;
}

.nav-item {
  padding: 0 24px;
  height: 56px;
  display: flex;
  align-items: center;
  gap: 8px;
  cursor: pointer;
  position: relative;
  transition: all 0.3s ease;
  color: rgba(255, 255, 255, 0.9);
}

.nav-item:hover {
  background: rgba(255, 255, 255, 0.1);
  color: white;
}

.nav-item.active {
  color: white;
  background: rgba(255, 255, 255, 0.15);
}

.nav-item.active .nav-indicator {
  width: 100%;
}

.nav-icon {
  font-size: 18px;
}

.nav-text {
  font-weight: 500;
  font-size: 15px;
}

.nav-indicator {
  position: absolute;
  bottom: 0;
  left: 0;
  width: 0;
  height: 3px;
  background: white;
  transition: width 0.3s ease;
}

.nav-search {
  flex: 0 0 300px;
}

.search-container {
  display: flex;
  align-items: center;
  background: rgba(255, 255, 255, 0.15);
  border-radius: 8px;
  padding: 4px;
  backdrop-filter: blur(10px);
  border: 1px solid rgba(255, 255, 255, 0.2);
}

.search-icon {
  width: 20px;
  height: 20px;
  color: white;
  margin: 0 12px;
}

.search-input {
  flex: 1;
  border: none;
  background: transparent;
  color: white;
  font-size: 14px;
  padding: 8px 0;
  outline: none;
}

.search-input::placeholder {
  color: rgba(255, 255, 255, 0.7);
}

.search-btn {
  padding: 8px 20px;
  background: white;
  color: #667eea;
  border: none;
  border-radius: 6px;
  font-weight: 600;
  transition: all 0.3s ease;
}

.search-btn:hover {
  background: #f8f9ff;
  transform: translateY(-1px);
}

/* 轮播图样式 */
.hero-banner {
  position: relative;
  margin-bottom: 60px;
}

.swiper-container {
  width: 100%;
  height: 500px;
  overflow: hidden;
  border-radius: 0 0 20px 20px;
}

.banner-item {
  position: relative;
  height: 100%;
  cursor: pointer;
}

.banner-overlay {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: linear-gradient(to right, rgba(0, 0, 0, 0.3), transparent);
  z-index: 1;
}

.banner-image {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.banner-content {
  position: absolute;
  top: 50%;
  left: 12%;
  transform: translateY(-50%);
  z-index: 2;
  color: white;
  max-width: 500px;
}

.banner-title {
  font-size: 48px;
  font-weight: 700;
  margin-bottom: 16px;
  text-shadow: 2px 2px 8px rgba(0, 0, 0, 0.3);
}

.banner-desc {
  font-size: 18px;
  margin-bottom: 32px;
  opacity: 0.9;
}

.banner-btn {
  padding: 14px 32px;
  background: white;
  color: #667eea;
  border: none;
  border-radius: 8px;
  font-weight: 600;
  font-size: 16px;
  transition: all 0.3s ease;
}

.banner-btn:hover {
  background: #f8f9ff;
  transform: translateY(-2px);
  box-shadow: 0 8px 25px rgba(255, 255, 255, 0.2);
}

.swiper-pagination {
  position: absolute;
  text-align: right;
  right: 12% !important;
  bottom: 30px !important;
  left: auto !important;
  width: auto !important;
}

.swiper-pagination-bullet {
  width: 10px;
  height: 10px;
  background: rgba(255, 255, 255, 0.5);
  opacity: 1;
}

.swiper-pagination-bullet-active {
  background: white;
  width: 30px;
  border-radius: 5px;
}

.swiper-button-next,
.swiper-button-prev {
  width: 50px;
  height: 50px;
  background: rgba(255, 255, 255, 0.2);
  backdrop-filter: blur(10px);
  border-radius: 50%;
  transition: all 0.3s ease;
}

.swiper-button-next:hover,
.swiper-button-prev:hover {
  background: rgba(255, 255, 255, 0.3);
  transform: scale(1.1);
}

.swiper-button-next::after,
.swiper-button-prev::after {
  display: none;
}

.swiper-button-next svg,
.swiper-button-prev svg {
  width: 24px;
  height: 24px;
  color: white;
}

.banner-features {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 20px;
  padding: 0 12%;
  margin-top: -30px;
  position: relative;
  z-index: 10;
}

.feature-item {
  background: white;
  padding: 24px;
  border-radius: 16px;
  box-shadow: 0 10px 40px rgba(0, 0, 0, 0.08);
  display: flex;
  align-items: center;
  gap: 16px;
  transition: all 0.3s ease;
}

.feature-item:hover {
  transform: translateY(-10px);
  box-shadow: 0 20px 50px rgba(0, 0, 0, 0.12);
}

.feature-icon {
  font-size: 40px;
  flex-shrink: 0;
}

.feature-content h3 {
  font-size: 18px;
  font-weight: 600;
  color: #333;
  margin: 0 0 4px;
}

.feature-content p {
  font-size: 14px;
  color: #666;
  margin: 0;
}

/* 主内容区样式 */
.main-content {
  min-height: 600px;
  padding: 40px 0;
}

.content-wrapper {
  padding: 0 12%;
}

/* 底部样式 */
.main-footer {
  background: #1a1a1a;
  color: white;
  padding: 60px 12% 30px;
  margin-top: 80px;
}

.footer-content {
  max-width: 1200px;
  margin: 0 auto;
}

.footer-section {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 40px;
  padding-bottom: 40px;
  border-bottom: 1px solid rgba(255, 255, 255, 0.1);
}

.footer-logo {
  display: flex;
  align-items: center;
  gap: 16px;
}

.footer-logo-icon {
  font-size: 40px;
}

.footer-logo-text h3 {
  font-size: 24px;
  font-weight: 600;
  margin: 0 0 4px;
}

.footer-logo-text p {
  font-size: 14px;
  color: rgba(255, 255, 255, 0.7);
  margin: 0;
}

.social-links {
  display: flex;
  gap: 16px;
}

.social-icon {
  width: 40px;
  height: 40px;
  background: rgba(255, 255, 255, 0.1);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 20px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.social-icon:hover {
  background: #667eea;
  transform: translateY(-3px);
}

.footer-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 40px;
  margin-bottom: 40px;
}

.footer-column h4 {
  font-size: 16px;
  font-weight: 600;
  margin: 0 0 20px;
  color: white;
}

.column-links {
  list-style: none;
  padding: 0;
  margin: 0;
}

.column-links li {
  font-size: 14px;
  color: rgba(255, 255, 255, 0.7);
  margin-bottom: 12px;
  cursor: pointer;
  transition: color 0.3s ease;
}

.column-links li:hover {
  color: white;
}

.footer-bottom {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding-top: 30px;
  border-top: 1px solid rgba(255, 255, 255, 0.1);
}

.copyright {
  font-size: 14px;
  color: rgba(255, 255, 255, 0.5);
}

.footer-links {
  display: flex;
  gap: 24px;
}

.footer-links span {
  font-size: 14px;
  color: rgba(255, 255, 255, 0.7);
  cursor: pointer;
  transition: color 0.3s ease;
}

.footer-links span:hover {
  color: white;
}

/* 聊天对话框样式 */
.chat-dialog :deep(.el-dialog) {
  border-radius: 16px;
  overflow: hidden;
}

.chat-dialog :deep(.el-dialog__header) {
  padding: 20px 24px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
}

.chat-dialog :deep(.el-dialog__title) {
  color: white;
  font-weight: 600;
}

.chat-header {
  display: flex;
  align-items: center;
  gap: 16px;
  padding: 20px 24px;
  background: #f8f9ff;
  border-bottom: 1px solid #e8eaed;
}

.chat-avatar img {
  width: 50px;
  height: 50px;
  border-radius: 50%;
  object-fit: cover;
}

.chat-info h4 {
  margin: 0 0 4px;
  font-weight: 600;
  color: #333;
}

.chat-info p {
  margin: 0;
  font-size: 14px;
  color: #666;
}

.chat-status {
  width: 10px;
  height: 10px;
  border-radius: 50%;
  background: #4cd964;
  margin-left: auto;
}

.chat-status.online {
  background: #4cd964;
}

.chat-messages {
  padding: 20px 24px;
  max-height: 400px;
  overflow-y: auto;
}

.message-date {
  text-align: center;
  color: #999;
  font-size: 12px;
  margin: 20px 0;
}

.message-wrapper {
  display: flex;
  margin-bottom: 20px;
}

.user-message {
  justify-content: flex-end;
}

.user-message .message-content {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border-radius: 18px 18px 0 18px;
}

.service-message {
  justify-content: flex-start;
}

.service-message .message-content {
  background: #f0f2f5;
  color: #333;
  border-radius: 18px 18px 18px 0;
}

.message-avatar img {
  width: 32px;
  height: 32px;
  border-radius: 50%;
  margin-right: 12px;
  object-fit: cover;
}

.message-content {
  max-width: 70%;
  padding: 12px 16px;
  position: relative;
}

.message-text {
  font-size: 14px;
  line-height: 1.5;
  margin-bottom: 4px;
}

.message-time {
  font-size: 11px;
  color: rgba(255, 255, 255, 0.7);
  text-align: right;
}

.service-message .message-time {
  color: #999;
}

.chat-input {
  padding: 20px 24px;
  border-top: 1px solid #e8eaed;
}

.chat-input :deep(.el-input-group__append) {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  border: none;
  padding: 0 20px;
}

.chat-input :deep(.el-input-group__append .el-button) {
  color: white;
}

.chat-input :deep(.el-input-group__append svg) {
  width: 20px;
  height: 20px;
}

/* 浮动按钮样式 */
.floating-buttons {
  position: fixed;
  bottom: 30px;
  right: 30px;
  display: flex;
  flex-direction: column;
  gap: 12px;
  z-index: 100;
}

.floating-btn {
  width: 50px;
  height: 50px;
  border-radius: 50%;
  padding: 0;
  display: flex;
  align-items: center;
  justify-content: center;
  box-shadow: 0 6px 20px rgba(0, 0, 0, 0.15);
  transition: all 0.3s ease;
  animation: float 3s ease-in-out infinite;
}

.floating-btn:hover {
  transform: translateY(-5px);
  box-shadow: 0 12px 30px rgba(0, 0, 0, 0.2);
}

.top-btn {
  background: white;
  color: #333;
  border: none;
}

.cart-btn {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border: none;
  animation-delay: 0.5s;
}

.service-btn {
  background: linear-gradient(135deg, #ff6b6b 0%, #ff4757 100%);
  color: white;
  border: none;
  animation-delay: 1s;
}

.floating-btn svg {
  width: 20px;
  height: 20px;
}

@keyframes float {
  0%, 100% {
    transform: translateY(0);
  }
  50% {
    transform: translateY(-10px);
  }
}

/* 响应式设计 */
@media (max-width: 1200px) {
  .header-top-bar,
  .main-navigation,
  .content-wrapper,
  .main-footer,
  .banner-features {
    padding-left: 5%;
    padding-right: 5%;
  }
}

@media (max-width: 992px) {
  .banner-features {
    grid-template-columns: repeat(2, 1fr);
  }

  .footer-grid {
    grid-template-columns: repeat(2, 1fr);
  }

  .nav-search {
    display: none;
  }
}

@media (max-width: 768px) {
  .header-top-bar {
    flex-direction: column;
    gap: 20px;
    padding: 20px;
  }

  .user-actions {
    width: 100%;
    justify-content: center;
  }

  .nav-menu {
    overflow-x: auto;
    width: 100%;
  }

  .nav-item {
    padding: 0 16px;
    flex-shrink: 0;
  }

  .banner-features {
    grid-template-columns: 1fr;
  }

  .banner-title {
    font-size: 32px;
  }

  .swiper-container {
    height: 400px;
  }
}
</style>
