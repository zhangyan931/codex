<template>
  <div class="ecommerce-products-container">
    <!-- 面包屑导航 -->
    <div class="breadcrumb-section">
      <el-breadcrumb class="breadcrumb-nav" separator="/">
        <el-breadcrumb-item class="breadcrumb-item" to="/">首页</el-breadcrumb-item>
        <el-breadcrumb-item class="breadcrumb-item" v-for="(item, index) in breadcrumbItem" :key="index">{{item.name}}</el-breadcrumb-item>
      </el-breadcrumb>

      <el-button v-if="centerType" class="back-btn" size="small" @click="backClick">
        <svg viewBox="0 0 24 24" fill="currentColor">
          <path d="M20 11H7.83l5.59-5.59L12 4l-8 8 8 8 1.41-1.41L7.83 13H20v-2z"/>
        </svg>
        返回
      </el-button>
    </div>

    <!-- 主内容区 -->
    <div class="products-main">
      <!-- 侧边分类筛选 -->
      <aside class="products-sidebar">
        <div class="sidebar-card">
          <h3 class="sidebar-title">店铺筛选</h3>
          <div class="store-filter">
            <div class="filter-header">
              <svg class="filter-icon" viewBox="0 0 24 24" fill="currentColor">
                <path d="M10 18h4v-2h-4v2zM3 6v2h18V6H3zm3 7h12v-2H6v2z"/>
              </svg>
              <span>选择店铺</span>
            </div>

            <div class="store-list">
              <div class="store-item" :class="{active: swiperIndex == '-1'}" @click="getList(1, '全部')">
                <div class="store-avatar all-stores">🏪</div>
                <div class="store-info">
                  <div class="store-name">全部店铺</div>
                  <div class="store-count">{{total}}个商品</div>
                </div>
                <div class="store-check">
                  <div class="check-circle"></div>
                </div>
              </div>

              <div class="store-item" v-for="(item, index) in fenlei" :key="index"
                   :class="{active: swiperIndex == index}"
                   @click="getList(1, item[feileiColumn], 'btn' + index)">
                <div class="store-avatar">
                  <img v-if="item.image" :src="baseUrl + (item.image?item.image.split(',')[0]:'')" alt="店铺头像">
                </div>
                <div class="store-info">
                  <div class="store-name">{{item[feileiColumn]}}</div>
                  <div class="store-tag">正品保障</div>
                </div>
                <div class="store-check">
                  <div class="check-circle"></div>
                </div>
              </div>
            </div>
          </div>

          <div class="price-filter">
            <h4 class="filter-title">价格范围</h4>
            <div class="price-inputs">
              <el-input v-model="formSearch.pricestart" placeholder="最低价" class="price-input">
                <template #prepend>￥</template>
              </el-input>
              <span class="price-line">-</span>
              <el-input v-model="formSearch.priceend" placeholder="最高价" class="price-input">
                <template #prepend>￥</template>
              </el-input>
            </div>
            <el-button class="price-btn" @click="getList(1, curFenlei)">确定</el-button>
          </div>

          <div class="category-filter" v-for="(item,index) in selectOptionsList" :key="item.name">
            <h4 class="filter-title">{{item.name}}</h4>
            <div class="category-tags">
              <el-tag class="category-tag" :class="{active: item.check == -1}"
                      @click="selectClick2(item,-1)">全部</el-tag>
              <el-tag class="category-tag" v-for="(item1,index1) in item.list" :key="index1"
                      :class="{active: item.check == index1}"
                      @click="selectClick2(item,index1)">
                {{item1}}
              </el-tag>
            </div>
          </div>
        </div>

        <div class="sidebar-help">
          <h4 class="help-title">购物提示</h4>
          <ul class="help-list">
            <li class="help-item">🎁 新人首单享优惠</li>
            <li class="help-item">🚚 满99元包邮</li>
            <li class="help-item">🛡️ 7天无忧退换货</li>
            <li class="help-item">💯 正品保证</li>
          </ul>
        </div>
      </aside>

      <!-- 商品列表区域 -->
      <main class="products-content">
        <!-- 搜索和排序 -->
        <div class="products-header">
          <div class="search-section">
            <div class="search-box">
              <svg class="search-icon" viewBox="0 0 24 24" fill="currentColor">
                <path d="M15.5 14h-.79l-.28-.27C15.41 12.59 16 11.11 16 9.5 16 5.91 13.09 3 9.5 3S3 5.91 3 9.5 5.91 16 9.5 16c1.61 0 3.09-.59 4.23-1.57l.27.28v.79l5 4.99L20.49 19l-4.99-5zm-6 0C7.01 14 5 11.99 5 9.5S7.01 5 9.5 5 14 7.01 14 9.5 11.99 14 9.5 14z"/>
              </svg>
              <el-input v-model="formSearch.shangpinmingcheng" placeholder="搜索商品名称..." @keydown.enter.native="getList(1, curFenlei)" clearable></el-input>
            </div>

            <div class="search-box">
              <svg class="search-icon" viewBox="0 0 24 24" fill="currentColor">
                <path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zM5.07 18.28c.43-.9 3.05-1.78 4.93-1.78s4.51.88 4.93 1.78C15.57 19.36 13.86 20 12 20s-3.57-.64-4.93-1.72zm11.29-1.45c-1.43-1.74-4.9-2.33-6.36-2.33s-4.93.59-6.36 2.33C4.62 15.49 4 13.82 4 12c0-4.41 3.59-8 8-8s8 3.59 8 8c0 1.82-.62 3.49-1.64 4.83zM12 6c-1.94 0-3.5 1.56-3.5 3.5S10.06 13 12 13s3.5-1.56 3.5-3.5S13.94 6 12 6z"/>
              </svg>
              <el-input v-model="formSearch.pinpai" placeholder="搜索品牌..." @keydown.enter.native="getList(1, curFenlei)" clearable></el-input>
            </div>

            <el-button class="search-btn" type="primary" @click="getList(1, curFenlei)">
              <svg class="btn-icon" viewBox="0 0 24 24" fill="currentColor">
                <path d="M15.5 14h-.79l-.28-.27C15.41 12.59 16 11.11 16 9.5 16 5.91 13.09 3 9.5 3S3 5.91 3 9.5 5.91 16 9.5 16c1.61 0 3.09-.59 4.23-1.57l.27.28v.79l5 4.99L20.49 19l-4.99-5zm-6 0C7.01 14 5 11.99 5 9.5S7.01 5 9.5 5 14 7.01 14 9.5 11.99 14 9.5 14z"/>
              </svg>
              搜索
            </el-button>

            <el-button v-if="btnAuth('shangpinxinxi','新增')" class="add-btn" @click="add('/index/shangpinxinxiAdd')">
              <svg class="btn-icon" viewBox="0 0 24 24" fill="currentColor">
                <path d="M19 13h-6v6h-2v-6H5v-2h6V5h2v6h6v2z"/>
              </svg>
              添加商品
            </el-button>
          </div>

          <div class="sort-section">
            <div class="sort-options">
              <el-button class="sort-btn" :class="{active: sortType=='id'}" @click="sortClick('id')">
                默认排序
              </el-button>
              <el-button class="sort-btn" :class="{active: sortType=='price'}" @click="sortClick('price')">
                价格
                <svg v-if="sortType!='price'" viewBox="0 0 24 24" fill="currentColor" class="sort-icon">
                  <path d="M7 10l5 5 5-5z"/>
                </svg>
                <svg v-else-if="sortOrder=='desc'" viewBox="0 0 24 24" fill="currentColor" class="sort-icon">
                  <path d="M7 14l5-5 5 5z"/>
                </svg>
                <svg v-else viewBox="0 0 24 24" fill="currentColor" class="sort-icon">
                  <path d="M7 10l5 5 5-5z"/>
                </svg>
              </el-button>
              <el-button class="sort-btn" :class="{active: sortType=='clicknum'}" @click="sortClick('clicknum')">
                热度
                <svg v-if="sortType!='clicknum'" viewBox="0 0 24 24" fill="currentColor" class="sort-icon">
                  <path d="M7 10l5 5 5-5z"/>
                </svg>
                <svg v-else-if="sortOrder=='desc'" viewBox="0 0 24 24" fill="currentColor" class="sort-icon">
                  <path d="M7 14l5-5 5 5z"/>
                </svg>
                <svg v-else viewBox="0 0 24 24" fill="currentColor" class="sort-icon">
                  <path d="M7 10l5 5 5-5z"/>
                </svg>
              </el-button>
              <el-button class="sort-btn" :class="{active: sortType=='thumbsupnum'}" @click="sortClick('thumbsupnum')">
                点赞数
                <svg v-if="sortType!='thumbsupnum'" viewBox="0 0 24 24" fill="currentColor" class="sort-icon">
                  <path d="M7 10l5 5 5-5z"/>
                </svg>
                <svg v-else-if="sortOrder=='desc'" viewBox="0 0 24 24" fill="currentColor" class="sort-icon">
                  <path d="M7 14l5-5 5 5z"/>
                </svg>
                <svg v-else viewBox="0 0 24 24" fill="currentColor" class="sort-icon">
                  <path d="M7 10l5 5 5-5z"/>
                </svg>
              </el-button>
            </div>

            <div class="result-info">
              共找到 <span class="highlight">{{total}}</span> 件商品
            </div>
          </div>
        </div>

        <!-- 商品列表 -->
        <div v-if="dataList.length > 0" class="products-grid">
          <div class="product-card" v-for="(item, index) in dataList" :key="index" @click.stop="toDetail(item)">
            <div class="product-badge" v-if="item.clicknum > 1000">🔥 热销</div>

            <div class="product-image">
              <img v-if="item.fengmian && item.fengmian.substr(0,4)=='http'"
                   :src="item.fengmian.split(',')[0]"
                   @click.stop="imgPreView(item.fengmian)"
                   class="product-img">
              <img v-else
                   :src="baseUrl + (item.fengmian?item.fengmian.split(',')[0]:'')"
                   @click.stop="imgPreView(baseUrl + (item.fengmian?item.fengmian.split(',')[0]:''))"
                   class="product-img">

              <div class="product-actions">
                <el-button class="action-btn quick-view" @click.stop="toDetail(item)">
                  <svg viewBox="0 0 24 24" fill="currentColor">
                    <path d="M12 4.5C7 4.5 2.73 7.61 1 12c1.73 4.39 6 7.5 11 7.5s9.27-3.11 11-7.5c-1.73-4.39-6-7.5-11-7.5zM12 17c-2.76 0-5-2.24-5-5s2.24-5 5-5 5 2.24 5 5-2.24 5-5 5zm0-8c-1.66 0-3 1.34-3 3s1.34 3 3 3 3-1.34 3-3-1.34-3-3-3z"/>
                  </svg>
                  查看详情
                </el-button>
              </div>
            </div>

            <div class="product-info">
              <h3 class="product-title">{{item.shangpinmingcheng}}</h3>
              <div class="product-store">
                <svg class="store-icon" viewBox="0 0 24 24" fill="currentColor">
                  <path d="M18.36 9l.6 3H5.04l.6-3h12.72M20 4H4v2h16V4zm0 3H4l-1 5v2h1v6h10v-6h4v6h2v-6h1v-2l-1-5zM6 18v-4h6v4H6z"/>
                </svg>
                <span>{{item.dianpuming}}</span>
              </div>

              <div class="product-price">
                <div class="current-price">
                  <span class="price-symbol">¥</span>
                  <span class="price-number">{{item.price}}</span>
                </div>
                <div class="price-original" v-if="false">¥{{item.originalPrice}}</div>
              </div>

              <div class="product-stats">
                <div class="stat-item">
                  <svg class="stat-icon" viewBox="0 0 24 24" fill="currentColor">
                    <path d="M1 21h4V9H1v12zm22-11c0-1.1-.9-2-2-2h-6.31l.95-4.57.03-.32c0-.41-.17-.79-.44-1.06L14.17 1 7.59 7.59C7.22 7.95 7 8.45 7 9v10c0 1.1.9 2 2 2h9c.83 0 1.54-.5 1.84-1.22l3.02-7.05c.09-.23.14-.47.14-.73v-1.91l-1 .5V10z"/>
                  </svg>
                  <span>{{item.thumbsupnum || 0}}</span>
                </div>
                <div class="stat-item">
                  <svg class="stat-icon" viewBox="0 0 24 24" fill="currentColor">
                    <path d="M12 21.35l-1.45-1.32C5.4 15.36 2 12.28 2 8.5 2 5.42 4.42 3 7.5 3c1.74 0 3.41.81 4.5 2.09C13.09 3.81 14.76 3 16.5 3 19.58 3 22 5.42 22 8.5c0 3.78-3.4 6.86-8.55 11.54L12 21.35z"/>
                  </svg>
                  <span>{{item.storeupnum || 0}}</span>
                </div>
                <div class="stat-item">
                  <svg class="stat-icon" viewBox="0 0 24 24" fill="currentColor">
                    <path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm-2 15l-5-5 1.41-1.41L10 14.17l7.59-7.59L19 8l-9 9z"/>
                  </svg>
                  <span>{{item.clicknum || 0}}</span>
                </div>
              </div>

              <div class="product-tags">
                <el-tag v-if="item.shangpinfenlei" class="product-tag" size="small">{{item.shangpinfenlei}}</el-tag>
                <el-tag v-if="item.pinpai" class="product-tag" size="small" type="info">{{item.pinpai}}</el-tag>
              </div>
            </div>
          </div>
        </div>

        <!-- 空状态 -->
        <div v-else class="empty-state">
          <div class="empty-icon">📦</div>
          <h3 class="empty-title">暂无商品</h3>
          <p class="empty-desc">没有找到符合条件的商品，请尝试其他筛选条件</p>
          <el-button class="empty-btn" @click="resetFilters">重置筛选条件</el-button>
        </div>

        <!-- 分页 -->
        <el-pagination
            v-if="dataList.length > 0"
            background
            class="products-pagination"
            :layout="['prev', 'pager', 'next'].join()"
            :page-size="pageSize"
            :page-sizes="pageSizes"
            :total="total"
            @current-change="curChange"
            @size-change="sizeChange"
        ></el-pagination>
      </main>
    </div>

    <!-- 图片预览对话框 -->
    <el-dialog title="商品预览" :visible.sync="previewVisible" width="50%">
      <img :src="previewImg" alt="" class="preview-image">
    </el-dialog>
  </div>
