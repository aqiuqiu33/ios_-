import SwiftData
import SwiftUI

struct WishListView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Wish.createdAt, order: .reverse) private var wishes: [Wish]

    @State private var editingWish: Wish?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 12) {
                    Text("心愿单")
                        .font(.largeTitle.weight(.bold))
                        .padding(.bottom, 2)

                    if wishes.isEmpty {
                        Text("还没有心愿，点底部的加号添加第一个")
                            .font(.footnote)
                            .foregroundStyle(AppTheme.secondary)
                            .frame(maxWidth: .infinity)
                            .padding(.top, 32)
                    } else {
                        ForEach(wishes) { wish in
                            WishCardView(wish: wish)
                                .contextMenu {
                                    Button("编辑") { editingWish = wish }
                                    Button("删除", role: .destructive) { modelContext.delete(wish) }
                                }
                        }
                    }
                }
                .padding(.horizontal)
                .padding(.top, 12)
                .padding(.bottom, 96)
            }
            .background(AppTheme.page)
            .toolbar(.hidden, for: .navigationBar)
            .sheet(item: $editingWish) { wish in
                NavigationStack {
                    WishEditorView(wish: wish)
                }
            }
        }
    }
}

struct WishCardView: View {
    @Environment(\.modelContext) private var modelContext

    let wish: Wish

    private var fulfilledBinding: Binding<Bool> {
        Binding(
            get: { wish.isFulfilled },
            set: { setFulfilled($0) }
        )
    }

    var body: some View {
        Card {
            VStack(alignment: .leading, spacing: 10) {
                HStack(spacing: 12) {
                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                        .fill(AppTheme.accent.opacity(0.14))
                        .frame(width: 44, height: 44)
                        .overlay {
                            Image(systemName: wish.icon)
                                .font(.system(size: 18))
                                .foregroundStyle(AppTheme.accent)
                        }

                    VStack(alignment: .leading, spacing: 3) {
                        Text(wish.name)
                            .font(.subheadline.weight(.semibold))
                            .lineLimit(1)
                        Text(wish.price.currencyText)
                            .font(.footnote)
                            .foregroundStyle(AppTheme.secondary)
                    }

                    Spacer(minLength: 0)

                    if wish.isFulfilled {
                        Text("已实现")
                            .font(.caption2.weight(.medium))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 7)
                            .padding(.vertical, 4)
                            .background(AssetColor.green.color, in: RoundedRectangle(cornerRadius: 6, style: .continuous))
                    }
                }

                if !wish.link.isEmpty {
                    linkRow
                }

                if !wish.note.isEmpty {
                    Text(wish.note)
                        .font(.footnote)
                        .foregroundStyle(AppTheme.secondary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }

                Divider()

                HStack(spacing: 8) {
                    Text("已实现")
                        .font(.subheadline)
                    if let fulfilledAt = wish.fulfilledAt {
                        Text(fulfilledAt.shortDateText)
                            .font(.caption)
                            .foregroundStyle(AppTheme.secondary)
                    }
                    Spacer()
                    Toggle("已实现", isOn: fulfilledBinding)
                        .labelsHidden()
                }
            }
        }
    }

