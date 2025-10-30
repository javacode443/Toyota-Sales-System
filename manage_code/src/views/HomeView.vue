<template>
	<div class="home_view">
		<div class="projectTitle">欢迎使用 {{projectName}}</div>
		<div class="count_list">
			<el-collapse-transition v-if="btnAuth('xiaoshoudingdan','首页总数')">
				<el-card v-show="countTypeList.closexiaoshoudingdanCountType" class="card_view">
					<template #header>
						<div class="index_card_head">
							<div class="card_head_title">
								销售订单
							</div>
							<div class="card_head_right">
								<el-icon @click="countTypeClick('hiddenxiaoshoudingdanCountType')" class="showIcons"
									:class="countTypeList.hiddenxiaoshoudingdanCountType?'showIcons1':''">
									<ArrowUpBold />
								</el-icon>
								<el-icon @click="countTypeClick('closexiaoshoudingdanCountType')" class="closeIcons">
									<CloseBold />
								</el-icon>
							</div>
							
						</div>
					</template>
					<el-collapse-transition>
						<div class="count_item" v-show="countTypeList.hiddenxiaoshoudingdanCountType">
							<div class="count_title">销售订单总数</div>
							<div class="count_num">{{xiaoshoudingdanCount}}</div>
						</div>
					</el-collapse-transition>
				</el-card>
			</el-collapse-transition>
		</div>
		<div class="card_list">
			<el-collapse-transition v-if="btnAuth('xiaoshoudingdan','首页统计')">
				<el-card v-show="cardTypeList.closexiaoshoudingdanChartType1" class="card_view">
					<template #header>
						<div class="index_card_head">
							<div class="card_head_title">
								销售订单
							</div>
							<div class="card_head_right">
								<el-icon @click="cardTypeClick('hiddenxiaoshoudingdanChartType1')" class="showIcons"
									:class="cardTypeList.hiddenxiaoshoudingdanChartType1?'showIcons1':''">
									<ArrowUpBold />
								</el-icon>
								<el-icon @click="cardTypeClick('closexiaoshoudingdanChartType1')" class="closeIcons">
									<CloseBold />
								</el-icon>
							</div>
						</div>
					</template>
					<el-collapse-transition>
						<div class="card_item" v-show="cardTypeList.hiddenxiaoshoudingdanChartType1">
							<div id="xiaoshoudingdanshuliangEchart1" style="width: 100%;height: 400px;"></div>
						</div>
					</el-collapse-transition>
				</el-card>
			</el-collapse-transition>
			<el-collapse-transition v-if="btnAuth('xiaoshoudingdan','首页统计')">
				<el-card v-show="cardTypeList.closexiaoshoudingdanChartType2" class="card_view">
					<template #header>
						<div class="index_card_head">
							<div class="card_head_title">
								销售订单
							</div>
							<div class="card_head_right">
								<el-icon @click="cardTypeClick('hiddenxiaoshoudingdanChartType2')" class="showIcons"
									:class="cardTypeList.hiddenxiaoshoudingdanChartType2?'showIcons1':''">
									<ArrowUpBold />
								</el-icon>
								<el-icon @click="cardTypeClick('closexiaoshoudingdanChartType2')" class="closeIcons">
									<CloseBold />
								</el-icon>
							</div>
						</div>
					</template>
					<el-collapse-transition>
						<div class="card_item" v-show="cardTypeList.hiddenxiaoshoudingdanChartType2">
							<div id="xiaoshoudingdanshuliangEchart2" style="width: 100%;height: 400px;"></div>
						</div>
					</el-collapse-transition>
				</el-card>
			</el-collapse-transition>
		</div>
	</div>
</template>

