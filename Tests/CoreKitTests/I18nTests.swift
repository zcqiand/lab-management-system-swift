import XCTest
@testable import CoreKit

/// 六语内核 + LocaleStore 单测（2026-12-27 多语言镜像波）。
final class I18nTests: XCTestCase {

    private func makeDefaults() -> UserDefaults {
        let suite = "I18nTests.\(UUID().uuidString)"
        let defaults = UserDefaults(suiteName: suite)!
        defaults.removePersistentDomain(forName: suite)
        return defaults
    }

    private func placeholders(_ template: String) -> [String] {
        var out: [String] = []
        var rest = template[...]
        while let open = rest.firstIndex(of: "{") {
            let afterOpen = rest.index(after: open)
            guard let close = rest[afterOpen...].firstIndex(of: "}") else { break }
            out.append(String(rest[afterOpen..<close]))
            rest = rest[rest.index(after: close)...]
        }
        return out.sorted()
    }

    func testSixLocalesInCanonicalOrderWithNativeNames() {
        XCTAssertEqual(AppLocale.allCases.map(\.rawValue), ["zh-CN", "zh-TW", "en", "ja", "de", "es"])
        XCTAssertEqual(
            AppLocale.allCases.map(\.displayName),
            ["简体中文", "繁體中文", "English", "日本語", "Deutsch", "Español"]
        )
        XCTAssertEqual(AppLocale.fallback, .zhCN)
        XCTAssertNil(AppLocale(rawValue: "fr"))
    }

    func testEveryLocaleCarriesSameNonBlankKeySetAsZhCN() {
        let baseline = I18n.messages(for: .zhCN)
        XCTAssertFalse(baseline.isEmpty)
        for locale in AppLocale.allCases {
            let table = I18n.messages(for: locale)
            XCTAssertEqual(Set(table.keys), Set(baseline.keys), "key set mismatch: \(locale.rawValue)")
            for (key, value) in table {
                XCTAssertFalse(value.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
                               "\(locale.rawValue):\(key)")
            }
        }
    }

    func testEveryLocalePreservesPlaceholderSetPerKey() {
        let baseline = I18n.messages(for: .zhCN)
        for locale in AppLocale.allCases {
            let table = I18n.messages(for: locale)
            for (key, template) in baseline {
                XCTAssertEqual(
                    placeholders(table[key] ?? ""),
                    placeholders(template),
                    "\(locale.rawValue):\(key)"
                )
            }
        }
    }

    func testTranslateReturnsLocalizedSubmitLabelForAllSixLocales() {
        let expected = ["登录", "登入", "Sign in", "ログイン", "Anmelden", "Iniciar sesión"]
        for (index, locale) in AppLocale.allCases.enumerated() {
            XCTAssertEqual(I18n.translate(locale, "login.submit"), expected[index])
        }
    }

    func testTranslateSubstitutesNamedParameters() {
        XCTAssertEqual(
            I18n.translate(.en, "login.section", params: ["clientId": "saas-console"]),
            "Sign in (saas-console)"
        )
    }

    func testTranslateReturnsKeyForUnknownKey() {
        XCTAssertEqual(I18n.translate(.en, "no.such.key"), "no.such.key")
    }

    func testHydrateReturnsFallbackWithoutWritingWhenStorageEmpty() {
        let defaults = makeDefaults()
        let store = LocaleStore(defaults: defaults)
        XCTAssertEqual(store.hydrate(), .zhCN)
        XCTAssertNil(defaults.object(forKey: LocaleStore.storageKey))
    }

    func testSelectPersistsLocaleCodeUnderRepoStorageKey() {
        let defaults = makeDefaults()
        let store = LocaleStore(defaults: defaults)
        store.select(.de)
        XCTAssertEqual(LocaleStore.storageKey, "lab.locale")
        XCTAssertEqual(defaults.string(forKey: LocaleStore.storageKey), "de")
        XCTAssertEqual(store.hydrate(), .de)
    }

    func testHydrateSelfHealsInvalidStoredCodeByRemovingIt() {
        let defaults = makeDefaults()
        defaults.set("fr", forKey: LocaleStore.storageKey)
        let store = LocaleStore(defaults: defaults)
        XCTAssertEqual(store.hydrate(), .zhCN)
        XCTAssertNil(defaults.object(forKey: LocaleStore.storageKey))
    }
}
