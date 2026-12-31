import SwiftUI
import WebKit

@main
struct NewYearApp: App {
    @Environment(\.scenePhase) private var phase

    var body: some Scene {
        WindowGroup {
            ZStack {
                Color(red: 0.15, green: 0.16, blue: 0.18)
                    .ignoresSafeArea()
                // The page fills the whole screen and pads itself with
                // env(safe-area-inset-*), so it stays clear of the status area.
                CountdownView()
                    .ignoresSafeArea()
            }
            // White status icons, readable on the dark linen.
            .preferredColorScheme(.dark)
        }
        .onChange(of: phase) { newPhase in
            // Keep the screen on while the countdown is showing.
            UIApplication.shared.isIdleTimerDisabled = (newPhase == .active)
        }
    }
}

struct CountdownView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let view = WKWebView()
        view.isOpaque = false
        view.backgroundColor = UIColor(red: 0.15, green: 0.16, blue: 0.18, alpha: 1)
        view.scrollView.bounces = false
        view.scrollView.contentInsetAdjustmentBehavior = .never
        if let page = Bundle.main.url(forResource: "index", withExtension: "html") {
            view.loadFileURL(page, allowingReadAccessTo: page.deletingLastPathComponent())
        }
        return view
    }

    func updateUIView(_ view: WKWebView, context: Context) {}
}
