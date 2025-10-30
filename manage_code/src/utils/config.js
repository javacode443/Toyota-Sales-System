const config = {
    get() {
        return {
            url : process.env.VUE_APP_BASE_API_URL + process.env.VUE_APP_BASE_API + '/',
            name: process.env.VUE_APP_BASE_API,
            // 退出到首页链接
            indexUrl: 'http://localhost:8080/cl32932195/client/index.html'
        }
    },
    getProjectName(){
        return {
            projectName: "唐山驰风丰田4s店卖各种各样的丰田汽车"
        } 
    }
}
export default config