</template>

<script>
export default {
  data() {
    return {
      selectIndex2: 0,
      selectOptionsList: [],
      layouts: '',
      swiperIndex: -1,
      baseUrl: '',
      breadcrumbItem: [
        {
          name: '商品信息'
        }
      ],
      formSearch: {
        shangpinmingcheng: '',
        shangpinfenlei: '',
        pinpai: '',
        price: '',
        pricestart: '',
        priceend: '',
      },
      fenlei: [],
      feileiColumn: '',
      dataList: [],
      total: 1,
      pageSize: 12,
      pageSizes: [12, 24, 36, 48],
      totalPage: 1,
      curFenlei: '全部',
      isPlain: false,
      indexQueryCondition: '',
      shangpinfenleiOptions: [],
      timeRange: [],
      centerType: false,
      previewImg: '',
      previewVisible: false,
      sortType: 'id',
      sortOrder: 'desc',
    }
  },
  created() {
    if(this.$route.query.centerType){
      this.centerType = true
    }
    this.baseUrl = this.$config.baseUrl;
    this.$http.get('option/shangpinfenlei/shangpinfenlei').then(res => {
      if (res.data.code == 0) {
        this.shangpinfenleiOptions = res.data.data;
        this.selectOptionsList.push({
          name: '商品分类',
          list: this.shangpinfenleiOptions,
          tableName: 'shangpinfenlei',
          check: -1
        })
      }
    });
    this.getFenlei();
    this.getList(1, '全部');
  },
  methods: {
    selectClick2(row,index) {
      row.check = index
      if(index == -1){
        this.formSearch[row.tableName] = ''
      } else {
        this.formSearch[row.tableName] = row.list[index]
      }
      this.getList()
    },
    add(path) {
      let query = {}
      if(this.centerType){
        query.centerType = 1
      }
      this.$router.push({path: path,query:query});
    },
    getFenlei() {
      this.$http.get('shangjia/list',{}).then(res => {
        if (res.data.code == 0) {
          this.fenlei = res.data.data.list
        }
      });
      this.feileiColumn = 'dianpuming'
    },
    getList(page, fenlei, ref = '') {
      if(fenlei == '全部') this.swiperIndex = -1;
      for(let i=0;i<this.fenlei.length;i++) {
        if(fenlei == this.fenlei[i][this.feileiColumn]) {
          this.swiperIndex = i;
          break;
        }
      }
      if(fenlei){
        this.curFenlei = fenlei;
      }
      let params = {page, limit: this.pageSize};
      let searchWhere = {};
      if (this.formSearch.shangpinmingcheng != '') searchWhere.shangpinmingcheng = '%' + this.formSearch.shangpinmingcheng + '%';
      if (this.formSearch.shangpinfenlei != '') searchWhere.shangpinfenlei = this.formSearch.shangpinfenlei;
      if (this.formSearch.pinpai != '') searchWhere.pinpai = '%' + this.formSearch.pinpai + '%';
      if(this.formSearch.pricestart!='' && this.formSearch.pricestart!=undefined ){
        searchWhere.pricestart = this.formSearch.pricestart
      }
      if(this.formSearch.priceend!='' && this.formSearch.priceend!=undefined){
        searchWhere.priceend = this.formSearch.priceend
      }
      if (this.curFenlei != '全部') searchWhere.dianpuming = this.curFenlei;
      let user = JSON.parse(localStorage.getItem('sessionForm'))
      if (this.sortType) searchWhere.sort = this.sortType
      if (this.sortOrder) searchWhere.order = this.sortOrder
      this.$http.get(`shangpinxinxi/${this.centerType?'page':'list'}`, {params: Object.assign(params, searchWhere)}).then(res => {
        if (res.data.code == 0) {
          this.dataList = res.data.data.list;
          this.total = Number(res.data.data.total);
          this.pageSize = Number(res.data.data.pageSize);
          this.totalPage = res.data.data.totalPage;

          this.pageSizes = [this.pageSize, this.pageSize*2, this.pageSize*3, this.pageSize*4];
        }
      });
    },
    sortClick(type){
      if(this.sortType==type){
        if(this.sortOrder == 'desc'){
          this.sortOrder = 'asc'
        }else{
          this.sortOrder = 'desc'
        }
      }else{
        this.sortType = type
        this.sortOrder = 'desc'
      }
      this.getList(1, '全部')
    },
    curChange(page) {
      this.getList(page,this.curFenlei);
    },
    prevClick(page) {
      this.getList(page,this.curFenlei);
    },
    sizeChange(size){
      this.pageSize = size
      this.getList(1,this.curFenlei);
    },
    nextClick(page) {
      this.getList(page,this.curFenlei);
    },
    imgPreView(url){
      this.previewImg = url
      this.previewVisible = true
    },
    toDetail(item) {
      let params = {
        id: item.id
      }
      if(this.centerType){
        params.centerType = 1
      }
      this.$router.push({path: '/index/shangpinxinxiDetail', query: params});
    },
    btnAuth(tableName,key){
      if(this.centerType){
        return this.isBackAuth(tableName,key)
      }else{
        return this.isAuth(tableName,key)
      }
    },
    backClick() {
      this.$router.push({path: '/index/center'});
    },
    resetFilters() {
      this.formSearch = {
        shangpinmingcheng: '',
        shangpinfenlei: '',
        pinpai: '',
        price: '',
        pricestart: '',
        priceend: '',
      };
      this.selectOptionsList.forEach(item => {
        item.check = -1;
      });
      this.curFenlei = '全部';
      this.swiperIndex = -1;
      this.getList(1, '全部');
    }
  }
}
</script>

