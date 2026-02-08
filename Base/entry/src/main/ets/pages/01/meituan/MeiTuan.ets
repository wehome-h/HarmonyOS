import { MeiTuanFooter } from './components/MeiTuanFooter'
import { MeiTuanHeader } from './components/MeiTuanHeader'
import { MeiTuanMain } from './components/MeiTuanMain'

@Entry
@Component
struct MeiTuan {
  build() {
    Column() {
      MeiTuanHeader()

      MeiTuanMain()
        .layoutWeight(1)
        .backgroundColor(Color.Green)

      MeiTuanFooter()
    }
    .height('100%')
    .width('100%')
  }
}