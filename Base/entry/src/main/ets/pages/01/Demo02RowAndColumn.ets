@Entry
@Component
struct Demo02RowAndColumn {
  build() {
    Column({ space: 10 }) {
      // css 支持调整布局
      Row({ space: 15 }) {
        Column()
          .width(100)
          .height(200)
          .backgroundColor(Color.Pink)

        Column()
          .width(100)
          .height(200)
          .backgroundColor(Color.Red)

        Column()
          .width(100)
          .height(200)
          .backgroundColor(Color.Blue)
      }
      .width('100%')
      // .justifyContent(FlexAlign.Start)
      .justifyContent(FlexAlign.Center)

      // .justifyContent(FlexAlign.End)
      // .justifyContent(FlexAlign.SpaceBetween)
      // .justifyContent(FlexAlign.SpaceAround)
      // .justifyContent(FlexAlign.SpaceEvenly)

      Column({ space: 15 }) {
        Column()
          .width(200)
          .height(100)
          .backgroundColor(Color.Pink)

        Column()
          .width(200)
          .height(100)
          .backgroundColor(Color.Red)

        Column()
          .width(200)
          .height(100)
          .backgroundColor(Color.Blue)
      }
      .width('100%')
      .justifyContent(FlexAlign.Center)
    }
    .height('100%')
    .width('100%')
  }
}