import SwiftUI

struct PreferencesView: View {

    @AppStorage("preferredLocation") private var preferredLocation: String = "Any"
    @AppStorage("darkModeEnabled") private var darkModeEnabled: Bool = false
    @AppStorage("onlyFavorites") private var onlyFavorites: Bool = false

    var body: some View {
        ZStack {

            LinearGradient(
                colors: [
                    Color("Rosa_1"),
                    Color("Rosa_2"),
                    Color("Rosa_3"),
                    Color("Rosa_4")
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 24) {

                    preferenceCard {
                        VStack(alignment: .leading, spacing: 12) {

                            Text("Preferred Location")
                                .font(.headline)
                                .foregroundStyle(Color("Rosa_0"))

                            Picker("Location", selection: $preferredLocation) {
                                Text("Any").tag("Any")
                                Text("Spain").tag("Spain")
                                Text("Europe").tag("Europe")
                                Text("USA").tag("USA")
                            }
                            .pickerStyle(.menu)

                            Text("Used to filter content by region.")
                                .font(.caption)
                                .foregroundStyle(Color("Rosa_5"))
                        }
                    }

                    preferenceCard {
                        VStack(alignment: .leading, spacing: 16) {

                            Text("Visual Preferences")
                                .font(.headline)
                                .foregroundStyle(Color("Rosa_0"))

                            Toggle("Enable dark mode", isOn: $darkModeEnabled)
                        }
                        .toggleStyle(SwitchToggleStyle(tint: Color("Rosa_0")))
                    }

                    Spacer(minLength: 30)
                }
                .padding(.top, 20)
            }
        }
        .navigationTitle("Preferences")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func preferenceCard<Content: View>(
        @ViewBuilder content: () -> Content
    ) -> some View {
        content()
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 22)
                    .fill(Color("Rosa_4"))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 22)
                    .stroke(Color("Rosa_0").opacity(0.25), lineWidth: 1)
            )
            .shadow(color: .black.opacity(0.08), radius: 8)
            .padding(.horizontal, 16)
    }
}

#Preview {
    NavigationStack {
        PreferencesView()
    }
}