<script setup>
	import {
		inject,
		nextTick,
		ref,
		getCurrentInstance
	} from 'vue';
	const context = getCurrentInstance()?.appContext.config.globalProperties;
	const projectName = context.$project.projectName
	const countTypeList = ref({
	})
	const getCountList=()=>{
		countTypeList.value.closexiaoshoudingdanCountType = true
		countTypeList.value.hiddenxiaoshoudingdanCountType = true
		if(btnAuth('xiaoshoudingdan','首页总数')){
			getxiaoshoudingdanCount()
		}
	}
	const xiaoshoudingdanCount = ref(0)
	const getxiaoshoudingdanCount = () => {
		context?.$http({
			url:'xiaoshoudingdan/count',
			method: 'get'
		}).then(res=>{
			xiaoshoudingdanCount.value = res.data.data
		})
	}
	const countTypeClick = (e) => {
		countTypeList.value[e] = !countTypeList.value[e]
	}
	const init=()=>{
		getCountList()
		getCardList()
	}
	//权限验证
	const btnAuth = (e,a)=>{
		return context?.$toolUtil.isAuth(e,a)
	}
	let echarts = inject("echarts")
	const cardTypeClick = (e) =>{
		cardTypeList.value[e] = !cardTypeList.value[e]
		setTimeout(()=>{
			getCardList()
		},1000)
	}
	const cardTypeList = ref({
		closexiaoshoudingdanChartType1: true,
		hiddenxiaoshoudingdanChartType1: true,
		closexiaoshoudingdanChartType2: true,
		hiddenxiaoshoudingdanChartType2: true,
	})
	const getCardList = () => {
		if(btnAuth('xiaoshoudingdan','首页统计')){
			getxiaoshoudingdanChart1()
		}
		if(btnAuth('xiaoshoudingdan','首页统计')){
			getxiaoshoudingdanChart2()
		}
	}
	const getxiaoshoudingdanChart1 = () => {
		nextTick(()=>{
			var shuliangEchart1 = echarts.init(document.getElementById("xiaoshoudingdanshuliangEchart1"),'macarons');
			context?.$http({
				url: `xiaoshoudingdan/value/xiaoshoushijian/shuliang/月`,
				method: "get",
			}).then(obj=>{
				let res = obj.data.data
				let xAxis = [];
				let yAxis = [];
				let pArray = []
				for(let i=0;i<res.length;i++){
				    xAxis.push(res[i].xiaoshoushijian);
				    yAxis.push(parseFloat((res[i].total)));
				    pArray.push({
				        value: parseFloat((res[i].total)),
				        name: res[i].xiaoshoushijian
				    })
				}
				var option = {};
                option = {
                    title: {
                        text: '月销售统计',
                        left: 'center'
                    },
                    tooltip: {
                      trigger: 'item',
                      formatter: '{b} : {c}'
                    },
                    xAxis: {
                        type: 'category',
                        data: xAxis,
                        axisLabel: {
                            rotate: 40
                        }
                    },
                    yAxis: {
                        type: 'value'
                    },
                    series: [{
                        data: yAxis,
                        type: 'bar'
                    }]
                };
				shuliangEchart1.clear()
				// 使用刚指定的配置项和数据显示图表。
				shuliangEchart1.setOption(option);
				//根据窗口的大小变动图表
				shuliangEchart1.resize();
			})
		})
	}
	const getxiaoshoudingdanChart2 = () => {
		nextTick(()=>{
			var shuliangEchart2 = echarts.init(document.getElementById("xiaoshoudingdanshuliangEchart2"),'macarons');
			context?.$http({
				url: `xiaoshoudingdan/value/xiaoshouzhanghao/shuliang`,
				method: "get",
			}).then(obj=>{
				let res = obj.data.data
				let xAxis = [];
				let yAxis = [];
				let pArray = []
				for(let i=0;i<res.length;i++){
				    xAxis.push(res[i].xiaoshouzhanghao);
				    yAxis.push(parseFloat((res[i].total)));
				    pArray.push({
				        value: parseFloat((res[i].total)),
				        name: res[i].xiaoshouzhanghao
				    })
				}
				var option = {};
				option = {
				    title: {
				        text: '销售量统计',
				        left: 'center'
				    },
				    tooltip: {
				      trigger: 'item',
				      formatter: '{b} : {c}'
				    },
				    xAxis: {
				        type: 'category',
				        boundaryGap: false,
				        data: xAxis
				    },
				    yAxis: {
				        type: 'value'
				    },
				    series: [{
				        data: yAxis,
				        type: 'line',
                    }]
                };
				// 使用刚指定的配置项和数据显示图表。
				shuliangEchart2.clear()
				shuliangEchart2.setOption(option);
				//根据窗口的大小变动图表
				shuliangEchart2.resize();
			})
		})
	}
	init()
