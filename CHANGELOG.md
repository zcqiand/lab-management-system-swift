# 更新日志

格式照 `v<MAJOR>.<MINOR>.<PATCH>-<YYYYMMDD>`（tag 即放行：全量回归绿后打 tag）。

历史版本（tag 底账，明细见 git log）：

- `v0.1.3-20261006`（2026-10-06）— chore(state): alignment 索引机刷——--all round3 SSOT 扫描副产品（annot/分隔符归一）
- `v0.1.2-20261004`（2026-10-04）— docs(handoff): 收录 code-suite-handoff v1 写书事实底
- `v0.1.1-20261004`（2026-10-04）— docs(anchor): xr-know-013 植锚 — 10 个 fn-ID 挂 @impl/@entry（纯注释 +10/-0）
- `v0.1.0-20261003`（2026-10-03）— chore(state): 首冻结前置 — 补齐 09-30 验收批遗留 state + session.json 记录 2026-10-03 门禁重跑全绿

## [Unreleased]

- **shared 5.147 分页 @doc 校准镜像（2027-01-01，shared 0888649）**：gen-shared regen
  生成物（op/model 描述注释面漂移，纯描述零线格式）；shared 侧通用 `Page<T>` 中性化 +
  切片域 8 op 语义落定见 shared CHANGELOG 正典条。


- **登录页语言切换 Picker 移到登录按钮下方（2026-12-27 用户令「切换语言要放到登录按钮下面」）**：`Sources/App/LoginView.swift` 把语言 `Section{Picker}` 从 Form 顶部移到登录 `Button` Section 之后（SSO Section 之前）；仅调整 Section 顺序，控件与样式不变。兄弟仓同步清单：saas-nextjs/react/vue/angular/flutter/swift 同批回放。
- **六语 UI 界面语言（2026-12-27 多语言镜像波）**：CoreKit 零依赖 `AppLocale` + `LocaleStore`
  （UserDefaults 键 `lab.locale`，非法存量值自愈删除、空值回退默认不写入）+ `I18n` 六语
  （zh-CN / zh-TW / en / ja / de / es）文案目录与 `{param}` 占位符替换；登录页新增紧凑
  Picker 语言选择，登录/SSO 与连接配置（含 SSO 配置区）全量翻译，原有布局不改形；
  新增 `I18nTests` 9 测；无新增依赖，gate L0-L5 全绿（L2/L4 home-mac 远程）。
- **码表批② tenantId 摘键 regen 波（2026-12-13，shared 4d42191）**：gen-shared regen
  生成区增量仅一件——四码表 `InspectionBrand`/`InspectionModel`/`InspectionSpec`/
  `InspectionGrade` 生成模型摘 `tenantId`（平台级全局共享，DB 无 tenant_id 列）；
  手写面对四码表零引用零机械修。
- **401 语义批 T5：登录 401 文案友好化 + APIGlue 登录路径排除（2026-12-12）**：
  - **S1**：`AuthViewModel.message(of:)` 增登录调用点 401 分支——body JSON `message`
    真值优先，缺失/空回退「登录失败，请检查用户名与密码」；**终审修复：范围收回
    登录调用点**（`login:` 上下文参数），租户切换等业务面 401 保持原
    「请求失败（HTTP n）」形状（spec S1 明文业务面错误呈现本批不动）。
  - **S2**：`APIGlue.run` 401 拦截增路径排除——纯函数 `isNativeLoginPath(_:)` 命中
    `/api/auth/native-login` 不 fire `onUnauthorized`（登录 401 归 S1 文案面，
    不清会话）；业务端点 401 回调零丢失。
  - 测试：`Tests/CoreKitTests/AuthViewModelLoginMessageTests.swift` 四测（登录 401
    带 message / 缺省回退×4 形 / 非 401 不变 / 切换租户 401 保持原形状）。
  - **`f9f60d8` 机械修复注记**：89d994e regen（techreq decimal）漏改消费面——
    `DataEntry.swift` 两处仍传已退役 `requirementCode`、`DataEntryTests`/
    `ReportPreviewTests` fixture 缺必填 `ext`/仍用已退役 `rawName` 三字段，
    master HEAD L4 编译即红（本批前已坏）；本批机械对齐，无行为变更。
  - **Mac 复核挂账清偿**：上批「swift 编译/测试复核待 Mac 侧收口」挂账本批清偿——
    home-mac 远程门禁 `swift test` 全量绿 + L4 附加段 xcodebuild（App target）+
    模拟器安装冒烟全绿（gate exit 0）。
  - **兄弟仓同步清单（401 语义四仓批）**：flutter 不动裁定（文案与拦截器已是正形）；
    react-native 自动 401 拦截归 Phase 1 token 注入接线挂账。
  - 后续候选挂账：POST body 重放测试（401 拦截端到端验证）另批；`urlResponse` nil
    边缘（无响应体的传输层错误）已审读确认走「不清会话」分支，记录在案。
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
