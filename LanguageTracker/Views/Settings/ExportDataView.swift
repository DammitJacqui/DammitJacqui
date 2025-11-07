//
//  ExportDataView.swift
//  LanguageTracker
//
//  UI for exporting study data
//

import SwiftUI
import SwiftData

struct ExportDataView: View {
    @Query(sort: \Language.createdAt) private var languages: [Language]
    @State private var showingShareSheet = false
    @State private var fileToShare: URL?
    @State private var exportFormat: ExportFormat = .csv

    enum ExportFormat: String, CaseIterable {
        case csv = "CSV"
        case pdf = "PDF"
        case json = "JSON"

        var icon: String {
            switch self {
            case .csv: return "tablecells"
            case .pdf: return "doc.fill"
            case .json: return "doc.text"
            }
        }

        var description: String {
            switch self {
            case .csv: return "Spreadsheet format for Excel or Numbers"
            case .pdf: return "Formatted report document"
            case .json: return "Raw data for backup or transfer"
            }
        }
    }

    var body: some View {
        Form {
            Section {
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Image(systemName: "chart.bar.doc.horizontal")
                            .font(.title)
                            .foregroundColor(.blue)

                        VStack(alignment: .leading) {
                            Text("\(languages.count) Languages")
                                .font(.headline)

                            Text("\(totalHours) hours logged")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(.vertical, 8)
                }
            } header: {
                Text("Your Data")
            }

            Section {
                ForEach(ExportFormat.allCases, id: \.self) { format in
                    Button {
                        exportFormat = format
                        exportData(format: format)
                    } label: {
                        HStack {
                            Image(systemName: format.icon)
                                .font(.title3)
                                .foregroundColor(.blue)
                                .frame(width: 30)

                            VStack(alignment: .leading, spacing: 4) {
                                Text("Export as \(format.rawValue)")
                                    .font(.headline)
                                    .foregroundColor(.primary)

                                Text(format.description)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }

                            Spacer()

                            Image(systemName: "chevron.right")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        .padding(.vertical, 4)
                    }
                }
            } header: {
                Text("Export Format")
            } footer: {
                Text("Choose a format to export your language learning data.")
            }

            Section {
                VStack(alignment: .leading, spacing: 12) {
                    InfoRow(icon: "checkmark.circle", text: "All study sessions included")
                    InfoRow(icon: "checkmark.circle", text: "Progress and statistics")
                    InfoRow(icon: "checkmark.circle", text: "Goals and achievements")
                    InfoRow(icon: "checkmark.circle", text: "Journal entries (CSV/JSON)")
                }
                .padding(.vertical, 4)
            } header: {
                Text("What's Included")
            }

            Section {
                VStack(alignment: .leading, spacing: 8) {
                    Label("Your data never leaves your device", systemImage: "lock.shield")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Label("Exports are stored locally only", systemImage: "iphone")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .padding(.vertical, 4)
            } header: {
                Text("Privacy")
            }
        }
        .navigationTitle("Export Data")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showingShareSheet) {
            if let fileToShare = fileToShare {
                ShareSheet(items: [fileToShare])
            }
        }
    }

    private var totalHours: String {
        let hours = languages.reduce(0) { $0 + $1.totalHours }
        return String(format: "%.1f", hours)
    }

    private func exportData(format: ExportFormat) {
        let exportService = DataExportService.shared

        let url: URL? = switch format {
        case .csv:
            exportService.exportToCSV(languages: languages)
        case .pdf:
            exportService.exportToPDF(languages: languages)
        case .json:
            exportService.exportToJSON(languages: languages)
        }

        if let url = url {
            fileToShare = url
            showingShareSheet = true
        }
    }
}

struct InfoRow: View {
    let icon: String
    let text: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.green)
                .frame(width: 20)

            Text(text)
                .font(.subheadline)
        }
    }
}

struct ShareSheet: UIViewControllerRepresentable {
    let items: [Any]

    func makeUIViewController(context: Context) -> UIActivityViewController {
        let controller = UIActivityViewController(activityItems: items, applicationActivities: nil)
        return controller
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}

#Preview {
    NavigationStack {
        ExportDataView()
    }
}
