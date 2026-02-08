import { common, Want } from '@kit.AbilityKit'
import { BusinessError } from '@ohos.base'

@Entry
@ComponentV2
struct Index {
  // 1. 获取上下文对象
  context: common.UIAbilityContext = this.getUIContext().getHostContext() as common.UIAbilityContext

  build() {
    Column({ space: 20 }) {
      Button('跳转到 SecondAbility')
        .onClick(() => {
          // 2. 准备 want 类型的对象并设置属性
          let want: Want = {
            deviceId: '', // deviceId 为空表示本设备
            bundleName: 'com.wehome.base', // AppScope/app.json5 确认
            moduleName: 'entry', // moduleName 非必选
            abilityName: 'SecondAbility', // src/main/module.json5 确认
            parameters: {
              // 自定义信息
              info: '来自 EntryAbility Page_UIAbilityComponentsInteractive页面'
            }
          }
          // 3. 通过上下文对象拉起对应的 Ability
          this.context.startAbility(want).then(() => {
            console.log('startAbility success.')
          })
            .catch((error: BusinessError) => {
              console.log('startAbility failed.')
            })
        })

      Button('跳转到另外的 Ability')
        .onClick(() => {
          let want: Want = {
            deviceId: '',
            bundleName: 'com.wehome.base',
            moduleName: 'secondApplication',
            abilityName: 'SecondApplicationAbility',
            parameters: {
              // 自定义信息
              info: '来自EntryAbility Page_UIAbilityComponentsInteractive页面'
            }
          }

          this.context.startAbility(want)
            .then(() => {
              console.log('startAbility success.')
            })
            .catch((error: BusinessError) => {
              console.log('startAbility failed.')
            })
        })
    }
    .height('100%')
    .width('100%')
  }
}