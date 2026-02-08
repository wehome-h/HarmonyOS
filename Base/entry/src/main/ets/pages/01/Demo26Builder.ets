@Builder
function rowItem(leftText: string, rightText: string) {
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

@Entry
@ComponentV2
struct Demo26Builder {
  build() {
    Column({ space: 20 }) {
      rowItem('异常时间', '2023-12-12')
      rowItem('异常位置', '回龙观')
      rowItem('异常类型', '漏油')
    }
    .height('100%')
    .width('100%')
    .padding(20)
    .backgroundColor(Color.Gray)
  }
}