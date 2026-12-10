import Testing
@testable import HardenBiometrics

@Suite("HardenBiometrics")
struct HardenBiometricsTests {
    @Test func moduleIsImportable() {
        _ = HardenBiometrics.self
    }
}
