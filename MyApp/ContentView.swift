import SwiftUI

struct ContentView: View {
    @State private var productID = Product.catalog[0].id
    @State private var variantID = Product.catalog[0].variants[0].id
    @State private var showsConfirmation = false
    @State private var showsAbout = false

    private var product: Product {
        Product.catalog.first { $0.id == productID } ?? Product.catalog[0]
    }

    private var variant: ProductVariant {
        product.variants.first { $0.id == variantID } ?? product.variants[0]
    }

    var body: some View {
        ZStack {
            Color(red: 0.035, green: 0.035, blue: 0.045).ignoresSafeArea()
            ScrollView {
                VStack(spacing: 24) {
                    StoreTitleBar(aboutAction: { showsAbout = true })
                    ProductPicker(products: Product.catalog, selection: $productID)
                    ViewThatFits(in: .horizontal) {
                        HStack(spacing: 44) {
                            ProductPager(
                                products: Product.catalog,
                                selection: $productID,
                                selectedVariant: variant
                            )
                            .frame(minWidth: 360, maxWidth: 700, minHeight: 420)

                            details.frame(width: 360)
                        }

                        VStack(spacing: 24) {
                            ProductPager(
                                products: Product.catalog,
                                selection: $productID,
                                selectedVariant: variant
                            )
                            .frame(minHeight: 330)
                            details
                        }
                    }
                }
                .frame(maxWidth: 1180)
                .padding(.horizontal, 20)
                .padding(.vertical, 18)
                .safeAreaPadding(.top, 20)
                .frame(maxWidth: .infinity)
            }
        }
        .preferredColorScheme(.dark)
        .onChange(of: productID) { _, newID in
            if let newProduct = Product.catalog.first(where: { $0.id == newID }) {
                variantID = newProduct.variants[0].id
            }
        }
        .alert("已選擇此款", isPresented: $showsConfirmation) {
            Button("完成", role: .cancel) {}
        } message: {
            Text(product.confirmation)
        }
        .sheet(isPresented: $showsAbout) {
            AboutDuoView()
        }
    }

    private var details: some View {
        ProductDetails(
            product: product,
            selectedVariant: variant,
            selectedVariantID: $variantID,
            selectAction: { showsConfirmation = true }
        )
    }
}

private struct StoreTitleBar: View {
    let aboutAction: () -> Void

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text("DUO STORE")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.white.opacity(0.72))
                Text("探索所有款式")
                    .font(.title2.bold())
                    .foregroundStyle(.white)
            }

            Spacer()

            Button(action: aboutAction) {
                Label("關於", systemImage: "info.circle.fill")
                    .font(.headline)
                    .foregroundStyle(.black)
                    .padding(.horizontal, 15)
                    .frame(minHeight: 44)
                    .background(.white, in: Capsule())
            }
            .buttonStyle(.plain)
            .accessibilityHint("開啟 iPhone Duo 介紹頁")
        }
    }
}

private struct AboutDuoView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack(alignment: .topTrailing) {
            Color(red: 0.035, green: 0.035, blue: 0.045)
                .ignoresSafeArea()

            GeometryReader { geometry in
                ScrollView {
                    VStack(alignment: .leading, spacing: 32) {
                        AboutHero()
                        AboutIntroduction()
                        AboutMetrics()
                        AboutChapters()
                        AboutClosing()
                    }
                    .frame(width: min(820, max(0, geometry.size.width - 40)))
                    .padding(.bottom, 44)
                    .frame(maxWidth: .infinity)
                }
            }

            Button {
                dismiss()
            } label: {
                Image(systemName: "xmark")
                    .font(.headline.bold())
                    .foregroundStyle(.black)
                    .frame(width: 44, height: 44)
                    .background(.white, in: Circle())
            }
            .buttonStyle(.plain)
            .padding(.top, 12)
            .padding(.trailing, 16)
            .accessibilityLabel("關閉介紹")
        }
        .preferredColorScheme(.dark)
    }
}

