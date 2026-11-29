
import SwiftUI

@main
struct SAFEWEBApp: App {
    @StateObject private var viewModel = ProtectionViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(viewModel)
                .preferredColorScheme(.light)
        }
    }
}
