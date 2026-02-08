@Extend(Text)
function vipStyle(myVip: number) {
  .height(40)
  .padding({
    left: 20,
    right: 20
  })
  .fontColor(Color.White)
  .borderRadius(20)
}

@Entry
@ComponentV2
struct Demo21IfElseIfElse {
  @Local myVip: number = 0
  @Local optionValue: string = '暂不开通'

  build() {
    Column({ space: 20 }) {
      Row() {
        Text('开通会员：')
        Select([
          { value: '暂不开通' },
          { value: 'VIP' },
          { value: 'SVIP' }
        ])
          .selected(this.myVip!!)
          .value(this.optionValue!!)
          .width(120)
      }

      Row({ space: 20 }) {
        Image($r('app.media.dog'))
          .width(30)
          .borderRadius(15)
        Text('wehome')
        if (this.myVip === 0) {
          Text(this.optionValue)
            .vipStyle(this.myVip)
            .backgroundColor('#ccc')
        } else if (this.myVip === 1) {
          Text(this.optionValue)
            .vipStyle(this.myVip)
            .backgroundColor('#ffffb803')
        } else {
          Text(this.optionValue)
            .vipStyle(this.myVip)
            .backgroundColor('#ffb00909')
        }
      }
    }
    .height('100%')
    .width('100%')
  }
}