private struct AboutHero: View {
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            Color.clear
                .overlay {
                    Image("DuoDisplay")
                        .resizable()
                        .scaledToFill()
                }
                .clipped()

            LinearGradient(
                colors: [.clear, .black.opacity(0.88)],
                startPoint: .center,
                endPoint: .bottom
            )

            VStack(alignment: .leading, spacing: 8) {
                Text("WELCOME TO THE FOLD")
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(Color(red: 1.0, green: 0.62, blue: 0.05))
                Text("iPhone Duo")
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)
                Text("展開未來的想像")
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(.white)
            }
            .padding(24)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 410)
        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
        .accessibilityElement(children: .combine)
        .accessibilityLabel("iPhone Duo，展開未來的想像")
    }
}

private struct AboutIntroduction: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("ABOUT")
                .font(.headline)
                .foregroundStyle(Color(red: 1.0, green: 0.62, blue: 0.05))
            Text("一部手機，兩種觀看世界的方式")
                .font(.title.bold())
                .foregroundStyle(.white)
            Text("iPhone Duo 從「切換」出發重新思考手機。闔上時，它是能自然放入口袋的日常裝置；展開後，更寬廣的畫面讓閱讀、創作、視訊與娛樂擁有新的節奏。精密轉軸、連續螢幕與鈦金屬結構彼此協作，讓每次開闔都簡單、直覺，而且充滿可能。")
                .font(.body)
                .foregroundStyle(.white.opacity(0.82))
                .fixedSize(horizontal: false, vertical: true)
        }
        .accessibilityElement(children: .combine)
    }
}

private struct AboutMetrics: View {
    var body: some View {
        ViewThatFits {
            HStack(spacing: 10) {
                AboutMetric(icon: "rectangle.split.2x1", value: "7.8 吋", label: "展開主螢幕")
                AboutMetric(icon: "shippingbox.fill", value: "3 大產品", label: "完整產品系列")
                AboutMetric(icon: "paintpalette.fill", value: "12 種", label: "精選顏色款式")
            }

            VStack(spacing: 10) {
                AboutMetric(icon: "rectangle.split.2x1", value: "7.8 吋", label: "展開主螢幕")
                AboutMetric(icon: "shippingbox.fill", value: "3 大產品", label: "完整產品系列")
                AboutMetric(icon: "paintpalette.fill", value: "12 種", label: "精選顏色款式")
            }
        }
    }
}

private struct AboutMetric: View {
    let icon: String
    let value: LocalizedStringResource
    let label: LocalizedStringResource

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(Color(red: 1.0, green: 0.62, blue: 0.05))
                .accessibilityHidden(true)
            Text(value)
                .font(.headline)
                .foregroundStyle(.white)
            Text(label)
                .font(.caption)
                .foregroundStyle(.white.opacity(0.72))
        }
        .frame(maxWidth: .infinity, minHeight: 112)
        .padding(.horizontal, 10)
        .background(
            .white.opacity(0.08),
            in: RoundedRectangle(cornerRadius: 16, style: .continuous)
        )
        .accessibilityElement(children: .combine)
    }
}

private struct AboutChapters: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("探索三個篇章")
                .font(.title2.bold())
                .foregroundStyle(.white)

            ForEach(AboutChapter.all) { chapter in
                AboutChapterCard(chapter: chapter)
            }
        }
    }
}

private struct AboutChapterCard: View {
    let chapter: AboutChapter

    var body: some View {
        ViewThatFits(in: .horizontal) {
            HStack(spacing: 20) {
                chapterImage
                    .frame(width: 230, height: 160)
                chapterText
            }

            VStack(alignment: .leading, spacing: 16) {
                chapterImage
                    .frame(maxWidth: .infinity)
                    .frame(height: 210)
                chapterText
            }
        }
        .padding(16)
        .background(
            .white.opacity(0.07),
            in: RoundedRectangle(cornerRadius: 22, style: .continuous)
        )
    }

    private var chapterImage: some View {
        Color.clear
            .overlay {
                Image(chapter.imageName)
                    .resizable()
                    .scaledToFill()
            }
            .clipped()
            .clipShape(RoundedRectangle(cornerRadius: 15, style: .continuous))
            .accessibilityHidden(true)
    }

