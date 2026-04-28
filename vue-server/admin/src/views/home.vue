<template>
	<div class="screen">
	  <!-- 顶部 -->
	  <div class="header">
		<div>ECOMMERCE · DATA CENTER</div>
		<div class="title">个性化电子产品智能导购商城 · 实时数据可视化大屏</div>
		<div>{{ time }}</div>
	  </div>

	  <!-- 主体 -->
	  <div class="main">
		<!-- 左 -->
		<div class="panel left">
		  <div class="box glow">
			<h3>实时在线人数</h3>
			<div class="big">{{ online }}</div>
		  </div>

		  <div class="box">
			<h3>用户终端分布</h3>
			<div ref="deviceChart" class="chart"></div>
		  </div>

		  <div class="box">
			<h3>用户来源渠道</h3>
			<div ref="sourceChart" class="chart"></div>
		  </div>

		  <div class="box">
			<h3>新老用户占比</h3>
			<div ref="userTypeChart" class="chart"></div>
		  </div>
		</div>

		<!-- 中 -->
		<div class="panel center">
		  <div class="box large">
			<h3>实时成交金额趋势（近12时）</h3>
			<div ref="trendChart" class="chart-large"></div>
		  </div>

		  <div class="box stats">
			<div class="stat"><p>今日订单数</p><span>{{ todayOrders }}</span></div>
			<div class="stat"><p>成交订单</p><span>{{ successOrders }}</span></div>
			<div class="stat"><p>取消订单</p><span>{{ cancelOrders }}</span></div>
			<div class="stat"><p>退款订单</p><span>{{ refundOrders }}</span></div>
			<div class="stat"><p>支付转化率</p><span>{{ payRate }}%</span></div>
			<div class="stat"><p>客单价</p><span>￥{{ unitPrice }}</span></div>
		  </div>

		  <div class="box">
			<h3>各品类销量对比</h3>
			<div ref="categoryBarChart" class="chart"></div>
		  </div>
		</div>

		<!-- 右 -->
		<div class="panel right">
		  <div class="box">
			<h3>热销商品 TOP5</h3>
			<ul class="rank">
			  <li v-for="(g,i) in goods" :key="i">
				<b>{{ i+1 }}</b>
				<span>{{ g.name }}</span>
				<em>{{ g.count }}</em>
			  </li>
			</ul>
		  </div>

		  <div class="box">
			<h3>品类销售占比</h3>
			<div ref="categoryPieChart" class="chart"></div>
		  </div>

		  <div class="box">
			<h3>订单完成率</h3>
			<div ref="rateChart" class="chart"></div>
		  </div>

		  <div class="box">
			<h3>系统运行状态</h3>
			<ul class="sys">
			  <li>QPS：{{ qps }}</li>
			  <li>库存预警：{{ stockWarn }}</li>
			  <li>异常订单：{{ abnormalOrders }}</li>
			  <li>秒杀订单：{{ spikeOrders }}</li>
			</ul>
		  </div>
		</div>
	  </div>

	  <!-- 底部 -->
	  <div class="footer">
		<div class="footer-title">实时订单 & 行为日志</div>
		<ul class="logs">
		  <li v-for="(l,i) in logs" :key="i">{{ l }}</li>
		</ul>
	  </div>
	</div>
  </template>

  <script>
  import * as echarts from "echarts";

  export default {
	name: "Home",
	data() {
	  return {
		time: "",
		online: 0,
		todayOrders: 0,
		successOrders: 0,
		cancelOrders: 0,
		refundOrders: 0,
		payRate: 0,
		unitPrice: 0,
		qps: 0,
		stockWarn: 0,
		abnormalOrders: 0,
		spikeOrders: 0,
		goods: [],
		logs: [],
		trendData: [],
		charts: {}
	  };
	},
	mounted() {
	  this.init();
	  setInterval(this.refreshData, 3000);
	  setInterval(this.updateTime, 1000);
	},
	methods: {
	  r(min, max) {
		return Math.floor(Math.random() * (max - min + 1)) + min;
	  },
	  updateTime() {
		this.time = new Date().toLocaleString();
	  },
	  init() {
		this.updateTime();
		this.initCharts();
		this.refreshData();
	  },
	  refreshData() {
		this.online = this.r(2000, 8000);
		this.todayOrders = this.r(8000, 30000);
		this.successOrders = this.r(6000, this.todayOrders);
		this.cancelOrders = this.r(300, 2000);
		this.refundOrders = this.r(200, 1500);
		this.payRate = this.r(70, 96);
		this.unitPrice = this.r(80, 600);

		this.qps = this.r(500, 3000);
		this.stockWarn = this.r(5, 80);
		this.abnormalOrders = this.r(10, 200);
		this.spikeOrders = this.r(500, 5000);

		this.goods = ["手机","耳机","手表","平板","电脑"]
		  .map(n => ({ name: n, count: this.r(1000, 15000) }));

		this.logs.unshift(
		  `订单${this.r(1000000,9999999)} 支付成功 ￥${this.r(50,8000)}`
		);
		if (this.logs.length > 12) this.logs.pop();

		this.updateCharts();
	  },
	  initCharts() {
		this.charts.device = echarts.init(this.$refs.deviceChart);
		this.charts.source = echarts.init(this.$refs.sourceChart);
		this.charts.userType = echarts.init(this.$refs.userTypeChart);
		this.charts.trend = echarts.init(this.$refs.trendChart);
		this.charts.categoryBar = echarts.init(this.$refs.categoryBarChart);
		this.charts.categoryPie = echarts.init(this.$refs.categoryPieChart);
		this.charts.rate = echarts.init(this.$refs.rateChart);

		this.trendData = new Array(12).fill(0).map(() => this.r(500, 3000));
		this.updateCharts();
	  },
	  updateCharts() {
		this.trendData.shift();
		this.trendData.push(this.r(800, 5000));

		this.charts.device.setOption({
		  series: [{
			type: "pie",
			radius: ["40%", "70%"],
			data: [
			  { value: this.r(40,60), name: "移动端" },
			  { value: this.r(20,40), name: "PC端" },
			  { value: this.r(5,15), name: "小程序" }
			]
		  }]
		});

		this.charts.source.setOption({
		  xAxis: { type: "category", data: ["搜索","广告","推荐","直接访问"] },
		  yAxis: { type: "value" },
		  series: [{
			type: "bar",
			data: Array.from({length:4},()=>this.r(2000,10000))
		  }]
		});

		this.charts.userType.setOption({
		  series: [{
			type: "pie",
			radius: "70%",
			data: [
			  { value: this.r(30,50), name: "新用户" },
			  { value: this.r(50,70), name: "老用户" }
			]
		  }]
		});

		this.charts.trend.setOption({
		  xAxis: { type: "category", data: this.trendData.map((_,i)=>i+1) },
		  yAxis: { type: "value" },
		  series: [{
			type: "line",
			smooth: true,
			areaStyle: {},
			data: this.trendData
		  }]
		});

		this.charts.categoryBar.setOption({
		  xAxis: { type: "category", data: ["数码","家电","服饰","美妆","其他"] },
		  yAxis: { type: "value" },
		  series: [{
			type: "bar",
			data: Array.from({length:5},()=>this.r(2000,15000))
		  }]
		});

		this.charts.categoryPie.setOption({
		  series: [{
			type: "pie",
			radius: "70%",
			data: [
			  { value: this.r(20,40), name: "数码" },
			  { value: this.r(15,30), name: "家电" },
			  { value: this.r(10,25), name: "服饰" },
			  { value: this.r(5,15), name: "其他" }
			]
		  }]
		});

		this.charts.rate.setOption({
		  series: [{
			type: "gauge",
			progress: { show: true },
			detail: { formatter: "{value}%" },
			data: [{ value: this.payRate }]
		  }]
		});
	  }
	}
  };
  </script>

  <style scoped>
  .screen {
	height: 100vh;
	background: radial-gradient(circle, #081c33, #020912);
	color: #e8f7ff;
  }
  .header {
	height: 60px;
	display: flex;
	justify-content: space-between;
	padding: 0 30px;
	border-bottom: 1px solid rgba(0,255,255,.2);
  }
  .title {
	font-size: 22px;
	color: #4fdfff;
	font-weight: bold;
  }
  .main {
	display: flex;
	height: calc(100% - 160px);
  }
  .panel { padding: 10px; }
  .left,.right { width: 25%; }
  .center { width: 50%; }
  .box {
	background: rgba(10,40,80,.6);
	border: 1px solid rgba(0,180,255,.3);
	border-radius: 8px;
	padding: 10px;
	margin-bottom: 10px;
  }
  .glow { box-shadow: 0 0 20px rgba(0,255,255,.4); }
  .big { font-size: 48px; text-align: center; color: #00ffff; }
  .chart { height: 200px; }
  .chart-large { height: 300px; }
  .large { height: 360px; }
  .stats {
	display: flex;
	flex-wrap: wrap;
  }
  .stat {
	width: 33%;
	text-align: center;
  }
  .stat span { font-size: 22px; color: #00eaff; }
  .rank li {
	display: flex;
	justify-content: space-between;
  }
  .footer {
	height: 100px;
	border-top: 1px solid rgba(0,255,255,.2);
	padding: 10px 30px;
  }
  .logs {
	height: 60px;
	overflow: hidden;
  }
  </style>
