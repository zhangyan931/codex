<template>
  <div>
    <div class="ecommerce-register-container">
      <div class="register-bg-layer"></div>
      <div class="register-card">
        <div class="register-header">
          <div class="register-progress" v-if="tableName">
            <div class="progress-step active">
              <div class="step-number">1</div>
              <div class="step-label">选择身份</div>
            </div>
            <div class="progress-line"></div>
            <div class="progress-step active">
              <div class="step-number">2</div>
              <div class="step-label">填写信息</div>
            </div>
            <div class="progress-line"></div>
            <div class="progress-step">
              <div class="step-number">3</div>
              <div class="step-label">完成注册</div>
            </div>
          </div>

          <div class="register-title">
            <div class="title-main">创建{{tableName=='yonghu'?'用户':'商家'}}账户</div>
            <div class="title-sub">加入个性化电子产品智能导购商城，开启您的购物之旅</div>
          </div>

          <div class="role-badge" v-if="tableName">
            <div class="badge-icon" v-if="tableName=='yonghu'">👤</div>
            <div class="badge-icon" v-else>🏪</div>
            <span class="badge-text">{{tableName=='yonghu'?'用户注册':'商家入驻'}}</span>
          </div>
        </div>

        <el-form class="register-form" v-if="pageFlag=='register'" ref="registerForm" :model="registerForm" :rules="rules">
          <div class="form-section" v-if="tableName=='yonghu'">
            <div class="section-header">
              <div class="section-icon">📝</div>
              <h3 class="section-title">账户信息</h3>
            </div>

            <el-form-item class="form-item-custom" prop="zhanghao">
              <div class="form-label">
                <span>账号</span>
                <span class="required-star" v-if="changeRules('zhanghao')">*</span>
              </div>
              <div class="input-wrapper">
                <svg class="input-icon" viewBox="0 0 24 24" fill="currentColor">
                  <path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/>
                </svg>
                <el-input class="custom-input" v-model="registerForm.zhanghao" placeholder="请输入您的账号" />
              </div>
              <div class="input-hint">用于登录的用户名，建议使用字母和数字组合</div>
            </el-form-item>

            <el-form-item class="form-item-custom" prop="mima">
              <div class="form-label">
                <span>密码</span>
                <span class="required-star" v-if="changeRules('mima')">*</span>
              </div>
              <div class="input-wrapper">
                <svg class="input-icon" viewBox="0 0 24 24" fill="currentColor">
                  <path d="M18 8h-1V6c0-2.76-2.24-5-5-5S7 3.24 7 6v2H6c-1.1 0-2 .9-2 2v10c0 1.1.9 2 2 2h12c1.1 0 2-.9 2-2V10c0-1.1-.9-2-2-2zm-6 9c-1.1 0-2-.9-2-2s.9-2 2-2 2 .9 2 2-.9 2-2 2zm3.1-9H8.9V6c0-1.71 1.39-3.1 3.1-3.1 1.71 0 3.1 1.39 3.1 3.1v2z"/>
                </svg>
                <el-input class="custom-input" v-model="registerForm.mima" type="password" placeholder="请输入密码" />
              </div>
              <div class="input-hint">密码需包含字母和数字，长度至少6位</div>
            </el-form-item>

            <el-form-item class="form-item-custom" prop="mima2">
              <div class="form-label">
                <span>确认密码</span>
                <span class="required-star" v-if="changeRules('mima')">*</span>
              </div>
              <div class="input-wrapper">
                <svg class="input-icon" viewBox="0 0 24 24" fill="currentColor">
                  <path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z"/>
                </svg>
                <el-input class="custom-input" v-model="registerForm.mima2" type="password" placeholder="请再次输入密码" />
              </div>
            </el-form-item>
          </div>

          <div class="form-section" v-if="tableName=='yonghu'">
            <div class="section-header">
              <div class="section-icon">👤</div>
              <h3 class="section-title">个人信息</h3>
            </div>

            <el-form-item class="form-item-custom" prop="xingming">
              <div class="form-label">
                <span>姓名</span>
                <span class="required-star" v-if="changeRules('xingming')">*</span>
              </div>
              <el-input class="custom-input" v-model="registerForm.xingming" placeholder="请输入您的真实姓名" />
            </el-form-item>

            <el-form-item class="form-item-custom" prop="xingbie">
              <div class="form-label">
                <span>性别</span>
              </div>
              <el-select class="custom-select" v-model="registerForm.xingbie" placeholder="请选择性别">
                <el-option v-for="(item,index) in yonghuxingbieOptions" :key="index" :label="item" :value="item" />
              </el-select>
            </el-form-item>

            <el-form-item class="form-item-custom" prop="shouji">
              <div class="form-label">
                <span>手机号</span>
              </div>
              <div class="input-wrapper">
                <svg class="input-icon" viewBox="0 0 24 24" fill="currentColor">
                  <path d="M6.62 10.79c1.44 2.83 3.76 5.14 6.59 6.59l2.2-2.2c.27-.27.67-.36 1.02-.24 1.12.37 2.33.57 3.57.57.55 0 1 .45 1 1V20c0 .55-.45 1-1 1-9.39 0-17-7.61-17-17 0-.55.45-1 1-1h3.5c.55 0 1 .45 1 1 0 1.25.2 2.45.57 3.57.11.35.03.74-.25 1.02l-2.2 2.2z"/>
                </svg>
                <el-input class="custom-input" v-model="registerForm.shouji" placeholder="请输入手机号码" />
              </div>
            </el-form-item>

            <el-form-item class="form-item-custom" prop="touxiang">
              <div class="form-label">
                <span>头像</span>
              </div>
              <div class="upload-area">
                <file-upload
                    tip="点击上传头像"
                    action="file/upload"
                    :limit="1"
                    :multiple="true"
                    :fileUrls="registerForm.touxiang?registerForm.touxiang:''"
                    @change="yonghutouxiangUploadChange"
                ></file-upload>
                <div class="upload-tip">建议上传JPG/PNG格式，大小不超过2MB</div>
              </div>
            </el-form-item>
          </div>

          <div class="form-section" v-if="tableName=='shangjia'">
            <div class="section-header">
              <div class="section-icon">🏪</div>
              <h3 class="section-title">店铺信息</h3>
            </div>

            <el-form-item class="form-item-custom" prop="shangjiazhanghao">
              <div class="form-label">
                <span>商家账号</span>
                <span class="required-star" v-if="changeRules('shangjiazhanghao')">*</span>
              </div>
              <div class="input-wrapper">
                <svg class="input-icon" viewBox="0 0 24 24" fill="currentColor">
                  <path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/>
                </svg>
                <el-input class="custom-input" v-model="registerForm.shangjiazhanghao" placeholder="请输入商家账号" />
              </div>
            </el-form-item>

            <el-form-item class="form-item-custom" prop="mima">
              <div class="form-label">
                <span>密码</span>
                <span class="required-star" v-if="changeRules('mima')">*</span>
              </div>
              <div class="input-wrapper">
                <svg class="input-icon" viewBox="0 0 24 24" fill="currentColor">
                  <path d="M18 8h-1V6c0-2.76-2.24-5-5-5S7 3.24 7 6v2H6c-1.1 0-2 .9-2 2v10c0 1.1.9 2 2 2h12c1.1 0 2-.9 2-2V10c0-1.1-.9-2-2-2zm-6 9c-1.1 0-2-.9-2-2s.9-2 2-2 2 .9 2 2-.9 2-2 2zm3.1-9H8.9V6c0-1.71 1.39-3.1 3.1-3.1 1.71 0 3.1 1.39 3.1 3.1v2z"/>
                </svg>
                <el-input class="custom-input" v-model="registerForm.mima" type="password" placeholder="请输入密码" />
              </div>
            </el-form-item>

            <el-form-item class="form-item-custom" prop="mima2">
              <div class="form-label">
                <span>确认密码</span>
                <span class="required-star" v-if="changeRules('mima')">*</span>
              </div>
              <el-input class="custom-input" v-model="registerForm.mima2" type="password" placeholder="请再次输入密码" />
            </el-form-item>

            <el-form-item class="form-item-custom" prop="dianpuming">
              <div class="form-label">
                <span>店铺名</span>
                <span class="required-star" v-if="changeRules('dianpuming')">*</span>
              </div>
              <el-input class="custom-input" v-model="registerForm.dianpuming" placeholder="请输入店铺名称" />
            </el-form-item>

            <el-form-item class="form-item-custom" prop="dianpudizhi">
              <div class="form-label">
                <span>店铺地址</span>
              </div>
              <el-input class="custom-input" v-model="registerForm.dianpudizhi" placeholder="请输入店铺详细地址" />
            </el-form-item>

            <el-form-item class="form-item-custom" prop="fuzeren">
              <div class="form-label">
                <span>负责人</span>
              </div>
              <el-input class="custom-input" v-model="registerForm.fuzeren" placeholder="请输入店铺负责人姓名" />
            </el-form-item>

            <el-form-item class="form-item-custom" prop="lianxidianhua">
              <div class="form-label">
                <span>联系电话</span>
              </div>
              <el-input class="custom-input" v-model="registerForm.lianxidianhua" placeholder="请输入联系电话" />
            </el-form-item>

            <el-form-item class="form-item-custom" prop="youxiang">
              <div class="form-label">
                <span>邮箱</span>
              </div>
              <el-input class="custom-input" v-model="registerForm.youxiang" placeholder="请输入联系邮箱" />
            </el-form-item>

            <el-form-item class="form-item-custom" prop="touxiang">
              <div class="form-label">
                <span>店铺封面</span>
              </div>
              <div class="upload-area">
                <file-upload
                    tip="点击上传店铺封面"
                    action="file/upload"
                    :limit="1"
                    :multiple="true"
                    :fileUrls="registerForm.touxiang?registerForm.touxiang:''"
                    @change="shangjiatouxiangUploadChange"
                ></file-upload>
              </div>
            </el-form-item>

            <el-form-item class="form-item-custom" prop="yingyezhizhao">
              <div class="form-label">
                <span>营业执照</span>
              </div>
              <div class="upload-area">
                <file-upload
                    tip="点击上传营业执照"
                    action="file/upload"
                    :limit="1"
                    :type="3"
                    :multiple="true"
                    :fileUrls="registerForm.yingyezhizhao?registerForm.yingyezhizhao:''"
                    @change="shangjiayingyezhizhaoUploadChange"
                ></file-upload>
                <div class="upload-tip">请上传清晰的营业执照照片</div>
              </div>
            </el-form-item>
          </div>

          <div class="form-agreement">
            <label class="agreement-checkbox">
              <input type="checkbox" checked />
              <span class="checkmark"></span>
              <span class="agreement-text">我已阅读并同意<span class="link">《用户协议》</span>和<span class="link">《隐私政策》</span></span>
            </label>
          </div>

          <div class="form-actions">
            <button class="register-btn" type="button" @click="submitForm('registerForm')">
              <span class="btn-text">立即注册</span>
              <svg class="btn-icon" viewBox="0 0 24 24" fill="currentColor">
                <path d="M10 6L8.59 7.41 13.17 12l-4.58 4.59L10 18l6-6z"/>
              </svg>
            </button>
            <div class="login-link">
              已有账户？
              <router-link class="link" to="/login">立即登录</router-link>
            </div>
          </div>
        </el-form>

        <div class="register-benefits" v-if="tableName">
          <div class="benefits-title">注册{{tableName=='yonghu'?'用户':'商家'}}特权</div>
          <div class="benefits-grid">
            <div class="benefit-item" v-if="tableName=='yonghu'">
              <div class="benefit-icon">🎁</div>
              <div class="benefit-title">新人礼包</div>
              <div class="benefit-desc">注册即享购物优惠券</div>
            </div>
            <div class="benefit-item" v-if="tableName=='yonghu'">
              <div class="benefit-icon">⚡</div>
              <div class="benefit-title">极速购物</div>
              <div class="benefit-desc">一键下单，快速配送</div>
            </div>
            <div class="benefit-item" v-if="tableName=='yonghu'">
              <div class="benefit-icon">🛡️</div>
              <div class="benefit-title">安全保障</div>
              <div class="benefit-desc">资金担保，购物无忧</div>
            </div>
            <div class="benefit-item" v-if="tableName=='shangjia'">
              <div class="benefit-icon">📈</div>
              <div class="benefit-title">流量扶持</div>
              <div class="benefit-desc">平台流量，精准推荐</div>
            </div>
            <div class="benefit-item" v-if="tableName=='shangjia'">
              <div class="benefit-icon">💰</div>
              <div class="benefit-title">结算快捷</div>
              <div class="benefit-desc">快速结算，资金安全</div>
            </div>
            <div class="benefit-item" v-if="tableName=='shangjia'">
              <div class="benefit-icon">🛠️</div>
              <div class="benefit-title">专业工具</div>
              <div class="benefit-desc">数据统计，运营指导</div>
            </div>
          </div>
        </div>
      </div>

      <div class="floating-icons">
        <div class="floating-icon">🛍️</div>
        <div class="floating-icon">📱</div>
        <div class="floating-icon">💳</div>
        <div class="floating-icon">🚚</div>
      </div>
    </div>
  </div>
