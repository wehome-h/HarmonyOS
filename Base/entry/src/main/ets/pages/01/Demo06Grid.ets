@Entry
@Component
struct Demo06Grid {
  build() {
    Grid() {
      GridItemCom()
      GridItemCom()
      GridItemCom()
      GridItemCom()
      GridItemCom()
      GridItemCom()
      GridItemCom()
      GridItemCom()
      GridItemCom()
      GridItemCom()
      GridItemCom()
      GridItemCom()
      GridItemCom()
    }
    .height('100%')
    .width('100%')
    .columnsTemplate('1fr 1fr 1fr')
    .rowsGap(10)
    .columnsGap(10)
  }
}

@Component
struct GridItemCom {
  build() {
    GridItem() {
      Column() {
        Text('内容')
      }
      .width('100%')
      .height(200)
      .justifyContent(FlexAlign.Center)
      .backgroundColor(Color.Pink)
    }
  }
}