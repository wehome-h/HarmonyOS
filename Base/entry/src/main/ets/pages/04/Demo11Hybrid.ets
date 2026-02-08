import { webview } from '@kit.ArkWeb'
import { PromptAction } from '@kit.ArkUI'

@Entry
@ComponentV2
struct Demo11Hybrid {
  controller: WebviewController = new webview.WebviewController()
  promptAction: PromptAction = this.getUIContext().getPromptAction()

  showMsg() {
    this.promptAction.showDialog({
      message: '是网页让我弹出的提示！！！'
    })
  }

  build() {
    Column() {
      // 1. 混合开发如何将网页内嵌到应用中
      Button('应用按钮')
        .onClick(() => {
          // 让网页内容更新(调用网页自身的方法)
          this.controller.runJavaScript('changeText("这是应用给你传的参数哦！！！")', (err, success) => {
            if (err) {
              this.promptAction.showToast({
                message: 'err: ' + err.message
              })
            } else {
              this.promptAction.showToast({
                message: 'success: ' + success
              })
            }
          })
        })

      Button('给应用注册脚本')
        .onClick(() => {
          // 1. 通过控制器给网页注入事件
          // 参数1: 对象具体值(可能有很多方法)
          // 参数2: 对象叫什么名字
          // 参数3: 网页可以调用哪些方法
          this.controller.registerJavaScriptProxy({
            showMsg: () => {
              // 这里就可以写应用做的事了
              this.showMsg()
            },
            printMsg: (message: string) => {
              this.promptAction.showDialog({
                message
              })
            }
          }, 'HarmonyOS', ['showMsg', 'printMsg'])
        })

      Button('刷新')
        .onClick(() => {
          // 网页注入事件必须要 refresh 一下才能生效
          this.controller.refresh()
        })

      Web({
        // 1. 在线网页
        // src: 'http://baidu.com'
        // 2. 离线网页
        src: $rawfile('hybrid.html'),
        controller: this.controller
      })
      // 官方推荐在这里注入脚本
      //   .onPageEnd()
      // 2. 混合应用开发如何进行应用与页面的交互
      // 2.1 点击网页让应用做事情(让应用进行系统提示)
      // 2.2 点击应用让网页做事情
      // 网页必须具备做事情的代码
      // 核心: runJavaScript 运行网页准备好的脚本
    }
  }
}