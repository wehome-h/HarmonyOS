import { logger } from '../commons/utils'

@Entry
@ComponentV2
struct LoggerDemo {
  build() {
    Row() {
      Column({ space: 20 }) {
        Button('debug 测试')
          .onClick(() => {
            logger.debug('debug', 'debug message')
          })
        Button('info 测试')
          .onClick(() => {
            logger.debug('info', 'info message')
          })
        Button('warn 测试')
          .onClick(() => {
            logger.debug('warn', 'warn message')
          })
        Button('error 测试')
          .onClick(() => {
            logger.debug('error', 'error message')
          })
      }
      .width('100%')
    }
    .height('100%')
  }
}