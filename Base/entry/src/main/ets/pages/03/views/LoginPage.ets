// 跳转页面入口函数
@Builder
export function LoginPageBuilder() {
  LoginPage()
}

@Component
struct LoginPage {
  pathStack: NavPathStack = new NavPathStack()

  build() {
    // 必须用 NavDestination 包裹
    NavDestination() {

    }
    .title('LoginPage')
    .onReady((context: NavDestinationContext) => {
      this.pathStack = context.pathStack
    })
  }
}