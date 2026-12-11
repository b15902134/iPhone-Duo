# iPhone Duo｜展開你的下一種可能

> 用 SwiftUI 打造沉浸式商品選色 App，從介面設計到品牌體驗。

**What if the next iPhone could unfold?**

如果下一部 iPhone，能夠以另一種方式展開呢？

iPhone Duo 是一個以概念型摺疊手機為主題的 SwiftUI 商品展示 App。作品結合商品選色、水平滑動、規格資訊、響應式版面與品牌故事，嘗試將一般商品頁轉化為具有科技精品質感的數位展示空間。

> [!NOTE]
> 本作品中的 iPhone Duo 為課程練習所設計的獨立概念產品，並非 Apple 官方發表或販售的商品。

## Features

- 三個產品系列：iPhone Duo、Duo Case、Duo Folio
- 十二種商品配色與即時圖片切換
- 點擊分類或左右滑動切換商品
- 商品名稱、價格、顏色與規格資訊
- 自訂顏色選擇器，使用外框呈現選取狀態
- About 品牌介紹長頁面
- `ViewThatFits` 響應式版面
- iPhone 18 Pro Max 畫面驗證
- VoiceOver 選取狀態與無障礙標籤
- `LocalizedStringResource` 多語系擴充基礎

## Product Collection

| 系列 | 配色 |
|---|---|
| iPhone Duo | 活力橙、曜石黑、鈦灰色、雲朵白 |
| Duo Case | 午夜黑、活力橙、岩石灰、純淨白 |
| Duo Folio | 沙丘色、午夜黑、活力橙、森林綠 |

## Screenshots

> 可在此加入商品主畫面、顏色切換與 About 頁面的截圖。

## Architecture

App 採用資料驅動方式管理商品內容：

```swift
struct Product: Identifiable {
    let id: String
    let name: LocalizedStringResource
    let subtitle: LocalizedStringResource
    let price: LocalizedStringResource
    let variants: [ProductVariant]
    let specifications: [ProductSpecification]
}

struct ProductVariant: Identifiable {
    let id: String
    let name: LocalizedStringResource
    let color: Color
    let imageName: String
}
```

商品、顏色與圖片集中於資料模型中，再透過 `ForEach` 動態產生介面，方便新增款式並降低重複程式碼。

## Technologies

- Swift
- SwiftUI
- `@State` 與 `onChange`
- `TabView`
- `ViewThatFits`
- `GeometryReader`
- `ScrollView`
- `Sheet` 與 `Alert`
- SF Symbols
- VoiceOver Accessibility
- Xcode Asset Catalog

## Responsive Design

窄螢幕採用垂直商品配置，較寬畫面則將商品圖片與資訊並排。About 頁會根據容器寬度限制內容範圍，避免圖片造成水平溢出。

本專案已於 iPhone 18 Pro Max 模擬器（440 × 956 pt）完成以下驗證：

- 商品與 About 頁面可正常捲動及操作
- 三項產品數據完整顯示
- 圖片與文字沒有水平裁切或重疊
- 關閉 About 頁後可正常返回商店

## Run the Project

1. Clone repository。
2. 使用 Xcode 開啟 `Untitled Project 2.xcodeproj`。
3. 選擇 iPhone Simulator。
4. 按下 **Run** 或 `⌘R`。

## Design Direction

整體介面以黑色為基底、白色建立資訊層次，並使用橘色作為品牌強調色。設計聚焦於三個方向：

- **Minimalism** — 減少不必要的視覺元素，讓產品成為焦點。
- **Interaction** — 透過點擊與滑動探索不同商品與色彩。
- **Brand Experience** — 將商品資訊與品牌故事整合成一致的體驗。

## Author's Note

這個作品從一個選色功能開始，逐步延伸成完整的產品展示體驗。開發過程涵蓋資料模型、狀態管理、圖片尺寸、互動回饋、響應式排列與實際裝置驗證。

**iPhone Duo. Unfold Your Next Possibility.**  
**展開你的下一種可能。**

Designed & Developed with SwiftUI.

