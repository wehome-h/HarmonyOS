@Component
struct MeiTuanMain {
  build() {
    Row() {
      Text('美团中部')
        .fontColor(Color.Red)
    }
    .width('100%')
    .justifyContent(FlexAlign.Center)
  }
}

export { MeiTuanMain }