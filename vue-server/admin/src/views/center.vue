<template>
  <div class="ecommerce-user-profile">
    <div class="profile-header">
      <h2 class="profile-title">
        <i class="el-icon-user-solid"></i>
        个人资料管理
      </h2>
      <p class="profile-subtitle">更新您的账户信息，确保信息准确</p>
    </div>
    
    <el-form
      class="user-profile-form"
      ref="ruleForm"
      :model="ruleForm"
      label-width="150px"
    >
      <div class="form-content-wrapper">
        <!-- 用户信息区域 -->
        <div class="form-section" v-if="flag === 'yonghu'">
          <h3 class="section-title">
            <i class="el-icon-user"></i>
            基本信息
          </h3>
          
          <el-row :gutter="30">
            <el-col :xs="24" :sm="12">
              <el-form-item label="账号" prop="zhanghao">
                <el-input 
                  v-model="ruleForm.zhanghao" 
                  readonly 
                  placeholder="账号"
                  class="profile-input"
                >
                  <template slot="prepend">
                    <i class="el-icon-s-custom"></i>
                  </template>
                </el-input>
              </el-form-item>
            </el-col>
            
            <el-col :xs="24" :sm="12">
              <el-form-item label="姓名" prop="xingming">
                <el-input 
                  v-model="ruleForm.xingming" 
                  placeholder="请输入姓名"
                  class="profile-input"
                >
                  <template slot="prepend">
                    <i class="el-icon-edit"></i>
                  </template>
                </el-input>
              </el-form-item>
            </el-col>
            
            <el-col :xs="24" :sm="12">
              <el-form-item label="性别" prop="xingbie">
                <el-select 
                  v-model="ruleForm.xingbie" 
                  placeholder="请选择性别"
                  class="profile-select"
                >
                  <el-option
                    v-for="(item,index) in yonghuxingbieOptions"
                    :key="index"
                    :label="item"
                    :value="item"
                  >
                  </el-option>
                </el-select>
              </el-form-item>
            </el-col>
            
            <el-col :xs="24" :sm="12">
              <el-form-item label="手机" prop="shouji">
                <el-input 
                  v-model="ruleForm.shouji" 
                  placeholder="请输入手机号"
                  class="profile-input"
                >
                  <template slot="prepend">
                    <i class="el-icon-mobile-phone"></i>
                  </template>
                </el-input>
              </el-form-item>
            </el-col>
            
            <el-col :xs="24">
              <el-form-item label="头像" prop="touxiang">
                <div class="upload-container">
                  <file-upload
                    tip="点击上传头像，建议尺寸：200×200像素"
                    action="file/upload"
                    :limit="3"
                    :multiple="true"
                    :fileUrls="ruleForm.touxiang ? ruleForm.touxiang : ''"
                    @change="yonghutouxiangUploadChange"
                  ></file-upload>
                  <div class="upload-tip">支持 JPG、PNG 格式，大小不超过 2MB</div>
                </div>
              </el-form-item>
            </el-col>
          </el-row>
        </div>
        
        <!-- 商家信息区域 -->
        <div class="form-section" v-if="flag === 'shangjia'">
          <h3 class="section-title">
            <i class="el-icon-office-building"></i>
            商家信息
          </h3>
          
          <el-row :gutter="30">
            <el-col :xs="24" :sm="12">
              <el-form-item label="商家账号" prop="shangjiazhanghao">
                <el-input 
                  v-model="ruleForm.shangjiazhanghao" 
                  readonly 
                  placeholder="商家账号"
                  class="profile-input"
                >
                  <template slot="prepend">
                    <i class="el-icon-s-custom"></i>
                  </template>
                </el-input>
              </el-form-item>
            </el-col>
            
            <el-col :xs="24" :sm="12">
              <el-form-item label="店铺名" prop="dianpuming">
                <el-input 
                  v-model="ruleForm.dianpuming" 
                  placeholder="请输入店铺名称"
                  class="profile-input"
                >
                  <template slot="prepend">
                    <i class="el-icon-s-shop"></i>
                  </template>
                </el-input>
              </el-form-item>
            </el-col>
            
            <el-col :xs="24">
              <el-form-item label="店铺地址" prop="dianpudizhi">
                <el-input 
                  v-model="ruleForm.dianpudizhi" 
                  placeholder="请输入详细店铺地址"
                  class="profile-input"
                >
                  <template slot="prepend">
                    <i class="el-icon-location-information"></i>
                  </template>
                </el-input>
              </el-form-item>
            </el-col>
            
            <el-col :xs="24" :sm="12">
              <el-form-item label="负责人" prop="fuzeren">
                <el-input 
                  v-model="ruleForm.fuzeren" 
                  placeholder="请输入负责人姓名"
                  class="profile-input"
                >
                  <template slot="prepend">
                    <i class="el-icon-user"></i>
                  </template>
                </el-input>
              </el-form-item>
            </el-col>
            
            <el-col :xs="24" :sm="12">
              <el-form-item label="联系电话" prop="lianxidianhua">
                <el-input 
                  v-model="ruleForm.lianxidianhua" 
                  placeholder="请输入联系电话"
                  class="profile-input"
                >
                  <template slot="prepend">
                    <i class="el-icon-phone"></i>
                  </template>
                </el-input>
              </el-form-item>
            </el-col>
            
            <el-col :xs="24" :sm="12">
              <el-form-item label="邮箱" prop="youxiang">
                <el-input 
                  v-model="ruleForm.youxiang" 
                  placeholder="请输入邮箱地址"
                  class="profile-input"
                >
                  <template slot="prepend">
                    <i class="el-icon-message"></i>
                  </template>
                </el-input>
              </el-form-item>
            </el-col>
            
            <el-col :xs="24">
              <el-form-item label="店铺封面" prop="touxiang">
                <div class="upload-container">
                  <file-upload
                    tip="点击上传店铺封面，建议尺寸：1200×400像素"
                    action="file/upload"
                    :limit="3"
                    :multiple="true"
                    :fileUrls="ruleForm.touxiang ? ruleForm.touxiang : ''"
                    @change="shangjiatouxiangUploadChange"
                  ></file-upload>
                </div>
              </el-form-item>
            </el-col>
            
            <el-col :xs="24">
              <el-form-item label="营业执照" prop="yingyezhizhao">
                <div class="upload-container">
                  <file-upload
                    tip="点击上传营业执照"
                    action="file/upload"
                    :limit="3"
                    :type="3"
                    :multiple="true"
                    :fileUrls="ruleForm.yingyezhizhao ? ruleForm.yingyezhizhao : ''"
                    @change="shangjiayingyezhizhaoUploadChange"
                  ></file-upload>
                  <div class="upload-tip">请上传清晰的营业执照照片，支持 JPG、PNG、PDF 格式</div>
                </div>
              </el-form-item>
            </el-col>
          </el-row>
        </div>
        
        <!-- 管理员信息区域 -->
        <div class="form-section" v-if="flag === 'users'">
          <h3 class="section-title">
            <i class="el-icon-s-tools"></i>
            管理员信息
          </h3>
          
          <el-row :gutter="30">
            <el-col :xs="24" :sm="12">
              <el-form-item label="用户名" prop="username">
                <el-input 
                  v-model="ruleForm.username" 
                  placeholder="请输入用户名"
                  class="profile-input"
                >
                  <template slot="prepend">
                    <i class="el-icon-user"></i>
                  </template>
                </el-input>
              </el-form-item>
            </el-col>
            
            <el-col :xs="24">
              <el-form-item label="头像" prop="image">
                <div class="upload-container">
                  <file-upload
                    tip="点击上传管理员头像"
                    action="file/upload"
                    :limit="1"
                    :multiple="false"
                    :fileUrls="ruleForm.image ? ruleForm.image : ''"
                    @change="usersimageUploadChange"
                  ></file-upload>
                </div>
              </el-form-item>
            </el-col>
          </el-row>
        </div>
        
        <!-- 提交按钮 -->
        <div class="form-actions">
          <el-button 
            class="submit-button"
            type="primary" 
            @click="onUpdateHandler"
            :loading="loading"
          >
            <i class="el-icon-check"></i>
            保存修改
          </el-button>
          
          <el-button 
            class="reset-button"
            @click="$refs.ruleForm.resetFields()"
          >
            <i class="el-icon-refresh"></i>
            重置
          </el-button>
        </div>
      </div>
    </el-form>
    
    <!-- 成功提示 -->
    <el-dialog
      :visible.sync="successDialogVisible"
      width="400px"
      custom-class="success-dialog"
      :show-close="false"
      center
    >
      <div class="dialog-content">
        <div class="success-icon">
          <i class="el-icon-success"></i>
        </div>
        <h3>更新成功</h3>
        <p>您的个人信息已成功更新</p>
        <el-button 
          type="primary" 
          @click="successDialogVisible = false"
          class="dialog-button"
        >
          确定
        </el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