<style scoped>
.ecommerce-products-container {
  min-height: 100vh;
  background: #f8f9fa;
  padding-bottom: 40px;
}

/* 面包屑导航 */
.breadcrumb-section {
  padding: 20px 12%;
  background: white;
  border-bottom: 1px solid #e8eaed;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.breadcrumb-nav {
  font-size: 14px;
}

.breadcrumb-item :deep(.el-breadcrumb__inner) {
  color: #666;
  font-weight: 400;
}

.breadcrumb-item :deep(.el-breadcrumb__inner:hover) {
  color: #667eea;
}

.breadcrumb-item :deep(.el-breadcrumb__inner.is-link) {
  font-weight: 500;
}

.breadcrumb-item:last-child :deep(.el-breadcrumb__inner) {
  color: #333;
  font-weight: 600;
}

.back-btn {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 6px 12px;
  border: 1px solid #e8eaed;
  border-radius: 6px;
  background: white;
  color: #666;
  font-size: 13px;
  transition: all 0.3s ease;
}

.back-btn:hover {
  border-color: #667eea;
  background: #f8f9ff;
  color: #667eea;
}

.back-btn svg {
  width: 16px;
  height: 16px;
}

/* 主内容区布局 */
.products-main {
  padding: 30px 12%;
  display: flex;
  gap: 30px;
}

