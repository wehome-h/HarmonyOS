import { router } from '@kit.ArkUI'

@Entry
@ComponentV2
struct Demo06SharedElement {
  @Local message: string = 'SharedElement'

  build() {
    Column() {
      Text(this.message)
        .fontSize(50)
        .fontWeight(FontWeight.Bold)
        .sharedTransition('sharedIdText')

      Image($r('app.media.dog'))
        .width(200)
        .sharedTransition('sharedIdImage')

      Button('登录')
        .onClick(() => {
          router.pushUrl({
            url: 'pages/04/Demo06SharedElement2'
          })
        })
    }
    .width('100%')
    .height('100%')
  }
}