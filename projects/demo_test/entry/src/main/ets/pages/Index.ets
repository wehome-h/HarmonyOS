import { AreaHeight } from '../models'
import { AppStorageV2 } from '@kit.ArkUI'
import { statusBar } from '../commons/utils'

@Entry
@ComponentV2
struct Index {
  areaHeight: AreaHeight = AppStorageV2.connect(AreaHeight, () => new AreaHeight(0, 0))!

  build() {
    Column() {
      Button('设置状态栏文字 - 白色')
        .onClick(() => {
          statusBar.setLightBar()
        })

      Button('设置状态栏文字 - 黑色')
        .onClick(() => {
          statusBar.setDarkBar()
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