/* 侧边栏 */
.products-sidebar {
  flex: 0 0 280px;
}

.sidebar-card {
  background: white;
  border-radius: 12px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
  padding: 24px;
  margin-bottom: 20px;
}

.sidebar-title {
  font-size: 18px;
  font-weight: 600;
  color: #333;
  margin: 0 0 20px;
  padding-bottom: 16px;
  border-bottom: 2px solid #f0f2f5;
}

/* 店铺筛选 */
.store-filter .filter-header {
  display: flex;
  align-items: center;
  gap: 10px;
  margin-bottom: 16px;
  color: #333;
  font-weight: 500;
}

.filter-icon {
  width: 20px;
  height: 20px;
  color: #667eea;
}

.store-list {
  max-height: 400px;
  overflow-y: auto;
}

.store-item {
  display: flex;
  align-items: center;
  padding: 12px;
  border-radius: 8px;
  cursor: pointer;
  transition: all 0.3s ease;
  margin-bottom: 8px;
  border: 1px solid transparent;
}

.store-item:hover {
  background: #f8f9ff;
  border-color: #e0e6ff;
}

.store-item.active {
  background: linear-gradient(135deg, rgba(102, 126, 234, 0.1) 0%, rgba(118, 75, 162, 0.1) 100%);
  border-color: #667eea;
}

