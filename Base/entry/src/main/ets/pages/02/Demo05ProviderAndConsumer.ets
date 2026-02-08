interface ICar {
  brand: string
  price: number
}

@ObservedV2
class Car implements ICar {
  @Trace brand: string
  @Trace price: number

  constructor(model: ICar) {
    this.brand = model.brand
    this.price = model.price
  }
}

@Entry
@ComponentV2
struct Demo05ProviderAndConsumer {
  @Provider('car') car: Car = new Car({
    brand: '小米su7',
    price: 299999
  })

  build() {
    Column({ space: 10 }) {
      Text(this.car.brand + ' - ' + this.car.price)
        .fontSize(30)
      Row({ space: 10 }) {
        Button('修改价格')
          .onClick(() => {
            this.car.price += 10000
          })
        Button('换车')
          .onClick(() => {
            this.car.brand = '小米yu7'
          })
      }

      ChildCar()
    }
    .height('100%')
    .width('100%')
  }
}

@ComponentV2
struct ChildCar {
  build() {
    Column() {
      ChildChildCar()
    }
    .padding(20)
    .backgroundColor(Color.Pink)
  }
}

@ComponentV2
struct ChildChildCar {
  @Consumer('car') car: Car = {} as ICar

  build() {
    Column({ space: 10 }) {
      Text(this.car.brand + ' - ' + this.car.price)
        .fontSize(20)
      Row({ space: 10 }) {
        Button('修改价格')
          .onClick(() => {
            this.car.price += 10000
          })
        Button('换车')
          .onClick(() => {
            this.car.brand = '小米su7Max'
          })
      }
    }
    .padding(30)
    .backgroundColor(Color.Orange)
  }
}