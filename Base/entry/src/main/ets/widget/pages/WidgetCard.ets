const localStorage = new LocalStorage()

@Entry(localStorage)
@Component
struct WidgetCard {
  @LocalStorageProp('time')
  time: number = 0

  build() {
    Column() {
      Text(this.time + '')
        .fontSize($r('app.float.font_size'))
        .fontWeight(FontWeight.Medium)
        .fontColor($r('app.color.item_title_font'))

      Button('测试通知应用')
        .onClick(() => {
          postCardAction(this, {
            action: 'message'
          })

          // postCardAction(this, {
          //   action: 'call',
          //   abilityName: 'EntryAbility',
          //   params: {
          //     method: 'time'
          //   }
          // })
        })
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }
}