.store-avatar {
  width: 40px;
  height: 40px;
  border-radius: 8px;
  background: #f0f2f5;
  display: flex;
  align-items: center;
  justify-content: center;
  margin-right: 12px;
  flex-shrink: 0;
  font-size: 20px;
  overflow: hidden;
}

.store-avatar img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.store-info {
  flex: 1;
  min-width: 0;
}

.store-name {
  font-weight: 500;
  color: #333;
  margin-bottom: 4px;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.store-count {
  font-size: 12px;
  color: #888;
}

.store-tag {
  font-size: 11px;
  color: #52c41a;
  background: rgba(82, 196, 26, 0.1);
  padding: 2px 6px;
  border-radius: 4px;
  display: inline-block;
}

.store-check {
  width: 20px;
  height: 20px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.check-circle {
  width: 12px;
  height: 12px;
  border: 2px solid #e8eaed;
  border-radius: 50%;
  transition: all 0.3s ease;
}

.store-item.active .check-circle {
  border-color: #667eea;
  background: #667eea;
}

/* 价格筛选 */
.price-filter {
  margin: 24px 0;
  padding-top: 24px;
  border-top: 1px solid #f0f2f5;
}

.filter-title {
  font-size: 15px;
  font-weight: 500;
  color: #333;
  margin-bottom: 12px;
}

.price-inputs {
  display: flex;
  align-items: center;
  gap: 10px;
  margin-bottom: 12px;
}

.price-input {
  flex: 1;
}

.price-input :deep(.el-input__inner) {
  height: 36px;
  line-height: 36px;
}

.price-line {
  color: #999;
  font-weight: 500;
}

.price-btn {
  width: 100%;
  padding: 10px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border: none;
  border-radius: 6px;
  font-weight: 500;
  transition: all 0.3s ease;
}

.price-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(102, 126, 234, 0.3);
}

/* 分类筛选 */
.category-filter {
  margin: 20px 0;
  padding-top: 20px;
  border-top: 1px solid #f0f2f5;
}

.category-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.category-tag {
  cursor: pointer;
  transition: all 0.3s ease;
  border-radius: 6px;
  padding: 6px 12px;
  background: #f8f9fa;
  border: 1px solid #e8eaed;
  color: #666;
}

.category-tag:hover {
  border-color: #667eea;
  color: #667eea;
  transform: translateY(-1px);
}

.category-tag.active {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border-color: transparent;
}

/* 购物提示 */
.sidebar-help {
  background: white;
  border-radius: 12px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
  padding: 24px;
}

.help-title {
  font-size: 16px;
  font-weight: 600;
  color: #333;
  margin-bottom: 16px;
}

.help-list {
  list-style: none;
  padding: 0;
  margin: 0;
}

.help-item {
  padding: 10px 0;
  color: #555;
  font-size: 14px;
  display: flex;
  align-items: center;
  gap: 10px;
  border-bottom: 1px dashed #f0f2f5;
}

.help-item:last-child {
  border-bottom: none;
}

/* 主内容区 */
.products-content {
  flex: 1;
}

/* 头部搜索和排序 */
.products-header {
  background: white;
  border-radius: 12px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
  padding: 24px;
  margin-bottom: 24px;
}

.search-section {
  display: flex;
  gap: 12px;
  margin-bottom: 20px;
  flex-wrap: wrap;
}

.search-box {
  flex: 1;
  min-width: 200px;
  position: relative;
}

.search-box :deep(.el-input__inner) {
  padding-left: 40px;
  height: 40px;
  border-radius: 8px;
  border: 1px solid #e8eaed;
}

.search-icon {
  position: absolute;
  left: 12px;
  top: 50%;
  transform: translateY(-50%);
  width: 20px;
  height: 20px;
  color: #999;
  z-index: 2;
}

.search-btn {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 0 20px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border: none;
  border-radius: 8px;
  font-weight: 500;
  height: 40px;
  transition: all 0.3s ease;
}

.search-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(102, 126, 234, 0.3);
}

