import SwiftUI

@main
struct LiquidGlassPlaygroundApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                ContentView()
                    .tabItem {
                        Label("Toolbar", systemImage: "capsule")
                    }
                VariantsView()
                    .tabItem {
                        Label("Variants", systemImage: "square.grid.2x2")
                    }
            }
        }
    }
}
