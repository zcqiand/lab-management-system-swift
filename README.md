# Construction Engineering Laboratory Management System · SwiftUI iOS Frontend

English | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | [日本語](README.ja.md)

The SwiftUI iOS frontend of the Construction Engineering Laboratory Management System — **M03 laboratory process management only**. Requirements and API baseline = the `lab-management-system-shared` TypeSpec SSOT; the react repo serves only as a UI/interaction reference implementation.

This repo is **not bound to any book manuscript**: tech-stack baseline (Xcode 16.2 + Swift 6.0 + iOS 18 SDK, constrained by the build machine's Intel Air / macOS 14.5 ceiling). The API surface only accepts artifacts generated from the `lab-management-system-shared` TypeSpec (openapi.yaml → Swift client); the backend can be switched among nextjs / springboot / aspnetcore.

## Quick Start

```bash
# On the local Windows machine: no Swift toolchain, only the suite gate (L0/L5)
python scripts/gate.py -p lab-management-system-swift   # run from the suite root

# Real builds happen on the build machine home-mac (Tailscale): Xcode 16.2 + Swift 6.0
git push && ssh home-mac "git -C <repo path> pull && swift build && swift test"
```

## Features

Scope trim (2026-09-27): this repo only implements **M03 laboratory process management** (sample receipt → task assignment → data entry → review → approval → issuance → archiving, 8 F). Requirements and API baseline = the shared TypeSpec SSOT; the other modules of the react repo are out of scope here. M/F numbering follows the family function tree (the react function tree = the shared BASE double ledger) for easy cross-repo comparison (see `docs/functions/function-tree.md`, all `planned`).

## Tech Stack

| Technology | Version |
| :--- | :--- |
| Xcode | 16.2 (build machine home-mac, Intel Air / macOS 14.5) |
| Swift | 6.0 |
| SwiftUI | iOS 18 SDK |
| Gate profile | generic (L0/L5; L2/L4 pending home-mac remote command integration) |

> Dependency versions match the `version_lock` in `version-lock.json`; do not introduce libraries outside the lock.

## Requirements Baseline

- **Requirements and API baseline = the `lab-management-system-shared` TypeSpec SSOT**: read behavioral specs from `tsp/*.tsp`; the API client must only use Swift code generated from the shared repo's `generated/openapi/openapi.yaml` (no hand-written interface layer, suite hard rule §4).
- Scope: M03 laboratory process management only, 8 F; M/F numbering follows the react repo's function tree (same shared BASE double ledger) for easy cross-repo comparison.
- UI/interaction reference: `../lab-management-system-react` (reference implementation, not the baseline).

## Companion Books and Chapter Mapping

> When this case repo is later bound to other books, add a new book subsection under this section.

### Book 1: "Swift: From Basics to Real-World Projects" (Part Two)

- Manuscript location: xr-know-013; code blocks in chapters 24, 25, 28, 29, 30, and 31 anchor to this repo via `source=`
- Companion version: `v0.1.1-20261004` (registry frozen tag; the code follows this)

| Chapter | Chapter Title | Corresponding Source Files |
| :--- | :--- | :--- |
| 24 | Lists and navigation: sample receipt list, detail page, and process timeline | `Sources/App/ReceiptDetailView.swift` |
| 25 | Forms and validation: creating, editing, and deleting sample receipts | `Sources/App/ReceiptFormView.swift` + `Sources/App/APIGlue.swift` |
| 28 | Network requests: URLSession and REST API | `Sources/App/APIGlue.swift` |
| 29 | JSON parsing and Codable models | `Sources/App/APIGlue.swift` |
| 30 | Async and concurrency in practice | `Sources/App/APIGlue.swift` |
| 31 | Login and session: native login, token injection, and logout | `Sources/App/LoginView.swift` + `Sources/CoreKit/APIClient.swift` + `Sources/CoreKit/AuthViewModel.swift` |

## Quick Links

- [CLAUDE.md](CLAUDE.md) — development conventions and coding standards
- [System Architecture](docs/ARCHITECTURE.md) — structure / boundaries / data flow / decisions
- [Function Spec](docs/functions/function-tree.md) — function names, descriptions, and acceptance criteria
- [Future Development Plan](PLAN.md) — todos and iteration direction
- [Changelog](CHANGELOG.md) — version change history
