import PhotosUI
import SwiftData
import SwiftUI
import UIKit

enum LifespanUnit: String, CaseIterable, Identifiable {
    case day
    case month
    case year

    var id: String { rawValue }

    var title: String {
        switch self {
        case .day: return "天"
        case .month: return "月"
        case .year: return "年"
        }
    }

    var days: Double {
        switch self {
        case .day: return 1
        case .month: return 30.4375
        case .year: return 365.25
        }
    }

    static func bestFit(for days: Int) -> LifespanUnit {
        if days >= 365, days % 365 == 0 { return .year }
        if days % 30 == 0 { return .month }
        return .day
    }
}

struct ItemEditorView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    private let item: Item?

    @State private var name: String
    @State private var tag: Tag?
    @State private var purchasePrice: Double
    @State private var purchaseDate: Date
    @State private var lifespanDays: Int
    @State private var lifespanUnit: LifespanUnit
    @State private var residualRatePercent: Double
    @State private var formula: String
    @State private var note: String
    @State private var floorPriceText: String
    @State private var originalImageFileName: String?
    @State private var imageFileName: String?
    @State private var pickedImage: UIImage?
    @State private var photoItem: PhotosPickerItem?
    @State private var isPresentingTagPicker = false

    init(item: Item?) {
        self.item = item
        let days = item?.lifespanDays ?? 365
        _name = State(initialValue: item?.name ?? "")
        _tag = State(initialValue: item?.tag)
        _purchasePrice = State(initialValue: item?.purchasePrice ?? 0)
        _purchaseDate = State(initialValue: item?.purchaseDate ?? .now)
        _lifespanDays = State(initialValue: days)
        _lifespanUnit = State(initialValue: LifespanUnit.bestFit(for: days))
        _residualRatePercent = State(initialValue: (item?.residualRate ?? 0.1) * 100)
        _formula = State(initialValue: item?.formula ?? FormulaPreset.straightLine.expression)
        _note = State(initialValue: item?.note ?? "")
        _floorPriceText = State(initialValue: item?.floorPrice.map { String(format: "%.2f", $0) } ?? "")
        _originalImageFileName = State(initialValue: item?.imageFileName)
        _imageFileName = State(initialValue: item?.imageFileName)
    }

    private var formulaInput: FormulaInput {
        FormulaInput(
            purchasePrice: purchasePrice,
            purchaseDate: purchaseDate,
            lifespanDays: lifespanDays,
            residualRate: residualRatePercent / 100
        )
    }

    private var preview: Result<Double, Error> {
        Result { try FormulaEvaluator.evaluate(formula, variables: formulaInput.variables()) }
    }

    private var canSave: Bool {
        !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && (try? preview.get()) != nil
    }

    private var lifespanValue: Binding<Double> {
        Binding {
            Double(lifespanDays) / lifespanUnit.days
        } set: { newValue in
            lifespanDays = max(1, Int((newValue * lifespanUnit.days).rounded()))
        }
    }

    var body: some View {
        Form {
            Section("基础信息") {
                labeledRow("资产名称") {
                    TextField("请输入", text: $name)
                        .multilineTextAlignment(.trailing)
                }

                labeledRow("分类") {
                    Button {
                        isPresentingTagPicker = true
                    } label: {
                        HStack(spacing: 6) {
                            CategoryChip(
                                name: tag?.name ?? "未选择",
                                color: tag?.assetColor ?? AssetColor.gray.color,
                                icon: tag?.icon ?? "folder"
                            )
                            Image(systemName: "chevron.right")
                                .font(.caption)
                                .foregroundStyle(AppTheme.placeholder)
                        }
                    }
                    .buttonStyle(.plain)
                }

                labeledRow("图片") {
                    photoControls
                }

                Text("服饰、收藏这类外观差异大的物品建议上传实物照片，卡片缩略图会直接显示照片而不只是图标。")
                    .font(.footnote)
                    .foregroundStyle(AppTheme.secondary)
            }

            Section("购入信息") {
                labeledRow("购入价格") {
                    TextField("0", value: $purchasePrice, format: .number.precision(.fractionLength(0...2)))
                        .keyboardType(.decimalPad)
                        .multilineTextAlignment(.trailing)
                }

                DatePicker("购入日期", selection: $purchaseDate, in: ...Date.now, displayedComponents: .date)

                labeledRow("预计寿命") {
                    HStack(spacing: 6) {
                        TextField("0", value: lifespanValue, format: .number.precision(.fractionLength(0...1)))
                            .keyboardType(.decimalPad)
                            .multilineTextAlignment(.trailing)
                        Picker("单位", selection: $lifespanUnit) {
                            ForEach(LifespanUnit.allCases) { unit in
                                Text(unit.title).tag(unit)
                            }
                        }
                        .pickerStyle(.menu)
                        .labelsHidden()
                        .fixedSize()
                    }
                }

                labeledRow("残值率") {
                    HStack(spacing: 4) {
                        TextField("0", value: $residualRatePercent, format: .number.precision(.fractionLength(0...1)))
                            .keyboardType(.decimalPad)
                            .multilineTextAlignment(.trailing)
                        Text("%")
                            .foregroundStyle(AppTheme.secondary)
                    }
                }

                labeledRow("预期底价") {
                    TextField("不填则不提醒", text: $floorPriceText)
                        .keyboardType(.decimalPad)
                        .multilineTextAlignment(.trailing)
                }

                Text("剩余价值衰减到底价（含）时，打开 App 会弹窗提醒该更换了。")
                    .font(.footnote)
                    .foregroundStyle(AppTheme.secondary)
            }

            Section("价值公式") {
                FormulaEditor(formula: $formula, preview: preview)
            }

            Section("备注") {
                TextField("记录这件物品的故事", text: $note, axis: .vertical)
                    .lineLimit(3...6)
            }

            Section {
                PrimaryButton(title: "保存", isEnabled: canSave) { save() }
                    .listRowInsets(EdgeInsets())
                    .listRowBackground(Color.clear)
            }
        }
        .navigationTitle(item == nil ? "添加物品" : "编辑物品")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("取消") { dismiss() }
            }
        }
        .sheet(isPresented: $isPresentingTagPicker) {
            NavigationStack {
                TagPickerView(selectedTag: tag) { tag = $0 }
            }
        }
    }

    private func labeledRow<Content: View>(_ label: String, @ViewBuilder value: () -> Content) -> some View {
        HStack {
            Text(label)
            Spacer(minLength: 12)
            value()
        }
    }

    @ViewBuilder
    private var photoControls: some View {
        HStack(spacing: 10) {
            if let pickedImage {
                Image(uiImage: pickedImage)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 40, height: 40)
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            } else if imageFileName != nil {
                ItemThumbnail(fileName: imageFileName, size: 40, icon: tag?.icon)
            }

            PhotosPicker(selection: $photoItem, matching: .images) {
                Text(imageFileName == nil && pickedImage == nil ? "上传照片" : "更换照片")
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.accent)
            }

            if pickedImage != nil || imageFileName != nil {
                Button("移除") {
                    pickedImage = nil
                    imageFileName = nil
                    photoItem = nil
                }
                .font(.subheadline)
                .foregroundStyle(AppTheme.secondary)
            }
        }
        .onChange(of: photoItem) { _, newValue in
            guard let newValue else { return }
            Task {
                guard let data = try? await newValue.loadTransferable(type: Data.self),
                      let image = UIImage(data: data) else { return }
                pickedImage = image
            }
        }
    }

    private func save() {
        let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        let price = purchasePrice.roundedToCents
        let floor = Double(floorPriceText.trimmingCharacters(in: .whitespaces))?.roundedToCents

        var fileName = imageFileName
        if let pickedImage, let saved = try? ImageStore.save(pickedImage) {
            fileName = saved
        }
        // 新图落盘后再删旧图，保存失败时原图仍然可用
        if let originalImageFileName, originalImageFileName != fileName {
            ImageStore.delete(fileName: originalImageFileName)
        }

        if let item {
            item.name = trimmedName
            item.tag = tag
            item.imageFileName = fileName
            item.purchasePrice = price
            item.purchaseDate = purchaseDate
            item.lifespanDays = lifespanDays
            item.residualRate = residualRatePercent / 100
            item.formula = formula
            item.note = note
            item.floorPrice = floor
            item.updatedAt = .now
        } else {
            modelContext.insert(
                Item(
                    name: trimmedName,
                    imageFileName: fileName,
                    purchasePrice: price,
                    purchaseDate: purchaseDate,
                    lifespanDays: lifespanDays,
                    residualRate: residualRatePercent / 100,
                    formula: formula,
                    note: note,
                    floorPrice: floor,
                    tag: tag
                )
            )
        }

        try? modelContext.save()
        dismiss()
    }
}
