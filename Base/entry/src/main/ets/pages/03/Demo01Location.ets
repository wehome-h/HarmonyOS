import { abilityAccessCtrl, common } from '@kit.AbilityKit'
import { geoLocationManager } from '@kit.LocationKit'

@Entry
@ComponentV2
struct Demo01Location {
  private context: common.UIAbilityContext = this.getUIContext().getHostContext() as common.UIAbilityContext
  @Local result: geoLocationManager.Location = {} as geoLocationManager.Location

  build() {
    Column({ space: 20 }) {
      Button('向用户申请权限')
        .onClick(async () => {
          // 实际项目中该步骤放在 aboutToAppear 中执行
          const manager = abilityAccessCtrl.createAtManager()
          await manager.requestPermissionsFromUser(this.context, [
            "ohos.permission.APPROXIMATELY_LOCATION"
          ])
        })

      Text(`经纬度：${this.result.latitude} - ${this.result.longitude}`)
      Button('获取经纬度')
        .onClick(async () => {
          // 需要先向用户申请权限
          this.result = await geoLocationManager.getCurrentLocation()
        })

      Button('二次申请权限')
        .onClick(() => {
          const manager = abilityAccessCtrl.createAtManager()
          manager.requestPermissionOnSetting(this.context, [
            "ohos.permission.APPROXIMATELY_LOCATION"
          ])
        })

      Button('跳转到系统设置页')
        .onClick(() => {
          this.context.startAbility({
            deviceId: '',
            bundleName: 'com.huawei.hmos.settings',
            abilityName: 'com.huawei.hmos.settings.MainAbility',
            uri: 'application_info_entry',
            parameters: {
              pushParams: 'com.wehome.base'
            }
          })
        })
    }
    .height('100%')
    .width('100%')
  }
}