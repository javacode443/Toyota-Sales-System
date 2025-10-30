const config = {
    get() {
        return {
            url : process.env.VUE_APP_BASE_API_URL + process.env.VUE_APP_BASE_API + '/',
            name: process.env.VUE_APP_BASE_API,
			menuList:[
				{
					name: '汽车资讯',
					icon: 'icon-common22',
					child:[
						{
							name:'促销活动',
							url:'/index/newsList'
						},
					]
				},
				{
					name: '汽车信息管理',
					icon: 'icon-common49',
					child:[
						{
							name:'汽车信息',
							url:'/index/qichexinxiList'
						},
					]
				},
			]
        }
    },
    getProjectName(){
        return {
            projectName: "唐山驰风丰田4s店卖各种各样的丰田汽车"
        } 
    }
}
export default config
