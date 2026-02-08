import { media } from '@kit.MediaKit'
import { common } from '@kit.AbilityKit'

@Entry
@ComponentV2
struct Demo16VideoController {
  @Local currentSpeed: number = 1
  @Local isMuted: boolean = false
  @Local showController: boolean = false
  @Local currentTime: number = 0
  @Local videoTime: number = 0
  @Local previewUri: PixelMap = {} as PixelMap
  private controller: VideoController = new VideoController()
  private context: common.UIAbilityContext = this.getUIContext().getHostContext() as common.UIAbilityContext

  build() {
    Row() {
      Column({ space: 20 }) {
        Video({
          // 视频源
          src: $rawfile('publish.mp4'),
          // 封面图
          previewUri: $r('app.media.dog'),
          // 倍速 0.75 ~ 2, 0.25 一个档
          currentProgressRate: this.currentSpeed,
          // 控制器
          controller: this.controller
        })
          .height(400)
          // 填充模式
          .objectFit(ImageFit.Contain)
          // 自动播放
          .autoPlay(true)
          // 循环播放
          .loop(true)
          // 是否静音
          .muted(this.isMuted)
          // 是否展示控制栏
          .controls(this.showController)
          .onAppear(async () => {
            // 获取视频的内部的截图
            const generator = await media.createAVImageGenerator()
            generator.fdSrc = await this.context.resourceManager.getRawFd('publish.mp4')
            const previewUri =
              await generator.fetchFrameByTime(5000, media.AVImageQueryOptions.AV_IMAGE_QUERY_NEXT_SYNC, {
                width: 300,
                height: 400
              })
            this.previewUri = previewUri
          })
          // 视频准备好了可以获取视频的时长
          .onPrepared((time) => {
            this.videoTime = time.duration
          })
          // 视频播放中可以获取播放的时长
          .onUpdate((time) => {
            this.currentTime = time.time
          })
          // 根据是否全屏判断是否展示控制条
          .onFullscreenChange((screen) => {
            this.controller.requestFullscreen(true)
            this.showController = true
          })

        Row() {
          Button('全屏')
            .onClick(() => {
              this.controller.requestFullscreen(true)
            })
          // 一般不需要手动全屏, 可以过几秒自动退出, 提示该充值了
          Button('退出全屏')
            .onClick(() => {
              this.controller.exitFullscreen()
            })
        }

        Row({ space: 20 }) {
          Text('播放进度: ')
          Slider({
            value: this.currentTime!!,
            min: 0,
            max: this.videoTime
          })
            .layoutWeight(1)
            // 改变时设置视频播放时长
            .onChange((value) => {
              this.controller.setCurrentTime(value)
            })
        }
        .padding(20)

        Row({ space: 20 }) {
          Text('播放速度: ')
          Slider({
            value: this.currentSpeed!!,
            min: 0.75,
            max: 2,
            step: 0.25
          })
            .layoutWeight(1)
        }
        .padding(20)

        Row({ space: 20 }) {
          Button('播放')
            .onClick(() => {
              this.controller.start()
            })

          Button('暂停')
            .onClick(() => {
              this.controller.pause()
            })

          Button('停止')
            .onClick(() => {
              this.controller.stop()
            })

          Button('静音')
            .onClick(() => {
              this.isMuted = !this.isMuted
            })
        }
      }
      .width('100%')
    }
    .height('100%')
  }
}