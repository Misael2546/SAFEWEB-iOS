
import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var viewModel: ProtectionViewModel

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 22) {
                    header
                    protectionCard
                    quickActions
                    privacyNote
                }
                .padding()
            }
            .background(Color(red: 0.96, green: 0.97, blue: 0.99))
            .navigationBarHidden(true)
        }
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 5) {
                Text("SAFEWEB")
                    .font(.system(size: 27, weight: .heavy, design: .rounded))
                    .tracking(1.2)
                Text("Navegación más segura")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Image(systemName: "shield.lefthalf.filled")
                .font(.system(size: 29, weight: .semibold))
                .foregroundStyle(Color.blue)
                .padding(13)
                .background(.white, in: Circle())
        }
        .padding(.top, 18)
    }

    private var protectionCard: some View {
        VStack(spacing: 16) {
            Image(systemName: viewModel.protectionEnabled
                  ? "checkmark.shield.fill" : "shield.slash")
                .font(.system(size: 48))
                .foregroundStyle(viewModel.protectionEnabled ? .green : .blue)

            Text(viewModel.protectionEnabled
                 ? "Protección activada (demo)" : "Protección desactivada")
                .font(.title3.bold())

            Text("Este prototipo muestra la experiencia de uso. El bloqueo real todavía no está conectado.")
                .font(.footnote)
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)

            Button {
                viewModel.toggleProtection()
            } label: {
                Text(viewModel.protectionEnabled
                     ? "Desactivar demostración" : "Activar demostración")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue, in: RoundedRectangle(cornerRadius: 14))
                    .foregroundStyle(.white)
            }
        }
        .padding(22)
        .frame(maxWidth: .infinity)
        .background(.white, in: RoundedRectangle(cornerRadius: 24))
    }

    private var quickActions: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Tu espacio de protección")
                .font(.headline)

            actionRow(icon: "globe", title: "Sitios web",
                      subtitle: "Próximamente: selección de dominios")
            actionRow(icon: "person.2.fill", title: "Modo familiar",
                      subtitle: "Controles para dispositivos familiares")
            actionRow(icon: "chart.bar.fill", title: "Actividad",
                      subtitle: "Intentos bloqueados: \(viewModel.blockedAttempts)")
        }
    }

    private func actionRow(icon: String, title: String,
                           subtitle: String) -> some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundStyle(.blue)
                .frame(width: 42, height: 42)
                .background(Color.blue.opacity(0.09),
                            in: RoundedRectangle(cornerRadius: 12))
            VStack(alignment: .leading, spacing: 3) {
                Text(title).fontWeight(.semibold)
                Text(subtitle).font(.caption).foregroundStyle(.secondary)
            }
            Spacer()
            Image(systemName: "chevron.right")
                .font(.caption.bold())
                .foregroundStyle(.tertiary)
        }
        .padding(14)
        .background(.white, in: RoundedRectangle(cornerRadius: 16))
    }

    private var privacyNote: some View {
        Label("Privacidad primero: este prototipo no envía datos.",
              systemImage: "lock.fill")
            .font(.caption)
            .foregroundStyle(.secondary)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.top, 4)
    }
}

#Preview {
    ContentView()
        .environmentObject(ProtectionViewModel())
}