    @ViewBuilder
    private var linkRow: some View {
        if let url = wish.linkURL {
            Link(destination: url) {
                HStack(spacing: 6) {
                    Image(systemName: "link")
                    Text(wish.link)
                        .lineLimit(1)
                }
                .font(.footnote)
                .foregroundStyle(AppTheme.accent)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        } else {
            HStack(spacing: 6) {
                Image(systemName: "mappin.and.ellipse")
                Text(wish.link)
                    .lineLimit(2)
            }
            .font(.footnote)
            .foregroundStyle(AppTheme.secondary)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    /// 打开开关就记下实现时间，并把这件心愿按今天购入加进物品里；心愿本身留在心愿单
    private func setFulfilled(_ fulfilled: Bool) {
        if fulfilled {
            wish.isFulfilled = true
            wish.fulfilledAt = .now
            modelContext.insert(
                Item(
                    name: wish.name,
                    purchasePrice: wish.price,
                    purchaseDate: .now,
                    note: wish.itemNote
                )
            )
        } else {
            wish.isFulfilled = false
            wish.fulfilledAt = nil
        }
        try? modelContext.save()
    }
}

struct WishEditorView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    private let wish: Wish?

    @State private var name: String
    @State private var price: Double
    @State private var icon: String
    @State private var link: String
    @State private var note: String
    @FocusState private var isNoteFocused: Bool

    init(wish: Wish?) {
        self.wish = wish
        _name = State(initialValue: wish?.name ?? "")
        _price = State(initialValue: wish?.price ?? 0)
        _icon = State(initialValue: wish?.icon ?? "star")
        _link = State(initialValue: wish?.link ?? "")
        _note = State(initialValue: wish?.note ?? "")
    }

    private var canSave: Bool {
        !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 14) {
                sectionCard("心愿信息") {
                    labeledRow("心愿名称") {
                        TextField("请输入", text: $name)
                            .multilineTextAlignment(.trailing)
                    }

                    labeledRow("预计价格") {
                        TextField("0", value: $price, format: .number.precision(.fractionLength(0...2)))
                            .keyboardType(.decimalPad)
                            .multilineTextAlignment(.trailing)
                    }
                }

                sectionCard("图标") {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 6), spacing: 12) {
                        ForEach(AssetIcon.all, id: \.self) { symbol in
                            Button {
                                icon = symbol
                            } label: {
                                Image(systemName: symbol)
                                    .font(.system(size: 17))
                                    .foregroundStyle(icon == symbol ? .white : AppTheme.accent)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 10)
                                    .background(
                                        icon == symbol ? AppTheme.accent : AppTheme.accent.opacity(0.14),
                                        in: RoundedRectangle(cornerRadius: 10, style: .continuous)
                                    )
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }

                sectionCard("心愿单链接") {
                    TextField("粘贴网址或位置", text: $link)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)
                }

                sectionCard("备注") {
                    TextField("想买的理由、渠道……", text: $note, axis: .vertical)
                        .lineLimit(3...6)
                        .focused($isNoteFocused)
                        .editorField(isNoteFocused)
                }

                Button {
                    save()
                } label: {
                    Text("保存")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(canSave ? AppTheme.accent : AppTheme.accent.opacity(0.4))
                        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                        .shadow(color: canSave ? AppTheme.accent.opacity(0.35) : .clear, radius: 12, x: 0, y: 6)
                }
                .buttonStyle(PressScaleButtonStyle())
                .disabled(!canSave)
            }
            .padding(.horizontal)
            .padding(.top, 12)
            .padding(.bottom, 28)
        }
        .background(AppTheme.page)
        .navigationTitle(wish == nil ? "添加心愿" : "编辑心愿")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("取消") { dismiss() }
            }
        }
    }

    private func sectionCard<Content: View>(_ title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.footnote.weight(.semibold))
                .foregroundStyle(AppTheme.secondary)
            content()
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(AppTheme.card, in: RoundedRectangle(cornerRadius: AppTheme.cardRadius, style: .continuous))
    }

    private func labeledRow<Content: View>(_ label: String, @ViewBuilder value: () -> Content) -> some View {
        HStack {
            Text(label)
            Spacer(minLength: 12)
            value()
        }
    }

    private func save() {
        let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        let amount = price.roundedToCents
        let trimmedLink = link.trimmingCharacters(in: .whitespacesAndNewlines)

        if let wish {
            wish.name = trimmedName
            wish.icon = icon
            wish.price = amount
            wish.link = trimmedLink
            wish.note = note
        } else {
            modelContext.insert(
                Wish(name: trimmedName, icon: icon, price: amount, link: trimmedLink, note: note)
            )
        }

        try? modelContext.save()
        dismiss()
    }
}
