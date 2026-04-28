<template>
	<div class="ecommerce-sidebar-modern" :class="{'sidebar-collapsed': isCollapse}">
		<el-scrollbar :wrap-class="isCollapse ? 'sidebar-wrapper collapsed' : 'sidebar-wrapper expanded'">
			
			<!-- 电商风格用户区域 -->
			<div class="modern-user-section">
				<div class="user-avatar-wrapper">
					<el-avatar 
						:size="isCollapse ? 50 : 90" 
						:src="avatar ? $base.url + avatar : require('@/assets/img/avator.png')"
						class="avatar-glow"
					></el-avatar>
					<div v-if="!isCollapse" class="user-status-indicator active"></div>
				</div>
				<div class="user-info" v-if="!isCollapse">
					<div class="user-name">{{$storage.get('adminName')}}</div>
					<div class="user-role">{{role || '管理员'}}</div>
					<div class="user-welcome">欢迎回来！</div>
				</div>
			</div>

			<!-- 快速操作按钮 -->
			<div class="quick-actions" v-if="!isCollapse">
				<div class="action-btn" @click="menuHandler('')">
					<i class="el-icon-s-home"></i>
					<span>控制台</span>
				</div>
			</div>

			<!-- 主菜单区域 -->
			<div class="menu-container">
				<el-menu 
					:default-active="activeMenu" 
					:unique-opened="true"
					class="modern-ecommerce-menu"
					:collapse="isCollapse"
					:collapse-transition="false"
					background-color="transparent"
					text-color="#a0a7c2"
					active-text-color="#ffffff">
					
					<!-- 首页菜单项 -->
					<el-menu-item index="/" @click="menuHandler('')" class="modern-menu-item">
						<i class="el-icon-s-home"></i>
						<span slot="title">仪表盘</span>
						<div class="menu-item-hover"></div>
					</el-menu-item>
					
					<!-- 个人中心菜单项 -->
					<el-submenu index="1" class="modern-submenu">
						<template slot="title">
							<div class="menu-title-content">
								<i class="el-icon-user-solid"></i>
								<span>个人中心</span>
							</div>
							<i class="submenu-arrow el-icon-arrow-down"></i>
						</template>
						<el-menu-item index="/updatePassword" @click="menuHandler('updatePassword')" class="modern-submenu-item">
							<div class="submenu-dot"></div>
							<span>修改密码</span>
						</el-menu-item>
						<el-menu-item index="/center" @click="menuHandler('center')" class="modern-submenu-item">
							<div class="submenu-dot"></div>
							<span>个人信息</span>
						</el-menu-item>
					</el-submenu>
					
					<!-- 动态菜单项 -->
					<template v-for="(menu,index) in menuList.backMenu">
						<el-submenu 
							v-if="menu.child.length > 1 || !verticalIsMultiple" 
							:index="index+2+''"
							:key="'submenu-'+index"
							class="modern-submenu">
							<template slot="title">
								<div class="menu-title-content">
									<i :class="['el-icon', icons[index]]"></i>
									<span>{{menu.menu + (verticalFlag ? '管理' : '')}}</span>
								</div>
								<i class="submenu-arrow el-icon-arrow-down"></i>
							</template>
							<el-menu-item 
								v-for="(child,sort) in menu.child" 
								:key="sort" 
								:index="'/'+child.tableName" 
								@click="menuHandler(child.tableName)"
								class="modern-submenu-item">
								<div class="submenu-dot"></div>
								<span>{{ child.menu }}</span>
							</el-menu-item>
						</el-submenu>
						
						<el-menu-item 
							v-else
							:key="'menu-'+index"
							:index="'/'+menu.child[0].tableName" 
							@click="menuHandler(menu.child[0].tableName)"
							class="modern-menu-item">
							<i :class="['el-icon', icons[index]]"></i>
							<span slot="title">{{menu.child[0].menu + (verticalFlag ? '管理' : '')}}</span>
							<div class="menu-item-hover"></div>
						</el-menu-item>
					</template>
				</el-menu>
			</div>

			<!-- 折叠按钮
			<div class="collapse-section" @click="collapse">
				<div class="collapse-btn">
					<i :class="isCollapse ? 'el-icon-s-unfold' : 'el-icon-s-fold'"></i>
					<span v-if="!isCollapse">收起菜单</span>
				</div>
			</div> -->
		</el-scrollbar>
	</div>
</template>

