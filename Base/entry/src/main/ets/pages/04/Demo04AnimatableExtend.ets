@AnimatableExtend(Row)
function rotateExtend(angle: number) {
  .rotate({
    angle,
    centerX: 0,
    centerY: 0
  })
}

@Entry
@ComponentV2
struct Demo04AnimatableExtend {
  @Local angle: number = 0
  @Local bgColor: ResourceColor = '#be1c5d'

  build() {
    Column() {
      Row() {
        // 边
        Row()
          .width(150)
          .height(70)
          .position({
            left: '50%',
            top: '50%'
          })
          .rotateExtend(this.angle)
          .backgroundColor(this.bgColor)
          .animation({
            duration: 1000,
            iterations: -1,
            curve: Curve.Linear
          })
        // 内容
        Row() {
          Text('登录')
            .fontSize(32)
            .fontColor(Color.White)
        }
        .width(200)
        .height(80)
        .backgroundColor('#0877d4')
        .borderRadius(8)
        .justifyContent(FlexAlign.Center)
        .onClick(() => {
          this.angle = 360
        })
      }
      .width(204)
      .height(84)
      .borderRadius(8)
      .backgroundColor(Color.Transparent)
      .justifyContent(FlexAlign.Center)
      .clip(true)
    }
    .width('100%')
    .height('100%')
  }
}