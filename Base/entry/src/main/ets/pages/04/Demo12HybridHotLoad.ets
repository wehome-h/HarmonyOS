import { fileIo as fs } from '@kit.CoreFileKit'
import { common } from '@kit.AbilityKit'
import { request, zlib } from '@kit.BasicServicesKit'
import { PromptAction, router } from '@kit.ArkUI'

@Entry
@ComponentV2
struct Demo12HybridHotLoad {
  @Local showLoading: boolean = false
  @Local currentValue: number = 0
  @Local totalValue: number = 0
  @Local filePath: string = ''
  private context: common.UIAbilityContext = this.getUIContext().getHostContext() as common.UIAbilityContext
  private promptAction: PromptAction = this.getUIContext().getPromptAction()

  async downLoad() {
    this.showLoading = true
    const fileName = Date.now() + '_toutiao.zip'
    // 判断一下 我们的目录是否已经有了这个
    const filePath = this.context.filesDir + '/' + fileName
    // file cache temp
    if (fs.listFileSync(this.context.filesDir).includes(fileName)) {
      // 沙箱目录下已经有了这个文件
      // 备份
      fs.renameSync(filePath, this.context.filesDir + '/toutiao.bak.zip')
    }

    this.filePath = filePath

    const task = await request.downloadFile(this.context, {
      url: 'https://gitee.com/shuiruohanyu/toutiao_net/raw/master/resources/toutiao.zip',
      filePath
    })

    task.on('progress', (current, total) => {
      this.currentValue = current
      this.totalValue = total
    })

    task.on('fail', (error) => {
      this.showLoading = false
      this.promptAction.showDialog({
        message: error.toString()
      })
    })

    task.on('complete', () => {
      this.showLoading = false
      this.promptAction.showToast({
        message: '下载成功'
      })
      this.decompressFile()
    })
  }

  // 解压文件
  async decompressFile() {
    try {
      await zlib.decompressFile(this.filePath, this.context.filesDir)

      router.pushUrl({
        url: 'pages/04/Demo12HybridHotLoadWeb'
      })
    } catch (error) {
      this.promptAction.showToast({
        message: error.message
      })
    }
  }

  @Builder
  getContent() {
    Column() {
      Progress({
        value: this.currentValue,
        total: this.totalValue
      })
        .width('100%')
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
    .backgroundColor('rgba(0, 0, 0, 0.5)')
  }

  build() {
    Row() {
      Column() {
        Button('热更新')
          .onClick(() => {
            this.downLoad()
          })
      }
      .width('100%')
    }
    .height('100%')
    .bindContentCover(this.showLoading!!, this.getContent, {
      modalTransition: ModalTransition.NONE
    })
  }
}