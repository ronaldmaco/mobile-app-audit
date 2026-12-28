import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var session: Session
    @AppStorage("personalisedAds") private var personalisedAds = true

    var body: some View {
        Form {
            if session.isSignedIn {
                Section("Privacy") {
                    Toggle("Personalised ads", isOn: $personalisedAds)
                }
                Section("Account") {
                    Button("Delete account", role: .destructive) { session.deleteAccount() }
                }
            } else {
                Button("Sign in") { session.showSignIn = true }
            }
            Link("Privacy policy", destination: Links.privacy)
        }
    }
}
