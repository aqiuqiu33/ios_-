import SwiftData
import SwiftUI

struct RootView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var selection: Tab = .home

    /// CI 截图用启动参数切页，真机不会带这些参数
    enum Tab: String {
        case home
        case stats
    }

    var body: some View {
        TabView(selection: $selection) {
            HomeView()
                .tabItem { Label("物品", systemImage: "square.grid.2x2.fill") }
                .tag(Tab.home)

            StatsView()
                .tabItem { Label("统计", systemImage: "chart.pie.fill") }
                .tag(Tab.stats)
        }
        .task {
            TagSeeder.seedIfNeeded(in: modelContext)
            DemoSeeder.seedIfNeeded(in: modelContext)
            if let requested = Self.requestedTab {
                selection = requested
            }
        }
    }

    private static var requestedTab: Tab? {
        let arguments = ProcessInfo.processInfo.arguments
        guard let index = arguments.firstIndex(of: "-ItemTrackerTab"), index + 1 < arguments.count else {
            return nil
        }
        return Tab(rawValue: arguments[index + 1])
    }
}
