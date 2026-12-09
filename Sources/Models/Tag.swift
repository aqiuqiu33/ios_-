import Foundation
import SwiftData
import SwiftUI

@Model
final class Tag {
    var name: String
    var colorKey: String
    var icon: String
    var createdAt: Date

    @Relationship(deleteRule: .nullify, inverse: \Item.tag)
    var items: [Item]?

    init(name: String, colorKey: String = AssetColor.blue.rawValue, icon: String = "cpu") {
        self.name = name
        self.colorKey = colorKey
        self.icon = icon
        self.createdAt = .now
    }
}

extension Tag {
    var assetColor: Color {
        AssetColor(rawValue: colorKey)?.color ?? AssetColor.gray.color
    }

    static let uncategorizedName = "未分类"
    static let uncategorizedIcon = "tray"
}

enum TagPreset: String, CaseIterable {
    case digital = "数码"
    case appliance = "家电"
    case furniture = "家具"
    case apparel = "服饰"
    case transport = "交通"
    case collection = "收藏"

    var color: AssetColor {
        switch self {
        case .digital: return .blue
        case .appliance: return .cyan
        case .furniture: return .orange
        case .apparel: return .pink
        case .transport: return .green
        case .collection: return .purple
        }
    }

    var icon: String {
        switch self {
        case .digital: return "cpu"
        case .appliance: return "house"
        case .furniture: return "mug"
        case .apparel: return "tshirt"
        case .transport: return "car"
        case .collection: return "star"
        }
    }
}

enum TagSeeder {
    private static let didSeedKey = "didSeedDefaultTags"

    static func seedIfNeeded(in context: ModelContext) {
        let defaults = UserDefaults.standard
        guard !defaults.bool(forKey: didSeedKey) else { return }
        defaults.set(true, forKey: didSeedKey)

        for preset in TagPreset.allCases {
            context.insert(
                Tag(name: preset.rawValue, colorKey: preset.color.rawValue, icon: preset.icon)
            )
        }
        try? context.save()
    }
}
