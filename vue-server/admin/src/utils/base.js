const base = {
    get() {
        return {
            url : "http://localhost:8080/dianzichanpindaogou/",
            name: "dianzichanpindaogou",
            // 退出到首页链接
            indexUrl: 'http://localhost:8080/dianzichanpindaogou/front/dist/index.html'
        };
    },
    getProjectName(){
        return {
            projectName: "个性化电子产品智能导购商城"
        } 
    }
}
export default base
