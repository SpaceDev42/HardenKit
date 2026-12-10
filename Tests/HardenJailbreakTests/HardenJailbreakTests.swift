import Testing
@testable import HardenJailbreak

@Suite("HardenJailbreak")
struct HardenJailbreakTests {
    @Test func moduleIsImportable() {
        _ = HardenJailbreak.self
    }
}
