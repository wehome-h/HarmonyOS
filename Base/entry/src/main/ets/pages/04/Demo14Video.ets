@Entry
@ComponentV2
struct Demo14Video {
  build() {
    Row() {
      Column() {
        Video({
          src: $rawfile('publish.mp4')
        })
          .width('100%')
          .aspectRatio(1.4)
          .objectFit(ImageFit.Contain)
      }
      .height('100%')
    }
    .width('100%')
  }
}