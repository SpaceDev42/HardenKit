import Testing
import HardenKit

@Suite("HardenKit umbrella")
struct HardenKitTests {
    /// Solo con `import HardenKit` deben ser visibles todos los módulos.
    @Test func reExportsAllModules() {
        _ = HardenKeychain.self
        _ = HardenBiometrics.self
        _ = HardenPinning.self
        _ = HardenJailbreak.self
    }
}
