import SwiftUI
import StoreKit

struct SettingsView: View {
    @Bindable var settingsManager: SettingsManager
    @Binding var showOnboarding: Bool
    @Environment(\.dismiss) private var dismiss
    @State private var showingMailError = false

    var body: some View {
        NavigationStack {
            Form {
                // MARK: - Search & Filters
                Section {
                    Picker("Search Radius", selection: $settingsManager.searchRadius) {
                        ForEach(SearchRadius.allCases) { radius in
                            Text(radius.label(unit: settingsManager.distanceUnit)).tag(radius)
                        }
                    }
                    .pickerStyle(.menu)

                    Toggle("Open Now Only", isOn: $settingsManager.defaultOpenNowOnly)

                    Picker("Sort By", selection: $settingsManager.defaultSortOrder) {
                        ForEach(SortOption.allCases) { option in
                            Text(option.rawValue).tag(option)
                        }
                    }
                    .pickerStyle(.menu)

                    Picker("Minimum Rating", selection: $settingsManager.defaultMinRating) {
                        Text("Any").tag(0.0)
                        Text("3+ Stars").tag(3.0)
                        Text("3.5+ Stars").tag(3.5)
                        Text("4+ Stars").tag(4.0)
                        Text("4.5+ Stars").tag(4.5)
                    }
                    .pickerStyle(.menu)

                    Picker("Price Range", selection: $settingsManager.defaultPriceFilter) {
                        ForEach(PriceFilter.allCases) { price in
                            Text(price.label).tag(price)
                        }
                    }
                    .pickerStyle(.menu)

                    Button("Reset Filters to Defaults", role: .destructive) {
                        HapticManager.notification(.warning)
                        withAnimation { settingsManager.resetFilterDefaults() }
                    }
                } header: {
                    Text("Search & Filters")
                } footer: {
                    Text("These defaults apply when you open the app or pull to refresh. Adjust per-search in the filter chips.")
                }

                // MARK: - Distance & Units
                Section {
                    Picker("Distance Unit", selection: $settingsManager.distanceUnit) {
                        ForEach(DistanceUnit.allCases) { unit in
                            Text(unit.rawValue).tag(unit)
                        }
                    }
                    .pickerStyle(.segmented)
                } header: {
                    Text("Distance & Units")
                } footer: {
                    Text("Affects all distance displays: search radius, result distances, and the widget.")
                }

                // MARK: - General
                Section {
                    Toggle("Haptic Feedback", isOn: $settingsManager.hapticsEnabled)
                    Toggle("In-App Sounds", isOn: $settingsManager.soundsEnabled)

                    Button("Re-show Onboarding") {
                        UserDefaults.standard.set(false, forKey: "hasSeenOnboarding")
                        showOnboarding = true
                        dismiss()
                    }

                    Link(destination: URL(string: UIApplication.openSettingsURLString)!) {
                        SettingsRow(
                            icon: "location.circle",
                            title: "Location Settings",
                            subtitle: "Manage location permission"
                        )
                    }

                    Link(destination: URL(string: "https://github.com/prasta1")!) {
                        SettingsRow(
                            icon: "person.circle",
                            title: "About the Developer",
                            subtitle: "View GitHub profile"
                        )
                    }
                } header: {
                    Text("General")
                } footer: {
                    Text("Haptics and sounds use system settings. Disable here to override.")
                }

                // MARK: - Feedback & Support
                Section {
                    Button("Report a Bug") {
                        openEmail(subject: "TacoScout Bug Report", body: bugReportBody)
                    }

                    Button("Request a Feature") {
                        openEmail(subject: "TacoScout Feature Request", body: featureRequestBody)
                    }

                    Button("Rate TacoScout", action: requestAppReview)
                } header: {
                    Text("Feedback & Support")
                } footer: {
                    VStack(spacing: 8) {
                        Text("TacoScout · Version \(appVersion)")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        Text("Built with Apple Maps & Google Places")
                            .font(.caption2)
                            .foregroundStyle(.tertiary)
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.top, 4)
                }
            }
            .tint(.tacoOrange)
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
            .alert("Unable to Send", isPresented: $showingMailError) {
                Button("OK", role: .cancel) {}
            } message: {
                Text("Could not open your email client. You can reach us at pdwerx@gmail.com")
            }
        }
    }

    private var appVersion: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
    }

    private var bugReportBody: String {
        """
        
        --- Please describe the bug below ---
        
        What happened:
        
        
        What I expected:
        
        
        Steps to reproduce:
        1.
        2.
        3.
        
        ---
        App Version: \(appVersion)
        iOS: \(UIDevice.current.systemVersion)
        Device: \(UIDevice.current.model)
        """
    }

    private var featureRequestBody: String {
        """
        
        --- Describe your idea below ---
        
        What I'd love to see:
        
        
        Why it would be useful:
        
        
        ---
        App Version: \(appVersion)
        """
    }

    private func openEmail(subject: String, body: String) {
        let encodedSubject = subject.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        let encodedBody = body.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        let mailto = "mailto:pdwerx@gmail.com?subject=\(encodedSubject)&body=\(encodedBody)"

        if let url = URL(string: mailto) {
            UIApplication.shared.open(url) { success in
                if !success {
                    showingMailError = true
                }
            }
        } else {
            showingMailError = true
        }
    }

    private func requestAppReview() {
        guard let scene = UIApplication.shared.connectedScenes.first(where: { $0.activationState == .foregroundActive }) as? UIWindowScene else { return }
        AppStore.requestReview(in: scene)
    }
}

private struct SettingsRow: View {
    let icon: String
    let title: String
    let subtitle: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundStyle(Color.tacoOrange)
                .frame(width: 28)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.body)
                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Image(systemName: "arrow.up.right.square")
                .font(.caption)
                .foregroundStyle(.tertiary)
        }
        .contentShape(Rectangle())
    }
}

#Preview {
    SettingsView(settingsManager: SettingsManager(), showOnboarding: .constant(false))
}