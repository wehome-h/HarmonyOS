import { subscriberClass } from '../../utils/subscriberClass'

@Entry
@ComponentV2
struct Demo22Card {
  @Local time: string = ''

  aboutToAppear(): void {
    subscriberClass.subscribe('appUpdate', (event) => {
      this.time = event
    })
  }

  build() {
    Row() {
      Column() {
        Button('测试通知卡片')
          .onClick(() => {
            subscriberClass.publish('cardUpdate', 'time')
          })

        Text(this.time)
      }
      .width('100%')
    }
    .height('100%')
  }
}