    private var chapterText: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label(chapter.kicker, systemImage: chapter.symbol)
                .font(.caption.weight(.bold))
                .foregroundStyle(Color(red: 1.0, green: 0.62, blue: 0.05))
            Text(chapter.title)
                .font(.title3.bold())
                .foregroundStyle(.white)
            Text(chapter.description)
                .font(.body)
                .foregroundStyle(.white.opacity(0.80))
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
    }
}

private struct AboutClosing: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("為每一種使用方式而展開")
                .font(.title2.bold())
                .foregroundStyle(.white)
            Text("從四種機身色彩，到 Duo Case 與 Duo Folio 的完整搭配，每個選擇都不只是外觀，而是讓裝置更貼近你的生活。回到商品頁，挑選最適合你的 iPhone Duo 組合。")
                .font(.body)
                .foregroundStyle(.white.opacity(0.82))
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(22)
        .background(
            Color(red: 1.0, green: 0.62, blue: 0.05).opacity(0.16),
            in: RoundedRectangle(cornerRadius: 22, style: .continuous)
        )
        .accessibilityElement(children: .combine)
    }
}

private struct AboutChapter: Identifiable {
    let id: String
    let kicker: LocalizedStringResource
    let title: LocalizedStringResource
    let description: LocalizedStringResource
    let imageName: String
    let symbol: String

    static let all: [AboutChapter] = [
        AboutChapter(
            id: "experience",
            kicker: "01 / EXPERIENCE",
            title: "小巧與寬廣，不必二選一",
            description: "闔上時單手使用，展開後立即進入更寬廣的工作與娛樂空間。介面會跟著尺寸自然調整，讓內容在不同狀態間保持連續。",
            imageName: "DuoDisplay",
            symbol: "rectangle.expand.vertical"
        ),
        AboutChapter(
            id: "design",
            kicker: "02 / DESIGN",
            title: "讓精密結構消失在體驗裡",
            description: "鈦金屬邊框、耐用轉軸與雙鏡頭系統整合成簡潔輪廓。技術不需要被看見，只需要在每一次開闔時穩定回應。",
            imageName: "iPhoneDuoColors",
            symbol: "sparkles"
        ),
        AboutChapter(
            id: "ecosystem",
            kicker: "03 / ECOSYSTEM",
            title: "從保護到支撐的完整搭配",
            description: "Duo Case 提供貼合雙機身的輕薄防護；Duo Folio 則以細緻織紋與雙角度支架，延伸視訊、閱讀與觀影體驗。",
            imageName: "DuoFolio",
            symbol: "square.stack.3d.up.fill"
        )
    ]
}

private struct ProductPicker: View {
    let products: [Product]
    @Binding var selection: Product.ID

    var body: some View {
        HStack(spacing: 8) {
            ForEach(products) { product in
                Button {
                    selection = product.id
                } label: {
                    Text(product.shortName)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(selection == product.id ? .black : .white)
                        .lineLimit(1)
                        .minimumScaleFactor(0.75)
                        .padding(.horizontal, 12)
                        .frame(maxWidth: .infinity, minHeight: 44)
                        .background(
                            selection == product.id ? Color.white : Color.clear,
                            in: Capsule()
                        )
                        .overlay { Capsule().stroke(.white.opacity(0.7)) }
                }
                .buttonStyle(.plain)
                .accessibilityValue(selection == product.id ? "已選取" : "未選取")
                .accessibilityAddTraits(selection == product.id ? .isSelected : [])
            }
        }
        .accessibilityElement(children: .contain)
        .accessibilityLabel("商品種類")
    }
}

private struct ProductPager: View {
    let products: [Product]
    @Binding var selection: Product.ID
    let selectedVariant: ProductVariant

    private var currentIndex: Int {
        products.firstIndex { $0.id == selection } ?? 0
    }

    private var currentProduct: Product {
        products[currentIndex]
    }

