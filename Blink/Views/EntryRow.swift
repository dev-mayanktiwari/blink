//
//  EntryRow.swift
//  Blink
//
//  Individual entry row with copy, edit, and delete functionality
//

import SwiftUI
import AppKit

struct EntryRow: View {
    @EnvironmentObject var storageManager: StorageManager
    let entry: BlinkEntry

    @State private var showingEditSheet = false
    @State private var copiedState = false

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(entry.label)
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(.primary)

                Spacer()

                // Edit button
                Button(action: {
                    showingEditSheet = true
                }) {
                    Image(systemName: "pencil")
                        .font(.system(size: 12))
                        .foregroundColor(.blue)
                }
                .buttonStyle(PlainButtonStyle())
                .help("Edit entry")

                // Delete button
                Button(action: deleteEntry) {
                    Image(systemName: "trash")
                        .font(.system(size: 12))
                        .foregroundColor(.red)
                }
                .buttonStyle(PlainButtonStyle())
                .help("Delete entry")
            }

            HStack {
                Text(entry.value)
                    .font(.system(size: 12, design: .monospaced))
                    .foregroundColor(.secondary)
                    .lineLimit(1)
                    .truncationMode(.middle)

                Spacer()

                // Copy button
                Button(action: copyToClipboard) {
                    HStack(spacing: 4) {
                        Image(systemName: copiedState ? "checkmark" : "doc.on.doc")
                            .font(.system(size: 11))
                        Text(copiedState ? "Copied!" : "Copy")
                            .font(.system(size: 11, weight: .medium))
                    }
                    .foregroundColor(copiedState ? .green : .blue)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(
                        RoundedRectangle(cornerRadius: 6)
                            .fill(copiedState ? Color.green.opacity(0.1) : Color.blue.opacity(0.1))
                    )
                }
                .buttonStyle(PlainButtonStyle())
                .help("Copy to clipboard")
            }
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill(Color(NSColor.controlBackgroundColor))
        )
        .sheet(isPresented: $showingEditSheet) {
            EditEntryView(entry: entry, isPresented: $showingEditSheet)
                .environmentObject(storageManager)
        }
    }

    private func copyToClipboard() {
        let pasteboard = NSPasteboard.general
        pasteboard.clearContents()
        pasteboard.setString(entry.value, forType: .string)

        // Show "Copied!" feedback
        copiedState = true

        // Reset after 1.5 seconds
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            copiedState = false
        }
    }

    private func deleteEntry() {
        storageManager.deleteEntry(entry)
    }
}