</script>
<style lang="scss">
	.projectTitle{
		padding: 0 0 20px;
		font-weight: bold;
		display: flex;
		width: 100%;
		font-size: 30px;
		justify-content: center;
		align-items: center;
		height: 50%;
	}

	.showIcons {
		transition: transform 0.3s;
		margin-right: 10px;
	}

	.showIcons1 {
		transform: rotate(-180deg);
	}
	
	// 总数盒子
	.count_list{
		padding: 0 0 20px;
		display: flex;
		width: 100%;
		justify-content: center;
		align-items: flex-start;
		flex-wrap: wrap;
		// 总数card
		.card_view {
			border: 1px solid #e4e7ed;
			box-shadow: 0px 0px 12px rgba(0,0,0,.12);
			padding: 0 0 50px;
			margin: 0 10px 10px;
			flex: 1;
			background: rgba(0,123,213,1);
			width: 100%;
			position: relative;
			box-sizing: border-box;
			height: auto;
			// card头部
			.el-card__header {
				border: 1px solid #e4e7ed;
				padding: 10px;
				left: 0;
				bottom: 0;
				width: 100%;
				border-width: 1px 0 0;
				position: absolute;
				// 头部盒子
				.index_card_head {
					display: flex;
					width: 100%;
					justify-content: space-between;
					align-items: center;
					// 标题
					.card_head_title {
						color: #fff;
						font-size: 14px;
					}
					// 按钮盒子
					.card_head_right {
						display: flex;
						align-items: center;
						// 按钮
						.el-icon {
							cursor: pointer;
							color: #fff;
							font-size: 20px;
						}
					}
				}
			}
			// body
			.el-card__body {
				padding: 0;
				// body盒子
				.count_item{
					padding: 30px;
					display: flex;
					align-items: center;
					text-align: center;
					// 总数标题
					.count_title{
						padding: 0 10px 0 0;
						color: #fff;
						font-weight: bold;
						font-size: 20px;
						line-height: 3;
					}
					// 总数数字
					.count_num{
						color: #fff;
						font-weight: bold;
						font-size: 24px;
						line-height: 3;
					}
				}
			}
		}
	}
	// 首页盒子
	.home_view {
		padding: 30px 0;
		background: url(http://clfile.zggen.cn/20240203/b89de8d5b5894c14925e21e6f1cbfff7.png) no-repeat center top / 100% 100% !important;
		width: 100%;
		min-height: 100vh;
		height: auto;
	}
	// 统计图盒子
	.card_list {
		padding: 0 0 20px;
		display: flex;
		width: 100%;
		flex-wrap: wrap;
		// 统计图card
		.card_view {
			border: 0px solid #e4e7ed;
			box-shadow: none;
			margin: 0 10px 20px;
			background: #fff;
			width: 32%;
			box-sizing: border-box;
			height: auto;
			// 头部
			.el-card__header {
				border: 1px solid #e4e7ed;
				display: none;
				width: 100%;
				border-width: 0 0 1px;
				// 头部盒子
				.index_card_head {
					display: flex;
					width: 100%;
					justify-content: space-between;
					align-items: center;
					// 标题
					.card_head_title {
						color: #f00;
						font-size: 14px;
					}
					// 按钮盒子
					.card_head_right {
						display: flex;
						align-items: center;
						// 按钮
						.el-icon{
							cursor: pointer;
							color: #aaa;
							font-size: 20px;
						}
					}
				}
			}
			// body
			.el-card__body {
				padding: 0;
				width: 100%;
				// body盒子
				.card_item{
					padding: 30px;
					text-align: center;
				}
			}
		}
	}
</style>
