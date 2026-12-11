import Foundation
import SwiftData

@Model
final class Wish {
    var name: String
    var icon: String
    var price: Double
    var link: String
    var note: String
    var isFulfilled: Bool
    var fulfilledAt: Date?
    var createdAt: Date

    init(
        name: String = "",
        icon: String = "star",
        price: Double = 0,
        link: String = "",
        note: String = "",
        isFulfilled: Bool = false,
        fulfilledAt: Date? = nil
    ) {
        self.name = name
        self.icon = icon
        self.price = price
        self.link = link
        self.note = note
        self.isFulfilled = isFulfilled
        self.fulfilledAt = fulfilledAt
        self.createdAt = .now
    }
}

extension Wish {
    /// 填的是网址就能点开，填的是位置就当普通文字展示
    var linkURL: URL? {
        let trimmed = link.trimmingCharacters(in: .whitespacesAndNewlines)
        guard let url = URL(string: trimmed), let scheme = url.scheme, scheme.hasPrefix("http") else { return nil }
        return url
    }

    /// 心愿实现时自动带进物品里的备注，链接没有丢
    var itemNote: String {
        let trimmedLink = link.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedLink.isEmpty else { return note }
        return note.isEmpty ? "心愿单链接：\(trimmedLink)" : "\(note)\n心愿单链接：\(trimmedLink)"
    }
}
