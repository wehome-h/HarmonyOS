@Entry
@ComponentV2
struct Demo06Monitor {
  @Local username: string = '刘备'
  @Local age: number = 24

  // @Monitor('username')
  // onNameChange(monitor: IMonitor) {
  //   console.log('姓名变化了', this.username)
  // }

  // 监视多个变量 / 拿到变化前的值
  @Monitor('username','age')
  onInfoChange(monitor: IMonitor) {
    console.log(JSON.stringify(monitor.dirty))
    console.log(monitor.value('age')?.before?.toString())
    console.log(monitor.value('age')?.now?.toString())
    console.log(monitor.value('username')?.before?.toString())
    console.log(monitor.value('username')?.now?.toString())
  }

  build() {
    Column({ space: 20 }) {
      Text('姓名：' + this.username)
        .fontSize(30)
      Text('年龄：' + this.age)
        .fontSize(30)
      Button('修改姓名')
        .onClick(() => {
          this.username = '曹操'
        })
      Button('修改年龄')
        .onClick(() => {
          this.age++
        })

      Button('同时修改姓名和年龄')
        .onClick(() => {
          this.username = '董卓'
          this.age = 28
        })
    }
    .height('100%')
    .width('100%')
  }
}