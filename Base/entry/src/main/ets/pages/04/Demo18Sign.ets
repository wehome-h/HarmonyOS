import { common } from '@kit.AbilityKit'
import { fileIo as fs } from '@kit.CoreFileKit'
import { buffer } from '@kit.ArkTS'

@Entry
@ComponentV2
struct Demo18Sign {
  // 如果希望手势移动渲染得更加丝滑, 可以给画笔加上抗锯齿处理
  private myPen: CanvasRenderingContext2D = new CanvasRenderingContext2D(new RenderingContextSettings(true))
  private context: common.UIAbilityContext = this.getUIContext().getHostContext() as common.UIAbilityContext
  @Local canvasWidth: number = 0
  @Local canvasHeight: number = 0
  @Local imageUrl: string = ''

  build() {
    Row() {
      Column() {
        Canvas(this.myPen)
          .width(360)
          .height(300)
          .backgroundColor(Color.Pink)
          .onReady(() => {
            this.myPen.lineWidth = 2
            this.myPen.strokeStyle = 'red'
          })
          .onTouch((event) => {
            if (event.type === TouchType.Down) {
              this.myPen.beginPath()
              this.myPen.moveTo(event.touches[0].x, event.touches[0].y)
            } else if (event.type === TouchType.Move) {
              this.myPen.lineTo(event.touches[0].x, event.touches[0].y)
              this.myPen.stroke()
            } else if (event.type === TouchType.Up) {
              this.myPen.closePath()
            }
          })
          .onAreaChange((oldArea, newArea) => {
            this.canvasWidth = newArea.width as number
            this.canvasHeight = newArea.height as number
          })

        if (this.imageUrl) {
          Image(this.imageUrl)
            .width('100%')
        }

        Row() {
          Button('清空画布')
            .onClick(() => {
              this.myPen.clearRect(0, 0, this.canvasWidth, this.canvasHeight)
            })

          Button('保存图片')
            .onClick(() => {
              // 使用 canvas 转化的图片
              // this.imageUrl = this.myPen.toDataURL('image/jpg')
              // 使用下载到沙箱的图片
              const img = this.myPen.toDataURL('image/jpg')
              const filePath = this.context.tempDir + '/' + Date.now() + '.jpeg'
              const file = fs.openSync(filePath, fs.OpenMode.CREATE | fs.OpenMode.READ_WRITE)
              const base64Image = img.split(';base64,').pop()
              // 将 base64 数据解码为二进制数据
              const imgBuffer = buffer.from(base64Image, 'base64')
              fs.writeSync(file.fd, imgBuffer.buffer)
              fs.closeSync(file)
              this.imageUrl = 'file://' + filePath
            })

          Button('重签')
            .onClick(() => {
              this.myPen.clearRect(0, 0, this.canvasWidth, this.canvasHeight)
              this.imageUrl = ''
            })
        }

      }
      .width('100%')
    }
    .width('100%')
  }
}