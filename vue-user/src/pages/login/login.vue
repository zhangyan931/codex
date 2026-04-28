<template>
  <div>
    <div class="ecommerce-login-container">
      <div class="login-bg-pattern"></div>
      <div class="login-card">
        <div class="login-header">
          <div class="login-title">欢迎登录</div>
          <div class="login-subtitle">个性化电子产品智能导购商城 · 开启购物之旅</div>
          <div class="login-decoration">
            <div class="decoration-circle"></div>
            <div class="decoration-circle"></div>
            <div class="decoration-circle"></div>
          </div>
        </div>

        <el-form ref="loginForm" :model="loginForm" class="login-form" :rules="rules">
          <el-form-item v-if="loginType==1" class="form-item-group" prop="username">
            <div class="input-icon">
              <svg class="icon" viewBox="0 0 24 24" fill="currentColor">
                <path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/>
              </svg>
            </div>
            <input class="form-input" v-model="loginForm.username" placeholder="请输入用户名或手机号">
            <div class="input-underline"></div>
          </el-form-item>

          <el-form-item v-if="loginType==1" class="form-item-group" prop="password">
            <div class="input-icon">
              <svg class="icon" viewBox="0 0 24 24" fill="currentColor">
                <path d="M18 8h-1V6c0-2.76-2.24-5-5-5S7 3.24 7 6v2H6c-1.1 0-2 .9-2 2v10c0 1.1.9 2 2 2h12c1.1 0 2-.9 2-2V10c0-1.1-.9-2-2-2zm-6 9c-1.1 0-2-.9-2-2s.9-2 2-2 2 .9 2 2-.9 2-2 2zm3.1-9H8.9V6c0-1.71 1.39-3.1 3.1-3.1 1.71 0 3.1 1.39 3.1 3.1v2z"/>
              </svg>
            </div>
            <input class="form-input" v-model="loginForm.password" placeholder="请输入密码" type="password">
            <div class="input-underline"></div>
          </el-form-item>

          <el-form-item class="form-item-group role-select" v-if="roles.length>1">
            <div class="input-icon">
              <svg class="icon" viewBox="0 0 24 24" fill="currentColor">
                <path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zM7.07 18.28c.43-.9 3.05-1.78 4.93-1.78s4.51.88 4.93 1.78C15.57 19.36 13.86 20 12 20s-3.57-.64-4.93-1.72zm11.29-1.45c-1.43-1.74-4.9-2.33-6.36-2.33s-4.93.59-6.36 2.33C4.62 15.49 4 13.82 4 12c0-4.41 3.59-8 8-8s8 3.59 8 8c0 1.82-.62 3.49-1.64 4.83zM12 6c-1.94 0-3.5 1.56-3.5 3.5S10.06 13 12 13s3.5-1.56 3.5-3.5S13.94 6 12 6zm0 5c-.83 0-1.5-.67-1.5-1.5S11.17 8 12 8s1.5.67 1.5 1.5S12.83 11 12 11z"/>
              </svg>
            </div>
            <el-select class="role-select-input" v-model="loginForm.tableName" placeholder="选择登录身份" @change="selectChange">
              <el-option v-for="item,index in roles" :key="index" :label="item.roleName" :value="item.tableName" />
            </el-select>
            <div class="input-underline"></div>
          </el-form-item>

          <el-form-item class="form-action-group">
            <button class="login-btn" type="button" @click="submitForm('loginForm')">
              <span class="btn-text">登录系统</span>
              <div class="btn-shine"></div>
            </button>
            <button class="reset-btn" type="button" @click="resetForm('loginForm')">重置信息</button>
          </el-form-item>

          <div class="register-links">
            <router-link class="register-link" v-if="item.hasFrontRegister=='是'"
                         :to="{path: '/register', query: {role: item.tableName,pageFlag:'register'}}"
                         v-for="(item, index) in roles" :key="index">
              <span>注册{{item.roleName.replace('注册','')}}账户</span>
              <svg class="link-arrow" viewBox="0 0 24 24" fill="currentColor">
                <path d="M10 6L8.59 7.41 13.17 12l-4.58 4.59L10 18l6-6z"/>
              </svg>
            </router-link>
          </div>

          <div class="login-footer">
            <div class="footer-text">个性化电子产品智能导购商城 © 2026</div>
          </div>
        </el-form>
      </div>

      <div class="floating-elements">
        <div class="floating-item item-1">🛒</div>
        <div class="floating-item item-2">📦</div>
        <div class="floating-item item-3">💳</div>
        <div class="floating-item item-4">🚚</div>
      </div>
    </div>
  </div>
</template>

