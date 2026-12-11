import Foundation

// ext 补录字段定义族（app 面本地件，2026-12-11 techreq decimal 契约批随批落 app 面）：
// 原 shared 契约 ExtFieldDef/ExtFieldDefType/ExtFieldDefSource 三模型已随 2026-12-01
// 用户裁定退役（预览前补录弹窗退役，ext 字段在样品维护录入）——live 契约
// report-names 无 ext_fields，Wire/生成面不再携带，补录门显式空态。react
// ExtFieldDefLike（SampleExtFieldsModal.tsx）/ android `core/ExtFieldDef.kt` /
// flutter `lib/features/receipts/ext_field_def.dart` 本地件同姿势先例：类型落 app
// 面本地件，生成区保持机械单源（禁手改）。成员名照录退役生成形状。
//
// live 装载路径 extFields 恒空（APIGlue.reportNames 投影注记在案），非空 defs
// 仅测试注入面可达。

public struct ExtFieldDef: Sendable, Equatable {
    public let key: String
    public let label: String
    public let type: ExtFieldDefType
    public let required: Bool?
    public let options: [String]?
    public let tag: String?
    public let source: ExtFieldDefSource?

    public init(
        key: String, label: String, type: ExtFieldDefType,
        required: Bool? = nil, options: [String]? = nil, tag: String? = nil,
        source: ExtFieldDefSource? = nil
    ) {
        self.key = key
        self.label = label
        self.type = type
        self.required = required
        self.options = options
        self.tag = tag
        self.source = source
    }
}

/// 退役契约枚举照录（Values: text,number,date,select）。
public enum ExtFieldDefType: String, Sendable, CaseIterable {
    case text, number, date, select
}

/// 退役契约枚举照录（Values: sample,receipt）。
public enum ExtFieldDefSource: String, Sendable, CaseIterable {
    case sample, receipt
}

/// RN 缝行（app 面本地件）：VM 缝类型由生成 InspectionReportName 改挂本行
/// （android ReportNameRow 同构）——wire 投影 extFields 恒空（APIGlue.reportNames），
/// VM 补录门逻辑零改动（`?.extFields ?? []` 对本行成立）。
public struct ReportNameRow: Sendable, Equatable {
    public let code: String
    public let fullName: String?
    public let templatePath: String?
    public let extFields: [ExtFieldDef]

    public init(
        code: String, fullName: String? = nil, templatePath: String? = nil,
        extFields: [ExtFieldDef] = []
    ) {
        self.code = code
        self.fullName = fullName
        self.templatePath = templatePath
        self.extFields = extFields
    }
}
