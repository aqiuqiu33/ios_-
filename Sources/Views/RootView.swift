import SwiftData
import SwiftUI

struct RootView: View {
    @Environment(\.modelContext) private var modelContext

    var body: some View {
        TabView {
            HomeView()
                .tabItem { Label("物品", systemImage: "square.grid.2x2.fill") }

            StatsView()
                .tabItem { Label("统计", systemImage: "chart.pie.fill") }
        }
        .task {
            TagSeeder.seedIfNeeded(in: modelContext)
            DemoSeeder.seedIfNeeded(in: modelContext)
        }
    }
}
