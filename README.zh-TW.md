# 建築工程實驗室管理系統 · SwiftUI iOS 前端

[English](README.md) | [简体中文](README.zh-CN.md) | 繁體中文 | [日本語](README.ja.md)

建築工程實驗室管理系統的 SwiftUI iOS 前端 —— **僅 M03 實驗過程管理**。需求與 API 基線 = `lab-management-system-shared` TypeSpec SSOT；react 倉僅為 UI/互動參照實現。

本倉**不綁書稿**：技術棧基線（Xcode 16.2 + Swift 6.0 + iOS 18 SDK，受構建機 Intel Air / macOS 14.5 天花板約束）。API 面只認 `lab-management-system-shared` TypeSpec 生成物（openapi.yaml → Swift client），後端可在 nextjs / springboot / aspnetcore 之間切換。

## 快速開始

```bash
# 本机 Windows：无 Swift 工具链，只有 suite 门禁（L0/L5）
python scripts/gate.py -p lab-management-system-swift   # 在 suite 根目录跑

# 真构建在构建机 home-mac（Tailscale）：Xcode 16.2 + Swift 6.0
git push && ssh home-mac "git -C <仓路径> pull && swift build && swift test"
```

## 功能特性

範圍裁剪（2026-09-27）：本倉只做 **M03 實驗過程管理**（接樣 → 任務分配 → 資料錄入 → 稽核 → 批准 → 發放 → 歸檔，8 F）。需求與 API 基線 = shared TypeSpec SSOT；react 倉其餘模組不在本倉範圍，M/F 編號沿用家族功能樹（react 功能樹 = shared BASE 雙賬本）便於跨倉對照（見 `docs/functions/function-tree.md`，全部 `规划`）。

## 技術棧

| 技術 | 版本 |
| :--- | :--- |
| Xcode | 16.2（構建機 home-mac，Intel Air / macOS 14.5） |
| Swift | 6.0 |
| SwiftUI | iOS 18 SDK |
| 門禁檔 | generic（L0/L5；L2/L4 待接 home-mac 遠端命令） |

> 依賴版本與 `version-lock.json` 的 `version_lock` 一致，不引入 lock 外的庫。

## 需求基線

- **需求與 API 基線 = `lab-management-system-shared` TypeSpec SSOT**：行為規格讀 `tsp/*.tsp`，API client 只用 shared 倉 `generated/openapi/openapi.yaml` 生成的 Swift 程式碼（禁手寫介面層，suite 硬規則 §4）。
- 範圍：僅 M03 實驗過程管理 8 F；M/F 編號沿用 react 倉功能樹（同 shared BASE 雙賬本），便於跨倉對照。
- UI/互動參照：`../lab-management-system-react`（參照實現，非基線）。

## 配套書籍及章節對映

> 同一案例倉後續接入其他書籍時，在此節下新增書籍小節。

### 書一《Swift從入門到專案實踐》（第二部分）

- 書稿定位：xr-know-013，第 24、25、28、29、30、31 章正文程式碼塊掛本倉 `source=` 錨點
- 配套版本：`v0.1.1-20261004`（registry 凍結 tag，程式碼以此為準）

| 章 | 章題 | 對應原始檔 |
| :--- | :--- | :--- |
| 24 | 列表與導航：接樣單列表、詳情頁與流程時間線 | `Sources/App/ReceiptDetailView.swift` |
| 25 | 表單與校驗：新建、編輯與刪除接樣單 | `Sources/App/ReceiptFormView.swift` + `Sources/App/APIGlue.swift` |
| 28 | 網路請求：URLSession 與 REST API | `Sources/App/APIGlue.swift` |
| 29 | JSON 解析與 Codable 模型 | `Sources/App/APIGlue.swift` |
| 30 | 非同步與併發實戰 | `Sources/App/APIGlue.swift` |
| 31 | 登入與會話：原生登入、令牌注入與登出 | `Sources/App/LoginView.swift` + `Sources/CoreKit/APIClient.swift` + `Sources/CoreKit/AuthViewModel.swift` |

## 快速連結

- [CLAUDE.md](CLAUDE.md) — 開發約定與編碼規範
- [系統架構.md](docs/ARCHITECTURE.md) — 結構 / 邊界 / 資料流 / 決策
- [功能規格.md](docs/functions/function-tree.md) — 功能名稱、描述與驗收標準
- [未來開發計劃](PLAN.md) — 待辦與迭代方向
- [更新日誌](CHANGELOG.md) — 版本變更記錄
