import { AppStorageV2, window } from '@kit.ArkUI'
import { SavedContext } from '../../models'

class StatusBar {
  async setDarkBar() {
    await this.setBar({ statusBarContentColor: '#000000' })
  }

  async setLightBar() {
    await this.setBar({ statusBarContentColor: '#FFFFFF' })
  }

  async setBar(config: window.SystemBarProperties) {
    const ctx = AppStorageV2.connect(SavedContext)!.context
    const win = await window.getLastWindow(ctx)
    await win.setWindowSystemBarProperties(config)
  }
}

export const statusBar = new StatusBar()