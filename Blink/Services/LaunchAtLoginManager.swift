//
//  LaunchAtLoginManager.swift
//  Blink
//
//  Manages auto-launch at macOS startup
//

import Foundation
import ServiceManagement

class LaunchAtLoginManager: ObservableObject {
    @Published var isEnabled: Bool = false

    init() {
        checkStatus()
    }

    func checkStatus() {
        // Check if the app is set to launch at login
        isEnabled = SMAppService.mainApp.status == .enabled
    }

    func toggle() {
        do {
            if isEnabled {
                try SMAppService.mainApp.unregister()
                isEnabled = false
            } else {
                try SMAppService.mainApp.register()
                isEnabled = true
            }
        } catch {
            print("Failed to toggle launch at login: \(error.localizedDescription)")
        }
    }

    func enable() {
        guard !isEnabled else { return }
        do {
            try SMAppService.mainApp.register()
            isEnabled = true
        } catch {
            print("Failed to enable launch at login: \(error.localizedDescription)")
        }
    }

    func disable() {
        guard isEnabled else { return }
        do {
            try SMAppService.mainApp.unregister()
            isEnabled = false
        } catch {
            print("Failed to disable launch at login: \(error.localizedDescription)")
        }
    }
}
