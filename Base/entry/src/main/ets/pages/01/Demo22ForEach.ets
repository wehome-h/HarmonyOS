interface IPhone {
  name: string
  amount: number
}

@Entry
@ComponentV2
struct Demo22ForEach {
  phoneList: IPhone[] = [
    { name: 'iphone 17', amount: 5999 },
    { name: '三星 s25', amount: 4999 },
    { name: '小米 17', amount: 3999 },
  ]

  build() {
    Column() {
      Text('支付记录')
        .height(50)
        .width('100%')
        .textAlign(TextAlign.Center)
        .border({
          width: {
            bottom: 1
          },
          color: '#ccc',
        })
      ForEach(this.phoneList, (item: IPhone) => {
        Row() {
          Text(item.name)
            .fontSize(20)
          Text('￥' + item.amount)
            .fontColor(Color.Red)
            .fontSize(20)
        }
        .width('100%')
        .padding(20)
        .justifyContent(FlexAlign.SpaceBetween)
      })
    }
    .height('100%')
    .width('100%')
  }
}