.btn-icon {
  width: 18px;
  height: 18px;
}

.add-btn {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 0 20px;
  background: #1c6a6d;
  color: white;
  border: none;
  border-radius: 8px;
  font-weight: 500;
  height: 40px;
  transition: all 0.3s ease;
}

.add-btn:hover {
  background: #15595c;
  transform: translateY(-2px);
}

/* 排序区域 */
.sort-section {
  display: flex;
  align-items: center;
  justify-content: space-between;
  flex-wrap: wrap;
  gap: 16px;
}

.sort-options {
  display: flex;
  gap: 8px;
  flex-wrap: wrap;
}

.sort-btn {
  display: flex;
  align-items: center;
  gap: 4px;
  padding: 6px 16px;
  border: 1px solid #e8eaed;
  border-radius: 20px;
  background: white;
  color: #666;
  font-size: 14px;
  transition: all 0.3s ease;
}

.sort-btn:hover {
  border-color: #667eea;
  color: #667eea;
  transform: translateY(-1px);
}

.sort-btn.active {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border-color: transparent;
}

.sort-icon {
  width: 16px;
  height: 16px;
}

.result-info {
  font-size: 14px;
  color: #666;
}

.highlight {
  color: #667eea;
  font-weight: 600;
  font-size: 18px;
}

