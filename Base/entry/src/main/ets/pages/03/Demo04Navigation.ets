@Entry
@ComponentV2
struct Demo04Navigation {
  @Provider() navPathStack: NavPathStack = new NavPathStack()

  @Builder
  navDesBuilder(name: string) {
    // 根据 name, 进行结构的条件渲染
    if (name === 'PageTwo') {
      NavDestination() {
        Text('two')
        Button('跳转第三页')
          .onClick(() => {
            this.navPathStack.pushPath({
              name: 'PageThree'
            })
          })
      }
      .title('第二页')
    } else if (name === 'PageThree') {
      PageThreeCom()
    }
  }

  build() {
    Navigation(this.navPathStack) {
      // 初始化渲染的内容
      Text('我是首页')
      Button('跳转到第二页')
        .onClick(() => {
          this.navPathStack.pushPath({
            name: 'PageTwo'
          })
        })
    }
    .title('首页')
    .hideTitleBar(true)
    .navDestination(this.navDesBuilder)
  }
}

@ComponentV2
struct PageThreeCom {
  @Consumer() navPathStack: NavPathStack = new NavPathStack()

  build() {
    NavDestination() {
      Column() {
        Text('这是第三页')
        Button('返回上一页')
          .onClick(() => {
            this.navPathStack.pop()
          })
      }
    }
    .title('第三页')
  }
}