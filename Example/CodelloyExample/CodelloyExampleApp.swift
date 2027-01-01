import CodelloySDK
import SwiftUI

@main
struct CodelloyExampleApp: App {
    @State private var openedURL: String?
    @State private var source = ""

    init() {
        Codelloy.configure(CodelloyConfig(key: Keys.codelloy))
    }

    var body: some Scene {
        WindowGroup {
            VStack(spacing: 8) {
                Text(openedURL ?? "No link yet. Open a link on your link domain.")
                    .textSelection(.enabled)
                Text(source)
            }
            .padding()
            .onOpenURL { url in
                // handleLink returns false for a URL with your own scheme. Your app opens it.
                if !Codelloy.handleLink(url), url.scheme == "codelloyexample" {
                    open(url.absoluteString, source: "Custom scheme")
                }
            }
            .onContinueUserActivity(NSUserActivityTypeBrowsingWeb) { _ = Codelloy.handleLink($0) }
            .task {
                Codelloy.onLink { link in
                    open(link.url, source: link.isDeferred ? "Deferred link" : "Direct link")
                }
            }
        }
    }

    /// Open the screen for the URL here. The example shows the URL.
    private func open(_ url: String, source: String) {
        openedURL = url
        self.source = source
    }
}
