<template>
  <div class="ecommerce-login-page">
    <!-- 动态背景粒子容器 -->
    <div class="particle-container" id="particle-container"></div>

    <!-- 登录主容器 -->
    <div class="login-container">
      <!-- 登录表单卡片（3D悬浮效果） -->
      <div class="login-card">
        <!-- 标题区域（光影渐变文字） -->
        <div class="login-title">
          <h2 class="title-text">个性化电子产品智能导购商城</h2>
          <p class="subtitle-text">智慧运营 · 数智未来</p>
          <!-- 装饰分割线 -->
          <div class="title-divider"></div>
        </div>

        <!-- 用户名输入框（带动画标签） -->
        <div class="form-item" v-if="loginType === 1">
          <div class="input-wrapper">
            <label class="form-label">用户名</label>
            <input
                class="form-input"
                placeholder="请输入用户名"
                name="username"
                type="text"
                v-model="rulesForm.username"
            >
            <span class="input-icon">👤</span>
          </div>
        </div>

        <!-- 密码输入框（带动画标签） -->
        <div class="form-item" v-if="loginType === 1">
          <div class="input-wrapper">
            <label class="form-label">密码</label>
            <input
                class="form-input"
                placeholder="请输入密码"
                name="password"
                type="password"
                v-model="rulesForm.password"
            >
            <span class="input-icon">🔒</span>
          </div>
        </div>

        <!-- 角色选择区域（自定义单选框） -->
        <div class="role-selector" v-if="roles.length > 1" prop="loginInRole">
          <div class="role-title">选择登录角色</div>
          <div class="role-list">
            <el-radio
                v-for="item in roles"
                :key="item.roleName"
                v-if="loginType===1||(loginType===2&&item.roleName!='管理员')"
                v-model="rulesForm.role"
                :label="item.roleName"
                class="role-radio"
            >
              {{ item.roleName }}
            </el-radio>
          </div>
        </div>

        <!-- 按钮区域（渐变+脉冲动画） -->
        <div class="btn-group">
          <el-button
              v-if="loginType === 1"
              class="login-btn"
              type="primary"
              @click="login()"
          >
            <span class="btn-text">登录</span>
            <span class="btn-icon">→</span>
          </el-button>
          <el-button
              class="register-btn"
              type="text"
              @click="register('shangjia')"
          >
            <span class="register-text">还没有账号？立即注册商家</span>
          </el-button>
        </div>

        <!-- 卡片底部装饰 -->
        <div class="card-footer">
          <p class="footer-text">© 2025 个性化电子产品智能导购商城 版权所有</p>
        </div>
      </div>

      <!-- 右侧视觉装饰区（动态渐变+3D效果） -->
      <div class="login-decor-panel">
        <div class="decor-bg-shape"></div>
        <div class="decor-content">
          <div class="decor-icon">📊</div>
          <h3 class="decor-title">一站式电商管理平台</h3>
          <ul class="decor-features">
            <li class="feature-item">✓ 订单智能管理</li>
            <li class="feature-item">✓ 数据实时分析</li>
            <li class="feature-item">✓ 客户精准营销</li>
            <li class="feature-item">✓ 库存自动预警</li>
          </ul>
          <div class="decor-glow"></div>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
import menu from "@/utils/menu";

