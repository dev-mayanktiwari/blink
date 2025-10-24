//
//  StorageManager.swift
//  Blink
//
//  Manages local storage of entries using UserDefaults
//

import Foundation

class StorageManager: ObservableObject {
    @Published var entries: [BlinkEntry] = []

    private let storageKey = "blinkEntries"

    init() {
        loadEntries()
    }

    // Load entries from UserDefaults
    func loadEntries() {
        guard let data = UserDefaults.standard.data(forKey: storageKey) else {
            entries = []
            return
        }

        do {
            entries = try JSONDecoder().decode([BlinkEntry].self, from: data)
        } catch {
            print("Error loading entries: \(error.localizedDescription)")
            entries = []
        }
    }

    // Save entries to UserDefaults
    private func saveEntries() {
        do {
            let data = try JSONEncoder().encode(entries)
            UserDefaults.standard.set(data, forKey: storageKey)
        } catch {
            print("Error saving entries: \(error.localizedDescription)")
        }
    }

    // Add a new entry
    func addEntry(label: String, value: String) {
        let newEntry = BlinkEntry(label: label, value: value)
        entries.append(newEntry)
        saveEntries()
    }

    // Update an existing entry
    func updateEntry(_ entry: BlinkEntry) {
        if let index = entries.firstIndex(where: { $0.id == entry.id }) {
            entries[index] = entry
            saveEntries()
        }
    }

    // Delete an entry
    func deleteEntry(_ entry: BlinkEntry) {
        entries.removeAll { $0.id == entry.id }
        saveEntries()
    }

    // Delete entries at specific offsets
    func deleteEntries(at offsets: IndexSet) {
        entries.remove(atOffsets: offsets)
        saveEntries()
    }
}