<script>
import menu from '@/utils/menu'
export default {
	data() {
		return {
			menuList: [],
			dynamicMenuRoutes: [],
			role: '',
			user: null,
			avatar: '',
			icons: [
				'el-icon-s-goods',
				'el-icon-s-order',
				'el-icon-s-shop',
				'el-icon-s-marketing',
				'el-icon-s-finance',
				'el-icon-s-data',
				'el-icon-s-opportunity',
				'el-icon-s-management',
				'el-icon-s-ticket',
				'el-icon-s-release',
				'el-icon-s-custom',
				'el-icon-s-check',
				'el-icon-s-grid',
				'el-icon-s-flag',
				'el-icon-s-comment',
				'el-icon-s-claim',
				'el-icon-s-promotion',
				'el-icon-s-operation',
				'el-icon-s-platform',
				'el-icon-s-cooperation'
			],
			verticalFlag: false,
			isCollapse: false,
			verticalIsMultiple: true,
		}
	},
	computed: {
		activeMenu() {
			const route = this.$route
			const { meta, path } = route
			if (meta.activeMenu) {
				return meta.activeMenu
			}
			return path
		}
	},
	watch: {
		avatar() {
			this.$forceUpdate()
		}
	},
	mounted() {
		const menus = menu.list()
		if(menus) {
			this.menuList = menus
		} else {
			let params = {
				page: 1,
				limit: 1,
				sort: 'id',
			}
			
			this.$http({
				url: "menu/list",
				method: "get",
				params: params
			}).then(({ data }) => {
				if (data && data.code === 0) {
					this.menuList = JSON.parse(data.data.list[0].menujson);
					this.$storage.set("menus", this.menuList);
				}
			})
		}
		this.role = this.$storage.get('role')
		
		for(let i=0;i<this.menuList.length;i++) {
			if(this.menuList[i].roleName == this.role) {
				this.menuList = this.menuList[i];
				break;
			}
		}
	},
	created() {
		this.icons.sort(() => (0.5-Math.random()))
	},
	methods: {
		collapse() {
			this.isCollapse = !this.isCollapse
			this.$emit('oncollapsechange', this.isCollapse)
		},
		menuHandler(name) {
			let router = this.$router
			name = '/'+name
			router.push(name)
		}
	}
}
</script>

