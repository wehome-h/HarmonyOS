@Entry
@Component
struct Demo04StackBaidu {
  build() {
    Column() {
      Stack({ alignContent: Alignment.TopEnd }) {
        Image('https://www.baidu.com/img/PCtm_d9c8750bed0b3c7d089fa7d55720d6cf.png')
          .width(160)

        Text('鸿蒙版')
          .fontSize(12)
          .offset({
            x: -20,
            y: 30
          })
      }

      Row() {
        TextInput()
          .height(48)
          .layoutWeight(1)
          .border({
            width: 2,
            color: '#ccc',
            radius: {
              topLeft: 6,
              bottomLeft: 6
            }
          })

        Button('百度一下')
          .height(48)
          .type(ButtonType.Normal)
          .borderRadius({
            topRight: 6,
            bottomRight: 6
          })
      }
      .width('100%')
      .padding(20)
    }
    .width('100%')
    .height('100%')
    .padding({
      top: 50
    })
  }
}