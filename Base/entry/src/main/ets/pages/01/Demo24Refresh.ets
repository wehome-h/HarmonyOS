@Entry
@ComponentV2
struct Demo24Refresh {
  @Local refreshing: boolean = false
  @Local list: number[] = Array(20).fill(Date.now())
  @Local loading: boolean = false
  scroller: Scroller = new Scroller()

  @Builder
  customRefreshComponent() {
    Stack() {
      Row() {
        LoadingProgress().height(32)
        Text("Refreshing...").fontSize(16).margin({ left: 20 })
      }
      .alignItems(VerticalAlign.Center)
    }
    .align(Alignment.Center)
    .clip(true)
    // 设置最小高度约束保证自定义组件高度随刷新区域高度变化时自定义组件高度不会低于minHeight。
    .constraintSize({ minHeight: 32 })
    .width("100%")
    .backgroundColor(Color.Pink)
  }

  build() {
    Column() {
      Refresh({ refreshing: this.refreshing!!, builder: this.customRefreshComponent }) {
        List({ scroller: this.scroller }) {
          ForEach(this.list, (item: number) => {
            ListItem() {
              Text(item.toString())
                .width('100%')
                .textAlign(TextAlign.Start)
            }
            .width('100%')
            .padding(20)
            .border({
              width: {
                bottom: 1
              },
              color: '#ccc'
            })
          })

          if (this.loading) {
            ListItem() {
              Text('正在拼命加载中...')
                .width('100%')
                .height(80)
                .textAlign(TextAlign.Center)
            }
          }
        }
        .width('100%')
        .layoutWeight(1)
        .onReachEnd(() => {
          if (this.loading) {
            return
          }

          this.loading = true
          this.scroller.scrollEdge(Edge.End)
          setTimeout(() => {
            this.loading = false
            this.list = [...this.list, ...Array(20).fill(Date.now())]
          }, 2000)
        })
      }
      .width('100%')
      .height('100%')
      .onRefreshing(() => {
        setTimeout(() => {
          this.refreshing = false
          this.list = Array(20).fill(Date.now())
        }, 2000)
      })
    }
    .height('100%')
    .width('100%')
  }
}