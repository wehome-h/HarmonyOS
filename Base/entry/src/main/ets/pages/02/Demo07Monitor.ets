import { PromptAction, UIContext } from '@kit.ArkUI'

@ObservedV2
class Info {
  @Trace name: string = '吕布'
  age: number = 25

  // name 被 @Trace 修饰，能够监听变化
  @Monitor('name')
  onNameChange(monitor: IMonitor) {
    const promptAction: PromptAction = new UIContext().getPromptAction()
    promptAction.showDialog({
      message: `姓名修改，从 ${monitor.value()?.before} 改成了 ${monitor.value()?.now}`
    })
  }

  // age 未被 @Trace 装饰，不能监听变化
  @Monitor('age')
  onAgeChange(monitor: IMonitor) {
    console.log(`年纪修改，从 ${monitor.value()?.before} 改成了 ${monitor.value()?.now}`)
  }
}

@Entry
@ComponentV2
struct Demo07Monitor {
  info: Info = new Info()
  promptAction: PromptAction = this.getUIContext().getPromptAction()

  @Monitor('info.name')
  onNameChange() {
    this.promptAction.showDialog({
      message: this.info.name
    })
  }

  build() {
    Column({ space: 20 }) {
      Text(this.info.name + ' - ' + this.info.age)
        .fontSize(30)
      Button('修改名字')
        .onClick(() => {
          // 能够触发 onNameChange 方法
          this.info.name = '张飞'
        })

      Button('修改年纪')
        .onClick(() => {
          // 不能够触发 onAgeChange 方法
          this.info.age = 26
        })
    }
    .height('100%')
    .width('100%')
  }
}