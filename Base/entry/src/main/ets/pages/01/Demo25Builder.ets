@Entry
@ComponentV2
struct Demo25Builder {
  @Local list: string[] = ['A', 'B', 'C', 'D', 'E', 'F']

  @Builder
  rowItem(item: string) {
    Row() {
      Text(item + ' .选项')
        .fontSize(20)
    }
    .width('100%')
    .padding(20)
    .borderRadius(8)
    .backgroundColor('#ccc')
  }

  build() {
    Column({ space: 20 }) {
      ForEach(this.list, (item: string) => {
        this.rowItem(item)
      })
    }
    .height('100%')
    .width('100%')
    .padding(20)
  }
}