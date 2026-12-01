import SwiftUI

struct ContentView: View {
    private static let base = "http://10.7.0.1:3333"
    @State private var path = "/"
    @State private var reloadToken = 0
    @State private var loadFailed = false

    private var currentURL: URL { URL(string: Self.base + path)! }

    var body: some View {
        NavigationStack {
            ZStack {
                TerminalWebView(url: currentURL, reloadToken: $reloadToken, loadFailed: $loadFailed)
                    .ignoresSafeArea(edges: .bottom)

                if loadFailed {
                    VStack(spacing: 12) {
                        Image(systemName: "wifi.exclamationmark")
                            .font(.system(size: 40))
                        Text("连不上终端")
                            .font(.headline)
                        Text("服务器只在 WireGuard 内网开放。\n先连上 VPS 的 WireGuard，再点重试。")
                            .font(.subheadline)
                            .multilineTextAlignment(.center)
                            .foregroundStyle(.secondary)
                        Button("重试") {
                            loadFailed = false
                            reloadToken += 1
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color.black)
                }
            }
            .navigationTitle("TradeBobby")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItemGroup(placement: .bottomBar) {
                    Button(path == "/" ? "终端 ✓" : "终端") { path = "/" }
                    Spacer()
                    Button(path == "/live" ? "Live ✓" : "Live") { path = "/live" }
                    Spacer()
                    Button {
                        loadFailed = false
                        reloadToken += 1
                    } label: {
                        Image(systemName: "arrow.clockwise")
                    }
                }
            }
        }
    }
}
