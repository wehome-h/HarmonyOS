@Entry
@ComponentV2
struct Demo02VModel {
  @Local words: string = ''

  build() {
    Column({ space: 20 }) {
      InputComp({
        words: this.words!!
      })

      Text(this.words)
    }
    .height('100%')
    .width('100%')
    .padding(20)
  }
}

@ComponentV2
struct InputComp {
  @Param words: string = ''
  @Event $words: (words: string) => void = (words: string) => {
  }

  build() {
    Column() {
      TextInput({ text: this.words, placeholder: '请输入内容' })
        .height(48)
        .border({
          width: 2,
          color: Color.Blue
        })
        .onChange((value) => {
          this.$words(value)
        })
    }
  }
}