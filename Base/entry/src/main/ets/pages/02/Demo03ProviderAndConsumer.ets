@Entry
@ComponentV2
struct Demo03ProviderAndConsumer {
  build() {
    Column() {

    }
    .height('100%')
    .width('100%')
  }
}

@ComponentV2
struct Parent {
  // 定义 aliasName，使用属性名 'str' 作为 aliasName
  @Provider() str: string = 'hello'

  build() {

  }
}

@ComponentV2
struct Child {
  // 定义 aliasName 为 'str'，使用 aliasName 去寻找
  // 能够在 Parent 组件上找到，使用 @Provider 的值 'hello'
  @Consumer('str') str: string = 'world'

  build() {

  }
}