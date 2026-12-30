import SwiftUI
import K4tanaCore

struct ContentView: View {
    @State private var selection = 0
    private let registry = ComponentRegistry()

    var body: some View {
        TabView(selection: $selection) {
            DashboardView(registry: registry)
                .tabItem { Label("Home", systemImage: "square.grid.2x2") }
                .tag(0)

            ComponentsView(registry: registry)
                .tabItem { Label("Components", systemImage: "shippingbox") }
                .tag(1)

            CompatibilityView()
                .tabItem { Label("Compatibility", systemImage: "checkmark.shield") }
                .tag(2)

            LogsView()
                .tabItem { Label("Logs", systemImage: "list.bullet.rectangle") }
                .tag(3)
        }
        .tint(.cyan)
        .preferredColorScheme(.dark)
    }
}

private struct DashboardView: View {
    let registry: ComponentRegistry

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("KT4")
                            .font(.largeTitle.bold())
                        Text("K4tana research environment")
                            .foregroundStyle(.secondary)
                    }

                    HStack(spacing: 12) {
                        StatusCard(title: "Components", value: "2", symbol: "shippingbox")
                        StatusCard(title: "Integration", value: "Not verified", symbol: "questionmark.circle")
                    }

                    VStack(alignment: .leading, spacing: 12) {
                        Text("Research components")
                            .font(.headline)
                        ForEach(registry.allRecords) { record in
                            ComponentRow(record: record)
                        }
                    }

                    Label("Research dashboard only — no system modifications are performed.", systemImage: "info.circle")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .padding(.top, 4)
                }
                .padding()
            }
            .navigationTitle("Overview")
        }
    }
}

private struct ComponentsView: View {
    let registry: ComponentRegistry

    var body: some View {
        NavigationStack {
            List(registry.allRecords) { record in
                ComponentRow(record: record)
                    .listRowBackground(Color(uiColor: .secondarySystemBackground))
            }
            .scrollContentBackground(.hidden)
            .navigationTitle("Components")
        }
    }
}

private struct CompatibilityView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "No verified results",
                systemImage: "checkmark.shield",
                description: Text("Compatibility records will appear here after they are documented and reviewed.")
            )
            .navigationTitle("Compatibility")
        }
    }
}

private struct LogsView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "No research events",
                systemImage: "list.bullet.rectangle",
                description: Text("Evidence and test notes have not been added yet.")
            )
            .navigationTitle("Logs")
        }
    }
}

private struct ComponentRow: View {
    let record: ComponentRecord

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: record.component == .darkSword ? "bolt.shield" : "terminal")
                .font(.title2)
                .foregroundStyle(.cyan)
                .frame(width: 42, height: 42)
                .background(.cyan.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 3) {
                Text(record.component.rawValue)
                    .font(.headline)
                Text("Version: \(record.version)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Text(record.status.rawValue)
                .font(.caption2.weight(.medium))
                .foregroundStyle(.secondary)
                .padding(.horizontal, 9)
                .padding(.vertical, 6)
                .background(.quaternary, in: Capsule())
        }
        .padding(.vertical, 4)
    }
}

private struct StatusCard: View {
    let title: String
    let value: String
    let symbol: String

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Image(systemName: symbol)
                .foregroundStyle(.cyan)
            Text(value)
                .font(.headline)
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 18))
    }
}
