import { common } from '@kit.AbilityKit'
import { request } from '@kit.BasicServicesKit'
import { PromptAction } from '@kit.ArkUI'

@Entry
@ComponentV2
struct Demo10Download {
  @Local downloadUrl: string = 'https://www.baidu.com/img/PCtm_d9c8750bed0b3c7d089fa7d55720d6cf.png'
  @Local filePath: string = ''
  context: common.UIAbilityContext = this.getUIContext().getHostContext() as common.UIAbilityContext
  promptAction: PromptAction = this.getUIContext().getPromptAction()

  build() {
    Row() {
      Column({ space: 20 }) {
        Image(this.downloadUrl)
          .width(200)

        Button('下载')
          .onClick(async () => {
            const filePath = this.context.cacheDir + '/' + Date.now() + '_test.jpg'
            const task = await request.downloadFile(this.context, {
              url: this.downloadUrl,
              filePath
            })

            task.on('complete', () => {
              this.filePath = filePath
              this.promptAction.showDialog({
                message: '下载成功'
              })
            })
          })

        if (this.filePath) {
          Image('file://' + this.filePath)
            .width(200)
        }
      }
      .width('100%')
    }
    .height('100%')
  }
}