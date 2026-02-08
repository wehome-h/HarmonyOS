@Builder
export function MyPageBuilder() {
  MyPage()
}

@Component
struct MyPage {
  pathStack: NavPathStack = new NavPathStack()

  build() {
    // NavDestination 是 Navigation 子页面的根容器
    // 用于承载子页面的一些特殊属性以及声明周期等
    // 必须要有 NavDestination
    NavDestination() {
      Text('我的页面')
        .fontSize(30)
    }
    .onReady((context: NavDestinationContext) => {
      this.pathStack = context.pathStack
    })
  }
}