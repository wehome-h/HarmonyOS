interface ITabs {
  name: string
  title: string
  icon: ResourceStr
  selectIcon: ResourceStr
}

@Entry
@ComponentV2
struct Demo28Tabs {
  @Local list: ITabs[] = [
    {
      icon: $r("app.media.ic_public_message"),
      selectIcon: $r('app.media.ic_public_message_filled'),
      name: 'wechat',
      title: '微信',
    },
    {
      icon: $r('app.media.ic_public_contacts_group'),
      selectIcon: $r('app.media.ic_public_contacts_group_filled'),
      name: 'connect',
      title: '联系人',
    },
    {
      icon: $r('app.media.ic_gallery_discover'),
      selectIcon: $r('app.media.ic_gallery_discover_filled'),
      name: 'discover',
      title: '发现',
    },
    {
      icon: $r('app.media.ic_public_contacts'),
      selectIcon: $r('app.media.ic_public_contacts_filled'),
      name: 'my',
      title: '我的',
    }
  ]
  @Local currentIndex: number = 0

  @Builder
  commonTabBar(item: ITabs) {
    Column({ space: 5 }) {
      if (item.name === this.list[this.currentIndex].name) {
        Image(item.selectIcon)
          .width(20)
      } else {
        Image(item.icon)
          .width(20)
      }
      Text(item.title)
        .fontSize(12)
        .fontColor(item.name === this.list[this.currentIndex].name ? '#1AAD19' : '#2A2929')
    }
  }

  build() {
    Tabs({ index: this.currentIndex!!, barPosition: BarPosition.End }) {
      ForEach(this.list, (item: ITabs) => {
        TabContent() {
          if (item.name === 'wechat') {
            WeChatCom({
              title: item.title
            })
          } else if (item.name === 'connect') {
            ConnectCom({
              title: item.title
            })
          } else if (item.name === 'discover') {
            DiscoverCom({
              title: item.title
            })
          } else {
            MyCom({
              title: item.title
            })
          }
        }
        .tabBar(this.commonTabBar(item))
      })
    }
    .height('100%')
    .width('100%')
    .animationDuration(0)
  }
}

@ComponentV2
struct WeChatCom {
  @Param title: string = ''

  build() {
    Row() {
      Text(this.title)
    }
  }
}

@ComponentV2
struct ConnectCom {
  @Param title: string = ''

  build() {
    Row() {
      Text(this.title)
    }
  }
}

@ComponentV2
struct DiscoverCom {
  @Param title: string = ''

  build() {
    Row() {
      Text(this.title)
    }
  }
}

@ComponentV2
struct MyCom {
  @Param title: string = ''

  build() {
    Row() {
      Text(this.title)
    }
  }
}