//
//  DataExportService.swift
//  LanguageTracker
//
//  Export study data as CSV or PDF
//

import Foundation
import SwiftUI
import PDFKit

class DataExportService {
    static let shared = DataExportService()

    // MARK: - CSV Export

    func exportToCSV(languages: [Language]) -> URL? {
        var csvText = "Language,Date,Skill,Duration (hours),Session Type,Mood,Notes\n"

        for language in languages {
            guard let sessions = language.sessions else { continue }

            for session in sessions.sorted(by: { $0.startTime < $1.startTime }) {
                let dateFormatter = DateFormatter()
                dateFormatter.dateStyle = .short
                dateFormatter.timeStyle = .none

                let languageName = language.name
                let date = dateFormatter.string(from: session.startTime)
                let skill = session.skillType.rawValue
                let duration = String(format: "%.2f", session.duration)
                let sessionType = session.sessionType.rawValue
                let mood = session.journal?.mood.rawValue ?? "N/A"
                let notes = session.journal?.content.replacingOccurrences(of: "\n", with: " ").replacingOccurrences(of: ",", with: ";") ?? ""

                csvText += "\(languageName),\(date),\(skill),\(duration),\(sessionType),\(mood),\"\(notes)\"\n"
            }
        }

        // Save to temporary directory
        let fileName = "LanguageTracker-Export-\(Date().timeIntervalSince1970).csv"
        let path = FileManager.default.temporaryDirectory.appendingPathComponent(fileName)

        do {
            try csvText.write(to: path, atomically: true, encoding: .utf8)
            return path
        } catch {
            print("Error writing CSV: \(error)")
            return nil
        }
    }

    // MARK: - PDF Export

    func exportToPDF(languages: [Language]) -> URL? {
        let pdfMetaData = [
            kCGPDFContextCreator: "LanguageTracker",
            kCGPDFContextAuthor: "LanguageTracker App",
            kCGPDFContextTitle: "Language Learning Progress Report"
        ]

        let format = UIGraphicsPDFRendererFormat()
        format.documentInfo = pdfMetaData as [String: Any]

        let pageWidth: CGFloat = 8.5 * 72.0
        let pageHeight: CGFloat = 11 * 72.0
        let pageRect = CGRect(x: 0, y: 0, width: pageWidth, height: pageHeight)

        let renderer = UIGraphicsPDFRenderer(bounds: pageRect, format: format)

        let fileName = "LanguageTracker-Report-\(Date().timeIntervalSince1970).pdf"
        let path = FileManager.default.temporaryDirectory.appendingPathComponent(fileName)

        do {
            try renderer.writePDF(to: path) { context in
                context.beginPage()
                drawPDFContent(in: pageRect, languages: languages)
            }
            return path
        } catch {
            print("Error creating PDF: \(error)")
            return nil
        }
    }

    private func drawPDFContent(in pageRect: CGRect, languages: [Language]) {
        let margin: CGFloat = 50
        var yPosition: CGFloat = margin

        // Title
        let titleFont = UIFont.boldSystemFont(ofSize: 24)
        let titleAttributes: [NSAttributedString.Key: Any] = [.font: titleFont]
        let title = "Language Learning Progress Report"
        let titleSize = title.size(withAttributes: titleAttributes)
        title.draw(at: CGPoint(x: margin, y: yPosition), withAttributes: titleAttributes)
        yPosition += titleSize.height + 20

        // Date
        let dateFormatter = DateFormatter()
        dateFormatter.dateStyle = .long
        let dateFont = UIFont.systemFont(ofSize: 12)
        let dateAttributes: [NSAttributedString.Key: Any] = [
            .font: dateFont,
            .foregroundColor: UIColor.gray
        ]
        let dateText = "Generated on \(dateFormatter.string(from: Date()))"
        dateText.draw(at: CGPoint(x: margin, y: yPosition), withAttributes: dateAttributes)
        yPosition += 30

        // Summary
        let totalHours = languages.reduce(0) { $0 + $1.totalHours }
        let totalSessions = languages.reduce(0) { $0 + ($1.sessions?.count ?? 0) }

        let summaryFont = UIFont.systemFont(ofSize: 14)
        let summaryAttributes: [NSAttributedString.Key: Any] = [.font: summaryFont]

        let summary = """
        Total Languages: \(languages.count)
        Total Hours: \(String(format: "%.1f", totalHours))
        Total Sessions: \(totalSessions)
        """

        summary.draw(at: CGPoint(x: margin, y: yPosition), withAttributes: summaryAttributes)
        yPosition += 80

        // Language Details
        let headerFont = UIFont.boldSystemFont(ofSize: 18)
        let headerAttributes: [NSAttributedString.Key: Any] = [.font: headerFont]

        "Languages".draw(at: CGPoint(x: margin, y: yPosition), withAttributes: headerAttributes)
        yPosition += 30

        for language in languages {
            let langFont = UIFont.boldSystemFont(ofSize: 14)
            let langAttributes: [NSAttributedString.Key: Any] = [.font: langFont]

            language.name.draw(at: CGPoint(x: margin, y: yPosition), withAttributes: langAttributes)
            yPosition += 20

            let detailFont = UIFont.systemFont(ofSize: 12)
            let detailAttributes: [NSAttributedString.Key: Any] = [.font: detailFont]

            let details = """
            Total Hours: \(String(format: "%.1f", language.totalHours))
            Current Streak: \(language.currentStreak) days
            Listening: \(String(format: "%.1f", language.hoursForSkill(.listening)))h
            Speaking: \(String(format: "%.1f", language.hoursForSkill(.speaking)))h
            Reading: \(String(format: "%.1f", language.hoursForSkill(.reading)))h
            Writing: \(String(format: "%.1f", language.hoursForSkill(.writing)))h
            """

            details.draw(at: CGPoint(x: margin + 20, y: yPosition), withAttributes: detailAttributes)
            yPosition += 120
        }
    }

    // MARK: - JSON Export (for backup/restore)

    func exportToJSON(languages: [Language]) -> URL? {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        encoder.dateEncodingStrategy = .iso8601

        do {
            // Note: This requires making models Codable
            // Simplified export structure
            var exportData: [[String: Any]] = []

            for language in languages {
                var langData: [String: Any] = [
                    "name": language.name,
                    "nativeName": language.nativeName,
                    "totalHours": language.totalHours,
                    "currentStreak": language.currentStreak
                ]

                exportData.append(langData)
            }

            let jsonData = try JSONSerialization.data(withJSONObject: exportData, options: .prettyPrinted)

            let fileName = "LanguageTracker-Backup-\(Date().timeIntervalSince1970).json"
            let path = FileManager.default.temporaryDirectory.appendingPathComponent(fileName)

            try jsonData.write(to: path)
            return path
        } catch {
            print("Error creating JSON: \(error)")
            return nil
        }
    }
}
