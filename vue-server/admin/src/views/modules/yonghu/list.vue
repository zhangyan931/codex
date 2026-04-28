<template>
	<div class="shop-user-page">
  
	  <!-- 用户列表视图 -->
	  <template v-if="showFlag">
  
		<!-- 查询条件区域 -->
		<div class="filter-card">
		  <el-form :inline="true" :model="searchForm" class="filter-form">
  
			<div class="filter-item">
			  <span class="filter-label">账号</span>
			  <el-input
				v-model="searchForm.zhanghao"
				placeholder="请输入账号"
				clearable
				@keydown.enter.native="search"
			  />
			</div>
  
			<div class="filter-item">
			  <span class="filter-label">姓名</span>
			  <el-input
				v-model="searchForm.xingming"
				placeholder="请输入姓名"
				clearable
				@keydown.enter.native="search"
			  />
			</div>
  
			<el-button class="btn-search" @click="search">
			  查询
			</el-button>
  
		  </el-form>
		</div>
  
		<!-- 功能操作区 -->
		<div class="toolbar">
		  <el-button
			v-if="isAuth('yonghu','新增')"
			class="btn-primary"
			@click="addOrUpdateHandler()"
		  >
			新增用户
		  </el-button>
  
		  <el-button
			v-if="isAuth('yonghu','删除')"
			class="btn-danger"
			:disabled="!dataListSelections.length"
			@click="deleteHandler()"
		  >
			批量删除
		  </el-button>
		</div>
  
		<!-- 数据表格 -->
		<div class="table-card">
		  <el-table
			v-if="isAuth('yonghu','查看')"
			:data="dataList"
			v-loading="dataListLoading"
			class="user-table"
			@selection-change="selectionChangeHandler"
		  >
			<el-table-column type="selection" width="50" align="center" />
			<el-table-column type="index" label="#" width="50" />
			<el-table-column prop="zhanghao" label="账号" />
			<el-table-column prop="xingming" label="姓名" />
			<el-table-column prop="xingbie" label="性别" />
			<el-table-column prop="shouji" label="手机" />
  
			<el-table-column label="头像" width="140">
			  <template slot-scope="scope">
				<img
				  v-if="scope.row.touxiang"
				  :src="scope.row.touxiang.startsWith('http') 
					? scope.row.touxiang.split(',')[0] 
					: $base.url + scope.row.touxiang.split(',')[0]"
				  class="avatar"
				/>
				<span v-else class="no-avatar">暂无</span>
			  </template>
			</el-table-column>
  
			<el-table-column prop="jf" label="积分" />
  
			<el-table-column label="操作" width="260">
			  <template slot-scope="scope">
				<el-button
				  v-if="isAuth('yonghu','查看')"
				  class="btn-mini btn-view"
				  @click="addOrUpdateHandler(scope.row.id,'info')"
				>
				  查看
				</el-button>
  
				<el-button
				  v-if="isAuth('yonghu','修改')"
				  class="btn-mini btn-edit"
				  @click="addOrUpdateHandler(scope.row.id)"
				>
				  编辑
				</el-button>
  
				<el-button
				  v-if="isAuth('yonghu','删除')"
				  class="btn-mini btn-delete"
				  @click="deleteHandler(scope.row.id)"
				>
				  删除
				</el-button>
			  </template>
			</el-table-column>
  
		  </el-table>
		</div>
  
		<!-- 分页组件 -->
		<el-pagination
		  class="page-bar"
		  background
		  :current-page="pageIndex"
		  :page-size="pageSize"
		  :page-sizes="[10, 50, 100, 200]"
		  :total="totalPage"
		  :layout="layouts.join()"
		  @size-change="sizeChangeHandle"
		  @current-change="currentChangeHandle"
		/>
  
	  </template>
  
	  <!-- 新增 / 修改组件 -->
	  <add-or-update
		v-if="addOrUpdateFlag"
		ref="addOrUpdate"
		:parent="this"
	  />
  
	</div>
  </template>
  
  <script>
  import axios from 'axios'
  import AddOrUpdate from "./add-or-update";
  
  export default {
	components: { AddOrUpdate },
	data() {
	  return {
		searchForm: {},
		dataList: [],
		pageIndex: 1,
		pageSize: 10,
		totalPage: 0,
		dataListLoading: false,
		dataListSelections: [],
		showFlag: true,
		addOrUpdateFlag: false,
		layouts: ["prev","pager","next","jumper"]
	  }
	},
	created() {
	  this.getDataList()
	},
	methods: {
	  search() {
		this.pageIndex = 1
		this.getDataList()
	  },
	  getDataList() {
		this.dataListLoading = true
		const params = {
		  page: this.pageIndex,
		  limit: this.pageSize,
		  sort: 'id',
		  order: 'desc'
		}
		if (this.searchForm.zhanghao) {
		  params.zhanghao = `%${this.searchForm.zhanghao}%`
		}
		if (this.searchForm.xingming) {
		  params.xingming = `%${this.searchForm.xingming}%`
		}
		this.$http({
		  url: "yonghu/page",
		  method: "get",
		  params
		}).then(({ data }) => {
		  this.dataList = data && data.code === 0 ? data.data.list : []
		  this.totalPage = data && data.code === 0 ? data.data.total : 0
		  this.dataListLoading = false
		})
	  },
	  sizeChangeHandle(val) {
		this.pageSize = val
		this.pageIndex = 1
		this.getDataList()
	  },
	  currentChangeHandle(val) {
		this.pageIndex = val
		this.getDataList()
	  },
	  selectionChangeHandler(val) {
		this.dataListSelections = val
	  },
	  addOrUpdateHandler(id, type) {
		this.showFlag = false
		this.addOrUpdateFlag = true
		this.$nextTick(() => {
		  this.$refs.addOrUpdate.init(id, type !== 'info' ? 'else' : 'info')
		})
	  },
	  async deleteHandler(id) {
		const ids = id ? [Number(id)] : this.dataListSelections.map(i => Number(i.id))
		await this.$confirm("确认执行删除操作？", "提示", { type: "warning" })
		await this.$http({
		  url: "yonghu/delete",
		  method: "post",
		  data: ids
		})
		this.$message.success("操作成功")
		this.search()
	  }
	}
  }
  </script>
  
  <style scoped>
  .shop-user-page {
	padding: 24px;
	background: linear-gradient(135deg, #eef2f7, #f9fbff);
  }
  
  .filter-card {
	background: #fff;
	padding: 20px;
	border-radius: 14px;
	box-shadow: 0 12px 30px rgba(0,0,0,.08);
	margin-bottom: 16px;
  }
  
  .filter-form {
	display: flex;
	align-items: center;
	gap: 20px;
  }
  
  .filter-item {
	display: flex;
	align-items: center;
  }
  
  .filter-label {
	margin-right: 8px;
	font-weight: 600;
	color: #444;
  }
  
  .btn-search {
	background: linear-gradient(135deg, #4facfe, #00f2fe);
	color: #fff;
	border-radius: 10px;
	border: none;
  }
  
  .toolbar {
	margin-bottom: 16px;
  }
  
  .btn-primary {
	background: linear-gradient(135deg, #4f8cff, #6f6dff);
	color: #fff;
	border-radius: 10px;
	border: none;
  }
  
  .btn-danger {
	background: linear-gradient(135deg, #ff5a5a, #ff7676);
	color: #fff;
	border-radius: 10px;
	border: none;
  }
  
  .table-card {
	background: #fff;
	border-radius: 16px;
	padding: 16px;
	box-shadow: 0 16px 40px rgba(0,0,0,.08);
  }
  
  .user-table ::v-deep th {
	background: #f6f8fc;
	font-weight: 600;
  }
  
  .avatar {
	width: 64px;
	height: 64px;
	border-radius: 50%;
	object-fit: cover;
	box-shadow: 0 4px 10px rgba(0,0,0,.15);
  }
  
  .no-avatar {
	color: #999;
  }
  
  .btn-mini {
	border-radius: 8px;
	padding: 4px 10px;
  }
  
  .btn-view {
	background: #e8f4ff;
	color: #409eff;
  }
  
  .btn-edit {
	background: #f0f9eb;
	color: #67c23a;
  }
  
  .btn-delete {
	background: #fef0f0;
	color: #f56c6c;
  }
  
  .page-bar {
	margin-top: 20px;
  }
  </style>
  