/* 商品网格 */
.products-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
  gap: 24px;
  margin-bottom: 40px;
}

.product-card {
  background: white;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
  transition: all 0.3s ease;
  cursor: pointer;
  position: relative;
}

.product-card:hover {
  transform: translateY(-8px);
  box-shadow: 0 12px 40px rgba(0, 0, 0, 0.1);
}

.product-badge {
  position: absolute;
  top: 12px;
  left: 12px;
  background: linear-gradient(135deg, #ff6b6b 0%, #ff4757 100%);
  color: white;
  padding: 4px 12px;
  border-radius: 4px;
  font-size: 12px;
  font-weight: 500;
  z-index: 2;
}

.product-image {
  position: relative;
  height: 200px;
  overflow: hidden;
}

.product-img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.5s ease;
}

.product-card:hover .product-img {
  transform: scale(1.05);
}

.product-actions {
  position: absolute;
  bottom: -50px;
  left: 0;
  right: 0;
  display: flex;
  justify-content: center;
  padding: 16px;
  background: rgba(0, 0, 0, 0.7);
  backdrop-filter: blur(10px);
  transition: bottom 0.3s ease;
}

.product-card:hover .product-actions {
  bottom: 0;
}

.quick-view {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 6px 16px;
  background: white;
  color: #333;
  border: none;
  border-radius: 6px;
  font-size: 13px;
  transition: all 0.3s ease;
}

