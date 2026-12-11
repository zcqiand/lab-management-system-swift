# 更新日志

格式照 `v<MAJOR>.<MINOR>.<PATCH>-<YYYYMMDD>`（tag 即放行：全量回归绿后打 tag）。

历史版本（tag 底账，明细见 git log）：

- `v0.1.3-20261006`（2026-10-06）— chore(state): alignment 索引机刷——--all round3 SSOT 扫描副产品（annot/分隔符归一）
- `v0.1.2-20261004`（2026-10-04）— docs(handoff): 收录 code-suite-handoff v1 写书事实底
- `v0.1.1-20261004`（2026-10-04）— docs(anchor): xr-know-013 植锚 — 10 个 fn-ID 挂 @impl/@entry（纯注释 +10/-0）
- `v0.1.0-20261003`（2026-10-03）— chore(state): 首冻结前置 — 补齐 09-30 验收批遗留 state + session.json 记录 2026-10-03 门禁重跑全绿

## [Unreleased]

- **techreq decimal 契约批 + extFields 退役补课（2026-12-11，shared cd8938c 人批甲案同批）**：
  - 生成区 regen 对齐 shared cd8938c：TechnicalRequirement/Create/Update
    minValue/maxValue int32→decimal → swift `Int?`→`Double?`（live rules 386/1581 行
    小数限值解码即炸根因，android T7 live 首航实锤）。
  - **extFields 退役补课**（本仓 gen 陈旧，regen 一并吃进 2026-12-01 退役）：生成面
    ExtFieldDef 三模型退役 → CoreKit 本地件 `Sources/CoreKit/ExtFieldDef.swift`
    （react ExtFieldDefLike / android / flutter 本地件同姿势）+ `ReportNameRow` 缝行；
    SampleExtViewModel 缝类型改挂 ReportNameRow（`?.extFields ?? []` 补录门逻辑零
    改动）、APIGlue.reportNames wire 投影 extFields 恒空显式空态。
  - SampleExtTests 七处构造改挂 ReportNameRow。
  - **挂账：本仓门禁跑不了（Mac 挂账照旧）——本批 swift 编译/测试复核待 Mac 侧
    `swift test` 收口**（app 面手术盲改，形状对齐 android/flutter 已验证同构）。
- chore(rename): 系统显示名统一（suite 全家族批）——「实验室管理系统」→「建筑工程实验室管理系统」；「身份平台」名称位（标题/品牌/包描述/UI 标签）→「SaaS 多租户多应用身份平台」，行文短称保留。同批兄弟仓同节奏提交。
