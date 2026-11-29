
import Foundation
import SwiftUI

@MainActor
final class ProtectionViewModel: ObservableObject {

    @Published var protectionEnabled = false
    @Published var familyModeEnabled = false
    @Published var blockedAttempts = 0

    func toggleProtection() {
        // Demostración visual.
        // El bloqueo real se integrará posteriormente.
        protectionEnabled.toggle()
    }
}
