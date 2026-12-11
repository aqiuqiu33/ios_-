import SwiftData
import SwiftUI

@main
struct ItemTrackerApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
        }
        .modelContainer(for: [Item.self, Tag.self, Wish.self])
    }
}
