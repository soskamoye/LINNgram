import SwiftUI

@main
struct AyuGramApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationView {
                AyuSettingsView()
            }
            .navigationViewStyle(.stack)
        }
    }
}
