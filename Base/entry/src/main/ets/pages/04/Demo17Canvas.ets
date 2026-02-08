@Entry
@ComponentV2
struct Demo17Canvas {
  // 2. 准备一根笔, 传入画布
  myPen: CanvasRenderingContext2D = new CanvasRenderingContext2D()

  drawLine() {
    // moveTo: 笔离开画布移动
    this.myPen.moveTo(0, 0)
    // lineTo: 笔在画布移动
    this.myPen.lineTo(100, 100)
    // 线宽
    this.myPen.lineWidth = 4
    // 线条颜色
    this.myPen.strokeStyle = 'red'
    // 绘制
    this.myPen.stroke()
  }

  build() {
    Row() {
      Column() {
        // 1. 准备一个画布
        Canvas(this.myPen)
          .width('100%')
          .height(300)
          .backgroundColor(Color.Gray)
          .onReady(() => {
            // 3. 准备好后就可以进行绘画了
            this.drawLine()
          })
      }
      .height('100%')
    }
    .width('100%')
  }
}