# 建築エンジニアリング実験室管理システム · SwiftUI iOS フロントエンド

[English](README.md) | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | 日本語

建築エンジニアリング実験室管理システムの SwiftUI iOS フロントエンド —— **M03 実験プロセス管理のみ**。要件と API の基準 = `lab-management-system-shared` の TypeSpec SSOT。react リポジトリは UI/インタラクションの参照実装にすぎません。

本リポジトリは**書籍原稿に紐付けていません**: 技術スタック基準（Xcode 16.2 + Swift 6.0 + iOS 18 SDK、ビルドマシンの Intel Air / macOS 14.5 の上限制約あり）。API サーフェスは `lab-management-system-shared` の TypeSpec 生成物（openapi.yaml → Swift クライアント）のみを受け付け、バックエンドは nextjs / springboot / aspnetcore の間で切り替え可能です。

## クイックスタート

```bash
# ローカル Windows マシン: Swift ツールチェーンなし、suite ゲート（L0/L5）のみ
python scripts/gate.py -p lab-management-system-swift   # suite ルートで実行

# 実ビルドはビルドマシン home-mac（Tailscale）で行う: Xcode 16.2 + Swift 6.0
git push && ssh home-mac "git -C <リポジトリパス> pull && swift build && swift test"
```

## 機能

範囲の縮小（2026-09-27）: 本リポジトリは **M03 実験プロセス管理のみ**を実装します（受付 → タスク割当 → データ入力 → レビュー → 承認 → 発行 → アーカイブ、8 F）。要件と API の基準 = shared TypeSpec SSOT。react リポジトリの他のモジュールは本リポジトリの範囲外です。M/F 番号はファミリー機能ツリーに従い（react 機能ツリー = shared BASE の二重台帳）、リポジトリ間の対照を容易にします（`docs/functions/function-tree.md` 参照、すべて `計画中`）。

## 技術スタック

| 技術 | バージョン |
| :--- | :--- |
| Xcode | 16.2（ビルドマシン home-mac、Intel Air / macOS 14.5） |
| Swift | 6.0 |
| SwiftUI | iOS 18 SDK |
| ゲートプロファイル | generic（L0/L5。L2/L4 は home-mac リモートコマンド接続待ち） |

> 依存バージョンは `version-lock.json` の `version_lock` と一致させており、lock 外のライブラリは導入しません。

## 要件基準

- **要件と API の基準 = `lab-management-system-shared` の TypeSpec SSOT**: 振る舞い仕様は `tsp/*.tsp` を読み、API クライアントは shared リポジトリの `generated/openapi/openapi.yaml` から生成された Swift コードのみを使用します（手書きインターフェース層は禁止、suite ハードルール §4）。
- 範囲: M03 実験プロセス管理の 8 F のみ。M/F 番号は react リポジトリの機能ツリーに従い（同じ shared BASE の二重台帳）、リポジトリ間の対照を容易にします。
- UI/インタラクションの参照: `../lab-management-system-react`（参照実装であり、基準ではない）。

## 関連書籍と章マッピング

> 同じケースリポジトリに今後他の書籍が紐付く場合は、このセクションの下に書籍小節を追加します。

### 書籍 1『Swift 基礎から実プロジェクトまで』（第二部）

- 原稿の位置づけ: xr-know-013、第 24・25・28・29・30・31 章の本文コードブロックが `source=` アンカーで本リポジトリに紐付く
- 対応バージョン: `v0.1.1-20261004`（registry 凍結タグ、コードはこれに準拠）

| 章 | 章題 | 対応ソースファイル |
| :--- | :--- | :--- |
| 24 | リストとナビゲーション: 受付票リスト・詳細ページ・プロセスタイムライン | `Sources/App/ReceiptDetailView.swift` |
| 25 | フォームとバリデーション: 受付票の新規・編集・削除 | `Sources/App/ReceiptFormView.swift` + `Sources/App/APIGlue.swift` |
| 28 | ネットワークリクエスト: URLSession と REST API | `Sources/App/APIGlue.swift` |
| 29 | JSON パースと Codable モデル | `Sources/App/APIGlue.swift` |
| 30 | 非同期と並行処理の実践 | `Sources/App/APIGlue.swift` |
| 31 | ログインとセッション: ネイティブログイン・トークン注入・ログアウト | `Sources/App/LoginView.swift` + `Sources/CoreKit/APIClient.swift` + `Sources/CoreKit/AuthViewModel.swift` |

## クイックリンク

- [CLAUDE.md](CLAUDE.md) — 開発規約とコーディング規範
- [システムアーキテクチャ](docs/ARCHITECTURE.md) — 構造 / 境界 / データフロー / 意思決定
- [機能仕様](docs/functions/function-tree.md) — 機能名・説明・受入基準
- [今後の開発計画](PLAN.md) — TODO とイテレーション方針
- [更新履歴](CHANGELOG.md) — バージョン変更履歴
