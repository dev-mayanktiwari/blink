//
//  AddEntryView.swift
//  Blink
//
//  View for adding a new entry
//

import SwiftUI

struct AddEntryView: View {
    @EnvironmentObject var storageManager: StorageManager
    @Binding var isPresented: Bool

    @State private var label: String = ""
    @State private var value: String = ""
    @FocusState private var focusedField: Field?

    enum Field {
        case label, value
    }

    var body: some View {
        VStack(spacing: 20) {
            Text("Add New Entry")
                .font(.system(size: 18, weight: .bold))

            VStack(alignment: .leading, spacing: 8) {
                Text("Label")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.secondary)

                TextField("e.g., API Key, User ID, Email", text: $label)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .focused($focusedField, equals: .label)
            }

            VStack(alignment: .leading, spacing: 8) {
                Text("Value")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.secondary)

                TextField("Enter the value to store", text: $value)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .focused($focusedField, equals: .value)
            }

            HStack(spacing: 12) {
                Button("Cancel") {
                    isPresented = false
                }
                .keyboardShortcut(.escape)

                Button("Add") {
                    addEntry()
                }
                .keyboardShortcut(.return)
                .disabled(label.isEmpty || value.isEmpty)
            }
        }
        .padding(24)
        .frame(width: 350)
        .onAppear {
            focusedField = .label
        }
    }

    private func addEntry() {
        guard !label.isEmpty && !value.isEmpty else { return }
        storageManager.addEntry(label: label, value: value)
        isPresented = false
    }
}
