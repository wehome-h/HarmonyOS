@Entry
@ComponentV2
struct Index {
  build() {
    Row() {
      Column() {
        Text('其他模块的页面')
          .fontSize(50)
          .fontWeight(FontWeight.Bold)
      }
      .width('100%')
    }
    .height('100%')
    .backgroundColor('#0094ff')
  }
}