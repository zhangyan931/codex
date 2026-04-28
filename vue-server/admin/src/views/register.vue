<template>
  <div class="ecommerce-register-page">
    <!-- 动态粒子背景 -->
    <div class="particle-container" id="particle-container"></div>

    <!-- 注册主容器 -->
    <div class="register-container">
      <!-- 注册表单卡片 -->
      <div class="register-card">
        <!-- 标题区域 -->
        <div class="register-title">
          <h2 class="title-text">个性化电子产品智能导购商城</h2>
          <p class="subtitle-text">
            {{ tableName === 'yonghu' ? '用户注册' : '商家注册' }}
          </p>
          <div class="title-divider"></div>
        </div>

        <!-- 表单区域 -->
        <el-form
            v-if="pageFlag === 'register'"
            ref="rgsForm"
            class="register-form"
            :model="ruleForm"
            :rules="rules"
        >
          <!-- 普通用户表单 -->
          <template v-if="tableName === 'yonghu'">
            <el-form-item class="form-item" prop="zhanghao">
              <label class="form-label required">账号</label>
              <el-input
                  v-model="ruleForm.zhanghao"
                  autocomplete="off"
                  placeholder="请输入账号"
                  type="text"
                  class="form-input"
              />
            </el-form-item>

            <el-form-item class="form-item" prop="mima">
              <label class="form-label required">密码</label>
              <el-input
                  v-model="ruleForm.mima"
                  autocomplete="off"
                  placeholder="请输入密码"
                  type="password"
                  class="form-input"
              />
            </el-form-item>

            <el-form-item class="form-item">
              <label class="form-label required">确认密码</label>
              <el-input
                  v-model="ruleForm.mima2"
                  autocomplete="off"
                  placeholder="请再次输入密码"
                  type="password"
                  class="form-input"
              />
            </el-form-item>

            <el-form-item class="form-item" prop="xingming">
              <label class="form-label required">姓名</label>
              <el-input
                  v-model="ruleForm.xingming"
                  autocomplete="off"
                  placeholder="请输入姓名"
                  type="text"
                  class="form-input"
              />
            </el-form-item>

            <el-form-item class="form-item">
              <label class="form-label">性别</label>
              <el-select
                  v-model="ruleForm.xingbie"
                  placeholder="请选择性别"
                  class="form-select"
              >
                <el-option
                    v-for="(item, index) in yonghuxingbieOptions"
                    :key="index"
                    :label="item"
                    :value="item"
                />
              </el-select>
            </el-form-item>

            <el-form-item class="form-item">
              <label class="form-label">手机</label>
              <el-input
                  v-model="ruleForm.shouji"
                  autocomplete="off"
                  placeholder="请输入手机号码"
                  type="text"
                  class="form-input"
              />
            </el-form-item>

            <el-form-item class="form-item">
              <label class="form-label">头像</label>
              <file-upload
                  tip="点击上传头像"
                  action="file/upload"
                  :limit="3"
                  :multiple="true"
                  :fileUrls="ruleForm.touxiang ? ruleForm.touxiang : ''"
                  @change="yonghutouxiangUploadChange"
                  class="file-uploader"
              />
            </el-form-item>
          </template>

          <!-- 商家表单 -->
          <template v-if="tableName === 'shangjia'">
            <el-form-item class="form-item" prop="shangjiazhanghao">
              <label class="form-label required">商家账号</label>
              <el-input
                  v-model="ruleForm.shangjiazhanghao"
                  autocomplete="off"
                  placeholder="请输入商家账号"
                  type="text"
                  class="form-input"
              />
            </el-form-item>

            <el-form-item class="form-item" prop="mima">
              <label class="form-label required">密码</label>
              <el-input
                  v-model="ruleForm.mima"
                  autocomplete="off"
                  placeholder="请输入密码"
                  type="password"
                  class="form-input"
              />
            </el-form-item>

            <el-form-item class="form-item">
              <label class="form-label required">确认密码</label>
              <el-input
                  v-model="ruleForm.mima2"
                  autocomplete="off"
                  placeholder="请再次输入密码"
                  type="password"
                  class="form-input"
              />
            </el-form-item>

            <el-form-item class="form-item" prop="dianpuming">
              <label class="form-label required">店铺名</label>
              <el-input
                  v-model="ruleForm.dianpuming"
                  autocomplete="off"
                  placeholder="请输入店铺名称"
                  type="text"
                  class="form-input"
              />
            </el-form-item>

            <el-form-item class="form-item">
              <label class="form-label">店铺地址</label>
              <el-input
                  v-model="ruleForm.dianpudizhi"
                  autocomplete="off"
                  placeholder="请输入店铺地址"
                  type="text"
                  class="form-input"
              />
            </el-form-item>

            <el-form-item class="form-item">
              <label class="form-label">负责人</label>
              <el-input
                  v-model="ruleForm.fuzeren"
                  autocomplete="off"
                  placeholder="请输入负责人姓名"
                  type="text"
                  class="form-input"
              />
            </el-form-item>

            <el-form-item class="form-item">
              <label class="form-label">联系电话</label>
              <el-input
                  v-model="ruleForm.lianxidianhua"
                  autocomplete="off"
                  placeholder="请输入联系电话"
                  type="text"
                  class="form-input"
              />
            </el-form-item>

            <el-form-item class="form-item">
              <label class="form-label">邮箱</label>
              <el-input
                  v-model="ruleForm.youxiang"
                  autocomplete="off"
                  placeholder="请输入邮箱地址"
                  type="text"
                  class="form-input"
              />
            </el-form-item>

            <el-form-item class="form-item">
              <label class="form-label">封面</label>
              <file-upload
                  tip="点击上传封面"
                  action="file/upload"
                  :limit="3"
                  :multiple="true"
                  :fileUrls="ruleForm.touxiang ? ruleForm.touxiang : ''"
                  @change="shangjiatouxiangUploadChange"
                  class="file-uploader"
              />
            </el-form-item>

            <el-form-item class="form-item">
              <label class="form-label">营业执照</label>
              <file-upload
                  tip="点击上传营业执照"
                  action="file/upload"
                  :limit="3"
                  :multiple="true"
                  :fileUrls="ruleForm.yingyezhizhao ? ruleForm.yingyezhizhao : ''"
                  @change="shangjiayingyezhizhaoUploadChange"
                  class="file-uploader"
              />
            </el-form-item>
          </template>

          <!-- 按钮区域 -->
          <div class="btn-group">
            <button
                type="button"
                class="register-btn"
                @click="login()"
            >
              <span class="btn-text">注册</span>
              <span class="btn-icon">→</span>
            </button>
            <div
                class="login-link"
                @click="close()"
            >
              已有账号，直接登录
            </div>
          </div>
        </el-form>
      </div>

      <!-- 右侧装饰面板 -->
      <div class="register-decor-panel">
        <div class="decor-bg-shape"></div>
        <div class="decor-content">
          <div class="decor-icon">
            {{ tableName === 'yonghu' ? '👤' : '🏪' }}
          </div>
          <h3 class="decor-title">
            {{ tableName === 'yonghu' ? '用户专属权益' : '商家入驻福利' }}
          </h3>
          <ul class="decor-features">
            <li v-if="tableName === 'yonghu'" class="feature-item">✓ 便捷购物体验</li>
            <li v-if="tableName === 'yonghu'" class="feature-item">✓ 专属会员优惠</li>
            <li v-if="tableName === 'yonghu'" class="feature-item">✓ 订单实时追踪</li>
            <li v-if="tableName === 'shangjia'" class="feature-item">✓ 免费店铺搭建</li>
            <li v-if="tableName === 'shangjia'" class="feature-item">✓ 海量流量扶持</li>
            <li v-if="tableName === 'shangjia'" class="feature-item">✓ 专业数据分析</li>
          </ul>
          <div class="decor-glow"></div>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  data() {
    return {
      ruleForm: {},
      forgetForm: {},
      pageFlag: '',
      tableName: "",
      rules: {},
      yonghuxingbieOptions: [],
      particleTimer: null
    };
  },
  mounted() {
    // 初始化粒子动画
    this.initParticleAnimation();
    // 初始化3D卡片效果
    this.initCard3DEffect();

    // 获取页面标识
    this.pageFlag = this.$route.query.pageFlag;

    if (this.$route.query.pageFlag === 'register') {
      // 获取表名
      const table = this.$storage.get("loginTable");
      this.tableName = table;

      // 初始化表单数据
      this.initFormData();
      // 初始化验证规则
      this.initValidationRules();
      // 初始化性别选项
      this.yonghuxingbieOptions = "男,女".split(',');
    }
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

      const createParticle = () => {
        const particle = document.createElement('div');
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

        setTimeout(() => {
          particle.remove();
        }, 20000);
      };

      this.particleTimer = setInterval(createParticle, 300);
    },

    // 初始化3D卡片效果
    initCard3DEffect() {
      const card = document.querySelector('.register-card');
      if (!card) return;

      card.addEventListener('mousemove', (e) => {
        const rect = card.getBoundingClientRect();
        const x = (e.clientX - rect.left) / rect.width - 0.5;
        const y = (e.clientY - rect.top) / rect.height - 0.5;

        card.style.transform = `perspective(1000px) rotateY(${x * 8}deg) rotateX(${-y * 8}deg) translateZ(5px)`;
        card.style.boxShadow = `${x * 10}px ${y * 10}px 30px rgba(0, 0, 0, 0.15)`;
      });

      card.addEventListener('mouseleave', () => {
        card.style.transform = 'perspective(1000px) rotateY(0deg) rotateX(0deg) translateZ(0px)';
        card.style.boxShadow = '0 20px 40px rgba(0, 0, 0, 0.08)';
      });
    },

    // 初始化表单数据
    initFormData() {
      if (this.tableName === 'yonghu') {
        this.ruleForm = {
          zhanghao: '',
          mima: '',
          mima2: '',
          xingming: '',
          xingbie: '',
          shouji: '',
          touxiang: '',
          jf: '',
          money: '',
        };
      }

      if (this.tableName === 'shangjia') {
        this.ruleForm = {
          shangjiazhanghao: '',
          mima: '',
          mima2: '',
          dianpuming: '',
          dianpudizhi: '',
          fuzeren: '',
          lianxidianhua: '',
          youxiang: '',
          touxiang: '',
          yingyezhizhao: '',
          jf: '',
          money: '',
        };
      }
    },

    // 初始化验证规则
    initValidationRules() {
      if (this.tableName === 'yonghu') {
        this.rules.zhanghao = [{ required: true, message: '请输入账号', trigger: 'blur' }];
        this.rules.mima = [{ required: true, message: '请输入密码', trigger: 'blur' }];
        this.rules.xingming = [{ required: true, message: '请输入姓名', trigger: 'blur' }];
      }

      if (this.tableName === 'shangjia') {
        this.rules.shangjiazhanghao = [{ required: true, message: '请输入商家账号', trigger: 'blur' }];
        this.rules.mima = [{ required: true, message: '请输入密码', trigger: 'blur' }];
        this.rules.dianpuming = [{ required: true, message: '请输入店铺名', trigger: 'blur' }];
      }
    },

    // 验证规则判断
    changeRules(name) {
      return !!this.rules[name];
    },

    // 获取UUID
    getUUID() {
      return new Date().getTime();
    },

    // 返回登录页
    close() {
      this.$router.push({ path: "/login" });
    },

    // 用户头像上传回调
    yonghutouxiangUploadChange(fileUrls) {
      this.ruleForm.touxiang = fileUrls;
    },

    // 商家封面上传回调
    shangjiatouxiangUploadChange(fileUrls) {
      this.ruleForm.touxiang = fileUrls;
    },

    // 商家营业执照上传回调
    shangjiayingyezhizhaoUploadChange(fileUrls) {
      this.ruleForm.yingyezhizhao = fileUrls;
    },

    // 注册提交
    login() {
      const url = `${this.tableName}/register`;

      // 用户表单验证
      if (this.tableName === 'yonghu') {
        if (!this.ruleForm.zhanghao) {
          this.$message.error('账号不能为空');
          return;
        }
        if (!this.ruleForm.mima) {
          this.$message.error('密码不能为空');
          return;
        }
        if (this.ruleForm.mima !== this.ruleForm.mima2) {
          this.$message.error('两次密码输入不一致');
          return;
        }
        if (!this.ruleForm.xingming) {
          this.$message.error('姓名不能为空');
          return;
        }
        if (this.ruleForm.shouji && !this.$validate.isMobile(this.ruleForm.shouji)) {
          this.$message.error('手机格式不正确');
          return;
        }
      }

      // 处理图片路径
      if (this.ruleForm.touxiang != null) {
        this.ruleForm.touxiang = this.ruleForm.touxiang.replace(new RegExp(this.$base.url, "g"), "");
      }

      // 商家表单验证
      if (this.tableName === 'shangjia') {
        if (!this.ruleForm.shangjiazhanghao) {
          this.$message.error('商家账号不能为空');
          return;
        }
        if (!this.ruleForm.mima) {
          this.$message.error('密码不能为空');
          return;
        }
        if (this.ruleForm.mima !== this.ruleForm.mima2) {
          this.$message.error('两次密码输入不一致');
          return;
        }
        if (!this.ruleForm.dianpuming) {
          this.$message.error('店铺名不能为空');
          return;
        }
        if (this.ruleForm.lianxidianhua && !this.$validate.isMobile(this.ruleForm.lianxidianhua)) {
          this.$message.error('联系电话格式不正确');
          return;
        }
        if (this.ruleForm.youxiang && !this.$validate.isEmail(this.ruleForm.youxiang)) {
          this.$message.error('邮箱格式不正确');
          return;
        }
      }

      // 处理营业执照路径
      if (this.ruleForm.yingyezhizhao != null) {
        this.ruleForm.yingyezhizhao = this.ruleForm.yingyezhizhao.replace(new RegExp(this.$base.url, "g"), "");
      }

      // 提交注册请求
      this.$http({
        url: url,
        method: "post",
        data: this.ruleForm
      }).then(({ data }) => {
        if (data && data.code === 0) {
          this.$message({
            message: "注册成功",
            type: "success",
            duration: 1500,
            onClose: () => {
              this.$router.replace({ path: "/login" });
            }
          });
        } else {
          this.$message.error(data.msg);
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

@keyframes slideIn {
  0% {
    opacity: 0;
    transform: translateY(20px);
  }
  100% {
    opacity: 1;
    transform: translateY(0);
  }
}

// 全局注册页样式
.ecommerce-register-page {
  min-height: 100vh;
  width: 100%;
  background: linear-gradient(135deg, #0f172a 0%, #1e293b 50%, #334155 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 40px 20px;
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

// 注册容器
.register-container {
  width: 90%;
  max-width: 1400px;
  min-height: 80vh;
  background: rgba(255, 255, 255, 0.02);
  backdrop-filter: blur(20px);
  border-radius: 30px;
  box-shadow: 0 0 80px rgba(0, 0, 0, 0.2);
  display: flex;
  overflow: hidden;
  position: relative;
  z-index: 2;
  border: 1px solid rgba(255, 255, 255, 0.1);
  animation: slideIn 0.8s ease-out;
}

// 注册卡片
.register-card {
  flex: 1.5;
  padding: 60px 50px;
  display: flex;
  flex-direction: column;
  position: relative;
  z-index: 3;
  background: rgba(255, 255, 255, 0.05);
  backdrop-filter: blur(10px);
  transition: all 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275);
  transform-style: preserve-3d;
  perspective: 1000px;
  overflow-y: auto;
  max-height: 80vh;

  &::-webkit-scrollbar {
    width: 6px;
  }

  &::-webkit-scrollbar-track {
    background: rgba(255, 255, 255, 0.03);
    border-radius: 3px;
  }

  &::-webkit-scrollbar-thumb {
    background: rgba(124, 58, 237, 0.3);
    border-radius: 3px;
  }
}

// 注册标题
.register-title {
  text-align: center;
  margin-bottom: 40px;
  position: relative;

  .title-text {
    font-size: 36px;
    font-weight: 800;
    margin-bottom: 10px;
    background: linear-gradient(90deg, #7c3aed, #4f46e5, #3b82f6, #22d3ee);
    background-size: 400% 400%;
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    animation: glow 8s ease infinite;
    letter-spacing: 1px;
  }

  .subtitle-text {
    font-size: 18px;
    color: rgba(255, 255, 255, 0.8);
    margin: 0;
    letter-spacing: 0.5px;
    font-weight: 500;
  }

  .title-divider {
    width: 80px;
    height: 3px;
    background: linear-gradient(90deg, #7c3aed, #3b82f6);
    margin: 20px auto 0;
    border-radius: 3px;
  }
}

// 注册表单
.register-form {
  width: 100%;

  .form-item {
    margin-bottom: 25px;
    width: 100%;
    animation: slideIn 0.6s ease-out;
    animation-delay: calc(0.1s * var(--i, 0));

    .form-label {
      display: block;
      font-size: 14px;
      color: rgba(255, 255, 255, 0.8);
      margin-bottom: 10px;
      font-weight: 500;
      position: relative;

      &.required::after {
        content: "*";
        color: #ef4444;
        position: absolute;
        right: -10px;
        top: 0;
      }
    }

    .form-input {
      width: 100%;
      height: 52px;
      padding: 0 20px;
      border: 1px solid rgba(255, 255, 255, 0.1);
      border-radius: 10px;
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
    }

    .form-select {
      width: 100%;
      height: 52px;

      ::v-deep .el-input__inner {
        height: 52px;
        padding: 0 20px;
        border: 1px solid rgba(255, 255, 255, 0.1);
        border-radius: 10px;
        font-size: 15px;
        color: rgba(255, 255, 255, 0.9);
        background: rgba(255, 255, 255, 0.05);
        backdrop-filter: blur(5px);

        &:focus {
          border-color: #7c3aed;
          background: rgba(255, 255, 255, 0.08);
          box-shadow: 0 0 0 4px rgba(124, 58, 237, 0.2);
        }
      }

      ::v-deep .el-select-dropdown {
        background: rgba(15, 23, 42, 0.95);
        border: 1px solid rgba(255, 255, 255, 0.1);
        border-radius: 10px;

        .el-select-dropdown__item {
          color: rgba(255, 255, 255, 0.8);

          &:hover {
            background: rgba(124, 58, 237, 0.2);
            color: #fff;
          }

          &.selected {
            color: #7c3aed;
            background: rgba(124, 58, 237, 0.1);
          }
        }
      }
    }

    .file-uploader {
      margin-top: 5px;

      ::v-deep .el-upload--picture-card {
        background: transparent;
        border: 0;
        width: auto;
        height: auto;
      }

      ::v-deep .upload .upload-img {
        border: 1px solid rgba(124, 58, 237, 0.5);
        cursor: pointer;
        border-radius: 10px;
        color: #7c3aed;
        background: rgba(255, 255, 255, 0.05);
        font-weight: 600;
        width: 120px;
        font-size: 14px;
        line-height: 50px;
        text-align: center;
        height: 50px;
        transition: all 0.3s ease;

        &:hover {
          background: rgba(124, 58, 237, 0.1);
          transform: translateY(-3px);
          box-shadow: 0 5px 15px rgba(124, 58, 237, 0.2);
        }
      }

      ::v-deep .el-upload-list .el-upload-list__item {
        border: 1px solid rgba(124, 58, 237, 0.5);
        border-radius: 10px;
        background: rgba(255, 255, 255, 0.05);
        width: 120px;
        height: 50px;
        line-height: 50px;
        margin-right: 10px;
        margin-bottom: 10px;
      }
    }
  }
}

// 按钮组
.btn-group {
  margin-top: 30px;
  width: 100%;

  .register-btn {
    width: 100%;
    height: 60px;
    font-size: 17px;
    font-weight: 600;
    color: #fff;
    background: linear-gradient(135deg, #7c3aed 0%, #4f46e5 100%);
    border: none;
    border-radius: 12px;
    cursor: pointer;
    transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
    position: relative;
    overflow: hidden;
    animation: pulse 3s infinite;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 10px;

    .btn-icon {
      font-size: 14px;
      transition: all 0.3s ease;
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

      .btn-icon {
        transform: translateX(5px);
      }
    }

    &:active {
      transform: translateY(-2px);
    }
  }

  .login-link {
    text-align: center;
    margin-top: 20px;
    font-size: 14px;
    color: rgba(255, 255, 255, 0.7);
    cursor: pointer;
    transition: all 0.3s ease;

    &:hover {
      color: #7c3aed;
      text-decoration: underline;
      letter-spacing: 0.5px;
    }
  }
}

// 右侧装饰面板
.register-decor-panel {
  flex: 1;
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
      font-size: 28px;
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
  .register-container {
    flex-direction: column;
    min-height: auto;
  }

  .register-decor-panel {
    height: 300px;
  }

  .register-card {
    padding: 40px 30px;
    max-height: none;
    overflow-y: visible;
  }
}

@media (max-width: 576px) {
  .register-card {
    padding: 30px 20px;
  }

  .register-title .title-text {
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
