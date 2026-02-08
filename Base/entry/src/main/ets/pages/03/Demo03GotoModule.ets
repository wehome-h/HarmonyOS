import { router } from '@kit.ArkUI'

@Entry
@ComponentV2
struct Demo03GotoModule {
  build() {
    Column() {
      Button('跨模块跳转(hap => hsp)')
        .onClick(() => {
          router.pushUrl({
            url: '@bundle:com.wehome.base/library/ets/pages/Index'
          })
        })
    }
    .height('100%')
    .width('100%')
  }
}