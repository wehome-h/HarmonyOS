import { AppStorageV2, UIContext, window } from '@kit.ArkUI'
import { AreaHeight, SavedContext } from '../../models'

class FullScreen {
  async enable() {
    const ctx = AppStorageV2.connect(SavedContext)!.context
    // 获取顶层的 window 窗口对象
    const win = await window.getLastWindow(ctx)
    // 设置启动沉浸式布局
    await win.setWindowLayoutFullScreen(true)

    // 获取安全区的高度 getWindowAvoidArea
    const topArea = win.getWindowAvoidArea(window.AvoidAreaType.TYPE_SYSTEM)
    const bottomArea = win.getWindowAvoidArea(window.AvoidAreaType.TYPE_NAVIGATION_INDICATOR)
    const uiCtx = new UIContext()
    const topHeight = uiCtx.px2vp(topArea.topRect.height)
    const bottomHeight = uiCtx.px2vp(bottomArea.bottomRect.height)
    const areaHeight = AppStorageV2.connect(AreaHeight, () => new AreaHeight(0, 0))!
    areaHeight.topHeight = topHeight
    areaHeight.bottomHeight = bottomHeight
  }

  async disable() {
    const ctx = AppStorageV2.connect(SavedContext)!.context
    // 获取顶层的 window 窗口对象
    const win = await window.getLastWindow(ctx)
    // 设置关闭沉浸式布局
    await win.setWindowLayoutFullScreen(false)

    const areaHeight = AppStorageV2.connect(AreaHeight, () => new AreaHeight(0, 0))!
    areaHeight.topHeight = 0
    areaHeight.bottomHeight = 0
  }
}

export const fullScreen = new FullScreen()