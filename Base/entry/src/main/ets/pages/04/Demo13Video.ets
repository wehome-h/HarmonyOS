@Entry
@ComponentV2
struct Demo13Video {
  build() {
    Row() {
      Column() {
        Video({
          src: 'https://video19.ifeng.com/video09/2024/05/23/p7199260608686989961-0-122707.mp4'
        })
      }
      .height('100%')
    }
    .width('100%')
  }
}