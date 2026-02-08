import { AreaHeight } from '../models'
import { AppStorageV2 } from '@kit.ArkUI'
import { fullScreen } from '../commons/utils'

@Entry
@ComponentV2
struct FullScreenDemo {
  areaHeight: AreaHeight = AppStorageV2.connect(AreaHeight, () => new AreaHeight(0, 0))!

  build() {
    Column() {
      Button('开启沉浸式')
        .onClick(() => {
          fullScreen.enable()
        })
      Button('关闭沉浸式')
        .onClick(async () => {
          fullScreen.disable()
        })
    }
    .width('100%')
    .height('100%')
    .padding({
      top: this.areaHeight.topHeight,
      bottom: this.areaHeight.bottomHeight
    })
    .backgroundColor(Color.Pink)
  }
}