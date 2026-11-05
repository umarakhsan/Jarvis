import MWDATCore
import SwiftUI

@main
struct JarvisApp: App {
  @State private var launcher: JarvisLauncher
  @Environment(\.scenePhase) private var scenePhase

  init() {
    // The SDK reads the MWDAT dictionary from Info.plist here. It must run before
    // anything else touches Wearables.shared.
    do {
      try Wearables.configure()
    } catch {
      print("[Jarvis] Meta SDK would not configure: \(error)")
    }
    _launcher = State(initialValue: JarvisLauncher())
  }

  var body: some Scene {
    WindowGroup {
      ContentView(launcher: launcher)
        // Meta AI opens Jarvis through this link, both when you approve it during
        // registration and when you say "Hey Meta, open the Grok Bot app".
        .onOpenURL { url in launcher.handleOpenURL(url) }
        .task { launcher.start() }
    }
    .onChange(of: scenePhase) { _, phase in
      if phase == .active { launcher.appBecameActive() }
    }
  }
}
