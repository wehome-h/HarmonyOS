import { AppStorageV2 } from '@kit.ArkUI'

@Entry
@ComponentV2
struct Demo08AppStorageV2 {

  build() {
    Column() {
      Button()
        .onClick(() => {
          AppStorageV2
        })
    }
    .height('100%')
    .width('100%')
  }
}