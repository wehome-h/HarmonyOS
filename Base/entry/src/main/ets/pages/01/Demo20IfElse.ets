@Entry
@ComponentV2
struct Demo20IfElse {
  @Local flag: boolean = false

  build() {
    Column({ space: 20 }) {
      Toggle({
        type: ToggleType.Switch,
        isOn: this.flag!!
      })
        .width(60)
        .height(30)

      // 1. 控制是否渲染
      if (this.flag) {
        Image($r('app.media.dog'))
          .width(100)
          .aspectRatio(1)
      } else {
        Image($r('app.media.cat'))
          .width(100)
          .aspectRatio(1)
      }

      // 2. 控制宽高/透明度
      Column()
        .width(this.flag ? 300 : 0)
        .height(this.flag ? 300 : 0)
        .opacity(this.flag ? 1 : 0)
        .backgroundColor(Color.Orange)
        .animation({
          duration: 500
        })

      // 3. visibility 属性控制
      Image($r('app.media.dog'))
        .width(100)
        // 隐藏（不显示也会占位置，不影响其他元素排列的话优先使用这个，性能高）
        // Hidden 隐藏也会占位置，None 隐藏不占位置，类似于 if 的效果
        .visibility(this.flag ? Visibility.Visible : Visibility.Hidden)

      Column()
        .width(100)
        .aspectRatio(1)
        .backgroundColor(Color.Pink)
    }
    .height('100%')
    .width('100%')
  }
}