</template>

<script>

export default {
  data() {
    return {
      pageFlag : '',
      tableName: '',
      registerForm: {},
      forgetForm: {},
      rules: {},
      requiredRules: {},
      yonghuxingbieOptions: [],
    }
  },
  mounted() {
    if(this.$route.query.pageFlag=='register'){
      this.tableName = this.$route.query.role;
      if(this.tableName=='yonghu'){
        this.registerForm = {
          zhanghao: '',
          mima: '',
          mima2: '',
          xingming: '',
          xingbie: '',
          shouji: '',
          touxiang: '',
          jf: '',
          money: '',
        }
      }
      if(this.tableName=='shangjia'){
        this.registerForm = {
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
        }
      }
      if ('yonghu' == this.tableName) {
        this.requiredRules.zhanghao = [{ required: true, message: '请输入账号', trigger: 'blur' }]
      }
      if ('yonghu' == this.tableName) {
        this.requiredRules.mima = [{ required: true, message: '请输入密码', trigger: 'blur' }]
      }
      if ('yonghu' == this.tableName) {
        this.requiredRules.xingming = [{ required: true, message: '请输入姓名', trigger: 'blur' }]
      }
      if ('shangjia' == this.tableName) {
        this.requiredRules.shangjiazhanghao = [{ required: true, message: '请输入商家账号', trigger: 'blur' }]
      }
      if ('shangjia' == this.tableName) {
        this.requiredRules.mima = [{ required: true, message: '请输入密码', trigger: 'blur' }]
      }
      if ('shangjia' == this.tableName) {
        this.requiredRules.dianpuming = [{ required: true, message: '请输入店铺名', trigger: 'blur' }]
      }
    }
  },
  created() {
    this.pageFlag = this.$route.query.pageFlag;
    if(this.$route.query.pageFlag=='register'){
      if ('yonghu' == this.tableName) {
        this.rules.zhanghao = [{ required: true, message: '请输入账号', trigger: 'blur' }];
      }
      if ('yonghu' == this.tableName) {
        this.rules.mima = [{ required: true, message: '请输入密码', trigger: 'blur' }];
      }
      if ('yonghu' == this.tableName) {
        this.rules.xingming = [{ required: true, message: '请输入姓名', trigger: 'blur' }];
      }
      this.yonghuxingbieOptions = "男,女".split(',');
      if ('yonghu' == this.tableName) {
        this.rules.shouji = [{ required: true, validator: this.$validate.isMobile, trigger: 'blur' }];
      }
      if ('yonghu' == this.tableName) {
        this.rules.jf = [{ required: true, validator: this.$validate.isNumber, trigger: 'blur' }];
      }
      if ('yonghu' == this.tableName) {
        this.rules.money = [{ required: true, validator: this.$validate.isNumber, trigger: 'blur' }];
      }
      if ('shangjia' == this.tableName) {
        this.rules.shangjiazhanghao = [{ required: true, message: '请输入商家账号', trigger: 'blur' }];
      }
      if ('shangjia' == this.tableName) {
        this.rules.mima = [{ required: true, message: '请输入密码', trigger: 'blur' }];
      }
      if ('shangjia' == this.tableName) {
        this.rules.dianpuming = [{ required: true, message: '请输入店铺名', trigger: 'blur' }];
      }
      if ('shangjia' == this.tableName) {
        this.rules.lianxidianhua = [{ required: true, validator: this.$validate.isMobile, trigger: 'blur' }];
      }
      if ('shangjia' == this.tableName) {
        this.rules.youxiang = [{ required: true, validator: this.$validate.isEmail, trigger: 'blur' }];
      }
      if ('shangjia' == this.tableName) {
        this.rules.jf = [{ required: true, validator: this.$validate.isNumber, trigger: 'blur' }];
      }
      if ('shangjia' == this.tableName) {
        this.rules.money = [{ required: true, validator: this.$validate.isNumber, trigger: 'blur' }];
      }
    }
  },
  methods: {
    changeRules(name){
      if(this.requiredRules[name]){
        return true
      }
      return false
    },
    yonghutouxiangUploadChange(fileUrls) {
      this.registerForm.touxiang = fileUrls.replace(new RegExp(this.$config.baseUrl,"g"),"");
    },
    shangjiatouxiangUploadChange(fileUrls) {
      this.registerForm.touxiang = fileUrls.replace(new RegExp(this.$config.baseUrl,"g"),"");
    },
    shangjiayingyezhizhaoUploadChange(fileUrls) {
      this.registerForm.yingyezhizhao = fileUrls.replace(new RegExp(this.$config.baseUrl,"g"),"");
    },

    submitForm(formName) {
      this.$refs[formName].validate((valid) => {
        if (valid) {
          var url=this.tableName+"/register";
          if((!this.registerForm.zhanghao) && `yonghu` == this.tableName){
            this.$message.error(`账号不能为空`);
            return
          }
          if(`yonghu` == this.tableName && this.registerForm.mima!=this.registerForm.mima2) {
            this.$message.error(`两次密码输入不一致`);
            return
          }
          if((!this.registerForm.mima) && `yonghu` == this.tableName){
            this.$message.error(`密码不能为空`);
            return
          }
          if((!this.registerForm.xingming) && `yonghu` == this.tableName){
            this.$message.error(`姓名不能为空`);
            return
          }
          if(`yonghu` == this.tableName && this.registerForm.shouji &&(!this.$validate.isMobile2(this.registerForm.shouji))){
            this.$message.error(`手机应输入手机格式`);
            return
          }
          if((!this.registerForm.shangjiazhanghao) && `shangjia` == this.tableName){
            this.$message.error(`商家账号不能为空`);
            return
          }
          if(`shangjia` == this.tableName && this.registerForm.mima!=this.registerForm.mima2) {
            this.$message.error(`两次密码输入不一致`);
            return
          }
          if((!this.registerForm.mima) && `shangjia` == this.tableName){
            this.$message.error(`密码不能为空`);
            return
          }
          if((!this.registerForm.dianpuming) && `shangjia` == this.tableName){
            this.$message.error(`店铺名不能为空`);
            return
          }
          if(`shangjia` == this.tableName && this.registerForm.lianxidianhua &&(!this.$validate.isMobile2(this.registerForm.lianxidianhua))){
            this.$message.error(`联系电话应输入手机格式`);
            return
          }
          if(`shangjia` == this.tableName && this.registerForm.youxiang &&(!this.$validate.isEmail2(this.registerForm.youxiang))){
            this.$message.error(`邮箱应输入邮件格式`);
            return
          }
          this.$http.post(url, this.registerForm).then(res => {
            if (res.data.code === 0) {
              this.$message({
                message: '注册成功',
                type: 'success',
                duration: 1500,
                onClose: () => {
                  this.$router.push('/login');
                }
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
    resetForm(formName) {
      this.$refs[formName].resetFields();
    }
  }
}
</script>

<style scoped>
.ecommerce-register-container {
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
  padding: 40px 20px;
  position: relative;
  overflow: hidden;
}

.register-bg-layer {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background:
      radial-gradient(circle at 10% 20%, rgba(102, 126, 234, 0.05) 0%, transparent 20%),
      radial-gradient(circle at 90% 80%, rgba(118, 75, 162, 0.05) 0%, transparent 20%);
}

.register-card {
  background: white;
  border-radius: 24px;
  box-shadow:
      0 20px 60px rgba(0, 0, 0, 0.08),
      0 0 0 1px rgba(0, 0, 0, 0.02);
  padding: 50px 60px;
  max-width: 900px;
  width: 100%;
  position: relative;
  z-index: 10;
  animation: cardAppear 0.6s ease-out;
}

@keyframes cardAppear {
  from {
    opacity: 0;
    transform: translateY(30px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.register-header {
  margin-bottom: 40px;
  text-align: center;
}

.register-progress {
  display: flex;
  align-items: center;
  justify-content: center;
  margin-bottom: 40px;
  gap: 20px;
}

.progress-step {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8px;
}

.progress-step.active .step-number {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  transform: scale(1.1);
}

.step-number {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  background: #f0f2f5;
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: 600;
  color: #999;
  transition: all 0.3s ease;
  font-size: 16px;
}

.step-label {
  font-size: 14px;
  color: #666;
  font-weight: 500;
}

.progress-line {
  width: 60px;
  height: 2px;
  background: #f0f2f5;
  position: relative;
  overflow: hidden;
}

.progress-line::after {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  transform: translateX(-100%);
  animation: lineProgress 1.5s ease-out forwards;
}

@keyframes lineProgress {
  to {
    transform: translateX(0);
  }
}

.register-title {
  margin-bottom: 30px;
}

.title-main {
  font-size: 32px;
  font-weight: 700;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  margin-bottom: 10px;
}

.title-sub {
  color: #666;
  font-size: 16px;
}

.role-badge {
  display: inline-flex;
  align-items: center;
  gap: 10px;
  padding: 10px 20px;
  background: rgba(102, 126, 234, 0.1);
  border-radius: 50px;
  border: 1px solid rgba(102, 126, 234, 0.2);
}

.badge-icon {
  font-size: 20px;
}

.badge-text {
  color: #667eea;
  font-weight: 600;
  font-size: 15px;
}

.register-form {
  margin-bottom: 40px;
}

.form-section {
  margin-bottom: 40px;
  padding-bottom: 30px;
  border-bottom: 1px solid #f0f2f5;
}

.section-header {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 25px;
}

.section-icon {
  font-size: 24px;
}

.section-title {
  font-size: 20px;
  font-weight: 600;
  color: #333;
  margin: 0;
}

.form-item-custom {
  margin-bottom: 25px;
}

.form-label {
  display: flex;
  align-items: center;
  gap: 4px;
  margin-bottom: 10px;
  font-weight: 500;
  color: #333;
  font-size: 15px;
}

.required-star {
  color: #ff4757;
  font-size: 18px;
  line-height: 1;
}

.input-wrapper {
  position: relative;
}

.input-icon {
  position: absolute;
  left: 16px;
  top: 50%;
  transform: translateY(-50%);
  color: #667eea;
  width: 20px;
  height: 20px;
  z-index: 2;
}

.input-hint {
  margin-top: 8px;
  font-size: 13px;
  color: #888;
}

.custom-input {
  width: 100%;
}

.custom-input :deep(.el-input__inner) {
  padding: 16px 20px 16px 52px;
  border: 2px solid #e8eaed;
  border-radius: 12px;
  font-size: 15px;
  color: #333;
  background: #fafbfc;
  transition: all 0.3s ease;
  height: 56px;
  line-height: 56px;
}

.custom-input :deep(.el-input__inner):focus {
  border-color: #667eea;
  background: white;
  box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
}

.custom-select :deep(.el-input__inner) {
  padding: 16px 20px;
  border: 2px solid #e8eaed;
  border-radius: 12px;
  font-size: 15px;
  color: #333;
  background: #fafbfc;
  transition: all 0.3s ease;
  height: 56px;
  line-height: 56px;
}

.custom-select :deep(.el-input__inner):focus {
  border-color: #667eea;
  background: white;
  box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
}

.upload-area {
  background: #fafbfc;
  border: 2px dashed #e8eaed;
  border-radius: 12px;
  padding: 30px;
  text-align: center;
  transition: all 0.3s ease;
}

.upload-area:hover {
  border-color: #667eea;
  background: white;
}

.upload-tip {
  margin-top: 12px;
  font-size: 13px;
  color: #888;
}

:deep(.upload .el-upload--picture-card) {
  width: 120px;
  height: 120px;
  line-height: 120px;
  border: 2px dashed #e8eaed;
  background: white;
  border-radius: 12px;
}

:deep(.upload .el-upload--picture-card:hover) {
  border-color: #667eea;
}

.form-agreement {
  margin: 40px 0 30px;
}

.agreement-checkbox {
  display: flex;
  align-items: center;
  gap: 12px;
  cursor: pointer;
  font-size: 14px;
  color: #666;
}

.agreement-checkbox input {
  display: none;
}

.checkmark {
  width: 20px;
  height: 20px;
  border: 2px solid #e8eaed;
  border-radius: 4px;
  position: relative;
  background: white;
  transition: all 0.3s ease;
}

.checkmark::after {
  content: '';
  position: absolute;
  left: 6px;
  top: 2px;
  width: 6px;
  height: 10px;
  border: solid white;
  border-width: 0 2px 2px 0;
  transform: rotate(45deg);
  opacity: 0;
  transition: opacity 0.3s ease;
}

.agreement-checkbox input:checked + .checkmark {
  background: #667eea;
  border-color: #667eea;
}

.agreement-checkbox input:checked + .checkmark::after {
  opacity: 1;
}

.agreement-text {
  flex: 1;
}

.link {
  color: #667eea;
  text-decoration: none;
  cursor: pointer;
  font-weight: 500;
}

.link:hover {
  text-decoration: underline;
}

.form-actions {
  margin-top: 40px;
  text-align: center;
}

.register-btn {
  width: 100%;
  padding: 20px;
  border: none;
  border-radius: 12px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  font-size: 18px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 10px;
  margin-bottom: 20px;
  position: relative;
  overflow: hidden;
}

.register-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 10px 30px rgba(102, 126, 234, 0.3);
}

.register-btn:active {
  transform: translateY(0);
}

.btn-text {
  position: relative;
  z-index: 1;
}

.btn-icon {
  width: 20px;
  height: 20px;
  position: relative;
  z-index: 1;
}

.login-link {
  color: #666;
  font-size: 15px;
}

.register-benefits {
  margin-top: 50px;
  padding-top: 40px;
  border-top: 1px solid #f0f2f5;
}

.benefits-title {
  font-size: 20px;
  font-weight: 600;
  color: #333;
  margin-bottom: 25px;
  text-align: center;
}

.benefits-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
  gap: 20px;
}

.benefit-item {
  background: linear-gradient(135deg, rgba(102, 126, 234, 0.05) 0%, rgba(118, 75, 162, 0.05) 100%);
  padding: 25px 20px;
  border-radius: 16px;
  text-align: center;
  border: 1px solid rgba(102, 126, 234, 0.1);
  transition: all 0.3s ease;
}

.benefit-item:hover {
  transform: translateY(-5px);
  border-color: rgba(102, 126, 234, 0.3);
  box-shadow: 0 10px 30px rgba(102, 126, 234, 0.1);
}

.benefit-icon {
  font-size: 32px;
  margin-bottom: 15px;
}

.benefit-title {
  font-weight: 600;
  color: #333;
  margin-bottom: 8px;
  font-size: 16px;
}

.benefit-desc {
  color: #666;
  font-size: 14px;
  line-height: 1.4;
}

.floating-icons {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  pointer-events: none;
  z-index: 1;
}

.floating-icon {
  position: absolute;
  font-size: 40px;
  opacity: 0.1;
  animation: floatIcon 25s infinite linear;
}

.floating-icon:nth-child(1) { top: 10%; left: 5%; animation-delay: 0s; }
.floating-icon:nth-child(2) { top: 70%; right: 10%; animation-delay: -8s; }
.floating-icon:nth-child(3) { bottom: 20%; left: 15%; animation-delay: -16s; }
.floating-icon:nth-child(4) { top: 40%; right: 8%; animation-delay: -24s; }

@keyframes floatIcon {
  0%, 100% {
    transform: translateY(0) rotate(0deg) scale(1);
  }
  25% {
    transform: translateY(-30px) rotate(90deg) scale(1.1);
  }
  50% {
    transform: translateY(0) rotate(180deg) scale(1);
  }
  75% {
    transform: translateY(30px) rotate(270deg) scale(0.9);
  }
}

@media (max-width: 768px) {
  .register-card {
    padding: 30px 20px;
  }

  .progress-line {
    width: 40px;
  }

  .benefits-grid {
    grid-template-columns: repeat(2, 1fr);
  }
}
</style>
