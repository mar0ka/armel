import SwiftUI
import PhotosUI

struct LunarnelPasscodeView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selectedImages: [String: UIImage] = [:]
    @State private var pickerItem: PhotosPickerItem?
    @State private var activeKey: String?
    @State private var statusMessage: String = ""

    private let layout: [String?] = [
        "1", "2", "3",
        "4", "5", "6",
        "7", "8", "9",
        nil, "0", nil
    ]

    var body: some View {
        NavigationStack {
            ZStack {
                LunarnelBackground()

                ScrollView {
                    VStack(spacing: 16) {
                        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 3), spacing: 10) {
                            ForEach(Array(layout.enumerated()), id: \.offset) { _, key in
                                if let key {
                                    PhotosPicker(
                                        selection: Binding(
                                            get: { activeKey == key ? pickerItem : nil },
                                            set: { newItem in
                                                activeKey = key
                                                pickerItem = newItem
                                            }
                                        ),
                                        matching: .images
                                    ) {
                                        ZStack {
                                            if let img = selectedImages[key] {
                                                Image(uiImage: img)
                                                    .resizable()
                                                    .scaledToFill()
                                            } else {
                                                RoundedRectangle(cornerRadius: 18, style: .continuous)
                                                    .fill(Color.lunarnelWhite.opacity(0.07))
                                            }

                                            VStack {
                                                HStack {
                                                    Spacer()
                                                    Text(key)
                                                        .font(.caption.weight(.semibold).monospaced())
                                                        .foregroundStyle(Color.lunarnelWhite)
                                                        .padding(.horizontal, 7)
                                                        .padding(.vertical, 3)
                                                        .background(.ultraThinMaterial, in: Capsule())
                                                }
                                                Spacer()
                                            }
                                            .padding(6)
                                        }
                                        .aspectRatio(1, contentMode: .fit)
                                        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 18, style: .continuous)
                                                .stroke(
                                                    selectedImages[key] != nil ? Color.lunarnelGreen.opacity(0.8) : Color.lunarnelWhite.opacity(0.15),
                                                    lineWidth: 1
                                                )
                                        )
                                    }
                                    .modifier(FadeAnimation())
                                } else {
                                    Color.clear.aspectRatio(1, contentMode: .fit)
                                }
                            }
                        }
                        .padding(14)
                        .background(Color.lunarnelWhite.opacity(0.05), in: RoundedRectangle(cornerRadius: 22, style: .continuous))

                        Button {
                            statusMessage = "Выбрано клавиш: \(selectedImages.count)/10"
                        } label: {
                            ButtonLabel(text: "Сохранить тему", icon: "checkmark.shield.fill")
                        }
                        .buttonStyle(FancyButtonStyle(color: .lunarnelGreen))
                        .disabled(selectedImages.isEmpty)

                        Button {
                            selectedImages.removeAll()
                            statusMessage = ""
                        } label: {
                            ButtonLabel(text: "Очистить все", icon: "trash")
                        }
                        .buttonStyle(TranslucentButtonStyle(color: .red))

                        if !statusMessage.isEmpty {
                            Text(statusMessage)
                                .font(.footnote.monospaced())
                                .foregroundStyle(Color.lunarnelGreen)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                    }
                    .padding(20)
                }
            }
            .navigationTitle("Passcode")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Готово") { dismiss() }
                        .foregroundStyle(Color.lunarnelGreen)
                }
            }
            .onChange(of: pickerItem) { newItem in
                guard let newItem, let key = activeKey else { return }
                Task {
                    if let data = try? await newItem.loadTransferable(type: Data.self),
                       let image = UIImage(data: data) {
                        await MainActor.run {
                            selectedImages[key] = image
                        }
                    }
                }
            }
        }
    }
}
