@Entry
@Component
struct Demo16Lpx {
  build() {
    Column() {
      Text('375lpx')
        .width('300lpx')
        .height('300lpx')
        .fontSize('30lpx')
        .textAlign(TextAlign.Center)
        .backgroundColor(Color.Gray)
    }
    .height('100%')
    .width('100%')
  }
}