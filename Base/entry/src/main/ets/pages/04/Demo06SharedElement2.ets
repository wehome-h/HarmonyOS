@Entry
@ComponentV2
struct Demo06SharedElement2 {
  @Local message: string = 'SharedElement2'

  build() {
    Column() {
      Text(this.message)
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .sharedTransition('sharedIdText', {
          duration: 1 * 1000
        })

      Image($r('app.media.cat'))
        .width(50)
        .position({
          x: 20,
          y: 20
        })
        .sharedTransition('sharedIdImage', {
          duration: 2 * 1000
        })
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }
}