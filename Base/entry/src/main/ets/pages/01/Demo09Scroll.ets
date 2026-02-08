@Entry
@Component
struct Demo09Scroll {
  scroller: Scroller = new Scroller()

  build() {
    Column({ space: 20 }) {
      Scroll(this.scroller) {
        Row({ space: 20 }) {
          Item()
          Item()
          Item()
          Item()
          Item()
          Item()
          Item()
          Item()
        }
        .padding({
          top: 20,
          bottom: 20
        })
        .backgroundColor(Color.Orange)
      }
      .width('100%')
      .scrollable(ScrollDirection.Horizontal)
      .edgeEffect(EdgeEffect.Spring)
      .align(Alignment.Start)

      Row({ space: 20 }) {
        Button('滚到左侧')
          .onClick(() => {
            this.scroller.scrollEdge(Edge.Top)
          })

        Button('滚到指定位置')
          .onClick(() => {
            this.scroller.scrollTo({ xOffset: 160, yOffset: 0 })
          })

        Button('滚到右侧')
          .onClick(() => {
            this.scroller.scrollEdge(Edge.Bottom)
          })
      }
    }
    .height('100%')
    .width('100%')
    .backgroundColor(Color.Pink)
  }
}

@Component
struct Item {
  build() {
    Column() {
      Text('我是滚动的内容')
    }
    .width(150)
    .height(200)
    .justifyContent(FlexAlign.Center)
    .backgroundColor(Color.Green)
  }
}