<script>
import menu from '@/config/menu'
export default {
  data() {
    return {
      baseUrl: this.$config.baseUrl,
      loginType: 1,
      roleMenus: [],
      loginForm: {
        username: '',
        password: '',
        tableName: '',
        code: '',
      },
      role: '',
      roles: [],
      rules: {
        username: [
          { required: true, message: '请输入账户', trigger: 'blur' }
        ],
        password: [
          { required: true, message: '请输入密码', trigger: 'blur' }
        ]
      }
    }
  },
  created() {
    this.roleMenus = menu.list()
    for(let item in this.roleMenus) {
      if(this.roleMenus[item].hasFrontLogin=='是') {
        this.roles.push(this.roleMenus[item]);
      }
    }
  },
  methods: {
    selectChange(e){
      for(let x in this.roles){
        if(this.roles[x].tableName == e){
          this.role = this.roles[x].roleName
        }
      }
    },
    submitForm(formName) {
      if (this.roles.length!=1) {
        if (!this.role) {
          this.$message.error("请选择登录身份");
          return false;
        }
      } else {
        this.role = this.roles[0].roleName;
        this.loginForm.tableName = this.roles[0].tableName;
      }

      this.loginPost(formName)
    },
    resetForm(formName) {
      this.$refs[formName].resetFields();
    },
    loginPost(formName) {
      this.$refs[formName].validate((valid) => {
        if (valid) {
          this.$http.get(`${this.loginForm.tableName}/login`, {params: this.loginForm}).then(res => {
            if (res.data.code === 0) {
              localStorage.setItem('frontToken', res.data.token);
              localStorage.setItem('UserTableName', this.loginForm.tableName);
              localStorage.setItem('username', this.loginForm.username);
              localStorage.setItem('adminName', this.loginForm.username);
              localStorage.setItem('frontSessionTable', this.loginForm.tableName);
              localStorage.setItem('frontRole', this.role);
              localStorage.setItem('keyPath', 0);
              this.$router.push('/');
              this.$message({
                message: '登录成功',
                type: 'success',
                duration: 1500,
              });
            } else {
              this.$message.error(res.data.msg);
            }
          });
        } else {
          return false;
        }
      });
    },
  }
}
</script>

<style scoped>
.ecommerce-login-container {
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  position: relative;
  overflow: hidden;
}

.login-bg-pattern {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background:
      radial-gradient(circle at 20% 80%, rgba(255,255,255,0.1) 0%, transparent 20%),
      radial-gradient(circle at 80% 20%, rgba(255,255,255,0.1) 0%, transparent 20%);
  animation: patternFloat 20s ease-in-out infinite;
}

.login-card {
  background: rgba(255, 255, 255, 0.95);
  backdrop-filter: blur(10px);
  border-radius: 24px;
  padding: 50px 60px;
  width: 460px;
  box-shadow:
      0 20px 60px rgba(0, 0, 0, 0.1),
      0 0 0 1px rgba(255, 255, 255, 0.2);
  position: relative;
  z-index: 10;
  transform: translateY(0);
  transition: transform 0.4s ease, box-shadow 0.4s ease;
}

.login-card:hover {
  transform: translateY(-5px);
  box-shadow:
      0 25px 70px rgba(0, 0, 0, 0.15),
      0 0 0 1px rgba(255, 255, 255, 0.3);
}

.login-header {
  text-align: center;
  margin-bottom: 40px;
  position: relative;
}

.login-title {
  font-size: 32px;
  font-weight: 700;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  margin-bottom: 10px;
  letter-spacing: 1px;
}

.login-subtitle {
  color: #666;
  font-size: 15px;
  margin-bottom: 25px;
  letter-spacing: 0.5px;
}

.login-decoration {
  display: flex;
  justify-content: center;
  gap: 15px;
  margin-top: 25px;
}

.decoration-circle {
  width: 10px;
  height: 10px;
  border-radius: 50%;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  animation: circlePulse 2s ease-in-out infinite;
}

.decoration-circle:nth-child(2) {
  animation-delay: 0.4s;
  background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
}

.decoration-circle:nth-child(3) {
  animation-delay: 0.8s;
  background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
}

.login-form {
  margin-top: 30px;
}

.form-item-group {
  margin-bottom: 35px;
  position: relative;
}

.input-icon {
  position: absolute;
  left: 18px;
  top: 50%;
  transform: translateY(-50%);
  color: #667eea;
  z-index: 2;
  transition: color 0.3s ease;
}

.icon {
  width: 20px;
  height: 20px;
}

.form-input {
  width: 100%;
  padding: 18px 20px 18px 52px;
  border: 2px solid #e1e5e9;
  border-radius: 12px;
  font-size: 16px;
  color: #333;
  background: #f8f9fa;
  transition: all 0.3s ease;
  outline: none;
  position: relative;
  z-index: 1;
}

.form-input:focus {
  border-color: #667eea;
  background: #fff;
  box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
}

