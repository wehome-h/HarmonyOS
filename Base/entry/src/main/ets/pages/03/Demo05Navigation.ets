interface IInfo {
  name: string
  age: number
}

@Entry
@ComponentV2
struct Demo05Navigation {
  @Provider() navPathStack: NavPathStack = new NavPathStack()

  @Builder
  PagesMap(name: string) {
    if (name === 'two') {
      DialogPage()
    } else if (name === 'three') {
      NavDestination() {
        Text('这是页面三')
      }
      .title('我是页面三')
      .toolbarConfiguration(this.toolbarConfiguration)
    }
  }

  @Builder
  navItem() {
    Row({ space: 10 }) {
      Image($r('app.media.dog'))
        .width(20)
      Image($r('app.media.cat'))
        .width(20)
    }
    .padding({ right: 10 })
  }

  @Builder
  toolbarConfiguration() {
    Row() {
      Column() {
        Image($r('app.media.ic_public_contacts_group'))
          .width(20)
        Text('个人中心')
      }

      Column() {
        Image($r('app.media.ic_public_contacts_group'))
          .width(20)
        Text('个人中心')
      }

      Column() {
        Image($r('app.media.ic_public_contacts_group'))
          .width(20)
        Text('个人中心')
      }

      Column() {
        Image($r('app.media.ic_public_contacts_group'))
          .width(20)
        Text('个人中心')
      }
    }
    .width('100%')
    .padding(10)
    .backgroundColor(Color.Pink)
    .justifyContent(FlexAlign.SpaceAround)
  }

  build() {
    Navigation(this.navPathStack) {
      Column() {
        Text('我是首页的内容')
          .fontSize(30)
        Button('跳转页面')
          .onClick(() => {
            this.navPathStack.pushPath({
              name: 'two'
            })
          })
        Button('跳转页面带参数')
          .onClick(() => {
            const info: IInfo = {
              name: '刘备',
              age: 24
            }
            this.navPathStack.pushPath({
              name: 'two',
              param: info
            })
          })
        Button('跳转页面带回调')
          .onClick(() => {
            const info: IInfo = {
              name: '关羽',
              age: 22
            }
            this.navPathStack.pushPathByName('two', info, (popInfo) => {
              console.log(JSON.stringify(popInfo))
            })
          })
      }
    }
    .navDestination(this.PagesMap)
    .mode(NavigationMode.Auto)
    .title('我是大标题')
    .titleMode(NavigationTitleMode.Full)
    .menus(this.navItem)
    .toolbarConfiguration(this.toolbarConfiguration)
  }
}

@ComponentV2
struct DialogPage {
  @Consumer() navPathStack: NavPathStack = new NavPathStack()

  build() {
    NavDestination() {
      Column() {
        Text('我是内容')
        Button('去页面三')
          .onClick(() => {
            this.navPathStack.pushPath({
              name: 'three'
            })
          })
        Button('返回上一页')
          .onClick(() => {
            const info: IInfo = {
              name: '张飞',
              age: 21
            }
            this.navPathStack.pop(info)
          })
      }
    }
    .hideTitleBar(false)
    .title('我是第二个页面')
    .mode(NavDestinationMode.STANDARD)
  }
}