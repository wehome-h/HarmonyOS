@Entry
@ComponentV2
struct Demo17ImageAndResource {
  build() {
    Column() {
      // 1. 本地自建目录
      Image("/assets/dog.png")
        .width(100)
        .height(100)

      // 2. media 目录
      Image($r('app.media.dog'))
        .width(100)
        .aspectRatio(1)

      // 3. 源目录
      Image($rawfile('dog.svg'))
        .width(100)
        .aspectRatio(1)

      // 4. 网络图片
      Image('https://qcloud.dpfile.com/pc/tDtlU13RHE3KUPgi1BKJRQRWVxtQFgSxDFd5SWK7g8ULeRH_uHl9qBQHIwIxPC2T.jpg')
        .width(100)

      // 5. 字体图标用法
      Image($r('app.media.dog'))
        .width(50)

      // 6. 系统内置图标用法
      Image($r('sys.media.ohos_ic_public_phone'))
        .width(50)
    }
    .height('100%')
    .width('100%')
  }
}