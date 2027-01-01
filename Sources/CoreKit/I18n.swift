import Foundation

// 六语 UI 界面语言内核（2026-12-27 多语言镜像波）：零依赖，文案键集六语齐。
public enum AppLocale: String, CaseIterable, Identifiable, Sendable {
    case zhCN = "zh-CN"
    case zhTW = "zh-TW"
    case en
    case ja
    case de
    case es

    public static let fallback: AppLocale = .zhCN

    public var id: String { rawValue }

    public var displayName: String {
        switch self {
        case .zhCN: return "简体中文"
        case .zhTW: return "繁體中文"
        case .en: return "English"
        case .ja: return "日本語"
        case .de: return "Deutsch"
        case .es: return "Español"
        }
    }
}

/// 语言选择的 UserDefaults 持久层：非法存量值自愈删除，空值只回退不写入。
public final class LocaleStore {
    public static let storageKey = "lab.locale"
    private let defaults: UserDefaults

    public init(defaults: UserDefaults) {
        self.defaults = defaults
    }

    public func hydrate() -> AppLocale {
        guard let raw = defaults.string(forKey: Self.storageKey), !raw.isEmpty else {
            return AppLocale.fallback
        }
        if let locale = AppLocale(rawValue: raw) {
            return locale
        }
        defaults.removeObject(forKey: Self.storageKey)
        return AppLocale.fallback
    }

    public func select(_ locale: AppLocale) {
        defaults.set(locale.rawValue, forKey: Self.storageKey)
    }
}

/// 文案目录 + 查表（缺失回退 zh-CN，再缺失回键名；占位符 {name} 替换）。
public enum I18n {
    public static func messages(for locale: AppLocale) -> [String: String] {
        switch locale {
        case .zhCN: return zhCN
        case .zhTW: return zhTW
        case .en: return en
        case .ja: return ja
        case .de: return de
        case .es: return es
        }
    }

    public static func translate(
        _ locale: AppLocale,
        _ key: String,
        params: [String: String] = [:]
    ) -> String {
        let template = messages(for: locale)[key]
            ?? messages(for: AppLocale.fallback)[key]
            ?? key
        var result = template
        for (name, value) in params {
            result = result.replacingOccurrences(of: "{\(name)}", with: value)
        }
        return result
    }

    private static let zhCN: [String: String] = [
        "language.switch": "界面语言",
        "login.title": "登录",
        "login.section": "登录（{clientId}）",
        "login.username": "用户名",
        "login.password": "密码",
        "login.submit": "登录",
        "login.sso": "SSO 登录",
        "config.title": "连接配置",
        "config.baseUrl": "后端地址",
        "config.save": "保存并进入",
        "config.sso": "SSO 配置",
        "config.ssoClientIdPlaceholder": "SSO client_id（如 lab-management）",
        "config.ssoCallbackSchemePlaceholder": "SSO 回调 scheme（如 labman）",
        "config.saveSso": "保存 SSO 配置",
        "config.ssoSaved": "已保存",
        "config.ssoFooter": "回调 scheme 须与本 App 注册的 URL scheme 一致",
    ]

    private static let zhTW: [String: String] = [
        "language.switch": "介面語言",
        "login.title": "登入",
        "login.section": "登入（{clientId}）",
        "login.username": "使用者名稱",
        "login.password": "密碼",
        "login.submit": "登入",
        "login.sso": "SSO 登入",
        "config.title": "連線設定",
        "config.baseUrl": "後端位址",
        "config.save": "儲存並進入",
        "config.sso": "SSO 設定",
        "config.ssoClientIdPlaceholder": "SSO client_id（如 lab-management）",
        "config.ssoCallbackSchemePlaceholder": "SSO 回呼 scheme（如 labman）",
        "config.saveSso": "儲存 SSO 設定",
        "config.ssoSaved": "已儲存",
        "config.ssoFooter": "回呼 scheme 須與本 App 註冊的 URL scheme 一致",
    ]

    private static let en: [String: String] = [
        "language.switch": "Language",
        "login.title": "Sign in",
        "login.section": "Sign in ({clientId})",
        "login.username": "Username",
        "login.password": "Password",
        "login.submit": "Sign in",
        "login.sso": "Sign in with SSO",
        "config.title": "Connection settings",
        "config.baseUrl": "Backend URL",
        "config.save": "Save and continue",
        "config.sso": "SSO setup",
        "config.ssoClientIdPlaceholder": "SSO client_id (e.g. lab-management)",
        "config.ssoCallbackSchemePlaceholder": "SSO callback scheme (e.g. labman)",
        "config.saveSso": "Save SSO settings",
        "config.ssoSaved": "Saved",
        "config.ssoFooter": "Callback scheme must match the URL scheme registered by this app",
    ]

    private static let ja: [String: String] = [
        "language.switch": "表示言語",
        "login.title": "ログイン",
        "login.section": "ログイン（{clientId}）",
        "login.username": "ユーザー名",
        "login.password": "パスワード",
        "login.submit": "ログイン",
        "login.sso": "SSO ログイン",
        "config.title": "接続設定",
        "config.baseUrl": "バックエンド URL",
        "config.save": "保存して続行",
        "config.sso": "SSO 設定",
        "config.ssoClientIdPlaceholder": "SSO client_id（例：lab-management）",
        "config.ssoCallbackSchemePlaceholder": "SSO コールバック scheme（例：labman）",
        "config.saveSso": "SSO 設定を保存",
        "config.ssoSaved": "保存しました",
        "config.ssoFooter": "コールバック scheme は本アプリに登録された URL scheme と一致する必要があります",
    ]

    private static let de: [String: String] = [
        "language.switch": "Sprache",
        "login.title": "Anmelden",
        "login.section": "Anmelden ({clientId})",
        "login.username": "Benutzername",
        "login.password": "Passwort",
        "login.submit": "Anmelden",
        "login.sso": "SSO-Anmeldung",
        "config.title": "Verbindungseinstellungen",
        "config.baseUrl": "Backend-URL",
        "config.save": "Speichern und fortfahren",
        "config.sso": "SSO-Konfiguration",
        "config.ssoClientIdPlaceholder": "SSO client_id (z. B. lab-management)",
        "config.ssoCallbackSchemePlaceholder": "SSO-Callback-Scheme (z. B. labman)",
        "config.saveSso": "SSO-Einstellungen speichern",
        "config.ssoSaved": "Gespeichert",
        "config.ssoFooter": "Das Callback-Scheme muss mit dem in dieser App registrierten URL-Scheme übereinstimmen",
    ]

    private static let es: [String: String] = [
        "language.switch": "Idioma",
        "login.title": "Iniciar sesión",
        "login.section": "Iniciar sesión ({clientId})",
        "login.username": "Usuario",
        "login.password": "Contraseña",
        "login.submit": "Iniciar sesión",
        "login.sso": "Iniciar sesión con SSO",
        "config.title": "Configuración de conexión",
        "config.baseUrl": "URL del backend",
        "config.save": "Guardar y continuar",
        "config.sso": "Configuración de SSO",
        "config.ssoClientIdPlaceholder": "SSO client_id (p. ej. lab-management)",
        "config.ssoCallbackSchemePlaceholder": "scheme de callback SSO (p. ej. labman)",
        "config.saveSso": "Guardar configuración SSO",
        "config.ssoSaved": "Guardado",
        "config.ssoFooter": "El scheme de callback debe coincidir con el URL scheme registrado en esta app",
    ]
}
