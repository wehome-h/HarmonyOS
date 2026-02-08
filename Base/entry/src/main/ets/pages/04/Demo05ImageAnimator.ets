@Entry
@ComponentV2
struct Demo05ImageAnimator {
  build() {
    Row() {
      Column() {
        ImageAnimator()
          .images(Array.from(Array(37), (item: string, index: number) => {
            // 图片路径不能含中文
            return { src: $r(`app.media.loading_${index + 1}`) } as ImageFrameInfo
          }))
          .duration(3000)
          .state(AnimationStatus.Running)
          .fillMode(FillMode.None)
          .iterations(-1)
          // 必须有宽高
          .width(340)
          .aspectRatio(1)
      }
      .width('100%')
    }
    .height('100%')
  }
}