    var body: some View {
        TabView(selection: $selection) {
            ForEach(products) { product in
                ProductArtwork(
                    imageName: product.id == selection
                        ? selectedVariant.imageName
                        : product.variants[0].imageName,
                    accessibilityName: product.imageAccessibilityName
                )
                .tag(product.id)
            }
        }
#if os(iOS)
        .tabViewStyle(.page(indexDisplayMode: .never))
#endif
        .accessibilityRepresentation {
            Text(currentProduct.imageAccessibilityName)
                .accessibilityValue("商品 \(currentIndex + 1) / \(products.count)")
                .accessibilityHint("上下滑動可切換商品")
                .accessibilityAdjustableAction { direction in
                    switch direction {
                    case .increment:
                        selection = products[min(currentIndex + 1, products.count - 1)].id
                    case .decrement:
                        selection = products[max(currentIndex - 1, 0)].id
                    @unknown default:
                        break
                    }
                }
        }
    }
}

private struct ProductArtwork: View {
    let imageName: String
    let accessibilityName: LocalizedStringResource

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 32, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [.white.opacity(0.10), .white.opacity(0.025)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
            Image(imageName)
                .resizable()
                .scaledToFit()
                .padding(18)
                .id(imageName)
                .transition(.opacity)
                .accessibilityLabel(Text(accessibilityName))
        }
        .aspectRatio(1.25, contentMode: .fit)
        .animation(.easeInOut(duration: 0.24), value: imageName)
    }
}

private struct ProductDetails: View {
    let product: Product
    let selectedVariant: ProductVariant
    @Binding var selectedVariantID: ProductVariant.ID
    let selectAction: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            VStack(alignment: .leading, spacing: 8) {
                Text(product.eyebrow)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.white.opacity(0.78))
                    .textCase(.uppercase)
                Text(product.name).font(.largeTitle.bold()).foregroundStyle(.white)
                Text(product.tagline).font(.title3).foregroundStyle(.white.opacity(0.82))
                Text(product.price)
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(.white)
                    .padding(.top, 4)
            }

            if product.variants.count > 1 {
                FinishSelector(variants: product.variants, selection: $selectedVariantID)
            } else {
                Label {
                    Text(selectedVariant.name)
                } icon: {
                    Circle()
                        .fill(selectedVariant.color)
                        .frame(width: 20, height: 20)
                        .overlay { Circle().stroke(.white.opacity(0.7)) }
                }
                .font(.headline)
                .foregroundStyle(.white)
            }

            Text(selectedVariant.description)
                .font(.body)
                .foregroundStyle(.white.opacity(0.82))
                .fixedSize(horizontal: false, vertical: true)

            SpecificationGrid(specifications: product.specifications)

            Button(action: selectAction) {
                Text("選擇此款")
                    .font(.headline)
                    .foregroundStyle(.black)
                    .frame(maxWidth: .infinity, minHeight: 52)
                    .background(
                        Color(red: 1.0, green: 0.62, blue: 0.05),
                        in: RoundedRectangle(cornerRadius: 14, style: .continuous)
                    )
            }
            .buttonStyle(.plain)
            .accessibilityHint("顯示所選商品確認訊息")
        }
    }
}

private struct FinishSelector: View {
    let variants: [ProductVariant]
    @Binding var selection: ProductVariant.ID
    private let columns = [GridItem(.adaptive(minimum: 64, maximum: 82), spacing: 12)]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("選擇顏色").font(.headline).foregroundStyle(.white)
            LazyVGrid(columns: columns, alignment: .leading, spacing: 12) {
                ForEach(variants) { variant in
                    Button {
                        selection = variant.id
                    } label: {
                        VStack(spacing: 7) {
                            ZStack {
                                Circle()
                                    .fill(variant.color)
                                    .frame(width: 42, height: 42)
                                    .overlay {
                                        Circle().stroke(
                                            selection == variant.id
                                                ? Color.white
                                                : Color.white.opacity(0.55),
                                            lineWidth: selection == variant.id ? 3 : 1
                                        )
                                    }

                            }
                            Text(variant.name)
                                .font(.caption)
                                .foregroundStyle(.white)
                                .lineLimit(1)
                        }
                        .frame(minWidth: 54, minHeight: 62)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(variant.name)
                    .accessibilityValue(selection == variant.id ? "已選取" : "未選取")
                    .accessibilityAddTraits(selection == variant.id ? .isSelected : [])
                }
            }
        }
    }
}

