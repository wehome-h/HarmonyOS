import { PromptAction } from '@kit.ArkUI'

@Entry
@ComponentV2
struct Demo06RoutePage {
  promptAction: PromptAction = this.getUIContext().getPromptAction()
  navPathStack: NavPathStack = new NavPathStack()

  registerInterceptors() {
    this.navPathStack.setInterception({
      // 跳转之前的拦截
      willShow: (from: NavDestinationContext | 'navBar', to: NavDestinationContext | 'navBar',
        operation: NavigationOperation, animated: boolean) => {
        if (typeof to === 'string') {
          console.info('target page is navigation home page.')
          return
        }
        // 将跳转到 MyPage 的路由重定向到 LoginPage
        let target: NavDestinationContext = to as NavDestinationContext
        if (target.pathInfo.name === 'MyPage') {
          target.pathStack.pop()
          target.pathStack.pushPathByName('LoginPage', null)
        }
      },
      // 跳转之后的拦截
      didShow: () => {

      }
    })
  }

  build() {
    Navigation(this.navPathStack) {
      Text('这是首页 [游客身份也可访问]')
      Button('去我的页面')
        .onClick(() => {
          this.navPathStack.pushPath({
            name: 'MyPage'
          })
        })
    }
    .onAppear(() => {
      this.registerInterceptors()
    })
  }
}

/**
 * 注意：
 * 1.不再写在一个 builder 进行条件渲染了, 写一个路由表, 每个表对应一个 builder
 * 2.要在配置文件中声明, 我的路由栈是使用路由表, 各个模块有各个模块的路由表
 */