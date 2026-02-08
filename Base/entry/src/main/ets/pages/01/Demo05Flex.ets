import { LengthMetrics } from '@kit.ArkUI'

@Entry
@Component
struct Demo05Flex {
  build() {
    Column({ space: 15 }) {
      Text('阶段选择')
        .fontSize(18)
        .fontWeight(FontWeight.Bold)

      Flex({ wrap: FlexWrap.Wrap, space: { main: LengthMetrics.vp(10), cross: LengthMetrics.vp(10) } }) {
        Text('ArkUI')
          .fontSize(14)
          .padding(10)
          .backgroundColor('#eee')

        Text('ArkTS')
          .fontSize(14)
          .padding(10)
          .backgroundColor('#eee')

        Text('界面开发')
          .fontSize(14)
          .padding(10)
          .backgroundColor('#eee')

        Text('系统能力')
          .fontSize(14)
          .padding(10)
          .backgroundColor('#eee')

        Text('权限控制')
          .fontSize(14)
          .padding(10)
          .backgroundColor('#eee')

        Text('元服务')
          .fontSize(14)
          .padding(10)
          .backgroundColor('#eee')
      }
    }
    .height('100%')
    .width('100%')
    .padding(20)
    .alignItems(HorizontalAlign.Start)
  }
}