private struct SpecificationGrid: View {
    let specifications: [ProductSpecification]
    private let columns = [GridItem(.adaptive(minimum: 130), spacing: 10)]

    var body: some View {
        LazyVGrid(columns: columns, alignment: .leading, spacing: 10) {
            ForEach(specifications) { item in
                VStack(alignment: .leading, spacing: 4) {
                    Text(item.label).font(.caption).foregroundStyle(.white.opacity(0.72))
                    Text(item.value)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.white)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(12)
                .background(
                    .white.opacity(0.08),
                    in: RoundedRectangle(cornerRadius: 12, style: .continuous)
                )
            }
        }
    }
}

private struct Product: Identifiable {
    let id: String
    let shortName: LocalizedStringResource
    let eyebrow: LocalizedStringResource
    let name: LocalizedStringResource
    let tagline: LocalizedStringResource
    let price: LocalizedStringResource
    let imageAccessibilityName: LocalizedStringResource
    let confirmation: LocalizedStringResource
    let variants: [ProductVariant]
    let specifications: [ProductSpecification]

    static let catalog: [Product] = [
        Product(
            id: "duo",
            shortName: "iPhone Duo",
            eyebrow: "折疊新世代",
            name: "iPhone Duo",
            tagline: "一展開，就是更大的可能。",
            price: "NT$ 69,900 起",
            imageAccessibilityName: "展開與折疊狀態的 iPhone Duo",
            confirmation: "已選擇 iPhone Duo，可繼續進行容量與付款方式設定。",
            variants: [
                ProductVariant(
                    id: "orange", name: "橘色",
                    color: Color(red: 1.0, green: 0.43, blue: 0.08),
                    checkmarkColor: .black, imageName: "DuoOrange",
                    description: "耀眼大膽的暖橘色調，為精密金屬機身注入鮮明活力。"
                ),
                ProductVariant(
                    id: "black", name: "黑色",
                    color: Color(red: 0.08, green: 0.09, blue: 0.11),
                    checkmarkColor: .white, imageName: "DuoBlack",
                    description: "深邃低調的黑色外觀，讓折疊結構呈現俐落科技質感。"
                ),
                ProductVariant(
                    id: "gray", name: "鈦灰色",
                    color: Color(red: 0.55, green: 0.52, blue: 0.49),
                    checkmarkColor: .black, imageName: "DuoGray",
                    description: "溫潤洗鍊的鈦灰色澤，在不同光線下展現細緻層次。"
                ),
                ProductVariant(
                    id: "white", name: "白色", color: .white,
                    checkmarkColor: .black, imageName: "DuoWhite",
                    description: "明亮純粹的白色設計，襯托輕盈、乾淨的現代輪廓。"
                )
            ],
            specifications: [
                .init(id: "display", label: "主螢幕", value: "7.8 吋 OLED"),
                .init(id: "storage", label: "容量", value: "256GB 起"),
                .init(id: "camera", label: "相機", value: "雙鏡頭系統"),
                .init(id: "material", label: "材質", value: "鈦金屬邊框")
            ]
        ),
        Product(
            id: "case",
            shortName: "Duo Case",
            eyebrow: "輕薄防護",
            name: "Duo Case",
            tagline: "貼合每一次開闔。",
            price: "NT$ 2,490",
            imageAccessibilityName: "iPhone Duo 保護殼",
            confirmation: "已選擇 Duo Case，可繼續確認顏色與付款方式。",
            variants: [
                ProductVariant(
                    id: "midnight", name: "午夜色",
                    color: Color(red: 0.10, green: 0.14, blue: 0.20),
                    checkmarkColor: .white, imageName: "DuoCase",
                    description: "深邃午夜色柔韌材質，低調包覆雙機身並保留俐落按鍵手感。"
                ),
                ProductVariant(
                    id: "case-orange", name: "橘色",
                    color: Color(red: 0.96, green: 0.42, blue: 0.09),
                    checkmarkColor: .black, imageName: "DuoCaseOrange",
                    description: "鮮明暖橘色帶來活力辨識度，同時兼顧日常防護與舒適握感。"
                ),
                ProductVariant(
                    id: "case-stone", name: "石灰色",
                    color: Color(red: 0.56, green: 0.54, blue: 0.51),
                    checkmarkColor: .black, imageName: "DuoCaseStone",
                    description: "中性石灰色溫潤耐看，襯托機身輪廓並融入各種使用情境。"
                ),
                ProductVariant(
                    id: "case-white", name: "白色",
                    color: Color(red: 0.95, green: 0.94, blue: 0.91),
                    checkmarkColor: .black, imageName: "DuoCaseWhite",
                    description: "柔和白色呈現乾淨輕盈質感，精準貼合每一次開闔。"
                )
            ],
            specifications: [
                .init(id: "case-material", label: "材質", value: "柔韌聚合物"),
                .init(id: "case-weight", label: "重量", value: "42 公克"),
                .init(id: "case-charge", label: "充電", value: "支援無線充電"),
                .init(id: "case-fit", label: "相容性", value: "iPhone Duo")
            ]
        ),
        Product(
            id: "folio",
            shortName: "Duo Folio",
            eyebrow: "工作與觀看",
            name: "Duo Folio",
            tagline: "一折，即成理想角度。",
            price: "NT$ 3,990",
            imageAccessibilityName: "iPhone Duo Folio 支架保護套",
            confirmation: "已選擇 Duo Folio，可繼續確認顏色與付款方式。",
            variants: [
                ProductVariant(
                    id: "dune", name: "沙丘色",
                    color: Color(red: 0.56, green: 0.50, blue: 0.40),
                    checkmarkColor: .black, imageName: "DuoFolio",
                    description: "自然沙丘色搭配細緻織紋，從視訊到觀影都能快速找到舒適角度。"
                ),
                ProductVariant(
                    id: "folio-midnight", name: "午夜色",
                    color: Color(red: 0.09, green: 0.13, blue: 0.18),
                    checkmarkColor: .white, imageName: "DuoFolioMidnight",
                    description: "沉穩午夜色強調織物層次，適合工作與低調俐落的日常搭配。"
                ),
                ProductVariant(
                    id: "folio-orange", name: "橘色",
                    color: Color(red: 0.78, green: 0.35, blue: 0.14),
                    checkmarkColor: .black, imageName: "DuoFolioOrange",
                    description: "溫暖焦橘色讓織紋更鮮明，展開支架時也保持醒目風格。"
                ),
                ProductVariant(
                    id: "folio-forest", name: "森林綠",
                    color: Color(red: 0.19, green: 0.33, blue: 0.27),
                    checkmarkColor: .white, imageName: "DuoFolioForest",
                    description: "深森林綠兼具自然與專業氣息，細緻織物耐看且容易搭配。"
                )
            ],
            specifications: [
                .init(id: "folio-material", label: "表面", value: "耐磨織物"),
                .init(id: "folio-mode", label: "模式", value: "雙角度支架"),
                .init(id: "folio-lining", label: "內裡", value: "柔軟纖維"),
                .init(id: "folio-fit", label: "相容性", value: "iPhone Duo")
            ]
        )
    ]
}

private struct ProductVariant: Identifiable {
    let id: String
    let name: LocalizedStringResource
    let color: Color
    let checkmarkColor: Color
    let imageName: String
    let description: LocalizedStringResource
}

private struct ProductSpecification: Identifiable {
    let id: String
    let label: LocalizedStringResource
    let value: LocalizedStringResource
}

#Preview("Compact") {
    ContentView().frame(width: 430, height: 900)
}

#Preview("Wide") {
    ContentView().frame(width: 1100, height: 760)
}