export default {
  data() {
    return {
      verifyCheck2: false,
      flag: false,
      baseUrl: this.$base.url,
      loginType: 1,
      rulesForm: {
        username: "",
        password: "",
        role: "",
      },
      menus: [],
      roles: [],
      tableName: "",
      particleTimer: null // 粒子动画定时器
    };
  },
  mounted() {
    // 获取菜单列表并筛选可登录角色
    const menusList = menu.list();
    this.menus = menusList;
    this.roles = this.menus.filter(menuItem => menuItem.hasBackLogin === '是');

    // 初始化粒子背景动画
    this.initParticleAnimation();

    // 监听鼠标移动实现3D卡片效果
    this.initCard3DEffect();
  },
  beforeDestroy() {
    // 清除粒子动画定时器
    if (this.particleTimer) {
      clearInterval(this.particleTimer);
    }
  },
  methods: {
    // 初始化粒子背景动画
    initParticleAnimation() {
      const container = document.getElementById('particle-container');
      if (!container) return;

      // 创建粒子的方法
      const createParticle = () => {
        const particle = document.createElement('div');
        // 随机样式
        const size = Math.random() * 10 + 2 + 'px';
        const color = `rgba(${Math.floor(Math.random() * 80 + 150)}, ${Math.floor(Math.random() * 80 + 150)}, ${Math.floor(Math.random() * 80 + 200)}, ${Math.random() * 0.6 + 0.2})`;

        particle.classList.add('particle');
        particle.style.width = size;
        particle.style.height = size;
        particle.style.backgroundColor = color;
        particle.style.left = Math.random() * 100 + '%';
        particle.style.top = '-10px';
        particle.style.borderRadius = Math.random() > 0.5 ? '50%' : '20%';
        particle.style.animation = `fall ${Math.random() * 10 + 10}s linear infinite`;
        particle.style.animationDelay = Math.random() * 5 + 's';

        container.appendChild(particle);

        // 移除超出视口的粒子
        setTimeout(() => {
          particle.remove();
        }, 20000);
      };

      // 定时创建粒子
      this.particleTimer = setInterval(createParticle, 300);
    },

    // 初始化卡片3D悬浮效果
    initCard3DEffect() {
      const card = document.querySelector('.login-card');
      if (!card) return;

      card.addEventListener('mousemove', (e) => {
        const rect = card.getBoundingClientRect();
        const x = (e.clientX - rect.left) / rect.width - 0.5;
        const y = (e.clientY - rect.top) / rect.height - 0.5;

        // 3D变换
        card.style.transform = `perspective(1000px) rotateY(${x * 8}deg) rotateX(${-y * 8}deg) translateZ(5px)`;
        // 阴影跟随
        card.style.boxShadow = `${x * 10}px ${y * 10}px 30px rgba(0, 0, 0, 0.15)`;
      });

      card.addEventListener('mouseleave', () => {
        // 重置变换
        card.style.transform = 'perspective(1000px) rotateY(0deg) rotateX(0deg) translateZ(0px)';
        card.style.boxShadow = '0 20px 40px rgba(0, 0, 0, 0.08)';
      });
    },

    // 跳转到商家注册页面
    register(tableName) {
      this.$storage.set("loginTable", tableName);
      this.$router.push({ path: '/register', query: { pageFlag: 'register' } });
    },

    // 执行登录逻辑
    login() {
      // 验证用户名
      if (!this.rulesForm.username) {
        this.$message.error("请输入用户名");
        return;
      }
      // 验证密码
      if (!this.rulesForm.password) {
        this.$message.error("请输入密码");
        return;
      }
      // 多角色时验证角色选择
      if (this.roles.length > 1 && !this.rulesForm.role) {
        this.$message.error("请选择登录角色");
        return;
      }

      // 确定登录数据表名称
      if (this.roles.length > 1) {
        const targetMenu = this.menus.find(menuItem => menuItem.roleName === this.rulesForm.role);
        this.tableName = targetMenu ? targetMenu.tableName : '';
      } else {
        this.tableName = this.roles[0]?.tableName || '';
        this.rulesForm.role = this.roles[0]?.roleName || '';
      }

      // 发起登录请求
      this.loginPost();
    },

    // 登录请求接口调用
    loginPost() {
      this.$http({
        url: `${this.tableName}/login?username=${this.rulesForm.username}&password=${this.rulesForm.password}`,
        method: "post"
      }).then(({ data }) => {
        if (data && data.code === 0) {
          // 登录成功存储用户信息
          this.$storage.set("Token", data.token);
          this.$storage.set("role", this.rulesForm.role);
          this.$storage.set("sessionTable", this.tableName);
          this.$storage.set("adminName", this.rulesForm.username);
          this.$router.replace({ path: "/" });
        } else {
          this.$message.error(data.msg || "登录失败，请重试");
        }
      });
    }
  }
};
</script>

<style lang="scss" scoped>
// 全局动画定义
@keyframes fall {
  0% {
    transform: translateY(0) rotate(0deg);
    opacity: 0.8;
  }
  100% {
    transform: translateY(100vh) rotate(360deg);
    opacity: 0;
  }
}

@keyframes pulse {
  0% {
    box-shadow: 0 0 0 0 rgba(98, 84, 243, 0.7);
  }
  70% {
    box-shadow: 0 0 0 15px rgba(98, 84, 243, 0);
  }
  100% {
    box-shadow: 0 0 0 0 rgba(98, 84, 243, 0);
  }
}

@keyframes glow {
  0% {
    background-position: 0% 50%;
  }
  50% {
    background-position: 100% 50%;
  }
  100% {
    background-position: 0% 50%;
  }
}

@keyframes float {
  0% {
    transform: translateY(0px);
  }
  50% {
    transform: translateY(-10px);
  }
  100% {
    transform: translateY(0px);
  }
}

