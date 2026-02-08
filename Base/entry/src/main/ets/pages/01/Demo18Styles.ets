import { PromptAction, UIContext } from '@kit.ArkUI';

// 全局 Styles
@Styles
function globalPayStyle() {
  .width('100%')
  .height(48)
  .borderRadius(4)
  .backgroundColor('#04c05f')
  .onClick(() => {
    const promptAction: PromptAction = new UIContext().getPromptAction()
    promptAction.showDialog({
      message: '支付成功！'
    })
  })
}

@Entry
@Component
struct Demo18Styles {
  // 局部 Styles
  @Styles
  payStyle() {
    .width('100%')
    .height(48)
    .borderRadius(4)
    .backgroundColor('#04c05f')
    .onClick(() => {
      this.promptAction.showDialog({
        message: '支付成功！'
      })
    })
  }

  promptAction: PromptAction = this.getUIContext().getPromptAction()

  build() {
    Column({ space: 20 }) {
      Button('微信支付')
        .type(ButtonType.Normal)
        // .globalPayStyle()
        .payStyle()

      Button('微信支付')
        .type(ButtonType.Normal)
        // .globalPayStyle()
        .payStyle()

      Button('微信支付')
        .type(ButtonType.Normal)
        // .globalPayStyle()
        .payStyle()
    }
    .height('100%')
    .width('100%')
    .padding(20)
  }
}