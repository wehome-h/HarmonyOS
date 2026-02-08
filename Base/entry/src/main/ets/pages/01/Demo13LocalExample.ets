import { PromptAction } from '@kit.ArkUI'

@Entry
@ComponentV2
struct Demo13LocalExample {
  promptAction: PromptAction = this.getUIContext().getPromptAction()
  @Local username: string = ''
  @Local password: string = ''

  build() {
    Column({ space: 30 }) {
      Image('https://www.baidu.com/img/PCtm_d9c8750bed0b3c7d089fa7d55720d6cf.png')
        .width(160)

      Column({ space: 20 }) {
        TextInput({ text: this.username, placeholder: '请输入用户名' })
          .onChange((value: string) => {
            this.username = value
          })
        TextInput({ text: this.password, placeholder: '请输入密码' })
          .type(InputType.Password)
          .onChange((value: string) => {
            this.password = value
          })
        Button('登录')
          .width('100%')
          .onClick(() => {
            if (!this.username.trim()) {
              return
            }

            if (!(this.username === 'admin' && this.password === '123456')) {
              return this.promptAction.showToast({
                message: '用户名或密码错误'
              })
            }

            this.promptAction.showDialog({
              message: '登录成功！'
            })
          })
      }
      .width('100%')
    }
    .height('100%')
    .width('100%')
    .padding(20)
  }
}