// 全局登录页样式
.ecommerce-login-page {
  min-height: 100vh;
  width: 100%;
  // 全新轻奢电商风背景
  background: linear-gradient(135deg, #0f172a 0%, #1e293b 50%, #334155 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 20px 0;
  position: relative;
  overflow: hidden;
}

// 粒子背景容器
.particle-container {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  pointer-events: none;
  z-index: 1;
}

// 粒子样式
.particle {
  position: absolute;
  border-radius: 50%;
  pointer-events: none;
  z-index: 1;
}

// 登录容器
.login-container {
  width: 90%;
  max-width: 1200px;
  height: 700px;
  background: rgba(255, 255, 255, 0.02);
  backdrop-filter: blur(20px);
  border-radius: 30px;
  box-shadow: 0 0 80px rgba(0, 0, 0, 0.2);
  display: flex;
  overflow: hidden;
  position: relative;
  z-index: 2;
  border: 1px solid rgba(255, 255, 255, 0.1);
  transition: all 0.5s cubic-bezier(0.175, 0.885, 0.32, 1.275);
}

// 登录卡片
.login-card {
  flex: 1;
  padding: 80px 60px;
  display: flex;
  flex-direction: column;
  justify-content: center;
  position: relative;
  z-index: 3;
  background: rgba(255, 255, 255, 0.05);
  backdrop-filter: blur(10px);
  transition: all 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275);
  transform-style: preserve-3d;
  perspective: 1000px;
}

