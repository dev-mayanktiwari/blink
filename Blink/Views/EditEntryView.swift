//
//  EditEntryView.swift
//  Blink
//
//  View for editing an existing entry
//

import SwiftUI

struct EditEntryView: View {
    @EnvironmentObject var storageManager: StorageManager
    let entry: BlinkEntry
    @Binding var isPresented: Bool

    @State private var label: String = ""
    @State private var value: String = ""
    @FocusState private var focusedField: Field?

    enum Field {
        case label, value
    }

    var body: some View {
        VStack(spacing: 20) {
            Text("Edit Entry")
                .font(.system(size: 18, weight: .bold))

            VStack(alignment: .leading, spacing: 8) {
                Text("Label")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.secondary)

                TextField("Label", text: $label)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .focused($focusedField, equals: .label)
            }

            VStack(alignment: .leading, spacing: 8) {
                Text("Value")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.secondary)

                TextField("Value", text: $value)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .focused($focusedField, equals: .value)
            }

            HStack(spacing: 12) {
                Button("Cancel") {
                    isPresented = false
                }
                .keyboardShortcut(.escape)

                Button("Save") {
                    saveEntry()
                }
                .keyboardShortcut(.return)
                .disabled(label.isEmpty || value.isEmpty)
            }
        }
        .padding(24)
        .frame(width: 350)
        .onAppear {
            label = entry.label
            value = entry.value
            focusedField = .label
        }
    }

    private func saveEntry() {
        guard !label.isEmpty && !value.isEmpty else { return }
        var updatedEntry = entry
        updatedEntry.label = label
        updatedEntry.value = value
        storageManager.updateEntry(updatedEntry)
        isPresented = false
    }
}
