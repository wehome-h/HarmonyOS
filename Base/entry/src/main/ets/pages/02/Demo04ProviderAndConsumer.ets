@Entry
@ComponentV2
struct Demo04ProviderAndConsumer {
  @Provider('payMoney') money: number = 20000
  @Provider('reduceMoney') onReduce: (money: number) => void = (money: number) => {
    this.money -= money
  }

  build() {
    Column({ space: 20 }) {
      Column({ space: 10 }) {
        Text('father: ' + this.money)
        Button('存100块')
          .onClick(() => {
            this.money += 100
          })
      }

      ChildComponent()
    }
    .height('100%')
    .width('100%')
  }
}

@ComponentV2
struct ChildComponent {
  @Consumer('payMoney') money: number = 0
  @Consumer('reduceMoney') reduce: (money: number) => void = (money: number) => {

  }

  build() {
    Column({ space: 10 }) {
      Text('child儿子: ' + this.money)
      Button('花100块')
        .onClick(() => {
          this.reduce(100)
        })

      ChildChild()
    }
    .padding(20)
    .backgroundColor(Color.Pink)
  }
}

@ComponentV2
struct ChildChild {
  @Consumer('payMoney') money: number = 0
  @Consumer('reduceMoney') reduce: (money: number) => void = (money: number) => {

  }

  build() {
    Column({ space: 10 }) {
      Text('ChildChild孙子: ' + this.money)
      Button('花100块')
        .onClick(() => {
          this.reduce(100)
        })
    }
    .padding(20)
    .backgroundColor(Color.Orange)
  }
}