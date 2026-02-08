import axios, { AxiosResponse } from '@ohos/axios'
import { PromptAction } from '@kit.ArkUI'

@Entry
@ComponentV2
struct Demo02Axios {
  promptAction: PromptAction = this.getUIContext().getPromptAction()

  async getData() {
    const result = await axios.get<object, AxiosResponse<object, null>>('http://baidu.com')
    this.promptAction.showToast({
      message: JSON.stringify(result)
    })
  }

  build() {
    Column() {
      Button('测试请求')
        .onClick(() => {
          this.getData()
        })
    }
    .height('100%')
    .width('100%')
  }
}