@Entry
@ComponentV2
struct Demo15Video {
  @Local speed: number = 1

  build() {
    Tabs() {
      TabContent() {
        Column({ space: 20 }) {
          Video({
            src: $rawfile('publish.mp4'),
            currentProgressRate: this.speed
          })
            .width('100%')
            .aspectRatio(1)

          Slider({
            value: this.speed!!,
            min: 0.75,
            max: 2,
            step: 0.25,
            style: SliderStyle.InSet
          })

          Text(this.speed + '倍速')
            .fontSize(14)
            .textAlign(TextAlign.Center)
            .width('100%')
        }
        .width('100%')
      }
      .tabBar('本地视频')

      TabContent() {
        Video({
          src: 'https://video19.ifeng.com/video09/2024/05/23/p7199260608686989961-0-122707.mp4'
        })
      }
      .tabBar('在线视频')
    }
  }
}