.quick-view:hover {
  background: #667eea;
  color: white;
}

.quick-view svg {
  width: 16px;
  height: 16px;
}

.product-info {
  padding: 20px;
}

.product-title {
  font-size: 16px;
  font-weight: 600;
  color: #333;
  margin: 0 0 8px;
  line-height: 1.4;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.product-store {
  display: flex;
  align-items: center;
  gap: 6px;
  margin-bottom: 12px;
  font-size: 13px;
  color: #666;
}

.store-icon {
  width: 14px;
  height: 14px;
}

.product-price {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 16px;
}

.current-price {
  display: flex;
  align-items: baseline;
}

.price-symbol {
  font-size: 14px;
  color: #ff6b6b;
  font-weight: 500;
}

.price-number {
  font-size: 22px;
  color: #ff6b6b;
  font-weight: 600;
  margin-left: 2px;
}

.price-original {
  font-size: 13px;
  color: #999;
  text-decoration: line-through;
}

.product-stats {
  display: flex;
  align-items: center;
  gap: 16px;
  margin-bottom: 16px;
  padding-bottom: 16px;
  border-bottom: 1px solid #f0f2f5;
}

.stat-item {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 13px;
  color: #888;
}

.stat-icon {
  width: 14px;
  height: 14px;
  color: #999;
}

.product-tags {
  display: flex;
  gap: 6px;
  flex-wrap: wrap;
}

.product-tag {
  border-radius: 4px;
  font-size: 12px;
  height: 24px;
  line-height: 22px;
}

/* 空状态 */
.empty-state {
  background: white;
  border-radius: 12px;
  padding: 60px 40px;
  text-align: center;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
}

.empty-icon {
  font-size: 60px;
  margin-bottom: 20px;
}

.empty-title {
  font-size: 18px;
  font-weight: 600;
  color: #333;
  margin-bottom: 12px;
}

.empty-desc {
  color: #666;
  font-size: 14px;
  margin-bottom: 24px;
}

.empty-btn {
  padding: 10px 24px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border: none;
  border-radius: 6px;
  font-weight: 500;
  transition: all 0.3s ease;
}

.empty-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(102, 126, 234, 0.3);
}

/* 分页 */
.products-pagination {
  margin-top: 40px;
  text-align: center;
}

.products-pagination :deep(.el-pagination.is-background .btn-next),
.products-pagination :deep(.el-pagination.is-background .btn-prev),
.products-pagination :deep(.el-pagination.is-background .el-pager li) {
  background: white;
  border: 1px solid #e8eaed;
  border-radius: 6px;
  min-width: 36px;
  height: 36px;
  line-height: 36px;
}

.products-pagination :deep(.el-pagination.is-background .btn-next:hover),
.products-pagination :deep(.el-pagination.is-background .btn-prev:hover),
.products-pagination :deep(.el-pagination.is-background .el-pager li:hover) {
  color: #667eea;
  border-color: #667eea;
}

.products-pagination :deep(.el-pagination.is-background .el-pager li.active) {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border-color: transparent;
}

/* 预览图对话框 */
.preview-image {
  width: 100%;
  border-radius: 8px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
}

/* 响应式设计 */
@media (max-width: 1200px) {
  .products-main {
    padding: 20px 5%;
  }
}

@media (max-width: 992px) {
  .products-main {
    flex-direction: column;
  }

  .products-sidebar {
    flex: none;
    width: 100%;
  }

  .products-content {
    width: 100%;
  }
}

@media (max-width: 768px) {
  .breadcrumb-section {
    padding: 15px 5%;
    flex-direction: column;
    align-items: flex-start;
    gap: 12px;
  }

  .products-grid {
    grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
    gap: 16px;
  }

  .search-section {
    flex-direction: column;
  }

  .search-box {
    width: 100%;
  }

  .sort-section {
    flex-direction: column;
    align-items: flex-start;
  }
}
</style>
