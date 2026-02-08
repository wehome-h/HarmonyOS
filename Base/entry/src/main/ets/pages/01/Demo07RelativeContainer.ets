@Entry
@Component
struct Demo07RelativeContainer {
  build() {
    RelativeContainer() {
      RelativeContainer() {
        Column()
          .width(100)
          .height(100)
          .backgroundColor(Color.Red)
          .alignRules({
            middle: {
              anchor: '__container__',
              align: HorizontalAlign.Center
            }
          })

        Column()
          .width(100)
          .height(100)
          .backgroundColor(Color.Blue)
          .alignRules({
            left: {
              anchor: '__container__',
              align: HorizontalAlign.Start
            },
            center: {
              anchor: '__container__',
              align: VerticalAlign.Center
            }
          })

        Column()
          .width(100)
          .height(100)
          .backgroundColor(Color.Green)
          .alignRules({
            right: {
              anchor: '__container__',
              align: HorizontalAlign.End
            },
            center: {
              anchor: '__container__',
              align: VerticalAlign.Center
            }
          })

        Column()
          .width(100)
          .height(100)
          .backgroundColor(Color.Yellow)
          .alignRules({
            middle: {
              anchor: '__container__',
              align: HorizontalAlign.Center
            },
            bottom: {
              anchor: '__container__',
              align: VerticalAlign.Bottom
            }
          })
      }
      .width(300)
      .height(300)
      .backgroundColor(Color.Pink)
      .alignRules({
        center: {
          anchor: '__container__',
          align: VerticalAlign.Center
        },
        middle: {
          anchor: '__container__',
          align: HorizontalAlign.Center
        }
      })
    }
    .height('100%')
    .width('100%')
    .backgroundColor(Color.Gray)
  }
}