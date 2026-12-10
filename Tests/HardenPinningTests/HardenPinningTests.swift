import Testing
@testable import HardenPinning

@Suite("HardenPinning")
struct HardenPinningTests {
    @Test func moduleIsImportable() {
        _ = HardenPinning.self
    }
}