// 登录标题
.login-title {
  text-align: center;
  margin-bottom: 60px;
  position: relative;

  .title-text {
    font-size: 36px;
    font-weight: 800;
    margin-bottom: 15px;
    // 渐变文字效果
    background: linear-gradient(90deg, #7c3aed, #4f46e5, #3b82f6, #22d3ee);
    background-size: 400% 400%;
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    animation: glow 8s ease infinite;
    letter-spacing: 1px;
  }

  .subtitle-text {
    font-size: 16px;
    color: rgba(255, 255, 255, 0.7);
    margin: 0;
    letter-spacing: 0.5px;
  }

  .title-divider {
    width: 80px;
    height: 3px;
    background: linear-gradient(90deg, #7c3aed, #3b82f6);
    margin: 20px auto 0;
    border-radius: 3px;
  }
}

// 表单项目
.form-item {
  margin-bottom: 35px;
  width: 100%;
}

// 输入框包装器
.input-wrapper {
  position: relative;
  width: 100%;

  .form-label {
    display: block;
    font-size: 14px;
    color: rgba(255, 255, 255, 0.8);
    margin-bottom: 10px;
    font-weight: 500;
    transition: all 0.3s ease;
  }

  .form-input {
    width: 100%;
    height: 58px;
    padding: 0 20px 0 50px;
    border: 1px solid rgba(255, 255, 255, 0.1);
    border-radius: 12px;
    font-size: 15px;
    color: rgba(255, 255, 255, 0.9);
    background: rgba(255, 255, 255, 0.05);
    backdrop-filter: blur(5px);
    transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
    outline: none;

    &::placeholder {
      color: rgba(255, 255, 255, 0.4);
    }

    &:focus {
      border-color: #7c3aed;
      background: rgba(255, 255, 255, 0.08);
      box-shadow: 0 0 0 4px rgba(124, 58, 237, 0.2);
      transform: translateY(-2px);
    }

    &:focus + .form-label {
      color: #7c3aed;
    }
  }

  .input-icon {
    position: absolute;
    left: 20px;
    top: 50%;
    transform: translateY(-50%);
    font-size: 18px;
    color: rgba(255, 255, 255, 0.6);
    transition: all 0.3s ease;
  }

  &:focus-within .input-icon {
    color: #7c3aed;
    transform: translateY(-50%) scale(1.1);
  }
}

// 角色选择器
.role-selector {
  margin: 10px 0 45px;
  width: 100%;

  .role-title {
    font-size: 14px;
    color: rgba(255, 255, 255, 0.8);
    margin-bottom: 15px;
    text-align: center;
  }

  .role-list {
    display: flex;
    gap: 25px;
    justify-content: center;
  }
}

// 角色单选框
.role-radio {
  font-size: 15px;
  color: rgba(255, 255, 255, 0.8);

  ::v-deep .el-radio__inner {
    width: 20px;
    height: 20px;
    border-radius: 50%;
    border-color: rgba(255, 255, 255, 0.3);
    background: rgba(255, 255, 255, 0.05);
    transition: all 0.3s ease;
  }

  ::v-deep .el-radio__input.is-checked .el-radio__inner {
    background-color: #7c3aed;
    border-color: #7c3aed;
    box-shadow: 0 0 10px rgba(124, 58, 237, 0.5);
  }

  ::v-deep .el-radio__label {
    margin-left: 10px;
    color: rgba(255, 255, 255, 0.8);
    transition: all 0.3s ease;
  }

  ::v-deep .el-radio__input.is-checked + .el-radio__label {
    color: #7c3aed;
    font-weight: 500;
  }
}

// 按钮组
.btn-group {
  display: flex;
  flex-direction: column;
  gap: 20px;
  width: 100%;
  margin-top: 20px;
}

// 登录按钮
.login-btn {
  height: 60px;
  font-size: 17px;
  font-weight: 600;
  // 渐变背景
  background: linear-gradient(135deg, #7c3aed 0%, #4f46e5 100%);
  border: none;
  border-radius: 12px;
  transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
  position: relative;
  overflow: hidden;
  animation: pulse 3s infinite;

  .btn-text {
    position: relative;
    z-index: 2;
  }

  .btn-icon {
    margin-left: 8px;
    font-size: 14px;
  }

  &::before {
    content: '';
    position: absolute;
    top: 0;
    left: -100%;
    width: 100%;
    height: 100%;
    background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
    transition: all 0.6s ease;
  }

  &:hover {
    transform: translateY(-5px);
    box-shadow: 0 15px 30px rgba(124, 58, 237, 0.3);

    &::before {
      left: 100%;
    }
  }

  &:active {
    transform: translateY(-2px);
  }
}

// 注册按钮
.register-btn {
  height: 55px;
  font-size: 15px;
  color: rgba(255, 255, 255, 0.8);
  border: 1px solid rgba(255, 255, 255, 0.15);
  border-radius: 12px;
  background: rgba(255, 255, 255, 0.03);
  backdrop-filter: blur(5px);
  transition: all 0.3s ease;

  .register-text {
    transition: all 0.3s ease;
  }

  &:hover {
    color: #7c3aed;
    border-color: rgba(124, 58, 237, 0.5);
    background: rgba(255, 255, 255, 0.05);
    transform: translateY(-3px);

    .register-text {
      letter-spacing: 0.5px;
    }
  }
}

// 卡片底部
.card-footer {
  margin-top: 40px;
  text-align: center;

  .footer-text {
    font-size: 12px;
    color: rgba(255, 255, 255, 0.4);
    margin: 0;
  }
}

// 右侧装饰面板
.login-decor-panel {
  flex: 1.2;
  position: relative;
  display: flex;
  align-items: center;
  justify-content: center;
  background: linear-gradient(135deg, rgba(124, 58, 237, 0.1) 0%, rgba(79, 70, 229, 0.1) 100%);
  overflow: hidden;

  .decor-bg-shape {
    position: absolute;
    width: 600px;
    height: 600px;
    border-radius: 50%;
    background: radial-gradient(circle, rgba(124, 58, 237, 0.2) 0%, rgba(79, 70, 229, 0) 70%);
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%);
    animation: float 8s ease-in-out infinite;
    z-index: 3;
  }

  .decor-content {
    position: relative;
    z-index: 4;
    text-align: center;
    padding: 0 50px;
    animation: float 6s ease-in-out infinite 1s;

    .decor-icon {
      font-size: 80px;
      margin-bottom: 30px;
      background: linear-gradient(90deg, #7c3aed, #3b82f6);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
    }

    .decor-title {
      font-size: 32px;
      font-weight: 700;
      color: rgba(255, 255, 255, 0.95);
      margin-bottom: 30px;
      letter-spacing: 0.5px;
    }

    .decor-features {
      list-style: none;
      padding: 0;
      margin: 0 auto;
      max-width: 300px;

      .feature-item {
        font-size: 18px;
        color: rgba(255, 255, 255, 0.7);
        margin-bottom: 15px;
        text-align: left;
        transition: all 0.3s ease;

        &:hover {
          transform: translateX(10px);
          color: rgba(255, 255, 255, 0.9);
        }
      }
    }

    .decor-glow {
      position: absolute;
      width: 300px;
      height: 300px;
      border-radius: 50%;
      background: rgba(124, 58, 237, 0.1);
      filter: blur(50px);
      top: 50%;
      left: 50%;
      transform: translate(-50%, -50%);
      z-index: -1;
    }
  }
}

// 响应式适配
@media (max-width: 992px) {
  .login-container {
    flex-direction: column;
    height: auto;
  }

  .login-decor-panel {
    height: 400px;
  }

  .login-card {
    padding: 60px 40px;
  }
}

@media (max-width: 576px) {
  .login-card {
    padding: 40px 25px;
  }

  .login-title .title-text {
    font-size: 28px;
  }

  .decor-content {
    padding: 0 20px;

    .decor-title {
      font-size: 24px;
    }

    .feature-item {
      font-size: 16px;
    }
  }
}
</style>
