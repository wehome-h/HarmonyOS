@Entry
@ComponentV2
struct Demo31BuilderParam {
  @Local isOn: boolean = true

  build() {
    Column({ space: 20 }) {
      PanelCom({
        leftText: '低电量模式'
      })

      Text(this.isOn.toString())
      PanelCom({
        leftText: '低电量模式'
      }) {
        Toggle({ type: ToggleType.Switch, isOn: this.isOn!! })
      }

      PanelCom({
        leftText: '低电量模式'
      }) {
        Row() {
          Text('查看更多')
            .fontSize(20)
          Image($r('sys.media.ohos_ic_public_arrow_right'))
            .width(20)
            .aspectRatio(1)
        }
      }
    }
    .height('100%')
    .width('100%')
    .padding(20)
  }
}

@ComponentV2
struct PanelCom {
  @Param leftText: string = '左侧标题'

  @Builder
  defaultContent() {
    Row({ space: 5 }) {
      Checkbox().select(true).shape(CheckBoxShape.CIRCLE)
      Text('是')
    }
  }

  @BuilderParam rightContent: () => void = this.defaultContent

  build() {
    Row() {
      Text(this.leftText)
        .fontSize(20)

      this.rightContent()
    }
    .width('100%')
    .padding(20)
    .borderRadius(10)
    .backgroundColor(Color.Gray)
    .justifyContent(FlexAlign.SpaceBetween)
  }
}