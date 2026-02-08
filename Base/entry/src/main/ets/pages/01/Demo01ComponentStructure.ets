import { PromptAction } from '@kit.ArkUI';

@Entry
  // 页面入口
@Component
  // 自定义组件
struct Demo01ComponentStructure { // struct 组件名称
  promptAction: PromptAction = this.getUIContext().getPromptAction()
  @State message: string = 'Hello World';

  build() {
    // 列组件
    Column() {
      // 文字组件
      // 1. Text('内容') 函数调用
      // 2. fontSize(18) 文字大小设置
      // 3. .fontColor(颜色) 文字颜色设置
      // 4. .onClick(点击) 事件绑定设置
      Text('hello 鸿蒙')
        .fontSize(50)
        .fontColor(Color.Red)
        .onClick(() => {
          this.promptAction.showToast({
            message: '我被点击了'
          })
        })
      // 按钮组件
      Button('按钮组件')

      // 列组件
      Column()
        .width(100)
        .height(100)
        .backgroundColor(Color.Pink)
    }
    .height('100%')
    .width('100%')
  }
}