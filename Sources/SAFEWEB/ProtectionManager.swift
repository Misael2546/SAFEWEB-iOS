
import Foundation
import FamilyControls
import ManagedSettings
import DeviceActivity

final class ProtectionManager {

    private let store = ManagedSettingsStore()

    func requestAuthorization() async throws {
        try await AuthorizationCenter.shared
            .requestAuthorization(for: .individual)
    }

    func activateProtection() {
        // Aquí se integrarán las restricciones
        // autorizadas por el usuario.
    }

    func deactivateProtection() {
        store.clearAllSettings()
    }
}
