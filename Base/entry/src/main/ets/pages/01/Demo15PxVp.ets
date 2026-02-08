@Entry
@Component
struct Demo15PxVp {
  build() {
    Column() {
      Column() {
        Text()
          .width('300px')
          .height('300px')
          .backgroundColor(Color.Orange)

        Text()
          .width('300vp')
          .height('300vp')
          .backgroundColor(Color.Green)
      }
    }
  }
}