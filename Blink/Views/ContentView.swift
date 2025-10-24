//
//  ContentView.swift
//  Blink
//
//  Main view for the popover panel
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var storageManager: StorageManager
    @EnvironmentObject var launchAtLoginManager: LaunchAtLoginManager
    @State private var showingAddSheet = false

    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                Text("BLINK")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.primary)

                Spacer()

                Button(action: {
                    showingAddSheet = true
                }) {
                    Image(systemName: "plus.circle.fill")
                        .font(.system(size: 18))
                        .foregroundColor(.blue)
                }
                .buttonStyle(PlainButtonStyle())
                .help("Add new entry")

                Button(action: quitApp) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 18))
                        .foregroundColor(.gray)
                }
                .buttonStyle(PlainButtonStyle())
                .help("Quit Blink")
            }
            .padding()
            .background(Color(NSColor.windowBackgroundColor))

            Divider()

            // Launch at Login setting
            HStack {
                Text("Launch at Login")
                    .font(.system(size: 12))
                    .foregroundColor(.secondary)

                Spacer()

                Toggle("", isOn: Binding(
                    get: { launchAtLoginManager.isEnabled },
                    set: { _ in launchAtLoginManager.toggle() }
                ))
                .toggleStyle(.switch)
            }
            .padding(.horizontal)
            .padding(.vertical, 8)
            .background(Color(NSColor.controlBackgroundColor).opacity(0.3))

            Divider()

            // Entries list
            if storageManager.entries.isEmpty {
                VStack(spacing: 12) {
                    Image(systemName: "tray")
                        .font(.system(size: 48))
                        .foregroundColor(.gray.opacity(0.5))

                    Text("No entries yet")
                        .font(.system(size: 14))
                        .foregroundColor(.gray)

                    Text("Click + to add your first entry")
                        .font(.system(size: 12))
                        .foregroundColor(.gray.opacity(0.7))
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding()
            } else {
                ScrollView {
                    LazyVStack(spacing: 8) {
                        ForEach(storageManager.entries) { entry in
                            EntryRow(entry: entry)
                                .environmentObject(storageManager)
                        }
                    }
                    .padding()
                }
            }
        }
        .frame(width: 400, height: 500)
        .background(Color(NSColor.windowBackgroundColor))
        .sheet(isPresented: $showingAddSheet) {
            AddEntryView(isPresented: $showingAddSheet)
                .environmentObject(storageManager)
        }
    }

    private func quitApp() {
        NSApplication.shared.terminate(nil)
    }
}
