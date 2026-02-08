// 只能手动引入 animator
import animator, { AnimatorOptions, AnimatorResult } from '@ohos.animator'

@Entry
@ComponentV2
struct Demo03Animator {
  // 1. 准备动画参数
  CDAnimatorOptions: AnimatorOptions = {
    duration: 10 * 1000,
    easing: 'linear',
    delay: 0,
    fill: 'forwards',
    direction: 'normal',
    iterations: -1,
    // 上面的参数一个不能少
    // 下面的参数是动画的核心
    // 这里的起始只有一个值, 但是你可以自己定义这个值在哪里, 比如我们用在旋转角度
    // 那么起始角度是 0
    begin: 0,
    // 那么终止角度是 360
    end: 360
  }
  // 2. 准备动画类
  CDAnimator: AnimatorResult = animator.create(this.CDAnimatorOptions)

  // 3. 监听动画的值, 动态改变 @Local 的值引起 UI 更新从而产生动画
  aboutToAppear(): void {
    this.CDAnimator.onframe = (value) => {
      this.rotateAngle = value
    }
  }

  @Local rotateAngle: number = 0
  @Local isPlay: boolean = false

  build() {
    Row() {
      Column({ space: 20 }) {
        Image($r('app.media.dog'))
          .width(200)
          .aspectRatio(1)
          .borderRadius(100)
          .rotate({
            angle: this.rotateAngle
          })

        Button('播放/暂停')
          .onClick(() => {
            this.isPlay = !this.isPlay
            this.isPlay ? this.CDAnimator.play() : this.CDAnimator.pause()
          })
      }
      .width('100%')
    }
    .height('100%')
  }
}