// 数字，邮件，手机，url，身份证校验
import { isNumber, isIntNumer, isEmail, isMobile, isPhone, isURL, checkIdCard } from "@/utils/validate";

export default {
  data() {
    return {
      ruleForm: {},
      flag: '',
      usersFlag: false,
      yonghuxingbieOptions: [],
      loading: false,
      successDialogVisible: false
    };
  },
  mounted() {
    const table = this.$storage.get("sessionTable");
    this.flag = table;
    this.$http({
      url: `${this.$storage.get("sessionTable")}/session`,
      method: "get"
    }).then(({ data }) => {
      if (data && data.code === 0) {
        this.ruleForm = data.data;
      } else {
        this.$message.error(data.msg);
      }
    });
    this.yonghuxingbieOptions = "男,女".split(',')
  },
  methods: {
    yonghutouxiangUploadChange(fileUrls) {
      this.ruleForm.touxiang = fileUrls;
    },
    shangjiatouxiangUploadChange(fileUrls) {
      this.ruleForm.touxiang = fileUrls;
    },
    shangjiayingyezhizhaoUploadChange(fileUrls) {
      this.ruleForm.yingyezhizhao = fileUrls;
    },
    usersimageUploadChange(fileUrls) {
      this.ruleForm.image = fileUrls;
    },
    onUpdateHandler() {
      // 用户信息验证
      if ((!this.ruleForm.zhanghao) && this.flag === 'yonghu') {
        this.$message.error('账号不能为空');
        return;
      }

      if ((!this.ruleForm.xingming) && this.flag === 'yonghu') {
        this.$message.error('姓名不能为空');
        return;
      }

      if (this.flag === 'yonghu' && this.ruleForm.shouji && (!isMobile(this.ruleForm.shouji))) {
        this.$message.error('手机号格式不正确');
        return;
      }

      if (this.ruleForm.touxiang != null) {
        this.ruleForm.touxiang = this.ruleForm.touxiang.replace(new RegExp(this.$base.url, "g"), "");
      }

      // 商家信息验证
      if ((!this.ruleForm.shangjiazhanghao) && this.flag === 'shangjia') {
        this.$message.error('商家账号不能为空');
        return;
      }

      if ((!this.ruleForm.dianpuming) && this.flag === 'shangjia') {
        this.$message.error('店铺名不能为空');
        return;
      }

      if (this.flag === 'shangjia' && this.ruleForm.lianxidianhua && (!isMobile(this.ruleForm.lianxidianhua))) {
        this.$message.error('联系电话格式不正确');
        return;
      }

      if (this.flag === 'shangjia' && this.ruleForm.youxiang && (!isEmail(this.ruleForm.youxiang))) {
        this.$message.error('邮箱格式不正确');
        return;
      }

      if (this.ruleForm.touxiang != null) {
        this.ruleForm.touxiang = this.ruleForm.touxiang.replace(new RegExp(this.$base.url, "g"), "");
      }

      if (this.ruleForm.yingyezhizhao != null) {
        this.ruleForm.yingyezhizhao = this.ruleForm.yingyezhizhao.replace(new RegExp(this.$base.url, "g"), "");
      }

      // 管理员信息验证
      if (this.flag === 'users' && this.ruleForm.username.trim().length < 1) {
        this.$message.error('用户名不能为空');
        return;
      }

      if (this.flag === 'users') {
        this.ruleForm.image = this.ruleForm.image.replace(new RegExp(this.$base.url, "g"), "")
      }

      this.loading = true;
      
      this.$http({
        url: `${this.$storage.get("sessionTable")}/update`,
        method: "post",
        data: this.ruleForm
      }).then(({ data }) => {
        this.loading = false;
        
        if (data && data.code === 0) {
          this.successDialogVisible = true;
          
          if (this.flag === 'users') {
            this.$storage.set('headportrait', this.ruleForm.image)
          }
        } else {
          this.$message.error(data.msg);
        }
      }).catch(() => {
        this.loading = false;
      });
    }
  }
};
</script>