<style lang="scss" scoped>
.ecommerce-sidebar-modern {
	height: 100%;
	background: linear-gradient(180deg, #1a1e2c 0%, #232739 100%);
	transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
	position: relative;
	box-shadow: 5px 0 25px rgba(0, 0, 0, 0.15);
	
	&::before {
		content: '';
		position: absolute;
		top: 0;
		right: 0;
		width: 3px;
		height: 100%;
		background: linear-gradient(180deg, #ff6b6b, #4ecdc4, #45b7d1);
		opacity: 0.6;
	}
	
	&.sidebar-collapsed {
		width: 80px;
		
		&::before {
			opacity: 0.3;
		}
	}
	
	.sidebar-wrapper {
		height: 100%;
		
		&.expanded {
			width: 260px;
		}
		
		&.collapsed {
			width: 80px;
		}
	}
	
	.modern-user-section {
		padding: 30px 20px 25px;
		text-align: center;
		border-bottom: 1px solid rgba(255, 255, 255, 0.05);
		transition: all 0.4s;
		
		.user-avatar-wrapper {
			position: relative;
			display: inline-block;
			margin-bottom: 15px;
			
			.avatar-glow {
				border: 3px solid rgba(74, 144, 226, 0.2);
				box-shadow: 0 0 20px rgba(74, 144, 226, 0.4);
				transition: all 0.3s;
				
				&:hover {
					transform: scale(1.05);
					box-shadow: 0 0 30px rgba(74, 144, 226, 0.6);
				}
			}
			
			.user-status-indicator {
				position: absolute;
				bottom: 5px;
				right: 5px;
				width: 12px;
				height: 12px;
				border-radius: 50%;
				border: 2px solid #1a1e2c;
				
				&.active {
					background-color: #4cd964;
				}
			}
		}
		
		.user-info {
			color: #ffffff;
			transition: opacity 0.3s;
			
			.user-name {
				font-size: 18px;
				font-weight: 600;
				margin-bottom: 5px;
				background: linear-gradient(90deg, #ff9a9e, #fad0c4);
				-webkit-background-clip: text;
				-webkit-text-fill-color: transparent;
			}
			
			.user-role {
				font-size: 12px;
				color: #6c7293;
				background: rgba(108, 114, 147, 0.1);
				padding: 3px 10px;
				border-radius: 10px;
				display: inline-block;
				margin-bottom: 8px;
			}
			
			.user-welcome {
				font-size: 12px;
				color: #8a8fb9;
			}
		}
	}
	
	.quick-actions {
		padding: 0 20px 20px;
		
		.action-btn {
			display: flex;
			align-items: center;
			justify-content: center;
			background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
			color: white;
			padding: 12px 20px;
			border-radius: 12px;
			cursor: pointer;
			transition: all 0.3s;
			font-weight: 500;
			box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
			
			&:hover {
				transform: translateY(-2px);
				box-shadow: 0 6px 20px rgba(102, 126, 234, 0.6);
			}
			
			i {
				margin-right: 8px;
				font-size: 18px;
			}
		}
	}
	
	.menu-container {
		padding: 15px 0;
	}
	
	.modern-ecommerce-menu {
		border-right: none;
		background-color: transparent !important;
		
		&:not(.el-menu--collapse) {
			width: 260px;
		}
		
		.el-menu-item, .el-submenu__title {
			height: 50px;
			line-height: 50px;
			transition: all 0.3s;
			position: relative;
			overflow: hidden;
			margin: 5px 15px;
			border-radius: 10px;
			
			&:hover {
				background: linear-gradient(90deg, rgba(74, 144, 226, 0.15) 0%, rgba(74, 144, 226, 0.05) 100%) !important;
				color: #ffffff !important;
				transform: translateX(5px);
				
				.menu-item-hover {
					width: 100%;
				}
				
				.submenu-arrow {
					color: #ffffff;
				}
			}
			
			i:first-child {
				color: inherit;
				margin-right: 12px;
				font-size: 18px;
				width: 24px;
				text-align: center;
			}
		}
		
		.modern-menu-item {
			&.is-active {
				background: linear-gradient(90deg, rgba(74, 144, 226, 0.3) 0%, rgba(74, 144, 226, 0.1) 100%) !important;
				color: #ffffff !important;
				box-shadow: 0 4px 12px rgba(74, 144, 226, 0.2);
				
				&::before {
					content: '';
					position: absolute;
					left: 0;
					top: 50%;
					transform: translateY(-50%);
					width: 4px;
					height: 20px;
					background: linear-gradient(180deg, #4a90e2, #63b3ed);
					border-radius: 0 2px 2px 0;
				}
			}
			
			.menu-item-hover {
				position: absolute;
				bottom: 0;
				left: 0;
				width: 0;
				height: 2px;
				background: linear-gradient(90deg, #4a90e2, #63b3ed);
				transition: width 0.3s;
			}
		}
		
		.modern-submenu {
			.menu-title-content {
				display: flex;
				align-items: center;
			}
			
			.submenu-arrow {
				position: absolute;
				right: 20px;
				top: 50%;
				transform: translateY(-50%);
				color: #6c7293;
				transition: all 0.3s;
			}
			
			&.is-opened {
				.submenu-arrow {
					transform: translateY(-50%) rotate(180deg);
					color: #ffffff;
				}
			}
			
			.el-menu {
				background-color: rgba(26, 30, 44, 0.9) !important;
				padding-left: 20px;
				
				.modern-submenu-item {
					height: 42px;
					line-height: 42px;
					margin: 2px 0;
					border-radius: 8px;
					
					&:hover {
						background-color: rgba(74, 144, 226, 0.2) !important;
						transform: translateX(5px);
						
						.submenu-dot {
							background-color: #4a90e2;
							transform: scale(1.2);
						}
					}
					
					&.is-active {
						background-color: rgba(74, 144, 226, 0.25) !important;
						color: #ffffff;
						
						.submenu-dot {
							background-color: #ffffff;
						}
					}
					
					.submenu-dot {
						display: inline-block;
						width: 6px;
						height: 6px;
						border-radius: 50%;
						background-color: #6c7293;
						margin-right: 12px;
						transition: all 0.3s;
					}
				}
			}
		}
	}
	
	.collapse-section {
		padding: 20px;
		border-top: 1px solid rgba(255, 255, 255, 0.05);
		position: absolute;
		bottom: 0;
		width: 100%;
		box-sizing: border-box;
		
		.collapse-btn {
			display: flex;
			align-items: center;
			justify-content: center;
			background: rgba(108, 114, 147, 0.1);
			color: #8a8fb9;
			padding: 12px;
			border-radius: 10px;
			cursor: pointer;
			transition: all 0.3s;
			
			&:hover {
				background: rgba(74, 144, 226, 0.2);
				color: #ffffff;
				transform: translateY(-2px);
				box-shadow: 0 4px 12px rgba(74, 144, 226, 0.2);
			}
			
			i {
				font-size: 18px;
				margin-right: 8px;
			}
			
			span {
				font-size: 14px;
				font-weight: 500;
			}
		}
	}
}

// 滚动条样式优化
::v-deep .el-scrollbar__wrap {
	overflow-x: hidden;
}

::v-deep .el-scrollbar__thumb {
	background-color: rgba(74, 144, 226, 0.5);
	
	&:hover {
		background-color: rgba(74, 144, 226, 0.8);
	}
}

::v-deep .el-menu--collapse {
	.modern-submenu, .modern-menu-item {
		text-align: center;
		padding-left: 0 !important;
		
		i:first-child {
			margin-right: 0;
			font-size: 20px;
		}
	}
}
</style>