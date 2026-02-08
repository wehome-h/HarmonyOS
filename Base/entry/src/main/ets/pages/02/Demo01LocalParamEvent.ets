@Entry
@ComponentV2
struct Demo01LocalParamEvent {
  @Local money: number = 9999

  reduce(money: number) {
    this.money -= money
  }

  build() {
    Column({ space: 20 }) {
      Column({ space: 10 }) {
        Text('father: ' + this.money)
        Button('父亲存100块')
          .onClick(() => {
            this.money += 100
          })
      }
      .width(300)

      ChildComp({
        money: this.money,
        reduce: (money: number) => {
          this.reduce(money)
        }
      })
    }
    .height('100%')
    .width('100%')
  }
}

@ComponentV2
struct ChildComp {
  // 若不在本地初始化，则需要和 @Require 装饰器一起使用，要求必须从外部传入初始化
  @Require @Param money: number
  @Event reduce: (money: number) => void = (money: number) => {
  }

  build() {
    Column() {
      Text('child: ' + this.money)
      Button('花100块')
        .onClick(() => {
          // @Param 表示组件从外部传入的状态
          // 1. 父子组件之间的数据能够进行同步
          // 2. 不允许在组件内部直接修改变量本身
          //    修改值需使用 @Event 装饰器的能力
          // this.money -= 100

          this.reduce(100)
        })
    }
    .width(200)
    .padding(50)
    .backgroundColor(Color.Pink)
  }
}