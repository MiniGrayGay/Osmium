import { url, util } from '@kit.ArkTS'
import { webview } from '@kit.ArkWeb'

const entryUrl = 'https://feedback.osmium.org.cn/client'
const manualUrl = 'https://web.osmium.org.cn/?feedback=login'
const guard = "if (window === top && location.href === '" + entryUrl + "') "
const key = 'osmiumFeedbackUrl'
const popupKey = 'osmiumFeedbackPopupUrl'
const authHosts = new Set<string>([
  'api.osmium.org.cn', 'accounts.google.com', 'github.com', 'login.microsoftonline.com',
  'login.live.com', 'appleid.apple.com', 'account.apple.com', 'graph.qq.com',
  'open.weixin.qq.com', 'xui.ptlogin2.qq.com'
])

export class FeedbackWebViewHost {
  postMessage(message: string): void {
    FeedbackWebView.auth(message)
  }
}

export class FeedbackWebView {
  private static controller?: webview.WebviewController
  private static pending?: (ok: boolean) => void
  private static address = ''
  private static ticket = ''
  private static target = 'report'
  private static payload?: Uint8Array
  private static generation = 0

  static open(ticket: string, target: string, payload: Uint8Array): Promise<boolean> {
    if (this.pending || payload.length > 10000000 ||
      (target !== 'report' && target !== 'mine' && target !== 'suggest') ||
      (target === 'suggest' && payload.length > 0) ||
      (ticket.length === 0 ? payload.length > 0 : !/^fb_[A-Za-z0-9_-]{43}\.[A-Za-z0-9_-]{43}$/.test(ticket))) {
      return Promise.resolve(false)
    }
    this.generation++
    this.ticket = ticket
    this.target = target
    this.payload = payload
    return new Promise<boolean>((resolve) => {
      FeedbackWebView.pending = resolve
      AppStorage.setOrCreate('osmiumFeedbackSuggest', target === 'suggest')
      AppStorage.setOrCreate(key, entryUrl)
    })
  }

  static intercept(address: string, mainFrame: boolean, popup: boolean): boolean {
    if (address === 'about:blank') return mainFrame && !popup
    try {
      const parsed = url.URL.parseURL(address)
      if (!/^https:\/\/[a-z0-9.-]+(:443)?([/?#]|$)/i.test(address) || parsed.protocol !== 'https:') return true
      const host = parsed.hostname.toLowerCase()
      if (host === 'feedback.osmium.org.cn' || host === 'web.osmium.org.cn') return false
      if (popup && authHosts.has(host)) return false
      return mainFrame || !/(^|\.)(geetest|geevisit|gsensebot)\.com$/i.test(host)
    } catch (_) {
      return true
    }
  }

  static pageStarted(address: string): void {
    this.address = address
    if (address.startsWith('https://feedback.osmium.org.cn/')) AppStorage.setOrCreate(popupKey, '')
  }

  static async pageFinished(address: string, controller: webview.WebviewController): Promise<void> {
    if (!this.pending || this.intercept(address, true, false)) return
    this.address = address
    this.controller = controller
    if (address !== entryUrl || !this.payload) return
    const generation = this.generation
    const payload = this.payload
    const ticket = this.ticket
    const target = this.target
    this.payload = undefined
    this.ticket = ''
    try {
      if (!ticket) {
        await controller.runJavaScript(guard + "window.osmiumFeedbackManual('" + target + "');")
        return
      }
      const step = 96 * 1024
      const codec = new util.Base64Helper()
      for (let start = 0; start < payload.length; start += step) {
        if (this.generation !== generation || this.address !== entryUrl) return
        const data = codec.encodeToStringSync(payload.subarray(start, Math.min(start + step, payload.length)))
        await controller.runJavaScript(guard + "window.osmiumFeedbackChunk('" + data + "');")
      }
      if (this.generation === generation && this.address === entryUrl) {
        await controller.runJavaScript(guard + "void window.osmiumFeedbackLogin('" + ticket + "','" + target + "');")
      }
    } catch (_) {
      if (this.generation === generation) this.close(false)
    }
  }

  static auth(message: string): void {
    if (typeof message !== 'string' || message.length > 2048 || this.address !== manualUrl || !this.pending) return
    if (message === 'close') {
      AppStorage.setOrCreate(popupKey, '')
      return
    }
    if (AppStorage.get<string>(popupKey) || this.intercept(message, true, true)) return
    if (/^https:\/\/api\.osmium\.org\.cn\/(captcha\/[a-z0-9_-]+|api\/auth\/oauth\/launch)(\?|$)/i.test(message)) {
      AppStorage.setOrCreate(popupKey, message)
    }
  }

  static closePopup(): void {
    AppStorage.setOrCreate(popupKey, '')
    this.controller?.runJavaScript("window.dispatchEvent(new Event('osmium-feedback-auth-closed'));").catch(() => {})
  }

  static close(ok: boolean = true): void {
    this.generation++
    this.address = ''
    this.controller = undefined
    this.ticket = ''
    this.payload = undefined
    AppStorage.setOrCreate(popupKey, '')
    AppStorage.setOrCreate(key, '')
    AppStorage.setOrCreate('osmiumFeedbackSuggest', false)
    const complete = this.pending
    this.pending = undefined
    complete?.(ok)
  }
}
