@Entry
@ComponentV2
struct Demo12LocalExample {
  @Local count: number = 100

  build() {
    Column() {
      Row({ space: 20 }) {
        Button('-')
          .type(ButtonType.Circle)
          .width(60)
          .fontSize(30)
          .onClick(() => {
            this.count--
          })
        Text(this.count.toString())
          .fontSize(30)
        Button('+')
          .type(ButtonType.Circle)
          .width(60)
          .fontSize(30)
          .onClick(() => {
            this.count++
          })
      }
    }
    .height('100%')
    .width('100%')
    .justifyContent(FlexAlign.Center)
  }
}