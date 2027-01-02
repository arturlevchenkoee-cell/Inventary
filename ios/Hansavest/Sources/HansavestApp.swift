// Native wrapper for the Hansavest web app.
import SwiftUI
import WebKit

@main
struct HansavestApp: App {
    var body: some Scene {
        WindowGroup {
            HansavestWebView()
                .ignoresSafeArea(.container, edges: .bottom)
        }
    }
}

struct HansavestWebView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        configuration.websiteDataStore = .default()

        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.navigationDelegate = context.coordinator
        webView.isOpaque = false
        webView.backgroundColor = .systemBackground
        webView.scrollView.contentInsetAdjustmentBehavior = .never

        if let appURL = Bundle.main.url(forResource: "index", withExtension: "html") {
            webView.loadFileURL(
                appURL,
                allowingReadAccessTo: appURL.deletingLastPathComponent()
            )
        } else {
            let html = """
            <!doctype html>
            <html lang="ru"><meta charset="utf-8">
            <meta name="viewport" content="width=device-width, initial-scale=1">
            <body style="font: -apple-system-body; padding: 32px">
            <h2>Hansavest</h2>
            <p>Не удалось найти локальный файл приложения.</p>
            </body></html>
            """
            webView.loadHTMLString(html, baseURL: nil)
        }

        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}

    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    final class Coordinator: NSObject, WKNavigationDelegate {
        func webView(
            _ webView: WKWebView,
            createWebViewWith configuration: WKWebViewConfiguration,
            for navigationAction: WKNavigationAction,
            windowFeatures: WKWindowFeatures
        ) -> WKWebView? {
            if navigationAction.targetFrame == nil {
                webView.load(navigationAction.request)
            }
            return nil
        }
    }
}
