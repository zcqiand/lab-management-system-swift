import XCTest
import LabSharedGenerated
@testable import CoreKit

/// 401 语义批 T5（S1）：登录失败文案友好化——服务端 body JSON `message`
/// 真值优先，缺失/空回退固定文案；非 401 分支行为不变。
/// fake seam 抛 `ErrorResponse.error(401, data, nil, ...)`，不发真网络。
@MainActor
final class AuthViewModelLoginMessageTests: XCTestCase {

    private struct SeamedFailure: Error {}

    /// 401 body 构造：字典 → JSON Data（非 401/无 body 用例传 nil）。
    private func bodyData(message: String?) -> Data? {
        guard let message else { return nil }
        return try? JSONSerialization.data(
            withJSONObject: ["message": message]
        )
    }

    private func makeStore() -> SessionStore {
        let suite = "AuthViewModelLoginMessageTests.\(UUID().uuidString)"
        let defaults = UserDefaults(suiteName: suite)!
        defaults.removePersistentDomain(forName: suite)
        return SessionStore(defaults: defaults, secrets: InMemoryTokenStore())
    }

    private func makeVM(failure: Error) -> AuthViewModel {
        let store = makeStore()
        try? store.saveBaseURL("https://api.example.invalid")
        return AuthViewModel(
            store: store,
            seams: AuthViewModel.Seams(
                nativeLogin: { _, _ in throw failure },
                switchTenant: { _ in throw failure },
                logout: {}
            )
        )
    }

    func testLogin401WithBodyMessageShowsServerMessage() async throws {
    // fn: M01.F05.I06
        let data = bodyData(message: "用户名或密码错误")
        let vm = makeVM(failure: ErrorResponse.error(401, data, nil, SeamedFailure()))
        let ok = await vm.login(username: "alice", password: "wrong")
        XCTAssertFalse(ok)
        XCTAssertEqual(vm.phase, .failed("用户名或密码错误"))
    }

    func testLogin401WithoutBodyMessageShowsFallbackCopy() async throws {
        // 无 body / body 无 message / message 空串三形——统一回退固定文案。
        for failure in [
            ErrorResponse.error(401, nil, nil, SeamedFailure()),
            ErrorResponse.error(401, bodyData(message: nil), nil, SeamedFailure()),
            ErrorResponse.error(
                401, try! JSONSerialization.data(withJSONObject: ["code": "AUTH_FAILED"]),
                nil, SeamedFailure()
            ),
            ErrorResponse.error(
                401, try! JSONSerialization.data(withJSONObject: ["message": ""]),
                nil, SeamedFailure()
            ),
        ] {
            let vm = makeVM(failure: failure)
            let ok = await vm.login(username: "alice", password: "wrong")
            XCTAssertFalse(ok)
            XCTAssertEqual(vm.phase, .failed("登录失败，请检查用户名与密码"))
        }
    }

    func testLoginNon401KeepsExistingMessageShape() async throws {
        // 非 401 的 ErrorResponse 仍走「请求失败（HTTP n）」；非 ErrorResponse 仍走
        // String(describing:)——S1 不动既有分支。
        let vm500 = makeVM(failure: ErrorResponse.error(500, nil, nil, SeamedFailure()))
        let ok500 = await vm500.login(username: "alice", password: "wrong")
        XCTAssertFalse(ok500)
        XCTAssertEqual(vm500.phase, .failed("请求失败（HTTP 500）"))

        let vmSeamed = makeVM(failure: SeamedFailure())
        let okSeamed = await vmSeamed.login(username: "alice", password: "wrong")
        XCTAssertFalse(okSeamed)
        guard case .failed(let message) = vmSeamed.phase else {
            return XCTFail("非 ErrorResponse 失败必须呈 failed 态，实际 \(vmSeamed.phase)")
        }
        XCTAssertEqual(message, String(describing: SeamedFailure()))
    }

    func testSwitchTenant401KeepsUnfriendlyShape() async throws {
    // fn: M00.F02.I01
        // 终审修复波：S1 只限登录调用点——租户切换会话过期是业务面错误，
        // spec 明文本批不动，保持「请求失败（HTTP n）」原形状。
        let data = bodyData(message: "登录已过期，请重新登录")
        let vm = makeVM(failure: ErrorResponse.error(401, data, nil, SeamedFailure()))
        let ok = await vm.switchTenant(to: "TENANT-002")
        XCTAssertFalse(ok)
        XCTAssertEqual(vm.phase, .failed("请求失败（HTTP 401）"))
    }
}
