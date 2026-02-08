import { ErrorEvent, MessageEvents, ThreadWorkerGlobalScope, worker } from '@kit.ArkTS'
import { emitter, request } from '@kit.BasicServicesKit'
import { common } from '@kit.AbilityKit'
import { MessageInfo } from '../pages/04/Demo21Worker'

const workerPort: ThreadWorkerGlobalScope = worker.workerPort

/**
 * Defines the event handler to be called when the worker thread receives a message sent by the host thread.
 * The event handler is executed in the worker thread.
 *
 * @param e message data
 */
workerPort.onmessage = (e: MessageEvents) => {
  console.log('test-progress', 'onmessage')
  const work = e.data as MessageInfo
  if (work.work === 'start') {
    //   2.声明要做的事
    downLoadFile(work.context as common.UIAbilityContext, (progress) => {
      // 要告诉页面这个下载进度
      workerPort.postMessage({
        progress
      })
    })
  }
}

/**
 * Defines the event handler to be called when the worker receives a message that cannot be deserialized.
 * The event handler is executed in the worker thread.
 *
 * @param e message data
 */
workerPort.onmessageerror = (e: MessageEvents) => {
}

/**
 * Defines the event handler to be called when an exception occurs during worker execution.
 * The event handler is executed in the worker thread.
 *
 * @param e error message
 */
workerPort.onerror = (e: ErrorEvent) => {
}

let task: request.DownloadTask = {} as request.DownloadTask

async function downLoadFile(context: common.UIAbilityContext, cb: (progress: string) => void) {
   task = await request.downloadFile(context, {
    url: 'https://contentcenter-vali-drcn.dbankcdn.cn/pvt_2/DeveloperAlliance_package_901_9/5c/v3/WuDrulhFToGmUhUc4bvFlg/devecostudio-windows-6.0.0.868.zip?HW-CC-KV=V1&HW-CC-Date=20251111T191442Z&HW-CC-Expire=7200&HW-CC-Sign=48E20BB2C0E83B41FE563AC5A73AC616417449441323739576C3906603B5BE9D',
    filePath: context.cacheDir + '/test.zip'
  })
  task.on('progress', (current, total) => {
    // cb((current / total * 100).toFixed(2) + '%')
    emitter.emit('worker', {
      data: {
        progress: (current / total * 100).toFixed(2) + '%'
      }
    })

    if (current === total) {
      workerPort.close()
    }
  })

  emitter.on('close', () => {
    workerPort.close()
  })
}