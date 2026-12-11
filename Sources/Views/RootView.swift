import SwiftData
import SwiftUI

struct RootView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var selection: Tab = .home
    @State private var isPresentingItemEditor = false
    @State private var isPresentingWishEditor = false

    /// CI 截图用启动参数切页，真机不会带这些参数
    enum Tab: String {
        case home
        case stats
        case wish
    }

    var body: some View {
        TabView(selection: $selection) {
            HomeView()
                .tabItem { Label("物品", systemImage: "square.grid.2x2.fill") }
                .tag(Tab.home)

            StatsView()
                .tabItem { Label("统计", systemImage: "chart.pie.fill") }
                .tag(Tab.stats)

            WishListView()
                .tabItem { Label("心愿", systemImage: "heart.fill") }
                .tag(Tab.wish)
        }
        .overlay(alignment: .bottomTrailing) {
            if selection != .stats {
                addButton
            }
        }
        .sheet(isPresented: $isPresentingItemEditor) {
            NavigationStack {
                ItemEditorView(item: nil)
            }
        }
        .sheet(isPresented: $isPresentingWishEditor) {
            NavigationStack {
                WishEditorView(wish: nil)
            }
        }
        .task {
            TagSeeder.seedIfNeeded(in: modelContext)
            DemoSeeder.seedIfNeeded(in: modelContext)
            if let requested = Self.requestedTab {
                selection = requested
            }
        }
    }

    /// 独立于底部导航条的黑底圆形加号：在物品页添加物品，在心愿页添加心愿
    private var addButton: some View {
        Button {
            if selection == .wish {
                isPresentingWishEditor = true
            } else {
                isPresentingItemEditor = true
            }
        } label: {
            Image(systemName: "plus")
                .font(.title2.weight(.semibold))
                .foregroundStyle(.white)
                .frame(width: 56, height: 56)
                .background(Color.black, in: Circle())
                .shadow(color: .black.opacity(0.28), radius: 10, x: 0, y: 4)
        }
        .buttonStyle(PressScaleButtonStyle())
        .padding(.trailing, 20)
        .padding(.bottom, 76)
    }

    private static var requestedTab: Tab? {
        let arguments = ProcessInfo.processInfo.arguments
        guard let index = arguments.firstIndex(of: "-ItemTrackerTab"), index + 1 < arguments.count else {
            return nil
        }
        return Tab(rawValue: arguments[index + 1])
    }
}