<style lang="scss" scoped>
.ecommerce-user-profile {
  padding: 20px;
  background: linear-gradient(135deg, #f5f7fa 0%, #f0f4f8 100%);
  min-height: calc(100vh - 40px);
  animation: fadeIn 0.5s ease;

  @keyframes fadeIn {
    from { opacity: 0; transform: translateY(10px); }
    to { opacity: 1; transform: translateY(0); }
  }
}

.profile-header {
  text-align: center;
  margin-bottom: 30px;
  padding: 25px;
  background: white;
  border-radius: 16px;
  box-shadow: 0 6px 20px rgba(0, 0, 0, 0.05);
  border-left: 5px solid #409EFF;
  transition: transform 0.3s ease;
  
  &:hover {
    transform: translateY(-3px);
  }
}

.profile-title {
  color: #333;
  margin-bottom: 8px;
  font-size: 26px;
  font-weight: 600;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 10px;
  
  i {
    color: #409EFF;
  }
}

.profile-subtitle {
  color: #666;
  font-size: 15px;
  margin: 0;
}

.user-profile-form {
  background: white;
  border-radius: 16px;
  padding: 35px;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
  transition: all 0.3s ease;
  position: relative;
  overflow: hidden;
  
  &::before {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    height: 4px;
    background: linear-gradient(to right, #409EFF, #67C23A, #E6A23C);
  }
  
  &:hover {
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
  }
}

.form-content-wrapper {
  max-width: 900px;
  margin: 0 auto;
}

.form-section {
  margin-bottom: 40px;
  padding-bottom: 30px;
  border-bottom: 1px solid #f0f0f0;
  
  &:last-child {
    border-bottom: none;
    margin-bottom: 0;
  }
}

.section-title {
  color: #333;
  font-size: 20px;
  margin-bottom: 25px;
  padding-bottom: 12px;
  border-bottom: 2px solid #409EFF;
  display: flex;
  align-items: center;
  gap: 10px;
  
  i {
    color: #409EFF;
    font-size: 22px;
  }
}

::v-deep .el-form-item {
  margin-bottom: 25px;
  
  &:last-child {
    margin-bottom: 0;
  }
}

::v-deep .el-form-item__label {
  font-weight: 600;
  color: #555;
  font-size: 15px;
  padding-right: 15px;
  display: flex;
  align-items: center;
}

.profile-input {
  ::v-deep .el-input__inner {
    height: 44px;
    border-radius: 10px;
    border: 1px solid #e1e5e9;
    transition: all 0.3s ease;
    padding-left: 45px;
    font-size: 15px;
    
    &:hover {
      border-color: #409EFF;
    }
    
    &:focus {
      border-color: #409EFF;
      box-shadow: 0 0 0 2px rgba(64, 158, 255, 0.2);
    }
  }
  
  ::v-deep .el-input-group__prepend {
    background: #f8fafc;
    border-right: 1px solid #e1e5e9;
    border-radius: 10px 0 0 10px;
    padding: 0 15px;
    color: #409EFF;
  }
}

.profile-select {
  width: 100%;
  
  ::v-deep .el-input__inner {
    height: 44px;
    border-radius: 10px;
    border: 1px solid #e1e5e9;
    transition: all 0.3s ease;
    font-size: 15px;
    
    &:hover {
      border-color: #409EFF;
    }
  }
}

.upload-container {
  border: 2px dashed #d9d9d9;
  border-radius: 10px;
  padding: 20px;
  transition: all 0.3s ease;
  background: #fafbfc;
  
  &:hover {
    border-color: #409EFF;
    background: #f0f7ff;
  }
}

.upload-tip {
  color: #999;
  font-size: 13px;
  margin-top: 10px;
  line-height: 1.4;
}

.form-actions {
  display: flex;
  justify-content: center;
  gap: 20px;
  margin-top: 40px;
  padding-top: 30px;
  border-top: 1px solid #f0f0f0;
}

.submit-button {
  height: 48px;
  padding: 0 40px;
  font-size: 16px;
  font-weight: 600;
  border-radius: 12px;
  background: linear-gradient(135deg, #409EFF, #337ecc);
  border: none;
  transition: all 0.3s ease;
  box-shadow: 0 4px 15px rgba(64, 158, 255, 0.3);
  
  &:hover {
    transform: translateY(-2px);
    box-shadow: 0 6px 20px rgba(64, 158, 255, 0.4);
  }
  
  &:active {
    transform: translateY(0);
  }
  
  i {
    margin-right: 8px;
  }
}

.reset-button {
  height: 48px;
  padding: 0 35px;
  font-size: 16px;
  font-weight: 500;
  border-radius: 12px;
  border: 1px solid #d9d9d9;
  color: #666;
  transition: all 0.3s ease;
  
  &:hover {
    color: #409EFF;
    border-color: #409EFF;
    background: #f0f7ff;
  }
  
  i {
    margin-right: 8px;
  }
}

// 文件上传组件样式
::v-deep .el-upload--picture-card {
  background-color: #fafafa;
  border: 1px dashed #d9d9d9;
  border-radius: 8px;
  box-sizing: border-box;
  width: 120px;
  height: 120px;
  line-height: 120px;
  vertical-align: top;
  transition: all 0.3s ease;
  
  &:hover {
    border-color: #409EFF;
    background-color: #f0f7ff;
  }
}

::v-deep .el-upload-list__item {
  border-radius: 8px;
  transition: all 0.3s ease;
  
  &:hover {
    box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
  }
}

// 成功对话框样式
::v-deep .success-dialog {
  border-radius: 16px;
  overflow: hidden;
  
  .el-dialog__header {
    display: none;
  }
  
  .el-dialog__body {
    padding: 0;
  }
}

.dialog-content {
  padding: 40px 30px;
  text-align: center;
}

.success-icon {
  font-size: 70px;
  color: #67C23A;
  margin-bottom: 20px;
  animation: bounceIn 0.6s ease;
}

@keyframes bounceIn {
  0% { transform: scale(0.5); opacity: 0; }
  60% { transform: scale(1.1); opacity: 1; }
  100% { transform: scale(1); }
}

.dialog-content h3 {
  color: #333;
  font-size: 24px;
  margin-bottom: 10px;
}

.dialog-content p {
  color: #666;
  margin-bottom: 25px;
  font-size: 15px;
}

.dialog-button {
  height: 42px;
  padding: 0 30px;
  border-radius: 10px;
  background: linear-gradient(135deg, #409EFF, #337ecc);
  border: none;
}

// 响应式设计
@media (max-width: 768px) {
  .ecommerce-user-profile {
    padding: 15px;
  }
  
  .user-profile-form {
    padding: 25px 20px;
  }
  
  .profile-title {
    font-size: 22px;
  }
  
  .section-title {
    font-size: 18px;
  }
  
  .form-actions {
    flex-direction: column;
    gap: 15px;
  }
  
  .submit-button, .reset-button {
    width: 100%;
  }
  
  ::v-deep .el-form-item__label {
    margin-bottom: 8px;
    padding: 0;
    line-height: 1.4;
  }
}
</style>