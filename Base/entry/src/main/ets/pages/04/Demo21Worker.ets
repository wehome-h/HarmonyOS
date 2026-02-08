import { common } from "@kit.AbilityKit"
import { emitter } from "@kit.BasicServicesKit"
import { worker } from "@kit.ArkTS"
import { PromptAction } from "@kit.ArkUI"

export interface MessageInfo {
  work: string
  params?: Record<string, string>
  context?: common.UIAbilityContext
}

@Entry
@ComponentV2
struct Demo21Worker {
  private context: common.UIAbilityContext = this.getUIContext().getHostContext() as common.UIAbilityContext
  private promptAction: PromptAction = this.getUIContext().getPromptAction()
  @Local downloadProgress: string = '0%'

  aboutToAppear(): void {
    emitter.on('worker', (data) => {
      this.downloadProgress = data.data!.progress as string
    })
  }

  myWorker?: worker.ThreadWorker

  createWorker() {
    // 1. 创建任务
    // 路径规范: {模块}/ets/目录名称/文件名.ets
    const myWorker = new worker.ThreadWorker("entry/ets/workers/Worker.ets")
    this.myWorker = myWorker
    // 2. 去 worker 中设置任务
    // 3. 需要发消息通知 worker 执行任务
    myWorker.postMessage({
      work: 'start',
      context: this.context
    } as MessageInfo)
    // 4. 监听响应的结果
    myWorker.onmessage = (e) => {
      this.downloadProgress = e.data.progress as string
    }
  }

  tryWorker() {
    try {
      this.myWorker?.postMessage({
        work: 'test'
      } as MessageInfo)
    } catch (err) {
      this.promptAction.showToast({
        message: JSON.stringify(err)
      })
    }
  }

  build() {
    Column() {
      Text('下载进度: ' + this.downloadProgress)
      Button('下载 DevEco Studio 6.0')
        .onClick(() => {
          this.createWorker()
        })
      Button('测试销毁')
        .onClick(() => {
          this.tryWorker()
        })
      Button('关闭')
        .onClick(() => {
          emitter.emit('close')
        })
    }
    .height('100%')
    .width('100%')
  }
}