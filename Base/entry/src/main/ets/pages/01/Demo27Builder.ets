@Builder
function rowItemValue(leftText: string, rightText: string) {
  Row() {
    Text(leftText)
      .fontSize(20)
    Text(rightText)
      .fontSize(20)
  }
  .width('100%')
  .padding(15)
  .borderRadius(8)
  .backgroundColor(Color.White)
  .justifyContent(FlexAlign.SpaceBetween)
}

interface IParamObj {
  leftText: string
  rightText: string
}

@Builder
function rowItemObj(obj: IParamObj) {
  Row() {
    Text(obj.leftText)
      .fontSize(20)
    Text(obj.rightText)
      .fontSize(20)
  }
  .width('100%')
  .padding(15)
  .borderRadius(8)
  .backgroundColor(Color.White)
  .justifyContent(FlexAlign.SpaceBetween)
}

@Entry
@ComponentV2
struct Demo27Builder {
  @Local area: string = '回龙观'

  build() {
    Column({ space: 20 }) {
      rowItemValue('异常时间', '2023-12-12')
      rowItemValue('异常位置', this.area)
      rowItemValue('异常类型', '漏油')

      Divider().color(Color.White)

      rowItemObj({ leftText: '异常位置', rightText: this.area })

      Button('修改数据')
        .onClick(() => {
          this.area = '望京'
        })
    }
    .height('100%')
    .width('100%')
    .padding(20)
    .backgroundColor(Color.Gray)
  }
}