import { PromptAction, UIContext } from '@kit.ArkUI';

@Extend(Button)
function payButton(type: 'alipay' | 'wechat') {
  .type(ButtonType.Normal)
  .width('100%')
  .height(48)
  .borderRadius(4)
  .backgroundColor(type === 'alipay' ? '#13a6e9' : '#04c05f')
  .onClick(() => {
    const promptAction: PromptAction = new UIContext().getPromptAction()
    if (type === 'alipay') {
      promptAction.showDialog({
        message: '支付宝支付！'
      })
    } else {
      promptAction.showDialog({
        message: '微信支付！'
      })
    }
  })
}

@Entry
@ComponentV2
struct Demo19Extend {
  promptAction: PromptAction = this.getUIContext().getPromptAction()

  build() {
    Column({ space: 20 }) {
      Button('支付宝支付')
        .payButton('alipay')

      Button('微信支付')
        .payButton('wechat')
    }
    .height('100%')
    .width('100%')
    .padding(20)
  }
}