//
//  BlinkApp.swift
//  Blink
//
//  Main app entry point and menu bar setup
//

import SwiftUI
import ServiceManagement

@main
struct BlinkApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate

    var body: some Scene {
        Settings {
            EmptyView()
        }
    }
}

class AppDelegate: NSObject, NSApplicationDelegate {
    var statusItem: NSStatusItem?
    var popover: NSPopover?
    var storageManager = StorageManager()
    var launchAtLoginManager = LaunchAtLoginManager()

    func applicationDidFinishLaunching(_ notification: Notification) {
        // Create the status bar item
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)

        if let button = statusItem?.button {
            // Try to load custom menu bar icon, fallback to app icon, then SF Symbol
            if let customIcon = NSImage(named: "MenuBarIcon") {
                button.image = customIcon
            } else if let appIcon = NSImage(named: NSImage.applicationIconName) {
                // Use app icon as fallback, resize it for menu bar
                appIcon.size = NSSize(width: 18, height: 18)
                button.image = appIcon
            } else {
                // Final fallback to SF Symbol
                button.image = NSImage(systemSymbolName: "bolt.fill", accessibilityDescription: "Blink")
            }

            // Make the image work properly in menu bar (template rendering for dark/light mode)
            button.image?.isTemplate = true
            button.action = #selector(togglePopover)
            button.target = self
        }

        // Create the popover
        popover = NSPopover()
        popover?.contentSize = NSSize(width: 400, height: 500)
        popover?.behavior = .transient
        popover?.contentViewController = NSHostingController(
            rootView: ContentView()
                .environmentObject(storageManager)
                .environmentObject(launchAtLoginManager)
        )

        // Hide the dock icon (menu bar app only)
        NSApp.setActivationPolicy(.accessory)
    }

    @objc func togglePopover() {
        if let button = statusItem?.button {
            if let popover = popover {
                if popover.isShown {
                    popover.performClose(nil)
                } else {
                    popover.show(relativeTo: button.bounds, of: button, preferredEdge: .minY)
                    // Activate the app to ensure the popover gets focus
                    NSApp.activate(ignoringOtherApps: true)
                }
            }
        }
    }
}
