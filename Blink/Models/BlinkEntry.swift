//
//  BlinkEntry.swift
//  Blink
//
//  Data model for storing key-value entries
//

import Foundation

struct BlinkEntry: Identifiable, Codable, Equatable {
    let id: UUID
    var label: String
    var value: String
    var dateCreated: Date

    init(id: UUID = UUID(), label: String, value: String, dateCreated: Date = Date()) {
        self.id = id
        self.label = label
        self.value = value
        self.dateCreated = dateCreated
    }
}
