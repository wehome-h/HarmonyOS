/**
 * 英雄卡片列表：
 * 1. 赵云    武力值：99
 * 2. 关羽    武力值：100
 * 3. 诸葛亮  武力值：30
 */
@ObservedV2
class Hero {
  @Trace name: string
  @Trace attack: number

  constructor(name: string, attack: number) {
    this.name = name
    this.attack = attack
  }
}

@Entry
@ComponentV2
struct Demo14ObservedV2AndTrace {
  @Local list: Hero[] = [
    new Hero('赵云', 99),
    new Hero('关羽', 100),
    new Hero('诸葛亮', 30)
  ]

  build() {
    Column({ space: 20 }) {
      Text('英雄列表')
        .fontSize(30)

      Column({ space: 15 }) {
        ForEach(this.list, (item: Hero) => {
          Column({ space: 10 }) {
            Text('姓名：' + item.name)
              .fontSize(20)
            Text('武力值：' + item.attack)
              .fontSize(16)
            Button('练兵场+1')
              .onClick(() => {
                item.attack++
              })
          }
          .width(200)
          .height(150)
          .border({
            width: 2
          })
          .justifyContent(FlexAlign.Center)
        })
      }

    }
    .height('100%')
    .width('100%')
  }
}