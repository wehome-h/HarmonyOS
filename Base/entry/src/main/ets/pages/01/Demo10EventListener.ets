import { PromptAction } from '@kit.ArkUI'

@Entry
@Component
struct Demo10EventListener {
  promptAction: PromptAction = this.getUIContext().getPromptAction()

  build() {
    Column({ space: 20 }) {
      TextInput({ placeholder: '请输入用户名' })
        .onChange((value) => {
          this.promptAction.showToast({
            message: value
          })
        })

      Button('登录')
        .width('100%')
        .onClick(() => {
          this.promptAction.showDialog({
            message: '登录成功'
          })
        })
    }
    .height('100%')
    .width('100%')
    .padding(20)
  }
}