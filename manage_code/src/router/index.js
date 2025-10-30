	import {
		createRouter,
		createWebHashHistory
	} from 'vue-router'
	import news from '@/views/news/list'
	import yuyueshijia from '@/views/yuyueshijia/list'
	import kehu from '@/views/kehu/list'
	import xiaoshourenyuan from '@/views/xiaoshourenyuan/list'
	import xiaoshoudingdan from '@/views/xiaoshoudingdan/list'
	import discussqichexinxi from '@/views/discussqichexinxi/list'
	import qichexinxi from '@/views/qichexinxi/list'
	import config from '@/views/config/list'
	import qicheleixing from '@/views/qicheleixing/list'
	import xiaoshourenyuanRegister from '@/views/xiaoshourenyuan/register'
	import xiaoshourenyuanCenter from '@/views/xiaoshourenyuan/center'

export const routes = [{
		path: '/login',
		name: 'login',
		component: () => import('../views/login.vue')
	},{
		path: '/',
		name: '首页',
		component: () => import('../views/index'),
		children: [{
			path: '/',
			name: '首页',
			component: () => import('../views/HomeView.vue'),
			meta: {
				affix: true
			}
		}, {
			path: '/updatepassword',
			name: '修改密码',
			component: () => import('../views/updatepassword.vue')
		}
		
		,{
			path: '/xiaoshourenyuanCenter',
			name: '销售人员个人中心',
			component: xiaoshourenyuanCenter
		}
		,{
			path: '/news',
			name: '促销活动',
			component: news
		}
		,{
			path: '/yuyueshijia',
			name: '预约试驾',
			component: yuyueshijia
		}
		,{
			path: '/kehu',
			name: '客户',
			component: kehu
		}
		,{
			path: '/xiaoshourenyuan',
			name: '销售人员',
			component: xiaoshourenyuan
		}
		,{
			path: '/xiaoshoudingdan',
			name: '销售订单',
			component: xiaoshoudingdan
		}
		,{
			path: '/discussqichexinxi',
			name: '汽车信息评论',
			component: discussqichexinxi
		}
		,{
			path: '/qichexinxi',
			name: '汽车信息',
			component: qichexinxi
		}
		,{
			path: '/config',
			name: '轮播图',
			component: config
		}
		,{
			path: '/qicheleixing',
			name: '汽车类型',
			component: qicheleixing
		}
		]
	},
	{
		path: '/xiaoshourenyuanRegister',
		name: '销售人员注册',
		component: xiaoshourenyuanRegister
	},
]

const router = createRouter({
	history: createWebHashHistory(process.env.BASE_URL),
	routes
})

export default router
