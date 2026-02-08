import { webview } from '@kit.ArkWeb'
import { common } from '@kit.AbilityKit'

interface res {
  url: string
  message: string
  result: JsResult
}

@Entry
@ComponentV2
struct Demo12HybridHotLoadWeb {
  private webController: webview.WebviewController = new webview.WebviewController()
  private context: common.UIAbilityContext = this.getUIContext().getHostContext() as common.UIAbilityContext

  aboutToAppear(): void {
    // 配置 Web 开启调试模式
    // .WebviewController.setWebDebuggingAccess(true)
    webview.WebviewController.setWebDebuggingAccess(true)
  }

  build() {
    Column() {
      Web({
        controller: this.webController,
        src: 'file://' + this.context.filesDir + '/toutiao/index.html'
      })
        .domStorageAccess(true)
        .fileAccess(true)
        .width('100%')
        .height('100%')
    }
    .width('100%')
    .height('100%')
  }
}