.input-underline {
  position: absolute;
  bottom: 0;
  left: 52px;
  right: 0;
  height: 2px;
  background: linear-gradient(90deg, #667eea 0%, #764ba2 100%);
  transform: scaleX(0);
  transition: transform 0.3s ease;
  transform-origin: left;
}

.form-input:focus + .input-underline {
  transform: scaleX(1);
}

.role-select-input {
  width: 100%;
  padding: 18px 20px 18px 52px;
  border: 2px solid #e1e5e9;
  border-radius: 12px;
  font-size: 16px;
  color: #333;
  background: #f8f9fa;
  transition: all 0.3s ease;
  outline: none;
  height: 60px;
  line-height: 60px;
}

.role-select-input:focus {
  border-color: #667eea;
  background: #fff;
  box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
}

.form-action-group {
  margin: 45px 0 30px;
  text-align: center;
}

.login-btn {
  width: 100%;
  padding: 20px;
  border: none;
  border-radius: 12px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  font-size: 18px;
  font-weight: 600;
  cursor: pointer;
  position: relative;
  overflow: hidden;
  transition: all 0.3s ease;
  letter-spacing: 1px;
  margin-bottom: 20px;
}

.login-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 10px 25px rgba(102, 126, 234, 0.4);
}

.login-btn:active {
  transform: translateY(0);
}

.btn-shine {
  position: absolute;
  top: -50%;
  left: -50%;
  width: 200%;
  height: 200%;
  background: linear-gradient(
      to right,
      rgba(255, 255, 255, 0) 0%,
      rgba(255, 255, 255, 0.3) 50%,
      rgba(255, 255, 255, 0) 100%
  );
  transform: rotate(30deg);
  animation: shine 3s infinite;
}

.reset-btn {
  background: none;
  border: none;
  color: #888;
  font-size: 15px;
  cursor: pointer;
  padding: 8px 16px;
  border-radius: 8px;
  transition: all 0.3s ease;
}

.reset-btn:hover {
  color: #667eea;
  background: rgba(102, 126, 234, 0.1);
}

.register-links {
  margin-top: 25px;
  padding-top: 25px;
  border-top: 1px solid #eee;
}

.register-link {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 15px 20px;
  margin-bottom: 10px;
  background: #f8f9fa;
  border-radius: 12px;
  color: #555;
  text-decoration: none;
  transition: all 0.3s ease;
  font-size: 15px;
}

.register-link:hover {
  background: linear-gradient(135deg, rgba(102, 126, 234, 0.1) 0%, rgba(118, 75, 162, 0.1) 100%);
  color: #667eea;
  transform: translateX(5px);
}

.link-arrow {
  width: 18px;
  height: 18px;
  color: #999;
  transition: transform 0.3s ease;
}

.register-link:hover .link-arrow {
  color: #667eea;
  transform: translateX(3px);
}

.login-footer {
  margin-top: 30px;
  text-align: center;
  padding-top: 20px;
  border-top: 1px solid #eee;
}

.footer-text {
  color: #888;
  font-size: 14px;
}

.floating-elements {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  pointer-events: none;
  z-index: 1;
}

.floating-item {
  position: absolute;
  font-size: 40px;
  opacity: 0.1;
  animation: float 20s infinite linear;
}

.item-1 { top: 15%; left: 10%; animation-delay: 0s; }
.item-2 { top: 70%; right: 15%; animation-delay: -5s; }
.item-3 { bottom: 20%; left: 20%; animation-delay: -10s; }
.item-4 { top: 30%; right: 10%; animation-delay: -15s; }

@keyframes float {
  0%, 100% { transform: translateY(0) rotate(0deg); }
  25% { transform: translateY(-20px) rotate(90deg); }
  50% { transform: translateY(0) rotate(180deg); }
  75% { transform: translateY(20px) rotate(270deg); }
}

@keyframes patternFloat {
  0%, 100% { transform: translate(0, 0) scale(1); }
  33% { transform: translate(10px, -10px) scale(1.05); }
  66% { transform: translate(-10px, 10px) scale(0.95); }
}

@keyframes circlePulse {
  0%, 100% {
    transform: scale(1);
    opacity: 1;
  }
  50% {
    transform: scale(1.4);
    opacity: 0.7;
  }
}

@keyframes shine {
  0% { transform: translateX(-100%) rotate(30deg); }
  100% { transform: translateX(100%) rotate(30deg); }
}

:deep(.el-select .el-input__inner) {
  border: none;
  background: transparent;
  height: 100%;
  font-size: 16px;
  color: #333;
  padding-left: 0;
}

:deep(.el-select .el-input__wrapper) {
  background: transparent;
  box-shadow: none;
  border: none;
  padding: 0;
}

:deep(.el-select .el-input__suffix) {
  display: none;
}
</style>
