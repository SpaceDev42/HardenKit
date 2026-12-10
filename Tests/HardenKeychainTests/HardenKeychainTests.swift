import Testing
@testable import HardenKeychain

@Suite("HardenKeychain")
struct HardenKeychainTests {
    @Test func moduleIsImportable() {
        _ = HardenKeychain.self
    }
}
