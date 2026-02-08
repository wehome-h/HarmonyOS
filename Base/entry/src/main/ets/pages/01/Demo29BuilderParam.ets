@Entry
@ComponentV2
struct Demo29BuilderParam {
  @Builder
  leftContent() {
    // Text('返回')
    Image($r('sys.media.ohos_ic_window_menu_back'))
      .width(30)
      .aspectRatio(1)
  }

  @Builder
  centerContent() {
    // Text('首页')
    Row() {
      Text('最新推荐')
      Text('🔥')
    }
  }

  @Builder
  rightContent() {
    // Text('确认')
    Image($r('sys.media.ohos_ic_public_scan'))
      .width(30)
      .aspectRatio(1)
  }

  build() {
    Column({ space: 20 }) {
      // ChildCom({
      //   leftContent: this.leftContent,
      //   // centerContent: this.centerContent,
      //   rightContent: this.rightContent
      // })

      ChildCom({
        leftContent: this.leftContent,
        centerContent: this.centerContent,
        rightContent: this.rightContent
      })
    }
    .height('100%')
    .width('100%')
  }
}

@Component
struct ChildCom {
  @Builder
  defaultContent() {
    Text('默认内容')
  }

  @Require @BuilderParam leftContent: () => void
  @BuilderParam centerContent: () => void = this.defaultContent
  @Require @BuilderParam rightContent: () => void

  build() {
    Row() {
      this.leftContent()
      this.centerContent()
      this.rightContent()
    }
    .width('100%')
    .padding(20)
    .backgroundColor(Color.Pink)
    .justifyContent(FlexAlign.SpaceBetween)
  }
}