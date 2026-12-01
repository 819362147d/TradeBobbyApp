# TradeBobby 终端 — iOS 原生壳 (L3)

Swift/SwiftUI + WKWebView 薄壳，加载跑在 Pablo 的 BAGEVM VPS 上的
TradeBobbyTerminal（SoCloseSociety/TradeBobbyTerminal）。

- 地址写死 `http://10.7.0.1:3333/`：服务器只监听 WireGuard 网卡，
  所以必须先连 VPS 的 WireGuard 才能打开（连不上时有中文提示+重试）。
- 底部栏：终端 `/` 与实时 orderflow `/live` 切换 + 刷新。
- 外链（如 TradingView）跳 Safari，内网地址留在 App 内。
- ATS 只对 10.7.0.1 开了 http 例外，其余任意加载关闭。
- Bundle ID：`personal.tradebobby.terminal`，iOS 16+，仅 iPhone。

构建：GitHub Actions（macos-26 + XcodeGen + xcodebuild 关签名）出未签名 IPA，
Pablo 自签安装（L4 留空，与 RelayBridge 同一套流程）。
